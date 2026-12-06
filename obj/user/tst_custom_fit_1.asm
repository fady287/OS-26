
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
  800067:	e8 ee 3c 00 00       	call   803d5a <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 31 3d 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 a4 35 00 00       	call   80366b <malloc>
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
  8000df:	e8 76 3c 00 00       	call   803d5a <sys_calculate_free_frames>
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
  800125:	68 80 4f 80 00       	push   $0x804f80
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 75 24 00 00       	call   8025a6 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 6c 3c 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 fc 4f 80 00       	push   $0x804ffc
  800150:	6a 0c                	push   $0xc
  800152:	e8 4f 24 00 00       	call   8025a6 <cprintf_colored>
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
  800174:	e8 e1 3b 00 00       	call   803d5a <sys_calculate_free_frames>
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
  8001b9:	e8 9c 3b 00 00       	call   803d5a <sys_calculate_free_frames>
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
  8001f8:	68 74 50 80 00       	push   $0x805074
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 a2 23 00 00       	call   8025a6 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 99 3b 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 00 51 80 00       	push   $0x805100
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 75 23 00 00       	call   8025a6 <cprintf_colored>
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
  800270:	e8 70 3e 00 00       	call   8040e5 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 78 51 80 00       	push   $0x805178
  80028f:	6a 0c                	push   $0xc
  800291:	e8 10 23 00 00       	call   8025a6 <cprintf_colored>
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
  8002ae:	e8 a7 3a 00 00       	call   803d5a <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 ea 3a 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 e4 35 00 00       	call   8038b5 <free>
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
  8002fc:	e8 a4 3a 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 b0 51 80 00       	push   $0x8051b0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 87 22 00 00       	call   8025a6 <cprintf_colored>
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
  8003b4:	68 fc 51 80 00       	push   $0x8051fc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 e6 21 00 00       	call   8025a6 <cprintf_colored>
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
  8003d8:	e8 08 3d 00 00       	call   8040e5 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 38 52 80 00       	push   $0x805238
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 a8 21 00 00       	call   8025a6 <cprintf_colored>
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
  800414:	68 70 52 80 00       	push   $0x805270
  800419:	6a 03                	push   $0x3
  80041b:	e8 86 21 00 00       	call   8025a6 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 3e 32 00 00       	call   80366b <malloc>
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
  800479:	68 bc 52 80 00       	push   $0x8052bc
  80047e:	6a 03                	push   $0x3
  800480:	e8 21 21 00 00       	call   8025a6 <cprintf_colored>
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
  800542:	68 ec 52 80 00       	push   $0x8052ec
  800547:	6a 0c                	push   $0xc
  800549:	e8 58 20 00 00       	call   8025a6 <cprintf_colored>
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
  80061c:	68 ec 52 80 00       	push   $0x8052ec
  800621:	6a 0c                	push   $0xc
  800623:	e8 7e 1f 00 00       	call   8025a6 <cprintf_colored>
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
  8006f6:	68 ec 52 80 00       	push   $0x8052ec
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 a4 1e 00 00       	call   8025a6 <cprintf_colored>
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
  8007d0:	68 ec 52 80 00       	push   $0x8052ec
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 ca 1d 00 00       	call   8025a6 <cprintf_colored>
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
  8008aa:	68 ec 52 80 00       	push   $0x8052ec
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 f0 1c 00 00       	call   8025a6 <cprintf_colored>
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
  800984:	68 ec 52 80 00       	push   $0x8052ec
  800989:	6a 0c                	push   $0xc
  80098b:	e8 16 1c 00 00       	call   8025a6 <cprintf_colored>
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
  800a82:	68 ec 52 80 00       	push   $0x8052ec
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 18 1b 00 00       	call   8025a6 <cprintf_colored>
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
  800b80:	68 ec 52 80 00       	push   $0x8052ec
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 1a 1a 00 00       	call   8025a6 <cprintf_colored>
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
  800c7e:	68 ec 52 80 00       	push   $0x8052ec
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 1c 19 00 00       	call   8025a6 <cprintf_colored>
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
  800d7c:	68 ec 52 80 00       	push   $0x8052ec
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 1e 18 00 00       	call   8025a6 <cprintf_colored>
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
  800e69:	68 ec 52 80 00       	push   $0x8052ec
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 31 17 00 00       	call   8025a6 <cprintf_colored>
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
  800f56:	68 ec 52 80 00       	push   $0x8052ec
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 44 16 00 00       	call   8025a6 <cprintf_colored>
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
  801043:	68 ec 52 80 00       	push   $0x8052ec
  801048:	6a 0c                	push   $0xc
  80104a:	e8 57 15 00 00       	call   8025a6 <cprintf_colored>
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
  801066:	68 3e 53 80 00       	push   $0x80533e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 34 15 00 00       	call   8025a6 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 cf 2c 00 00       	call   803d5a <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 0f 2d 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 a5 25 00 00       	call   80366b <malloc>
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
  8010f0:	68 5c 53 80 00       	push   $0x80535c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 aa 14 00 00       	call   8025a6 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a1 2c 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 98 53 80 00       	push   $0x805398
  801121:	6a 0c                	push   $0xc
  801123:	e8 7e 14 00 00       	call   8025a6 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 2a 2c 00 00       	call   803d5a <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 08 54 80 00       	push   $0x805408
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 52 14 00 00       	call   8025a6 <cprintf_colored>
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
  80117e:	e8 e8 24 00 00       	call   80366b <malloc>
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
  801225:	68 50 54 80 00       	push   $0x805450
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 75 13 00 00       	call   8025a6 <cprintf_colored>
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
  801256:	e8 8a 2e 00 00       	call   8040e5 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 b0 54 80 00       	push   $0x8054b0
  801275:	6a 0c                	push   $0xc
  801277:	e8 2a 13 00 00       	call   8025a6 <cprintf_colored>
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
  801297:	e8 a4 1b 00 00       	call   802e40 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 9e 2a 00 00       	call   803d5a <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e1 2a 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 f4 54 80 00       	push   $0x8054f4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 b4 12 00 00       	call   8025a6 <cprintf_colored>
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
  801339:	68 2c 55 80 00       	push   $0x80552c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 4b 55 80 00       	push   $0x80554b
  801348:	e8 5e 0f 00 00       	call   8022ab <_panic>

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
  801391:	68 68 55 80 00       	push   $0x805568
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 4b 55 80 00       	push   $0x80554b
  8013a0:	e8 06 0f 00 00       	call   8022ab <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 88 55 80 00       	push   $0x805588
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 f2 11 00 00       	call   8025a6 <cprintf_colored>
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
  8013e3:	68 e0 55 80 00       	push   $0x8055e0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 b7 11 00 00       	call   8025a6 <cprintf_colored>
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
  801420:	68 2c 56 80 00       	push   $0x80562c
  801425:	6a 03                	push   $0x3
  801427:	e8 7a 11 00 00       	call   8025a6 <cprintf_colored>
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
  80149f:	68 6c 56 80 00       	push   $0x80566c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 fb 10 00 00       	call   8025a6 <cprintf_colored>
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
  80155a:	68 c4 56 80 00       	push   $0x8056c4
  80155f:	6a 03                	push   $0x3
  801561:	e8 40 10 00 00       	call   8025a6 <cprintf_colored>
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
  8015fe:	68 eb 56 80 00       	push   $0x8056eb
  801603:	6a 0c                	push   $0xc
  801605:	e8 9c 0f 00 00       	call   8025a6 <cprintf_colored>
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
  80162b:	68 00 57 80 00       	push   $0x805700
  801630:	6a 03                	push   $0x3
  801632:	e8 6f 0f 00 00       	call   8025a6 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 58 27 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 2c 57 80 00       	push   $0x80572c
  801667:	6a 0c                	push   $0xc
  801669:	e8 38 0f 00 00       	call   8025a6 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e1 26 00 00       	call   803d5a <sys_calculate_free_frames>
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
  8016cd:	68 98 57 80 00       	push   $0x805798
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 cd 0e 00 00       	call   8025a6 <cprintf_colored>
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
  801707:	e8 74 29 00 00       	call   804080 <sys_set_uheap_strategy>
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
  80172c:	68 f0 57 80 00       	push   $0x8057f0
  801731:	6a 1b                	push   $0x1b
  801733:	68 1d 58 80 00       	push   $0x80581d
  801738:	e8 6e 0b 00 00       	call   8022ab <_panic>
	}
	/*=================================================*/
	int correct = 1;
  80173d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	int expectedNumOfTables;

	//1. Alloc some spaces in PAGE allocator
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801744:	83 ec 08             	sub    $0x8,%esp
  801747:	68 38 58 80 00       	push   $0x805838
  80174c:	6a 03                	push   $0x3
  80174e:	e8 53 0e 00 00       	call   8025a6 <cprintf_colored>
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
  801767:	68 64 58 80 00       	push   $0x805864
  80176c:	6a 0c                	push   $0xc
  80176e:	e8 33 0e 00 00       	call   8025a6 <cprintf_colored>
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
  801785:	68 d4 58 80 00       	push   $0x8058d4
  80178a:	6a 03                	push   $0x3
  80178c:	e8 15 0e 00 00       	call   8025a6 <cprintf_colored>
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
  80180b:	68 10 59 80 00       	push   $0x805910
  801810:	6a 03                	push   $0x3
  801812:	e8 8f 0d 00 00       	call   8025a6 <cprintf_colored>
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
  8018d3:	68 40 59 80 00       	push   $0x805940
  8018d8:	6a 0c                	push   $0xc
  8018da:	e8 c7 0c 00 00       	call   8025a6 <cprintf_colored>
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
  801918:	68 79 59 80 00       	push   $0x805979
  80191d:	6a 03                	push   $0x3
  80191f:	e8 82 0c 00 00       	call   8025a6 <cprintf_colored>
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
  80194e:	68 94 59 80 00       	push   $0x805994
  801953:	6a 0c                	push   $0xc
  801955:	e8 4c 0c 00 00       	call   8025a6 <cprintf_colored>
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
  801978:	68 cc 59 80 00       	push   $0x8059cc
  80197d:	6a 03                	push   $0x3
  80197f:	e8 22 0c 00 00       	call   8025a6 <cprintf_colored>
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
  8019e6:	68 00 5a 80 00       	push   $0x805a00
  8019eb:	6a 0c                	push   $0xc
  8019ed:	e8 b4 0b 00 00       	call   8025a6 <cprintf_colored>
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
  801a54:	68 00 5a 80 00       	push   $0x805a00
  801a59:	6a 0c                	push   $0xc
  801a5b:	e8 46 0b 00 00       	call   8025a6 <cprintf_colored>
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
  801ac7:	68 00 5a 80 00       	push   $0x805a00
  801acc:	6a 0c                	push   $0xc
  801ace:	e8 d3 0a 00 00       	call   8025a6 <cprintf_colored>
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
  801b35:	68 00 5a 80 00       	push   $0x805a00
  801b3a:	6a 0c                	push   $0xc
  801b3c:	e8 65 0a 00 00       	call   8025a6 <cprintf_colored>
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
  801bc7:	68 00 5a 80 00       	push   $0x805a00
  801bcc:	6a 0c                	push   $0xc
  801bce:	e8 d3 09 00 00       	call   8025a6 <cprintf_colored>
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
  801bf0:	68 94 59 80 00       	push   $0x805994
  801bf5:	6a 0c                	push   $0xc
  801bf7:	e8 aa 09 00 00       	call   8025a6 <cprintf_colored>
  801bfc:	83 c4 10             	add    $0x10,%esp

		//Insufficient space
		allocIndex = 19;
  801bff:	c7 45 d8 13 00 00 00 	movl   $0x13,-0x28(%ebp)
		expectedVA = 0;
  801c06:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801c0d:	e8 48 21 00 00       	call   803d5a <sys_calculate_free_frames>
  801c12:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskFrames = (int)sys_pf_calculate_allocated_pages() ;
  801c15:	e8 8b 21 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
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
  801c30:	e8 36 1a 00 00       	call   80366b <malloc>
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
  801c5f:	68 50 5a 80 00       	push   $0x805a50
  801c64:	6a 0c                	push   $0xc
  801c66:	e8 3b 09 00 00       	call   8025a6 <cprintf_colored>
  801c6b:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskFrames) != 0)
  801c6e:	e8 32 21 00 00       	call   803da5 <sys_pf_calculate_allocated_pages>
  801c73:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  801c76:	74 1c                	je     801c94 <_main+0x5a6>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  801c78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c7f:	83 ec 04             	sub    $0x4,%esp
  801c82:	ff 75 d8             	pushl  -0x28(%ebp)
  801c85:	68 88 5a 80 00       	push   $0x805a88
  801c8a:	6a 0c                	push   $0xc
  801c8c:	e8 15 09 00 00       	call   8025a6 <cprintf_colored>
  801c91:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0)
  801c94:	e8 c1 20 00 00       	call   803d5a <sys_calculate_free_frames>
  801c99:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801c9c:	74 1c                	je     801cba <_main+0x5cc>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  801c9e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ca5:	83 ec 04             	sub    $0x4,%esp
  801ca8:	ff 75 d8             	pushl  -0x28(%ebp)
  801cab:	68 f8 5a 80 00       	push   $0x805af8
  801cb0:	6a 0c                	push   $0xc
  801cb2:	e8 ef 08 00 00       	call   8025a6 <cprintf_colored>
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
  801cce:	68 40 5b 80 00       	push   $0x805b40
  801cd3:	6a 03                	push   $0x3
  801cd5:	e8 cc 08 00 00       	call   8025a6 <cprintf_colored>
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
  801d6e:	68 40 59 80 00       	push   $0x805940
  801d73:	6a 0c                	push   $0xc
  801d75:	e8 2c 08 00 00       	call   8025a6 <cprintf_colored>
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
  801da7:	68 78 5b 80 00       	push   $0x805b78
  801dac:	6a 03                	push   $0x3
  801dae:	e8 f3 07 00 00       	call   8025a6 <cprintf_colored>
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
  801e36:	68 b4 5b 80 00       	push   $0x805bb4
  801e3b:	6a 03                	push   $0x3
  801e3d:	e8 64 07 00 00       	call   8025a6 <cprintf_colored>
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
  801ea4:	68 00 5a 80 00       	push   $0x805a00
  801ea9:	6a 0c                	push   $0xc
  801eab:	e8 f6 06 00 00       	call   8025a6 <cprintf_colored>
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
  801f12:	68 00 5a 80 00       	push   $0x805a00
  801f17:	6a 0c                	push   $0xc
  801f19:	e8 88 06 00 00       	call   8025a6 <cprintf_colored>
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
  801f80:	68 00 5a 80 00       	push   $0x805a00
  801f85:	6a 0c                	push   $0xc
  801f87:	e8 1a 06 00 00       	call   8025a6 <cprintf_colored>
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
  801ff3:	68 00 5a 80 00       	push   $0x805a00
  801ff8:	6a 0c                	push   $0xc
  801ffa:	e8 a7 05 00 00       	call   8025a6 <cprintf_colored>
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
  802019:	68 00 5c 80 00       	push   $0x805c00
  80201e:	6a 0a                	push   $0xa
  802020:	e8 81 05 00 00       	call   8025a6 <cprintf_colored>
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
  80203a:	e8 e3 1e 00 00       	call   803f22 <sys_getenvindex>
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
  80209f:	0f 84 d4 01 00 00    	je     802279 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8020a5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8020ab:	bb bb 5d 80 00       	mov    $0x805dbb,%ebx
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
  8020e3:	e8 3a 20 00 00       	call   804122 <sys_utilities>
  8020e8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8020eb:	e8 ba 1b 00 00       	call   803caa <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8020f0:	83 ec 0c             	sub    $0xc,%esp
  8020f3:	68 58 5c 80 00       	push   $0x805c58
  8020f8:	e8 7c 04 00 00       	call   802579 <cprintf>
  8020fd:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  802100:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802103:	85 c0                	test   %eax,%eax
  802105:	74 58                	je     80215f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  802107:	e8 34 20 00 00       	call   804140 <sys_get_optimal_num_faults>
  80210c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80210f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  802115:	bb 1f 5e 80 00       	mov    $0x805e1f,%ebx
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
  802142:	e8 db 1f 00 00       	call   804122 <sys_utilities>
  802147:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80214a:	83 ec 08             	sub    $0x8,%esp
  80214d:	ff 75 dc             	pushl  -0x24(%ebp)
  802150:	68 80 5c 80 00       	push   $0x805c80
  802155:	e8 1f 04 00 00       	call   802579 <cprintf>
  80215a:	83 c4 10             	add    $0x10,%esp
  80215d:	eb 59                	jmp    8021b8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80215f:	a1 38 72 94 00       	mov    0x947238,%eax
  802164:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80216a:	a1 38 72 94 00       	mov    0x947238,%eax
  80216f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  802175:	83 ec 04             	sub    $0x4,%esp
  802178:	52                   	push   %edx
  802179:	50                   	push   %eax
  80217a:	68 a4 5c 80 00       	push   $0x805ca4
  80217f:	e8 f5 03 00 00       	call   802579 <cprintf>
  802184:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  802187:	a1 38 72 94 00       	mov    0x947238,%eax
  80218c:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  802192:	a1 38 72 94 00       	mov    0x947238,%eax
  802197:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80219d:	a1 38 72 94 00       	mov    0x947238,%eax
  8021a2:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8021a8:	51                   	push   %ecx
  8021a9:	52                   	push   %edx
  8021aa:	50                   	push   %eax
  8021ab:	68 d0 5c 80 00       	push   $0x805cd0
  8021b0:	e8 c4 03 00 00       	call   802579 <cprintf>
  8021b5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8021b8:	a1 38 72 94 00       	mov    0x947238,%eax
  8021bd:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8021c3:	83 ec 08             	sub    $0x8,%esp
  8021c6:	50                   	push   %eax
  8021c7:	68 2d 5d 80 00       	push   $0x805d2d
  8021cc:	e8 a8 03 00 00       	call   802579 <cprintf>
  8021d1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8021d4:	83 ec 0c             	sub    $0xc,%esp
  8021d7:	68 46 5d 80 00       	push   $0x805d46
  8021dc:	e8 98 03 00 00       	call   802579 <cprintf>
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
  802206:	68 62 5d 80 00       	push   $0x805d62
  80220b:	e8 69 03 00 00       	call   802579 <cprintf>
  802210:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  802213:	ff 45 e4             	incl   -0x1c(%ebp)
  802216:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80221a:	7e d1                	jle    8021ed <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80221c:	83 ec 0c             	sub    $0xc,%esp
  80221f:	68 71 5d 80 00       	push   $0x805d71
  802224:	e8 50 03 00 00       	call   802579 <cprintf>
  802229:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80222c:	a1 38 72 94 00       	mov    0x947238,%eax
  802231:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  802237:	83 ec 08             	sub    $0x8,%esp
  80223a:	50                   	push   %eax
  80223b:	68 78 5d 80 00       	push   $0x805d78
  802240:	e8 34 03 00 00       	call   802579 <cprintf>
  802245:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  802248:	a1 38 72 94 00       	mov    0x947238,%eax
  80224d:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  802253:	83 ec 08             	sub    $0x8,%esp
  802256:	50                   	push   %eax
  802257:	68 98 5d 80 00       	push   $0x805d98
  80225c:	e8 18 03 00 00       	call   802579 <cprintf>
  802261:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  802264:	83 ec 0c             	sub    $0xc,%esp
  802267:	68 58 5c 80 00       	push   $0x805c58
  80226c:	e8 08 03 00 00       	call   802579 <cprintf>
  802271:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  802274:	e8 4b 1a 00 00       	call   803cc4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  802279:	e8 1f 00 00 00       	call   80229d <exit>
}
  80227e:	90                   	nop
  80227f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  802282:	5b                   	pop    %ebx
  802283:	5e                   	pop    %esi
  802284:	5f                   	pop    %edi
  802285:	5d                   	pop    %ebp
  802286:	c3                   	ret    

00802287 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  802287:	55                   	push   %ebp
  802288:	89 e5                	mov    %esp,%ebp
  80228a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80228d:	83 ec 0c             	sub    $0xc,%esp
  802290:	6a 00                	push   $0x0
  802292:	e8 57 1c 00 00       	call   803eee <sys_destroy_env>
  802297:	83 c4 10             	add    $0x10,%esp
}
  80229a:	90                   	nop
  80229b:	c9                   	leave  
  80229c:	c3                   	ret    

0080229d <exit>:

void
exit(void)
{
  80229d:	55                   	push   %ebp
  80229e:	89 e5                	mov    %esp,%ebp
  8022a0:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8022a3:	e8 ac 1c 00 00       	call   803f54 <sys_exit_env>
}
  8022a8:	90                   	nop
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
  8022ae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8022b1:	8d 45 10             	lea    0x10(%ebp),%eax
  8022b4:	83 c0 04             	add    $0x4,%eax
  8022b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8022ba:	a1 28 73 94 00       	mov    0x947328,%eax
  8022bf:	85 c0                	test   %eax,%eax
  8022c1:	74 16                	je     8022d9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8022c3:	a1 28 73 94 00       	mov    0x947328,%eax
  8022c8:	83 ec 08             	sub    $0x8,%esp
  8022cb:	50                   	push   %eax
  8022cc:	68 84 5e 80 00       	push   $0x805e84
  8022d1:	e8 a3 02 00 00       	call   802579 <cprintf>
  8022d6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8022d9:	a1 04 70 80 00       	mov    0x807004,%eax
  8022de:	83 ec 0c             	sub    $0xc,%esp
  8022e1:	ff 75 0c             	pushl  0xc(%ebp)
  8022e4:	ff 75 08             	pushl  0x8(%ebp)
  8022e7:	50                   	push   %eax
  8022e8:	68 8c 5e 80 00       	push   $0x805e8c
  8022ed:	6a 74                	push   $0x74
  8022ef:	e8 b2 02 00 00       	call   8025a6 <cprintf_colored>
  8022f4:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8022f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8022fa:	83 ec 08             	sub    $0x8,%esp
  8022fd:	ff 75 f4             	pushl  -0xc(%ebp)
  802300:	50                   	push   %eax
  802301:	e8 04 02 00 00       	call   80250a <vcprintf>
  802306:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802309:	83 ec 08             	sub    $0x8,%esp
  80230c:	6a 00                	push   $0x0
  80230e:	68 b4 5e 80 00       	push   $0x805eb4
  802313:	e8 f2 01 00 00       	call   80250a <vcprintf>
  802318:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80231b:	e8 7d ff ff ff       	call   80229d <exit>

	// should not return here
	while (1) ;
  802320:	eb fe                	jmp    802320 <_panic+0x75>

00802322 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802322:	55                   	push   %ebp
  802323:	89 e5                	mov    %esp,%ebp
  802325:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802328:	a1 38 72 94 00       	mov    0x947238,%eax
  80232d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802333:	8b 45 0c             	mov    0xc(%ebp),%eax
  802336:	39 c2                	cmp    %eax,%edx
  802338:	74 14                	je     80234e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80233a:	83 ec 04             	sub    $0x4,%esp
  80233d:	68 b8 5e 80 00       	push   $0x805eb8
  802342:	6a 26                	push   $0x26
  802344:	68 04 5f 80 00       	push   $0x805f04
  802349:	e8 5d ff ff ff       	call   8022ab <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80234e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802355:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80235c:	e9 c5 00 00 00       	jmp    802426 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802361:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802364:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80236b:	8b 45 08             	mov    0x8(%ebp),%eax
  80236e:	01 d0                	add    %edx,%eax
  802370:	8b 00                	mov    (%eax),%eax
  802372:	85 c0                	test   %eax,%eax
  802374:	75 08                	jne    80237e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802376:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802379:	e9 a5 00 00 00       	jmp    802423 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80237e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802385:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80238c:	eb 69                	jmp    8023f7 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80238e:	a1 38 72 94 00       	mov    0x947238,%eax
  802393:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802399:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80239c:	89 d0                	mov    %edx,%eax
  80239e:	01 c0                	add    %eax,%eax
  8023a0:	01 d0                	add    %edx,%eax
  8023a2:	c1 e0 03             	shl    $0x3,%eax
  8023a5:	01 c8                	add    %ecx,%eax
  8023a7:	8a 40 04             	mov    0x4(%eax),%al
  8023aa:	84 c0                	test   %al,%al
  8023ac:	75 46                	jne    8023f4 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8023ae:	a1 38 72 94 00       	mov    0x947238,%eax
  8023b3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8023b9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8023bc:	89 d0                	mov    %edx,%eax
  8023be:	01 c0                	add    %eax,%eax
  8023c0:	01 d0                	add    %edx,%eax
  8023c2:	c1 e0 03             	shl    $0x3,%eax
  8023c5:	01 c8                	add    %ecx,%eax
  8023c7:	8b 00                	mov    (%eax),%eax
  8023c9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8023cc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023cf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8023d4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8023d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8023e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e3:	01 c8                	add    %ecx,%eax
  8023e5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8023e7:	39 c2                	cmp    %eax,%edx
  8023e9:	75 09                	jne    8023f4 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8023eb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8023f2:	eb 15                	jmp    802409 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8023f4:	ff 45 e8             	incl   -0x18(%ebp)
  8023f7:	a1 38 72 94 00       	mov    0x947238,%eax
  8023fc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802405:	39 c2                	cmp    %eax,%edx
  802407:	77 85                	ja     80238e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802409:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80240d:	75 14                	jne    802423 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80240f:	83 ec 04             	sub    $0x4,%esp
  802412:	68 10 5f 80 00       	push   $0x805f10
  802417:	6a 3a                	push   $0x3a
  802419:	68 04 5f 80 00       	push   $0x805f04
  80241e:	e8 88 fe ff ff       	call   8022ab <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802423:	ff 45 f0             	incl   -0x10(%ebp)
  802426:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802429:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80242c:	0f 8c 2f ff ff ff    	jl     802361 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802432:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802439:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802440:	eb 26                	jmp    802468 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802442:	a1 38 72 94 00       	mov    0x947238,%eax
  802447:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80244d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802450:	89 d0                	mov    %edx,%eax
  802452:	01 c0                	add    %eax,%eax
  802454:	01 d0                	add    %edx,%eax
  802456:	c1 e0 03             	shl    $0x3,%eax
  802459:	01 c8                	add    %ecx,%eax
  80245b:	8a 40 04             	mov    0x4(%eax),%al
  80245e:	3c 01                	cmp    $0x1,%al
  802460:	75 03                	jne    802465 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802462:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802465:	ff 45 e0             	incl   -0x20(%ebp)
  802468:	a1 38 72 94 00       	mov    0x947238,%eax
  80246d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802473:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802476:	39 c2                	cmp    %eax,%edx
  802478:	77 c8                	ja     802442 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80247a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802480:	74 14                	je     802496 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802482:	83 ec 04             	sub    $0x4,%esp
  802485:	68 64 5f 80 00       	push   $0x805f64
  80248a:	6a 44                	push   $0x44
  80248c:	68 04 5f 80 00       	push   $0x805f04
  802491:	e8 15 fe ff ff       	call   8022ab <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802496:	90                   	nop
  802497:	c9                   	leave  
  802498:	c3                   	ret    

00802499 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  802499:	55                   	push   %ebp
  80249a:	89 e5                	mov    %esp,%ebp
  80249c:	53                   	push   %ebx
  80249d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8024a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024a3:	8b 00                	mov    (%eax),%eax
  8024a5:	8d 48 01             	lea    0x1(%eax),%ecx
  8024a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ab:	89 0a                	mov    %ecx,(%edx)
  8024ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8024b0:	88 d1                	mov    %dl,%cl
  8024b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024b5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8024b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024bc:	8b 00                	mov    (%eax),%eax
  8024be:	3d ff 00 00 00       	cmp    $0xff,%eax
  8024c3:	75 30                	jne    8024f5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8024c5:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  8024cb:	a0 40 72 94 00       	mov    0x947240,%al
  8024d0:	0f b6 c0             	movzbl %al,%eax
  8024d3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024d6:	8b 09                	mov    (%ecx),%ecx
  8024d8:	89 cb                	mov    %ecx,%ebx
  8024da:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024dd:	83 c1 08             	add    $0x8,%ecx
  8024e0:	52                   	push   %edx
  8024e1:	50                   	push   %eax
  8024e2:	53                   	push   %ebx
  8024e3:	51                   	push   %ecx
  8024e4:	e8 7d 17 00 00       	call   803c66 <sys_cputs>
  8024e9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8024ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024ef:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8024f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024f8:	8b 40 04             	mov    0x4(%eax),%eax
  8024fb:	8d 50 01             	lea    0x1(%eax),%edx
  8024fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802501:	89 50 04             	mov    %edx,0x4(%eax)
}
  802504:	90                   	nop
  802505:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802508:	c9                   	leave  
  802509:	c3                   	ret    

0080250a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80250a:	55                   	push   %ebp
  80250b:	89 e5                	mov    %esp,%ebp
  80250d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802513:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80251a:	00 00 00 
	b.cnt = 0;
  80251d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802524:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802527:	ff 75 0c             	pushl  0xc(%ebp)
  80252a:	ff 75 08             	pushl  0x8(%ebp)
  80252d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802533:	50                   	push   %eax
  802534:	68 99 24 80 00       	push   $0x802499
  802539:	e8 5a 02 00 00       	call   802798 <vprintfmt>
  80253e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802541:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  802547:	a0 40 72 94 00       	mov    0x947240,%al
  80254c:	0f b6 c0             	movzbl %al,%eax
  80254f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802555:	52                   	push   %edx
  802556:	50                   	push   %eax
  802557:	51                   	push   %ecx
  802558:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80255e:	83 c0 08             	add    $0x8,%eax
  802561:	50                   	push   %eax
  802562:	e8 ff 16 00 00       	call   803c66 <sys_cputs>
  802567:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80256a:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  802571:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802577:	c9                   	leave  
  802578:	c3                   	ret    

00802579 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802579:	55                   	push   %ebp
  80257a:	89 e5                	mov    %esp,%ebp
  80257c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80257f:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  802586:	8d 45 0c             	lea    0xc(%ebp),%eax
  802589:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80258c:	8b 45 08             	mov    0x8(%ebp),%eax
  80258f:	83 ec 08             	sub    $0x8,%esp
  802592:	ff 75 f4             	pushl  -0xc(%ebp)
  802595:	50                   	push   %eax
  802596:	e8 6f ff ff ff       	call   80250a <vcprintf>
  80259b:	83 c4 10             	add    $0x10,%esp
  80259e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8025a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025a4:	c9                   	leave  
  8025a5:	c3                   	ret    

008025a6 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8025a6:	55                   	push   %ebp
  8025a7:	89 e5                	mov    %esp,%ebp
  8025a9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8025ac:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8025b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b6:	c1 e0 08             	shl    $0x8,%eax
  8025b9:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  8025be:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025c1:	83 c0 04             	add    $0x4,%eax
  8025c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8025c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ca:	83 ec 08             	sub    $0x8,%esp
  8025cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8025d0:	50                   	push   %eax
  8025d1:	e8 34 ff ff ff       	call   80250a <vcprintf>
  8025d6:	83 c4 10             	add    $0x10,%esp
  8025d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8025dc:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  8025e3:	07 00 00 

	return cnt;
  8025e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025e9:	c9                   	leave  
  8025ea:	c3                   	ret    

008025eb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8025eb:	55                   	push   %ebp
  8025ec:	89 e5                	mov    %esp,%ebp
  8025ee:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8025f1:	e8 b4 16 00 00       	call   803caa <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8025f6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8025fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ff:	83 ec 08             	sub    $0x8,%esp
  802602:	ff 75 f4             	pushl  -0xc(%ebp)
  802605:	50                   	push   %eax
  802606:	e8 ff fe ff ff       	call   80250a <vcprintf>
  80260b:	83 c4 10             	add    $0x10,%esp
  80260e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802611:	e8 ae 16 00 00       	call   803cc4 <sys_unlock_cons>
	return cnt;
  802616:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802619:	c9                   	leave  
  80261a:	c3                   	ret    

0080261b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80261b:	55                   	push   %ebp
  80261c:	89 e5                	mov    %esp,%ebp
  80261e:	53                   	push   %ebx
  80261f:	83 ec 14             	sub    $0x14,%esp
  802622:	8b 45 10             	mov    0x10(%ebp),%eax
  802625:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802628:	8b 45 14             	mov    0x14(%ebp),%eax
  80262b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80262e:	8b 45 18             	mov    0x18(%ebp),%eax
  802631:	ba 00 00 00 00       	mov    $0x0,%edx
  802636:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802639:	77 55                	ja     802690 <printnum+0x75>
  80263b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80263e:	72 05                	jb     802645 <printnum+0x2a>
  802640:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802643:	77 4b                	ja     802690 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802645:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802648:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80264b:	8b 45 18             	mov    0x18(%ebp),%eax
  80264e:	ba 00 00 00 00       	mov    $0x0,%edx
  802653:	52                   	push   %edx
  802654:	50                   	push   %eax
  802655:	ff 75 f4             	pushl  -0xc(%ebp)
  802658:	ff 75 f0             	pushl  -0x10(%ebp)
  80265b:	e8 a8 26 00 00       	call   804d08 <__udivdi3>
  802660:	83 c4 10             	add    $0x10,%esp
  802663:	83 ec 04             	sub    $0x4,%esp
  802666:	ff 75 20             	pushl  0x20(%ebp)
  802669:	53                   	push   %ebx
  80266a:	ff 75 18             	pushl  0x18(%ebp)
  80266d:	52                   	push   %edx
  80266e:	50                   	push   %eax
  80266f:	ff 75 0c             	pushl  0xc(%ebp)
  802672:	ff 75 08             	pushl  0x8(%ebp)
  802675:	e8 a1 ff ff ff       	call   80261b <printnum>
  80267a:	83 c4 20             	add    $0x20,%esp
  80267d:	eb 1a                	jmp    802699 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80267f:	83 ec 08             	sub    $0x8,%esp
  802682:	ff 75 0c             	pushl  0xc(%ebp)
  802685:	ff 75 20             	pushl  0x20(%ebp)
  802688:	8b 45 08             	mov    0x8(%ebp),%eax
  80268b:	ff d0                	call   *%eax
  80268d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802690:	ff 4d 1c             	decl   0x1c(%ebp)
  802693:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802697:	7f e6                	jg     80267f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802699:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80269c:	bb 00 00 00 00       	mov    $0x0,%ebx
  8026a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026a7:	53                   	push   %ebx
  8026a8:	51                   	push   %ecx
  8026a9:	52                   	push   %edx
  8026aa:	50                   	push   %eax
  8026ab:	e8 68 27 00 00       	call   804e18 <__umoddi3>
  8026b0:	83 c4 10             	add    $0x10,%esp
  8026b3:	05 d4 61 80 00       	add    $0x8061d4,%eax
  8026b8:	8a 00                	mov    (%eax),%al
  8026ba:	0f be c0             	movsbl %al,%eax
  8026bd:	83 ec 08             	sub    $0x8,%esp
  8026c0:	ff 75 0c             	pushl  0xc(%ebp)
  8026c3:	50                   	push   %eax
  8026c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c7:	ff d0                	call   *%eax
  8026c9:	83 c4 10             	add    $0x10,%esp
}
  8026cc:	90                   	nop
  8026cd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026d0:	c9                   	leave  
  8026d1:	c3                   	ret    

008026d2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8026d2:	55                   	push   %ebp
  8026d3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8026d5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8026d9:	7e 1c                	jle    8026f7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8026db:	8b 45 08             	mov    0x8(%ebp),%eax
  8026de:	8b 00                	mov    (%eax),%eax
  8026e0:	8d 50 08             	lea    0x8(%eax),%edx
  8026e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e6:	89 10                	mov    %edx,(%eax)
  8026e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026eb:	8b 00                	mov    (%eax),%eax
  8026ed:	83 e8 08             	sub    $0x8,%eax
  8026f0:	8b 50 04             	mov    0x4(%eax),%edx
  8026f3:	8b 00                	mov    (%eax),%eax
  8026f5:	eb 40                	jmp    802737 <getuint+0x65>
	else if (lflag)
  8026f7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026fb:	74 1e                	je     80271b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8026fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802700:	8b 00                	mov    (%eax),%eax
  802702:	8d 50 04             	lea    0x4(%eax),%edx
  802705:	8b 45 08             	mov    0x8(%ebp),%eax
  802708:	89 10                	mov    %edx,(%eax)
  80270a:	8b 45 08             	mov    0x8(%ebp),%eax
  80270d:	8b 00                	mov    (%eax),%eax
  80270f:	83 e8 04             	sub    $0x4,%eax
  802712:	8b 00                	mov    (%eax),%eax
  802714:	ba 00 00 00 00       	mov    $0x0,%edx
  802719:	eb 1c                	jmp    802737 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80271b:	8b 45 08             	mov    0x8(%ebp),%eax
  80271e:	8b 00                	mov    (%eax),%eax
  802720:	8d 50 04             	lea    0x4(%eax),%edx
  802723:	8b 45 08             	mov    0x8(%ebp),%eax
  802726:	89 10                	mov    %edx,(%eax)
  802728:	8b 45 08             	mov    0x8(%ebp),%eax
  80272b:	8b 00                	mov    (%eax),%eax
  80272d:	83 e8 04             	sub    $0x4,%eax
  802730:	8b 00                	mov    (%eax),%eax
  802732:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802737:	5d                   	pop    %ebp
  802738:	c3                   	ret    

00802739 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802739:	55                   	push   %ebp
  80273a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80273c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802740:	7e 1c                	jle    80275e <getint+0x25>
		return va_arg(*ap, long long);
  802742:	8b 45 08             	mov    0x8(%ebp),%eax
  802745:	8b 00                	mov    (%eax),%eax
  802747:	8d 50 08             	lea    0x8(%eax),%edx
  80274a:	8b 45 08             	mov    0x8(%ebp),%eax
  80274d:	89 10                	mov    %edx,(%eax)
  80274f:	8b 45 08             	mov    0x8(%ebp),%eax
  802752:	8b 00                	mov    (%eax),%eax
  802754:	83 e8 08             	sub    $0x8,%eax
  802757:	8b 50 04             	mov    0x4(%eax),%edx
  80275a:	8b 00                	mov    (%eax),%eax
  80275c:	eb 38                	jmp    802796 <getint+0x5d>
	else if (lflag)
  80275e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802762:	74 1a                	je     80277e <getint+0x45>
		return va_arg(*ap, long);
  802764:	8b 45 08             	mov    0x8(%ebp),%eax
  802767:	8b 00                	mov    (%eax),%eax
  802769:	8d 50 04             	lea    0x4(%eax),%edx
  80276c:	8b 45 08             	mov    0x8(%ebp),%eax
  80276f:	89 10                	mov    %edx,(%eax)
  802771:	8b 45 08             	mov    0x8(%ebp),%eax
  802774:	8b 00                	mov    (%eax),%eax
  802776:	83 e8 04             	sub    $0x4,%eax
  802779:	8b 00                	mov    (%eax),%eax
  80277b:	99                   	cltd   
  80277c:	eb 18                	jmp    802796 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80277e:	8b 45 08             	mov    0x8(%ebp),%eax
  802781:	8b 00                	mov    (%eax),%eax
  802783:	8d 50 04             	lea    0x4(%eax),%edx
  802786:	8b 45 08             	mov    0x8(%ebp),%eax
  802789:	89 10                	mov    %edx,(%eax)
  80278b:	8b 45 08             	mov    0x8(%ebp),%eax
  80278e:	8b 00                	mov    (%eax),%eax
  802790:	83 e8 04             	sub    $0x4,%eax
  802793:	8b 00                	mov    (%eax),%eax
  802795:	99                   	cltd   
}
  802796:	5d                   	pop    %ebp
  802797:	c3                   	ret    

00802798 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802798:	55                   	push   %ebp
  802799:	89 e5                	mov    %esp,%ebp
  80279b:	56                   	push   %esi
  80279c:	53                   	push   %ebx
  80279d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8027a0:	eb 17                	jmp    8027b9 <vprintfmt+0x21>
			if (ch == '\0')
  8027a2:	85 db                	test   %ebx,%ebx
  8027a4:	0f 84 c1 03 00 00    	je     802b6b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8027aa:	83 ec 08             	sub    $0x8,%esp
  8027ad:	ff 75 0c             	pushl  0xc(%ebp)
  8027b0:	53                   	push   %ebx
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	ff d0                	call   *%eax
  8027b6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8027b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8027bc:	8d 50 01             	lea    0x1(%eax),%edx
  8027bf:	89 55 10             	mov    %edx,0x10(%ebp)
  8027c2:	8a 00                	mov    (%eax),%al
  8027c4:	0f b6 d8             	movzbl %al,%ebx
  8027c7:	83 fb 25             	cmp    $0x25,%ebx
  8027ca:	75 d6                	jne    8027a2 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8027cc:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8027d0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8027d7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8027de:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8027e5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8027ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ef:	8d 50 01             	lea    0x1(%eax),%edx
  8027f2:	89 55 10             	mov    %edx,0x10(%ebp)
  8027f5:	8a 00                	mov    (%eax),%al
  8027f7:	0f b6 d8             	movzbl %al,%ebx
  8027fa:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8027fd:	83 f8 5b             	cmp    $0x5b,%eax
  802800:	0f 87 3d 03 00 00    	ja     802b43 <vprintfmt+0x3ab>
  802806:	8b 04 85 f8 61 80 00 	mov    0x8061f8(,%eax,4),%eax
  80280d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80280f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802813:	eb d7                	jmp    8027ec <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802815:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802819:	eb d1                	jmp    8027ec <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80281b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802822:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802825:	89 d0                	mov    %edx,%eax
  802827:	c1 e0 02             	shl    $0x2,%eax
  80282a:	01 d0                	add    %edx,%eax
  80282c:	01 c0                	add    %eax,%eax
  80282e:	01 d8                	add    %ebx,%eax
  802830:	83 e8 30             	sub    $0x30,%eax
  802833:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802836:	8b 45 10             	mov    0x10(%ebp),%eax
  802839:	8a 00                	mov    (%eax),%al
  80283b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80283e:	83 fb 2f             	cmp    $0x2f,%ebx
  802841:	7e 3e                	jle    802881 <vprintfmt+0xe9>
  802843:	83 fb 39             	cmp    $0x39,%ebx
  802846:	7f 39                	jg     802881 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802848:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80284b:	eb d5                	jmp    802822 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80284d:	8b 45 14             	mov    0x14(%ebp),%eax
  802850:	83 c0 04             	add    $0x4,%eax
  802853:	89 45 14             	mov    %eax,0x14(%ebp)
  802856:	8b 45 14             	mov    0x14(%ebp),%eax
  802859:	83 e8 04             	sub    $0x4,%eax
  80285c:	8b 00                	mov    (%eax),%eax
  80285e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802861:	eb 1f                	jmp    802882 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802863:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802867:	79 83                	jns    8027ec <vprintfmt+0x54>
				width = 0;
  802869:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802870:	e9 77 ff ff ff       	jmp    8027ec <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802875:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80287c:	e9 6b ff ff ff       	jmp    8027ec <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802881:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802882:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802886:	0f 89 60 ff ff ff    	jns    8027ec <vprintfmt+0x54>
				width = precision, precision = -1;
  80288c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80288f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802892:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802899:	e9 4e ff ff ff       	jmp    8027ec <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80289e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8028a1:	e9 46 ff ff ff       	jmp    8027ec <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8028a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8028a9:	83 c0 04             	add    $0x4,%eax
  8028ac:	89 45 14             	mov    %eax,0x14(%ebp)
  8028af:	8b 45 14             	mov    0x14(%ebp),%eax
  8028b2:	83 e8 04             	sub    $0x4,%eax
  8028b5:	8b 00                	mov    (%eax),%eax
  8028b7:	83 ec 08             	sub    $0x8,%esp
  8028ba:	ff 75 0c             	pushl  0xc(%ebp)
  8028bd:	50                   	push   %eax
  8028be:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c1:	ff d0                	call   *%eax
  8028c3:	83 c4 10             	add    $0x10,%esp
			break;
  8028c6:	e9 9b 02 00 00       	jmp    802b66 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8028cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8028ce:	83 c0 04             	add    $0x4,%eax
  8028d1:	89 45 14             	mov    %eax,0x14(%ebp)
  8028d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8028d7:	83 e8 04             	sub    $0x4,%eax
  8028da:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8028dc:	85 db                	test   %ebx,%ebx
  8028de:	79 02                	jns    8028e2 <vprintfmt+0x14a>
				err = -err;
  8028e0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8028e2:	83 fb 64             	cmp    $0x64,%ebx
  8028e5:	7f 0b                	jg     8028f2 <vprintfmt+0x15a>
  8028e7:	8b 34 9d 40 60 80 00 	mov    0x806040(,%ebx,4),%esi
  8028ee:	85 f6                	test   %esi,%esi
  8028f0:	75 19                	jne    80290b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8028f2:	53                   	push   %ebx
  8028f3:	68 e5 61 80 00       	push   $0x8061e5
  8028f8:	ff 75 0c             	pushl  0xc(%ebp)
  8028fb:	ff 75 08             	pushl  0x8(%ebp)
  8028fe:	e8 70 02 00 00       	call   802b73 <printfmt>
  802903:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802906:	e9 5b 02 00 00       	jmp    802b66 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80290b:	56                   	push   %esi
  80290c:	68 ee 61 80 00       	push   $0x8061ee
  802911:	ff 75 0c             	pushl  0xc(%ebp)
  802914:	ff 75 08             	pushl  0x8(%ebp)
  802917:	e8 57 02 00 00       	call   802b73 <printfmt>
  80291c:	83 c4 10             	add    $0x10,%esp
			break;
  80291f:	e9 42 02 00 00       	jmp    802b66 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802924:	8b 45 14             	mov    0x14(%ebp),%eax
  802927:	83 c0 04             	add    $0x4,%eax
  80292a:	89 45 14             	mov    %eax,0x14(%ebp)
  80292d:	8b 45 14             	mov    0x14(%ebp),%eax
  802930:	83 e8 04             	sub    $0x4,%eax
  802933:	8b 30                	mov    (%eax),%esi
  802935:	85 f6                	test   %esi,%esi
  802937:	75 05                	jne    80293e <vprintfmt+0x1a6>
				p = "(null)";
  802939:	be f1 61 80 00       	mov    $0x8061f1,%esi
			if (width > 0 && padc != '-')
  80293e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802942:	7e 6d                	jle    8029b1 <vprintfmt+0x219>
  802944:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802948:	74 67                	je     8029b1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80294a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80294d:	83 ec 08             	sub    $0x8,%esp
  802950:	50                   	push   %eax
  802951:	56                   	push   %esi
  802952:	e8 1e 03 00 00       	call   802c75 <strnlen>
  802957:	83 c4 10             	add    $0x10,%esp
  80295a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80295d:	eb 16                	jmp    802975 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80295f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802963:	83 ec 08             	sub    $0x8,%esp
  802966:	ff 75 0c             	pushl  0xc(%ebp)
  802969:	50                   	push   %eax
  80296a:	8b 45 08             	mov    0x8(%ebp),%eax
  80296d:	ff d0                	call   *%eax
  80296f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802972:	ff 4d e4             	decl   -0x1c(%ebp)
  802975:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802979:	7f e4                	jg     80295f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80297b:	eb 34                	jmp    8029b1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80297d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802981:	74 1c                	je     80299f <vprintfmt+0x207>
  802983:	83 fb 1f             	cmp    $0x1f,%ebx
  802986:	7e 05                	jle    80298d <vprintfmt+0x1f5>
  802988:	83 fb 7e             	cmp    $0x7e,%ebx
  80298b:	7e 12                	jle    80299f <vprintfmt+0x207>
					putch('?', putdat);
  80298d:	83 ec 08             	sub    $0x8,%esp
  802990:	ff 75 0c             	pushl  0xc(%ebp)
  802993:	6a 3f                	push   $0x3f
  802995:	8b 45 08             	mov    0x8(%ebp),%eax
  802998:	ff d0                	call   *%eax
  80299a:	83 c4 10             	add    $0x10,%esp
  80299d:	eb 0f                	jmp    8029ae <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80299f:	83 ec 08             	sub    $0x8,%esp
  8029a2:	ff 75 0c             	pushl  0xc(%ebp)
  8029a5:	53                   	push   %ebx
  8029a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a9:	ff d0                	call   *%eax
  8029ab:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8029ae:	ff 4d e4             	decl   -0x1c(%ebp)
  8029b1:	89 f0                	mov    %esi,%eax
  8029b3:	8d 70 01             	lea    0x1(%eax),%esi
  8029b6:	8a 00                	mov    (%eax),%al
  8029b8:	0f be d8             	movsbl %al,%ebx
  8029bb:	85 db                	test   %ebx,%ebx
  8029bd:	74 24                	je     8029e3 <vprintfmt+0x24b>
  8029bf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029c3:	78 b8                	js     80297d <vprintfmt+0x1e5>
  8029c5:	ff 4d e0             	decl   -0x20(%ebp)
  8029c8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029cc:	79 af                	jns    80297d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029ce:	eb 13                	jmp    8029e3 <vprintfmt+0x24b>
				putch(' ', putdat);
  8029d0:	83 ec 08             	sub    $0x8,%esp
  8029d3:	ff 75 0c             	pushl  0xc(%ebp)
  8029d6:	6a 20                	push   $0x20
  8029d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8029db:	ff d0                	call   *%eax
  8029dd:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029e0:	ff 4d e4             	decl   -0x1c(%ebp)
  8029e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029e7:	7f e7                	jg     8029d0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8029e9:	e9 78 01 00 00       	jmp    802b66 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8029ee:	83 ec 08             	sub    $0x8,%esp
  8029f1:	ff 75 e8             	pushl  -0x18(%ebp)
  8029f4:	8d 45 14             	lea    0x14(%ebp),%eax
  8029f7:	50                   	push   %eax
  8029f8:	e8 3c fd ff ff       	call   802739 <getint>
  8029fd:	83 c4 10             	add    $0x10,%esp
  802a00:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a03:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802a06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a09:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a0c:	85 d2                	test   %edx,%edx
  802a0e:	79 23                	jns    802a33 <vprintfmt+0x29b>
				putch('-', putdat);
  802a10:	83 ec 08             	sub    $0x8,%esp
  802a13:	ff 75 0c             	pushl  0xc(%ebp)
  802a16:	6a 2d                	push   $0x2d
  802a18:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1b:	ff d0                	call   *%eax
  802a1d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802a20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a26:	f7 d8                	neg    %eax
  802a28:	83 d2 00             	adc    $0x0,%edx
  802a2b:	f7 da                	neg    %edx
  802a2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a30:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802a33:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a3a:	e9 bc 00 00 00       	jmp    802afb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802a3f:	83 ec 08             	sub    $0x8,%esp
  802a42:	ff 75 e8             	pushl  -0x18(%ebp)
  802a45:	8d 45 14             	lea    0x14(%ebp),%eax
  802a48:	50                   	push   %eax
  802a49:	e8 84 fc ff ff       	call   8026d2 <getuint>
  802a4e:	83 c4 10             	add    $0x10,%esp
  802a51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a54:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802a57:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a5e:	e9 98 00 00 00       	jmp    802afb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802a63:	83 ec 08             	sub    $0x8,%esp
  802a66:	ff 75 0c             	pushl  0xc(%ebp)
  802a69:	6a 58                	push   $0x58
  802a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6e:	ff d0                	call   *%eax
  802a70:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a73:	83 ec 08             	sub    $0x8,%esp
  802a76:	ff 75 0c             	pushl  0xc(%ebp)
  802a79:	6a 58                	push   $0x58
  802a7b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7e:	ff d0                	call   *%eax
  802a80:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a83:	83 ec 08             	sub    $0x8,%esp
  802a86:	ff 75 0c             	pushl  0xc(%ebp)
  802a89:	6a 58                	push   $0x58
  802a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8e:	ff d0                	call   *%eax
  802a90:	83 c4 10             	add    $0x10,%esp
			break;
  802a93:	e9 ce 00 00 00       	jmp    802b66 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802a98:	83 ec 08             	sub    $0x8,%esp
  802a9b:	ff 75 0c             	pushl  0xc(%ebp)
  802a9e:	6a 30                	push   $0x30
  802aa0:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa3:	ff d0                	call   *%eax
  802aa5:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802aa8:	83 ec 08             	sub    $0x8,%esp
  802aab:	ff 75 0c             	pushl  0xc(%ebp)
  802aae:	6a 78                	push   $0x78
  802ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab3:	ff d0                	call   *%eax
  802ab5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802ab8:	8b 45 14             	mov    0x14(%ebp),%eax
  802abb:	83 c0 04             	add    $0x4,%eax
  802abe:	89 45 14             	mov    %eax,0x14(%ebp)
  802ac1:	8b 45 14             	mov    0x14(%ebp),%eax
  802ac4:	83 e8 04             	sub    $0x4,%eax
  802ac7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802ac9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802acc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802ad3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802ada:	eb 1f                	jmp    802afb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802adc:	83 ec 08             	sub    $0x8,%esp
  802adf:	ff 75 e8             	pushl  -0x18(%ebp)
  802ae2:	8d 45 14             	lea    0x14(%ebp),%eax
  802ae5:	50                   	push   %eax
  802ae6:	e8 e7 fb ff ff       	call   8026d2 <getuint>
  802aeb:	83 c4 10             	add    $0x10,%esp
  802aee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802af1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802af4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802afb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802aff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b02:	83 ec 04             	sub    $0x4,%esp
  802b05:	52                   	push   %edx
  802b06:	ff 75 e4             	pushl  -0x1c(%ebp)
  802b09:	50                   	push   %eax
  802b0a:	ff 75 f4             	pushl  -0xc(%ebp)
  802b0d:	ff 75 f0             	pushl  -0x10(%ebp)
  802b10:	ff 75 0c             	pushl  0xc(%ebp)
  802b13:	ff 75 08             	pushl  0x8(%ebp)
  802b16:	e8 00 fb ff ff       	call   80261b <printnum>
  802b1b:	83 c4 20             	add    $0x20,%esp
			break;
  802b1e:	eb 46                	jmp    802b66 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802b20:	83 ec 08             	sub    $0x8,%esp
  802b23:	ff 75 0c             	pushl  0xc(%ebp)
  802b26:	53                   	push   %ebx
  802b27:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2a:	ff d0                	call   *%eax
  802b2c:	83 c4 10             	add    $0x10,%esp
			break;
  802b2f:	eb 35                	jmp    802b66 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802b31:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  802b38:	eb 2c                	jmp    802b66 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802b3a:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  802b41:	eb 23                	jmp    802b66 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802b43:	83 ec 08             	sub    $0x8,%esp
  802b46:	ff 75 0c             	pushl  0xc(%ebp)
  802b49:	6a 25                	push   $0x25
  802b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4e:	ff d0                	call   *%eax
  802b50:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802b53:	ff 4d 10             	decl   0x10(%ebp)
  802b56:	eb 03                	jmp    802b5b <vprintfmt+0x3c3>
  802b58:	ff 4d 10             	decl   0x10(%ebp)
  802b5b:	8b 45 10             	mov    0x10(%ebp),%eax
  802b5e:	48                   	dec    %eax
  802b5f:	8a 00                	mov    (%eax),%al
  802b61:	3c 25                	cmp    $0x25,%al
  802b63:	75 f3                	jne    802b58 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802b65:	90                   	nop
		}
	}
  802b66:	e9 35 fc ff ff       	jmp    8027a0 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802b6b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802b6c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802b6f:	5b                   	pop    %ebx
  802b70:	5e                   	pop    %esi
  802b71:	5d                   	pop    %ebp
  802b72:	c3                   	ret    

00802b73 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802b73:	55                   	push   %ebp
  802b74:	89 e5                	mov    %esp,%ebp
  802b76:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802b79:	8d 45 10             	lea    0x10(%ebp),%eax
  802b7c:	83 c0 04             	add    $0x4,%eax
  802b7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802b82:	8b 45 10             	mov    0x10(%ebp),%eax
  802b85:	ff 75 f4             	pushl  -0xc(%ebp)
  802b88:	50                   	push   %eax
  802b89:	ff 75 0c             	pushl  0xc(%ebp)
  802b8c:	ff 75 08             	pushl  0x8(%ebp)
  802b8f:	e8 04 fc ff ff       	call   802798 <vprintfmt>
  802b94:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802b97:	90                   	nop
  802b98:	c9                   	leave  
  802b99:	c3                   	ret    

00802b9a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802b9a:	55                   	push   %ebp
  802b9b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802b9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba0:	8b 40 08             	mov    0x8(%eax),%eax
  802ba3:	8d 50 01             	lea    0x1(%eax),%edx
  802ba6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba9:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802bac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802baf:	8b 10                	mov    (%eax),%edx
  802bb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bb4:	8b 40 04             	mov    0x4(%eax),%eax
  802bb7:	39 c2                	cmp    %eax,%edx
  802bb9:	73 12                	jae    802bcd <sprintputch+0x33>
		*b->buf++ = ch;
  802bbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bbe:	8b 00                	mov    (%eax),%eax
  802bc0:	8d 48 01             	lea    0x1(%eax),%ecx
  802bc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bc6:	89 0a                	mov    %ecx,(%edx)
  802bc8:	8b 55 08             	mov    0x8(%ebp),%edx
  802bcb:	88 10                	mov    %dl,(%eax)
}
  802bcd:	90                   	nop
  802bce:	5d                   	pop    %ebp
  802bcf:	c3                   	ret    

00802bd0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802bd0:	55                   	push   %ebp
  802bd1:	89 e5                	mov    %esp,%ebp
  802bd3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802bd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802bdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bdf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802be2:	8b 45 08             	mov    0x8(%ebp),%eax
  802be5:	01 d0                	add    %edx,%eax
  802be7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802bea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802bf1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf5:	74 06                	je     802bfd <vsnprintf+0x2d>
  802bf7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bfb:	7f 07                	jg     802c04 <vsnprintf+0x34>
		return -E_INVAL;
  802bfd:	b8 03 00 00 00       	mov    $0x3,%eax
  802c02:	eb 20                	jmp    802c24 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802c04:	ff 75 14             	pushl  0x14(%ebp)
  802c07:	ff 75 10             	pushl  0x10(%ebp)
  802c0a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802c0d:	50                   	push   %eax
  802c0e:	68 9a 2b 80 00       	push   $0x802b9a
  802c13:	e8 80 fb ff ff       	call   802798 <vprintfmt>
  802c18:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802c1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802c21:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802c24:	c9                   	leave  
  802c25:	c3                   	ret    

00802c26 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802c26:	55                   	push   %ebp
  802c27:	89 e5                	mov    %esp,%ebp
  802c29:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802c2c:	8d 45 10             	lea    0x10(%ebp),%eax
  802c2f:	83 c0 04             	add    $0x4,%eax
  802c32:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802c35:	8b 45 10             	mov    0x10(%ebp),%eax
  802c38:	ff 75 f4             	pushl  -0xc(%ebp)
  802c3b:	50                   	push   %eax
  802c3c:	ff 75 0c             	pushl  0xc(%ebp)
  802c3f:	ff 75 08             	pushl  0x8(%ebp)
  802c42:	e8 89 ff ff ff       	call   802bd0 <vsnprintf>
  802c47:	83 c4 10             	add    $0x10,%esp
  802c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802c4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802c50:	c9                   	leave  
  802c51:	c3                   	ret    

00802c52 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802c52:	55                   	push   %ebp
  802c53:	89 e5                	mov    %esp,%ebp
  802c55:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802c58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c5f:	eb 06                	jmp    802c67 <strlen+0x15>
		n++;
  802c61:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802c64:	ff 45 08             	incl   0x8(%ebp)
  802c67:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6a:	8a 00                	mov    (%eax),%al
  802c6c:	84 c0                	test   %al,%al
  802c6e:	75 f1                	jne    802c61 <strlen+0xf>
		n++;
	return n;
  802c70:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c73:	c9                   	leave  
  802c74:	c3                   	ret    

00802c75 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802c75:	55                   	push   %ebp
  802c76:	89 e5                	mov    %esp,%ebp
  802c78:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c82:	eb 09                	jmp    802c8d <strnlen+0x18>
		n++;
  802c84:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c87:	ff 45 08             	incl   0x8(%ebp)
  802c8a:	ff 4d 0c             	decl   0xc(%ebp)
  802c8d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c91:	74 09                	je     802c9c <strnlen+0x27>
  802c93:	8b 45 08             	mov    0x8(%ebp),%eax
  802c96:	8a 00                	mov    (%eax),%al
  802c98:	84 c0                	test   %al,%al
  802c9a:	75 e8                	jne    802c84 <strnlen+0xf>
		n++;
	return n;
  802c9c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c9f:	c9                   	leave  
  802ca0:	c3                   	ret    

00802ca1 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802ca1:	55                   	push   %ebp
  802ca2:	89 e5                	mov    %esp,%ebp
  802ca4:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  802caa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802cad:	90                   	nop
  802cae:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb1:	8d 50 01             	lea    0x1(%eax),%edx
  802cb4:	89 55 08             	mov    %edx,0x8(%ebp)
  802cb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cba:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cbd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802cc0:	8a 12                	mov    (%edx),%dl
  802cc2:	88 10                	mov    %dl,(%eax)
  802cc4:	8a 00                	mov    (%eax),%al
  802cc6:	84 c0                	test   %al,%al
  802cc8:	75 e4                	jne    802cae <strcpy+0xd>
		/* do nothing */;
	return ret;
  802cca:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802ccd:	c9                   	leave  
  802cce:	c3                   	ret    

00802ccf <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802ccf:	55                   	push   %ebp
  802cd0:	89 e5                	mov    %esp,%ebp
  802cd2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802cdb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802ce2:	eb 1f                	jmp    802d03 <strncpy+0x34>
		*dst++ = *src;
  802ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce7:	8d 50 01             	lea    0x1(%eax),%edx
  802cea:	89 55 08             	mov    %edx,0x8(%ebp)
  802ced:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cf0:	8a 12                	mov    (%edx),%dl
  802cf2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802cf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf7:	8a 00                	mov    (%eax),%al
  802cf9:	84 c0                	test   %al,%al
  802cfb:	74 03                	je     802d00 <strncpy+0x31>
			src++;
  802cfd:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802d00:	ff 45 fc             	incl   -0x4(%ebp)
  802d03:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d06:	3b 45 10             	cmp    0x10(%ebp),%eax
  802d09:	72 d9                	jb     802ce4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802d0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d0e:	c9                   	leave  
  802d0f:	c3                   	ret    

00802d10 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802d10:	55                   	push   %ebp
  802d11:	89 e5                	mov    %esp,%ebp
  802d13:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802d16:	8b 45 08             	mov    0x8(%ebp),%eax
  802d19:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802d1c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d20:	74 30                	je     802d52 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802d22:	eb 16                	jmp    802d3a <strlcpy+0x2a>
			*dst++ = *src++;
  802d24:	8b 45 08             	mov    0x8(%ebp),%eax
  802d27:	8d 50 01             	lea    0x1(%eax),%edx
  802d2a:	89 55 08             	mov    %edx,0x8(%ebp)
  802d2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d30:	8d 4a 01             	lea    0x1(%edx),%ecx
  802d33:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802d36:	8a 12                	mov    (%edx),%dl
  802d38:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802d3a:	ff 4d 10             	decl   0x10(%ebp)
  802d3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d41:	74 09                	je     802d4c <strlcpy+0x3c>
  802d43:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d46:	8a 00                	mov    (%eax),%al
  802d48:	84 c0                	test   %al,%al
  802d4a:	75 d8                	jne    802d24 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802d52:	8b 55 08             	mov    0x8(%ebp),%edx
  802d55:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d58:	29 c2                	sub    %eax,%edx
  802d5a:	89 d0                	mov    %edx,%eax
}
  802d5c:	c9                   	leave  
  802d5d:	c3                   	ret    

00802d5e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802d5e:	55                   	push   %ebp
  802d5f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802d61:	eb 06                	jmp    802d69 <strcmp+0xb>
		p++, q++;
  802d63:	ff 45 08             	incl   0x8(%ebp)
  802d66:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802d69:	8b 45 08             	mov    0x8(%ebp),%eax
  802d6c:	8a 00                	mov    (%eax),%al
  802d6e:	84 c0                	test   %al,%al
  802d70:	74 0e                	je     802d80 <strcmp+0x22>
  802d72:	8b 45 08             	mov    0x8(%ebp),%eax
  802d75:	8a 10                	mov    (%eax),%dl
  802d77:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d7a:	8a 00                	mov    (%eax),%al
  802d7c:	38 c2                	cmp    %al,%dl
  802d7e:	74 e3                	je     802d63 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802d80:	8b 45 08             	mov    0x8(%ebp),%eax
  802d83:	8a 00                	mov    (%eax),%al
  802d85:	0f b6 d0             	movzbl %al,%edx
  802d88:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d8b:	8a 00                	mov    (%eax),%al
  802d8d:	0f b6 c0             	movzbl %al,%eax
  802d90:	29 c2                	sub    %eax,%edx
  802d92:	89 d0                	mov    %edx,%eax
}
  802d94:	5d                   	pop    %ebp
  802d95:	c3                   	ret    

00802d96 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802d96:	55                   	push   %ebp
  802d97:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802d99:	eb 09                	jmp    802da4 <strncmp+0xe>
		n--, p++, q++;
  802d9b:	ff 4d 10             	decl   0x10(%ebp)
  802d9e:	ff 45 08             	incl   0x8(%ebp)
  802da1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802da4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802da8:	74 17                	je     802dc1 <strncmp+0x2b>
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	8a 00                	mov    (%eax),%al
  802daf:	84 c0                	test   %al,%al
  802db1:	74 0e                	je     802dc1 <strncmp+0x2b>
  802db3:	8b 45 08             	mov    0x8(%ebp),%eax
  802db6:	8a 10                	mov    (%eax),%dl
  802db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dbb:	8a 00                	mov    (%eax),%al
  802dbd:	38 c2                	cmp    %al,%dl
  802dbf:	74 da                	je     802d9b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802dc1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dc5:	75 07                	jne    802dce <strncmp+0x38>
		return 0;
  802dc7:	b8 00 00 00 00       	mov    $0x0,%eax
  802dcc:	eb 14                	jmp    802de2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802dce:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd1:	8a 00                	mov    (%eax),%al
  802dd3:	0f b6 d0             	movzbl %al,%edx
  802dd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd9:	8a 00                	mov    (%eax),%al
  802ddb:	0f b6 c0             	movzbl %al,%eax
  802dde:	29 c2                	sub    %eax,%edx
  802de0:	89 d0                	mov    %edx,%eax
}
  802de2:	5d                   	pop    %ebp
  802de3:	c3                   	ret    

00802de4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802de4:	55                   	push   %ebp
  802de5:	89 e5                	mov    %esp,%ebp
  802de7:	83 ec 04             	sub    $0x4,%esp
  802dea:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ded:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802df0:	eb 12                	jmp    802e04 <strchr+0x20>
		if (*s == c)
  802df2:	8b 45 08             	mov    0x8(%ebp),%eax
  802df5:	8a 00                	mov    (%eax),%al
  802df7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802dfa:	75 05                	jne    802e01 <strchr+0x1d>
			return (char *) s;
  802dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802dff:	eb 11                	jmp    802e12 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802e01:	ff 45 08             	incl   0x8(%ebp)
  802e04:	8b 45 08             	mov    0x8(%ebp),%eax
  802e07:	8a 00                	mov    (%eax),%al
  802e09:	84 c0                	test   %al,%al
  802e0b:	75 e5                	jne    802df2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802e0d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802e12:	c9                   	leave  
  802e13:	c3                   	ret    

00802e14 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802e14:	55                   	push   %ebp
  802e15:	89 e5                	mov    %esp,%ebp
  802e17:	83 ec 04             	sub    $0x4,%esp
  802e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e1d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802e20:	eb 0d                	jmp    802e2f <strfind+0x1b>
		if (*s == c)
  802e22:	8b 45 08             	mov    0x8(%ebp),%eax
  802e25:	8a 00                	mov    (%eax),%al
  802e27:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802e2a:	74 0e                	je     802e3a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802e2c:	ff 45 08             	incl   0x8(%ebp)
  802e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e32:	8a 00                	mov    (%eax),%al
  802e34:	84 c0                	test   %al,%al
  802e36:	75 ea                	jne    802e22 <strfind+0xe>
  802e38:	eb 01                	jmp    802e3b <strfind+0x27>
		if (*s == c)
			break;
  802e3a:	90                   	nop
	return (char *) s;
  802e3b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802e3e:	c9                   	leave  
  802e3f:	c3                   	ret    

00802e40 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802e40:	55                   	push   %ebp
  802e41:	89 e5                	mov    %esp,%ebp
  802e43:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802e46:	8b 45 08             	mov    0x8(%ebp),%eax
  802e49:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802e4c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802e50:	76 63                	jbe    802eb5 <memset+0x75>
		uint64 data_block = c;
  802e52:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e55:	99                   	cltd   
  802e56:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802e59:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802e5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e62:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802e66:	c1 e0 08             	shl    $0x8,%eax
  802e69:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e6c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e72:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e75:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802e79:	c1 e0 10             	shl    $0x10,%eax
  802e7c:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e7f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e88:	89 c2                	mov    %eax,%edx
  802e8a:	b8 00 00 00 00       	mov    $0x0,%eax
  802e8f:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e92:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802e95:	eb 18                	jmp    802eaf <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802e97:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e9a:	8d 41 08             	lea    0x8(%ecx),%eax
  802e9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802ea0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea6:	89 01                	mov    %eax,(%ecx)
  802ea8:	89 51 04             	mov    %edx,0x4(%ecx)
  802eab:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802eaf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802eb3:	77 e2                	ja     802e97 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802eb5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802eb9:	74 23                	je     802ede <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802ebb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ebe:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802ec1:	eb 0e                	jmp    802ed1 <memset+0x91>
			*p8++ = (uint8)c;
  802ec3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ec6:	8d 50 01             	lea    0x1(%eax),%edx
  802ec9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802ecc:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ecf:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802ed1:	8b 45 10             	mov    0x10(%ebp),%eax
  802ed4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed7:	89 55 10             	mov    %edx,0x10(%ebp)
  802eda:	85 c0                	test   %eax,%eax
  802edc:	75 e5                	jne    802ec3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802ede:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ee1:	c9                   	leave  
  802ee2:	c3                   	ret    

00802ee3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802ee3:	55                   	push   %ebp
  802ee4:	89 e5                	mov    %esp,%ebp
  802ee6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802ee9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802eef:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802ef5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802ef9:	76 24                	jbe    802f1f <memcpy+0x3c>
		while(n >= 8){
  802efb:	eb 1c                	jmp    802f19 <memcpy+0x36>
			*d64 = *s64;
  802efd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f00:	8b 50 04             	mov    0x4(%eax),%edx
  802f03:	8b 00                	mov    (%eax),%eax
  802f05:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802f08:	89 01                	mov    %eax,(%ecx)
  802f0a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802f0d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802f11:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802f15:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802f19:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802f1d:	77 de                	ja     802efd <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802f1f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f23:	74 31                	je     802f56 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802f25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f28:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802f2b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802f31:	eb 16                	jmp    802f49 <memcpy+0x66>
			*d8++ = *s8++;
  802f33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f36:	8d 50 01             	lea    0x1(%eax),%edx
  802f39:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802f3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f3f:	8d 4a 01             	lea    0x1(%edx),%ecx
  802f42:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802f45:	8a 12                	mov    (%edx),%dl
  802f47:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802f49:	8b 45 10             	mov    0x10(%ebp),%eax
  802f4c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f4f:	89 55 10             	mov    %edx,0x10(%ebp)
  802f52:	85 c0                	test   %eax,%eax
  802f54:	75 dd                	jne    802f33 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802f56:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802f59:	c9                   	leave  
  802f5a:	c3                   	ret    

00802f5b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802f5b:	55                   	push   %ebp
  802f5c:	89 e5                	mov    %esp,%ebp
  802f5e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802f61:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f64:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802f67:	8b 45 08             	mov    0x8(%ebp),%eax
  802f6a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802f6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f70:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f73:	73 50                	jae    802fc5 <memmove+0x6a>
  802f75:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f78:	8b 45 10             	mov    0x10(%ebp),%eax
  802f7b:	01 d0                	add    %edx,%eax
  802f7d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f80:	76 43                	jbe    802fc5 <memmove+0x6a>
		s += n;
  802f82:	8b 45 10             	mov    0x10(%ebp),%eax
  802f85:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802f88:	8b 45 10             	mov    0x10(%ebp),%eax
  802f8b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802f8e:	eb 10                	jmp    802fa0 <memmove+0x45>
			*--d = *--s;
  802f90:	ff 4d f8             	decl   -0x8(%ebp)
  802f93:	ff 4d fc             	decl   -0x4(%ebp)
  802f96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f99:	8a 10                	mov    (%eax),%dl
  802f9b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f9e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802fa0:	8b 45 10             	mov    0x10(%ebp),%eax
  802fa3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fa6:	89 55 10             	mov    %edx,0x10(%ebp)
  802fa9:	85 c0                	test   %eax,%eax
  802fab:	75 e3                	jne    802f90 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802fad:	eb 23                	jmp    802fd2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802faf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fb2:	8d 50 01             	lea    0x1(%eax),%edx
  802fb5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802fb8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fbb:	8d 4a 01             	lea    0x1(%edx),%ecx
  802fbe:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802fc1:	8a 12                	mov    (%edx),%dl
  802fc3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802fc5:	8b 45 10             	mov    0x10(%ebp),%eax
  802fc8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fcb:	89 55 10             	mov    %edx,0x10(%ebp)
  802fce:	85 c0                	test   %eax,%eax
  802fd0:	75 dd                	jne    802faf <memmove+0x54>
			*d++ = *s++;

	return dst;
  802fd2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802fd5:	c9                   	leave  
  802fd6:	c3                   	ret    

00802fd7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802fd7:	55                   	push   %ebp
  802fd8:	89 e5                	mov    %esp,%ebp
  802fda:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802fe3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802fe9:	eb 2a                	jmp    803015 <memcmp+0x3e>
		if (*s1 != *s2)
  802feb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fee:	8a 10                	mov    (%eax),%dl
  802ff0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ff3:	8a 00                	mov    (%eax),%al
  802ff5:	38 c2                	cmp    %al,%dl
  802ff7:	74 16                	je     80300f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802ff9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ffc:	8a 00                	mov    (%eax),%al
  802ffe:	0f b6 d0             	movzbl %al,%edx
  803001:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803004:	8a 00                	mov    (%eax),%al
  803006:	0f b6 c0             	movzbl %al,%eax
  803009:	29 c2                	sub    %eax,%edx
  80300b:	89 d0                	mov    %edx,%eax
  80300d:	eb 18                	jmp    803027 <memcmp+0x50>
		s1++, s2++;
  80300f:	ff 45 fc             	incl   -0x4(%ebp)
  803012:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  803015:	8b 45 10             	mov    0x10(%ebp),%eax
  803018:	8d 50 ff             	lea    -0x1(%eax),%edx
  80301b:	89 55 10             	mov    %edx,0x10(%ebp)
  80301e:	85 c0                	test   %eax,%eax
  803020:	75 c9                	jne    802feb <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  803022:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803027:	c9                   	leave  
  803028:	c3                   	ret    

00803029 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  803029:	55                   	push   %ebp
  80302a:	89 e5                	mov    %esp,%ebp
  80302c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80302f:	8b 55 08             	mov    0x8(%ebp),%edx
  803032:	8b 45 10             	mov    0x10(%ebp),%eax
  803035:	01 d0                	add    %edx,%eax
  803037:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80303a:	eb 15                	jmp    803051 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80303c:	8b 45 08             	mov    0x8(%ebp),%eax
  80303f:	8a 00                	mov    (%eax),%al
  803041:	0f b6 d0             	movzbl %al,%edx
  803044:	8b 45 0c             	mov    0xc(%ebp),%eax
  803047:	0f b6 c0             	movzbl %al,%eax
  80304a:	39 c2                	cmp    %eax,%edx
  80304c:	74 0d                	je     80305b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80304e:	ff 45 08             	incl   0x8(%ebp)
  803051:	8b 45 08             	mov    0x8(%ebp),%eax
  803054:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803057:	72 e3                	jb     80303c <memfind+0x13>
  803059:	eb 01                	jmp    80305c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80305b:	90                   	nop
	return (void *) s;
  80305c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80305f:	c9                   	leave  
  803060:	c3                   	ret    

00803061 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  803061:	55                   	push   %ebp
  803062:	89 e5                	mov    %esp,%ebp
  803064:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  803067:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80306e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  803075:	eb 03                	jmp    80307a <strtol+0x19>
		s++;
  803077:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80307a:	8b 45 08             	mov    0x8(%ebp),%eax
  80307d:	8a 00                	mov    (%eax),%al
  80307f:	3c 20                	cmp    $0x20,%al
  803081:	74 f4                	je     803077 <strtol+0x16>
  803083:	8b 45 08             	mov    0x8(%ebp),%eax
  803086:	8a 00                	mov    (%eax),%al
  803088:	3c 09                	cmp    $0x9,%al
  80308a:	74 eb                	je     803077 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80308c:	8b 45 08             	mov    0x8(%ebp),%eax
  80308f:	8a 00                	mov    (%eax),%al
  803091:	3c 2b                	cmp    $0x2b,%al
  803093:	75 05                	jne    80309a <strtol+0x39>
		s++;
  803095:	ff 45 08             	incl   0x8(%ebp)
  803098:	eb 13                	jmp    8030ad <strtol+0x4c>
	else if (*s == '-')
  80309a:	8b 45 08             	mov    0x8(%ebp),%eax
  80309d:	8a 00                	mov    (%eax),%al
  80309f:	3c 2d                	cmp    $0x2d,%al
  8030a1:	75 0a                	jne    8030ad <strtol+0x4c>
		s++, neg = 1;
  8030a3:	ff 45 08             	incl   0x8(%ebp)
  8030a6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8030ad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030b1:	74 06                	je     8030b9 <strtol+0x58>
  8030b3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8030b7:	75 20                	jne    8030d9 <strtol+0x78>
  8030b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bc:	8a 00                	mov    (%eax),%al
  8030be:	3c 30                	cmp    $0x30,%al
  8030c0:	75 17                	jne    8030d9 <strtol+0x78>
  8030c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c5:	40                   	inc    %eax
  8030c6:	8a 00                	mov    (%eax),%al
  8030c8:	3c 78                	cmp    $0x78,%al
  8030ca:	75 0d                	jne    8030d9 <strtol+0x78>
		s += 2, base = 16;
  8030cc:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8030d0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8030d7:	eb 28                	jmp    803101 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8030d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030dd:	75 15                	jne    8030f4 <strtol+0x93>
  8030df:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e2:	8a 00                	mov    (%eax),%al
  8030e4:	3c 30                	cmp    $0x30,%al
  8030e6:	75 0c                	jne    8030f4 <strtol+0x93>
		s++, base = 8;
  8030e8:	ff 45 08             	incl   0x8(%ebp)
  8030eb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8030f2:	eb 0d                	jmp    803101 <strtol+0xa0>
	else if (base == 0)
  8030f4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030f8:	75 07                	jne    803101 <strtol+0xa0>
		base = 10;
  8030fa:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  803101:	8b 45 08             	mov    0x8(%ebp),%eax
  803104:	8a 00                	mov    (%eax),%al
  803106:	3c 2f                	cmp    $0x2f,%al
  803108:	7e 19                	jle    803123 <strtol+0xc2>
  80310a:	8b 45 08             	mov    0x8(%ebp),%eax
  80310d:	8a 00                	mov    (%eax),%al
  80310f:	3c 39                	cmp    $0x39,%al
  803111:	7f 10                	jg     803123 <strtol+0xc2>
			dig = *s - '0';
  803113:	8b 45 08             	mov    0x8(%ebp),%eax
  803116:	8a 00                	mov    (%eax),%al
  803118:	0f be c0             	movsbl %al,%eax
  80311b:	83 e8 30             	sub    $0x30,%eax
  80311e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803121:	eb 42                	jmp    803165 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  803123:	8b 45 08             	mov    0x8(%ebp),%eax
  803126:	8a 00                	mov    (%eax),%al
  803128:	3c 60                	cmp    $0x60,%al
  80312a:	7e 19                	jle    803145 <strtol+0xe4>
  80312c:	8b 45 08             	mov    0x8(%ebp),%eax
  80312f:	8a 00                	mov    (%eax),%al
  803131:	3c 7a                	cmp    $0x7a,%al
  803133:	7f 10                	jg     803145 <strtol+0xe4>
			dig = *s - 'a' + 10;
  803135:	8b 45 08             	mov    0x8(%ebp),%eax
  803138:	8a 00                	mov    (%eax),%al
  80313a:	0f be c0             	movsbl %al,%eax
  80313d:	83 e8 57             	sub    $0x57,%eax
  803140:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803143:	eb 20                	jmp    803165 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  803145:	8b 45 08             	mov    0x8(%ebp),%eax
  803148:	8a 00                	mov    (%eax),%al
  80314a:	3c 40                	cmp    $0x40,%al
  80314c:	7e 39                	jle    803187 <strtol+0x126>
  80314e:	8b 45 08             	mov    0x8(%ebp),%eax
  803151:	8a 00                	mov    (%eax),%al
  803153:	3c 5a                	cmp    $0x5a,%al
  803155:	7f 30                	jg     803187 <strtol+0x126>
			dig = *s - 'A' + 10;
  803157:	8b 45 08             	mov    0x8(%ebp),%eax
  80315a:	8a 00                	mov    (%eax),%al
  80315c:	0f be c0             	movsbl %al,%eax
  80315f:	83 e8 37             	sub    $0x37,%eax
  803162:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  803165:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803168:	3b 45 10             	cmp    0x10(%ebp),%eax
  80316b:	7d 19                	jge    803186 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80316d:	ff 45 08             	incl   0x8(%ebp)
  803170:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803173:	0f af 45 10          	imul   0x10(%ebp),%eax
  803177:	89 c2                	mov    %eax,%edx
  803179:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317c:	01 d0                	add    %edx,%eax
  80317e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  803181:	e9 7b ff ff ff       	jmp    803101 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  803186:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  803187:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80318b:	74 08                	je     803195 <strtol+0x134>
		*endptr = (char *) s;
  80318d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803190:	8b 55 08             	mov    0x8(%ebp),%edx
  803193:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  803195:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  803199:	74 07                	je     8031a2 <strtol+0x141>
  80319b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80319e:	f7 d8                	neg    %eax
  8031a0:	eb 03                	jmp    8031a5 <strtol+0x144>
  8031a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031a5:	c9                   	leave  
  8031a6:	c3                   	ret    

008031a7 <ltostr>:

void
ltostr(long value, char *str)
{
  8031a7:	55                   	push   %ebp
  8031a8:	89 e5                	mov    %esp,%ebp
  8031aa:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8031ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8031b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8031bb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031bf:	79 13                	jns    8031d4 <ltostr+0x2d>
	{
		neg = 1;
  8031c1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8031c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031cb:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8031ce:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8031d1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8031d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8031d7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8031dc:	99                   	cltd   
  8031dd:	f7 f9                	idiv   %ecx
  8031df:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8031e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8031e5:	8d 50 01             	lea    0x1(%eax),%edx
  8031e8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8031eb:	89 c2                	mov    %eax,%edx
  8031ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031f0:	01 d0                	add    %edx,%eax
  8031f2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8031f5:	83 c2 30             	add    $0x30,%edx
  8031f8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8031fa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8031fd:	b8 67 66 66 66       	mov    $0x66666667,%eax
  803202:	f7 e9                	imul   %ecx
  803204:	c1 fa 02             	sar    $0x2,%edx
  803207:	89 c8                	mov    %ecx,%eax
  803209:	c1 f8 1f             	sar    $0x1f,%eax
  80320c:	29 c2                	sub    %eax,%edx
  80320e:	89 d0                	mov    %edx,%eax
  803210:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  803213:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803217:	75 bb                	jne    8031d4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  803219:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  803220:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803223:	48                   	dec    %eax
  803224:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  803227:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80322b:	74 3d                	je     80326a <ltostr+0xc3>
		start = 1 ;
  80322d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  803234:	eb 34                	jmp    80326a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  803236:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803239:	8b 45 0c             	mov    0xc(%ebp),%eax
  80323c:	01 d0                	add    %edx,%eax
  80323e:	8a 00                	mov    (%eax),%al
  803240:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  803243:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803246:	8b 45 0c             	mov    0xc(%ebp),%eax
  803249:	01 c2                	add    %eax,%edx
  80324b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80324e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803251:	01 c8                	add    %ecx,%eax
  803253:	8a 00                	mov    (%eax),%al
  803255:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  803257:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80325a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80325d:	01 c2                	add    %eax,%edx
  80325f:	8a 45 eb             	mov    -0x15(%ebp),%al
  803262:	88 02                	mov    %al,(%edx)
		start++ ;
  803264:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  803267:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80326a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80326d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803270:	7c c4                	jl     803236 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  803272:	8b 55 f8             	mov    -0x8(%ebp),%edx
  803275:	8b 45 0c             	mov    0xc(%ebp),%eax
  803278:	01 d0                	add    %edx,%eax
  80327a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80327d:	90                   	nop
  80327e:	c9                   	leave  
  80327f:	c3                   	ret    

00803280 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  803280:	55                   	push   %ebp
  803281:	89 e5                	mov    %esp,%ebp
  803283:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  803286:	ff 75 08             	pushl  0x8(%ebp)
  803289:	e8 c4 f9 ff ff       	call   802c52 <strlen>
  80328e:	83 c4 04             	add    $0x4,%esp
  803291:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  803294:	ff 75 0c             	pushl  0xc(%ebp)
  803297:	e8 b6 f9 ff ff       	call   802c52 <strlen>
  80329c:	83 c4 04             	add    $0x4,%esp
  80329f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8032a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8032a9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8032b0:	eb 17                	jmp    8032c9 <strcconcat+0x49>
		final[s] = str1[s] ;
  8032b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8032b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8032b8:	01 c2                	add    %eax,%edx
  8032ba:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8032bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c0:	01 c8                	add    %ecx,%eax
  8032c2:	8a 00                	mov    (%eax),%al
  8032c4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8032c6:	ff 45 fc             	incl   -0x4(%ebp)
  8032c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032cc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032cf:	7c e1                	jl     8032b2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8032d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8032d8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8032df:	eb 1f                	jmp    803300 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8032e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032e4:	8d 50 01             	lea    0x1(%eax),%edx
  8032e7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8032ea:	89 c2                	mov    %eax,%edx
  8032ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8032ef:	01 c2                	add    %eax,%edx
  8032f1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8032f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032f7:	01 c8                	add    %ecx,%eax
  8032f9:	8a 00                	mov    (%eax),%al
  8032fb:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8032fd:	ff 45 f8             	incl   -0x8(%ebp)
  803300:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803303:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803306:	7c d9                	jl     8032e1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803308:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80330b:	8b 45 10             	mov    0x10(%ebp),%eax
  80330e:	01 d0                	add    %edx,%eax
  803310:	c6 00 00             	movb   $0x0,(%eax)
}
  803313:	90                   	nop
  803314:	c9                   	leave  
  803315:	c3                   	ret    

00803316 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803316:	55                   	push   %ebp
  803317:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803319:	8b 45 14             	mov    0x14(%ebp),%eax
  80331c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803322:	8b 45 14             	mov    0x14(%ebp),%eax
  803325:	8b 00                	mov    (%eax),%eax
  803327:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80332e:	8b 45 10             	mov    0x10(%ebp),%eax
  803331:	01 d0                	add    %edx,%eax
  803333:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803339:	eb 0c                	jmp    803347 <strsplit+0x31>
			*string++ = 0;
  80333b:	8b 45 08             	mov    0x8(%ebp),%eax
  80333e:	8d 50 01             	lea    0x1(%eax),%edx
  803341:	89 55 08             	mov    %edx,0x8(%ebp)
  803344:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803347:	8b 45 08             	mov    0x8(%ebp),%eax
  80334a:	8a 00                	mov    (%eax),%al
  80334c:	84 c0                	test   %al,%al
  80334e:	74 18                	je     803368 <strsplit+0x52>
  803350:	8b 45 08             	mov    0x8(%ebp),%eax
  803353:	8a 00                	mov    (%eax),%al
  803355:	0f be c0             	movsbl %al,%eax
  803358:	50                   	push   %eax
  803359:	ff 75 0c             	pushl  0xc(%ebp)
  80335c:	e8 83 fa ff ff       	call   802de4 <strchr>
  803361:	83 c4 08             	add    $0x8,%esp
  803364:	85 c0                	test   %eax,%eax
  803366:	75 d3                	jne    80333b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  803368:	8b 45 08             	mov    0x8(%ebp),%eax
  80336b:	8a 00                	mov    (%eax),%al
  80336d:	84 c0                	test   %al,%al
  80336f:	74 5a                	je     8033cb <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803371:	8b 45 14             	mov    0x14(%ebp),%eax
  803374:	8b 00                	mov    (%eax),%eax
  803376:	83 f8 0f             	cmp    $0xf,%eax
  803379:	75 07                	jne    803382 <strsplit+0x6c>
		{
			return 0;
  80337b:	b8 00 00 00 00       	mov    $0x0,%eax
  803380:	eb 66                	jmp    8033e8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  803382:	8b 45 14             	mov    0x14(%ebp),%eax
  803385:	8b 00                	mov    (%eax),%eax
  803387:	8d 48 01             	lea    0x1(%eax),%ecx
  80338a:	8b 55 14             	mov    0x14(%ebp),%edx
  80338d:	89 0a                	mov    %ecx,(%edx)
  80338f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803396:	8b 45 10             	mov    0x10(%ebp),%eax
  803399:	01 c2                	add    %eax,%edx
  80339b:	8b 45 08             	mov    0x8(%ebp),%eax
  80339e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8033a0:	eb 03                	jmp    8033a5 <strsplit+0x8f>
			string++;
  8033a2:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8033a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8033a8:	8a 00                	mov    (%eax),%al
  8033aa:	84 c0                	test   %al,%al
  8033ac:	74 8b                	je     803339 <strsplit+0x23>
  8033ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8033b1:	8a 00                	mov    (%eax),%al
  8033b3:	0f be c0             	movsbl %al,%eax
  8033b6:	50                   	push   %eax
  8033b7:	ff 75 0c             	pushl  0xc(%ebp)
  8033ba:	e8 25 fa ff ff       	call   802de4 <strchr>
  8033bf:	83 c4 08             	add    $0x8,%esp
  8033c2:	85 c0                	test   %eax,%eax
  8033c4:	74 dc                	je     8033a2 <strsplit+0x8c>
			string++;
	}
  8033c6:	e9 6e ff ff ff       	jmp    803339 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8033cb:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8033cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8033cf:	8b 00                	mov    (%eax),%eax
  8033d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8033d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8033db:	01 d0                	add    %edx,%eax
  8033dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8033e3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8033e8:	c9                   	leave  
  8033e9:	c3                   	ret    

008033ea <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8033ea:	55                   	push   %ebp
  8033eb:	89 e5                	mov    %esp,%ebp
  8033ed:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8033f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8033f3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8033f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8033fd:	eb 4a                	jmp    803449 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8033ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803402:	8b 45 08             	mov    0x8(%ebp),%eax
  803405:	01 c2                	add    %eax,%edx
  803407:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80340a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80340d:	01 c8                	add    %ecx,%eax
  80340f:	8a 00                	mov    (%eax),%al
  803411:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803413:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803416:	8b 45 0c             	mov    0xc(%ebp),%eax
  803419:	01 d0                	add    %edx,%eax
  80341b:	8a 00                	mov    (%eax),%al
  80341d:	3c 40                	cmp    $0x40,%al
  80341f:	7e 25                	jle    803446 <str2lower+0x5c>
  803421:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803424:	8b 45 0c             	mov    0xc(%ebp),%eax
  803427:	01 d0                	add    %edx,%eax
  803429:	8a 00                	mov    (%eax),%al
  80342b:	3c 5a                	cmp    $0x5a,%al
  80342d:	7f 17                	jg     803446 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80342f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803432:	8b 45 08             	mov    0x8(%ebp),%eax
  803435:	01 d0                	add    %edx,%eax
  803437:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80343a:	8b 55 08             	mov    0x8(%ebp),%edx
  80343d:	01 ca                	add    %ecx,%edx
  80343f:	8a 12                	mov    (%edx),%dl
  803441:	83 c2 20             	add    $0x20,%edx
  803444:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803446:	ff 45 fc             	incl   -0x4(%ebp)
  803449:	ff 75 0c             	pushl  0xc(%ebp)
  80344c:	e8 01 f8 ff ff       	call   802c52 <strlen>
  803451:	83 c4 04             	add    $0x4,%esp
  803454:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803457:	7f a6                	jg     8033ff <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803459:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80345c:	c9                   	leave  
  80345d:	c3                   	ret    

0080345e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80345e:	55                   	push   %ebp
  80345f:	89 e5                	mov    %esp,%ebp
  803461:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  803464:	a1 10 70 80 00       	mov    0x807010,%eax
  803469:	85 c0                	test   %eax,%eax
  80346b:	74 2d                	je     80349a <uheap_init+0x3c>
	{
		buddy_init();
  80346d:	e8 3c 0d 00 00       	call   8041ae <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803472:	e8 e6 0b 00 00       	call   80405d <sys_get_uheap_strategy>
  803477:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  80347c:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  803483:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803486:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  80348d:	00 00 80 
		__firstTimeFlag = 0;
  803490:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  803497:	00 00 00 
	}
}
  80349a:	90                   	nop
  80349b:	c9                   	leave  
  80349c:	c3                   	ret    

0080349d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80349d:	55                   	push   %ebp
  80349e:	89 e5                	mov    %esp,%ebp
  8034a0:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8034a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8034a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8034ac:	05 00 00 00 80       	add    $0x80000000,%eax
  8034b1:	c1 e8 0c             	shr    $0xc,%eax
  8034b4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8034b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8034ba:	c9                   	leave  
  8034bb:	c3                   	ret    

008034bc <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8034bc:	55                   	push   %ebp
  8034bd:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8034bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8034c2:	05 00 00 08 00       	add    $0x80000,%eax
  8034c7:	c1 e0 0c             	shl    $0xc,%eax
}
  8034ca:	5d                   	pop    %ebp
  8034cb:	c3                   	ret    

008034cc <uremgap>:

void uremgap(uint32 curgap)
{
  8034cc:	55                   	push   %ebp
  8034cd:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8034cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8034d2:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034d9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034de:	74 1d                	je     8034fd <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8034e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8034e3:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8034ed:	8b 14 95 80 73 a4 00 	mov    0xa47380(,%edx,4),%edx
  8034f4:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
  8034fb:	eb 0f                	jmp    80350c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8034fd:	8b 45 08             	mov    0x8(%ebp),%eax
  803500:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803507:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  80350c:	8b 45 08             	mov    0x8(%ebp),%eax
  80350f:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803516:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80351b:	74 1d                	je     80353a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80351d:	8b 45 08             	mov    0x8(%ebp),%eax
  803520:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803527:	8b 55 08             	mov    0x8(%ebp),%edx
  80352a:	8b 14 95 60 73 9c 00 	mov    0x9c7360(,%edx,4),%edx
  803531:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
  803538:	eb 0f                	jmp    803549 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80353a:	8b 45 08             	mov    0x8(%ebp),%eax
  80353d:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803544:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  803549:	8b 45 08             	mov    0x8(%ebp),%eax
  80354c:	c7 04 85 60 73 9c 00 	movl   $0xa0000000,0x9c7360(,%eax,4)
  803553:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  803557:	8b 45 08             	mov    0x8(%ebp),%eax
  80355a:	c7 04 85 80 73 a4 00 	movl   $0xa0000000,0xa47380(,%eax,4)
  803561:	00 00 00 a0 
}
  803565:	90                   	nop
  803566:	5d                   	pop    %ebp
  803567:	c3                   	ret    

00803568 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  803568:	55                   	push   %ebp
  803569:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80356b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80356e:	8b 55 08             	mov    0x8(%ebp),%edx
  803571:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)

    if (idxafter == UMAXXING)
  803578:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80357f:	75 1a                	jne    80359b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  803581:	8b 15 08 70 80 00    	mov    0x807008,%edx
  803587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80358a:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
        UFirstGap = curgap;
  803591:	8b 45 0c             	mov    0xc(%ebp),%eax
  803594:	a3 08 70 80 00       	mov    %eax,0x807008
  803599:	eb 21                	jmp    8035bc <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80359b:	8b 45 08             	mov    0x8(%ebp),%eax
  80359e:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  8035a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035a8:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
        unext[idxafter] = curgap;
  8035af:	8b 45 08             	mov    0x8(%ebp),%eax
  8035b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035b5:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8035bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035bf:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8035c6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8035cb:	74 16                	je     8035e3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8035cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035d0:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8035d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035da:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
    else
        ULastGap = curgap;
}
  8035e1:	eb 08                	jmp    8035eb <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8035e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035e6:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  8035eb:	90                   	nop
  8035ec:	5d                   	pop    %ebp
  8035ed:	c3                   	ret    

008035ee <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8035ee:	55                   	push   %ebp
  8035ef:	89 e5                	mov    %esp,%ebp
  8035f1:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8035f4:	83 ec 0c             	sub    $0xc,%esp
  8035f7:	68 00 10 00 00       	push   $0x1000
  8035fc:	e8 6a 00 00 00       	call   80366b <malloc>
  803601:	83 c4 10             	add    $0x10,%esp
  803604:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803607:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80360b:	75 07                	jne    803614 <create_buddy_space+0x26>
  80360d:	b8 00 00 00 00       	mov    $0x0,%eax
  803612:	eb 22                	jmp    803636 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803614:	83 ec 0c             	sub    $0xc,%esp
  803617:	ff 75 f4             	pushl  -0xc(%ebp)
  80361a:	e8 7e fe ff ff       	call   80349d <ugetindex>
  80361f:	83 c4 10             	add    $0x10,%esp
  803622:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803625:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803628:	c7 04 85 a0 73 ac 00 	movl   $0x1,0xac73a0(,%eax,4)
  80362f:	01 00 00 00 
	return va;
  803633:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803636:	c9                   	leave  
  803637:	c3                   	ret    

00803638 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803638:	55                   	push   %ebp
  803639:	89 e5                	mov    %esp,%ebp
  80363b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80363e:	ff 75 08             	pushl  0x8(%ebp)
  803641:	e8 57 fe ff ff       	call   80349d <ugetindex>
  803646:	83 c4 04             	add    $0x4,%esp
  803649:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80364c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80364f:	c7 04 85 a0 73 ac 00 	movl   $0x0,0xac73a0(,%eax,4)
  803656:	00 00 00 00 
	free(va);
  80365a:	83 ec 0c             	sub    $0xc,%esp
  80365d:	ff 75 08             	pushl  0x8(%ebp)
  803660:	e8 50 02 00 00       	call   8038b5 <free>
  803665:	83 c4 10             	add    $0x10,%esp
}
  803668:	90                   	nop
  803669:	c9                   	leave  
  80366a:	c3                   	ret    

0080366b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80366b:	55                   	push   %ebp
  80366c:	89 e5                	mov    %esp,%ebp
  80366e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803671:	e8 e8 fd ff ff       	call   80345e <uheap_init>
	if (size == 0) return NULL ;
  803676:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80367a:	75 0a                	jne    803686 <malloc+0x1b>
  80367c:	b8 00 00 00 00       	mov    $0x0,%eax
  803681:	e9 2d 02 00 00       	jmp    8038b3 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803686:	8b 45 08             	mov    0x8(%ebp),%eax
  803689:	83 c0 0a             	add    $0xa,%eax
  80368c:	3d 00 08 00 00       	cmp    $0x800,%eax
  803691:	77 13                	ja     8036a6 <malloc+0x3b>
  803693:	83 ec 0c             	sub    $0xc,%esp
  803696:	ff 75 08             	pushl  0x8(%ebp)
  803699:	e8 ca 0b 00 00       	call   804268 <alloc_block>
  80369e:	83 c4 10             	add    $0x10,%esp
  8036a1:	e9 0d 02 00 00       	jmp    8038b3 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8036a6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8036ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8036b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036b3:	01 d0                	add    %edx,%eax
  8036b5:	48                   	dec    %eax
  8036b6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8036b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036bc:	ba 00 00 00 00       	mov    $0x0,%edx
  8036c1:	f7 75 ec             	divl   -0x14(%ebp)
  8036c4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036c7:	29 d0                	sub    %edx,%eax
  8036c9:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8036cc:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8036d3:	76 0a                	jbe    8036df <malloc+0x74>
  8036d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8036da:	e9 d4 01 00 00       	jmp    8038b3 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8036df:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8036e6:	a1 08 70 80 00       	mov    0x807008,%eax
  8036eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8036ee:	eb 4b                	jmp    80373b <malloc+0xd0>
	{
		if(usz[cur] == size){
  8036f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036f3:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8036fa:	3b 45 08             	cmp    0x8(%ebp),%eax
  8036fd:	75 08                	jne    803707 <malloc+0x9c>
			mx = cur;
  8036ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803702:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803705:	eb 3d                	jmp    803744 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803707:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80370e:	74 18                	je     803728 <malloc+0xbd>
  803710:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803713:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  80371a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80371d:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803724:	39 c2                	cmp    %eax,%edx
  803726:	73 06                	jae    80372e <malloc+0xc3>
  803728:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80372b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80372e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803731:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803738:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80373b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803742:	75 ac                	jne    8036f0 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803744:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80374b:	0f 84 a3 00 00 00    	je     8037f4 <malloc+0x189>
  803751:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803754:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80375b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80375e:	0f 86 90 00 00 00    	jbe    8037f4 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  803764:	83 ec 0c             	sub    $0xc,%esp
  803767:	ff 75 f0             	pushl  -0x10(%ebp)
  80376a:	e8 4d fd ff ff       	call   8034bc <ugetaddr>
  80376f:	83 c4 10             	add    $0x10,%esp
  803772:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803775:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803778:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80377f:	2b 45 08             	sub    0x8(%ebp),%eax
  803782:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803785:	8b 45 08             	mov    0x8(%ebp),%eax
  803788:	c1 e8 0c             	shr    $0xc,%eax
  80378b:	89 c2                	mov    %eax,%edx
  80378d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803790:	01 d0                	add    %edx,%eax
  803792:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803795:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803798:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80379f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8037a2:	83 ec 0c             	sub    $0xc,%esp
  8037a5:	ff 75 f0             	pushl  -0x10(%ebp)
  8037a8:	e8 1f fd ff ff       	call   8034cc <uremgap>
  8037ad:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8037b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8037b6:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		usz[newadd] = newsz;
  8037bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8037c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8037c3:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		uaddgap(prv, newadd);
  8037ca:	83 ec 08             	sub    $0x8,%esp
  8037cd:	ff 75 dc             	pushl  -0x24(%ebp)
  8037d0:	ff 75 d8             	pushl  -0x28(%ebp)
  8037d3:	e8 90 fd ff ff       	call   803568 <uaddgap>
  8037d8:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8037db:	83 ec 08             	sub    $0x8,%esp
  8037de:	ff 75 08             	pushl  0x8(%ebp)
  8037e1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8037e4:	e8 a9 09 00 00       	call   804192 <sys_allocate_user_mem>
  8037e9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8037ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037ef:	e9 bf 00 00 00       	jmp    8038b3 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8037f4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8037fb:	74 51                	je     80384e <malloc+0x1e3>
  8037fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803800:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803807:	3b 45 08             	cmp    0x8(%ebp),%eax
  80380a:	75 42                	jne    80384e <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80380c:	83 ec 0c             	sub    $0xc,%esp
  80380f:	ff 75 f0             	pushl  -0x10(%ebp)
  803812:	e8 a5 fc ff ff       	call   8034bc <ugetaddr>
  803817:	83 c4 10             	add    $0x10,%esp
  80381a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80381d:	83 ec 0c             	sub    $0xc,%esp
  803820:	ff 75 f0             	pushl  -0x10(%ebp)
  803823:	e8 a4 fc ff ff       	call   8034cc <uremgap>
  803828:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80382b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80382e:	8b 55 08             	mov    0x8(%ebp),%edx
  803831:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803838:	83 ec 08             	sub    $0x8,%esp
  80383b:	ff 75 08             	pushl  0x8(%ebp)
  80383e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803841:	e8 4c 09 00 00       	call   804192 <sys_allocate_user_mem>
  803846:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803849:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80384c:	eb 65                	jmp    8038b3 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80384e:	a1 54 72 94 00       	mov    0x947254,%eax
  803853:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803858:	29 c2                	sub    %eax,%edx
  80385a:	89 d0                	mov    %edx,%eax
  80385c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80385f:	73 07                	jae    803868 <malloc+0x1fd>
  803861:	b8 00 00 00 00       	mov    $0x0,%eax
  803866:	eb 4b                	jmp    8038b3 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  803868:	a1 54 72 94 00       	mov    0x947254,%eax
  80386d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  803870:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803873:	83 ec 0c             	sub    $0xc,%esp
  803876:	50                   	push   %eax
  803877:	e8 21 fc ff ff       	call   80349d <ugetindex>
  80387c:	83 c4 10             	add    $0x10,%esp
  80387f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803882:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803885:	8b 55 08             	mov    0x8(%ebp),%edx
  803888:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		uheapPageAllocBreak += size;
  80388f:	8b 15 54 72 94 00    	mov    0x947254,%edx
  803895:	8b 45 08             	mov    0x8(%ebp),%eax
  803898:	01 d0                	add    %edx,%eax
  80389a:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  80389f:	83 ec 08             	sub    $0x8,%esp
  8038a2:	ff 75 08             	pushl  0x8(%ebp)
  8038a5:	ff 75 d0             	pushl  -0x30(%ebp)
  8038a8:	e8 e5 08 00 00       	call   804192 <sys_allocate_user_mem>
  8038ad:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8038b0:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8038b3:	c9                   	leave  
  8038b4:	c3                   	ret    

008038b5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8038b5:	55                   	push   %ebp
  8038b6:	89 e5                	mov    %esp,%ebp
  8038b8:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8038bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8038be:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8038c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038c4:	85 c0                	test   %eax,%eax
  8038c6:	0f 89 fd 01 00 00    	jns    803ac9 <free+0x214>
  8038cc:	a1 54 72 94 00       	mov    0x947254,%eax
  8038d1:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8038d4:	0f 83 ef 01 00 00    	jae    803ac9 <free+0x214>
  8038da:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8038de:	0f 84 e5 01 00 00    	je     803ac9 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8038e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038e7:	50                   	push   %eax
  8038e8:	e8 b0 fb ff ff       	call   80349d <ugetindex>
  8038ed:	83 c4 04             	add    $0x4,%esp
  8038f0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8038f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8038f6:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8038fd:	85 c0                	test   %eax,%eax
  8038ff:	74 13                	je     803914 <free+0x5f>
		free_block(virtual_address);
  803901:	83 ec 0c             	sub    $0xc,%esp
  803904:	ff 75 08             	pushl  0x8(%ebp)
  803907:	e8 12 0e 00 00       	call   80471e <free_block>
  80390c:	83 c4 10             	add    $0x10,%esp
		return;
  80390f:	e9 b9 01 00 00       	jmp    803acd <free+0x218>
	}
	uint32 size = usz[index];
  803914:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803917:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80391e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803921:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803924:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803927:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80392e:	a1 08 70 80 00       	mov    0x807008,%eax
  803933:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803936:	eb 1b                	jmp    803953 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803938:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80393b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80393e:	73 1e                	jae    80395e <free+0xa9>
  803940:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803943:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803946:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803949:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803950:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803953:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80395a:	75 dc                	jne    803938 <free+0x83>
  80395c:	eb 01                	jmp    80395f <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80395e:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80395f:	83 ec 08             	sub    $0x8,%esp
  803962:	ff 75 e0             	pushl  -0x20(%ebp)
  803965:	ff 75 f0             	pushl  -0x10(%ebp)
  803968:	e8 fb fb ff ff       	call   803568 <uaddgap>
  80396d:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  803970:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803973:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80397a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80397d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803980:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803987:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80398a:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803991:	74 55                	je     8039e8 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803993:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803996:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80399d:	c1 e8 0c             	shr    $0xc,%eax
  8039a0:	89 c2                	mov    %eax,%edx
  8039a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039a5:	01 d0                	add    %edx,%eax
  8039a7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8039aa:	75 3c                	jne    8039e8 <free+0x133>
			usz[cur] += usz[nxt];
  8039ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039af:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  8039b6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039b9:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039c0:	01 c2                	add    %eax,%edx
  8039c2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039c5:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
			usz[nxt] = 0;
  8039cc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039cf:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  8039d6:	00 00 00 00 
			uremgap(nxt);
  8039da:	83 ec 0c             	sub    $0xc,%esp
  8039dd:	ff 75 dc             	pushl  -0x24(%ebp)
  8039e0:	e8 e7 fa ff ff       	call   8034cc <uremgap>
  8039e5:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8039e8:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8039ef:	74 5b                	je     803a4c <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8039f1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039f4:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039fb:	c1 e8 0c             	shr    $0xc,%eax
  8039fe:	89 c2                	mov    %eax,%edx
  803a00:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a03:	01 d0                	add    %edx,%eax
  803a05:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803a08:	75 42                	jne    803a4c <free+0x197>
			usz[prv] += usz[cur];
  803a0a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a0d:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  803a14:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a17:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803a1e:	01 c2                	add    %eax,%edx
  803a20:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a23:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
			usz[cur] = 0;
  803a2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a2d:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803a34:	00 00 00 00 
			uremgap(cur);
  803a38:	83 ec 0c             	sub    $0xc,%esp
  803a3b:	ff 75 e0             	pushl  -0x20(%ebp)
  803a3e:	e8 89 fa ff ff       	call   8034cc <uremgap>
  803a43:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803a46:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a49:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803a4c:	83 ec 08             	sub    $0x8,%esp
  803a4f:	ff 75 e4             	pushl  -0x1c(%ebp)
  803a52:	ff 75 ec             	pushl  -0x14(%ebp)
  803a55:	e8 1c 07 00 00       	call   804176 <sys_free_user_mem>
  803a5a:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803a5d:	eb 5c                	jmp    803abb <free+0x206>
		uint32 tmp = ULastGap;
  803a5f:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803a64:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803a67:	83 ec 0c             	sub    $0xc,%esp
  803a6a:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a6d:	e8 4a fa ff ff       	call   8034bc <ugetaddr>
  803a72:	83 c4 10             	add    $0x10,%esp
  803a75:	89 c2                	mov    %eax,%edx
  803a77:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a7a:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803a81:	01 c2                	add    %eax,%edx
  803a83:	a1 54 72 94 00       	mov    0x947254,%eax
  803a88:	39 c2                	cmp    %eax,%edx
  803a8a:	75 40                	jne    803acc <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803a8c:	83 ec 0c             	sub    $0xc,%esp
  803a8f:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a92:	e8 25 fa ff ff       	call   8034bc <ugetaddr>
  803a97:	83 c4 10             	add    $0x10,%esp
  803a9a:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  803a9f:	83 ec 0c             	sub    $0xc,%esp
  803aa2:	ff 75 d4             	pushl  -0x2c(%ebp)
  803aa5:	e8 22 fa ff ff       	call   8034cc <uremgap>
  803aaa:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803aad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ab0:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803ab7:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803abb:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803ac0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803ac5:	75 98                	jne    803a5f <free+0x1aa>
  803ac7:	eb 04                	jmp    803acd <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803ac9:	90                   	nop
  803aca:	eb 01                	jmp    803acd <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803acc:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803acd:	c9                   	leave  
  803ace:	c3                   	ret    

00803acf <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803acf:	55                   	push   %ebp
  803ad0:	89 e5                	mov    %esp,%ebp
  803ad2:	83 ec 38             	sub    $0x38,%esp
  803ad5:	8b 45 10             	mov    0x10(%ebp),%eax
  803ad8:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803adb:	e8 7e f9 ff ff       	call   80345e <uheap_init>
	if (size == 0) return NULL ;
  803ae0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803ae4:	75 0a                	jne    803af0 <smalloc+0x21>
  803ae6:	b8 00 00 00 00       	mov    $0x0,%eax
  803aeb:	e9 87 00 00 00       	jmp    803b77 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803af0:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803af7:	8b 55 0c             	mov    0xc(%ebp),%edx
  803afa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803afd:	01 d0                	add    %edx,%eax
  803aff:	48                   	dec    %eax
  803b00:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803b03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b06:	ba 00 00 00 00       	mov    $0x0,%edx
  803b0b:	f7 75 f4             	divl   -0xc(%ebp)
  803b0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b11:	29 d0                	sub    %edx,%eax
  803b13:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803b16:	83 ec 0c             	sub    $0xc,%esp
  803b19:	ff 75 ec             	pushl  -0x14(%ebp)
  803b1c:	e8 4a fb ff ff       	call   80366b <malloc>
  803b21:	83 c4 10             	add    $0x10,%esp
  803b24:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803b27:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b2b:	75 07                	jne    803b34 <smalloc+0x65>
  803b2d:	b8 00 00 00 00       	mov    $0x0,%eax
  803b32:	eb 43                	jmp    803b77 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803b34:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803b38:	ff 75 e8             	pushl  -0x18(%ebp)
  803b3b:	50                   	push   %eax
  803b3c:	ff 75 0c             	pushl  0xc(%ebp)
  803b3f:	ff 75 08             	pushl  0x8(%ebp)
  803b42:	e8 eb 02 00 00       	call   803e32 <sys_create_shared_object>
  803b47:	83 c4 10             	add    $0x10,%esp
  803b4a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803b4d:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803b51:	74 0c                	je     803b5f <smalloc+0x90>
  803b53:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803b57:	74 06                	je     803b5f <smalloc+0x90>
  803b59:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803b5d:	75 15                	jne    803b74 <smalloc+0xa5>
		free(va);
  803b5f:	83 ec 0c             	sub    $0xc,%esp
  803b62:	ff 75 e8             	pushl  -0x18(%ebp)
  803b65:	e8 4b fd ff ff       	call   8038b5 <free>
  803b6a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803b6d:	b8 00 00 00 00       	mov    $0x0,%eax
  803b72:	eb 03                	jmp    803b77 <smalloc+0xa8>
	}
	return va;
  803b74:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803b77:	c9                   	leave  
  803b78:	c3                   	ret    

00803b79 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803b79:	55                   	push   %ebp
  803b7a:	89 e5                	mov    %esp,%ebp
  803b7c:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803b7f:	e8 da f8 ff ff       	call   80345e <uheap_init>
	//==============================================================
	int size = 0;
  803b84:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  803b8e:	83 ec 04             	sub    $0x4,%esp
  803b91:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803b94:	52                   	push   %edx
  803b95:	ff 75 0c             	pushl  0xc(%ebp)
  803b98:	50                   	push   %eax
  803b99:	e8 be 02 00 00       	call   803e5c <sys_get_share_info>
  803b9e:	83 c4 10             	add    $0x10,%esp
  803ba1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803ba4:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803ba8:	75 07                	jne    803bb1 <sget+0x38>
  803baa:	b8 00 00 00 00       	mov    $0x0,%eax
  803baf:	eb 6b                	jmp    803c1c <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  803bb1:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803bb8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bbb:	89 c2                	mov    %eax,%edx
  803bbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803bc0:	01 d0                	add    %edx,%eax
  803bc2:	48                   	dec    %eax
  803bc3:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803bc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bc9:	ba 00 00 00 00       	mov    $0x0,%edx
  803bce:	f7 75 f0             	divl   -0x10(%ebp)
  803bd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bd4:	29 d0                	sub    %edx,%eax
  803bd6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803bd9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bdc:	83 ec 0c             	sub    $0xc,%esp
  803bdf:	50                   	push   %eax
  803be0:	e8 86 fa ff ff       	call   80366b <malloc>
  803be5:	83 c4 10             	add    $0x10,%esp
  803be8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803beb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bef:	75 07                	jne    803bf8 <sget+0x7f>
  803bf1:	b8 00 00 00 00       	mov    $0x0,%eax
  803bf6:	eb 24                	jmp    803c1c <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803bf8:	83 ec 08             	sub    $0x8,%esp
  803bfb:	ff 75 e8             	pushl  -0x18(%ebp)
  803bfe:	ff 75 f4             	pushl  -0xc(%ebp)
  803c01:	e8 74 02 00 00       	call   803e7a <sys_get_shared_object>
  803c06:	83 c4 10             	add    $0x10,%esp
  803c09:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803c0c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803c10:	75 05                	jne    803c17 <sget+0x9e>
  803c12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803c15:	eb 05                	jmp    803c1c <sget+0xa3>
	else return NULL;
  803c17:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803c1c:	c9                   	leave  
  803c1d:	c3                   	ret    

00803c1e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803c1e:	55                   	push   %ebp
  803c1f:	89 e5                	mov    %esp,%ebp
  803c21:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803c24:	83 ec 04             	sub    $0x4,%esp
  803c27:	68 68 63 80 00       	push   $0x806368
  803c2c:	68 0f 01 00 00       	push   $0x10f
  803c31:	68 8c 63 80 00       	push   $0x80638c
  803c36:	e8 70 e6 ff ff       	call   8022ab <_panic>

00803c3b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803c3b:	55                   	push   %ebp
  803c3c:	89 e5                	mov    %esp,%ebp
  803c3e:	57                   	push   %edi
  803c3f:	56                   	push   %esi
  803c40:	53                   	push   %ebx
  803c41:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803c44:	8b 45 08             	mov    0x8(%ebp),%eax
  803c47:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c4a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c4d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803c50:	8b 7d 18             	mov    0x18(%ebp),%edi
  803c53:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803c56:	cd 30                	int    $0x30
  803c58:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803c5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803c5e:	83 c4 10             	add    $0x10,%esp
  803c61:	5b                   	pop    %ebx
  803c62:	5e                   	pop    %esi
  803c63:	5f                   	pop    %edi
  803c64:	5d                   	pop    %ebp
  803c65:	c3                   	ret    

00803c66 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803c66:	55                   	push   %ebp
  803c67:	89 e5                	mov    %esp,%ebp
  803c69:	83 ec 04             	sub    $0x4,%esp
  803c6c:	8b 45 10             	mov    0x10(%ebp),%eax
  803c6f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803c72:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c75:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c79:	8b 45 08             	mov    0x8(%ebp),%eax
  803c7c:	6a 00                	push   $0x0
  803c7e:	51                   	push   %ecx
  803c7f:	52                   	push   %edx
  803c80:	ff 75 0c             	pushl  0xc(%ebp)
  803c83:	50                   	push   %eax
  803c84:	6a 00                	push   $0x0
  803c86:	e8 b0 ff ff ff       	call   803c3b <syscall>
  803c8b:	83 c4 18             	add    $0x18,%esp
}
  803c8e:	90                   	nop
  803c8f:	c9                   	leave  
  803c90:	c3                   	ret    

00803c91 <sys_cgetc>:

int
sys_cgetc(void)
{
  803c91:	55                   	push   %ebp
  803c92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803c94:	6a 00                	push   $0x0
  803c96:	6a 00                	push   $0x0
  803c98:	6a 00                	push   $0x0
  803c9a:	6a 00                	push   $0x0
  803c9c:	6a 00                	push   $0x0
  803c9e:	6a 02                	push   $0x2
  803ca0:	e8 96 ff ff ff       	call   803c3b <syscall>
  803ca5:	83 c4 18             	add    $0x18,%esp
}
  803ca8:	c9                   	leave  
  803ca9:	c3                   	ret    

00803caa <sys_lock_cons>:

void sys_lock_cons(void)
{
  803caa:	55                   	push   %ebp
  803cab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803cad:	6a 00                	push   $0x0
  803caf:	6a 00                	push   $0x0
  803cb1:	6a 00                	push   $0x0
  803cb3:	6a 00                	push   $0x0
  803cb5:	6a 00                	push   $0x0
  803cb7:	6a 03                	push   $0x3
  803cb9:	e8 7d ff ff ff       	call   803c3b <syscall>
  803cbe:	83 c4 18             	add    $0x18,%esp
}
  803cc1:	90                   	nop
  803cc2:	c9                   	leave  
  803cc3:	c3                   	ret    

00803cc4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803cc4:	55                   	push   %ebp
  803cc5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803cc7:	6a 00                	push   $0x0
  803cc9:	6a 00                	push   $0x0
  803ccb:	6a 00                	push   $0x0
  803ccd:	6a 00                	push   $0x0
  803ccf:	6a 00                	push   $0x0
  803cd1:	6a 04                	push   $0x4
  803cd3:	e8 63 ff ff ff       	call   803c3b <syscall>
  803cd8:	83 c4 18             	add    $0x18,%esp
}
  803cdb:	90                   	nop
  803cdc:	c9                   	leave  
  803cdd:	c3                   	ret    

00803cde <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803cde:	55                   	push   %ebp
  803cdf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803ce1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  803ce7:	6a 00                	push   $0x0
  803ce9:	6a 00                	push   $0x0
  803ceb:	6a 00                	push   $0x0
  803ced:	52                   	push   %edx
  803cee:	50                   	push   %eax
  803cef:	6a 08                	push   $0x8
  803cf1:	e8 45 ff ff ff       	call   803c3b <syscall>
  803cf6:	83 c4 18             	add    $0x18,%esp
}
  803cf9:	c9                   	leave  
  803cfa:	c3                   	ret    

00803cfb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803cfb:	55                   	push   %ebp
  803cfc:	89 e5                	mov    %esp,%ebp
  803cfe:	56                   	push   %esi
  803cff:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803d00:	8b 75 18             	mov    0x18(%ebp),%esi
  803d03:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803d06:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803d09:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  803d0f:	56                   	push   %esi
  803d10:	53                   	push   %ebx
  803d11:	51                   	push   %ecx
  803d12:	52                   	push   %edx
  803d13:	50                   	push   %eax
  803d14:	6a 09                	push   $0x9
  803d16:	e8 20 ff ff ff       	call   803c3b <syscall>
  803d1b:	83 c4 18             	add    $0x18,%esp
}
  803d1e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803d21:	5b                   	pop    %ebx
  803d22:	5e                   	pop    %esi
  803d23:	5d                   	pop    %ebp
  803d24:	c3                   	ret    

00803d25 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803d25:	55                   	push   %ebp
  803d26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803d28:	6a 00                	push   $0x0
  803d2a:	6a 00                	push   $0x0
  803d2c:	6a 00                	push   $0x0
  803d2e:	6a 00                	push   $0x0
  803d30:	ff 75 08             	pushl  0x8(%ebp)
  803d33:	6a 0a                	push   $0xa
  803d35:	e8 01 ff ff ff       	call   803c3b <syscall>
  803d3a:	83 c4 18             	add    $0x18,%esp
}
  803d3d:	c9                   	leave  
  803d3e:	c3                   	ret    

00803d3f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803d3f:	55                   	push   %ebp
  803d40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803d42:	6a 00                	push   $0x0
  803d44:	6a 00                	push   $0x0
  803d46:	6a 00                	push   $0x0
  803d48:	ff 75 0c             	pushl  0xc(%ebp)
  803d4b:	ff 75 08             	pushl  0x8(%ebp)
  803d4e:	6a 0b                	push   $0xb
  803d50:	e8 e6 fe ff ff       	call   803c3b <syscall>
  803d55:	83 c4 18             	add    $0x18,%esp
}
  803d58:	c9                   	leave  
  803d59:	c3                   	ret    

00803d5a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803d5a:	55                   	push   %ebp
  803d5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803d5d:	6a 00                	push   $0x0
  803d5f:	6a 00                	push   $0x0
  803d61:	6a 00                	push   $0x0
  803d63:	6a 00                	push   $0x0
  803d65:	6a 00                	push   $0x0
  803d67:	6a 0c                	push   $0xc
  803d69:	e8 cd fe ff ff       	call   803c3b <syscall>
  803d6e:	83 c4 18             	add    $0x18,%esp
}
  803d71:	c9                   	leave  
  803d72:	c3                   	ret    

00803d73 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803d73:	55                   	push   %ebp
  803d74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803d76:	6a 00                	push   $0x0
  803d78:	6a 00                	push   $0x0
  803d7a:	6a 00                	push   $0x0
  803d7c:	6a 00                	push   $0x0
  803d7e:	6a 00                	push   $0x0
  803d80:	6a 0d                	push   $0xd
  803d82:	e8 b4 fe ff ff       	call   803c3b <syscall>
  803d87:	83 c4 18             	add    $0x18,%esp
}
  803d8a:	c9                   	leave  
  803d8b:	c3                   	ret    

00803d8c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803d8c:	55                   	push   %ebp
  803d8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803d8f:	6a 00                	push   $0x0
  803d91:	6a 00                	push   $0x0
  803d93:	6a 00                	push   $0x0
  803d95:	6a 00                	push   $0x0
  803d97:	6a 00                	push   $0x0
  803d99:	6a 0e                	push   $0xe
  803d9b:	e8 9b fe ff ff       	call   803c3b <syscall>
  803da0:	83 c4 18             	add    $0x18,%esp
}
  803da3:	c9                   	leave  
  803da4:	c3                   	ret    

00803da5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803da5:	55                   	push   %ebp
  803da6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803da8:	6a 00                	push   $0x0
  803daa:	6a 00                	push   $0x0
  803dac:	6a 00                	push   $0x0
  803dae:	6a 00                	push   $0x0
  803db0:	6a 00                	push   $0x0
  803db2:	6a 0f                	push   $0xf
  803db4:	e8 82 fe ff ff       	call   803c3b <syscall>
  803db9:	83 c4 18             	add    $0x18,%esp
}
  803dbc:	c9                   	leave  
  803dbd:	c3                   	ret    

00803dbe <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803dbe:	55                   	push   %ebp
  803dbf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803dc1:	6a 00                	push   $0x0
  803dc3:	6a 00                	push   $0x0
  803dc5:	6a 00                	push   $0x0
  803dc7:	6a 00                	push   $0x0
  803dc9:	ff 75 08             	pushl  0x8(%ebp)
  803dcc:	6a 10                	push   $0x10
  803dce:	e8 68 fe ff ff       	call   803c3b <syscall>
  803dd3:	83 c4 18             	add    $0x18,%esp
}
  803dd6:	c9                   	leave  
  803dd7:	c3                   	ret    

00803dd8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803dd8:	55                   	push   %ebp
  803dd9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803ddb:	6a 00                	push   $0x0
  803ddd:	6a 00                	push   $0x0
  803ddf:	6a 00                	push   $0x0
  803de1:	6a 00                	push   $0x0
  803de3:	6a 00                	push   $0x0
  803de5:	6a 11                	push   $0x11
  803de7:	e8 4f fe ff ff       	call   803c3b <syscall>
  803dec:	83 c4 18             	add    $0x18,%esp
}
  803def:	90                   	nop
  803df0:	c9                   	leave  
  803df1:	c3                   	ret    

00803df2 <sys_cputc>:

void
sys_cputc(const char c)
{
  803df2:	55                   	push   %ebp
  803df3:	89 e5                	mov    %esp,%ebp
  803df5:	83 ec 04             	sub    $0x4,%esp
  803df8:	8b 45 08             	mov    0x8(%ebp),%eax
  803dfb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803dfe:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803e02:	6a 00                	push   $0x0
  803e04:	6a 00                	push   $0x0
  803e06:	6a 00                	push   $0x0
  803e08:	6a 00                	push   $0x0
  803e0a:	50                   	push   %eax
  803e0b:	6a 01                	push   $0x1
  803e0d:	e8 29 fe ff ff       	call   803c3b <syscall>
  803e12:	83 c4 18             	add    $0x18,%esp
}
  803e15:	90                   	nop
  803e16:	c9                   	leave  
  803e17:	c3                   	ret    

00803e18 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803e18:	55                   	push   %ebp
  803e19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803e1b:	6a 00                	push   $0x0
  803e1d:	6a 00                	push   $0x0
  803e1f:	6a 00                	push   $0x0
  803e21:	6a 00                	push   $0x0
  803e23:	6a 00                	push   $0x0
  803e25:	6a 14                	push   $0x14
  803e27:	e8 0f fe ff ff       	call   803c3b <syscall>
  803e2c:	83 c4 18             	add    $0x18,%esp
}
  803e2f:	90                   	nop
  803e30:	c9                   	leave  
  803e31:	c3                   	ret    

00803e32 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803e32:	55                   	push   %ebp
  803e33:	89 e5                	mov    %esp,%ebp
  803e35:	83 ec 04             	sub    $0x4,%esp
  803e38:	8b 45 10             	mov    0x10(%ebp),%eax
  803e3b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803e3e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e41:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803e45:	8b 45 08             	mov    0x8(%ebp),%eax
  803e48:	6a 00                	push   $0x0
  803e4a:	51                   	push   %ecx
  803e4b:	52                   	push   %edx
  803e4c:	ff 75 0c             	pushl  0xc(%ebp)
  803e4f:	50                   	push   %eax
  803e50:	6a 15                	push   $0x15
  803e52:	e8 e4 fd ff ff       	call   803c3b <syscall>
  803e57:	83 c4 18             	add    $0x18,%esp
}
  803e5a:	c9                   	leave  
  803e5b:	c3                   	ret    

00803e5c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803e5c:	55                   	push   %ebp
  803e5d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803e5f:	8b 55 10             	mov    0x10(%ebp),%edx
  803e62:	8b 45 0c             	mov    0xc(%ebp),%eax
  803e65:	6a 00                	push   $0x0
  803e67:	6a 00                	push   $0x0
  803e69:	52                   	push   %edx
  803e6a:	50                   	push   %eax
  803e6b:	ff 75 08             	pushl  0x8(%ebp)
  803e6e:	6a 16                	push   $0x16
  803e70:	e8 c6 fd ff ff       	call   803c3b <syscall>
  803e75:	83 c4 18             	add    $0x18,%esp
}
  803e78:	c9                   	leave  
  803e79:	c3                   	ret    

00803e7a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803e7a:	55                   	push   %ebp
  803e7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e80:	8b 45 08             	mov    0x8(%ebp),%eax
  803e83:	6a 00                	push   $0x0
  803e85:	6a 00                	push   $0x0
  803e87:	6a 00                	push   $0x0
  803e89:	52                   	push   %edx
  803e8a:	50                   	push   %eax
  803e8b:	6a 17                	push   $0x17
  803e8d:	e8 a9 fd ff ff       	call   803c3b <syscall>
  803e92:	83 c4 18             	add    $0x18,%esp
}
  803e95:	c9                   	leave  
  803e96:	c3                   	ret    

00803e97 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803e97:	55                   	push   %ebp
  803e98:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  803ea0:	6a 00                	push   $0x0
  803ea2:	6a 00                	push   $0x0
  803ea4:	6a 00                	push   $0x0
  803ea6:	52                   	push   %edx
  803ea7:	50                   	push   %eax
  803ea8:	6a 18                	push   $0x18
  803eaa:	e8 8c fd ff ff       	call   803c3b <syscall>
  803eaf:	83 c4 18             	add    $0x18,%esp
}
  803eb2:	c9                   	leave  
  803eb3:	c3                   	ret    

00803eb4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803eb4:	55                   	push   %ebp
  803eb5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  803eba:	6a 00                	push   $0x0
  803ebc:	ff 75 14             	pushl  0x14(%ebp)
  803ebf:	ff 75 10             	pushl  0x10(%ebp)
  803ec2:	ff 75 0c             	pushl  0xc(%ebp)
  803ec5:	50                   	push   %eax
  803ec6:	6a 19                	push   $0x19
  803ec8:	e8 6e fd ff ff       	call   803c3b <syscall>
  803ecd:	83 c4 18             	add    $0x18,%esp
}
  803ed0:	c9                   	leave  
  803ed1:	c3                   	ret    

00803ed2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803ed2:	55                   	push   %ebp
  803ed3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803ed5:	8b 45 08             	mov    0x8(%ebp),%eax
  803ed8:	6a 00                	push   $0x0
  803eda:	6a 00                	push   $0x0
  803edc:	6a 00                	push   $0x0
  803ede:	6a 00                	push   $0x0
  803ee0:	50                   	push   %eax
  803ee1:	6a 1a                	push   $0x1a
  803ee3:	e8 53 fd ff ff       	call   803c3b <syscall>
  803ee8:	83 c4 18             	add    $0x18,%esp
}
  803eeb:	90                   	nop
  803eec:	c9                   	leave  
  803eed:	c3                   	ret    

00803eee <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803eee:	55                   	push   %ebp
  803eef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  803ef4:	6a 00                	push   $0x0
  803ef6:	6a 00                	push   $0x0
  803ef8:	6a 00                	push   $0x0
  803efa:	6a 00                	push   $0x0
  803efc:	50                   	push   %eax
  803efd:	6a 1b                	push   $0x1b
  803eff:	e8 37 fd ff ff       	call   803c3b <syscall>
  803f04:	83 c4 18             	add    $0x18,%esp
}
  803f07:	c9                   	leave  
  803f08:	c3                   	ret    

00803f09 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803f09:	55                   	push   %ebp
  803f0a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803f0c:	6a 00                	push   $0x0
  803f0e:	6a 00                	push   $0x0
  803f10:	6a 00                	push   $0x0
  803f12:	6a 00                	push   $0x0
  803f14:	6a 00                	push   $0x0
  803f16:	6a 05                	push   $0x5
  803f18:	e8 1e fd ff ff       	call   803c3b <syscall>
  803f1d:	83 c4 18             	add    $0x18,%esp
}
  803f20:	c9                   	leave  
  803f21:	c3                   	ret    

00803f22 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803f22:	55                   	push   %ebp
  803f23:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803f25:	6a 00                	push   $0x0
  803f27:	6a 00                	push   $0x0
  803f29:	6a 00                	push   $0x0
  803f2b:	6a 00                	push   $0x0
  803f2d:	6a 00                	push   $0x0
  803f2f:	6a 06                	push   $0x6
  803f31:	e8 05 fd ff ff       	call   803c3b <syscall>
  803f36:	83 c4 18             	add    $0x18,%esp
}
  803f39:	c9                   	leave  
  803f3a:	c3                   	ret    

00803f3b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803f3b:	55                   	push   %ebp
  803f3c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803f3e:	6a 00                	push   $0x0
  803f40:	6a 00                	push   $0x0
  803f42:	6a 00                	push   $0x0
  803f44:	6a 00                	push   $0x0
  803f46:	6a 00                	push   $0x0
  803f48:	6a 07                	push   $0x7
  803f4a:	e8 ec fc ff ff       	call   803c3b <syscall>
  803f4f:	83 c4 18             	add    $0x18,%esp
}
  803f52:	c9                   	leave  
  803f53:	c3                   	ret    

00803f54 <sys_exit_env>:


void sys_exit_env(void)
{
  803f54:	55                   	push   %ebp
  803f55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803f57:	6a 00                	push   $0x0
  803f59:	6a 00                	push   $0x0
  803f5b:	6a 00                	push   $0x0
  803f5d:	6a 00                	push   $0x0
  803f5f:	6a 00                	push   $0x0
  803f61:	6a 1c                	push   $0x1c
  803f63:	e8 d3 fc ff ff       	call   803c3b <syscall>
  803f68:	83 c4 18             	add    $0x18,%esp
}
  803f6b:	90                   	nop
  803f6c:	c9                   	leave  
  803f6d:	c3                   	ret    

00803f6e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803f6e:	55                   	push   %ebp
  803f6f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803f71:	6a 00                	push   $0x0
  803f73:	6a 00                	push   $0x0
  803f75:	ff 75 10             	pushl  0x10(%ebp)
  803f78:	ff 75 0c             	pushl  0xc(%ebp)
  803f7b:	ff 75 08             	pushl  0x8(%ebp)
  803f7e:	6a 13                	push   $0x13
  803f80:	e8 b6 fc ff ff       	call   803c3b <syscall>
  803f85:	83 c4 18             	add    $0x18,%esp
	return ;
  803f88:	90                   	nop
}
  803f89:	c9                   	leave  
  803f8a:	c3                   	ret    

00803f8b <sys_rcr2>:
uint32 sys_rcr2()
{
  803f8b:	55                   	push   %ebp
  803f8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803f8e:	6a 00                	push   $0x0
  803f90:	6a 00                	push   $0x0
  803f92:	6a 00                	push   $0x0
  803f94:	6a 00                	push   $0x0
  803f96:	6a 00                	push   $0x0
  803f98:	6a 1e                	push   $0x1e
  803f9a:	e8 9c fc ff ff       	call   803c3b <syscall>
  803f9f:	83 c4 18             	add    $0x18,%esp
}
  803fa2:	c9                   	leave  
  803fa3:	c3                   	ret    

00803fa4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803fa4:	55                   	push   %ebp
  803fa5:	89 e5                	mov    %esp,%ebp
  803fa7:	83 ec 04             	sub    $0x4,%esp
  803faa:	8b 45 08             	mov    0x8(%ebp),%eax
  803fad:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803fb0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803fb4:	6a 00                	push   $0x0
  803fb6:	6a 00                	push   $0x0
  803fb8:	6a 00                	push   $0x0
  803fba:	6a 00                	push   $0x0
  803fbc:	50                   	push   %eax
  803fbd:	6a 1f                	push   $0x1f
  803fbf:	e8 77 fc ff ff       	call   803c3b <syscall>
  803fc4:	83 c4 18             	add    $0x18,%esp
	return ;
  803fc7:	90                   	nop
}
  803fc8:	c9                   	leave  
  803fc9:	c3                   	ret    

00803fca <rsttst>:
void rsttst()
{
  803fca:	55                   	push   %ebp
  803fcb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803fcd:	6a 00                	push   $0x0
  803fcf:	6a 00                	push   $0x0
  803fd1:	6a 00                	push   $0x0
  803fd3:	6a 00                	push   $0x0
  803fd5:	6a 00                	push   $0x0
  803fd7:	6a 21                	push   $0x21
  803fd9:	e8 5d fc ff ff       	call   803c3b <syscall>
  803fde:	83 c4 18             	add    $0x18,%esp
	return ;
  803fe1:	90                   	nop
}
  803fe2:	c9                   	leave  
  803fe3:	c3                   	ret    

00803fe4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803fe4:	55                   	push   %ebp
  803fe5:	89 e5                	mov    %esp,%ebp
  803fe7:	83 ec 04             	sub    $0x4,%esp
  803fea:	8b 45 14             	mov    0x14(%ebp),%eax
  803fed:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803ff0:	8b 55 18             	mov    0x18(%ebp),%edx
  803ff3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803ff7:	52                   	push   %edx
  803ff8:	50                   	push   %eax
  803ff9:	ff 75 10             	pushl  0x10(%ebp)
  803ffc:	ff 75 0c             	pushl  0xc(%ebp)
  803fff:	ff 75 08             	pushl  0x8(%ebp)
  804002:	6a 20                	push   $0x20
  804004:	e8 32 fc ff ff       	call   803c3b <syscall>
  804009:	83 c4 18             	add    $0x18,%esp
	return ;
  80400c:	90                   	nop
}
  80400d:	c9                   	leave  
  80400e:	c3                   	ret    

0080400f <chktst>:
void chktst(uint32 n)
{
  80400f:	55                   	push   %ebp
  804010:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  804012:	6a 00                	push   $0x0
  804014:	6a 00                	push   $0x0
  804016:	6a 00                	push   $0x0
  804018:	6a 00                	push   $0x0
  80401a:	ff 75 08             	pushl  0x8(%ebp)
  80401d:	6a 22                	push   $0x22
  80401f:	e8 17 fc ff ff       	call   803c3b <syscall>
  804024:	83 c4 18             	add    $0x18,%esp
	return ;
  804027:	90                   	nop
}
  804028:	c9                   	leave  
  804029:	c3                   	ret    

0080402a <inctst>:

void inctst()
{
  80402a:	55                   	push   %ebp
  80402b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80402d:	6a 00                	push   $0x0
  80402f:	6a 00                	push   $0x0
  804031:	6a 00                	push   $0x0
  804033:	6a 00                	push   $0x0
  804035:	6a 00                	push   $0x0
  804037:	6a 23                	push   $0x23
  804039:	e8 fd fb ff ff       	call   803c3b <syscall>
  80403e:	83 c4 18             	add    $0x18,%esp
	return ;
  804041:	90                   	nop
}
  804042:	c9                   	leave  
  804043:	c3                   	ret    

00804044 <gettst>:
uint32 gettst()
{
  804044:	55                   	push   %ebp
  804045:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  804047:	6a 00                	push   $0x0
  804049:	6a 00                	push   $0x0
  80404b:	6a 00                	push   $0x0
  80404d:	6a 00                	push   $0x0
  80404f:	6a 00                	push   $0x0
  804051:	6a 24                	push   $0x24
  804053:	e8 e3 fb ff ff       	call   803c3b <syscall>
  804058:	83 c4 18             	add    $0x18,%esp
}
  80405b:	c9                   	leave  
  80405c:	c3                   	ret    

0080405d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80405d:	55                   	push   %ebp
  80405e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  804060:	6a 00                	push   $0x0
  804062:	6a 00                	push   $0x0
  804064:	6a 00                	push   $0x0
  804066:	6a 00                	push   $0x0
  804068:	6a 00                	push   $0x0
  80406a:	6a 25                	push   $0x25
  80406c:	e8 ca fb ff ff       	call   803c3b <syscall>
  804071:	83 c4 18             	add    $0x18,%esp
  804074:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  804079:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  80407e:	c9                   	leave  
  80407f:	c3                   	ret    

00804080 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  804080:	55                   	push   %ebp
  804081:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  804083:	8b 45 08             	mov    0x8(%ebp),%eax
  804086:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80408b:	6a 00                	push   $0x0
  80408d:	6a 00                	push   $0x0
  80408f:	6a 00                	push   $0x0
  804091:	6a 00                	push   $0x0
  804093:	ff 75 08             	pushl  0x8(%ebp)
  804096:	6a 26                	push   $0x26
  804098:	e8 9e fb ff ff       	call   803c3b <syscall>
  80409d:	83 c4 18             	add    $0x18,%esp
	return ;
  8040a0:	90                   	nop
}
  8040a1:	c9                   	leave  
  8040a2:	c3                   	ret    

008040a3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8040a3:	55                   	push   %ebp
  8040a4:	89 e5                	mov    %esp,%ebp
  8040a6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8040a7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8040aa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8040ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8040b3:	6a 00                	push   $0x0
  8040b5:	53                   	push   %ebx
  8040b6:	51                   	push   %ecx
  8040b7:	52                   	push   %edx
  8040b8:	50                   	push   %eax
  8040b9:	6a 27                	push   $0x27
  8040bb:	e8 7b fb ff ff       	call   803c3b <syscall>
  8040c0:	83 c4 18             	add    $0x18,%esp
}
  8040c3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8040c6:	c9                   	leave  
  8040c7:	c3                   	ret    

008040c8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8040c8:	55                   	push   %ebp
  8040c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8040cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8040d1:	6a 00                	push   $0x0
  8040d3:	6a 00                	push   $0x0
  8040d5:	6a 00                	push   $0x0
  8040d7:	52                   	push   %edx
  8040d8:	50                   	push   %eax
  8040d9:	6a 28                	push   $0x28
  8040db:	e8 5b fb ff ff       	call   803c3b <syscall>
  8040e0:	83 c4 18             	add    $0x18,%esp
}
  8040e3:	c9                   	leave  
  8040e4:	c3                   	ret    

008040e5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8040e5:	55                   	push   %ebp
  8040e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8040e8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8040eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8040f1:	6a 00                	push   $0x0
  8040f3:	51                   	push   %ecx
  8040f4:	ff 75 10             	pushl  0x10(%ebp)
  8040f7:	52                   	push   %edx
  8040f8:	50                   	push   %eax
  8040f9:	6a 29                	push   $0x29
  8040fb:	e8 3b fb ff ff       	call   803c3b <syscall>
  804100:	83 c4 18             	add    $0x18,%esp
}
  804103:	c9                   	leave  
  804104:	c3                   	ret    

00804105 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  804105:	55                   	push   %ebp
  804106:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  804108:	6a 00                	push   $0x0
  80410a:	6a 00                	push   $0x0
  80410c:	ff 75 10             	pushl  0x10(%ebp)
  80410f:	ff 75 0c             	pushl  0xc(%ebp)
  804112:	ff 75 08             	pushl  0x8(%ebp)
  804115:	6a 12                	push   $0x12
  804117:	e8 1f fb ff ff       	call   803c3b <syscall>
  80411c:	83 c4 18             	add    $0x18,%esp
	return ;
  80411f:	90                   	nop
}
  804120:	c9                   	leave  
  804121:	c3                   	ret    

00804122 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  804122:	55                   	push   %ebp
  804123:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  804125:	8b 55 0c             	mov    0xc(%ebp),%edx
  804128:	8b 45 08             	mov    0x8(%ebp),%eax
  80412b:	6a 00                	push   $0x0
  80412d:	6a 00                	push   $0x0
  80412f:	6a 00                	push   $0x0
  804131:	52                   	push   %edx
  804132:	50                   	push   %eax
  804133:	6a 2a                	push   $0x2a
  804135:	e8 01 fb ff ff       	call   803c3b <syscall>
  80413a:	83 c4 18             	add    $0x18,%esp
	return;
  80413d:	90                   	nop
}
  80413e:	c9                   	leave  
  80413f:	c3                   	ret    

00804140 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  804140:	55                   	push   %ebp
  804141:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  804143:	6a 00                	push   $0x0
  804145:	6a 00                	push   $0x0
  804147:	6a 00                	push   $0x0
  804149:	6a 00                	push   $0x0
  80414b:	6a 00                	push   $0x0
  80414d:	6a 2b                	push   $0x2b
  80414f:	e8 e7 fa ff ff       	call   803c3b <syscall>
  804154:	83 c4 18             	add    $0x18,%esp
}
  804157:	c9                   	leave  
  804158:	c3                   	ret    

00804159 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  804159:	55                   	push   %ebp
  80415a:	89 e5                	mov    %esp,%ebp
  80415c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80415f:	83 ec 04             	sub    $0x4,%esp
  804162:	68 98 63 80 00       	push   $0x806398
  804167:	68 0a 01 00 00       	push   $0x10a
  80416c:	68 a8 63 80 00       	push   $0x8063a8
  804171:	e8 35 e1 ff ff       	call   8022ab <_panic>

00804176 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804176:	55                   	push   %ebp
  804177:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  804179:	6a 00                	push   $0x0
  80417b:	6a 00                	push   $0x0
  80417d:	6a 00                	push   $0x0
  80417f:	ff 75 0c             	pushl  0xc(%ebp)
  804182:	ff 75 08             	pushl  0x8(%ebp)
  804185:	6a 33                	push   $0x33
  804187:	e8 af fa ff ff       	call   803c3b <syscall>
  80418c:	83 c4 18             	add    $0x18,%esp
	return;
  80418f:	90                   	nop
}
  804190:	c9                   	leave  
  804191:	c3                   	ret    

00804192 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  804192:	55                   	push   %ebp
  804193:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  804195:	6a 00                	push   $0x0
  804197:	6a 00                	push   $0x0
  804199:	6a 00                	push   $0x0
  80419b:	ff 75 0c             	pushl  0xc(%ebp)
  80419e:	ff 75 08             	pushl  0x8(%ebp)
  8041a1:	6a 34                	push   $0x34
  8041a3:	e8 93 fa ff ff       	call   803c3b <syscall>
  8041a8:	83 c4 18             	add    $0x18,%esp
	return ;
  8041ab:	90                   	nop
}
  8041ac:	c9                   	leave  
  8041ad:	c3                   	ret    

008041ae <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8041ae:	55                   	push   %ebp
  8041af:	89 e5                	mov    %esp,%ebp
  8041b1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8041b4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8041bb:	eb 36                	jmp    8041f3 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8041bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041c0:	c1 e0 04             	shl    $0x4,%eax
  8041c3:	05 60 72 94 00       	add    $0x947260,%eax
  8041c8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041d1:	c1 e0 04             	shl    $0x4,%eax
  8041d4:	05 64 72 94 00       	add    $0x947264,%eax
  8041d9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041e2:	c1 e0 04             	shl    $0x4,%eax
  8041e5:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041ea:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8041f0:	ff 45 fc             	incl   -0x4(%ebp)
  8041f3:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8041f7:	7e c4                	jle    8041bd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8041f9:	90                   	nop
  8041fa:	c9                   	leave  
  8041fb:	c3                   	ret    

008041fc <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8041fc:	55                   	push   %ebp
  8041fd:	89 e5                	mov    %esp,%ebp
  8041ff:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  804202:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  804209:	eb 24                	jmp    80422f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80420b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80420e:	c1 e0 04             	shl    $0x4,%eax
  804211:	05 6c 72 94 00       	add    $0x94726c,%eax
  804216:	8b 00                	mov    (%eax),%eax
  804218:	83 ec 04             	sub    $0x4,%esp
  80421b:	50                   	push   %eax
  80421c:	ff 75 f4             	pushl  -0xc(%ebp)
  80421f:	68 b8 63 80 00       	push   $0x8063b8
  804224:	e8 50 e3 ff ff       	call   802579 <cprintf>
  804229:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80422c:	ff 45 f4             	incl   -0xc(%ebp)
  80422f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804233:	7e d6                	jle    80420b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804235:	90                   	nop
  804236:	c9                   	leave  
  804237:	c3                   	ret    

00804238 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  804238:	55                   	push   %ebp
  804239:	89 e5                	mov    %esp,%ebp
  80423b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80423e:	8b 45 08             	mov    0x8(%ebp),%eax
  804241:	83 e8 0a             	sub    $0xa,%eax
  804244:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  804247:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80424a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80424d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  804250:	8a 00                	mov    (%eax),%al
  804252:	0f b6 c0             	movzbl %al,%eax
  804255:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  804258:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80425b:	ba 01 00 00 00       	mov    $0x1,%edx
  804260:	88 c1                	mov    %al,%cl
  804262:	d3 e2                	shl    %cl,%edx
  804264:	89 d0                	mov    %edx,%eax

}
  804266:	c9                   	leave  
  804267:	c3                   	ret    

00804268 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  804268:	55                   	push   %ebp
  804269:	89 e5                	mov    %esp,%ebp
  80426b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80426e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804272:	75 0a                	jne    80427e <alloc_block+0x16>
  804274:	b8 00 00 00 00       	mov    $0x0,%eax
  804279:	e9 9e 04 00 00       	jmp    80471c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80427e:	8b 45 08             	mov    0x8(%ebp),%eax
  804281:	83 c0 0a             	add    $0xa,%eax
  804284:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  804287:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80428e:	eb 1e                	jmp    8042ae <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  804290:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804293:	ba 01 00 00 00       	mov    $0x1,%edx
  804298:	88 c1                	mov    %al,%cl
  80429a:	d3 e2                	shl    %cl,%edx
  80429c:	89 d0                	mov    %edx,%eax
  80429e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8042a1:	72 08                	jb     8042ab <alloc_block+0x43>
			level=i;
  8042a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8042a9:	eb 09                	jmp    8042b4 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8042ab:	ff 45 f0             	incl   -0x10(%ebp)
  8042ae:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8042b2:	7e dc                	jle    804290 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8042b4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8042bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042be:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8042c1:	eb 23                	jmp    8042e6 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8042c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042c6:	c1 e0 04             	shl    $0x4,%eax
  8042c9:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042ce:	8b 00                	mov    (%eax),%eax
  8042d0:	85 c0                	test   %eax,%eax
  8042d2:	74 0f                	je     8042e3 <alloc_block+0x7b>
			found = 1;
  8042d4:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8042db:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042de:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8042e1:	eb 09                	jmp    8042ec <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8042e3:	ff 45 e4             	incl   -0x1c(%ebp)
  8042e6:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8042ea:	7e d7                	jle    8042c3 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8042ec:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8042f0:	0f 85 4e 03 00 00    	jne    804644 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8042f6:	e8 f3 f2 ff ff       	call   8035ee <create_buddy_space>
  8042fb:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8042fe:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  804302:	75 0a                	jne    80430e <alloc_block+0xa6>
  804304:	b8 00 00 00 00       	mov    $0x0,%eax
  804309:	e9 0e 04 00 00       	jmp    80471c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80430e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804311:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  804314:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804317:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80431a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80431d:	05 00 08 00 00       	add    $0x800,%eax
  804322:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  804325:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804328:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80432b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80432e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  804332:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804335:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804338:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80433b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80433f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804342:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  804345:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804349:	75 14                	jne    80435f <alloc_block+0xf7>
  80434b:	83 ec 04             	sub    $0x4,%esp
  80434e:	68 c8 63 80 00       	push   $0x8063c8
  804353:	6a 5a                	push   $0x5a
  804355:	68 eb 63 80 00       	push   $0x8063eb
  80435a:	e8 4c df ff ff       	call   8022ab <_panic>
  80435f:	8b 15 10 73 94 00    	mov    0x947310,%edx
  804365:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804368:	89 50 02             	mov    %edx,0x2(%eax)
  80436b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80436e:	8b 40 02             	mov    0x2(%eax),%eax
  804371:	85 c0                	test   %eax,%eax
  804373:	74 0d                	je     804382 <alloc_block+0x11a>
  804375:	a1 10 73 94 00       	mov    0x947310,%eax
  80437a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80437d:	89 50 06             	mov    %edx,0x6(%eax)
  804380:	eb 08                	jmp    80438a <alloc_block+0x122>
  804382:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804385:	a3 14 73 94 00       	mov    %eax,0x947314
  80438a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80438d:	a3 10 73 94 00       	mov    %eax,0x947310
  804392:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804395:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80439c:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8043a1:	40                   	inc    %eax
  8043a2:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8043a7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8043ab:	75 14                	jne    8043c1 <alloc_block+0x159>
  8043ad:	83 ec 04             	sub    $0x4,%esp
  8043b0:	68 c8 63 80 00       	push   $0x8063c8
  8043b5:	6a 5b                	push   $0x5b
  8043b7:	68 eb 63 80 00       	push   $0x8063eb
  8043bc:	e8 ea de ff ff       	call   8022ab <_panic>
  8043c1:	8b 15 10 73 94 00    	mov    0x947310,%edx
  8043c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043ca:	89 50 02             	mov    %edx,0x2(%eax)
  8043cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043d0:	8b 40 02             	mov    0x2(%eax),%eax
  8043d3:	85 c0                	test   %eax,%eax
  8043d5:	74 0d                	je     8043e4 <alloc_block+0x17c>
  8043d7:	a1 10 73 94 00       	mov    0x947310,%eax
  8043dc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8043df:	89 50 06             	mov    %edx,0x6(%eax)
  8043e2:	eb 08                	jmp    8043ec <alloc_block+0x184>
  8043e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043e7:	a3 14 73 94 00       	mov    %eax,0x947314
  8043ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043ef:	a3 10 73 94 00       	mov    %eax,0x947310
  8043f4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043f7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043fe:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804403:	40                   	inc    %eax
  804404:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  804409:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  804410:	e9 2f 02 00 00       	jmp    804644 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804415:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804418:	c1 e0 04             	shl    $0x4,%eax
  80441b:	05 60 72 94 00       	add    $0x947260,%eax
  804420:	8b 00                	mov    (%eax),%eax
  804422:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804425:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804429:	75 14                	jne    80443f <alloc_block+0x1d7>
  80442b:	83 ec 04             	sub    $0x4,%esp
  80442e:	68 03 64 80 00       	push   $0x806403
  804433:	6a 62                	push   $0x62
  804435:	68 eb 63 80 00       	push   $0x8063eb
  80443a:	e8 6c de ff ff       	call   8022ab <_panic>
  80443f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804442:	8b 40 02             	mov    0x2(%eax),%eax
  804445:	85 c0                	test   %eax,%eax
  804447:	74 11                	je     80445a <alloc_block+0x1f2>
  804449:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80444c:	8b 40 02             	mov    0x2(%eax),%eax
  80444f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804452:	8b 52 06             	mov    0x6(%edx),%edx
  804455:	89 50 06             	mov    %edx,0x6(%eax)
  804458:	eb 14                	jmp    80446e <alloc_block+0x206>
  80445a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80445d:	8b 40 06             	mov    0x6(%eax),%eax
  804460:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804463:	c1 e2 04             	shl    $0x4,%edx
  804466:	81 c2 64 72 94 00    	add    $0x947264,%edx
  80446c:	89 02                	mov    %eax,(%edx)
  80446e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804471:	8b 40 06             	mov    0x6(%eax),%eax
  804474:	85 c0                	test   %eax,%eax
  804476:	74 11                	je     804489 <alloc_block+0x221>
  804478:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80447b:	8b 40 06             	mov    0x6(%eax),%eax
  80447e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804481:	8b 52 02             	mov    0x2(%edx),%edx
  804484:	89 50 02             	mov    %edx,0x2(%eax)
  804487:	eb 14                	jmp    80449d <alloc_block+0x235>
  804489:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80448c:	8b 40 02             	mov    0x2(%eax),%eax
  80448f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804492:	c1 e2 04             	shl    $0x4,%edx
  804495:	81 c2 60 72 94 00    	add    $0x947260,%edx
  80449b:	89 02                	mov    %eax,(%edx)
  80449d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044a0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8044a7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044aa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8044b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044b4:	c1 e0 04             	shl    $0x4,%eax
  8044b7:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044bc:	8b 00                	mov    (%eax),%eax
  8044be:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044c4:	c1 e0 04             	shl    $0x4,%eax
  8044c7:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044cc:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8044ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044d1:	48                   	dec    %eax
  8044d2:	ba 01 00 00 00       	mov    $0x1,%edx
  8044d7:	88 c1                	mov    %al,%cl
  8044d9:	d3 e2                	shl    %cl,%edx
  8044db:	89 d0                	mov    %edx,%eax
  8044dd:	89 c2                	mov    %eax,%edx
  8044df:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044e2:	31 d0                	xor    %edx,%eax
  8044e4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8044e7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044ea:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8044ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044f0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044f3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044f6:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8044f8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044fb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8044ff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804502:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804506:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804509:	8d 50 ff             	lea    -0x1(%eax),%edx
  80450c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80450f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804511:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804515:	75 14                	jne    80452b <alloc_block+0x2c3>
  804517:	83 ec 04             	sub    $0x4,%esp
  80451a:	68 c8 63 80 00       	push   $0x8063c8
  80451f:	6a 69                	push   $0x69
  804521:	68 eb 63 80 00       	push   $0x8063eb
  804526:	e8 80 dd ff ff       	call   8022ab <_panic>
  80452b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80452e:	48                   	dec    %eax
  80452f:	c1 e0 04             	shl    $0x4,%eax
  804532:	05 60 72 94 00       	add    $0x947260,%eax
  804537:	8b 10                	mov    (%eax),%edx
  804539:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80453c:	89 50 02             	mov    %edx,0x2(%eax)
  80453f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804542:	8b 40 02             	mov    0x2(%eax),%eax
  804545:	85 c0                	test   %eax,%eax
  804547:	74 16                	je     80455f <alloc_block+0x2f7>
  804549:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80454c:	48                   	dec    %eax
  80454d:	c1 e0 04             	shl    $0x4,%eax
  804550:	05 60 72 94 00       	add    $0x947260,%eax
  804555:	8b 00                	mov    (%eax),%eax
  804557:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80455a:	89 50 06             	mov    %edx,0x6(%eax)
  80455d:	eb 12                	jmp    804571 <alloc_block+0x309>
  80455f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804562:	48                   	dec    %eax
  804563:	c1 e0 04             	shl    $0x4,%eax
  804566:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80456c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80456f:	89 02                	mov    %eax,(%edx)
  804571:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804574:	48                   	dec    %eax
  804575:	c1 e0 04             	shl    $0x4,%eax
  804578:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  80457e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804581:	89 02                	mov    %eax,(%edx)
  804583:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804586:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80458d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804590:	48                   	dec    %eax
  804591:	89 c2                	mov    %eax,%edx
  804593:	c1 e2 04             	shl    $0x4,%edx
  804596:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80459c:	8b 12                	mov    (%edx),%edx
  80459e:	42                   	inc    %edx
  80459f:	c1 e0 04             	shl    $0x4,%eax
  8045a2:	05 6c 72 94 00       	add    $0x94726c,%eax
  8045a7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8045a9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8045ad:	75 14                	jne    8045c3 <alloc_block+0x35b>
  8045af:	83 ec 04             	sub    $0x4,%esp
  8045b2:	68 c8 63 80 00       	push   $0x8063c8
  8045b7:	6a 6a                	push   $0x6a
  8045b9:	68 eb 63 80 00       	push   $0x8063eb
  8045be:	e8 e8 dc ff ff       	call   8022ab <_panic>
  8045c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045c6:	48                   	dec    %eax
  8045c7:	c1 e0 04             	shl    $0x4,%eax
  8045ca:	05 60 72 94 00       	add    $0x947260,%eax
  8045cf:	8b 10                	mov    (%eax),%edx
  8045d1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045d4:	89 50 02             	mov    %edx,0x2(%eax)
  8045d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045da:	8b 40 02             	mov    0x2(%eax),%eax
  8045dd:	85 c0                	test   %eax,%eax
  8045df:	74 16                	je     8045f7 <alloc_block+0x38f>
  8045e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045e4:	48                   	dec    %eax
  8045e5:	c1 e0 04             	shl    $0x4,%eax
  8045e8:	05 60 72 94 00       	add    $0x947260,%eax
  8045ed:	8b 00                	mov    (%eax),%eax
  8045ef:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8045f2:	89 50 06             	mov    %edx,0x6(%eax)
  8045f5:	eb 12                	jmp    804609 <alloc_block+0x3a1>
  8045f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045fa:	48                   	dec    %eax
  8045fb:	c1 e0 04             	shl    $0x4,%eax
  8045fe:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804604:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804607:	89 02                	mov    %eax,(%edx)
  804609:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80460c:	48                   	dec    %eax
  80460d:	c1 e0 04             	shl    $0x4,%eax
  804610:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804616:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804619:	89 02                	mov    %eax,(%edx)
  80461b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80461e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804625:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804628:	48                   	dec    %eax
  804629:	89 c2                	mov    %eax,%edx
  80462b:	c1 e2 04             	shl    $0x4,%edx
  80462e:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804634:	8b 12                	mov    (%edx),%edx
  804636:	42                   	inc    %edx
  804637:	c1 e0 04             	shl    $0x4,%eax
  80463a:	05 6c 72 94 00       	add    $0x94726c,%eax
  80463f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804641:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804644:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804647:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80464a:	0f 87 c5 fd ff ff    	ja     804415 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804650:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804653:	c1 e0 04             	shl    $0x4,%eax
  804656:	05 60 72 94 00       	add    $0x947260,%eax
  80465b:	8b 00                	mov    (%eax),%eax
  80465d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804660:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804664:	75 14                	jne    80467a <alloc_block+0x412>
  804666:	83 ec 04             	sub    $0x4,%esp
  804669:	68 03 64 80 00       	push   $0x806403
  80466e:	6a 6e                	push   $0x6e
  804670:	68 eb 63 80 00       	push   $0x8063eb
  804675:	e8 31 dc ff ff       	call   8022ab <_panic>
  80467a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80467d:	8b 40 02             	mov    0x2(%eax),%eax
  804680:	85 c0                	test   %eax,%eax
  804682:	74 11                	je     804695 <alloc_block+0x42d>
  804684:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804687:	8b 40 02             	mov    0x2(%eax),%eax
  80468a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80468d:	8b 52 06             	mov    0x6(%edx),%edx
  804690:	89 50 06             	mov    %edx,0x6(%eax)
  804693:	eb 14                	jmp    8046a9 <alloc_block+0x441>
  804695:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804698:	8b 40 06             	mov    0x6(%eax),%eax
  80469b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80469e:	c1 e2 04             	shl    $0x4,%edx
  8046a1:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8046a7:	89 02                	mov    %eax,(%edx)
  8046a9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046ac:	8b 40 06             	mov    0x6(%eax),%eax
  8046af:	85 c0                	test   %eax,%eax
  8046b1:	74 11                	je     8046c4 <alloc_block+0x45c>
  8046b3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046b6:	8b 40 06             	mov    0x6(%eax),%eax
  8046b9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8046bc:	8b 52 02             	mov    0x2(%edx),%edx
  8046bf:	89 50 02             	mov    %edx,0x2(%eax)
  8046c2:	eb 14                	jmp    8046d8 <alloc_block+0x470>
  8046c4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046c7:	8b 40 02             	mov    0x2(%eax),%eax
  8046ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8046cd:	c1 e2 04             	shl    $0x4,%edx
  8046d0:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8046d6:	89 02                	mov    %eax,(%edx)
  8046d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046db:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8046e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046e5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8046ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046ef:	c1 e0 04             	shl    $0x4,%eax
  8046f2:	05 6c 72 94 00       	add    $0x94726c,%eax
  8046f7:	8b 00                	mov    (%eax),%eax
  8046f9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8046fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046ff:	c1 e0 04             	shl    $0x4,%eax
  804702:	05 6c 72 94 00       	add    $0x94726c,%eax
  804707:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804709:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80470c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804710:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804713:	83 c0 0a             	add    $0xa,%eax
  804716:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804719:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80471c:	c9                   	leave  
  80471d:	c3                   	ret    

0080471e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80471e:	55                   	push   %ebp
  80471f:	89 e5                	mov    %esp,%ebp
  804721:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804724:	8b 45 08             	mov    0x8(%ebp),%eax
  804727:	83 e8 0a             	sub    $0xa,%eax
  80472a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80472d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804730:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804733:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804736:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80473a:	e9 1a 01 00 00       	jmp    804859 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80473f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804742:	83 c0 0a             	add    $0xa,%eax
  804745:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804748:	ff 75 ec             	pushl  -0x14(%ebp)
  80474b:	e8 e8 fa ff ff       	call   804238 <get_block_size>
  804750:	83 c4 04             	add    $0x4,%esp
  804753:	33 45 f4             	xor    -0xc(%ebp),%eax
  804756:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804759:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80475c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80475f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804762:	8a 40 01             	mov    0x1(%eax),%al
  804765:	3c 01                	cmp    $0x1,%al
  804767:	0f 85 f9 00 00 00    	jne    804866 <free_block+0x148>
  80476d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804770:	8a 10                	mov    (%eax),%dl
  804772:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804775:	8a 00                	mov    (%eax),%al
  804777:	38 c2                	cmp    %al,%dl
  804779:	0f 85 e7 00 00 00    	jne    804866 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80477f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804782:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804785:	73 06                	jae    80478d <free_block+0x6f>
  804787:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80478a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80478d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804791:	75 17                	jne    8047aa <free_block+0x8c>
  804793:	83 ec 04             	sub    $0x4,%esp
  804796:	68 03 64 80 00       	push   $0x806403
  80479b:	68 83 00 00 00       	push   $0x83
  8047a0:	68 eb 63 80 00       	push   $0x8063eb
  8047a5:	e8 01 db ff ff       	call   8022ab <_panic>
  8047aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047ad:	8b 40 02             	mov    0x2(%eax),%eax
  8047b0:	85 c0                	test   %eax,%eax
  8047b2:	74 11                	je     8047c5 <free_block+0xa7>
  8047b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047b7:	8b 40 02             	mov    0x2(%eax),%eax
  8047ba:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8047bd:	8b 52 06             	mov    0x6(%edx),%edx
  8047c0:	89 50 06             	mov    %edx,0x6(%eax)
  8047c3:	eb 19                	jmp    8047de <free_block+0xc0>
  8047c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047c8:	8a 00                	mov    (%eax),%al
  8047ca:	0f b6 d0             	movzbl %al,%edx
  8047cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047d0:	8b 40 06             	mov    0x6(%eax),%eax
  8047d3:	c1 e2 04             	shl    $0x4,%edx
  8047d6:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8047dc:	89 02                	mov    %eax,(%edx)
  8047de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047e1:	8b 40 06             	mov    0x6(%eax),%eax
  8047e4:	85 c0                	test   %eax,%eax
  8047e6:	74 11                	je     8047f9 <free_block+0xdb>
  8047e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047eb:	8b 40 06             	mov    0x6(%eax),%eax
  8047ee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8047f1:	8b 52 02             	mov    0x2(%edx),%edx
  8047f4:	89 50 02             	mov    %edx,0x2(%eax)
  8047f7:	eb 19                	jmp    804812 <free_block+0xf4>
  8047f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047fc:	8a 00                	mov    (%eax),%al
  8047fe:	0f b6 d0             	movzbl %al,%edx
  804801:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804804:	8b 40 02             	mov    0x2(%eax),%eax
  804807:	c1 e2 04             	shl    $0x4,%edx
  80480a:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804810:	89 02                	mov    %eax,(%edx)
  804812:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804815:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80481c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80481f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804826:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804829:	8a 00                	mov    (%eax),%al
  80482b:	0f b6 c0             	movzbl %al,%eax
  80482e:	89 c2                	mov    %eax,%edx
  804830:	c1 e2 04             	shl    $0x4,%edx
  804833:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804839:	8b 12                	mov    (%edx),%edx
  80483b:	4a                   	dec    %edx
  80483c:	c1 e0 04             	shl    $0x4,%eax
  80483f:	05 6c 72 94 00       	add    $0x94726c,%eax
  804844:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804846:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804849:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80484c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80484f:	8a 00                	mov    (%eax),%al
  804851:	8d 50 01             	lea    0x1(%eax),%edx
  804854:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804857:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804859:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80485c:	8a 00                	mov    (%eax),%al
  80485e:	3c 0b                	cmp    $0xb,%al
  804860:	0f 86 d9 fe ff ff    	jbe    80473f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804866:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804869:	8a 00                	mov    (%eax),%al
  80486b:	3c 0b                	cmp    $0xb,%al
  80486d:	76 1c                	jbe    80488b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80486f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804872:	83 c0 0a             	add    $0xa,%eax
  804875:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804878:	83 ec 0c             	sub    $0xc,%esp
  80487b:	ff 75 e0             	pushl  -0x20(%ebp)
  80487e:	e8 b5 ed ff ff       	call   803638 <delete_buddy_space>
  804883:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804886:	e9 af 00 00 00       	jmp    80493a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80488b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80488f:	75 17                	jne    8048a8 <free_block+0x18a>
  804891:	83 ec 04             	sub    $0x4,%esp
  804894:	68 c8 63 80 00       	push   $0x8063c8
  804899:	68 8d 00 00 00       	push   $0x8d
  80489e:	68 eb 63 80 00       	push   $0x8063eb
  8048a3:	e8 03 da ff ff       	call   8022ab <_panic>
  8048a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ab:	8a 00                	mov    (%eax),%al
  8048ad:	0f b6 c0             	movzbl %al,%eax
  8048b0:	c1 e0 04             	shl    $0x4,%eax
  8048b3:	05 60 72 94 00       	add    $0x947260,%eax
  8048b8:	8b 10                	mov    (%eax),%edx
  8048ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048bd:	89 50 02             	mov    %edx,0x2(%eax)
  8048c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048c3:	8b 40 02             	mov    0x2(%eax),%eax
  8048c6:	85 c0                	test   %eax,%eax
  8048c8:	74 1a                	je     8048e4 <free_block+0x1c6>
  8048ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048cd:	8a 00                	mov    (%eax),%al
  8048cf:	0f b6 c0             	movzbl %al,%eax
  8048d2:	c1 e0 04             	shl    $0x4,%eax
  8048d5:	05 60 72 94 00       	add    $0x947260,%eax
  8048da:	8b 00                	mov    (%eax),%eax
  8048dc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8048df:	89 50 06             	mov    %edx,0x6(%eax)
  8048e2:	eb 16                	jmp    8048fa <free_block+0x1dc>
  8048e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048e7:	8a 00                	mov    (%eax),%al
  8048e9:	0f b6 c0             	movzbl %al,%eax
  8048ec:	c1 e0 04             	shl    $0x4,%eax
  8048ef:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8048f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048f8:	89 02                	mov    %eax,(%edx)
  8048fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048fd:	8a 00                	mov    (%eax),%al
  8048ff:	0f b6 c0             	movzbl %al,%eax
  804902:	c1 e0 04             	shl    $0x4,%eax
  804905:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  80490b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80490e:	89 02                	mov    %eax,(%edx)
  804910:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804913:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80491a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80491d:	8a 00                	mov    (%eax),%al
  80491f:	0f b6 c0             	movzbl %al,%eax
  804922:	89 c2                	mov    %eax,%edx
  804924:	c1 e2 04             	shl    $0x4,%edx
  804927:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80492d:	8b 12                	mov    (%edx),%edx
  80492f:	42                   	inc    %edx
  804930:	c1 e0 04             	shl    $0x4,%eax
  804933:	05 6c 72 94 00       	add    $0x94726c,%eax
  804938:	89 10                	mov    %edx,(%eax)
}
  80493a:	90                   	nop
  80493b:	c9                   	leave  
  80493c:	c3                   	ret    

0080493d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80493d:	55                   	push   %ebp
  80493e:	89 e5                	mov    %esp,%ebp
  804940:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  804943:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804947:	75 13                	jne    80495c <realloc_block+0x1f>
  804949:	83 ec 0c             	sub    $0xc,%esp
  80494c:	ff 75 0c             	pushl  0xc(%ebp)
  80494f:	e8 14 f9 ff ff       	call   804268 <alloc_block>
  804954:	83 c4 10             	add    $0x10,%esp
  804957:	e9 a7 03 00 00       	jmp    804d03 <realloc_block+0x3c6>
	if(newSize==0){
  80495c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804960:	75 18                	jne    80497a <realloc_block+0x3d>
		free_block(va);
  804962:	83 ec 0c             	sub    $0xc,%esp
  804965:	ff 75 08             	pushl  0x8(%ebp)
  804968:	e8 b1 fd ff ff       	call   80471e <free_block>
  80496d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804970:	b8 00 00 00 00       	mov    $0x0,%eax
  804975:	e9 89 03 00 00       	jmp    804d03 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80497a:	8b 45 08             	mov    0x8(%ebp),%eax
  80497d:	83 e8 0a             	sub    $0xa,%eax
  804980:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  804983:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804986:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  804989:	8b 45 0c             	mov    0xc(%ebp),%eax
  80498c:	83 c0 0a             	add    $0xa,%eax
  80498f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  804992:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  804999:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8049a0:	eb 1e                	jmp    8049c0 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8049a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8049a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8049aa:	88 c1                	mov    %al,%cl
  8049ac:	d3 e2                	shl    %cl,%edx
  8049ae:	89 d0                	mov    %edx,%eax
  8049b0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8049b3:	72 08                	jb     8049bd <realloc_block+0x80>
			needed_level=i;
  8049b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8049b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8049bb:	eb 09                	jmp    8049c6 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8049bd:	ff 45 f0             	incl   -0x10(%ebp)
  8049c0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8049c4:	7e dc                	jle    8049a2 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8049c6:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8049ca:	75 0a                	jne    8049d6 <realloc_block+0x99>
  8049cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8049d1:	e9 2d 03 00 00       	jmp    804d03 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8049d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8049d9:	8a 00                	mov    (%eax),%al
  8049db:	0f b6 c0             	movzbl %al,%eax
  8049de:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8049e1:	0f 8c 0b 01 00 00    	jl     804af2 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8049e7:	e9 ed 00 00 00       	jmp    804ad9 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8049ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8049ef:	8a 00                	mov    (%eax),%al
  8049f1:	0f b6 c0             	movzbl %al,%eax
  8049f4:	48                   	dec    %eax
  8049f5:	ba 01 00 00 00       	mov    $0x1,%edx
  8049fa:	88 c1                	mov    %al,%cl
  8049fc:	d3 e2                	shl    %cl,%edx
  8049fe:	89 d0                	mov    %edx,%eax
  804a00:	33 45 e4             	xor    -0x1c(%ebp),%eax
  804a03:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  804a06:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804a09:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  804a0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804a0f:	8a 00                	mov    (%eax),%al
  804a11:	8d 50 ff             	lea    -0x1(%eax),%edx
  804a14:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804a17:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  804a19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804a1c:	8a 10                	mov    (%eax),%dl
  804a1e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a21:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  804a23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a26:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  804a2a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804a2e:	75 17                	jne    804a47 <realloc_block+0x10a>
  804a30:	83 ec 04             	sub    $0x4,%esp
  804a33:	68 c8 63 80 00       	push   $0x8063c8
  804a38:	68 b4 00 00 00       	push   $0xb4
  804a3d:	68 eb 63 80 00       	push   $0x8063eb
  804a42:	e8 64 d8 ff ff       	call   8022ab <_panic>
  804a47:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a4a:	8a 00                	mov    (%eax),%al
  804a4c:	0f b6 c0             	movzbl %al,%eax
  804a4f:	c1 e0 04             	shl    $0x4,%eax
  804a52:	05 60 72 94 00       	add    $0x947260,%eax
  804a57:	8b 10                	mov    (%eax),%edx
  804a59:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a5c:	89 50 02             	mov    %edx,0x2(%eax)
  804a5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a62:	8b 40 02             	mov    0x2(%eax),%eax
  804a65:	85 c0                	test   %eax,%eax
  804a67:	74 1a                	je     804a83 <realloc_block+0x146>
  804a69:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a6c:	8a 00                	mov    (%eax),%al
  804a6e:	0f b6 c0             	movzbl %al,%eax
  804a71:	c1 e0 04             	shl    $0x4,%eax
  804a74:	05 60 72 94 00       	add    $0x947260,%eax
  804a79:	8b 00                	mov    (%eax),%eax
  804a7b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804a7e:	89 50 06             	mov    %edx,0x6(%eax)
  804a81:	eb 16                	jmp    804a99 <realloc_block+0x15c>
  804a83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a86:	8a 00                	mov    (%eax),%al
  804a88:	0f b6 c0             	movzbl %al,%eax
  804a8b:	c1 e0 04             	shl    $0x4,%eax
  804a8e:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804a94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a97:	89 02                	mov    %eax,(%edx)
  804a99:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804a9c:	8a 00                	mov    (%eax),%al
  804a9e:	0f b6 c0             	movzbl %al,%eax
  804aa1:	c1 e0 04             	shl    $0x4,%eax
  804aa4:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804aaa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804aad:	89 02                	mov    %eax,(%edx)
  804aaf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804ab2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804ab9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804abc:	8a 00                	mov    (%eax),%al
  804abe:	0f b6 c0             	movzbl %al,%eax
  804ac1:	89 c2                	mov    %eax,%edx
  804ac3:	c1 e2 04             	shl    $0x4,%edx
  804ac6:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804acc:	8b 12                	mov    (%edx),%edx
  804ace:	42                   	inc    %edx
  804acf:	c1 e0 04             	shl    $0x4,%eax
  804ad2:	05 6c 72 94 00       	add    $0x94726c,%eax
  804ad7:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  804ad9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804adc:	8a 00                	mov    (%eax),%al
  804ade:	0f b6 c0             	movzbl %al,%eax
  804ae1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804ae4:	0f 8f 02 ff ff ff    	jg     8049ec <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  804aea:	8b 45 08             	mov    0x8(%ebp),%eax
  804aed:	e9 11 02 00 00       	jmp    804d03 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  804af2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804af5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  804af8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804afb:	8a 00                	mov    (%eax),%al
  804afd:	0f b6 c0             	movzbl %al,%eax
  804b00:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  804b03:	eb 42                	jmp    804b47 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804b05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b08:	ba 01 00 00 00       	mov    $0x1,%edx
  804b0d:	88 c1                	mov    %al,%cl
  804b0f:	d3 e2                	shl    %cl,%edx
  804b11:	89 d0                	mov    %edx,%eax
  804b13:	33 45 ec             	xor    -0x14(%ebp),%eax
  804b16:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804b19:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804b1c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804b1f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804b22:	8a 40 01             	mov    0x1(%eax),%al
  804b25:	3c 01                	cmp    $0x1,%al
  804b27:	75 26                	jne    804b4f <realloc_block+0x212>
  804b29:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804b2c:	8a 00                	mov    (%eax),%al
  804b2e:	0f b6 c0             	movzbl %al,%eax
  804b31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  804b34:	75 19                	jne    804b4f <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  804b36:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804b39:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804b3c:	73 06                	jae    804b44 <realloc_block+0x207>
  804b3e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804b41:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804b44:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804b47:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b4a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804b4d:	7c b6                	jl     804b05 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804b4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b52:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804b55:	0f 85 56 01 00 00    	jne    804cb1 <realloc_block+0x374>
		check_address=address;
  804b5b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804b5e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804b61:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804b64:	8a 00                	mov    (%eax),%al
  804b66:	0f b6 c0             	movzbl %al,%eax
  804b69:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  804b6c:	e9 e4 00 00 00       	jmp    804c55 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804b71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b74:	ba 01 00 00 00       	mov    $0x1,%edx
  804b79:	88 c1                	mov    %al,%cl
  804b7b:	d3 e2                	shl    %cl,%edx
  804b7d:	89 d0                	mov    %edx,%eax
  804b7f:	33 45 ec             	xor    -0x14(%ebp),%eax
  804b82:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804b85:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804b88:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804b8b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804b8f:	75 17                	jne    804ba8 <realloc_block+0x26b>
  804b91:	83 ec 04             	sub    $0x4,%esp
  804b94:	68 03 64 80 00       	push   $0x806403
  804b99:	68 ca 00 00 00       	push   $0xca
  804b9e:	68 eb 63 80 00       	push   $0x8063eb
  804ba3:	e8 03 d7 ff ff       	call   8022ab <_panic>
  804ba8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804bab:	8b 40 02             	mov    0x2(%eax),%eax
  804bae:	85 c0                	test   %eax,%eax
  804bb0:	74 11                	je     804bc3 <realloc_block+0x286>
  804bb2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804bb5:	8b 40 02             	mov    0x2(%eax),%eax
  804bb8:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804bbb:	8b 52 06             	mov    0x6(%edx),%edx
  804bbe:	89 50 06             	mov    %edx,0x6(%eax)
  804bc1:	eb 19                	jmp    804bdc <realloc_block+0x29f>
  804bc3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804bc6:	8a 00                	mov    (%eax),%al
  804bc8:	0f b6 d0             	movzbl %al,%edx
  804bcb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804bce:	8b 40 06             	mov    0x6(%eax),%eax
  804bd1:	c1 e2 04             	shl    $0x4,%edx
  804bd4:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804bda:	89 02                	mov    %eax,(%edx)
  804bdc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804bdf:	8b 40 06             	mov    0x6(%eax),%eax
  804be2:	85 c0                	test   %eax,%eax
  804be4:	74 11                	je     804bf7 <realloc_block+0x2ba>
  804be6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804be9:	8b 40 06             	mov    0x6(%eax),%eax
  804bec:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804bef:	8b 52 02             	mov    0x2(%edx),%edx
  804bf2:	89 50 02             	mov    %edx,0x2(%eax)
  804bf5:	eb 19                	jmp    804c10 <realloc_block+0x2d3>
  804bf7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804bfa:	8a 00                	mov    (%eax),%al
  804bfc:	0f b6 d0             	movzbl %al,%edx
  804bff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804c02:	8b 40 02             	mov    0x2(%eax),%eax
  804c05:	c1 e2 04             	shl    $0x4,%edx
  804c08:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804c0e:	89 02                	mov    %eax,(%edx)
  804c10:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804c13:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804c1a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804c1d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804c24:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804c27:	8a 00                	mov    (%eax),%al
  804c29:	0f b6 c0             	movzbl %al,%eax
  804c2c:	89 c2                	mov    %eax,%edx
  804c2e:	c1 e2 04             	shl    $0x4,%edx
  804c31:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804c37:	8b 12                	mov    (%edx),%edx
  804c39:	4a                   	dec    %edx
  804c3a:	c1 e0 04             	shl    $0x4,%eax
  804c3d:	05 6c 72 94 00       	add    $0x94726c,%eax
  804c42:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804c44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804c47:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804c4a:	73 06                	jae    804c52 <realloc_block+0x315>
  804c4c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804c4f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804c52:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804c55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804c58:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804c5b:	0f 8c 10 ff ff ff    	jl     804b71 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804c61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804c64:	83 c0 0a             	add    $0xa,%eax
  804c67:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804c6a:	8b 45 08             	mov    0x8(%ebp),%eax
  804c6d:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804c70:	74 23                	je     804c95 <realloc_block+0x358>
  804c72:	83 ec 0c             	sub    $0xc,%esp
  804c75:	ff 75 08             	pushl  0x8(%ebp)
  804c78:	e8 bb f5 ff ff       	call   804238 <get_block_size>
  804c7d:	83 c4 10             	add    $0x10,%esp
  804c80:	83 e8 0a             	sub    $0xa,%eax
  804c83:	83 ec 04             	sub    $0x4,%esp
  804c86:	50                   	push   %eax
  804c87:	ff 75 08             	pushl  0x8(%ebp)
  804c8a:	ff 75 c0             	pushl  -0x40(%ebp)
  804c8d:	e8 c9 e2 ff ff       	call   802f5b <memmove>
  804c92:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  804c95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804c98:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  804c9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804c9e:	88 c2                	mov    %al,%dl
  804ca0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804ca3:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  804ca5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804ca8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  804cac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804caf:	eb 52                	jmp    804d03 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  804cb1:	83 ec 0c             	sub    $0xc,%esp
  804cb4:	ff 75 0c             	pushl  0xc(%ebp)
  804cb7:	e8 ac f5 ff ff       	call   804268 <alloc_block>
  804cbc:	83 c4 10             	add    $0x10,%esp
  804cbf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  804cc2:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  804cc6:	74 36                	je     804cfe <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804cc8:	83 ec 0c             	sub    $0xc,%esp
  804ccb:	ff 75 08             	pushl  0x8(%ebp)
  804cce:	e8 65 f5 ff ff       	call   804238 <get_block_size>
  804cd3:	83 c4 10             	add    $0x10,%esp
  804cd6:	83 e8 0a             	sub    $0xa,%eax
  804cd9:	83 ec 04             	sub    $0x4,%esp
  804cdc:	50                   	push   %eax
  804cdd:	ff 75 08             	pushl  0x8(%ebp)
  804ce0:	ff 75 b8             	pushl  -0x48(%ebp)
  804ce3:	e8 fb e1 ff ff       	call   802ee3 <memcpy>
  804ce8:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804ceb:	83 ec 0c             	sub    $0xc,%esp
  804cee:	ff 75 08             	pushl  0x8(%ebp)
  804cf1:	e8 28 fa ff ff       	call   80471e <free_block>
  804cf6:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804cf9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804cfc:	eb 05                	jmp    804d03 <realloc_block+0x3c6>
	}
	return NULL;
  804cfe:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804d03:	c9                   	leave  
  804d04:	c3                   	ret    
  804d05:	66 90                	xchg   %ax,%ax
  804d07:	90                   	nop

00804d08 <__udivdi3>:
  804d08:	55                   	push   %ebp
  804d09:	57                   	push   %edi
  804d0a:	56                   	push   %esi
  804d0b:	53                   	push   %ebx
  804d0c:	83 ec 1c             	sub    $0x1c,%esp
  804d0f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804d13:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804d17:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804d1b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804d1f:	89 ca                	mov    %ecx,%edx
  804d21:	89 f8                	mov    %edi,%eax
  804d23:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804d27:	85 f6                	test   %esi,%esi
  804d29:	75 2d                	jne    804d58 <__udivdi3+0x50>
  804d2b:	39 cf                	cmp    %ecx,%edi
  804d2d:	77 65                	ja     804d94 <__udivdi3+0x8c>
  804d2f:	89 fd                	mov    %edi,%ebp
  804d31:	85 ff                	test   %edi,%edi
  804d33:	75 0b                	jne    804d40 <__udivdi3+0x38>
  804d35:	b8 01 00 00 00       	mov    $0x1,%eax
  804d3a:	31 d2                	xor    %edx,%edx
  804d3c:	f7 f7                	div    %edi
  804d3e:	89 c5                	mov    %eax,%ebp
  804d40:	31 d2                	xor    %edx,%edx
  804d42:	89 c8                	mov    %ecx,%eax
  804d44:	f7 f5                	div    %ebp
  804d46:	89 c1                	mov    %eax,%ecx
  804d48:	89 d8                	mov    %ebx,%eax
  804d4a:	f7 f5                	div    %ebp
  804d4c:	89 cf                	mov    %ecx,%edi
  804d4e:	89 fa                	mov    %edi,%edx
  804d50:	83 c4 1c             	add    $0x1c,%esp
  804d53:	5b                   	pop    %ebx
  804d54:	5e                   	pop    %esi
  804d55:	5f                   	pop    %edi
  804d56:	5d                   	pop    %ebp
  804d57:	c3                   	ret    
  804d58:	39 ce                	cmp    %ecx,%esi
  804d5a:	77 28                	ja     804d84 <__udivdi3+0x7c>
  804d5c:	0f bd fe             	bsr    %esi,%edi
  804d5f:	83 f7 1f             	xor    $0x1f,%edi
  804d62:	75 40                	jne    804da4 <__udivdi3+0x9c>
  804d64:	39 ce                	cmp    %ecx,%esi
  804d66:	72 0a                	jb     804d72 <__udivdi3+0x6a>
  804d68:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804d6c:	0f 87 9e 00 00 00    	ja     804e10 <__udivdi3+0x108>
  804d72:	b8 01 00 00 00       	mov    $0x1,%eax
  804d77:	89 fa                	mov    %edi,%edx
  804d79:	83 c4 1c             	add    $0x1c,%esp
  804d7c:	5b                   	pop    %ebx
  804d7d:	5e                   	pop    %esi
  804d7e:	5f                   	pop    %edi
  804d7f:	5d                   	pop    %ebp
  804d80:	c3                   	ret    
  804d81:	8d 76 00             	lea    0x0(%esi),%esi
  804d84:	31 ff                	xor    %edi,%edi
  804d86:	31 c0                	xor    %eax,%eax
  804d88:	89 fa                	mov    %edi,%edx
  804d8a:	83 c4 1c             	add    $0x1c,%esp
  804d8d:	5b                   	pop    %ebx
  804d8e:	5e                   	pop    %esi
  804d8f:	5f                   	pop    %edi
  804d90:	5d                   	pop    %ebp
  804d91:	c3                   	ret    
  804d92:	66 90                	xchg   %ax,%ax
  804d94:	89 d8                	mov    %ebx,%eax
  804d96:	f7 f7                	div    %edi
  804d98:	31 ff                	xor    %edi,%edi
  804d9a:	89 fa                	mov    %edi,%edx
  804d9c:	83 c4 1c             	add    $0x1c,%esp
  804d9f:	5b                   	pop    %ebx
  804da0:	5e                   	pop    %esi
  804da1:	5f                   	pop    %edi
  804da2:	5d                   	pop    %ebp
  804da3:	c3                   	ret    
  804da4:	bd 20 00 00 00       	mov    $0x20,%ebp
  804da9:	89 eb                	mov    %ebp,%ebx
  804dab:	29 fb                	sub    %edi,%ebx
  804dad:	89 f9                	mov    %edi,%ecx
  804daf:	d3 e6                	shl    %cl,%esi
  804db1:	89 c5                	mov    %eax,%ebp
  804db3:	88 d9                	mov    %bl,%cl
  804db5:	d3 ed                	shr    %cl,%ebp
  804db7:	89 e9                	mov    %ebp,%ecx
  804db9:	09 f1                	or     %esi,%ecx
  804dbb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804dbf:	89 f9                	mov    %edi,%ecx
  804dc1:	d3 e0                	shl    %cl,%eax
  804dc3:	89 c5                	mov    %eax,%ebp
  804dc5:	89 d6                	mov    %edx,%esi
  804dc7:	88 d9                	mov    %bl,%cl
  804dc9:	d3 ee                	shr    %cl,%esi
  804dcb:	89 f9                	mov    %edi,%ecx
  804dcd:	d3 e2                	shl    %cl,%edx
  804dcf:	8b 44 24 08          	mov    0x8(%esp),%eax
  804dd3:	88 d9                	mov    %bl,%cl
  804dd5:	d3 e8                	shr    %cl,%eax
  804dd7:	09 c2                	or     %eax,%edx
  804dd9:	89 d0                	mov    %edx,%eax
  804ddb:	89 f2                	mov    %esi,%edx
  804ddd:	f7 74 24 0c          	divl   0xc(%esp)
  804de1:	89 d6                	mov    %edx,%esi
  804de3:	89 c3                	mov    %eax,%ebx
  804de5:	f7 e5                	mul    %ebp
  804de7:	39 d6                	cmp    %edx,%esi
  804de9:	72 19                	jb     804e04 <__udivdi3+0xfc>
  804deb:	74 0b                	je     804df8 <__udivdi3+0xf0>
  804ded:	89 d8                	mov    %ebx,%eax
  804def:	31 ff                	xor    %edi,%edi
  804df1:	e9 58 ff ff ff       	jmp    804d4e <__udivdi3+0x46>
  804df6:	66 90                	xchg   %ax,%ax
  804df8:	8b 54 24 08          	mov    0x8(%esp),%edx
  804dfc:	89 f9                	mov    %edi,%ecx
  804dfe:	d3 e2                	shl    %cl,%edx
  804e00:	39 c2                	cmp    %eax,%edx
  804e02:	73 e9                	jae    804ded <__udivdi3+0xe5>
  804e04:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804e07:	31 ff                	xor    %edi,%edi
  804e09:	e9 40 ff ff ff       	jmp    804d4e <__udivdi3+0x46>
  804e0e:	66 90                	xchg   %ax,%ax
  804e10:	31 c0                	xor    %eax,%eax
  804e12:	e9 37 ff ff ff       	jmp    804d4e <__udivdi3+0x46>
  804e17:	90                   	nop

00804e18 <__umoddi3>:
  804e18:	55                   	push   %ebp
  804e19:	57                   	push   %edi
  804e1a:	56                   	push   %esi
  804e1b:	53                   	push   %ebx
  804e1c:	83 ec 1c             	sub    $0x1c,%esp
  804e1f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804e23:	8b 74 24 34          	mov    0x34(%esp),%esi
  804e27:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804e2b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804e2f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804e33:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804e37:	89 f3                	mov    %esi,%ebx
  804e39:	89 fa                	mov    %edi,%edx
  804e3b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804e3f:	89 34 24             	mov    %esi,(%esp)
  804e42:	85 c0                	test   %eax,%eax
  804e44:	75 1a                	jne    804e60 <__umoddi3+0x48>
  804e46:	39 f7                	cmp    %esi,%edi
  804e48:	0f 86 a2 00 00 00    	jbe    804ef0 <__umoddi3+0xd8>
  804e4e:	89 c8                	mov    %ecx,%eax
  804e50:	89 f2                	mov    %esi,%edx
  804e52:	f7 f7                	div    %edi
  804e54:	89 d0                	mov    %edx,%eax
  804e56:	31 d2                	xor    %edx,%edx
  804e58:	83 c4 1c             	add    $0x1c,%esp
  804e5b:	5b                   	pop    %ebx
  804e5c:	5e                   	pop    %esi
  804e5d:	5f                   	pop    %edi
  804e5e:	5d                   	pop    %ebp
  804e5f:	c3                   	ret    
  804e60:	39 f0                	cmp    %esi,%eax
  804e62:	0f 87 ac 00 00 00    	ja     804f14 <__umoddi3+0xfc>
  804e68:	0f bd e8             	bsr    %eax,%ebp
  804e6b:	83 f5 1f             	xor    $0x1f,%ebp
  804e6e:	0f 84 ac 00 00 00    	je     804f20 <__umoddi3+0x108>
  804e74:	bf 20 00 00 00       	mov    $0x20,%edi
  804e79:	29 ef                	sub    %ebp,%edi
  804e7b:	89 fe                	mov    %edi,%esi
  804e7d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804e81:	89 e9                	mov    %ebp,%ecx
  804e83:	d3 e0                	shl    %cl,%eax
  804e85:	89 d7                	mov    %edx,%edi
  804e87:	89 f1                	mov    %esi,%ecx
  804e89:	d3 ef                	shr    %cl,%edi
  804e8b:	09 c7                	or     %eax,%edi
  804e8d:	89 e9                	mov    %ebp,%ecx
  804e8f:	d3 e2                	shl    %cl,%edx
  804e91:	89 14 24             	mov    %edx,(%esp)
  804e94:	89 d8                	mov    %ebx,%eax
  804e96:	d3 e0                	shl    %cl,%eax
  804e98:	89 c2                	mov    %eax,%edx
  804e9a:	8b 44 24 08          	mov    0x8(%esp),%eax
  804e9e:	d3 e0                	shl    %cl,%eax
  804ea0:	89 44 24 04          	mov    %eax,0x4(%esp)
  804ea4:	8b 44 24 08          	mov    0x8(%esp),%eax
  804ea8:	89 f1                	mov    %esi,%ecx
  804eaa:	d3 e8                	shr    %cl,%eax
  804eac:	09 d0                	or     %edx,%eax
  804eae:	d3 eb                	shr    %cl,%ebx
  804eb0:	89 da                	mov    %ebx,%edx
  804eb2:	f7 f7                	div    %edi
  804eb4:	89 d3                	mov    %edx,%ebx
  804eb6:	f7 24 24             	mull   (%esp)
  804eb9:	89 c6                	mov    %eax,%esi
  804ebb:	89 d1                	mov    %edx,%ecx
  804ebd:	39 d3                	cmp    %edx,%ebx
  804ebf:	0f 82 87 00 00 00    	jb     804f4c <__umoddi3+0x134>
  804ec5:	0f 84 91 00 00 00    	je     804f5c <__umoddi3+0x144>
  804ecb:	8b 54 24 04          	mov    0x4(%esp),%edx
  804ecf:	29 f2                	sub    %esi,%edx
  804ed1:	19 cb                	sbb    %ecx,%ebx
  804ed3:	89 d8                	mov    %ebx,%eax
  804ed5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804ed9:	d3 e0                	shl    %cl,%eax
  804edb:	89 e9                	mov    %ebp,%ecx
  804edd:	d3 ea                	shr    %cl,%edx
  804edf:	09 d0                	or     %edx,%eax
  804ee1:	89 e9                	mov    %ebp,%ecx
  804ee3:	d3 eb                	shr    %cl,%ebx
  804ee5:	89 da                	mov    %ebx,%edx
  804ee7:	83 c4 1c             	add    $0x1c,%esp
  804eea:	5b                   	pop    %ebx
  804eeb:	5e                   	pop    %esi
  804eec:	5f                   	pop    %edi
  804eed:	5d                   	pop    %ebp
  804eee:	c3                   	ret    
  804eef:	90                   	nop
  804ef0:	89 fd                	mov    %edi,%ebp
  804ef2:	85 ff                	test   %edi,%edi
  804ef4:	75 0b                	jne    804f01 <__umoddi3+0xe9>
  804ef6:	b8 01 00 00 00       	mov    $0x1,%eax
  804efb:	31 d2                	xor    %edx,%edx
  804efd:	f7 f7                	div    %edi
  804eff:	89 c5                	mov    %eax,%ebp
  804f01:	89 f0                	mov    %esi,%eax
  804f03:	31 d2                	xor    %edx,%edx
  804f05:	f7 f5                	div    %ebp
  804f07:	89 c8                	mov    %ecx,%eax
  804f09:	f7 f5                	div    %ebp
  804f0b:	89 d0                	mov    %edx,%eax
  804f0d:	e9 44 ff ff ff       	jmp    804e56 <__umoddi3+0x3e>
  804f12:	66 90                	xchg   %ax,%ax
  804f14:	89 c8                	mov    %ecx,%eax
  804f16:	89 f2                	mov    %esi,%edx
  804f18:	83 c4 1c             	add    $0x1c,%esp
  804f1b:	5b                   	pop    %ebx
  804f1c:	5e                   	pop    %esi
  804f1d:	5f                   	pop    %edi
  804f1e:	5d                   	pop    %ebp
  804f1f:	c3                   	ret    
  804f20:	3b 04 24             	cmp    (%esp),%eax
  804f23:	72 06                	jb     804f2b <__umoddi3+0x113>
  804f25:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804f29:	77 0f                	ja     804f3a <__umoddi3+0x122>
  804f2b:	89 f2                	mov    %esi,%edx
  804f2d:	29 f9                	sub    %edi,%ecx
  804f2f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804f33:	89 14 24             	mov    %edx,(%esp)
  804f36:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804f3a:	8b 44 24 04          	mov    0x4(%esp),%eax
  804f3e:	8b 14 24             	mov    (%esp),%edx
  804f41:	83 c4 1c             	add    $0x1c,%esp
  804f44:	5b                   	pop    %ebx
  804f45:	5e                   	pop    %esi
  804f46:	5f                   	pop    %edi
  804f47:	5d                   	pop    %ebp
  804f48:	c3                   	ret    
  804f49:	8d 76 00             	lea    0x0(%esi),%esi
  804f4c:	2b 04 24             	sub    (%esp),%eax
  804f4f:	19 fa                	sbb    %edi,%edx
  804f51:	89 d1                	mov    %edx,%ecx
  804f53:	89 c6                	mov    %eax,%esi
  804f55:	e9 71 ff ff ff       	jmp    804ecb <__umoddi3+0xb3>
  804f5a:	66 90                	xchg   %ax,%ax
  804f5c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804f60:	72 ea                	jb     804f4c <__umoddi3+0x134>
  804f62:	89 d9                	mov    %ebx,%ecx
  804f64:	e9 62 ff ff ff       	jmp    804ecb <__umoddi3+0xb3>
