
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
  800067:	e8 d6 3a 00 00       	call   803b42 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 19 3b 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 f0 32 00 00       	call   8033b7 <malloc>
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
  8000df:	e8 5e 3a 00 00       	call   803b42 <sys_calculate_free_frames>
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
  800125:	68 60 4d 80 00       	push   $0x804d60
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 b0 21 00 00       	call   8022e1 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 54 3a 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 dc 4d 80 00       	push   $0x804ddc
  800150:	6a 0c                	push   $0xc
  800152:	e8 8a 21 00 00       	call   8022e1 <cprintf_colored>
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
  800174:	e8 c9 39 00 00       	call   803b42 <sys_calculate_free_frames>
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
  8001b9:	e8 84 39 00 00       	call   803b42 <sys_calculate_free_frames>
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
  8001f8:	68 54 4e 80 00       	push   $0x804e54
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 dd 20 00 00       	call   8022e1 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 81 39 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 e0 4e 80 00       	push   $0x804ee0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 b0 20 00 00       	call   8022e1 <cprintf_colored>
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
  800270:	e8 58 3c 00 00       	call   803ecd <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 58 4f 80 00       	push   $0x804f58
  80028f:	6a 0c                	push   $0xc
  800291:	e8 4b 20 00 00       	call   8022e1 <cprintf_colored>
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
  8002ae:	e8 8f 38 00 00       	call   803b42 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 d2 38 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 30 33 00 00       	call   803601 <free>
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
  8002fc:	e8 8c 38 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 90 4f 80 00       	push   $0x804f90
  800318:	6a 0c                	push   $0xc
  80031a:	e8 c2 1f 00 00       	call   8022e1 <cprintf_colored>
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
  8003b4:	68 dc 4f 80 00       	push   $0x804fdc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 21 1f 00 00       	call   8022e1 <cprintf_colored>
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
  8003d8:	e8 f0 3a 00 00       	call   803ecd <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 18 50 80 00       	push   $0x805018
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 e3 1e 00 00       	call   8022e1 <cprintf_colored>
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
  800414:	68 50 50 80 00       	push   $0x805050
  800419:	6a 03                	push   $0x3
  80041b:	e8 c1 1e 00 00       	call   8022e1 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 8a 2f 00 00       	call   8033b7 <malloc>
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
  800479:	68 9c 50 80 00       	push   $0x80509c
  80047e:	6a 03                	push   $0x3
  800480:	e8 5c 1e 00 00       	call   8022e1 <cprintf_colored>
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
  800542:	68 cc 50 80 00       	push   $0x8050cc
  800547:	6a 0c                	push   $0xc
  800549:	e8 93 1d 00 00       	call   8022e1 <cprintf_colored>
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
  80061c:	68 cc 50 80 00       	push   $0x8050cc
  800621:	6a 0c                	push   $0xc
  800623:	e8 b9 1c 00 00       	call   8022e1 <cprintf_colored>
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
  8006f6:	68 cc 50 80 00       	push   $0x8050cc
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 df 1b 00 00       	call   8022e1 <cprintf_colored>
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
  8007d0:	68 cc 50 80 00       	push   $0x8050cc
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 05 1b 00 00       	call   8022e1 <cprintf_colored>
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
  8008aa:	68 cc 50 80 00       	push   $0x8050cc
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 2b 1a 00 00       	call   8022e1 <cprintf_colored>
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
  800984:	68 cc 50 80 00       	push   $0x8050cc
  800989:	6a 0c                	push   $0xc
  80098b:	e8 51 19 00 00       	call   8022e1 <cprintf_colored>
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
  800a82:	68 cc 50 80 00       	push   $0x8050cc
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 53 18 00 00       	call   8022e1 <cprintf_colored>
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
  800b80:	68 cc 50 80 00       	push   $0x8050cc
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 55 17 00 00       	call   8022e1 <cprintf_colored>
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
  800c7e:	68 cc 50 80 00       	push   $0x8050cc
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 57 16 00 00       	call   8022e1 <cprintf_colored>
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
  800d7c:	68 cc 50 80 00       	push   $0x8050cc
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 59 15 00 00       	call   8022e1 <cprintf_colored>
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
  800e69:	68 cc 50 80 00       	push   $0x8050cc
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 6c 14 00 00       	call   8022e1 <cprintf_colored>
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
  800f56:	68 cc 50 80 00       	push   $0x8050cc
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 7f 13 00 00       	call   8022e1 <cprintf_colored>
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
  801043:	68 cc 50 80 00       	push   $0x8050cc
  801048:	6a 0c                	push   $0xc
  80104a:	e8 92 12 00 00       	call   8022e1 <cprintf_colored>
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
  801066:	68 1e 51 80 00       	push   $0x80511e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 6f 12 00 00       	call   8022e1 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 b7 2a 00 00       	call   803b42 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 f7 2a 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 f1 22 00 00       	call   8033b7 <malloc>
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
  8010f0:	68 3c 51 80 00       	push   $0x80513c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 e5 11 00 00       	call   8022e1 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 89 2a 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 78 51 80 00       	push   $0x805178
  801121:	6a 0c                	push   $0xc
  801123:	e8 b9 11 00 00       	call   8022e1 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 12 2a 00 00       	call   803b42 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 e8 51 80 00       	push   $0x8051e8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 8d 11 00 00       	call   8022e1 <cprintf_colored>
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
  80117e:	e8 34 22 00 00       	call   8033b7 <malloc>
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
  801225:	68 30 52 80 00       	push   $0x805230
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 b0 10 00 00       	call   8022e1 <cprintf_colored>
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
  801256:	e8 72 2c 00 00       	call   803ecd <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 90 52 80 00       	push   $0x805290
  801275:	6a 0c                	push   $0xc
  801277:	e8 65 10 00 00       	call   8022e1 <cprintf_colored>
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
  801297:	e8 df 18 00 00       	call   802b7b <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 86 28 00 00       	call   803b42 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 c9 28 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 d4 52 80 00       	push   $0x8052d4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 ef 0f 00 00       	call   8022e1 <cprintf_colored>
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
  801339:	68 0c 53 80 00       	push   $0x80530c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 2b 53 80 00       	push   $0x80532b
  801348:	e8 99 0c 00 00       	call   801fe6 <_panic>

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
  801391:	68 48 53 80 00       	push   $0x805348
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 2b 53 80 00       	push   $0x80532b
  8013a0:	e8 41 0c 00 00       	call   801fe6 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 68 53 80 00       	push   $0x805368
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 2d 0f 00 00       	call   8022e1 <cprintf_colored>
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
  8013e3:	68 c0 53 80 00       	push   $0x8053c0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 f2 0e 00 00       	call   8022e1 <cprintf_colored>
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
  801420:	68 0c 54 80 00       	push   $0x80540c
  801425:	6a 03                	push   $0x3
  801427:	e8 b5 0e 00 00       	call   8022e1 <cprintf_colored>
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
  80149f:	68 4c 54 80 00       	push   $0x80544c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 36 0e 00 00       	call   8022e1 <cprintf_colored>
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
  80155a:	68 a4 54 80 00       	push   $0x8054a4
  80155f:	6a 03                	push   $0x3
  801561:	e8 7b 0d 00 00       	call   8022e1 <cprintf_colored>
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
  8015fe:	68 cb 54 80 00       	push   $0x8054cb
  801603:	6a 0c                	push   $0xc
  801605:	e8 d7 0c 00 00       	call   8022e1 <cprintf_colored>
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
  80162b:	68 e0 54 80 00       	push   $0x8054e0
  801630:	6a 03                	push   $0x3
  801632:	e8 aa 0c 00 00       	call   8022e1 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 40 25 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 0c 55 80 00       	push   $0x80550c
  801667:	6a 0c                	push   $0xc
  801669:	e8 73 0c 00 00       	call   8022e1 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 c9 24 00 00       	call   803b42 <sys_calculate_free_frames>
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
  8016cd:	68 78 55 80 00       	push   $0x805578
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 08 0c 00 00       	call   8022e1 <cprintf_colored>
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
  8016f8:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016ff:	00 00 00 
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801702:	a1 38 72 94 00       	mov    0x947238,%eax
  801707:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80170d:	a1 38 72 94 00       	mov    0x947238,%eax
  801712:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801718:	39 c2                	cmp    %eax,%edx
  80171a:	72 14                	jb     801730 <_main+0x42>
			panic("InitialWSError1: Please increase the WS size");
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	68 d0 55 80 00       	push   $0x8055d0
  801724:	6a 16                	push   $0x16
  801726:	68 fd 55 80 00       	push   $0x8055fd
  80172b:	e8 b6 08 00 00       	call   801fe6 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	//1. Alloc some spaces
	int eval = 0;
  801730:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~1. Alloc some spaces [50%]\n");
  801737:	83 ec 08             	sub    $0x8,%esp
  80173a:	68 11 56 80 00       	push   $0x805611
  80173f:	6a 03                	push   $0x3
  801741:	e8 9b 0b 00 00       	call   8022e1 <cprintf_colored>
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
  8017a3:	68 30 56 80 00       	push   $0x805630
  8017a8:	6a 03                	push   $0x3
  8017aa:	e8 32 0b 00 00       	call   8022e1 <cprintf_colored>
  8017af:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8017b2:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8017b9:	e8 84 23 00 00       	call   803b42 <sys_calculate_free_frames>
  8017be:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8017c1:	e8 c7 23 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  8017c6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		int remainPagesInWS = myEnv->page_WS_max_size - LIST_SIZE(&(myEnv->page_WS_active_list)) ;
  8017c9:	a1 38 72 94 00       	mov    0x947238,%eax
  8017ce:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8017d4:	a1 38 72 94 00       	mov    0x947238,%eax
  8017d9:	8b 80 98 00 00 00    	mov    0x98(%eax),%eax
  8017df:	29 c2                	sub    %eax,%edx
  8017e1:	89 d0                	mov    %edx,%eax
  8017e3:	89 45 bc             	mov    %eax,-0x44(%ebp)
		int requiredNumOf2KBBlks = MIN(remainPagesInWS, ((USER_HEAP_MAX-USER_HEAP_START)/PAGE_SIZE - numOfAllocPages)) * 2;
  8017e6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8017e9:	89 45 b8             	mov    %eax,-0x48(%ebp)
  8017ec:	a1 30 72 94 00       	mov    0x947230,%eax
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
  801823:	e8 8f 1b 00 00       	call   8033b7 <malloc>
  801828:	83 c4 10             	add    $0x10,%esp
  80182b:	89 45 a4             	mov    %eax,-0x5c(%ebp)
		}
		numOfAllocBlocksPerSize[curIndex]++ ;
  80182e:	8b 45 ac             	mov    -0x54(%ebp),%eax
  801831:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  801838:	8d 50 01             	lea    0x1(%eax),%edx
  80183b:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80183e:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)
		//Fill-up the remaining pages in WS with 2KB alloc's
		{
			//malloc((USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE);
		}
		uint32 currentVA = USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
  801845:	a1 30 72 94 00       	mov    0x947230,%eax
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
  801874:	68 6c 56 80 00       	push   $0x80566c
  801879:	e8 36 0a 00 00       	call   8022b4 <cprintf>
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
  80189d:	68 9b 56 80 00       	push   $0x80569b
  8018a2:	e8 0d 0a 00 00       	call   8022b4 <cprintf>
  8018a7:	83 c4 10             	add    $0x10,%esp
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  8018aa:	8b 45 a8             	mov    -0x58(%ebp),%eax
  8018ad:	83 ec 0c             	sub    $0xc,%esp
  8018b0:	50                   	push   %eax
  8018b1:	e8 01 1b 00 00       	call   8033b7 <malloc>
  8018b6:	83 c4 10             	add    $0x10,%esp
  8018b9:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}
			numOfAllocBlocksPerSize[curIndex]++ ;
  8018bc:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8018bf:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  8018c6:	8d 50 01             	lea    0x1(%eax),%edx
  8018c9:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8018cc:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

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
  801911:	68 a0 56 80 00       	push   $0x8056a0
  801916:	6a 0c                	push   $0xc
  801918:	e8 c4 09 00 00       	call   8022e1 <cprintf_colored>
  80191d:	83 c4 20             	add    $0x20,%esp
			}
			if (i%2 == 0)
  801920:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801923:	83 e0 01             	and    $0x1,%eax
  801926:	85 c0                	test   %eax,%eax
  801928:	75 12                	jne    80193c <_main+0x24e>
			{
				numOfAllocPages++;
  80192a:	a1 30 72 94 00       	mov    0x947230,%eax
  80192f:	40                   	inc    %eax
  801930:	a3 30 72 94 00       	mov    %eax,0x947230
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
  80194e:	68 ef 56 80 00       	push   $0x8056ef
  801953:	e8 5c 09 00 00       	call   8022b4 <cprintf>
  801958:	83 c4 10             	add    $0x10,%esp
		//Fill-up the remaining pages in UHEAP with one BIG alloc
		uint32 oneBigAllocSize = (USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE ;
  80195b:	a1 30 72 94 00       	mov    0x947230,%eax
  801960:	c1 e0 0c             	shl    $0xc,%eax
  801963:	ba 00 00 00 20       	mov    $0x20000000,%edx
  801968:	29 c2                	sub    %eax,%edx
  80196a:	89 d0                	mov    %edx,%eax
  80196c:	89 45 90             	mov    %eax,-0x70(%ebp)
		{
			malloc(oneBigAllocSize);
  80196f:	83 ec 0c             	sub    $0xc,%esp
  801972:	ff 75 90             	pushl  -0x70(%ebp)
  801975:	e8 3d 1a 00 00       	call   8033b7 <malloc>
  80197a:	83 c4 10             	add    $0x10,%esp
		}
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  80197d:	e8 0b 22 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  801982:	89 45 8c             	mov    %eax,-0x74(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801985:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801988:	3b 45 8c             	cmp    -0x74(%ebp),%eax
  80198b:	74 19                	je     8019a6 <_main+0x2b8>
  80198d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801994:	83 ec 08             	sub    $0x8,%esp
  801997:	68 0c 55 80 00       	push   $0x80550c
  80199c:	6a 0c                	push   $0xc
  80199e:	e8 3e 09 00 00       	call   8022e1 <cprintf_colored>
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
  8019ba:	68 f4 56 80 00       	push   $0x8056f4
  8019bf:	6a 03                	push   $0x3
  8019c1:	e8 1b 09 00 00       	call   8022e1 <cprintf_colored>
  8019c6:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8019c9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8019d0:	e8 6d 21 00 00       	call   803b42 <sys_calculate_free_frames>
  8019d5:	89 45 88             	mov    %eax,-0x78(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8019d8:	e8 b0 21 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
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
  801a0e:	e8 a4 19 00 00       	call   8033b7 <malloc>
  801a13:	83 c4 10             	add    $0x10,%esp
  801a16:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}

			numOfAllocBlocksPerSize[l]++ ;
  801a19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1c:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  801a23:	8d 50 01             	lea    0x1(%eax),%edx
  801a26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a29:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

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
  801a75:	68 30 57 80 00       	push   $0x805730
  801a7a:	6a 0c                	push   $0xc
  801a7c:	e8 60 08 00 00       	call   8022e1 <cprintf_colored>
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
  801a9b:	e8 ed 20 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  801aa0:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801aa6:	8b 45 84             	mov    -0x7c(%ebp),%eax
  801aa9:	3b 85 70 ff ff ff    	cmp    -0x90(%ebp),%eax
  801aaf:	74 19                	je     801aca <_main+0x3dc>
  801ab1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ab8:	83 ec 08             	sub    $0x8,%esp
  801abb:	68 80 57 80 00       	push   $0x805780
  801ac0:	6a 0c                	push   $0xc
  801ac2:	e8 1a 08 00 00       	call   8022e1 <cprintf_colored>
  801ac7:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801aca:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801acd:	e8 70 20 00 00       	call   803b42 <sys_calculate_free_frames>
  801ad2:	29 c3                	sub    %eax,%ebx
  801ad4:	89 da                	mov    %ebx,%edx
  801ad6:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  801adc:	39 c2                	cmp    %eax,%edx
  801ade:	74 29                	je     801b09 <_main+0x41b>
  801ae0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ae7:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801aea:	e8 53 20 00 00       	call   803b42 <sys_calculate_free_frames>
  801aef:	29 c3                	sub    %eax,%ebx
  801af1:	89 d8                	mov    %ebx,%eax
  801af3:	50                   	push   %eax
  801af4:	ff b5 74 ff ff ff    	pushl  -0x8c(%ebp)
  801afa:	68 ec 57 80 00       	push   $0x8057ec
  801aff:	6a 0c                	push   $0xc
  801b01:	e8 db 07 00 00       	call   8022e1 <cprintf_colored>
  801b06:	83 c4 10             	add    $0x10,%esp
		if (is_correct) eval += 10;
  801b09:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b0d:	74 04                	je     801b13 <_main+0x425>
  801b0f:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	}

	//4. Run out-of-heap memory
	cprintf_colored(TEXT_cyan,"%~4. Run out-of-heap memory [15%]\n");
  801b13:	83 ec 08             	sub    $0x8,%esp
  801b16:	68 40 58 80 00       	push   $0x805840
  801b1b:	6a 03                	push   $0x3
  801b1d:	e8 bf 07 00 00       	call   8022e1 <cprintf_colored>
  801b22:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801b25:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801b2c:	e8 11 20 00 00       	call   803b42 <sys_calculate_free_frames>
  801b31:	89 85 6c ff ff ff    	mov    %eax,-0x94(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  801b37:	e8 51 20 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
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
  801b6f:	e8 43 18 00 00       	call   8033b7 <malloc>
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
  801bc8:	68 64 58 80 00       	push   $0x805864
  801bcd:	6a 0c                	push   $0xc
  801bcf:	e8 0d 07 00 00       	call   8022e1 <cprintf_colored>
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
  801bee:	e8 9a 1f 00 00       	call   803b8d <sys_pf_calculate_allocated_pages>
  801bf3:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801bf9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  801bff:	3b 85 50 ff ff ff    	cmp    -0xb0(%ebp),%eax
  801c05:	74 19                	je     801c20 <_main+0x532>
  801c07:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c0e:	83 ec 08             	sub    $0x8,%esp
  801c11:	68 0c 55 80 00       	push   $0x80550c
  801c16:	6a 0c                	push   $0xc
  801c18:	e8 c4 06 00 00       	call   8022e1 <cprintf_colored>
  801c1d:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801c20:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c26:	e8 17 1f 00 00       	call   803b42 <sys_calculate_free_frames>
  801c2b:	29 c3                	sub    %eax,%ebx
  801c2d:	89 da                	mov    %ebx,%edx
  801c2f:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  801c35:	39 c2                	cmp    %eax,%edx
  801c37:	74 2c                	je     801c65 <_main+0x577>
  801c39:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c40:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c46:	e8 f7 1e 00 00       	call   803b42 <sys_calculate_free_frames>
  801c4b:	29 c3                	sub    %eax,%ebx
  801c4d:	89 d8                	mov    %ebx,%eax
  801c4f:	50                   	push   %eax
  801c50:	ff b5 54 ff ff ff    	pushl  -0xac(%ebp)
  801c56:	68 b4 58 80 00       	push   $0x8058b4
  801c5b:	6a 0c                	push   $0xc
  801c5d:	e8 7f 06 00 00       	call   8022e1 <cprintf_colored>
  801c62:	83 c4 10             	add    $0x10,%esp
		if (is_correct) eval += 20;
  801c65:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c69:	74 04                	je     801c6f <_main+0x581>
  801c6b:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	//5. Check Permissions
	cprintf_colored(TEXT_cyan,"%~\n5. Check permissions of allocated spaces in BLOCK ALLOCATOR [10%]\n");
  801c6f:	83 ec 08             	sub    $0x8,%esp
  801c72:	68 08 59 80 00       	push   $0x805908
  801c77:	6a 03                	push   $0x3
  801c79:	e8 63 06 00 00       	call   8022e1 <cprintf_colored>
  801c7e:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801c81:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		uint32 lastAllocAddress = (uint32)ptr_allocations[8] + 2*Mega ;
  801c88:	a1 40 70 80 00       	mov    0x807040,%eax
  801c8d:	05 00 00 20 00       	add    $0x200000,%eax
  801c92:	89 85 4c ff ff ff    	mov    %eax,-0xb4(%ebp)
		uint64 va;
		uint32 endVA = 	USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
  801c98:	a1 30 72 94 00       	mov    0x947230,%eax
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
  801d0c:	68 50 59 80 00       	push   $0x805950
  801d11:	6a 0c                	push   $0xc
  801d13:	e8 c9 05 00 00       	call   8022e1 <cprintf_colored>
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
  801d54:	68 c4 59 80 00       	push   $0x8059c4
  801d59:	6a 0a                	push   $0xa
  801d5b:	e8 81 05 00 00       	call   8022e1 <cprintf_colored>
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
  801d75:	e8 90 1f 00 00       	call   803d0a <sys_getenvindex>
  801d7a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d7d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d80:	89 d0                	mov    %edx,%eax
  801d82:	c1 e0 03             	shl    $0x3,%eax
  801d85:	01 d0                	add    %edx,%eax
  801d87:	c1 e0 07             	shl    $0x7,%eax
  801d8a:	01 d0                	add    %edx,%eax
  801d8c:	c1 e0 02             	shl    $0x2,%eax
  801d8f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d94:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d99:	a1 38 72 94 00       	mov    0x947238,%eax
  801d9e:	8a 40 18             	mov    0x18(%eax),%al
  801da1:	84 c0                	test   %al,%al
  801da3:	74 0d                	je     801db2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801da5:	a1 38 72 94 00       	mov    0x947238,%eax
  801daa:	83 c0 18             	add    $0x18,%eax
  801dad:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801db2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db6:	7e 0a                	jle    801dc2 <libmain+0x59>
		binaryname = argv[0];
  801db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbb:	8b 00                	mov    (%eax),%eax
  801dbd:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801dc2:	83 ec 08             	sub    $0x8,%esp
  801dc5:	ff 75 0c             	pushl  0xc(%ebp)
  801dc8:	ff 75 08             	pushl  0x8(%ebp)
  801dcb:	e8 1e f9 ff ff       	call   8016ee <_main>
  801dd0:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dd3:	a1 00 70 80 00       	mov    0x807000,%eax
  801dd8:	85 c0                	test   %eax,%eax
  801dda:	0f 84 d4 01 00 00    	je     801fb4 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801de0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801de6:	bb 77 5b 80 00       	mov    $0x805b77,%ebx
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
  801e1e:	e8 e7 20 00 00       	call   803f0a <sys_utilities>
  801e23:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e26:	e8 67 1c 00 00       	call   803a92 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e2b:	83 ec 0c             	sub    $0xc,%esp
  801e2e:	68 14 5a 80 00       	push   $0x805a14
  801e33:	e8 7c 04 00 00       	call   8022b4 <cprintf>
  801e38:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	74 58                	je     801e9a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e42:	e8 e1 20 00 00       	call   803f28 <sys_get_optimal_num_faults>
  801e47:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e4a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e50:	bb db 5b 80 00       	mov    $0x805bdb,%ebx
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
  801e7d:	e8 88 20 00 00       	call   803f0a <sys_utilities>
  801e82:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e85:	83 ec 08             	sub    $0x8,%esp
  801e88:	ff 75 dc             	pushl  -0x24(%ebp)
  801e8b:	68 3c 5a 80 00       	push   $0x805a3c
  801e90:	e8 1f 04 00 00       	call   8022b4 <cprintf>
  801e95:	83 c4 10             	add    $0x10,%esp
  801e98:	eb 59                	jmp    801ef3 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e9a:	a1 38 72 94 00       	mov    0x947238,%eax
  801e9f:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801ea5:	a1 38 72 94 00       	mov    0x947238,%eax
  801eaa:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801eb0:	83 ec 04             	sub    $0x4,%esp
  801eb3:	52                   	push   %edx
  801eb4:	50                   	push   %eax
  801eb5:	68 60 5a 80 00       	push   $0x805a60
  801eba:	e8 f5 03 00 00       	call   8022b4 <cprintf>
  801ebf:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801ec2:	a1 38 72 94 00       	mov    0x947238,%eax
  801ec7:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801ecd:	a1 38 72 94 00       	mov    0x947238,%eax
  801ed2:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801ed8:	a1 38 72 94 00       	mov    0x947238,%eax
  801edd:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801ee3:	51                   	push   %ecx
  801ee4:	52                   	push   %edx
  801ee5:	50                   	push   %eax
  801ee6:	68 8c 5a 80 00       	push   $0x805a8c
  801eeb:	e8 c4 03 00 00       	call   8022b4 <cprintf>
  801ef0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801ef3:	a1 38 72 94 00       	mov    0x947238,%eax
  801ef8:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801efe:	83 ec 08             	sub    $0x8,%esp
  801f01:	50                   	push   %eax
  801f02:	68 e9 5a 80 00       	push   $0x805ae9
  801f07:	e8 a8 03 00 00       	call   8022b4 <cprintf>
  801f0c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801f0f:	83 ec 0c             	sub    $0xc,%esp
  801f12:	68 02 5b 80 00       	push   $0x805b02
  801f17:	e8 98 03 00 00       	call   8022b4 <cprintf>
  801f1c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f26:	eb 29                	jmp    801f51 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f28:	a1 38 72 94 00       	mov    0x947238,%eax
  801f2d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f30:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f36:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801f3a:	83 ec 04             	sub    $0x4,%esp
  801f3d:	50                   	push   %eax
  801f3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f41:	68 1e 5b 80 00       	push   $0x805b1e
  801f46:	e8 69 03 00 00       	call   8022b4 <cprintf>
  801f4b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f4e:	ff 45 e4             	incl   -0x1c(%ebp)
  801f51:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801f55:	7e d1                	jle    801f28 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f57:	83 ec 0c             	sub    $0xc,%esp
  801f5a:	68 2d 5b 80 00       	push   $0x805b2d
  801f5f:	e8 50 03 00 00       	call   8022b4 <cprintf>
  801f64:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801f67:	a1 38 72 94 00       	mov    0x947238,%eax
  801f6c:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801f72:	83 ec 08             	sub    $0x8,%esp
  801f75:	50                   	push   %eax
  801f76:	68 34 5b 80 00       	push   $0x805b34
  801f7b:	e8 34 03 00 00       	call   8022b4 <cprintf>
  801f80:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801f83:	a1 38 72 94 00       	mov    0x947238,%eax
  801f88:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801f8e:	83 ec 08             	sub    $0x8,%esp
  801f91:	50                   	push   %eax
  801f92:	68 54 5b 80 00       	push   $0x805b54
  801f97:	e8 18 03 00 00       	call   8022b4 <cprintf>
  801f9c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f9f:	83 ec 0c             	sub    $0xc,%esp
  801fa2:	68 14 5a 80 00       	push   $0x805a14
  801fa7:	e8 08 03 00 00       	call   8022b4 <cprintf>
  801fac:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801faf:	e8 f8 1a 00 00       	call   803aac <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801fb4:	e8 1f 00 00 00       	call   801fd8 <exit>
}
  801fb9:	90                   	nop
  801fba:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fbd:	5b                   	pop    %ebx
  801fbe:	5e                   	pop    %esi
  801fbf:	5f                   	pop    %edi
  801fc0:	5d                   	pop    %ebp
  801fc1:	c3                   	ret    

00801fc2 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
  801fc5:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fc8:	83 ec 0c             	sub    $0xc,%esp
  801fcb:	6a 00                	push   $0x0
  801fcd:	e8 04 1d 00 00       	call   803cd6 <sys_destroy_env>
  801fd2:	83 c4 10             	add    $0x10,%esp
}
  801fd5:	90                   	nop
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <exit>:

void
exit(void)
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
  801fdb:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fde:	e8 59 1d 00 00       	call   803d3c <sys_exit_env>
}
  801fe3:	90                   	nop
  801fe4:	c9                   	leave  
  801fe5:	c3                   	ret    

00801fe6 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fe6:	55                   	push   %ebp
  801fe7:	89 e5                	mov    %esp,%ebp
  801fe9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fec:	8d 45 10             	lea    0x10(%ebp),%eax
  801fef:	83 c0 04             	add    $0x4,%eax
  801ff2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801ff5:	a1 28 73 94 00       	mov    0x947328,%eax
  801ffa:	85 c0                	test   %eax,%eax
  801ffc:	74 16                	je     802014 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801ffe:	a1 28 73 94 00       	mov    0x947328,%eax
  802003:	83 ec 08             	sub    $0x8,%esp
  802006:	50                   	push   %eax
  802007:	68 40 5c 80 00       	push   $0x805c40
  80200c:	e8 a3 02 00 00       	call   8022b4 <cprintf>
  802011:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802014:	a1 04 70 80 00       	mov    0x807004,%eax
  802019:	83 ec 0c             	sub    $0xc,%esp
  80201c:	ff 75 0c             	pushl  0xc(%ebp)
  80201f:	ff 75 08             	pushl  0x8(%ebp)
  802022:	50                   	push   %eax
  802023:	68 48 5c 80 00       	push   $0x805c48
  802028:	6a 74                	push   $0x74
  80202a:	e8 b2 02 00 00       	call   8022e1 <cprintf_colored>
  80202f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802032:	8b 45 10             	mov    0x10(%ebp),%eax
  802035:	83 ec 08             	sub    $0x8,%esp
  802038:	ff 75 f4             	pushl  -0xc(%ebp)
  80203b:	50                   	push   %eax
  80203c:	e8 04 02 00 00       	call   802245 <vcprintf>
  802041:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802044:	83 ec 08             	sub    $0x8,%esp
  802047:	6a 00                	push   $0x0
  802049:	68 70 5c 80 00       	push   $0x805c70
  80204e:	e8 f2 01 00 00       	call   802245 <vcprintf>
  802053:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802056:	e8 7d ff ff ff       	call   801fd8 <exit>

	// should not return here
	while (1) ;
  80205b:	eb fe                	jmp    80205b <_panic+0x75>

0080205d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80205d:	55                   	push   %ebp
  80205e:	89 e5                	mov    %esp,%ebp
  802060:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802063:	a1 38 72 94 00       	mov    0x947238,%eax
  802068:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80206e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802071:	39 c2                	cmp    %eax,%edx
  802073:	74 14                	je     802089 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802075:	83 ec 04             	sub    $0x4,%esp
  802078:	68 74 5c 80 00       	push   $0x805c74
  80207d:	6a 26                	push   $0x26
  80207f:	68 c0 5c 80 00       	push   $0x805cc0
  802084:	e8 5d ff ff ff       	call   801fe6 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802089:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802090:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802097:	e9 c5 00 00 00       	jmp    802161 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80209c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80209f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8020a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a9:	01 d0                	add    %edx,%eax
  8020ab:	8b 00                	mov    (%eax),%eax
  8020ad:	85 c0                	test   %eax,%eax
  8020af:	75 08                	jne    8020b9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8020b1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8020b4:	e9 a5 00 00 00       	jmp    80215e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8020b9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020c0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020c7:	eb 69                	jmp    802132 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020c9:	a1 38 72 94 00       	mov    0x947238,%eax
  8020ce:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020d4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020d7:	89 d0                	mov    %edx,%eax
  8020d9:	01 c0                	add    %eax,%eax
  8020db:	01 d0                	add    %edx,%eax
  8020dd:	c1 e0 03             	shl    $0x3,%eax
  8020e0:	01 c8                	add    %ecx,%eax
  8020e2:	8a 40 04             	mov    0x4(%eax),%al
  8020e5:	84 c0                	test   %al,%al
  8020e7:	75 46                	jne    80212f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020e9:	a1 38 72 94 00       	mov    0x947238,%eax
  8020ee:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020f4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020f7:	89 d0                	mov    %edx,%eax
  8020f9:	01 c0                	add    %eax,%eax
  8020fb:	01 d0                	add    %edx,%eax
  8020fd:	c1 e0 03             	shl    $0x3,%eax
  802100:	01 c8                	add    %ecx,%eax
  802102:	8b 00                	mov    (%eax),%eax
  802104:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802107:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80210a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80210f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802111:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802114:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80211b:	8b 45 08             	mov    0x8(%ebp),%eax
  80211e:	01 c8                	add    %ecx,%eax
  802120:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802122:	39 c2                	cmp    %eax,%edx
  802124:	75 09                	jne    80212f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802126:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80212d:	eb 15                	jmp    802144 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80212f:	ff 45 e8             	incl   -0x18(%ebp)
  802132:	a1 38 72 94 00       	mov    0x947238,%eax
  802137:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80213d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802140:	39 c2                	cmp    %eax,%edx
  802142:	77 85                	ja     8020c9 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802144:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802148:	75 14                	jne    80215e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80214a:	83 ec 04             	sub    $0x4,%esp
  80214d:	68 cc 5c 80 00       	push   $0x805ccc
  802152:	6a 3a                	push   $0x3a
  802154:	68 c0 5c 80 00       	push   $0x805cc0
  802159:	e8 88 fe ff ff       	call   801fe6 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80215e:	ff 45 f0             	incl   -0x10(%ebp)
  802161:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802164:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802167:	0f 8c 2f ff ff ff    	jl     80209c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80216d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802174:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80217b:	eb 26                	jmp    8021a3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80217d:	a1 38 72 94 00       	mov    0x947238,%eax
  802182:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802188:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80218b:	89 d0                	mov    %edx,%eax
  80218d:	01 c0                	add    %eax,%eax
  80218f:	01 d0                	add    %edx,%eax
  802191:	c1 e0 03             	shl    $0x3,%eax
  802194:	01 c8                	add    %ecx,%eax
  802196:	8a 40 04             	mov    0x4(%eax),%al
  802199:	3c 01                	cmp    $0x1,%al
  80219b:	75 03                	jne    8021a0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80219d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8021a0:	ff 45 e0             	incl   -0x20(%ebp)
  8021a3:	a1 38 72 94 00       	mov    0x947238,%eax
  8021a8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8021ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b1:	39 c2                	cmp    %eax,%edx
  8021b3:	77 c8                	ja     80217d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8021b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021b8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8021bb:	74 14                	je     8021d1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021bd:	83 ec 04             	sub    $0x4,%esp
  8021c0:	68 20 5d 80 00       	push   $0x805d20
  8021c5:	6a 44                	push   $0x44
  8021c7:	68 c0 5c 80 00       	push   $0x805cc0
  8021cc:	e8 15 fe ff ff       	call   801fe6 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021d1:	90                   	nop
  8021d2:	c9                   	leave  
  8021d3:	c3                   	ret    

008021d4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021d4:	55                   	push   %ebp
  8021d5:	89 e5                	mov    %esp,%ebp
  8021d7:	53                   	push   %ebx
  8021d8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021de:	8b 00                	mov    (%eax),%eax
  8021e0:	8d 48 01             	lea    0x1(%eax),%ecx
  8021e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e6:	89 0a                	mov    %ecx,(%edx)
  8021e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8021eb:	88 d1                	mov    %dl,%cl
  8021ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021f7:	8b 00                	mov    (%eax),%eax
  8021f9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021fe:	75 30                	jne    802230 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802200:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  802206:	a0 40 72 94 00       	mov    0x947240,%al
  80220b:	0f b6 c0             	movzbl %al,%eax
  80220e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802211:	8b 09                	mov    (%ecx),%ecx
  802213:	89 cb                	mov    %ecx,%ebx
  802215:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802218:	83 c1 08             	add    $0x8,%ecx
  80221b:	52                   	push   %edx
  80221c:	50                   	push   %eax
  80221d:	53                   	push   %ebx
  80221e:	51                   	push   %ecx
  80221f:	e8 2a 18 00 00       	call   803a4e <sys_cputs>
  802224:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802227:	8b 45 0c             	mov    0xc(%ebp),%eax
  80222a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802230:	8b 45 0c             	mov    0xc(%ebp),%eax
  802233:	8b 40 04             	mov    0x4(%eax),%eax
  802236:	8d 50 01             	lea    0x1(%eax),%edx
  802239:	8b 45 0c             	mov    0xc(%ebp),%eax
  80223c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80223f:	90                   	nop
  802240:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
  802248:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80224e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802255:	00 00 00 
	b.cnt = 0;
  802258:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80225f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802262:	ff 75 0c             	pushl  0xc(%ebp)
  802265:	ff 75 08             	pushl  0x8(%ebp)
  802268:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80226e:	50                   	push   %eax
  80226f:	68 d4 21 80 00       	push   $0x8021d4
  802274:	e8 5a 02 00 00       	call   8024d3 <vprintfmt>
  802279:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80227c:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  802282:	a0 40 72 94 00       	mov    0x947240,%al
  802287:	0f b6 c0             	movzbl %al,%eax
  80228a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802290:	52                   	push   %edx
  802291:	50                   	push   %eax
  802292:	51                   	push   %ecx
  802293:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802299:	83 c0 08             	add    $0x8,%eax
  80229c:	50                   	push   %eax
  80229d:	e8 ac 17 00 00       	call   803a4e <sys_cputs>
  8022a2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8022a5:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  8022ac:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8022b2:	c9                   	leave  
  8022b3:	c3                   	ret    

008022b4 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8022b4:	55                   	push   %ebp
  8022b5:	89 e5                	mov    %esp,%ebp
  8022b7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022ba:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  8022c1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ca:	83 ec 08             	sub    $0x8,%esp
  8022cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8022d0:	50                   	push   %eax
  8022d1:	e8 6f ff ff ff       	call   802245 <vcprintf>
  8022d6:	83 c4 10             	add    $0x10,%esp
  8022d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022df:	c9                   	leave  
  8022e0:	c3                   	ret    

008022e1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022e1:	55                   	push   %ebp
  8022e2:	89 e5                	mov    %esp,%ebp
  8022e4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022e7:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f1:	c1 e0 08             	shl    $0x8,%eax
  8022f4:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  8022f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022fc:	83 c0 04             	add    $0x4,%eax
  8022ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802302:	8b 45 0c             	mov    0xc(%ebp),%eax
  802305:	83 ec 08             	sub    $0x8,%esp
  802308:	ff 75 f4             	pushl  -0xc(%ebp)
  80230b:	50                   	push   %eax
  80230c:	e8 34 ff ff ff       	call   802245 <vcprintf>
  802311:	83 c4 10             	add    $0x10,%esp
  802314:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802317:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  80231e:	07 00 00 

	return cnt;
  802321:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802324:	c9                   	leave  
  802325:	c3                   	ret    

00802326 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802326:	55                   	push   %ebp
  802327:	89 e5                	mov    %esp,%ebp
  802329:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80232c:	e8 61 17 00 00       	call   803a92 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802331:	8d 45 0c             	lea    0xc(%ebp),%eax
  802334:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802337:	8b 45 08             	mov    0x8(%ebp),%eax
  80233a:	83 ec 08             	sub    $0x8,%esp
  80233d:	ff 75 f4             	pushl  -0xc(%ebp)
  802340:	50                   	push   %eax
  802341:	e8 ff fe ff ff       	call   802245 <vcprintf>
  802346:	83 c4 10             	add    $0x10,%esp
  802349:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80234c:	e8 5b 17 00 00       	call   803aac <sys_unlock_cons>
	return cnt;
  802351:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802354:	c9                   	leave  
  802355:	c3                   	ret    

00802356 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802356:	55                   	push   %ebp
  802357:	89 e5                	mov    %esp,%ebp
  802359:	53                   	push   %ebx
  80235a:	83 ec 14             	sub    $0x14,%esp
  80235d:	8b 45 10             	mov    0x10(%ebp),%eax
  802360:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802363:	8b 45 14             	mov    0x14(%ebp),%eax
  802366:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802369:	8b 45 18             	mov    0x18(%ebp),%eax
  80236c:	ba 00 00 00 00       	mov    $0x0,%edx
  802371:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802374:	77 55                	ja     8023cb <printnum+0x75>
  802376:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802379:	72 05                	jb     802380 <printnum+0x2a>
  80237b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80237e:	77 4b                	ja     8023cb <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802380:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802383:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802386:	8b 45 18             	mov    0x18(%ebp),%eax
  802389:	ba 00 00 00 00       	mov    $0x0,%edx
  80238e:	52                   	push   %edx
  80238f:	50                   	push   %eax
  802390:	ff 75 f4             	pushl  -0xc(%ebp)
  802393:	ff 75 f0             	pushl  -0x10(%ebp)
  802396:	e8 55 27 00 00       	call   804af0 <__udivdi3>
  80239b:	83 c4 10             	add    $0x10,%esp
  80239e:	83 ec 04             	sub    $0x4,%esp
  8023a1:	ff 75 20             	pushl  0x20(%ebp)
  8023a4:	53                   	push   %ebx
  8023a5:	ff 75 18             	pushl  0x18(%ebp)
  8023a8:	52                   	push   %edx
  8023a9:	50                   	push   %eax
  8023aa:	ff 75 0c             	pushl  0xc(%ebp)
  8023ad:	ff 75 08             	pushl  0x8(%ebp)
  8023b0:	e8 a1 ff ff ff       	call   802356 <printnum>
  8023b5:	83 c4 20             	add    $0x20,%esp
  8023b8:	eb 1a                	jmp    8023d4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8023ba:	83 ec 08             	sub    $0x8,%esp
  8023bd:	ff 75 0c             	pushl  0xc(%ebp)
  8023c0:	ff 75 20             	pushl  0x20(%ebp)
  8023c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c6:	ff d0                	call   *%eax
  8023c8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023cb:	ff 4d 1c             	decl   0x1c(%ebp)
  8023ce:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023d2:	7f e6                	jg     8023ba <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023d4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023d7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023e2:	53                   	push   %ebx
  8023e3:	51                   	push   %ecx
  8023e4:	52                   	push   %edx
  8023e5:	50                   	push   %eax
  8023e6:	e8 15 28 00 00       	call   804c00 <__umoddi3>
  8023eb:	83 c4 10             	add    $0x10,%esp
  8023ee:	05 94 5f 80 00       	add    $0x805f94,%eax
  8023f3:	8a 00                	mov    (%eax),%al
  8023f5:	0f be c0             	movsbl %al,%eax
  8023f8:	83 ec 08             	sub    $0x8,%esp
  8023fb:	ff 75 0c             	pushl  0xc(%ebp)
  8023fe:	50                   	push   %eax
  8023ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802402:	ff d0                	call   *%eax
  802404:	83 c4 10             	add    $0x10,%esp
}
  802407:	90                   	nop
  802408:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80240b:	c9                   	leave  
  80240c:	c3                   	ret    

0080240d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80240d:	55                   	push   %ebp
  80240e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802410:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802414:	7e 1c                	jle    802432 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802416:	8b 45 08             	mov    0x8(%ebp),%eax
  802419:	8b 00                	mov    (%eax),%eax
  80241b:	8d 50 08             	lea    0x8(%eax),%edx
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	89 10                	mov    %edx,(%eax)
  802423:	8b 45 08             	mov    0x8(%ebp),%eax
  802426:	8b 00                	mov    (%eax),%eax
  802428:	83 e8 08             	sub    $0x8,%eax
  80242b:	8b 50 04             	mov    0x4(%eax),%edx
  80242e:	8b 00                	mov    (%eax),%eax
  802430:	eb 40                	jmp    802472 <getuint+0x65>
	else if (lflag)
  802432:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802436:	74 1e                	je     802456 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802438:	8b 45 08             	mov    0x8(%ebp),%eax
  80243b:	8b 00                	mov    (%eax),%eax
  80243d:	8d 50 04             	lea    0x4(%eax),%edx
  802440:	8b 45 08             	mov    0x8(%ebp),%eax
  802443:	89 10                	mov    %edx,(%eax)
  802445:	8b 45 08             	mov    0x8(%ebp),%eax
  802448:	8b 00                	mov    (%eax),%eax
  80244a:	83 e8 04             	sub    $0x4,%eax
  80244d:	8b 00                	mov    (%eax),%eax
  80244f:	ba 00 00 00 00       	mov    $0x0,%edx
  802454:	eb 1c                	jmp    802472 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802456:	8b 45 08             	mov    0x8(%ebp),%eax
  802459:	8b 00                	mov    (%eax),%eax
  80245b:	8d 50 04             	lea    0x4(%eax),%edx
  80245e:	8b 45 08             	mov    0x8(%ebp),%eax
  802461:	89 10                	mov    %edx,(%eax)
  802463:	8b 45 08             	mov    0x8(%ebp),%eax
  802466:	8b 00                	mov    (%eax),%eax
  802468:	83 e8 04             	sub    $0x4,%eax
  80246b:	8b 00                	mov    (%eax),%eax
  80246d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802472:	5d                   	pop    %ebp
  802473:	c3                   	ret    

00802474 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802477:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80247b:	7e 1c                	jle    802499 <getint+0x25>
		return va_arg(*ap, long long);
  80247d:	8b 45 08             	mov    0x8(%ebp),%eax
  802480:	8b 00                	mov    (%eax),%eax
  802482:	8d 50 08             	lea    0x8(%eax),%edx
  802485:	8b 45 08             	mov    0x8(%ebp),%eax
  802488:	89 10                	mov    %edx,(%eax)
  80248a:	8b 45 08             	mov    0x8(%ebp),%eax
  80248d:	8b 00                	mov    (%eax),%eax
  80248f:	83 e8 08             	sub    $0x8,%eax
  802492:	8b 50 04             	mov    0x4(%eax),%edx
  802495:	8b 00                	mov    (%eax),%eax
  802497:	eb 38                	jmp    8024d1 <getint+0x5d>
	else if (lflag)
  802499:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80249d:	74 1a                	je     8024b9 <getint+0x45>
		return va_arg(*ap, long);
  80249f:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a2:	8b 00                	mov    (%eax),%eax
  8024a4:	8d 50 04             	lea    0x4(%eax),%edx
  8024a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024aa:	89 10                	mov    %edx,(%eax)
  8024ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8024af:	8b 00                	mov    (%eax),%eax
  8024b1:	83 e8 04             	sub    $0x4,%eax
  8024b4:	8b 00                	mov    (%eax),%eax
  8024b6:	99                   	cltd   
  8024b7:	eb 18                	jmp    8024d1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8024b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bc:	8b 00                	mov    (%eax),%eax
  8024be:	8d 50 04             	lea    0x4(%eax),%edx
  8024c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c4:	89 10                	mov    %edx,(%eax)
  8024c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c9:	8b 00                	mov    (%eax),%eax
  8024cb:	83 e8 04             	sub    $0x4,%eax
  8024ce:	8b 00                	mov    (%eax),%eax
  8024d0:	99                   	cltd   
}
  8024d1:	5d                   	pop    %ebp
  8024d2:	c3                   	ret    

008024d3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024d3:	55                   	push   %ebp
  8024d4:	89 e5                	mov    %esp,%ebp
  8024d6:	56                   	push   %esi
  8024d7:	53                   	push   %ebx
  8024d8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024db:	eb 17                	jmp    8024f4 <vprintfmt+0x21>
			if (ch == '\0')
  8024dd:	85 db                	test   %ebx,%ebx
  8024df:	0f 84 c1 03 00 00    	je     8028a6 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024e5:	83 ec 08             	sub    $0x8,%esp
  8024e8:	ff 75 0c             	pushl  0xc(%ebp)
  8024eb:	53                   	push   %ebx
  8024ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ef:	ff d0                	call   *%eax
  8024f1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8024f7:	8d 50 01             	lea    0x1(%eax),%edx
  8024fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8024fd:	8a 00                	mov    (%eax),%al
  8024ff:	0f b6 d8             	movzbl %al,%ebx
  802502:	83 fb 25             	cmp    $0x25,%ebx
  802505:	75 d6                	jne    8024dd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802507:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80250b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802512:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802519:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802520:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802527:	8b 45 10             	mov    0x10(%ebp),%eax
  80252a:	8d 50 01             	lea    0x1(%eax),%edx
  80252d:	89 55 10             	mov    %edx,0x10(%ebp)
  802530:	8a 00                	mov    (%eax),%al
  802532:	0f b6 d8             	movzbl %al,%ebx
  802535:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802538:	83 f8 5b             	cmp    $0x5b,%eax
  80253b:	0f 87 3d 03 00 00    	ja     80287e <vprintfmt+0x3ab>
  802541:	8b 04 85 b8 5f 80 00 	mov    0x805fb8(,%eax,4),%eax
  802548:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80254a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80254e:	eb d7                	jmp    802527 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802550:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802554:	eb d1                	jmp    802527 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802556:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80255d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802560:	89 d0                	mov    %edx,%eax
  802562:	c1 e0 02             	shl    $0x2,%eax
  802565:	01 d0                	add    %edx,%eax
  802567:	01 c0                	add    %eax,%eax
  802569:	01 d8                	add    %ebx,%eax
  80256b:	83 e8 30             	sub    $0x30,%eax
  80256e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802571:	8b 45 10             	mov    0x10(%ebp),%eax
  802574:	8a 00                	mov    (%eax),%al
  802576:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802579:	83 fb 2f             	cmp    $0x2f,%ebx
  80257c:	7e 3e                	jle    8025bc <vprintfmt+0xe9>
  80257e:	83 fb 39             	cmp    $0x39,%ebx
  802581:	7f 39                	jg     8025bc <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802583:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802586:	eb d5                	jmp    80255d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802588:	8b 45 14             	mov    0x14(%ebp),%eax
  80258b:	83 c0 04             	add    $0x4,%eax
  80258e:	89 45 14             	mov    %eax,0x14(%ebp)
  802591:	8b 45 14             	mov    0x14(%ebp),%eax
  802594:	83 e8 04             	sub    $0x4,%eax
  802597:	8b 00                	mov    (%eax),%eax
  802599:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80259c:	eb 1f                	jmp    8025bd <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80259e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a2:	79 83                	jns    802527 <vprintfmt+0x54>
				width = 0;
  8025a4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8025ab:	e9 77 ff ff ff       	jmp    802527 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8025b0:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8025b7:	e9 6b ff ff ff       	jmp    802527 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8025bc:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025c1:	0f 89 60 ff ff ff    	jns    802527 <vprintfmt+0x54>
				width = precision, precision = -1;
  8025c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025cd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025d4:	e9 4e ff ff ff       	jmp    802527 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025d9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025dc:	e9 46 ff ff ff       	jmp    802527 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8025e4:	83 c0 04             	add    $0x4,%eax
  8025e7:	89 45 14             	mov    %eax,0x14(%ebp)
  8025ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ed:	83 e8 04             	sub    $0x4,%eax
  8025f0:	8b 00                	mov    (%eax),%eax
  8025f2:	83 ec 08             	sub    $0x8,%esp
  8025f5:	ff 75 0c             	pushl  0xc(%ebp)
  8025f8:	50                   	push   %eax
  8025f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fc:	ff d0                	call   *%eax
  8025fe:	83 c4 10             	add    $0x10,%esp
			break;
  802601:	e9 9b 02 00 00       	jmp    8028a1 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802606:	8b 45 14             	mov    0x14(%ebp),%eax
  802609:	83 c0 04             	add    $0x4,%eax
  80260c:	89 45 14             	mov    %eax,0x14(%ebp)
  80260f:	8b 45 14             	mov    0x14(%ebp),%eax
  802612:	83 e8 04             	sub    $0x4,%eax
  802615:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802617:	85 db                	test   %ebx,%ebx
  802619:	79 02                	jns    80261d <vprintfmt+0x14a>
				err = -err;
  80261b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80261d:	83 fb 64             	cmp    $0x64,%ebx
  802620:	7f 0b                	jg     80262d <vprintfmt+0x15a>
  802622:	8b 34 9d 00 5e 80 00 	mov    0x805e00(,%ebx,4),%esi
  802629:	85 f6                	test   %esi,%esi
  80262b:	75 19                	jne    802646 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80262d:	53                   	push   %ebx
  80262e:	68 a5 5f 80 00       	push   $0x805fa5
  802633:	ff 75 0c             	pushl  0xc(%ebp)
  802636:	ff 75 08             	pushl  0x8(%ebp)
  802639:	e8 70 02 00 00       	call   8028ae <printfmt>
  80263e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802641:	e9 5b 02 00 00       	jmp    8028a1 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802646:	56                   	push   %esi
  802647:	68 ae 5f 80 00       	push   $0x805fae
  80264c:	ff 75 0c             	pushl  0xc(%ebp)
  80264f:	ff 75 08             	pushl  0x8(%ebp)
  802652:	e8 57 02 00 00       	call   8028ae <printfmt>
  802657:	83 c4 10             	add    $0x10,%esp
			break;
  80265a:	e9 42 02 00 00       	jmp    8028a1 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80265f:	8b 45 14             	mov    0x14(%ebp),%eax
  802662:	83 c0 04             	add    $0x4,%eax
  802665:	89 45 14             	mov    %eax,0x14(%ebp)
  802668:	8b 45 14             	mov    0x14(%ebp),%eax
  80266b:	83 e8 04             	sub    $0x4,%eax
  80266e:	8b 30                	mov    (%eax),%esi
  802670:	85 f6                	test   %esi,%esi
  802672:	75 05                	jne    802679 <vprintfmt+0x1a6>
				p = "(null)";
  802674:	be b1 5f 80 00       	mov    $0x805fb1,%esi
			if (width > 0 && padc != '-')
  802679:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80267d:	7e 6d                	jle    8026ec <vprintfmt+0x219>
  80267f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802683:	74 67                	je     8026ec <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802685:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802688:	83 ec 08             	sub    $0x8,%esp
  80268b:	50                   	push   %eax
  80268c:	56                   	push   %esi
  80268d:	e8 1e 03 00 00       	call   8029b0 <strnlen>
  802692:	83 c4 10             	add    $0x10,%esp
  802695:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802698:	eb 16                	jmp    8026b0 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80269a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80269e:	83 ec 08             	sub    $0x8,%esp
  8026a1:	ff 75 0c             	pushl  0xc(%ebp)
  8026a4:	50                   	push   %eax
  8026a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a8:	ff d0                	call   *%eax
  8026aa:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8026ad:	ff 4d e4             	decl   -0x1c(%ebp)
  8026b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026b4:	7f e4                	jg     80269a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026b6:	eb 34                	jmp    8026ec <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8026b8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8026bc:	74 1c                	je     8026da <vprintfmt+0x207>
  8026be:	83 fb 1f             	cmp    $0x1f,%ebx
  8026c1:	7e 05                	jle    8026c8 <vprintfmt+0x1f5>
  8026c3:	83 fb 7e             	cmp    $0x7e,%ebx
  8026c6:	7e 12                	jle    8026da <vprintfmt+0x207>
					putch('?', putdat);
  8026c8:	83 ec 08             	sub    $0x8,%esp
  8026cb:	ff 75 0c             	pushl  0xc(%ebp)
  8026ce:	6a 3f                	push   $0x3f
  8026d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d3:	ff d0                	call   *%eax
  8026d5:	83 c4 10             	add    $0x10,%esp
  8026d8:	eb 0f                	jmp    8026e9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026da:	83 ec 08             	sub    $0x8,%esp
  8026dd:	ff 75 0c             	pushl  0xc(%ebp)
  8026e0:	53                   	push   %ebx
  8026e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e4:	ff d0                	call   *%eax
  8026e6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026e9:	ff 4d e4             	decl   -0x1c(%ebp)
  8026ec:	89 f0                	mov    %esi,%eax
  8026ee:	8d 70 01             	lea    0x1(%eax),%esi
  8026f1:	8a 00                	mov    (%eax),%al
  8026f3:	0f be d8             	movsbl %al,%ebx
  8026f6:	85 db                	test   %ebx,%ebx
  8026f8:	74 24                	je     80271e <vprintfmt+0x24b>
  8026fa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026fe:	78 b8                	js     8026b8 <vprintfmt+0x1e5>
  802700:	ff 4d e0             	decl   -0x20(%ebp)
  802703:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802707:	79 af                	jns    8026b8 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802709:	eb 13                	jmp    80271e <vprintfmt+0x24b>
				putch(' ', putdat);
  80270b:	83 ec 08             	sub    $0x8,%esp
  80270e:	ff 75 0c             	pushl  0xc(%ebp)
  802711:	6a 20                	push   $0x20
  802713:	8b 45 08             	mov    0x8(%ebp),%eax
  802716:	ff d0                	call   *%eax
  802718:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80271b:	ff 4d e4             	decl   -0x1c(%ebp)
  80271e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802722:	7f e7                	jg     80270b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802724:	e9 78 01 00 00       	jmp    8028a1 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802729:	83 ec 08             	sub    $0x8,%esp
  80272c:	ff 75 e8             	pushl  -0x18(%ebp)
  80272f:	8d 45 14             	lea    0x14(%ebp),%eax
  802732:	50                   	push   %eax
  802733:	e8 3c fd ff ff       	call   802474 <getint>
  802738:	83 c4 10             	add    $0x10,%esp
  80273b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80273e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802741:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802744:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802747:	85 d2                	test   %edx,%edx
  802749:	79 23                	jns    80276e <vprintfmt+0x29b>
				putch('-', putdat);
  80274b:	83 ec 08             	sub    $0x8,%esp
  80274e:	ff 75 0c             	pushl  0xc(%ebp)
  802751:	6a 2d                	push   $0x2d
  802753:	8b 45 08             	mov    0x8(%ebp),%eax
  802756:	ff d0                	call   *%eax
  802758:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80275b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80275e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802761:	f7 d8                	neg    %eax
  802763:	83 d2 00             	adc    $0x0,%edx
  802766:	f7 da                	neg    %edx
  802768:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80276b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80276e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802775:	e9 bc 00 00 00       	jmp    802836 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80277a:	83 ec 08             	sub    $0x8,%esp
  80277d:	ff 75 e8             	pushl  -0x18(%ebp)
  802780:	8d 45 14             	lea    0x14(%ebp),%eax
  802783:	50                   	push   %eax
  802784:	e8 84 fc ff ff       	call   80240d <getuint>
  802789:	83 c4 10             	add    $0x10,%esp
  80278c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80278f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802792:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802799:	e9 98 00 00 00       	jmp    802836 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80279e:	83 ec 08             	sub    $0x8,%esp
  8027a1:	ff 75 0c             	pushl  0xc(%ebp)
  8027a4:	6a 58                	push   $0x58
  8027a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a9:	ff d0                	call   *%eax
  8027ab:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027ae:	83 ec 08             	sub    $0x8,%esp
  8027b1:	ff 75 0c             	pushl  0xc(%ebp)
  8027b4:	6a 58                	push   $0x58
  8027b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b9:	ff d0                	call   *%eax
  8027bb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027be:	83 ec 08             	sub    $0x8,%esp
  8027c1:	ff 75 0c             	pushl  0xc(%ebp)
  8027c4:	6a 58                	push   $0x58
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	ff d0                	call   *%eax
  8027cb:	83 c4 10             	add    $0x10,%esp
			break;
  8027ce:	e9 ce 00 00 00       	jmp    8028a1 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027d3:	83 ec 08             	sub    $0x8,%esp
  8027d6:	ff 75 0c             	pushl  0xc(%ebp)
  8027d9:	6a 30                	push   $0x30
  8027db:	8b 45 08             	mov    0x8(%ebp),%eax
  8027de:	ff d0                	call   *%eax
  8027e0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027e3:	83 ec 08             	sub    $0x8,%esp
  8027e6:	ff 75 0c             	pushl  0xc(%ebp)
  8027e9:	6a 78                	push   $0x78
  8027eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ee:	ff d0                	call   *%eax
  8027f0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8027f6:	83 c0 04             	add    $0x4,%eax
  8027f9:	89 45 14             	mov    %eax,0x14(%ebp)
  8027fc:	8b 45 14             	mov    0x14(%ebp),%eax
  8027ff:	83 e8 04             	sub    $0x4,%eax
  802802:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802804:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802807:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80280e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802815:	eb 1f                	jmp    802836 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802817:	83 ec 08             	sub    $0x8,%esp
  80281a:	ff 75 e8             	pushl  -0x18(%ebp)
  80281d:	8d 45 14             	lea    0x14(%ebp),%eax
  802820:	50                   	push   %eax
  802821:	e8 e7 fb ff ff       	call   80240d <getuint>
  802826:	83 c4 10             	add    $0x10,%esp
  802829:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80282c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80282f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802836:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80283a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80283d:	83 ec 04             	sub    $0x4,%esp
  802840:	52                   	push   %edx
  802841:	ff 75 e4             	pushl  -0x1c(%ebp)
  802844:	50                   	push   %eax
  802845:	ff 75 f4             	pushl  -0xc(%ebp)
  802848:	ff 75 f0             	pushl  -0x10(%ebp)
  80284b:	ff 75 0c             	pushl  0xc(%ebp)
  80284e:	ff 75 08             	pushl  0x8(%ebp)
  802851:	e8 00 fb ff ff       	call   802356 <printnum>
  802856:	83 c4 20             	add    $0x20,%esp
			break;
  802859:	eb 46                	jmp    8028a1 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80285b:	83 ec 08             	sub    $0x8,%esp
  80285e:	ff 75 0c             	pushl  0xc(%ebp)
  802861:	53                   	push   %ebx
  802862:	8b 45 08             	mov    0x8(%ebp),%eax
  802865:	ff d0                	call   *%eax
  802867:	83 c4 10             	add    $0x10,%esp
			break;
  80286a:	eb 35                	jmp    8028a1 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80286c:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  802873:	eb 2c                	jmp    8028a1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802875:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  80287c:	eb 23                	jmp    8028a1 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80287e:	83 ec 08             	sub    $0x8,%esp
  802881:	ff 75 0c             	pushl  0xc(%ebp)
  802884:	6a 25                	push   $0x25
  802886:	8b 45 08             	mov    0x8(%ebp),%eax
  802889:	ff d0                	call   *%eax
  80288b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80288e:	ff 4d 10             	decl   0x10(%ebp)
  802891:	eb 03                	jmp    802896 <vprintfmt+0x3c3>
  802893:	ff 4d 10             	decl   0x10(%ebp)
  802896:	8b 45 10             	mov    0x10(%ebp),%eax
  802899:	48                   	dec    %eax
  80289a:	8a 00                	mov    (%eax),%al
  80289c:	3c 25                	cmp    $0x25,%al
  80289e:	75 f3                	jne    802893 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8028a0:	90                   	nop
		}
	}
  8028a1:	e9 35 fc ff ff       	jmp    8024db <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8028a6:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8028a7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028aa:	5b                   	pop    %ebx
  8028ab:	5e                   	pop    %esi
  8028ac:	5d                   	pop    %ebp
  8028ad:	c3                   	ret    

008028ae <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8028ae:	55                   	push   %ebp
  8028af:	89 e5                	mov    %esp,%ebp
  8028b1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8028b4:	8d 45 10             	lea    0x10(%ebp),%eax
  8028b7:	83 c0 04             	add    $0x4,%eax
  8028ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8028c0:	ff 75 f4             	pushl  -0xc(%ebp)
  8028c3:	50                   	push   %eax
  8028c4:	ff 75 0c             	pushl  0xc(%ebp)
  8028c7:	ff 75 08             	pushl  0x8(%ebp)
  8028ca:	e8 04 fc ff ff       	call   8024d3 <vprintfmt>
  8028cf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028d2:	90                   	nop
  8028d3:	c9                   	leave  
  8028d4:	c3                   	ret    

008028d5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028d5:	55                   	push   %ebp
  8028d6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028db:	8b 40 08             	mov    0x8(%eax),%eax
  8028de:	8d 50 01             	lea    0x1(%eax),%edx
  8028e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ea:	8b 10                	mov    (%eax),%edx
  8028ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ef:	8b 40 04             	mov    0x4(%eax),%eax
  8028f2:	39 c2                	cmp    %eax,%edx
  8028f4:	73 12                	jae    802908 <sprintputch+0x33>
		*b->buf++ = ch;
  8028f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028f9:	8b 00                	mov    (%eax),%eax
  8028fb:	8d 48 01             	lea    0x1(%eax),%ecx
  8028fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802901:	89 0a                	mov    %ecx,(%edx)
  802903:	8b 55 08             	mov    0x8(%ebp),%edx
  802906:	88 10                	mov    %dl,(%eax)
}
  802908:	90                   	nop
  802909:	5d                   	pop    %ebp
  80290a:	c3                   	ret    

0080290b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
  80290e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802911:	8b 45 08             	mov    0x8(%ebp),%eax
  802914:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802917:	8b 45 0c             	mov    0xc(%ebp),%eax
  80291a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80291d:	8b 45 08             	mov    0x8(%ebp),%eax
  802920:	01 d0                	add    %edx,%eax
  802922:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802925:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80292c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802930:	74 06                	je     802938 <vsnprintf+0x2d>
  802932:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802936:	7f 07                	jg     80293f <vsnprintf+0x34>
		return -E_INVAL;
  802938:	b8 03 00 00 00       	mov    $0x3,%eax
  80293d:	eb 20                	jmp    80295f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80293f:	ff 75 14             	pushl  0x14(%ebp)
  802942:	ff 75 10             	pushl  0x10(%ebp)
  802945:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802948:	50                   	push   %eax
  802949:	68 d5 28 80 00       	push   $0x8028d5
  80294e:	e8 80 fb ff ff       	call   8024d3 <vprintfmt>
  802953:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802956:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802959:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80295c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80295f:	c9                   	leave  
  802960:	c3                   	ret    

00802961 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802961:	55                   	push   %ebp
  802962:	89 e5                	mov    %esp,%ebp
  802964:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802967:	8d 45 10             	lea    0x10(%ebp),%eax
  80296a:	83 c0 04             	add    $0x4,%eax
  80296d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802970:	8b 45 10             	mov    0x10(%ebp),%eax
  802973:	ff 75 f4             	pushl  -0xc(%ebp)
  802976:	50                   	push   %eax
  802977:	ff 75 0c             	pushl  0xc(%ebp)
  80297a:	ff 75 08             	pushl  0x8(%ebp)
  80297d:	e8 89 ff ff ff       	call   80290b <vsnprintf>
  802982:	83 c4 10             	add    $0x10,%esp
  802985:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802988:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80298b:	c9                   	leave  
  80298c:	c3                   	ret    

0080298d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80298d:	55                   	push   %ebp
  80298e:	89 e5                	mov    %esp,%ebp
  802990:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802993:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80299a:	eb 06                	jmp    8029a2 <strlen+0x15>
		n++;
  80299c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80299f:	ff 45 08             	incl   0x8(%ebp)
  8029a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a5:	8a 00                	mov    (%eax),%al
  8029a7:	84 c0                	test   %al,%al
  8029a9:	75 f1                	jne    80299c <strlen+0xf>
		n++;
	return n;
  8029ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029ae:	c9                   	leave  
  8029af:	c3                   	ret    

008029b0 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8029b0:	55                   	push   %ebp
  8029b1:	89 e5                	mov    %esp,%ebp
  8029b3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029b6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029bd:	eb 09                	jmp    8029c8 <strnlen+0x18>
		n++;
  8029bf:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029c2:	ff 45 08             	incl   0x8(%ebp)
  8029c5:	ff 4d 0c             	decl   0xc(%ebp)
  8029c8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029cc:	74 09                	je     8029d7 <strnlen+0x27>
  8029ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d1:	8a 00                	mov    (%eax),%al
  8029d3:	84 c0                	test   %al,%al
  8029d5:	75 e8                	jne    8029bf <strnlen+0xf>
		n++;
	return n;
  8029d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
  8029df:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029e8:	90                   	nop
  8029e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ec:	8d 50 01             	lea    0x1(%eax),%edx
  8029ef:	89 55 08             	mov    %edx,0x8(%ebp)
  8029f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029f5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029f8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029fb:	8a 12                	mov    (%edx),%dl
  8029fd:	88 10                	mov    %dl,(%eax)
  8029ff:	8a 00                	mov    (%eax),%al
  802a01:	84 c0                	test   %al,%al
  802a03:	75 e4                	jne    8029e9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802a05:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802a08:	c9                   	leave  
  802a09:	c3                   	ret    

00802a0a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802a0a:	55                   	push   %ebp
  802a0b:	89 e5                	mov    %esp,%ebp
  802a0d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802a10:	8b 45 08             	mov    0x8(%ebp),%eax
  802a13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802a16:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a1d:	eb 1f                	jmp    802a3e <strncpy+0x34>
		*dst++ = *src;
  802a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a22:	8d 50 01             	lea    0x1(%eax),%edx
  802a25:	89 55 08             	mov    %edx,0x8(%ebp)
  802a28:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a2b:	8a 12                	mov    (%edx),%dl
  802a2d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a32:	8a 00                	mov    (%eax),%al
  802a34:	84 c0                	test   %al,%al
  802a36:	74 03                	je     802a3b <strncpy+0x31>
			src++;
  802a38:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a3b:	ff 45 fc             	incl   -0x4(%ebp)
  802a3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a41:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a44:	72 d9                	jb     802a1f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a46:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a49:	c9                   	leave  
  802a4a:	c3                   	ret    

00802a4b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a4b:	55                   	push   %ebp
  802a4c:	89 e5                	mov    %esp,%ebp
  802a4e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a51:	8b 45 08             	mov    0x8(%ebp),%eax
  802a54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a5b:	74 30                	je     802a8d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a5d:	eb 16                	jmp    802a75 <strlcpy+0x2a>
			*dst++ = *src++;
  802a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a62:	8d 50 01             	lea    0x1(%eax),%edx
  802a65:	89 55 08             	mov    %edx,0x8(%ebp)
  802a68:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a6b:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a6e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a71:	8a 12                	mov    (%edx),%dl
  802a73:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a75:	ff 4d 10             	decl   0x10(%ebp)
  802a78:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a7c:	74 09                	je     802a87 <strlcpy+0x3c>
  802a7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a81:	8a 00                	mov    (%eax),%al
  802a83:	84 c0                	test   %al,%al
  802a85:	75 d8                	jne    802a5f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a87:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a8d:	8b 55 08             	mov    0x8(%ebp),%edx
  802a90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a93:	29 c2                	sub    %eax,%edx
  802a95:	89 d0                	mov    %edx,%eax
}
  802a97:	c9                   	leave  
  802a98:	c3                   	ret    

00802a99 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a99:	55                   	push   %ebp
  802a9a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a9c:	eb 06                	jmp    802aa4 <strcmp+0xb>
		p++, q++;
  802a9e:	ff 45 08             	incl   0x8(%ebp)
  802aa1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa7:	8a 00                	mov    (%eax),%al
  802aa9:	84 c0                	test   %al,%al
  802aab:	74 0e                	je     802abb <strcmp+0x22>
  802aad:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab0:	8a 10                	mov    (%eax),%dl
  802ab2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab5:	8a 00                	mov    (%eax),%al
  802ab7:	38 c2                	cmp    %al,%dl
  802ab9:	74 e3                	je     802a9e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802abb:	8b 45 08             	mov    0x8(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	0f b6 d0             	movzbl %al,%edx
  802ac3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac6:	8a 00                	mov    (%eax),%al
  802ac8:	0f b6 c0             	movzbl %al,%eax
  802acb:	29 c2                	sub    %eax,%edx
  802acd:	89 d0                	mov    %edx,%eax
}
  802acf:	5d                   	pop    %ebp
  802ad0:	c3                   	ret    

00802ad1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802ad1:	55                   	push   %ebp
  802ad2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802ad4:	eb 09                	jmp    802adf <strncmp+0xe>
		n--, p++, q++;
  802ad6:	ff 4d 10             	decl   0x10(%ebp)
  802ad9:	ff 45 08             	incl   0x8(%ebp)
  802adc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802adf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ae3:	74 17                	je     802afc <strncmp+0x2b>
  802ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae8:	8a 00                	mov    (%eax),%al
  802aea:	84 c0                	test   %al,%al
  802aec:	74 0e                	je     802afc <strncmp+0x2b>
  802aee:	8b 45 08             	mov    0x8(%ebp),%eax
  802af1:	8a 10                	mov    (%eax),%dl
  802af3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af6:	8a 00                	mov    (%eax),%al
  802af8:	38 c2                	cmp    %al,%dl
  802afa:	74 da                	je     802ad6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802afc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b00:	75 07                	jne    802b09 <strncmp+0x38>
		return 0;
  802b02:	b8 00 00 00 00       	mov    $0x0,%eax
  802b07:	eb 14                	jmp    802b1d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802b09:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0c:	8a 00                	mov    (%eax),%al
  802b0e:	0f b6 d0             	movzbl %al,%edx
  802b11:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b14:	8a 00                	mov    (%eax),%al
  802b16:	0f b6 c0             	movzbl %al,%eax
  802b19:	29 c2                	sub    %eax,%edx
  802b1b:	89 d0                	mov    %edx,%eax
}
  802b1d:	5d                   	pop    %ebp
  802b1e:	c3                   	ret    

00802b1f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b1f:	55                   	push   %ebp
  802b20:	89 e5                	mov    %esp,%ebp
  802b22:	83 ec 04             	sub    $0x4,%esp
  802b25:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b28:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b2b:	eb 12                	jmp    802b3f <strchr+0x20>
		if (*s == c)
  802b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b30:	8a 00                	mov    (%eax),%al
  802b32:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b35:	75 05                	jne    802b3c <strchr+0x1d>
			return (char *) s;
  802b37:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3a:	eb 11                	jmp    802b4d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b3c:	ff 45 08             	incl   0x8(%ebp)
  802b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b42:	8a 00                	mov    (%eax),%al
  802b44:	84 c0                	test   %al,%al
  802b46:	75 e5                	jne    802b2d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b48:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b4d:	c9                   	leave  
  802b4e:	c3                   	ret    

00802b4f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b4f:	55                   	push   %ebp
  802b50:	89 e5                	mov    %esp,%ebp
  802b52:	83 ec 04             	sub    $0x4,%esp
  802b55:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b58:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b5b:	eb 0d                	jmp    802b6a <strfind+0x1b>
		if (*s == c)
  802b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b60:	8a 00                	mov    (%eax),%al
  802b62:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b65:	74 0e                	je     802b75 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b67:	ff 45 08             	incl   0x8(%ebp)
  802b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6d:	8a 00                	mov    (%eax),%al
  802b6f:	84 c0                	test   %al,%al
  802b71:	75 ea                	jne    802b5d <strfind+0xe>
  802b73:	eb 01                	jmp    802b76 <strfind+0x27>
		if (*s == c)
			break;
  802b75:	90                   	nop
	return (char *) s;
  802b76:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b79:	c9                   	leave  
  802b7a:	c3                   	ret    

00802b7b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b7b:	55                   	push   %ebp
  802b7c:	89 e5                	mov    %esp,%ebp
  802b7e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b81:	8b 45 08             	mov    0x8(%ebp),%eax
  802b84:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b87:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b8b:	76 63                	jbe    802bf0 <memset+0x75>
		uint64 data_block = c;
  802b8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b90:	99                   	cltd   
  802b91:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b94:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b9d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802ba1:	c1 e0 08             	shl    $0x8,%eax
  802ba4:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ba7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802baa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bb0:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802bb4:	c1 e0 10             	shl    $0x10,%eax
  802bb7:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bba:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802bbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bc3:	89 c2                	mov    %eax,%edx
  802bc5:	b8 00 00 00 00       	mov    $0x0,%eax
  802bca:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bcd:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bd0:	eb 18                	jmp    802bea <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bd2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bd5:	8d 41 08             	lea    0x8(%ecx),%eax
  802bd8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802be1:	89 01                	mov    %eax,(%ecx)
  802be3:	89 51 04             	mov    %edx,0x4(%ecx)
  802be6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bea:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bee:	77 e2                	ja     802bd2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bf0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bf4:	74 23                	je     802c19 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802bf6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bf9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bfc:	eb 0e                	jmp    802c0c <memset+0x91>
			*p8++ = (uint8)c;
  802bfe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c01:	8d 50 01             	lea    0x1(%eax),%edx
  802c04:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c07:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c0a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802c0c:	8b 45 10             	mov    0x10(%ebp),%eax
  802c0f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c12:	89 55 10             	mov    %edx,0x10(%ebp)
  802c15:	85 c0                	test   %eax,%eax
  802c17:	75 e5                	jne    802bfe <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802c19:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c1c:	c9                   	leave  
  802c1d:	c3                   	ret    

00802c1e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c1e:	55                   	push   %ebp
  802c1f:	89 e5                	mov    %esp,%ebp
  802c21:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c27:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c30:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c34:	76 24                	jbe    802c5a <memcpy+0x3c>
		while(n >= 8){
  802c36:	eb 1c                	jmp    802c54 <memcpy+0x36>
			*d64 = *s64;
  802c38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c3b:	8b 50 04             	mov    0x4(%eax),%edx
  802c3e:	8b 00                	mov    (%eax),%eax
  802c40:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c43:	89 01                	mov    %eax,(%ecx)
  802c45:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c48:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c4c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c50:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c54:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c58:	77 de                	ja     802c38 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c5a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c5e:	74 31                	je     802c91 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c60:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c63:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c66:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c69:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c6c:	eb 16                	jmp    802c84 <memcpy+0x66>
			*d8++ = *s8++;
  802c6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c71:	8d 50 01             	lea    0x1(%eax),%edx
  802c74:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c77:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c7a:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c7d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c80:	8a 12                	mov    (%edx),%dl
  802c82:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c84:	8b 45 10             	mov    0x10(%ebp),%eax
  802c87:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c8a:	89 55 10             	mov    %edx,0x10(%ebp)
  802c8d:	85 c0                	test   %eax,%eax
  802c8f:	75 dd                	jne    802c6e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c91:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c94:	c9                   	leave  
  802c95:	c3                   	ret    

00802c96 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c96:	55                   	push   %ebp
  802c97:	89 e5                	mov    %esp,%ebp
  802c99:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c9f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ca8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cab:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802cae:	73 50                	jae    802d00 <memmove+0x6a>
  802cb0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cb3:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb6:	01 d0                	add    %edx,%eax
  802cb8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802cbb:	76 43                	jbe    802d00 <memmove+0x6a>
		s += n;
  802cbd:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802cc3:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cc9:	eb 10                	jmp    802cdb <memmove+0x45>
			*--d = *--s;
  802ccb:	ff 4d f8             	decl   -0x8(%ebp)
  802cce:	ff 4d fc             	decl   -0x4(%ebp)
  802cd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cd4:	8a 10                	mov    (%eax),%dl
  802cd6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cdb:	8b 45 10             	mov    0x10(%ebp),%eax
  802cde:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce1:	89 55 10             	mov    %edx,0x10(%ebp)
  802ce4:	85 c0                	test   %eax,%eax
  802ce6:	75 e3                	jne    802ccb <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802ce8:	eb 23                	jmp    802d0d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ced:	8d 50 01             	lea    0x1(%eax),%edx
  802cf0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cf3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cf6:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cf9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802cfc:	8a 12                	mov    (%edx),%dl
  802cfe:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802d00:	8b 45 10             	mov    0x10(%ebp),%eax
  802d03:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d06:	89 55 10             	mov    %edx,0x10(%ebp)
  802d09:	85 c0                	test   %eax,%eax
  802d0b:	75 dd                	jne    802cea <memmove+0x54>
			*d++ = *s++;

	return dst;
  802d0d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d10:	c9                   	leave  
  802d11:	c3                   	ret    

00802d12 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802d12:	55                   	push   %ebp
  802d13:	89 e5                	mov    %esp,%ebp
  802d15:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802d18:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d21:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d24:	eb 2a                	jmp    802d50 <memcmp+0x3e>
		if (*s1 != *s2)
  802d26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d29:	8a 10                	mov    (%eax),%dl
  802d2b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d2e:	8a 00                	mov    (%eax),%al
  802d30:	38 c2                	cmp    %al,%dl
  802d32:	74 16                	je     802d4a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d37:	8a 00                	mov    (%eax),%al
  802d39:	0f b6 d0             	movzbl %al,%edx
  802d3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3f:	8a 00                	mov    (%eax),%al
  802d41:	0f b6 c0             	movzbl %al,%eax
  802d44:	29 c2                	sub    %eax,%edx
  802d46:	89 d0                	mov    %edx,%eax
  802d48:	eb 18                	jmp    802d62 <memcmp+0x50>
		s1++, s2++;
  802d4a:	ff 45 fc             	incl   -0x4(%ebp)
  802d4d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d50:	8b 45 10             	mov    0x10(%ebp),%eax
  802d53:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d56:	89 55 10             	mov    %edx,0x10(%ebp)
  802d59:	85 c0                	test   %eax,%eax
  802d5b:	75 c9                	jne    802d26 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d5d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d62:	c9                   	leave  
  802d63:	c3                   	ret    

00802d64 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d64:	55                   	push   %ebp
  802d65:	89 e5                	mov    %esp,%ebp
  802d67:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d6a:	8b 55 08             	mov    0x8(%ebp),%edx
  802d6d:	8b 45 10             	mov    0x10(%ebp),%eax
  802d70:	01 d0                	add    %edx,%eax
  802d72:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d75:	eb 15                	jmp    802d8c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d77:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7a:	8a 00                	mov    (%eax),%al
  802d7c:	0f b6 d0             	movzbl %al,%edx
  802d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d82:	0f b6 c0             	movzbl %al,%eax
  802d85:	39 c2                	cmp    %eax,%edx
  802d87:	74 0d                	je     802d96 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d89:	ff 45 08             	incl   0x8(%ebp)
  802d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d92:	72 e3                	jb     802d77 <memfind+0x13>
  802d94:	eb 01                	jmp    802d97 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d96:	90                   	nop
	return (void *) s;
  802d97:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d9a:	c9                   	leave  
  802d9b:	c3                   	ret    

00802d9c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d9c:	55                   	push   %ebp
  802d9d:	89 e5                	mov    %esp,%ebp
  802d9f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802da2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802da9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802db0:	eb 03                	jmp    802db5 <strtol+0x19>
		s++;
  802db2:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802db5:	8b 45 08             	mov    0x8(%ebp),%eax
  802db8:	8a 00                	mov    (%eax),%al
  802dba:	3c 20                	cmp    $0x20,%al
  802dbc:	74 f4                	je     802db2 <strtol+0x16>
  802dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc1:	8a 00                	mov    (%eax),%al
  802dc3:	3c 09                	cmp    $0x9,%al
  802dc5:	74 eb                	je     802db2 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dca:	8a 00                	mov    (%eax),%al
  802dcc:	3c 2b                	cmp    $0x2b,%al
  802dce:	75 05                	jne    802dd5 <strtol+0x39>
		s++;
  802dd0:	ff 45 08             	incl   0x8(%ebp)
  802dd3:	eb 13                	jmp    802de8 <strtol+0x4c>
	else if (*s == '-')
  802dd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd8:	8a 00                	mov    (%eax),%al
  802dda:	3c 2d                	cmp    $0x2d,%al
  802ddc:	75 0a                	jne    802de8 <strtol+0x4c>
		s++, neg = 1;
  802dde:	ff 45 08             	incl   0x8(%ebp)
  802de1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802de8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dec:	74 06                	je     802df4 <strtol+0x58>
  802dee:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802df2:	75 20                	jne    802e14 <strtol+0x78>
  802df4:	8b 45 08             	mov    0x8(%ebp),%eax
  802df7:	8a 00                	mov    (%eax),%al
  802df9:	3c 30                	cmp    $0x30,%al
  802dfb:	75 17                	jne    802e14 <strtol+0x78>
  802dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  802e00:	40                   	inc    %eax
  802e01:	8a 00                	mov    (%eax),%al
  802e03:	3c 78                	cmp    $0x78,%al
  802e05:	75 0d                	jne    802e14 <strtol+0x78>
		s += 2, base = 16;
  802e07:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802e0b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802e12:	eb 28                	jmp    802e3c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802e14:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e18:	75 15                	jne    802e2f <strtol+0x93>
  802e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1d:	8a 00                	mov    (%eax),%al
  802e1f:	3c 30                	cmp    $0x30,%al
  802e21:	75 0c                	jne    802e2f <strtol+0x93>
		s++, base = 8;
  802e23:	ff 45 08             	incl   0x8(%ebp)
  802e26:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e2d:	eb 0d                	jmp    802e3c <strtol+0xa0>
	else if (base == 0)
  802e2f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e33:	75 07                	jne    802e3c <strtol+0xa0>
		base = 10;
  802e35:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3f:	8a 00                	mov    (%eax),%al
  802e41:	3c 2f                	cmp    $0x2f,%al
  802e43:	7e 19                	jle    802e5e <strtol+0xc2>
  802e45:	8b 45 08             	mov    0x8(%ebp),%eax
  802e48:	8a 00                	mov    (%eax),%al
  802e4a:	3c 39                	cmp    $0x39,%al
  802e4c:	7f 10                	jg     802e5e <strtol+0xc2>
			dig = *s - '0';
  802e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e51:	8a 00                	mov    (%eax),%al
  802e53:	0f be c0             	movsbl %al,%eax
  802e56:	83 e8 30             	sub    $0x30,%eax
  802e59:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e5c:	eb 42                	jmp    802ea0 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e61:	8a 00                	mov    (%eax),%al
  802e63:	3c 60                	cmp    $0x60,%al
  802e65:	7e 19                	jle    802e80 <strtol+0xe4>
  802e67:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6a:	8a 00                	mov    (%eax),%al
  802e6c:	3c 7a                	cmp    $0x7a,%al
  802e6e:	7f 10                	jg     802e80 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e70:	8b 45 08             	mov    0x8(%ebp),%eax
  802e73:	8a 00                	mov    (%eax),%al
  802e75:	0f be c0             	movsbl %al,%eax
  802e78:	83 e8 57             	sub    $0x57,%eax
  802e7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e7e:	eb 20                	jmp    802ea0 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e80:	8b 45 08             	mov    0x8(%ebp),%eax
  802e83:	8a 00                	mov    (%eax),%al
  802e85:	3c 40                	cmp    $0x40,%al
  802e87:	7e 39                	jle    802ec2 <strtol+0x126>
  802e89:	8b 45 08             	mov    0x8(%ebp),%eax
  802e8c:	8a 00                	mov    (%eax),%al
  802e8e:	3c 5a                	cmp    $0x5a,%al
  802e90:	7f 30                	jg     802ec2 <strtol+0x126>
			dig = *s - 'A' + 10;
  802e92:	8b 45 08             	mov    0x8(%ebp),%eax
  802e95:	8a 00                	mov    (%eax),%al
  802e97:	0f be c0             	movsbl %al,%eax
  802e9a:	83 e8 37             	sub    $0x37,%eax
  802e9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802ea0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea3:	3b 45 10             	cmp    0x10(%ebp),%eax
  802ea6:	7d 19                	jge    802ec1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ea8:	ff 45 08             	incl   0x8(%ebp)
  802eab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802eae:	0f af 45 10          	imul   0x10(%ebp),%eax
  802eb2:	89 c2                	mov    %eax,%edx
  802eb4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb7:	01 d0                	add    %edx,%eax
  802eb9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802ebc:	e9 7b ff ff ff       	jmp    802e3c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802ec1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ec2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ec6:	74 08                	je     802ed0 <strtol+0x134>
		*endptr = (char *) s;
  802ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ecb:	8b 55 08             	mov    0x8(%ebp),%edx
  802ece:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ed0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ed4:	74 07                	je     802edd <strtol+0x141>
  802ed6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ed9:	f7 d8                	neg    %eax
  802edb:	eb 03                	jmp    802ee0 <strtol+0x144>
  802edd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ee0:	c9                   	leave  
  802ee1:	c3                   	ret    

00802ee2 <ltostr>:

void
ltostr(long value, char *str)
{
  802ee2:	55                   	push   %ebp
  802ee3:	89 e5                	mov    %esp,%ebp
  802ee5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ee8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802eef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ef6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802efa:	79 13                	jns    802f0f <ltostr+0x2d>
	{
		neg = 1;
  802efc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802f03:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f06:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802f09:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802f0c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802f0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f12:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802f17:	99                   	cltd   
  802f18:	f7 f9                	idiv   %ecx
  802f1a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f1d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f20:	8d 50 01             	lea    0x1(%eax),%edx
  802f23:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f26:	89 c2                	mov    %eax,%edx
  802f28:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f2b:	01 d0                	add    %edx,%eax
  802f2d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f30:	83 c2 30             	add    $0x30,%edx
  802f33:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f35:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f38:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f3d:	f7 e9                	imul   %ecx
  802f3f:	c1 fa 02             	sar    $0x2,%edx
  802f42:	89 c8                	mov    %ecx,%eax
  802f44:	c1 f8 1f             	sar    $0x1f,%eax
  802f47:	29 c2                	sub    %eax,%edx
  802f49:	89 d0                	mov    %edx,%eax
  802f4b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f4e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f52:	75 bb                	jne    802f0f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f54:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f5e:	48                   	dec    %eax
  802f5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f62:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f66:	74 3d                	je     802fa5 <ltostr+0xc3>
		start = 1 ;
  802f68:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f6f:	eb 34                	jmp    802fa5 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f74:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f77:	01 d0                	add    %edx,%eax
  802f79:	8a 00                	mov    (%eax),%al
  802f7b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f81:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f84:	01 c2                	add    %eax,%edx
  802f86:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f89:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8c:	01 c8                	add    %ecx,%eax
  802f8e:	8a 00                	mov    (%eax),%al
  802f90:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f92:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f95:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f98:	01 c2                	add    %eax,%edx
  802f9a:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f9d:	88 02                	mov    %al,(%edx)
		start++ ;
  802f9f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802fa2:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802fa5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fa8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802fab:	7c c4                	jl     802f71 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802fad:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802fb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fb3:	01 d0                	add    %edx,%eax
  802fb5:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802fb8:	90                   	nop
  802fb9:	c9                   	leave  
  802fba:	c3                   	ret    

00802fbb <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802fbb:	55                   	push   %ebp
  802fbc:	89 e5                	mov    %esp,%ebp
  802fbe:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fc1:	ff 75 08             	pushl  0x8(%ebp)
  802fc4:	e8 c4 f9 ff ff       	call   80298d <strlen>
  802fc9:	83 c4 04             	add    $0x4,%esp
  802fcc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fcf:	ff 75 0c             	pushl  0xc(%ebp)
  802fd2:	e8 b6 f9 ff ff       	call   80298d <strlen>
  802fd7:	83 c4 04             	add    $0x4,%esp
  802fda:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fdd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fe4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802feb:	eb 17                	jmp    803004 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fed:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ff0:	8b 45 10             	mov    0x10(%ebp),%eax
  802ff3:	01 c2                	add    %eax,%edx
  802ff5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ff8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ffb:	01 c8                	add    %ecx,%eax
  802ffd:	8a 00                	mov    (%eax),%al
  802fff:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  803001:	ff 45 fc             	incl   -0x4(%ebp)
  803004:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803007:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80300a:	7c e1                	jl     802fed <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80300c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  803013:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80301a:	eb 1f                	jmp    80303b <strcconcat+0x80>
		final[s++] = str2[i] ;
  80301c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80301f:	8d 50 01             	lea    0x1(%eax),%edx
  803022:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803025:	89 c2                	mov    %eax,%edx
  803027:	8b 45 10             	mov    0x10(%ebp),%eax
  80302a:	01 c2                	add    %eax,%edx
  80302c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80302f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803032:	01 c8                	add    %ecx,%eax
  803034:	8a 00                	mov    (%eax),%al
  803036:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803038:	ff 45 f8             	incl   -0x8(%ebp)
  80303b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80303e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803041:	7c d9                	jl     80301c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803043:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803046:	8b 45 10             	mov    0x10(%ebp),%eax
  803049:	01 d0                	add    %edx,%eax
  80304b:	c6 00 00             	movb   $0x0,(%eax)
}
  80304e:	90                   	nop
  80304f:	c9                   	leave  
  803050:	c3                   	ret    

00803051 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803051:	55                   	push   %ebp
  803052:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803054:	8b 45 14             	mov    0x14(%ebp),%eax
  803057:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80305d:	8b 45 14             	mov    0x14(%ebp),%eax
  803060:	8b 00                	mov    (%eax),%eax
  803062:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803069:	8b 45 10             	mov    0x10(%ebp),%eax
  80306c:	01 d0                	add    %edx,%eax
  80306e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803074:	eb 0c                	jmp    803082 <strsplit+0x31>
			*string++ = 0;
  803076:	8b 45 08             	mov    0x8(%ebp),%eax
  803079:	8d 50 01             	lea    0x1(%eax),%edx
  80307c:	89 55 08             	mov    %edx,0x8(%ebp)
  80307f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803082:	8b 45 08             	mov    0x8(%ebp),%eax
  803085:	8a 00                	mov    (%eax),%al
  803087:	84 c0                	test   %al,%al
  803089:	74 18                	je     8030a3 <strsplit+0x52>
  80308b:	8b 45 08             	mov    0x8(%ebp),%eax
  80308e:	8a 00                	mov    (%eax),%al
  803090:	0f be c0             	movsbl %al,%eax
  803093:	50                   	push   %eax
  803094:	ff 75 0c             	pushl  0xc(%ebp)
  803097:	e8 83 fa ff ff       	call   802b1f <strchr>
  80309c:	83 c4 08             	add    $0x8,%esp
  80309f:	85 c0                	test   %eax,%eax
  8030a1:	75 d3                	jne    803076 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8030a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	84 c0                	test   %al,%al
  8030aa:	74 5a                	je     803106 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8030ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8030af:	8b 00                	mov    (%eax),%eax
  8030b1:	83 f8 0f             	cmp    $0xf,%eax
  8030b4:	75 07                	jne    8030bd <strsplit+0x6c>
		{
			return 0;
  8030b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8030bb:	eb 66                	jmp    803123 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8030c0:	8b 00                	mov    (%eax),%eax
  8030c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8030c5:	8b 55 14             	mov    0x14(%ebp),%edx
  8030c8:	89 0a                	mov    %ecx,(%edx)
  8030ca:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8030d4:	01 c2                	add    %eax,%edx
  8030d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030db:	eb 03                	jmp    8030e0 <strsplit+0x8f>
			string++;
  8030dd:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e3:	8a 00                	mov    (%eax),%al
  8030e5:	84 c0                	test   %al,%al
  8030e7:	74 8b                	je     803074 <strsplit+0x23>
  8030e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8030ec:	8a 00                	mov    (%eax),%al
  8030ee:	0f be c0             	movsbl %al,%eax
  8030f1:	50                   	push   %eax
  8030f2:	ff 75 0c             	pushl  0xc(%ebp)
  8030f5:	e8 25 fa ff ff       	call   802b1f <strchr>
  8030fa:	83 c4 08             	add    $0x8,%esp
  8030fd:	85 c0                	test   %eax,%eax
  8030ff:	74 dc                	je     8030dd <strsplit+0x8c>
			string++;
	}
  803101:	e9 6e ff ff ff       	jmp    803074 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  803106:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  803107:	8b 45 14             	mov    0x14(%ebp),%eax
  80310a:	8b 00                	mov    (%eax),%eax
  80310c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803113:	8b 45 10             	mov    0x10(%ebp),%eax
  803116:	01 d0                	add    %edx,%eax
  803118:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80311e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803123:	c9                   	leave  
  803124:	c3                   	ret    

00803125 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803125:	55                   	push   %ebp
  803126:	89 e5                	mov    %esp,%ebp
  803128:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80312b:	8b 45 08             	mov    0x8(%ebp),%eax
  80312e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803131:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803138:	eb 4a                	jmp    803184 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80313a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313d:	8b 45 08             	mov    0x8(%ebp),%eax
  803140:	01 c2                	add    %eax,%edx
  803142:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803145:	8b 45 0c             	mov    0xc(%ebp),%eax
  803148:	01 c8                	add    %ecx,%eax
  80314a:	8a 00                	mov    (%eax),%al
  80314c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80314e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803151:	8b 45 0c             	mov    0xc(%ebp),%eax
  803154:	01 d0                	add    %edx,%eax
  803156:	8a 00                	mov    (%eax),%al
  803158:	3c 40                	cmp    $0x40,%al
  80315a:	7e 25                	jle    803181 <str2lower+0x5c>
  80315c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80315f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803162:	01 d0                	add    %edx,%eax
  803164:	8a 00                	mov    (%eax),%al
  803166:	3c 5a                	cmp    $0x5a,%al
  803168:	7f 17                	jg     803181 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80316a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80316d:	8b 45 08             	mov    0x8(%ebp),%eax
  803170:	01 d0                	add    %edx,%eax
  803172:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803175:	8b 55 08             	mov    0x8(%ebp),%edx
  803178:	01 ca                	add    %ecx,%edx
  80317a:	8a 12                	mov    (%edx),%dl
  80317c:	83 c2 20             	add    $0x20,%edx
  80317f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803181:	ff 45 fc             	incl   -0x4(%ebp)
  803184:	ff 75 0c             	pushl  0xc(%ebp)
  803187:	e8 01 f8 ff ff       	call   80298d <strlen>
  80318c:	83 c4 04             	add    $0x4,%esp
  80318f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803192:	7f a6                	jg     80313a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803194:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803197:	c9                   	leave  
  803198:	c3                   	ret    

00803199 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803199:	55                   	push   %ebp
  80319a:	89 e5                	mov    %esp,%ebp
  80319c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80319f:	a1 10 70 80 00       	mov    0x807010,%eax
  8031a4:	85 c0                	test   %eax,%eax
  8031a6:	74 2d                	je     8031d5 <uheap_init+0x3c>
	{
		buddy_init();
  8031a8:	e8 e9 0d 00 00       	call   803f96 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8031ad:	e8 93 0c 00 00       	call   803e45 <sys_get_uheap_strategy>
  8031b2:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  8031b7:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  8031be:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031c1:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  8031c8:	00 00 80 
		__firstTimeFlag = 0;
  8031cb:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  8031d2:	00 00 00 
	}
}
  8031d5:	90                   	nop
  8031d6:	c9                   	leave  
  8031d7:	c3                   	ret    

008031d8 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8031d8:	55                   	push   %ebp
  8031d9:	89 e5                	mov    %esp,%ebp
  8031db:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8031de:	8b 45 08             	mov    0x8(%ebp),%eax
  8031e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8031e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8031e7:	05 00 00 00 80       	add    $0x80000000,%eax
  8031ec:	c1 e8 0c             	shr    $0xc,%eax
  8031ef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8031f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031f5:	c9                   	leave  
  8031f6:	c3                   	ret    

008031f7 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8031f7:	55                   	push   %ebp
  8031f8:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8031fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8031fd:	05 00 00 08 00       	add    $0x80000,%eax
  803202:	c1 e0 0c             	shl    $0xc,%eax
}
  803205:	5d                   	pop    %ebp
  803206:	c3                   	ret    

00803207 <uremgap>:

void uremgap(uint32 curgap)
{
  803207:	55                   	push   %ebp
  803208:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80320a:	8b 45 08             	mov    0x8(%ebp),%eax
  80320d:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803214:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803219:	74 1d                	je     803238 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80321b:	8b 45 08             	mov    0x8(%ebp),%eax
  80321e:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803225:	8b 55 08             	mov    0x8(%ebp),%edx
  803228:	8b 14 95 a0 73 ac 00 	mov    0xac73a0(,%edx,4),%edx
  80322f:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
  803236:	eb 0f                	jmp    803247 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803238:	8b 45 08             	mov    0x8(%ebp),%eax
  80323b:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803242:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  803247:	8b 45 08             	mov    0x8(%ebp),%eax
  80324a:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803251:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803256:	74 1d                	je     803275 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803258:	8b 45 08             	mov    0x8(%ebp),%eax
  80325b:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803262:	8b 55 08             	mov    0x8(%ebp),%edx
  803265:	8b 14 95 80 73 a4 00 	mov    0xa47380(,%edx,4),%edx
  80326c:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
  803273:	eb 0f                	jmp    803284 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803275:	8b 45 08             	mov    0x8(%ebp),%eax
  803278:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80327f:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  803284:	8b 45 08             	mov    0x8(%ebp),%eax
  803287:	c7 04 85 80 73 a4 00 	movl   $0xa0000000,0xa47380(,%eax,4)
  80328e:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  803292:	8b 45 08             	mov    0x8(%ebp),%eax
  803295:	c7 04 85 a0 73 ac 00 	movl   $0xa0000000,0xac73a0(,%eax,4)
  80329c:	00 00 00 a0 
}
  8032a0:	90                   	nop
  8032a1:	5d                   	pop    %ebp
  8032a2:	c3                   	ret    

008032a3 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8032a3:	55                   	push   %ebp
  8032a4:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8032a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8032ac:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)

    if (idxafter == UMAXXING)
  8032b3:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8032ba:	75 1a                	jne    8032d6 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8032bc:	8b 15 08 70 80 00    	mov    0x807008,%edx
  8032c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032c5:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        UFirstGap = curgap;
  8032cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032cf:	a3 08 70 80 00       	mov    %eax,0x807008
  8032d4:	eb 21                	jmp    8032f7 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8032d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8032d9:	8b 14 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%edx
  8032e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032e3:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        unext[idxafter] = curgap;
  8032ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8032ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032f0:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8032f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032fa:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803301:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803306:	74 16                	je     80331e <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80330b:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803312:	8b 55 0c             	mov    0xc(%ebp),%edx
  803315:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80331c:	eb 08                	jmp    803326 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80331e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803321:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  803326:	90                   	nop
  803327:	5d                   	pop    %ebp
  803328:	c3                   	ret    

00803329 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803329:	55                   	push   %ebp
  80332a:	89 e5                	mov    %esp,%ebp
  80332c:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80332f:	83 ec 0c             	sub    $0xc,%esp
  803332:	68 00 10 00 00       	push   $0x1000
  803337:	e8 7b 00 00 00       	call   8033b7 <malloc>
  80333c:	83 c4 10             	add    $0x10,%esp
  80333f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803342:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803346:	75 07                	jne    80334f <create_buddy_space+0x26>
  803348:	b8 00 00 00 00       	mov    $0x0,%eax
  80334d:	eb 22                	jmp    803371 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80334f:	83 ec 0c             	sub    $0xc,%esp
  803352:	ff 75 f4             	pushl  -0xc(%ebp)
  803355:	e8 7e fe ff ff       	call   8031d8 <ugetindex>
  80335a:	83 c4 10             	add    $0x10,%esp
  80335d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803360:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803363:	c7 04 85 c0 73 b4 00 	movl   $0x1,0xb473c0(,%eax,4)
  80336a:	01 00 00 00 
	return va;
  80336e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803371:	c9                   	leave  
  803372:	c3                   	ret    

00803373 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803373:	55                   	push   %ebp
  803374:	89 e5                	mov    %esp,%ebp
  803376:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  803379:	8b 45 08             	mov    0x8(%ebp),%eax
  80337c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80337f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803382:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803387:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  80338a:	ff 75 08             	pushl  0x8(%ebp)
  80338d:	e8 46 fe ff ff       	call   8031d8 <ugetindex>
  803392:	83 c4 04             	add    $0x4,%esp
  803395:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  803398:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80339b:	c7 04 85 c0 73 b4 00 	movl   $0x0,0xb473c0(,%eax,4)
  8033a2:	00 00 00 00 
	free(va);
  8033a6:	83 ec 0c             	sub    $0xc,%esp
  8033a9:	ff 75 08             	pushl  0x8(%ebp)
  8033ac:	e8 50 02 00 00       	call   803601 <free>
  8033b1:	83 c4 10             	add    $0x10,%esp
}
  8033b4:	90                   	nop
  8033b5:	c9                   	leave  
  8033b6:	c3                   	ret    

008033b7 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8033b7:	55                   	push   %ebp
  8033b8:	89 e5                	mov    %esp,%ebp
  8033ba:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033bd:	e8 d7 fd ff ff       	call   803199 <uheap_init>
	if (size == 0) return NULL ;
  8033c2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033c6:	75 0a                	jne    8033d2 <malloc+0x1b>
  8033c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8033cd:	e9 2d 02 00 00       	jmp    8035ff <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8033d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8033d5:	83 c0 0a             	add    $0xa,%eax
  8033d8:	3d 00 08 00 00       	cmp    $0x800,%eax
  8033dd:	77 13                	ja     8033f2 <malloc+0x3b>
  8033df:	83 ec 0c             	sub    $0xc,%esp
  8033e2:	ff 75 08             	pushl  0x8(%ebp)
  8033e5:	e8 66 0c 00 00       	call   804050 <alloc_block>
  8033ea:	83 c4 10             	add    $0x10,%esp
  8033ed:	e9 0d 02 00 00       	jmp    8035ff <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8033f2:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8033f9:	8b 55 08             	mov    0x8(%ebp),%edx
  8033fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033ff:	01 d0                	add    %edx,%eax
  803401:	48                   	dec    %eax
  803402:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803405:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803408:	ba 00 00 00 00       	mov    $0x0,%edx
  80340d:	f7 75 ec             	divl   -0x14(%ebp)
  803410:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803413:	29 d0                	sub    %edx,%eax
  803415:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803418:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80341f:	76 0a                	jbe    80342b <malloc+0x74>
  803421:	b8 00 00 00 00       	mov    $0x0,%eax
  803426:	e9 d4 01 00 00       	jmp    8035ff <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80342b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803432:	a1 08 70 80 00       	mov    0x807008,%eax
  803437:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80343a:	eb 4b                	jmp    803487 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80343c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80343f:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803446:	3b 45 08             	cmp    0x8(%ebp),%eax
  803449:	75 08                	jne    803453 <malloc+0x9c>
			mx = cur;
  80344b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803451:	eb 3d                	jmp    803490 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803453:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80345a:	74 18                	je     803474 <malloc+0xbd>
  80345c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345f:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803466:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803469:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803470:	39 c2                	cmp    %eax,%edx
  803472:	73 06                	jae    80347a <malloc+0xc3>
  803474:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803477:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80347a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80347d:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803484:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803487:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80348e:	75 ac                	jne    80343c <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803490:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803497:	0f 84 a3 00 00 00    	je     803540 <malloc+0x189>
  80349d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034a0:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034a7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8034aa:	0f 86 90 00 00 00    	jbe    803540 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8034b0:	83 ec 0c             	sub    $0xc,%esp
  8034b3:	ff 75 f0             	pushl  -0x10(%ebp)
  8034b6:	e8 3c fd ff ff       	call   8031f7 <ugetaddr>
  8034bb:	83 c4 10             	add    $0x10,%esp
  8034be:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8034c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c4:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034cb:	2b 45 08             	sub    0x8(%ebp),%eax
  8034ce:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8034d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8034d4:	c1 e8 0c             	shr    $0xc,%eax
  8034d7:	89 c2                	mov    %eax,%edx
  8034d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034dc:	01 d0                	add    %edx,%eax
  8034de:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8034e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034e4:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8034eb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8034ee:	83 ec 0c             	sub    $0xc,%esp
  8034f1:	ff 75 f0             	pushl  -0x10(%ebp)
  8034f4:	e8 0e fd ff ff       	call   803207 <uremgap>
  8034f9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ff:	8b 55 08             	mov    0x8(%ebp),%edx
  803502:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		usz[newadd] = newsz;
  803509:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80350c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80350f:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uaddgap(prv, newadd);
  803516:	83 ec 08             	sub    $0x8,%esp
  803519:	ff 75 dc             	pushl  -0x24(%ebp)
  80351c:	ff 75 d8             	pushl  -0x28(%ebp)
  80351f:	e8 7f fd ff ff       	call   8032a3 <uaddgap>
  803524:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803527:	83 ec 08             	sub    $0x8,%esp
  80352a:	ff 75 08             	pushl  0x8(%ebp)
  80352d:	ff 75 e4             	pushl  -0x1c(%ebp)
  803530:	e8 45 0a 00 00       	call   803f7a <sys_allocate_user_mem>
  803535:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803538:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80353b:	e9 bf 00 00 00       	jmp    8035ff <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803540:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803547:	74 51                	je     80359a <malloc+0x1e3>
  803549:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80354c:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803553:	3b 45 08             	cmp    0x8(%ebp),%eax
  803556:	75 42                	jne    80359a <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  803558:	83 ec 0c             	sub    $0xc,%esp
  80355b:	ff 75 f0             	pushl  -0x10(%ebp)
  80355e:	e8 94 fc ff ff       	call   8031f7 <ugetaddr>
  803563:	83 c4 10             	add    $0x10,%esp
  803566:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803569:	83 ec 0c             	sub    $0xc,%esp
  80356c:	ff 75 f0             	pushl  -0x10(%ebp)
  80356f:	e8 93 fc ff ff       	call   803207 <uremgap>
  803574:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803577:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80357a:	8b 55 08             	mov    0x8(%ebp),%edx
  80357d:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803584:	83 ec 08             	sub    $0x8,%esp
  803587:	ff 75 08             	pushl  0x8(%ebp)
  80358a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80358d:	e8 e8 09 00 00       	call   803f7a <sys_allocate_user_mem>
  803592:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803595:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803598:	eb 65                	jmp    8035ff <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80359a:	a1 54 72 94 00       	mov    0x947254,%eax
  80359f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8035a4:	29 c2                	sub    %eax,%edx
  8035a6:	89 d0                	mov    %edx,%eax
  8035a8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8035ab:	73 07                	jae    8035b4 <malloc+0x1fd>
  8035ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8035b2:	eb 4b                	jmp    8035ff <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8035b4:	a1 54 72 94 00       	mov    0x947254,%eax
  8035b9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8035bc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035bf:	83 ec 0c             	sub    $0xc,%esp
  8035c2:	50                   	push   %eax
  8035c3:	e8 10 fc ff ff       	call   8031d8 <ugetindex>
  8035c8:	83 c4 10             	add    $0x10,%esp
  8035cb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8035ce:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8035d4:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uheapPageAllocBreak += size;
  8035db:	8b 15 54 72 94 00    	mov    0x947254,%edx
  8035e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8035e4:	01 d0                	add    %edx,%eax
  8035e6:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  8035eb:	83 ec 08             	sub    $0x8,%esp
  8035ee:	ff 75 08             	pushl  0x8(%ebp)
  8035f1:	ff 75 d0             	pushl  -0x30(%ebp)
  8035f4:	e8 81 09 00 00       	call   803f7a <sys_allocate_user_mem>
  8035f9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8035fc:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8035ff:	c9                   	leave  
  803600:	c3                   	ret    

00803601 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803601:	55                   	push   %ebp
  803602:	89 e5                	mov    %esp,%ebp
  803604:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803607:	8b 45 08             	mov    0x8(%ebp),%eax
  80360a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80360d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803610:	85 c0                	test   %eax,%eax
  803612:	0f 89 fd 01 00 00    	jns    803815 <free+0x214>
  803618:	a1 54 72 94 00       	mov    0x947254,%eax
  80361d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803620:	0f 83 ef 01 00 00    	jae    803815 <free+0x214>
  803626:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80362a:	0f 84 e5 01 00 00    	je     803815 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803630:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803633:	50                   	push   %eax
  803634:	e8 9f fb ff ff       	call   8031d8 <ugetindex>
  803639:	83 c4 04             	add    $0x4,%esp
  80363c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80363f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803642:	8b 04 85 c0 73 b4 00 	mov    0xb473c0(,%eax,4),%eax
  803649:	85 c0                	test   %eax,%eax
  80364b:	74 13                	je     803660 <free+0x5f>
		free_block(virtual_address);
  80364d:	83 ec 0c             	sub    $0xc,%esp
  803650:	ff 75 08             	pushl  0x8(%ebp)
  803653:	e8 ae 0e 00 00       	call   804506 <free_block>
  803658:	83 c4 10             	add    $0x10,%esp
		return;
  80365b:	e9 b9 01 00 00       	jmp    803819 <free+0x218>
	}
	uint32 size = usz[index];
  803660:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803663:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80366a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80366d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803670:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803673:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80367a:	a1 08 70 80 00       	mov    0x807008,%eax
  80367f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803682:	eb 1b                	jmp    80369f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803684:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803687:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80368a:	73 1e                	jae    8036aa <free+0xa9>
  80368c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80368f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803692:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803695:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80369c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80369f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8036a6:	75 dc                	jne    803684 <free+0x83>
  8036a8:	eb 01                	jmp    8036ab <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8036aa:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8036ab:	83 ec 08             	sub    $0x8,%esp
  8036ae:	ff 75 e0             	pushl  -0x20(%ebp)
  8036b1:	ff 75 f0             	pushl  -0x10(%ebp)
  8036b4:	e8 ea fb ff ff       	call   8032a3 <uaddgap>
  8036b9:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8036bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036bf:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8036c6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8036c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036cc:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8036d3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8036d6:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8036dd:	74 55                	je     803734 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8036df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036e2:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8036e9:	c1 e8 0c             	shr    $0xc,%eax
  8036ec:	89 c2                	mov    %eax,%edx
  8036ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036f1:	01 d0                	add    %edx,%eax
  8036f3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036f6:	75 3c                	jne    803734 <free+0x133>
			usz[cur] += usz[nxt];
  8036f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036fb:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803702:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803705:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80370c:	01 c2                	add    %eax,%edx
  80370e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803711:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[nxt] = 0;
  803718:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80371b:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803722:	00 00 00 00 
			uremgap(nxt);
  803726:	83 ec 0c             	sub    $0xc,%esp
  803729:	ff 75 dc             	pushl  -0x24(%ebp)
  80372c:	e8 d6 fa ff ff       	call   803207 <uremgap>
  803731:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803734:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80373b:	74 5b                	je     803798 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80373d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803740:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803747:	c1 e8 0c             	shr    $0xc,%eax
  80374a:	89 c2                	mov    %eax,%edx
  80374c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80374f:	01 d0                	add    %edx,%eax
  803751:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803754:	75 42                	jne    803798 <free+0x197>
			usz[prv] += usz[cur];
  803756:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803759:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803760:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803763:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80376a:	01 c2                	add    %eax,%edx
  80376c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80376f:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[cur] = 0;
  803776:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803779:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803780:	00 00 00 00 
			uremgap(cur);
  803784:	83 ec 0c             	sub    $0xc,%esp
  803787:	ff 75 e0             	pushl  -0x20(%ebp)
  80378a:	e8 78 fa ff ff       	call   803207 <uremgap>
  80378f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803792:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803795:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803798:	83 ec 08             	sub    $0x8,%esp
  80379b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80379e:	ff 75 ec             	pushl  -0x14(%ebp)
  8037a1:	e8 b8 07 00 00       	call   803f5e <sys_free_user_mem>
  8037a6:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8037a9:	eb 5c                	jmp    803807 <free+0x206>
		uint32 tmp = ULastGap;
  8037ab:	a1 0c 70 80 00       	mov    0x80700c,%eax
  8037b0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8037b3:	83 ec 0c             	sub    $0xc,%esp
  8037b6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037b9:	e8 39 fa ff ff       	call   8031f7 <ugetaddr>
  8037be:	83 c4 10             	add    $0x10,%esp
  8037c1:	89 c2                	mov    %eax,%edx
  8037c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037c6:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8037cd:	01 c2                	add    %eax,%edx
  8037cf:	a1 54 72 94 00       	mov    0x947254,%eax
  8037d4:	39 c2                	cmp    %eax,%edx
  8037d6:	75 40                	jne    803818 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8037d8:	83 ec 0c             	sub    $0xc,%esp
  8037db:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037de:	e8 14 fa ff ff       	call   8031f7 <ugetaddr>
  8037e3:	83 c4 10             	add    $0x10,%esp
  8037e6:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  8037eb:	83 ec 0c             	sub    $0xc,%esp
  8037ee:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037f1:	e8 11 fa ff ff       	call   803207 <uremgap>
  8037f6:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8037f9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037fc:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803803:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803807:	a1 0c 70 80 00       	mov    0x80700c,%eax
  80380c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803811:	75 98                	jne    8037ab <free+0x1aa>
  803813:	eb 04                	jmp    803819 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803815:	90                   	nop
  803816:	eb 01                	jmp    803819 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803818:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803819:	c9                   	leave  
  80381a:	c3                   	ret    

0080381b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80381b:	55                   	push   %ebp
  80381c:	89 e5                	mov    %esp,%ebp
  80381e:	83 ec 38             	sub    $0x38,%esp
  803821:	8b 45 10             	mov    0x10(%ebp),%eax
  803824:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803827:	e8 6d f9 ff ff       	call   803199 <uheap_init>
	if (size == 0) return NULL ;
  80382c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803830:	75 0a                	jne    80383c <smalloc+0x21>
  803832:	b8 00 00 00 00       	mov    $0x0,%eax
  803837:	e9 93 00 00 00       	jmp    8038cf <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80383c:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803843:	8b 55 0c             	mov    0xc(%ebp),%edx
  803846:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803849:	01 d0                	add    %edx,%eax
  80384b:	48                   	dec    %eax
  80384c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80384f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803852:	ba 00 00 00 00       	mov    $0x0,%edx
  803857:	f7 75 f4             	divl   -0xc(%ebp)
  80385a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80385d:	29 d0                	sub    %edx,%eax
  80385f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803862:	83 ec 0c             	sub    $0xc,%esp
  803865:	ff 75 ec             	pushl  -0x14(%ebp)
  803868:	e8 4a fb ff ff       	call   8033b7 <malloc>
  80386d:	83 c4 10             	add    $0x10,%esp
  803870:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803873:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803877:	75 07                	jne    803880 <smalloc+0x65>
  803879:	b8 00 00 00 00       	mov    $0x0,%eax
  80387e:	eb 4f                	jmp    8038cf <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803880:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803884:	ff 75 e8             	pushl  -0x18(%ebp)
  803887:	50                   	push   %eax
  803888:	ff 75 0c             	pushl  0xc(%ebp)
  80388b:	ff 75 08             	pushl  0x8(%ebp)
  80388e:	e8 87 03 00 00       	call   803c1a <sys_create_shared_object>
  803893:	83 c4 10             	add    $0x10,%esp
  803896:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  803899:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80389d:	7f 15                	jg     8038b4 <smalloc+0x99>
		free(va);
  80389f:	83 ec 0c             	sub    $0xc,%esp
  8038a2:	ff 75 e8             	pushl  -0x18(%ebp)
  8038a5:	e8 57 fd ff ff       	call   803601 <free>
  8038aa:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8038ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8038b2:	eb 1b                	jmp    8038cf <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8038b4:	83 ec 0c             	sub    $0xc,%esp
  8038b7:	ff 75 e8             	pushl  -0x18(%ebp)
  8038ba:	e8 19 f9 ff ff       	call   8031d8 <ugetindex>
  8038bf:	83 c4 10             	add    $0x10,%esp
  8038c2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8038c5:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  8038cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8038cf:	c9                   	leave  
  8038d0:	c3                   	ret    

008038d1 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8038d1:	55                   	push   %ebp
  8038d2:	89 e5                	mov    %esp,%ebp
  8038d4:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8038d7:	e8 bd f8 ff ff       	call   803199 <uheap_init>
	//==============================================================
	int size = 0;
  8038dc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8038e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8038e6:	83 ec 04             	sub    $0x4,%esp
  8038e9:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8038ec:	52                   	push   %edx
  8038ed:	ff 75 0c             	pushl  0xc(%ebp)
  8038f0:	50                   	push   %eax
  8038f1:	e8 4e 03 00 00       	call   803c44 <sys_get_share_info>
  8038f6:	83 c4 10             	add    $0x10,%esp
  8038f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8038fc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803900:	7f 0a                	jg     80390c <sget+0x3b>
  803902:	b8 00 00 00 00       	mov    $0x0,%eax
  803907:	e9 91 00 00 00       	jmp    80399d <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80390c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803913:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803916:	89 c2                	mov    %eax,%edx
  803918:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80391b:	01 d0                	add    %edx,%eax
  80391d:	48                   	dec    %eax
  80391e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803921:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803924:	ba 00 00 00 00       	mov    $0x0,%edx
  803929:	f7 75 f0             	divl   -0x10(%ebp)
  80392c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80392f:	29 d0                	sub    %edx,%eax
  803931:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803934:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803937:	83 ec 0c             	sub    $0xc,%esp
  80393a:	50                   	push   %eax
  80393b:	e8 77 fa ff ff       	call   8033b7 <malloc>
  803940:	83 c4 10             	add    $0x10,%esp
  803943:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803946:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80394a:	75 07                	jne    803953 <sget+0x82>
  80394c:	b8 00 00 00 00       	mov    $0x0,%eax
  803951:	eb 4a                	jmp    80399d <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  803953:	83 ec 08             	sub    $0x8,%esp
  803956:	ff 75 e8             	pushl  -0x18(%ebp)
  803959:	ff 75 f4             	pushl  -0xc(%ebp)
  80395c:	e8 01 03 00 00       	call   803c62 <sys_get_shared_object>
  803961:	83 c4 10             	add    $0x10,%esp
  803964:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  803967:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80396b:	74 15                	je     803982 <sget+0xb1>
		free(va);
  80396d:	83 ec 0c             	sub    $0xc,%esp
  803970:	ff 75 e8             	pushl  -0x18(%ebp)
  803973:	e8 89 fc ff ff       	call   803601 <free>
  803978:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80397b:	b8 00 00 00 00       	mov    $0x0,%eax
  803980:	eb 1b                	jmp    80399d <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  803982:	83 ec 0c             	sub    $0xc,%esp
  803985:	ff 75 e8             	pushl  -0x18(%ebp)
  803988:	e8 4b f8 ff ff       	call   8031d8 <ugetindex>
  80398d:	83 c4 10             	add    $0x10,%esp
  803990:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803993:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  80399a:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80399d:	c9                   	leave  
  80399e:	c3                   	ret    

0080399f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80399f:	55                   	push   %ebp
  8039a0:	89 e5                	mov    %esp,%ebp
  8039a2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8039a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8039a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8039ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039ae:	85 c0                	test   %eax,%eax
  8039b0:	79 6b                	jns    803a1d <sfree+0x7e>
  8039b2:	a1 54 72 94 00       	mov    0x947254,%eax
  8039b7:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8039ba:	73 61                	jae    803a1d <sfree+0x7e>
  8039bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039bf:	25 ff 0f 00 00       	and    $0xfff,%eax
  8039c4:	85 c0                	test   %eax,%eax
  8039c6:	75 55                	jne    803a1d <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8039c8:	ff 75 08             	pushl  0x8(%ebp)
  8039cb:	e8 08 f8 ff ff       	call   8031d8 <ugetindex>
  8039d0:	83 c4 04             	add    $0x4,%esp
  8039d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8039d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039d9:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039e0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8039e3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8039e7:	74 37                	je     803a20 <sfree+0x81>
  8039e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8039ec:	83 ec 08             	sub    $0x8,%esp
  8039ef:	ff 75 08             	pushl  0x8(%ebp)
  8039f2:	50                   	push   %eax
  8039f3:	e8 87 02 00 00       	call   803c7f <sys_delete_shared_object>
  8039f8:	83 c4 10             	add    $0x10,%esp
  8039fb:	85 c0                	test   %eax,%eax
  8039fd:	75 21                	jne    803a20 <sfree+0x81>
	Shared_ID[i]=0;
  8039ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a02:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803a09:	00 00 00 00 
	free(virtual_address);
  803a0d:	83 ec 0c             	sub    $0xc,%esp
  803a10:	ff 75 08             	pushl  0x8(%ebp)
  803a13:	e8 e9 fb ff ff       	call   803601 <free>
  803a18:	83 c4 10             	add    $0x10,%esp
  803a1b:	eb 04                	jmp    803a21 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803a1d:	90                   	nop
  803a1e:	eb 01                	jmp    803a21 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803a20:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  803a21:	c9                   	leave  
  803a22:	c3                   	ret    

00803a23 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803a23:	55                   	push   %ebp
  803a24:	89 e5                	mov    %esp,%ebp
  803a26:	57                   	push   %edi
  803a27:	56                   	push   %esi
  803a28:	53                   	push   %ebx
  803a29:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a32:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a35:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a38:	8b 7d 18             	mov    0x18(%ebp),%edi
  803a3b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803a3e:	cd 30                	int    $0x30
  803a40:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803a43:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803a46:	83 c4 10             	add    $0x10,%esp
  803a49:	5b                   	pop    %ebx
  803a4a:	5e                   	pop    %esi
  803a4b:	5f                   	pop    %edi
  803a4c:	5d                   	pop    %ebp
  803a4d:	c3                   	ret    

00803a4e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803a4e:	55                   	push   %ebp
  803a4f:	89 e5                	mov    %esp,%ebp
  803a51:	83 ec 04             	sub    $0x4,%esp
  803a54:	8b 45 10             	mov    0x10(%ebp),%eax
  803a57:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803a5a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a5d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803a61:	8b 45 08             	mov    0x8(%ebp),%eax
  803a64:	6a 00                	push   $0x0
  803a66:	51                   	push   %ecx
  803a67:	52                   	push   %edx
  803a68:	ff 75 0c             	pushl  0xc(%ebp)
  803a6b:	50                   	push   %eax
  803a6c:	6a 00                	push   $0x0
  803a6e:	e8 b0 ff ff ff       	call   803a23 <syscall>
  803a73:	83 c4 18             	add    $0x18,%esp
}
  803a76:	90                   	nop
  803a77:	c9                   	leave  
  803a78:	c3                   	ret    

00803a79 <sys_cgetc>:

int
sys_cgetc(void)
{
  803a79:	55                   	push   %ebp
  803a7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 00                	push   $0x0
  803a82:	6a 00                	push   $0x0
  803a84:	6a 00                	push   $0x0
  803a86:	6a 02                	push   $0x2
  803a88:	e8 96 ff ff ff       	call   803a23 <syscall>
  803a8d:	83 c4 18             	add    $0x18,%esp
}
  803a90:	c9                   	leave  
  803a91:	c3                   	ret    

00803a92 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803a92:	55                   	push   %ebp
  803a93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803a95:	6a 00                	push   $0x0
  803a97:	6a 00                	push   $0x0
  803a99:	6a 00                	push   $0x0
  803a9b:	6a 00                	push   $0x0
  803a9d:	6a 00                	push   $0x0
  803a9f:	6a 03                	push   $0x3
  803aa1:	e8 7d ff ff ff       	call   803a23 <syscall>
  803aa6:	83 c4 18             	add    $0x18,%esp
}
  803aa9:	90                   	nop
  803aaa:	c9                   	leave  
  803aab:	c3                   	ret    

00803aac <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803aac:	55                   	push   %ebp
  803aad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 00                	push   $0x0
  803ab5:	6a 00                	push   $0x0
  803ab7:	6a 00                	push   $0x0
  803ab9:	6a 04                	push   $0x4
  803abb:	e8 63 ff ff ff       	call   803a23 <syscall>
  803ac0:	83 c4 18             	add    $0x18,%esp
}
  803ac3:	90                   	nop
  803ac4:	c9                   	leave  
  803ac5:	c3                   	ret    

00803ac6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803ac6:	55                   	push   %ebp
  803ac7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803ac9:	8b 55 0c             	mov    0xc(%ebp),%edx
  803acc:	8b 45 08             	mov    0x8(%ebp),%eax
  803acf:	6a 00                	push   $0x0
  803ad1:	6a 00                	push   $0x0
  803ad3:	6a 00                	push   $0x0
  803ad5:	52                   	push   %edx
  803ad6:	50                   	push   %eax
  803ad7:	6a 08                	push   $0x8
  803ad9:	e8 45 ff ff ff       	call   803a23 <syscall>
  803ade:	83 c4 18             	add    $0x18,%esp
}
  803ae1:	c9                   	leave  
  803ae2:	c3                   	ret    

00803ae3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803ae3:	55                   	push   %ebp
  803ae4:	89 e5                	mov    %esp,%ebp
  803ae6:	56                   	push   %esi
  803ae7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803ae8:	8b 75 18             	mov    0x18(%ebp),%esi
  803aeb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803aee:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803af1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803af4:	8b 45 08             	mov    0x8(%ebp),%eax
  803af7:	56                   	push   %esi
  803af8:	53                   	push   %ebx
  803af9:	51                   	push   %ecx
  803afa:	52                   	push   %edx
  803afb:	50                   	push   %eax
  803afc:	6a 09                	push   $0x9
  803afe:	e8 20 ff ff ff       	call   803a23 <syscall>
  803b03:	83 c4 18             	add    $0x18,%esp
}
  803b06:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803b09:	5b                   	pop    %ebx
  803b0a:	5e                   	pop    %esi
  803b0b:	5d                   	pop    %ebp
  803b0c:	c3                   	ret    

00803b0d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803b0d:	55                   	push   %ebp
  803b0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803b10:	6a 00                	push   $0x0
  803b12:	6a 00                	push   $0x0
  803b14:	6a 00                	push   $0x0
  803b16:	6a 00                	push   $0x0
  803b18:	ff 75 08             	pushl  0x8(%ebp)
  803b1b:	6a 0a                	push   $0xa
  803b1d:	e8 01 ff ff ff       	call   803a23 <syscall>
  803b22:	83 c4 18             	add    $0x18,%esp
}
  803b25:	c9                   	leave  
  803b26:	c3                   	ret    

00803b27 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803b27:	55                   	push   %ebp
  803b28:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803b2a:	6a 00                	push   $0x0
  803b2c:	6a 00                	push   $0x0
  803b2e:	6a 00                	push   $0x0
  803b30:	ff 75 0c             	pushl  0xc(%ebp)
  803b33:	ff 75 08             	pushl  0x8(%ebp)
  803b36:	6a 0b                	push   $0xb
  803b38:	e8 e6 fe ff ff       	call   803a23 <syscall>
  803b3d:	83 c4 18             	add    $0x18,%esp
}
  803b40:	c9                   	leave  
  803b41:	c3                   	ret    

00803b42 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803b42:	55                   	push   %ebp
  803b43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803b45:	6a 00                	push   $0x0
  803b47:	6a 00                	push   $0x0
  803b49:	6a 00                	push   $0x0
  803b4b:	6a 00                	push   $0x0
  803b4d:	6a 00                	push   $0x0
  803b4f:	6a 0c                	push   $0xc
  803b51:	e8 cd fe ff ff       	call   803a23 <syscall>
  803b56:	83 c4 18             	add    $0x18,%esp
}
  803b59:	c9                   	leave  
  803b5a:	c3                   	ret    

00803b5b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803b5b:	55                   	push   %ebp
  803b5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803b5e:	6a 00                	push   $0x0
  803b60:	6a 00                	push   $0x0
  803b62:	6a 00                	push   $0x0
  803b64:	6a 00                	push   $0x0
  803b66:	6a 00                	push   $0x0
  803b68:	6a 0d                	push   $0xd
  803b6a:	e8 b4 fe ff ff       	call   803a23 <syscall>
  803b6f:	83 c4 18             	add    $0x18,%esp
}
  803b72:	c9                   	leave  
  803b73:	c3                   	ret    

00803b74 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803b74:	55                   	push   %ebp
  803b75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803b77:	6a 00                	push   $0x0
  803b79:	6a 00                	push   $0x0
  803b7b:	6a 00                	push   $0x0
  803b7d:	6a 00                	push   $0x0
  803b7f:	6a 00                	push   $0x0
  803b81:	6a 0e                	push   $0xe
  803b83:	e8 9b fe ff ff       	call   803a23 <syscall>
  803b88:	83 c4 18             	add    $0x18,%esp
}
  803b8b:	c9                   	leave  
  803b8c:	c3                   	ret    

00803b8d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803b8d:	55                   	push   %ebp
  803b8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803b90:	6a 00                	push   $0x0
  803b92:	6a 00                	push   $0x0
  803b94:	6a 00                	push   $0x0
  803b96:	6a 00                	push   $0x0
  803b98:	6a 00                	push   $0x0
  803b9a:	6a 0f                	push   $0xf
  803b9c:	e8 82 fe ff ff       	call   803a23 <syscall>
  803ba1:	83 c4 18             	add    $0x18,%esp
}
  803ba4:	c9                   	leave  
  803ba5:	c3                   	ret    

00803ba6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803ba6:	55                   	push   %ebp
  803ba7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803ba9:	6a 00                	push   $0x0
  803bab:	6a 00                	push   $0x0
  803bad:	6a 00                	push   $0x0
  803baf:	6a 00                	push   $0x0
  803bb1:	ff 75 08             	pushl  0x8(%ebp)
  803bb4:	6a 10                	push   $0x10
  803bb6:	e8 68 fe ff ff       	call   803a23 <syscall>
  803bbb:	83 c4 18             	add    $0x18,%esp
}
  803bbe:	c9                   	leave  
  803bbf:	c3                   	ret    

00803bc0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803bc0:	55                   	push   %ebp
  803bc1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803bc3:	6a 00                	push   $0x0
  803bc5:	6a 00                	push   $0x0
  803bc7:	6a 00                	push   $0x0
  803bc9:	6a 00                	push   $0x0
  803bcb:	6a 00                	push   $0x0
  803bcd:	6a 11                	push   $0x11
  803bcf:	e8 4f fe ff ff       	call   803a23 <syscall>
  803bd4:	83 c4 18             	add    $0x18,%esp
}
  803bd7:	90                   	nop
  803bd8:	c9                   	leave  
  803bd9:	c3                   	ret    

00803bda <sys_cputc>:

void
sys_cputc(const char c)
{
  803bda:	55                   	push   %ebp
  803bdb:	89 e5                	mov    %esp,%ebp
  803bdd:	83 ec 04             	sub    $0x4,%esp
  803be0:	8b 45 08             	mov    0x8(%ebp),%eax
  803be3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803be6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803bea:	6a 00                	push   $0x0
  803bec:	6a 00                	push   $0x0
  803bee:	6a 00                	push   $0x0
  803bf0:	6a 00                	push   $0x0
  803bf2:	50                   	push   %eax
  803bf3:	6a 01                	push   $0x1
  803bf5:	e8 29 fe ff ff       	call   803a23 <syscall>
  803bfa:	83 c4 18             	add    $0x18,%esp
}
  803bfd:	90                   	nop
  803bfe:	c9                   	leave  
  803bff:	c3                   	ret    

00803c00 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803c00:	55                   	push   %ebp
  803c01:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803c03:	6a 00                	push   $0x0
  803c05:	6a 00                	push   $0x0
  803c07:	6a 00                	push   $0x0
  803c09:	6a 00                	push   $0x0
  803c0b:	6a 00                	push   $0x0
  803c0d:	6a 14                	push   $0x14
  803c0f:	e8 0f fe ff ff       	call   803a23 <syscall>
  803c14:	83 c4 18             	add    $0x18,%esp
}
  803c17:	90                   	nop
  803c18:	c9                   	leave  
  803c19:	c3                   	ret    

00803c1a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803c1a:	55                   	push   %ebp
  803c1b:	89 e5                	mov    %esp,%ebp
  803c1d:	83 ec 04             	sub    $0x4,%esp
  803c20:	8b 45 10             	mov    0x10(%ebp),%eax
  803c23:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803c26:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c29:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  803c30:	6a 00                	push   $0x0
  803c32:	51                   	push   %ecx
  803c33:	52                   	push   %edx
  803c34:	ff 75 0c             	pushl  0xc(%ebp)
  803c37:	50                   	push   %eax
  803c38:	6a 15                	push   $0x15
  803c3a:	e8 e4 fd ff ff       	call   803a23 <syscall>
  803c3f:	83 c4 18             	add    $0x18,%esp
}
  803c42:	c9                   	leave  
  803c43:	c3                   	ret    

00803c44 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803c44:	55                   	push   %ebp
  803c45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803c47:	8b 55 10             	mov    0x10(%ebp),%edx
  803c4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  803c4d:	6a 00                	push   $0x0
  803c4f:	6a 00                	push   $0x0
  803c51:	52                   	push   %edx
  803c52:	50                   	push   %eax
  803c53:	ff 75 08             	pushl  0x8(%ebp)
  803c56:	6a 16                	push   $0x16
  803c58:	e8 c6 fd ff ff       	call   803a23 <syscall>
  803c5d:	83 c4 18             	add    $0x18,%esp
}
  803c60:	c9                   	leave  
  803c61:	c3                   	ret    

00803c62 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803c62:	55                   	push   %ebp
  803c63:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803c65:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c68:	8b 45 08             	mov    0x8(%ebp),%eax
  803c6b:	6a 00                	push   $0x0
  803c6d:	6a 00                	push   $0x0
  803c6f:	6a 00                	push   $0x0
  803c71:	52                   	push   %edx
  803c72:	50                   	push   %eax
  803c73:	6a 17                	push   $0x17
  803c75:	e8 a9 fd ff ff       	call   803a23 <syscall>
  803c7a:	83 c4 18             	add    $0x18,%esp
}
  803c7d:	c9                   	leave  
  803c7e:	c3                   	ret    

00803c7f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803c7f:	55                   	push   %ebp
  803c80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803c82:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c85:	8b 45 08             	mov    0x8(%ebp),%eax
  803c88:	6a 00                	push   $0x0
  803c8a:	6a 00                	push   $0x0
  803c8c:	6a 00                	push   $0x0
  803c8e:	52                   	push   %edx
  803c8f:	50                   	push   %eax
  803c90:	6a 18                	push   $0x18
  803c92:	e8 8c fd ff ff       	call   803a23 <syscall>
  803c97:	83 c4 18             	add    $0x18,%esp
}
  803c9a:	c9                   	leave  
  803c9b:	c3                   	ret    

00803c9c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803c9c:	55                   	push   %ebp
  803c9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  803ca2:	6a 00                	push   $0x0
  803ca4:	ff 75 14             	pushl  0x14(%ebp)
  803ca7:	ff 75 10             	pushl  0x10(%ebp)
  803caa:	ff 75 0c             	pushl  0xc(%ebp)
  803cad:	50                   	push   %eax
  803cae:	6a 19                	push   $0x19
  803cb0:	e8 6e fd ff ff       	call   803a23 <syscall>
  803cb5:	83 c4 18             	add    $0x18,%esp
}
  803cb8:	c9                   	leave  
  803cb9:	c3                   	ret    

00803cba <sys_run_env>:

void sys_run_env(int32 envId)
{
  803cba:	55                   	push   %ebp
  803cbb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc0:	6a 00                	push   $0x0
  803cc2:	6a 00                	push   $0x0
  803cc4:	6a 00                	push   $0x0
  803cc6:	6a 00                	push   $0x0
  803cc8:	50                   	push   %eax
  803cc9:	6a 1a                	push   $0x1a
  803ccb:	e8 53 fd ff ff       	call   803a23 <syscall>
  803cd0:	83 c4 18             	add    $0x18,%esp
}
  803cd3:	90                   	nop
  803cd4:	c9                   	leave  
  803cd5:	c3                   	ret    

00803cd6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803cd6:	55                   	push   %ebp
  803cd7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  803cdc:	6a 00                	push   $0x0
  803cde:	6a 00                	push   $0x0
  803ce0:	6a 00                	push   $0x0
  803ce2:	6a 00                	push   $0x0
  803ce4:	50                   	push   %eax
  803ce5:	6a 1b                	push   $0x1b
  803ce7:	e8 37 fd ff ff       	call   803a23 <syscall>
  803cec:	83 c4 18             	add    $0x18,%esp
}
  803cef:	c9                   	leave  
  803cf0:	c3                   	ret    

00803cf1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803cf1:	55                   	push   %ebp
  803cf2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803cf4:	6a 00                	push   $0x0
  803cf6:	6a 00                	push   $0x0
  803cf8:	6a 00                	push   $0x0
  803cfa:	6a 00                	push   $0x0
  803cfc:	6a 00                	push   $0x0
  803cfe:	6a 05                	push   $0x5
  803d00:	e8 1e fd ff ff       	call   803a23 <syscall>
  803d05:	83 c4 18             	add    $0x18,%esp
}
  803d08:	c9                   	leave  
  803d09:	c3                   	ret    

00803d0a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803d0a:	55                   	push   %ebp
  803d0b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803d0d:	6a 00                	push   $0x0
  803d0f:	6a 00                	push   $0x0
  803d11:	6a 00                	push   $0x0
  803d13:	6a 00                	push   $0x0
  803d15:	6a 00                	push   $0x0
  803d17:	6a 06                	push   $0x6
  803d19:	e8 05 fd ff ff       	call   803a23 <syscall>
  803d1e:	83 c4 18             	add    $0x18,%esp
}
  803d21:	c9                   	leave  
  803d22:	c3                   	ret    

00803d23 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803d23:	55                   	push   %ebp
  803d24:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803d26:	6a 00                	push   $0x0
  803d28:	6a 00                	push   $0x0
  803d2a:	6a 00                	push   $0x0
  803d2c:	6a 00                	push   $0x0
  803d2e:	6a 00                	push   $0x0
  803d30:	6a 07                	push   $0x7
  803d32:	e8 ec fc ff ff       	call   803a23 <syscall>
  803d37:	83 c4 18             	add    $0x18,%esp
}
  803d3a:	c9                   	leave  
  803d3b:	c3                   	ret    

00803d3c <sys_exit_env>:


void sys_exit_env(void)
{
  803d3c:	55                   	push   %ebp
  803d3d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803d3f:	6a 00                	push   $0x0
  803d41:	6a 00                	push   $0x0
  803d43:	6a 00                	push   $0x0
  803d45:	6a 00                	push   $0x0
  803d47:	6a 00                	push   $0x0
  803d49:	6a 1c                	push   $0x1c
  803d4b:	e8 d3 fc ff ff       	call   803a23 <syscall>
  803d50:	83 c4 18             	add    $0x18,%esp
}
  803d53:	90                   	nop
  803d54:	c9                   	leave  
  803d55:	c3                   	ret    

00803d56 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803d56:	55                   	push   %ebp
  803d57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803d59:	6a 00                	push   $0x0
  803d5b:	6a 00                	push   $0x0
  803d5d:	ff 75 10             	pushl  0x10(%ebp)
  803d60:	ff 75 0c             	pushl  0xc(%ebp)
  803d63:	ff 75 08             	pushl  0x8(%ebp)
  803d66:	6a 13                	push   $0x13
  803d68:	e8 b6 fc ff ff       	call   803a23 <syscall>
  803d6d:	83 c4 18             	add    $0x18,%esp
	return ;
  803d70:	90                   	nop
}
  803d71:	c9                   	leave  
  803d72:	c3                   	ret    

00803d73 <sys_rcr2>:
uint32 sys_rcr2()
{
  803d73:	55                   	push   %ebp
  803d74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803d76:	6a 00                	push   $0x0
  803d78:	6a 00                	push   $0x0
  803d7a:	6a 00                	push   $0x0
  803d7c:	6a 00                	push   $0x0
  803d7e:	6a 00                	push   $0x0
  803d80:	6a 1e                	push   $0x1e
  803d82:	e8 9c fc ff ff       	call   803a23 <syscall>
  803d87:	83 c4 18             	add    $0x18,%esp
}
  803d8a:	c9                   	leave  
  803d8b:	c3                   	ret    

00803d8c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803d8c:	55                   	push   %ebp
  803d8d:	89 e5                	mov    %esp,%ebp
  803d8f:	83 ec 04             	sub    $0x4,%esp
  803d92:	8b 45 08             	mov    0x8(%ebp),%eax
  803d95:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803d98:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803d9c:	6a 00                	push   $0x0
  803d9e:	6a 00                	push   $0x0
  803da0:	6a 00                	push   $0x0
  803da2:	6a 00                	push   $0x0
  803da4:	50                   	push   %eax
  803da5:	6a 1f                	push   $0x1f
  803da7:	e8 77 fc ff ff       	call   803a23 <syscall>
  803dac:	83 c4 18             	add    $0x18,%esp
	return ;
  803daf:	90                   	nop
}
  803db0:	c9                   	leave  
  803db1:	c3                   	ret    

00803db2 <rsttst>:
void rsttst()
{
  803db2:	55                   	push   %ebp
  803db3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803db5:	6a 00                	push   $0x0
  803db7:	6a 00                	push   $0x0
  803db9:	6a 00                	push   $0x0
  803dbb:	6a 00                	push   $0x0
  803dbd:	6a 00                	push   $0x0
  803dbf:	6a 21                	push   $0x21
  803dc1:	e8 5d fc ff ff       	call   803a23 <syscall>
  803dc6:	83 c4 18             	add    $0x18,%esp
	return ;
  803dc9:	90                   	nop
}
  803dca:	c9                   	leave  
  803dcb:	c3                   	ret    

00803dcc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803dcc:	55                   	push   %ebp
  803dcd:	89 e5                	mov    %esp,%ebp
  803dcf:	83 ec 04             	sub    $0x4,%esp
  803dd2:	8b 45 14             	mov    0x14(%ebp),%eax
  803dd5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803dd8:	8b 55 18             	mov    0x18(%ebp),%edx
  803ddb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803ddf:	52                   	push   %edx
  803de0:	50                   	push   %eax
  803de1:	ff 75 10             	pushl  0x10(%ebp)
  803de4:	ff 75 0c             	pushl  0xc(%ebp)
  803de7:	ff 75 08             	pushl  0x8(%ebp)
  803dea:	6a 20                	push   $0x20
  803dec:	e8 32 fc ff ff       	call   803a23 <syscall>
  803df1:	83 c4 18             	add    $0x18,%esp
	return ;
  803df4:	90                   	nop
}
  803df5:	c9                   	leave  
  803df6:	c3                   	ret    

00803df7 <chktst>:
void chktst(uint32 n)
{
  803df7:	55                   	push   %ebp
  803df8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803dfa:	6a 00                	push   $0x0
  803dfc:	6a 00                	push   $0x0
  803dfe:	6a 00                	push   $0x0
  803e00:	6a 00                	push   $0x0
  803e02:	ff 75 08             	pushl  0x8(%ebp)
  803e05:	6a 22                	push   $0x22
  803e07:	e8 17 fc ff ff       	call   803a23 <syscall>
  803e0c:	83 c4 18             	add    $0x18,%esp
	return ;
  803e0f:	90                   	nop
}
  803e10:	c9                   	leave  
  803e11:	c3                   	ret    

00803e12 <inctst>:

void inctst()
{
  803e12:	55                   	push   %ebp
  803e13:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803e15:	6a 00                	push   $0x0
  803e17:	6a 00                	push   $0x0
  803e19:	6a 00                	push   $0x0
  803e1b:	6a 00                	push   $0x0
  803e1d:	6a 00                	push   $0x0
  803e1f:	6a 23                	push   $0x23
  803e21:	e8 fd fb ff ff       	call   803a23 <syscall>
  803e26:	83 c4 18             	add    $0x18,%esp
	return ;
  803e29:	90                   	nop
}
  803e2a:	c9                   	leave  
  803e2b:	c3                   	ret    

00803e2c <gettst>:
uint32 gettst()
{
  803e2c:	55                   	push   %ebp
  803e2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803e2f:	6a 00                	push   $0x0
  803e31:	6a 00                	push   $0x0
  803e33:	6a 00                	push   $0x0
  803e35:	6a 00                	push   $0x0
  803e37:	6a 00                	push   $0x0
  803e39:	6a 24                	push   $0x24
  803e3b:	e8 e3 fb ff ff       	call   803a23 <syscall>
  803e40:	83 c4 18             	add    $0x18,%esp
}
  803e43:	c9                   	leave  
  803e44:	c3                   	ret    

00803e45 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803e45:	55                   	push   %ebp
  803e46:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803e48:	6a 00                	push   $0x0
  803e4a:	6a 00                	push   $0x0
  803e4c:	6a 00                	push   $0x0
  803e4e:	6a 00                	push   $0x0
  803e50:	6a 00                	push   $0x0
  803e52:	6a 25                	push   $0x25
  803e54:	e8 ca fb ff ff       	call   803a23 <syscall>
  803e59:	83 c4 18             	add    $0x18,%esp
  803e5c:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  803e61:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  803e66:	c9                   	leave  
  803e67:	c3                   	ret    

00803e68 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803e68:	55                   	push   %ebp
  803e69:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  803e6e:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803e73:	6a 00                	push   $0x0
  803e75:	6a 00                	push   $0x0
  803e77:	6a 00                	push   $0x0
  803e79:	6a 00                	push   $0x0
  803e7b:	ff 75 08             	pushl  0x8(%ebp)
  803e7e:	6a 26                	push   $0x26
  803e80:	e8 9e fb ff ff       	call   803a23 <syscall>
  803e85:	83 c4 18             	add    $0x18,%esp
	return ;
  803e88:	90                   	nop
}
  803e89:	c9                   	leave  
  803e8a:	c3                   	ret    

00803e8b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803e8b:	55                   	push   %ebp
  803e8c:	89 e5                	mov    %esp,%ebp
  803e8e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803e8f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803e92:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803e95:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e98:	8b 45 08             	mov    0x8(%ebp),%eax
  803e9b:	6a 00                	push   $0x0
  803e9d:	53                   	push   %ebx
  803e9e:	51                   	push   %ecx
  803e9f:	52                   	push   %edx
  803ea0:	50                   	push   %eax
  803ea1:	6a 27                	push   $0x27
  803ea3:	e8 7b fb ff ff       	call   803a23 <syscall>
  803ea8:	83 c4 18             	add    $0x18,%esp
}
  803eab:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803eae:	c9                   	leave  
  803eaf:	c3                   	ret    

00803eb0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803eb0:	55                   	push   %ebp
  803eb1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803eb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  803eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  803eb9:	6a 00                	push   $0x0
  803ebb:	6a 00                	push   $0x0
  803ebd:	6a 00                	push   $0x0
  803ebf:	52                   	push   %edx
  803ec0:	50                   	push   %eax
  803ec1:	6a 28                	push   $0x28
  803ec3:	e8 5b fb ff ff       	call   803a23 <syscall>
  803ec8:	83 c4 18             	add    $0x18,%esp
}
  803ecb:	c9                   	leave  
  803ecc:	c3                   	ret    

00803ecd <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803ecd:	55                   	push   %ebp
  803ece:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803ed0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803ed3:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  803ed9:	6a 00                	push   $0x0
  803edb:	51                   	push   %ecx
  803edc:	ff 75 10             	pushl  0x10(%ebp)
  803edf:	52                   	push   %edx
  803ee0:	50                   	push   %eax
  803ee1:	6a 29                	push   $0x29
  803ee3:	e8 3b fb ff ff       	call   803a23 <syscall>
  803ee8:	83 c4 18             	add    $0x18,%esp
}
  803eeb:	c9                   	leave  
  803eec:	c3                   	ret    

00803eed <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803eed:	55                   	push   %ebp
  803eee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803ef0:	6a 00                	push   $0x0
  803ef2:	6a 00                	push   $0x0
  803ef4:	ff 75 10             	pushl  0x10(%ebp)
  803ef7:	ff 75 0c             	pushl  0xc(%ebp)
  803efa:	ff 75 08             	pushl  0x8(%ebp)
  803efd:	6a 12                	push   $0x12
  803eff:	e8 1f fb ff ff       	call   803a23 <syscall>
  803f04:	83 c4 18             	add    $0x18,%esp
	return ;
  803f07:	90                   	nop
}
  803f08:	c9                   	leave  
  803f09:	c3                   	ret    

00803f0a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803f0a:	55                   	push   %ebp
  803f0b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803f0d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803f10:	8b 45 08             	mov    0x8(%ebp),%eax
  803f13:	6a 00                	push   $0x0
  803f15:	6a 00                	push   $0x0
  803f17:	6a 00                	push   $0x0
  803f19:	52                   	push   %edx
  803f1a:	50                   	push   %eax
  803f1b:	6a 2a                	push   $0x2a
  803f1d:	e8 01 fb ff ff       	call   803a23 <syscall>
  803f22:	83 c4 18             	add    $0x18,%esp
	return;
  803f25:	90                   	nop
}
  803f26:	c9                   	leave  
  803f27:	c3                   	ret    

00803f28 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803f28:	55                   	push   %ebp
  803f29:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803f2b:	6a 00                	push   $0x0
  803f2d:	6a 00                	push   $0x0
  803f2f:	6a 00                	push   $0x0
  803f31:	6a 00                	push   $0x0
  803f33:	6a 00                	push   $0x0
  803f35:	6a 2b                	push   $0x2b
  803f37:	e8 e7 fa ff ff       	call   803a23 <syscall>
  803f3c:	83 c4 18             	add    $0x18,%esp
}
  803f3f:	c9                   	leave  
  803f40:	c3                   	ret    

00803f41 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803f41:	55                   	push   %ebp
  803f42:	89 e5                	mov    %esp,%ebp
  803f44:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803f47:	83 ec 04             	sub    $0x4,%esp
  803f4a:	68 28 61 80 00       	push   $0x806128
  803f4f:	68 0a 01 00 00       	push   $0x10a
  803f54:	68 38 61 80 00       	push   $0x806138
  803f59:	e8 88 e0 ff ff       	call   801fe6 <_panic>

00803f5e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803f5e:	55                   	push   %ebp
  803f5f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803f61:	6a 00                	push   $0x0
  803f63:	6a 00                	push   $0x0
  803f65:	6a 00                	push   $0x0
  803f67:	ff 75 0c             	pushl  0xc(%ebp)
  803f6a:	ff 75 08             	pushl  0x8(%ebp)
  803f6d:	6a 33                	push   $0x33
  803f6f:	e8 af fa ff ff       	call   803a23 <syscall>
  803f74:	83 c4 18             	add    $0x18,%esp
	return;
  803f77:	90                   	nop
}
  803f78:	c9                   	leave  
  803f79:	c3                   	ret    

00803f7a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803f7a:	55                   	push   %ebp
  803f7b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803f7d:	6a 00                	push   $0x0
  803f7f:	6a 00                	push   $0x0
  803f81:	6a 00                	push   $0x0
  803f83:	ff 75 0c             	pushl  0xc(%ebp)
  803f86:	ff 75 08             	pushl  0x8(%ebp)
  803f89:	6a 34                	push   $0x34
  803f8b:	e8 93 fa ff ff       	call   803a23 <syscall>
  803f90:	83 c4 18             	add    $0x18,%esp
	return ;
  803f93:	90                   	nop
}
  803f94:	c9                   	leave  
  803f95:	c3                   	ret    

00803f96 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803f96:	55                   	push   %ebp
  803f97:	89 e5                	mov    %esp,%ebp
  803f99:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803f9c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803fa3:	eb 36                	jmp    803fdb <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803fa5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803fa8:	c1 e0 04             	shl    $0x4,%eax
  803fab:	05 60 72 94 00       	add    $0x947260,%eax
  803fb0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803fb6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803fb9:	c1 e0 04             	shl    $0x4,%eax
  803fbc:	05 64 72 94 00       	add    $0x947264,%eax
  803fc1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803fc7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803fca:	c1 e0 04             	shl    $0x4,%eax
  803fcd:	05 6c 72 94 00       	add    $0x94726c,%eax
  803fd2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803fd8:	ff 45 fc             	incl   -0x4(%ebp)
  803fdb:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803fdf:	7e c4                	jle    803fa5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803fe1:	90                   	nop
  803fe2:	c9                   	leave  
  803fe3:	c3                   	ret    

00803fe4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803fe4:	55                   	push   %ebp
  803fe5:	89 e5                	mov    %esp,%ebp
  803fe7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803fea:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803ff1:	eb 24                	jmp    804017 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803ff3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ff6:	c1 e0 04             	shl    $0x4,%eax
  803ff9:	05 6c 72 94 00       	add    $0x94726c,%eax
  803ffe:	8b 00                	mov    (%eax),%eax
  804000:	83 ec 04             	sub    $0x4,%esp
  804003:	50                   	push   %eax
  804004:	ff 75 f4             	pushl  -0xc(%ebp)
  804007:	68 48 61 80 00       	push   $0x806148
  80400c:	e8 a3 e2 ff ff       	call   8022b4 <cprintf>
  804011:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  804014:	ff 45 f4             	incl   -0xc(%ebp)
  804017:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80401b:	7e d6                	jle    803ff3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80401d:	90                   	nop
  80401e:	c9                   	leave  
  80401f:	c3                   	ret    

00804020 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  804020:	55                   	push   %ebp
  804021:	89 e5                	mov    %esp,%ebp
  804023:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  804026:	8b 45 08             	mov    0x8(%ebp),%eax
  804029:	83 e8 0a             	sub    $0xa,%eax
  80402c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80402f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804032:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  804035:	8b 45 f8             	mov    -0x8(%ebp),%eax
  804038:	8a 00                	mov    (%eax),%al
  80403a:	0f b6 c0             	movzbl %al,%eax
  80403d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  804040:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804043:	ba 01 00 00 00       	mov    $0x1,%edx
  804048:	88 c1                	mov    %al,%cl
  80404a:	d3 e2                	shl    %cl,%edx
  80404c:	89 d0                	mov    %edx,%eax

}
  80404e:	c9                   	leave  
  80404f:	c3                   	ret    

00804050 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  804050:	55                   	push   %ebp
  804051:	89 e5                	mov    %esp,%ebp
  804053:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  804056:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80405a:	75 0a                	jne    804066 <alloc_block+0x16>
  80405c:	b8 00 00 00 00       	mov    $0x0,%eax
  804061:	e9 9e 04 00 00       	jmp    804504 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  804066:	8b 45 08             	mov    0x8(%ebp),%eax
  804069:	83 c0 0a             	add    $0xa,%eax
  80406c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80406f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  804076:	eb 1e                	jmp    804096 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  804078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80407b:	ba 01 00 00 00       	mov    $0x1,%edx
  804080:	88 c1                	mov    %al,%cl
  804082:	d3 e2                	shl    %cl,%edx
  804084:	89 d0                	mov    %edx,%eax
  804086:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  804089:	72 08                	jb     804093 <alloc_block+0x43>
			level=i;
  80408b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80408e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  804091:	eb 09                	jmp    80409c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  804093:	ff 45 f0             	incl   -0x10(%ebp)
  804096:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80409a:	7e dc                	jle    804078 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80409c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8040a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040a6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8040a9:	eb 23                	jmp    8040ce <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8040ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ae:	c1 e0 04             	shl    $0x4,%eax
  8040b1:	05 6c 72 94 00       	add    $0x94726c,%eax
  8040b6:	8b 00                	mov    (%eax),%eax
  8040b8:	85 c0                	test   %eax,%eax
  8040ba:	74 0f                	je     8040cb <alloc_block+0x7b>
			found = 1;
  8040bc:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8040c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8040c9:	eb 09                	jmp    8040d4 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8040cb:	ff 45 e4             	incl   -0x1c(%ebp)
  8040ce:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8040d2:	7e d7                	jle    8040ab <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8040d4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8040d8:	0f 85 4e 03 00 00    	jne    80442c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8040de:	e8 46 f2 ff ff       	call   803329 <create_buddy_space>
  8040e3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8040e6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8040ea:	75 0a                	jne    8040f6 <alloc_block+0xa6>
  8040ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8040f1:	e9 0e 04 00 00       	jmp    804504 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8040f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8040f9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8040fc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8040ff:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804102:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804105:	05 00 08 00 00       	add    $0x800,%eax
  80410a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80410d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804110:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  804113:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804116:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80411a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80411d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804120:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804123:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  804127:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80412a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80412d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804131:	75 14                	jne    804147 <alloc_block+0xf7>
  804133:	83 ec 04             	sub    $0x4,%esp
  804136:	68 58 61 80 00       	push   $0x806158
  80413b:	6a 5a                	push   $0x5a
  80413d:	68 7b 61 80 00       	push   $0x80617b
  804142:	e8 9f de ff ff       	call   801fe6 <_panic>
  804147:	8b 15 10 73 94 00    	mov    0x947310,%edx
  80414d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804150:	89 50 02             	mov    %edx,0x2(%eax)
  804153:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804156:	8b 40 02             	mov    0x2(%eax),%eax
  804159:	85 c0                	test   %eax,%eax
  80415b:	74 0d                	je     80416a <alloc_block+0x11a>
  80415d:	a1 10 73 94 00       	mov    0x947310,%eax
  804162:	8b 55 cc             	mov    -0x34(%ebp),%edx
  804165:	89 50 06             	mov    %edx,0x6(%eax)
  804168:	eb 08                	jmp    804172 <alloc_block+0x122>
  80416a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80416d:	a3 14 73 94 00       	mov    %eax,0x947314
  804172:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804175:	a3 10 73 94 00       	mov    %eax,0x947310
  80417a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80417d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804184:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804189:	40                   	inc    %eax
  80418a:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80418f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804193:	75 14                	jne    8041a9 <alloc_block+0x159>
  804195:	83 ec 04             	sub    $0x4,%esp
  804198:	68 58 61 80 00       	push   $0x806158
  80419d:	6a 5b                	push   $0x5b
  80419f:	68 7b 61 80 00       	push   $0x80617b
  8041a4:	e8 3d de ff ff       	call   801fe6 <_panic>
  8041a9:	8b 15 10 73 94 00    	mov    0x947310,%edx
  8041af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041b2:	89 50 02             	mov    %edx,0x2(%eax)
  8041b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041b8:	8b 40 02             	mov    0x2(%eax),%eax
  8041bb:	85 c0                	test   %eax,%eax
  8041bd:	74 0d                	je     8041cc <alloc_block+0x17c>
  8041bf:	a1 10 73 94 00       	mov    0x947310,%eax
  8041c4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8041c7:	89 50 06             	mov    %edx,0x6(%eax)
  8041ca:	eb 08                	jmp    8041d4 <alloc_block+0x184>
  8041cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041cf:	a3 14 73 94 00       	mov    %eax,0x947314
  8041d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041d7:	a3 10 73 94 00       	mov    %eax,0x947310
  8041dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041df:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041e6:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8041eb:	40                   	inc    %eax
  8041ec:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  8041f1:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8041f8:	e9 2f 02 00 00       	jmp    80442c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8041fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804200:	c1 e0 04             	shl    $0x4,%eax
  804203:	05 60 72 94 00       	add    $0x947260,%eax
  804208:	8b 00                	mov    (%eax),%eax
  80420a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80420d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804211:	75 14                	jne    804227 <alloc_block+0x1d7>
  804213:	83 ec 04             	sub    $0x4,%esp
  804216:	68 93 61 80 00       	push   $0x806193
  80421b:	6a 62                	push   $0x62
  80421d:	68 7b 61 80 00       	push   $0x80617b
  804222:	e8 bf dd ff ff       	call   801fe6 <_panic>
  804227:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80422a:	8b 40 02             	mov    0x2(%eax),%eax
  80422d:	85 c0                	test   %eax,%eax
  80422f:	74 11                	je     804242 <alloc_block+0x1f2>
  804231:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804234:	8b 40 02             	mov    0x2(%eax),%eax
  804237:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80423a:	8b 52 06             	mov    0x6(%edx),%edx
  80423d:	89 50 06             	mov    %edx,0x6(%eax)
  804240:	eb 14                	jmp    804256 <alloc_block+0x206>
  804242:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804245:	8b 40 06             	mov    0x6(%eax),%eax
  804248:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80424b:	c1 e2 04             	shl    $0x4,%edx
  80424e:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804254:	89 02                	mov    %eax,(%edx)
  804256:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804259:	8b 40 06             	mov    0x6(%eax),%eax
  80425c:	85 c0                	test   %eax,%eax
  80425e:	74 11                	je     804271 <alloc_block+0x221>
  804260:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804263:	8b 40 06             	mov    0x6(%eax),%eax
  804266:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804269:	8b 52 02             	mov    0x2(%edx),%edx
  80426c:	89 50 02             	mov    %edx,0x2(%eax)
  80426f:	eb 14                	jmp    804285 <alloc_block+0x235>
  804271:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804274:	8b 40 02             	mov    0x2(%eax),%eax
  804277:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80427a:	c1 e2 04             	shl    $0x4,%edx
  80427d:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804283:	89 02                	mov    %eax,(%edx)
  804285:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804288:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80428f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804292:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804299:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80429c:	c1 e0 04             	shl    $0x4,%eax
  80429f:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042a4:	8b 00                	mov    (%eax),%eax
  8042a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8042a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042ac:	c1 e0 04             	shl    $0x4,%eax
  8042af:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042b4:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8042b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042b9:	48                   	dec    %eax
  8042ba:	ba 01 00 00 00       	mov    $0x1,%edx
  8042bf:	88 c1                	mov    %al,%cl
  8042c1:	d3 e2                	shl    %cl,%edx
  8042c3:	89 d0                	mov    %edx,%eax
  8042c5:	89 c2                	mov    %eax,%edx
  8042c7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042ca:	31 d0                	xor    %edx,%eax
  8042cc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8042cf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8042d2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8042d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8042db:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042de:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8042e0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042e3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8042e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042ea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8042ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042f1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8042f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042f7:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8042f9:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8042fd:	75 14                	jne    804313 <alloc_block+0x2c3>
  8042ff:	83 ec 04             	sub    $0x4,%esp
  804302:	68 58 61 80 00       	push   $0x806158
  804307:	6a 69                	push   $0x69
  804309:	68 7b 61 80 00       	push   $0x80617b
  80430e:	e8 d3 dc ff ff       	call   801fe6 <_panic>
  804313:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804316:	48                   	dec    %eax
  804317:	c1 e0 04             	shl    $0x4,%eax
  80431a:	05 60 72 94 00       	add    $0x947260,%eax
  80431f:	8b 10                	mov    (%eax),%edx
  804321:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804324:	89 50 02             	mov    %edx,0x2(%eax)
  804327:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80432a:	8b 40 02             	mov    0x2(%eax),%eax
  80432d:	85 c0                	test   %eax,%eax
  80432f:	74 16                	je     804347 <alloc_block+0x2f7>
  804331:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804334:	48                   	dec    %eax
  804335:	c1 e0 04             	shl    $0x4,%eax
  804338:	05 60 72 94 00       	add    $0x947260,%eax
  80433d:	8b 00                	mov    (%eax),%eax
  80433f:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804342:	89 50 06             	mov    %edx,0x6(%eax)
  804345:	eb 12                	jmp    804359 <alloc_block+0x309>
  804347:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80434a:	48                   	dec    %eax
  80434b:	c1 e0 04             	shl    $0x4,%eax
  80434e:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804354:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804357:	89 02                	mov    %eax,(%edx)
  804359:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80435c:	48                   	dec    %eax
  80435d:	c1 e0 04             	shl    $0x4,%eax
  804360:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804366:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804369:	89 02                	mov    %eax,(%edx)
  80436b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80436e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804375:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804378:	48                   	dec    %eax
  804379:	89 c2                	mov    %eax,%edx
  80437b:	c1 e2 04             	shl    $0x4,%edx
  80437e:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804384:	8b 12                	mov    (%edx),%edx
  804386:	42                   	inc    %edx
  804387:	c1 e0 04             	shl    $0x4,%eax
  80438a:	05 6c 72 94 00       	add    $0x94726c,%eax
  80438f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804391:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804395:	75 14                	jne    8043ab <alloc_block+0x35b>
  804397:	83 ec 04             	sub    $0x4,%esp
  80439a:	68 58 61 80 00       	push   $0x806158
  80439f:	6a 6a                	push   $0x6a
  8043a1:	68 7b 61 80 00       	push   $0x80617b
  8043a6:	e8 3b dc ff ff       	call   801fe6 <_panic>
  8043ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043ae:	48                   	dec    %eax
  8043af:	c1 e0 04             	shl    $0x4,%eax
  8043b2:	05 60 72 94 00       	add    $0x947260,%eax
  8043b7:	8b 10                	mov    (%eax),%edx
  8043b9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043bc:	89 50 02             	mov    %edx,0x2(%eax)
  8043bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043c2:	8b 40 02             	mov    0x2(%eax),%eax
  8043c5:	85 c0                	test   %eax,%eax
  8043c7:	74 16                	je     8043df <alloc_block+0x38f>
  8043c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043cc:	48                   	dec    %eax
  8043cd:	c1 e0 04             	shl    $0x4,%eax
  8043d0:	05 60 72 94 00       	add    $0x947260,%eax
  8043d5:	8b 00                	mov    (%eax),%eax
  8043d7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8043da:	89 50 06             	mov    %edx,0x6(%eax)
  8043dd:	eb 12                	jmp    8043f1 <alloc_block+0x3a1>
  8043df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043e2:	48                   	dec    %eax
  8043e3:	c1 e0 04             	shl    $0x4,%eax
  8043e6:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8043ec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043ef:	89 02                	mov    %eax,(%edx)
  8043f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043f4:	48                   	dec    %eax
  8043f5:	c1 e0 04             	shl    $0x4,%eax
  8043f8:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8043fe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804401:	89 02                	mov    %eax,(%edx)
  804403:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804406:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80440d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804410:	48                   	dec    %eax
  804411:	89 c2                	mov    %eax,%edx
  804413:	c1 e2 04             	shl    $0x4,%edx
  804416:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80441c:	8b 12                	mov    (%edx),%edx
  80441e:	42                   	inc    %edx
  80441f:	c1 e0 04             	shl    $0x4,%eax
  804422:	05 6c 72 94 00       	add    $0x94726c,%eax
  804427:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804429:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80442c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80442f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804432:	0f 87 c5 fd ff ff    	ja     8041fd <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804438:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80443b:	c1 e0 04             	shl    $0x4,%eax
  80443e:	05 60 72 94 00       	add    $0x947260,%eax
  804443:	8b 00                	mov    (%eax),%eax
  804445:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804448:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80444c:	75 14                	jne    804462 <alloc_block+0x412>
  80444e:	83 ec 04             	sub    $0x4,%esp
  804451:	68 93 61 80 00       	push   $0x806193
  804456:	6a 6e                	push   $0x6e
  804458:	68 7b 61 80 00       	push   $0x80617b
  80445d:	e8 84 db ff ff       	call   801fe6 <_panic>
  804462:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804465:	8b 40 02             	mov    0x2(%eax),%eax
  804468:	85 c0                	test   %eax,%eax
  80446a:	74 11                	je     80447d <alloc_block+0x42d>
  80446c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80446f:	8b 40 02             	mov    0x2(%eax),%eax
  804472:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804475:	8b 52 06             	mov    0x6(%edx),%edx
  804478:	89 50 06             	mov    %edx,0x6(%eax)
  80447b:	eb 14                	jmp    804491 <alloc_block+0x441>
  80447d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804480:	8b 40 06             	mov    0x6(%eax),%eax
  804483:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804486:	c1 e2 04             	shl    $0x4,%edx
  804489:	81 c2 64 72 94 00    	add    $0x947264,%edx
  80448f:	89 02                	mov    %eax,(%edx)
  804491:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804494:	8b 40 06             	mov    0x6(%eax),%eax
  804497:	85 c0                	test   %eax,%eax
  804499:	74 11                	je     8044ac <alloc_block+0x45c>
  80449b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80449e:	8b 40 06             	mov    0x6(%eax),%eax
  8044a1:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8044a4:	8b 52 02             	mov    0x2(%edx),%edx
  8044a7:	89 50 02             	mov    %edx,0x2(%eax)
  8044aa:	eb 14                	jmp    8044c0 <alloc_block+0x470>
  8044ac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044af:	8b 40 02             	mov    0x2(%eax),%eax
  8044b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8044b5:	c1 e2 04             	shl    $0x4,%edx
  8044b8:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8044be:	89 02                	mov    %eax,(%edx)
  8044c0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044c3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8044ca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8044d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044d7:	c1 e0 04             	shl    $0x4,%eax
  8044da:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044df:	8b 00                	mov    (%eax),%eax
  8044e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044e7:	c1 e0 04             	shl    $0x4,%eax
  8044ea:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044ef:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8044f1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044f4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8044f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044fb:	83 c0 0a             	add    $0xa,%eax
  8044fe:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804501:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804504:	c9                   	leave  
  804505:	c3                   	ret    

00804506 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804506:	55                   	push   %ebp
  804507:	89 e5                	mov    %esp,%ebp
  804509:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80450c:	8b 45 08             	mov    0x8(%ebp),%eax
  80450f:	83 e8 0a             	sub    $0xa,%eax
  804512:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804515:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804518:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80451b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80451e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804522:	e9 1a 01 00 00       	jmp    804641 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804527:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80452a:	83 c0 0a             	add    $0xa,%eax
  80452d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804530:	ff 75 ec             	pushl  -0x14(%ebp)
  804533:	e8 e8 fa ff ff       	call   804020 <get_block_size>
  804538:	83 c4 04             	add    $0x4,%esp
  80453b:	33 45 f4             	xor    -0xc(%ebp),%eax
  80453e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804541:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804544:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804547:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80454a:	8a 40 01             	mov    0x1(%eax),%al
  80454d:	3c 01                	cmp    $0x1,%al
  80454f:	0f 85 f9 00 00 00    	jne    80464e <free_block+0x148>
  804555:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804558:	8a 10                	mov    (%eax),%dl
  80455a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80455d:	8a 00                	mov    (%eax),%al
  80455f:	38 c2                	cmp    %al,%dl
  804561:	0f 85 e7 00 00 00    	jne    80464e <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804567:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80456a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80456d:	73 06                	jae    804575 <free_block+0x6f>
  80456f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804572:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804575:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804579:	75 17                	jne    804592 <free_block+0x8c>
  80457b:	83 ec 04             	sub    $0x4,%esp
  80457e:	68 93 61 80 00       	push   $0x806193
  804583:	68 83 00 00 00       	push   $0x83
  804588:	68 7b 61 80 00       	push   $0x80617b
  80458d:	e8 54 da ff ff       	call   801fe6 <_panic>
  804592:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804595:	8b 40 02             	mov    0x2(%eax),%eax
  804598:	85 c0                	test   %eax,%eax
  80459a:	74 11                	je     8045ad <free_block+0xa7>
  80459c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80459f:	8b 40 02             	mov    0x2(%eax),%eax
  8045a2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8045a5:	8b 52 06             	mov    0x6(%edx),%edx
  8045a8:	89 50 06             	mov    %edx,0x6(%eax)
  8045ab:	eb 19                	jmp    8045c6 <free_block+0xc0>
  8045ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045b0:	8a 00                	mov    (%eax),%al
  8045b2:	0f b6 d0             	movzbl %al,%edx
  8045b5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045b8:	8b 40 06             	mov    0x6(%eax),%eax
  8045bb:	c1 e2 04             	shl    $0x4,%edx
  8045be:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8045c4:	89 02                	mov    %eax,(%edx)
  8045c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045c9:	8b 40 06             	mov    0x6(%eax),%eax
  8045cc:	85 c0                	test   %eax,%eax
  8045ce:	74 11                	je     8045e1 <free_block+0xdb>
  8045d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045d3:	8b 40 06             	mov    0x6(%eax),%eax
  8045d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8045d9:	8b 52 02             	mov    0x2(%edx),%edx
  8045dc:	89 50 02             	mov    %edx,0x2(%eax)
  8045df:	eb 19                	jmp    8045fa <free_block+0xf4>
  8045e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045e4:	8a 00                	mov    (%eax),%al
  8045e6:	0f b6 d0             	movzbl %al,%edx
  8045e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045ec:	8b 40 02             	mov    0x2(%eax),%eax
  8045ef:	c1 e2 04             	shl    $0x4,%edx
  8045f2:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8045f8:	89 02                	mov    %eax,(%edx)
  8045fa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045fd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804604:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804607:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80460e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804611:	8a 00                	mov    (%eax),%al
  804613:	0f b6 c0             	movzbl %al,%eax
  804616:	89 c2                	mov    %eax,%edx
  804618:	c1 e2 04             	shl    $0x4,%edx
  80461b:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804621:	8b 12                	mov    (%edx),%edx
  804623:	4a                   	dec    %edx
  804624:	c1 e0 04             	shl    $0x4,%eax
  804627:	05 6c 72 94 00       	add    $0x94726c,%eax
  80462c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80462e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804631:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804634:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804637:	8a 00                	mov    (%eax),%al
  804639:	8d 50 01             	lea    0x1(%eax),%edx
  80463c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80463f:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804641:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804644:	8a 00                	mov    (%eax),%al
  804646:	3c 0b                	cmp    $0xb,%al
  804648:	0f 86 d9 fe ff ff    	jbe    804527 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80464e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804651:	8a 00                	mov    (%eax),%al
  804653:	3c 0b                	cmp    $0xb,%al
  804655:	76 1c                	jbe    804673 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804657:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80465a:	83 c0 0a             	add    $0xa,%eax
  80465d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804660:	83 ec 0c             	sub    $0xc,%esp
  804663:	ff 75 e0             	pushl  -0x20(%ebp)
  804666:	e8 08 ed ff ff       	call   803373 <delete_buddy_space>
  80466b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80466e:	e9 af 00 00 00       	jmp    804722 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804673:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804677:	75 17                	jne    804690 <free_block+0x18a>
  804679:	83 ec 04             	sub    $0x4,%esp
  80467c:	68 58 61 80 00       	push   $0x806158
  804681:	68 8d 00 00 00       	push   $0x8d
  804686:	68 7b 61 80 00       	push   $0x80617b
  80468b:	e8 56 d9 ff ff       	call   801fe6 <_panic>
  804690:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804693:	8a 00                	mov    (%eax),%al
  804695:	0f b6 c0             	movzbl %al,%eax
  804698:	c1 e0 04             	shl    $0x4,%eax
  80469b:	05 60 72 94 00       	add    $0x947260,%eax
  8046a0:	8b 10                	mov    (%eax),%edx
  8046a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046a5:	89 50 02             	mov    %edx,0x2(%eax)
  8046a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046ab:	8b 40 02             	mov    0x2(%eax),%eax
  8046ae:	85 c0                	test   %eax,%eax
  8046b0:	74 1a                	je     8046cc <free_block+0x1c6>
  8046b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046b5:	8a 00                	mov    (%eax),%al
  8046b7:	0f b6 c0             	movzbl %al,%eax
  8046ba:	c1 e0 04             	shl    $0x4,%eax
  8046bd:	05 60 72 94 00       	add    $0x947260,%eax
  8046c2:	8b 00                	mov    (%eax),%eax
  8046c4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8046c7:	89 50 06             	mov    %edx,0x6(%eax)
  8046ca:	eb 16                	jmp    8046e2 <free_block+0x1dc>
  8046cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046cf:	8a 00                	mov    (%eax),%al
  8046d1:	0f b6 c0             	movzbl %al,%eax
  8046d4:	c1 e0 04             	shl    $0x4,%eax
  8046d7:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8046dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046e0:	89 02                	mov    %eax,(%edx)
  8046e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046e5:	8a 00                	mov    (%eax),%al
  8046e7:	0f b6 c0             	movzbl %al,%eax
  8046ea:	c1 e0 04             	shl    $0x4,%eax
  8046ed:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8046f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046f6:	89 02                	mov    %eax,(%edx)
  8046f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046fb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804702:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804705:	8a 00                	mov    (%eax),%al
  804707:	0f b6 c0             	movzbl %al,%eax
  80470a:	89 c2                	mov    %eax,%edx
  80470c:	c1 e2 04             	shl    $0x4,%edx
  80470f:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804715:	8b 12                	mov    (%edx),%edx
  804717:	42                   	inc    %edx
  804718:	c1 e0 04             	shl    $0x4,%eax
  80471b:	05 6c 72 94 00       	add    $0x94726c,%eax
  804720:	89 10                	mov    %edx,(%eax)
}
  804722:	90                   	nop
  804723:	c9                   	leave  
  804724:	c3                   	ret    

00804725 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804725:	55                   	push   %ebp
  804726:	89 e5                	mov    %esp,%ebp
  804728:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80472b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80472f:	75 13                	jne    804744 <realloc_block+0x1f>
  804731:	83 ec 0c             	sub    $0xc,%esp
  804734:	ff 75 0c             	pushl  0xc(%ebp)
  804737:	e8 14 f9 ff ff       	call   804050 <alloc_block>
  80473c:	83 c4 10             	add    $0x10,%esp
  80473f:	e9 a7 03 00 00       	jmp    804aeb <realloc_block+0x3c6>
	if(newSize==0){
  804744:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804748:	75 18                	jne    804762 <realloc_block+0x3d>
		free_block(va);
  80474a:	83 ec 0c             	sub    $0xc,%esp
  80474d:	ff 75 08             	pushl  0x8(%ebp)
  804750:	e8 b1 fd ff ff       	call   804506 <free_block>
  804755:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804758:	b8 00 00 00 00       	mov    $0x0,%eax
  80475d:	e9 89 03 00 00       	jmp    804aeb <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  804762:	8b 45 08             	mov    0x8(%ebp),%eax
  804765:	83 e8 0a             	sub    $0xa,%eax
  804768:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80476b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80476e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  804771:	8b 45 0c             	mov    0xc(%ebp),%eax
  804774:	83 c0 0a             	add    $0xa,%eax
  804777:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80477a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  804781:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  804788:	eb 1e                	jmp    8047a8 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80478a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80478d:	ba 01 00 00 00       	mov    $0x1,%edx
  804792:	88 c1                	mov    %al,%cl
  804794:	d3 e2                	shl    %cl,%edx
  804796:	89 d0                	mov    %edx,%eax
  804798:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80479b:	72 08                	jb     8047a5 <realloc_block+0x80>
			needed_level=i;
  80479d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8047a3:	eb 09                	jmp    8047ae <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8047a5:	ff 45 f0             	incl   -0x10(%ebp)
  8047a8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8047ac:	7e dc                	jle    80478a <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8047ae:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8047b2:	75 0a                	jne    8047be <realloc_block+0x99>
  8047b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8047b9:	e9 2d 03 00 00       	jmp    804aeb <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8047be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047c1:	8a 00                	mov    (%eax),%al
  8047c3:	0f b6 c0             	movzbl %al,%eax
  8047c6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8047c9:	0f 8c 0b 01 00 00    	jl     8048da <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8047cf:	e9 ed 00 00 00       	jmp    8048c1 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8047d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047d7:	8a 00                	mov    (%eax),%al
  8047d9:	0f b6 c0             	movzbl %al,%eax
  8047dc:	48                   	dec    %eax
  8047dd:	ba 01 00 00 00       	mov    $0x1,%edx
  8047e2:	88 c1                	mov    %al,%cl
  8047e4:	d3 e2                	shl    %cl,%edx
  8047e6:	89 d0                	mov    %edx,%eax
  8047e8:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8047eb:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8047ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8047f1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8047f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047f7:	8a 00                	mov    (%eax),%al
  8047f9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8047fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047ff:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  804801:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804804:	8a 10                	mov    (%eax),%dl
  804806:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804809:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80480b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80480e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  804812:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804816:	75 17                	jne    80482f <realloc_block+0x10a>
  804818:	83 ec 04             	sub    $0x4,%esp
  80481b:	68 58 61 80 00       	push   $0x806158
  804820:	68 b4 00 00 00       	push   $0xb4
  804825:	68 7b 61 80 00       	push   $0x80617b
  80482a:	e8 b7 d7 ff ff       	call   801fe6 <_panic>
  80482f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804832:	8a 00                	mov    (%eax),%al
  804834:	0f b6 c0             	movzbl %al,%eax
  804837:	c1 e0 04             	shl    $0x4,%eax
  80483a:	05 60 72 94 00       	add    $0x947260,%eax
  80483f:	8b 10                	mov    (%eax),%edx
  804841:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804844:	89 50 02             	mov    %edx,0x2(%eax)
  804847:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80484a:	8b 40 02             	mov    0x2(%eax),%eax
  80484d:	85 c0                	test   %eax,%eax
  80484f:	74 1a                	je     80486b <realloc_block+0x146>
  804851:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804854:	8a 00                	mov    (%eax),%al
  804856:	0f b6 c0             	movzbl %al,%eax
  804859:	c1 e0 04             	shl    $0x4,%eax
  80485c:	05 60 72 94 00       	add    $0x947260,%eax
  804861:	8b 00                	mov    (%eax),%eax
  804863:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804866:	89 50 06             	mov    %edx,0x6(%eax)
  804869:	eb 16                	jmp    804881 <realloc_block+0x15c>
  80486b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80486e:	8a 00                	mov    (%eax),%al
  804870:	0f b6 c0             	movzbl %al,%eax
  804873:	c1 e0 04             	shl    $0x4,%eax
  804876:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80487c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80487f:	89 02                	mov    %eax,(%edx)
  804881:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804884:	8a 00                	mov    (%eax),%al
  804886:	0f b6 c0             	movzbl %al,%eax
  804889:	c1 e0 04             	shl    $0x4,%eax
  80488c:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804892:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804895:	89 02                	mov    %eax,(%edx)
  804897:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80489a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8048a1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8048a4:	8a 00                	mov    (%eax),%al
  8048a6:	0f b6 c0             	movzbl %al,%eax
  8048a9:	89 c2                	mov    %eax,%edx
  8048ab:	c1 e2 04             	shl    $0x4,%edx
  8048ae:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8048b4:	8b 12                	mov    (%edx),%edx
  8048b6:	42                   	inc    %edx
  8048b7:	c1 e0 04             	shl    $0x4,%eax
  8048ba:	05 6c 72 94 00       	add    $0x94726c,%eax
  8048bf:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8048c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8048c4:	8a 00                	mov    (%eax),%al
  8048c6:	0f b6 c0             	movzbl %al,%eax
  8048c9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8048cc:	0f 8f 02 ff ff ff    	jg     8047d4 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8048d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8048d5:	e9 11 02 00 00       	jmp    804aeb <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8048da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8048dd:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8048e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8048e3:	8a 00                	mov    (%eax),%al
  8048e5:	0f b6 c0             	movzbl %al,%eax
  8048e8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8048eb:	eb 42                	jmp    80492f <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8048ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8048f0:	ba 01 00 00 00       	mov    $0x1,%edx
  8048f5:	88 c1                	mov    %al,%cl
  8048f7:	d3 e2                	shl    %cl,%edx
  8048f9:	89 d0                	mov    %edx,%eax
  8048fb:	33 45 ec             	xor    -0x14(%ebp),%eax
  8048fe:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804901:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804904:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804907:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80490a:	8a 40 01             	mov    0x1(%eax),%al
  80490d:	3c 01                	cmp    $0x1,%al
  80490f:	75 26                	jne    804937 <realloc_block+0x212>
  804911:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804914:	8a 00                	mov    (%eax),%al
  804916:	0f b6 c0             	movzbl %al,%eax
  804919:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80491c:	75 19                	jne    804937 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80491e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804921:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804924:	73 06                	jae    80492c <realloc_block+0x207>
  804926:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804929:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80492c:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80492f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804932:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804935:	7c b6                	jl     8048ed <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804937:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80493a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80493d:	0f 85 56 01 00 00    	jne    804a99 <realloc_block+0x374>
		check_address=address;
  804943:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804946:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804949:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80494c:	8a 00                	mov    (%eax),%al
  80494e:	0f b6 c0             	movzbl %al,%eax
  804951:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  804954:	e9 e4 00 00 00       	jmp    804a3d <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804959:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80495c:	ba 01 00 00 00       	mov    $0x1,%edx
  804961:	88 c1                	mov    %al,%cl
  804963:	d3 e2                	shl    %cl,%edx
  804965:	89 d0                	mov    %edx,%eax
  804967:	33 45 ec             	xor    -0x14(%ebp),%eax
  80496a:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80496d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804970:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804973:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804977:	75 17                	jne    804990 <realloc_block+0x26b>
  804979:	83 ec 04             	sub    $0x4,%esp
  80497c:	68 93 61 80 00       	push   $0x806193
  804981:	68 ca 00 00 00       	push   $0xca
  804986:	68 7b 61 80 00       	push   $0x80617b
  80498b:	e8 56 d6 ff ff       	call   801fe6 <_panic>
  804990:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804993:	8b 40 02             	mov    0x2(%eax),%eax
  804996:	85 c0                	test   %eax,%eax
  804998:	74 11                	je     8049ab <realloc_block+0x286>
  80499a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80499d:	8b 40 02             	mov    0x2(%eax),%eax
  8049a0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8049a3:	8b 52 06             	mov    0x6(%edx),%edx
  8049a6:	89 50 06             	mov    %edx,0x6(%eax)
  8049a9:	eb 19                	jmp    8049c4 <realloc_block+0x29f>
  8049ab:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049ae:	8a 00                	mov    (%eax),%al
  8049b0:	0f b6 d0             	movzbl %al,%edx
  8049b3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049b6:	8b 40 06             	mov    0x6(%eax),%eax
  8049b9:	c1 e2 04             	shl    $0x4,%edx
  8049bc:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8049c2:	89 02                	mov    %eax,(%edx)
  8049c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049c7:	8b 40 06             	mov    0x6(%eax),%eax
  8049ca:	85 c0                	test   %eax,%eax
  8049cc:	74 11                	je     8049df <realloc_block+0x2ba>
  8049ce:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049d1:	8b 40 06             	mov    0x6(%eax),%eax
  8049d4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8049d7:	8b 52 02             	mov    0x2(%edx),%edx
  8049da:	89 50 02             	mov    %edx,0x2(%eax)
  8049dd:	eb 19                	jmp    8049f8 <realloc_block+0x2d3>
  8049df:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049e2:	8a 00                	mov    (%eax),%al
  8049e4:	0f b6 d0             	movzbl %al,%edx
  8049e7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049ea:	8b 40 02             	mov    0x2(%eax),%eax
  8049ed:	c1 e2 04             	shl    $0x4,%edx
  8049f0:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8049f6:	89 02                	mov    %eax,(%edx)
  8049f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049fb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804a02:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804a05:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804a0c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804a0f:	8a 00                	mov    (%eax),%al
  804a11:	0f b6 c0             	movzbl %al,%eax
  804a14:	89 c2                	mov    %eax,%edx
  804a16:	c1 e2 04             	shl    $0x4,%edx
  804a19:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804a1f:	8b 12                	mov    (%edx),%edx
  804a21:	4a                   	dec    %edx
  804a22:	c1 e0 04             	shl    $0x4,%eax
  804a25:	05 6c 72 94 00       	add    $0x94726c,%eax
  804a2a:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804a2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804a2f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804a32:	73 06                	jae    804a3a <realloc_block+0x315>
  804a34:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804a37:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804a3a:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804a3d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804a40:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804a43:	0f 8c 10 ff ff ff    	jl     804959 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804a49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804a4c:	83 c0 0a             	add    $0xa,%eax
  804a4f:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804a52:	8b 45 08             	mov    0x8(%ebp),%eax
  804a55:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804a58:	74 23                	je     804a7d <realloc_block+0x358>
  804a5a:	83 ec 0c             	sub    $0xc,%esp
  804a5d:	ff 75 08             	pushl  0x8(%ebp)
  804a60:	e8 bb f5 ff ff       	call   804020 <get_block_size>
  804a65:	83 c4 10             	add    $0x10,%esp
  804a68:	83 e8 0a             	sub    $0xa,%eax
  804a6b:	83 ec 04             	sub    $0x4,%esp
  804a6e:	50                   	push   %eax
  804a6f:	ff 75 08             	pushl  0x8(%ebp)
  804a72:	ff 75 c0             	pushl  -0x40(%ebp)
  804a75:	e8 1c e2 ff ff       	call   802c96 <memmove>
  804a7a:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  804a7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804a80:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  804a83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804a86:	88 c2                	mov    %al,%dl
  804a88:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804a8b:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  804a8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804a90:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  804a94:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804a97:	eb 52                	jmp    804aeb <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  804a99:	83 ec 0c             	sub    $0xc,%esp
  804a9c:	ff 75 0c             	pushl  0xc(%ebp)
  804a9f:	e8 ac f5 ff ff       	call   804050 <alloc_block>
  804aa4:	83 c4 10             	add    $0x10,%esp
  804aa7:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  804aaa:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  804aae:	74 36                	je     804ae6 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804ab0:	83 ec 0c             	sub    $0xc,%esp
  804ab3:	ff 75 08             	pushl  0x8(%ebp)
  804ab6:	e8 65 f5 ff ff       	call   804020 <get_block_size>
  804abb:	83 c4 10             	add    $0x10,%esp
  804abe:	83 e8 0a             	sub    $0xa,%eax
  804ac1:	83 ec 04             	sub    $0x4,%esp
  804ac4:	50                   	push   %eax
  804ac5:	ff 75 08             	pushl  0x8(%ebp)
  804ac8:	ff 75 b8             	pushl  -0x48(%ebp)
  804acb:	e8 4e e1 ff ff       	call   802c1e <memcpy>
  804ad0:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804ad3:	83 ec 0c             	sub    $0xc,%esp
  804ad6:	ff 75 08             	pushl  0x8(%ebp)
  804ad9:	e8 28 fa ff ff       	call   804506 <free_block>
  804ade:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804ae1:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804ae4:	eb 05                	jmp    804aeb <realloc_block+0x3c6>
	}
	return NULL;
  804ae6:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804aeb:	c9                   	leave  
  804aec:	c3                   	ret    
  804aed:	66 90                	xchg   %ax,%ax
  804aef:	90                   	nop

00804af0 <__udivdi3>:
  804af0:	55                   	push   %ebp
  804af1:	57                   	push   %edi
  804af2:	56                   	push   %esi
  804af3:	53                   	push   %ebx
  804af4:	83 ec 1c             	sub    $0x1c,%esp
  804af7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804afb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804aff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804b03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804b07:	89 ca                	mov    %ecx,%edx
  804b09:	89 f8                	mov    %edi,%eax
  804b0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804b0f:	85 f6                	test   %esi,%esi
  804b11:	75 2d                	jne    804b40 <__udivdi3+0x50>
  804b13:	39 cf                	cmp    %ecx,%edi
  804b15:	77 65                	ja     804b7c <__udivdi3+0x8c>
  804b17:	89 fd                	mov    %edi,%ebp
  804b19:	85 ff                	test   %edi,%edi
  804b1b:	75 0b                	jne    804b28 <__udivdi3+0x38>
  804b1d:	b8 01 00 00 00       	mov    $0x1,%eax
  804b22:	31 d2                	xor    %edx,%edx
  804b24:	f7 f7                	div    %edi
  804b26:	89 c5                	mov    %eax,%ebp
  804b28:	31 d2                	xor    %edx,%edx
  804b2a:	89 c8                	mov    %ecx,%eax
  804b2c:	f7 f5                	div    %ebp
  804b2e:	89 c1                	mov    %eax,%ecx
  804b30:	89 d8                	mov    %ebx,%eax
  804b32:	f7 f5                	div    %ebp
  804b34:	89 cf                	mov    %ecx,%edi
  804b36:	89 fa                	mov    %edi,%edx
  804b38:	83 c4 1c             	add    $0x1c,%esp
  804b3b:	5b                   	pop    %ebx
  804b3c:	5e                   	pop    %esi
  804b3d:	5f                   	pop    %edi
  804b3e:	5d                   	pop    %ebp
  804b3f:	c3                   	ret    
  804b40:	39 ce                	cmp    %ecx,%esi
  804b42:	77 28                	ja     804b6c <__udivdi3+0x7c>
  804b44:	0f bd fe             	bsr    %esi,%edi
  804b47:	83 f7 1f             	xor    $0x1f,%edi
  804b4a:	75 40                	jne    804b8c <__udivdi3+0x9c>
  804b4c:	39 ce                	cmp    %ecx,%esi
  804b4e:	72 0a                	jb     804b5a <__udivdi3+0x6a>
  804b50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804b54:	0f 87 9e 00 00 00    	ja     804bf8 <__udivdi3+0x108>
  804b5a:	b8 01 00 00 00       	mov    $0x1,%eax
  804b5f:	89 fa                	mov    %edi,%edx
  804b61:	83 c4 1c             	add    $0x1c,%esp
  804b64:	5b                   	pop    %ebx
  804b65:	5e                   	pop    %esi
  804b66:	5f                   	pop    %edi
  804b67:	5d                   	pop    %ebp
  804b68:	c3                   	ret    
  804b69:	8d 76 00             	lea    0x0(%esi),%esi
  804b6c:	31 ff                	xor    %edi,%edi
  804b6e:	31 c0                	xor    %eax,%eax
  804b70:	89 fa                	mov    %edi,%edx
  804b72:	83 c4 1c             	add    $0x1c,%esp
  804b75:	5b                   	pop    %ebx
  804b76:	5e                   	pop    %esi
  804b77:	5f                   	pop    %edi
  804b78:	5d                   	pop    %ebp
  804b79:	c3                   	ret    
  804b7a:	66 90                	xchg   %ax,%ax
  804b7c:	89 d8                	mov    %ebx,%eax
  804b7e:	f7 f7                	div    %edi
  804b80:	31 ff                	xor    %edi,%edi
  804b82:	89 fa                	mov    %edi,%edx
  804b84:	83 c4 1c             	add    $0x1c,%esp
  804b87:	5b                   	pop    %ebx
  804b88:	5e                   	pop    %esi
  804b89:	5f                   	pop    %edi
  804b8a:	5d                   	pop    %ebp
  804b8b:	c3                   	ret    
  804b8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804b91:	89 eb                	mov    %ebp,%ebx
  804b93:	29 fb                	sub    %edi,%ebx
  804b95:	89 f9                	mov    %edi,%ecx
  804b97:	d3 e6                	shl    %cl,%esi
  804b99:	89 c5                	mov    %eax,%ebp
  804b9b:	88 d9                	mov    %bl,%cl
  804b9d:	d3 ed                	shr    %cl,%ebp
  804b9f:	89 e9                	mov    %ebp,%ecx
  804ba1:	09 f1                	or     %esi,%ecx
  804ba3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804ba7:	89 f9                	mov    %edi,%ecx
  804ba9:	d3 e0                	shl    %cl,%eax
  804bab:	89 c5                	mov    %eax,%ebp
  804bad:	89 d6                	mov    %edx,%esi
  804baf:	88 d9                	mov    %bl,%cl
  804bb1:	d3 ee                	shr    %cl,%esi
  804bb3:	89 f9                	mov    %edi,%ecx
  804bb5:	d3 e2                	shl    %cl,%edx
  804bb7:	8b 44 24 08          	mov    0x8(%esp),%eax
  804bbb:	88 d9                	mov    %bl,%cl
  804bbd:	d3 e8                	shr    %cl,%eax
  804bbf:	09 c2                	or     %eax,%edx
  804bc1:	89 d0                	mov    %edx,%eax
  804bc3:	89 f2                	mov    %esi,%edx
  804bc5:	f7 74 24 0c          	divl   0xc(%esp)
  804bc9:	89 d6                	mov    %edx,%esi
  804bcb:	89 c3                	mov    %eax,%ebx
  804bcd:	f7 e5                	mul    %ebp
  804bcf:	39 d6                	cmp    %edx,%esi
  804bd1:	72 19                	jb     804bec <__udivdi3+0xfc>
  804bd3:	74 0b                	je     804be0 <__udivdi3+0xf0>
  804bd5:	89 d8                	mov    %ebx,%eax
  804bd7:	31 ff                	xor    %edi,%edi
  804bd9:	e9 58 ff ff ff       	jmp    804b36 <__udivdi3+0x46>
  804bde:	66 90                	xchg   %ax,%ax
  804be0:	8b 54 24 08          	mov    0x8(%esp),%edx
  804be4:	89 f9                	mov    %edi,%ecx
  804be6:	d3 e2                	shl    %cl,%edx
  804be8:	39 c2                	cmp    %eax,%edx
  804bea:	73 e9                	jae    804bd5 <__udivdi3+0xe5>
  804bec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804bef:	31 ff                	xor    %edi,%edi
  804bf1:	e9 40 ff ff ff       	jmp    804b36 <__udivdi3+0x46>
  804bf6:	66 90                	xchg   %ax,%ax
  804bf8:	31 c0                	xor    %eax,%eax
  804bfa:	e9 37 ff ff ff       	jmp    804b36 <__udivdi3+0x46>
  804bff:	90                   	nop

00804c00 <__umoddi3>:
  804c00:	55                   	push   %ebp
  804c01:	57                   	push   %edi
  804c02:	56                   	push   %esi
  804c03:	53                   	push   %ebx
  804c04:	83 ec 1c             	sub    $0x1c,%esp
  804c07:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804c0b:	8b 74 24 34          	mov    0x34(%esp),%esi
  804c0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804c13:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804c17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804c1b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804c1f:	89 f3                	mov    %esi,%ebx
  804c21:	89 fa                	mov    %edi,%edx
  804c23:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804c27:	89 34 24             	mov    %esi,(%esp)
  804c2a:	85 c0                	test   %eax,%eax
  804c2c:	75 1a                	jne    804c48 <__umoddi3+0x48>
  804c2e:	39 f7                	cmp    %esi,%edi
  804c30:	0f 86 a2 00 00 00    	jbe    804cd8 <__umoddi3+0xd8>
  804c36:	89 c8                	mov    %ecx,%eax
  804c38:	89 f2                	mov    %esi,%edx
  804c3a:	f7 f7                	div    %edi
  804c3c:	89 d0                	mov    %edx,%eax
  804c3e:	31 d2                	xor    %edx,%edx
  804c40:	83 c4 1c             	add    $0x1c,%esp
  804c43:	5b                   	pop    %ebx
  804c44:	5e                   	pop    %esi
  804c45:	5f                   	pop    %edi
  804c46:	5d                   	pop    %ebp
  804c47:	c3                   	ret    
  804c48:	39 f0                	cmp    %esi,%eax
  804c4a:	0f 87 ac 00 00 00    	ja     804cfc <__umoddi3+0xfc>
  804c50:	0f bd e8             	bsr    %eax,%ebp
  804c53:	83 f5 1f             	xor    $0x1f,%ebp
  804c56:	0f 84 ac 00 00 00    	je     804d08 <__umoddi3+0x108>
  804c5c:	bf 20 00 00 00       	mov    $0x20,%edi
  804c61:	29 ef                	sub    %ebp,%edi
  804c63:	89 fe                	mov    %edi,%esi
  804c65:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804c69:	89 e9                	mov    %ebp,%ecx
  804c6b:	d3 e0                	shl    %cl,%eax
  804c6d:	89 d7                	mov    %edx,%edi
  804c6f:	89 f1                	mov    %esi,%ecx
  804c71:	d3 ef                	shr    %cl,%edi
  804c73:	09 c7                	or     %eax,%edi
  804c75:	89 e9                	mov    %ebp,%ecx
  804c77:	d3 e2                	shl    %cl,%edx
  804c79:	89 14 24             	mov    %edx,(%esp)
  804c7c:	89 d8                	mov    %ebx,%eax
  804c7e:	d3 e0                	shl    %cl,%eax
  804c80:	89 c2                	mov    %eax,%edx
  804c82:	8b 44 24 08          	mov    0x8(%esp),%eax
  804c86:	d3 e0                	shl    %cl,%eax
  804c88:	89 44 24 04          	mov    %eax,0x4(%esp)
  804c8c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804c90:	89 f1                	mov    %esi,%ecx
  804c92:	d3 e8                	shr    %cl,%eax
  804c94:	09 d0                	or     %edx,%eax
  804c96:	d3 eb                	shr    %cl,%ebx
  804c98:	89 da                	mov    %ebx,%edx
  804c9a:	f7 f7                	div    %edi
  804c9c:	89 d3                	mov    %edx,%ebx
  804c9e:	f7 24 24             	mull   (%esp)
  804ca1:	89 c6                	mov    %eax,%esi
  804ca3:	89 d1                	mov    %edx,%ecx
  804ca5:	39 d3                	cmp    %edx,%ebx
  804ca7:	0f 82 87 00 00 00    	jb     804d34 <__umoddi3+0x134>
  804cad:	0f 84 91 00 00 00    	je     804d44 <__umoddi3+0x144>
  804cb3:	8b 54 24 04          	mov    0x4(%esp),%edx
  804cb7:	29 f2                	sub    %esi,%edx
  804cb9:	19 cb                	sbb    %ecx,%ebx
  804cbb:	89 d8                	mov    %ebx,%eax
  804cbd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804cc1:	d3 e0                	shl    %cl,%eax
  804cc3:	89 e9                	mov    %ebp,%ecx
  804cc5:	d3 ea                	shr    %cl,%edx
  804cc7:	09 d0                	or     %edx,%eax
  804cc9:	89 e9                	mov    %ebp,%ecx
  804ccb:	d3 eb                	shr    %cl,%ebx
  804ccd:	89 da                	mov    %ebx,%edx
  804ccf:	83 c4 1c             	add    $0x1c,%esp
  804cd2:	5b                   	pop    %ebx
  804cd3:	5e                   	pop    %esi
  804cd4:	5f                   	pop    %edi
  804cd5:	5d                   	pop    %ebp
  804cd6:	c3                   	ret    
  804cd7:	90                   	nop
  804cd8:	89 fd                	mov    %edi,%ebp
  804cda:	85 ff                	test   %edi,%edi
  804cdc:	75 0b                	jne    804ce9 <__umoddi3+0xe9>
  804cde:	b8 01 00 00 00       	mov    $0x1,%eax
  804ce3:	31 d2                	xor    %edx,%edx
  804ce5:	f7 f7                	div    %edi
  804ce7:	89 c5                	mov    %eax,%ebp
  804ce9:	89 f0                	mov    %esi,%eax
  804ceb:	31 d2                	xor    %edx,%edx
  804ced:	f7 f5                	div    %ebp
  804cef:	89 c8                	mov    %ecx,%eax
  804cf1:	f7 f5                	div    %ebp
  804cf3:	89 d0                	mov    %edx,%eax
  804cf5:	e9 44 ff ff ff       	jmp    804c3e <__umoddi3+0x3e>
  804cfa:	66 90                	xchg   %ax,%ax
  804cfc:	89 c8                	mov    %ecx,%eax
  804cfe:	89 f2                	mov    %esi,%edx
  804d00:	83 c4 1c             	add    $0x1c,%esp
  804d03:	5b                   	pop    %ebx
  804d04:	5e                   	pop    %esi
  804d05:	5f                   	pop    %edi
  804d06:	5d                   	pop    %ebp
  804d07:	c3                   	ret    
  804d08:	3b 04 24             	cmp    (%esp),%eax
  804d0b:	72 06                	jb     804d13 <__umoddi3+0x113>
  804d0d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804d11:	77 0f                	ja     804d22 <__umoddi3+0x122>
  804d13:	89 f2                	mov    %esi,%edx
  804d15:	29 f9                	sub    %edi,%ecx
  804d17:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804d1b:	89 14 24             	mov    %edx,(%esp)
  804d1e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804d22:	8b 44 24 04          	mov    0x4(%esp),%eax
  804d26:	8b 14 24             	mov    (%esp),%edx
  804d29:	83 c4 1c             	add    $0x1c,%esp
  804d2c:	5b                   	pop    %ebx
  804d2d:	5e                   	pop    %esi
  804d2e:	5f                   	pop    %edi
  804d2f:	5d                   	pop    %ebp
  804d30:	c3                   	ret    
  804d31:	8d 76 00             	lea    0x0(%esi),%esi
  804d34:	2b 04 24             	sub    (%esp),%eax
  804d37:	19 fa                	sbb    %edi,%edx
  804d39:	89 d1                	mov    %edx,%ecx
  804d3b:	89 c6                	mov    %eax,%esi
  804d3d:	e9 71 ff ff ff       	jmp    804cb3 <__umoddi3+0xb3>
  804d42:	66 90                	xchg   %ax,%ax
  804d44:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804d48:	72 ea                	jb     804d34 <__umoddi3+0x134>
  804d4a:	89 d9                	mov    %ebx,%ecx
  804d4c:	e9 62 ff ff ff       	jmp    804cb3 <__umoddi3+0xb3>
