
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
  800067:	e8 aa 36 00 00       	call   803716 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 ed 36 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 64 2f 00 00       	call   80302b <malloc>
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
  8000df:	e8 32 36 00 00       	call   803716 <sys_calculate_free_frames>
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
  80012c:	e8 35 1e 00 00       	call   801f66 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 28 36 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 fc 45 80 00       	push   $0x8045fc
  800150:	6a 0c                	push   $0xc
  800152:	e8 0f 1e 00 00       	call   801f66 <cprintf_colored>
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
  800174:	e8 9d 35 00 00       	call   803716 <sys_calculate_free_frames>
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
  8001b9:	e8 58 35 00 00       	call   803716 <sys_calculate_free_frames>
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
  8001ff:	e8 62 1d 00 00       	call   801f66 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 55 35 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 00 47 80 00       	push   $0x804700
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 35 1d 00 00       	call   801f66 <cprintf_colored>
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
  800270:	e8 2c 38 00 00       	call   803aa1 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 78 47 80 00       	push   $0x804778
  80028f:	6a 0c                	push   $0xc
  800291:	e8 d0 1c 00 00       	call   801f66 <cprintf_colored>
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
  8002ae:	e8 63 34 00 00       	call   803716 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 a6 34 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 a0 2f 00 00       	call   803271 <free>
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
  8002fc:	e8 60 34 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 b0 47 80 00       	push   $0x8047b0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 47 1c 00 00       	call   801f66 <cprintf_colored>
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
  8003bb:	e8 a6 1b 00 00       	call   801f66 <cprintf_colored>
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
  8003d8:	e8 c4 36 00 00       	call   803aa1 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 38 48 80 00       	push   $0x804838
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 68 1b 00 00       	call   801f66 <cprintf_colored>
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
  80041b:	e8 46 1b 00 00       	call   801f66 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 fe 2b 00 00       	call   80302b <malloc>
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
  800480:	e8 e1 1a 00 00       	call   801f66 <cprintf_colored>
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
  800549:	e8 18 1a 00 00       	call   801f66 <cprintf_colored>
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
  800623:	e8 3e 19 00 00       	call   801f66 <cprintf_colored>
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
  8006fd:	e8 64 18 00 00       	call   801f66 <cprintf_colored>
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
  8007d7:	e8 8a 17 00 00       	call   801f66 <cprintf_colored>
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
  8008b1:	e8 b0 16 00 00       	call   801f66 <cprintf_colored>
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
  80098b:	e8 d6 15 00 00       	call   801f66 <cprintf_colored>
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
  800a89:	e8 d8 14 00 00       	call   801f66 <cprintf_colored>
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
  800b87:	e8 da 13 00 00       	call   801f66 <cprintf_colored>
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
  800c85:	e8 dc 12 00 00       	call   801f66 <cprintf_colored>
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
  800d83:	e8 de 11 00 00       	call   801f66 <cprintf_colored>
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
  800e70:	e8 f1 10 00 00       	call   801f66 <cprintf_colored>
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
  800f5d:	e8 04 10 00 00       	call   801f66 <cprintf_colored>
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
  80104a:	e8 17 0f 00 00       	call   801f66 <cprintf_colored>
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
  80106d:	e8 f4 0e 00 00       	call   801f66 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 8b 26 00 00       	call   803716 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 cb 26 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 65 1f 00 00       	call   80302b <malloc>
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
  8010f7:	e8 6a 0e 00 00       	call   801f66 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 5d 26 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 98 49 80 00       	push   $0x804998
  801121:	6a 0c                	push   $0xc
  801123:	e8 3e 0e 00 00       	call   801f66 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 e6 25 00 00       	call   803716 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 08 4a 80 00       	push   $0x804a08
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 12 0e 00 00       	call   801f66 <cprintf_colored>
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
  80117e:	e8 a8 1e 00 00       	call   80302b <malloc>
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
  80122c:	e8 35 0d 00 00       	call   801f66 <cprintf_colored>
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
  801256:	e8 46 28 00 00       	call   803aa1 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 b0 4a 80 00       	push   $0x804ab0
  801275:	6a 0c                	push   $0xc
  801277:	e8 ea 0c 00 00       	call   801f66 <cprintf_colored>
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
  801297:	e8 64 15 00 00       	call   802800 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 5a 24 00 00       	call   803716 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 9d 24 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 74 0c 00 00       	call   801f66 <cprintf_colored>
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
  801348:	e8 1e 09 00 00       	call   801c6b <_panic>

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
  8013a0:	e8 c6 08 00 00       	call   801c6b <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 88 4b 80 00       	push   $0x804b88
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 b2 0b 00 00       	call   801f66 <cprintf_colored>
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
  8013ea:	e8 77 0b 00 00       	call   801f66 <cprintf_colored>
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
  801427:	e8 3a 0b 00 00       	call   801f66 <cprintf_colored>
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
  8014a6:	e8 bb 0a 00 00       	call   801f66 <cprintf_colored>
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
  801561:	e8 00 0a 00 00       	call   801f66 <cprintf_colored>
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
  801605:	e8 5c 09 00 00       	call   801f66 <cprintf_colored>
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
  801632:	e8 2f 09 00 00       	call   801f66 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 14 21 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 2c 4d 80 00       	push   $0x804d2c
  801667:	6a 0c                	push   $0xc
  801669:	e8 f8 08 00 00       	call   801f66 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 9d 20 00 00       	call   803716 <sys_calculate_free_frames>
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
  8016d4:	e8 8d 08 00 00       	call   801f66 <cprintf_colored>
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
  8016fb:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80170c:	39 c2                	cmp    %eax,%edx
  80170e:	72 14                	jb     801724 <_main+0x36>
			panic("InitialWSError1: Please increase the WS size");
  801710:	83 ec 04             	sub    $0x4,%esp
  801713:	68 f0 4d 80 00       	push   $0x804df0
  801718:	6a 0f                	push   $0xf
  80171a:	68 1d 4e 80 00       	push   $0x804e1d
  80171f:	e8 47 05 00 00       	call   801c6b <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801724:	c7 45 f0 00 00 00 80 	movl   $0x80000000,-0x10(%ebp)

	int extraPages = 2;
  80172b:	c7 45 f4 02 00 00 00 	movl   $0x2,-0xc(%ebp)
	int32 parentenvID = sys_getparentenvid();
  801732:	e8 c0 21 00 00       	call   8038f7 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int diff, expected;
	int freeFrames, usedDiskPages ;

	//GET: z then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 27 1f 00 00       	call   803666 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 d2 1f 00 00       	call   803716 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 15 20 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 38 4e 80 00       	push   $0x804e38
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 d6 1d 00 00       	call   803535 <sget>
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
  801788:	e8 de 04 00 00       	call   801c6b <_panic>
		expected = 1 ; /* 1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 7a 1f 00 00       	call   803716 <sys_calculate_free_frames>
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
  8017ca:	e8 47 1f 00 00       	call   803716 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 b8 4e 80 00       	push   $0x804eb8
  8017e0:	6a 2a                	push   $0x2a
  8017e2:	68 1d 4e 80 00       	push   $0x804e1d
  8017e7:	e8 7f 04 00 00       	call   801c6b <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 70 1f 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 56 4f 80 00       	push   $0x804f56
  8017fe:	6a 2b                	push   $0x2b
  801800:	68 1d 4e 80 00       	push   $0x804e1d
  801805:	e8 61 04 00 00       	call   801c6b <_panic>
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
  801835:	e8 46 1e 00 00       	call   803680 <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 27 1e 00 00       	call   803666 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 d2 1e 00 00       	call   803716 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 15 1f 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 73 4f 80 00       	push   $0x804f73
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 d6 1c 00 00       	call   803535 <sget>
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
  80188d:	e8 d9 03 00 00       	call   801c6b <_panic>
		expected = 0;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 75 1e 00 00       	call   803716 <sys_calculate_free_frames>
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
  8018c9:	e8 48 1e 00 00       	call   803716 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 78 4f 80 00       	push   $0x804f78
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 1d 4e 80 00       	push   $0x804e1d
  8018e5:	e8 81 03 00 00       	call   801c6b <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 72 1e 00 00       	call   803761 <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 56 4f 80 00       	push   $0x804f56
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 1d 4e 80 00       	push   $0x804e1d
  801903:	e8 63 03 00 00       	call   801c6b <_panic>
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
  801933:	e8 48 1d 00 00       	call   803680 <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 0a             	cmp    $0xa,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 10 50 80 00       	push   $0x805010
  80194a:	6a 42                	push   $0x42
  80194c:	68 1d 4e 80 00       	push   $0x804e1d
  801951:	e8 15 03 00 00       	call   801c6b <_panic>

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
  801978:	e8 ee 02 00 00       	call   801c6b <_panic>

	inctst();
  80197d:	e8 64 20 00 00       	call   8039e6 <inctst>

	//sync with master
	while (gettst() != 5) ;
  801982:	90                   	nop
  801983:	e8 78 20 00 00       	call   803a00 <gettst>
  801988:	83 f8 05             	cmp    $0x5,%eax
  80198b:	75 f6                	jne    801983 <_main+0x295>

	//Attempt to edit the ReadOnly object, it should panic
	sys_bypassPageFault(6);
  80198d:	83 ec 0c             	sub    $0xc,%esp
  801990:	6a 06                	push   $0x6
  801992:	e8 c9 1f 00 00       	call   803960 <sys_bypassPageFault>
  801997:	83 c4 10             	add    $0x10,%esp
	atomic_cprintf("Attempt to edit the ReadOnly object @ va = %x\n", x);
  80199a:	83 ec 08             	sub    $0x8,%esp
  80199d:	ff 75 d0             	pushl  -0x30(%ebp)
  8019a0:	68 48 50 80 00       	push   $0x805048
  8019a5:	e8 01 06 00 00       	call   801fab <atomic_cprintf>
  8019aa:	83 c4 10             	add    $0x10,%esp
	*x = 100;
  8019ad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b0:	c7 00 64 00 00 00    	movl   $0x64,(%eax)

	sys_bypassPageFault(0);
  8019b6:	83 ec 0c             	sub    $0xc,%esp
  8019b9:	6a 00                	push   $0x0
  8019bb:	e8 a0 1f 00 00       	call   803960 <sys_bypassPageFault>
  8019c0:	83 c4 10             	add    $0x10,%esp

	inctst();
  8019c3:	e8 1e 20 00 00       	call   8039e6 <inctst>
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
  8019e1:	e8 85 02 00 00       	call   801c6b <_panic>

	cprintf_colored(TEXT_green, "Slave2 completed.\n");
  8019e6:	83 ec 08             	sub    $0x8,%esp
  8019e9:	68 bf 50 80 00       	push   $0x8050bf
  8019ee:	6a 02                	push   $0x2
  8019f0:	e8 71 05 00 00       	call   801f66 <cprintf_colored>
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
  801a16:	e8 c3 1e 00 00       	call   8038de <sys_getenvindex>
  801a1b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801a1e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a21:	89 d0                	mov    %edx,%eax
  801a23:	c1 e0 03             	shl    $0x3,%eax
  801a26:	01 d0                	add    %edx,%eax
  801a28:	c1 e0 07             	shl    $0x7,%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	c1 e0 02             	shl    $0x2,%eax
  801a30:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801a35:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801a3a:	a1 38 62 94 00       	mov    0x946238,%eax
  801a3f:	8a 40 18             	mov    0x18(%eax),%al
  801a42:	84 c0                	test   %al,%al
  801a44:	74 0d                	je     801a53 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801a46:	a1 38 62 94 00       	mov    0x946238,%eax
  801a4b:	83 c0 18             	add    $0x18,%eax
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
  801a7b:	0f 84 b8 01 00 00    	je     801c39 <libmain+0x22f>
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
  801abf:	e8 1a 20 00 00       	call   803ade <sys_utilities>
  801ac4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801ac7:	e8 9a 1b 00 00       	call   803666 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801acc:	83 ec 0c             	sub    $0xc,%esp
  801acf:	68 ec 50 80 00       	push   $0x8050ec
  801ad4:	e8 60 04 00 00       	call   801f39 <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801adc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801adf:	85 c0                	test   %eax,%eax
  801ae1:	74 58                	je     801b3b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ae3:	e8 14 20 00 00       	call   803afc <sys_get_optimal_num_faults>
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
  801b1e:	e8 bb 1f 00 00       	call   803ade <sys_utilities>
  801b23:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b26:	83 ec 08             	sub    $0x8,%esp
  801b29:	ff 75 dc             	pushl  -0x24(%ebp)
  801b2c:	68 14 51 80 00       	push   $0x805114
  801b31:	e8 03 04 00 00       	call   801f39 <cprintf>
  801b36:	83 c4 10             	add    $0x10,%esp
  801b39:	eb 59                	jmp    801b94 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801b3b:	a1 38 62 94 00       	mov    0x946238,%eax
  801b40:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801b46:	a1 38 62 94 00       	mov    0x946238,%eax
  801b4b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801b51:	83 ec 04             	sub    $0x4,%esp
  801b54:	52                   	push   %edx
  801b55:	50                   	push   %eax
  801b56:	68 38 51 80 00       	push   $0x805138
  801b5b:	e8 d9 03 00 00       	call   801f39 <cprintf>
  801b60:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801b63:	a1 38 62 94 00       	mov    0x946238,%eax
  801b68:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801b6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b73:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801b79:	a1 38 62 94 00       	mov    0x946238,%eax
  801b7e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801b84:	51                   	push   %ecx
  801b85:	52                   	push   %edx
  801b86:	50                   	push   %eax
  801b87:	68 60 51 80 00       	push   $0x805160
  801b8c:	e8 a8 03 00 00       	call   801f39 <cprintf>
  801b91:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801b94:	a1 38 62 94 00       	mov    0x946238,%eax
  801b99:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801b9f:	83 ec 08             	sub    $0x8,%esp
  801ba2:	50                   	push   %eax
  801ba3:	68 b8 51 80 00       	push   $0x8051b8
  801ba8:	e8 8c 03 00 00       	call   801f39 <cprintf>
  801bad:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801bb0:	83 ec 0c             	sub    $0xc,%esp
  801bb3:	68 cc 51 80 00       	push   $0x8051cc
  801bb8:	e8 7c 03 00 00       	call   801f39 <cprintf>
  801bbd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bc0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801bc7:	eb 29                	jmp    801bf2 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801bc9:	a1 38 62 94 00       	mov    0x946238,%eax
  801bce:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801bd1:	81 c2 74 04 00 00    	add    $0x474,%edx
  801bd7:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801bdb:	83 ec 04             	sub    $0x4,%esp
  801bde:	50                   	push   %eax
  801bdf:	ff 75 e4             	pushl  -0x1c(%ebp)
  801be2:	68 e3 51 80 00       	push   $0x8051e3
  801be7:	e8 4d 03 00 00       	call   801f39 <cprintf>
  801bec:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bef:	ff 45 e4             	incl   -0x1c(%ebp)
  801bf2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801bf6:	7e d1                	jle    801bc9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801bf8:	83 ec 0c             	sub    $0xc,%esp
  801bfb:	68 f2 51 80 00       	push   $0x8051f2
  801c00:	e8 34 03 00 00       	call   801f39 <cprintf>
  801c05:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801c08:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801c13:	83 ec 08             	sub    $0x8,%esp
  801c16:	50                   	push   %eax
  801c17:	68 f6 51 80 00       	push   $0x8051f6
  801c1c:	e8 18 03 00 00       	call   801f39 <cprintf>
  801c21:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801c24:	83 ec 0c             	sub    $0xc,%esp
  801c27:	68 ec 50 80 00       	push   $0x8050ec
  801c2c:	e8 08 03 00 00       	call   801f39 <cprintf>
  801c31:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801c34:	e8 47 1a 00 00       	call   803680 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801c39:	e8 1f 00 00 00       	call   801c5d <exit>
}
  801c3e:	90                   	nop
  801c3f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801c42:	5b                   	pop    %ebx
  801c43:	5e                   	pop    %esi
  801c44:	5f                   	pop    %edi
  801c45:	5d                   	pop    %ebp
  801c46:	c3                   	ret    

00801c47 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801c47:	55                   	push   %ebp
  801c48:	89 e5                	mov    %esp,%ebp
  801c4a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801c4d:	83 ec 0c             	sub    $0xc,%esp
  801c50:	6a 00                	push   $0x0
  801c52:	e8 53 1c 00 00       	call   8038aa <sys_destroy_env>
  801c57:	83 c4 10             	add    $0x10,%esp
}
  801c5a:	90                   	nop
  801c5b:	c9                   	leave  
  801c5c:	c3                   	ret    

00801c5d <exit>:

void
exit(void)
{
  801c5d:	55                   	push   %ebp
  801c5e:	89 e5                	mov    %esp,%ebp
  801c60:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801c63:	e8 a8 1c 00 00       	call   803910 <sys_exit_env>
}
  801c68:	90                   	nop
  801c69:	c9                   	leave  
  801c6a:	c3                   	ret    

00801c6b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801c6b:	55                   	push   %ebp
  801c6c:	89 e5                	mov    %esp,%ebp
  801c6e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801c71:	8d 45 10             	lea    0x10(%ebp),%eax
  801c74:	83 c0 04             	add    $0x4,%eax
  801c77:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801c7a:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801c7f:	85 c0                	test   %eax,%eax
  801c81:	74 16                	je     801c99 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801c83:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801c88:	83 ec 08             	sub    $0x8,%esp
  801c8b:	50                   	push   %eax
  801c8c:	68 d8 52 80 00       	push   $0x8052d8
  801c91:	e8 a3 02 00 00       	call   801f39 <cprintf>
  801c96:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801c99:	a1 04 60 80 00       	mov    0x806004,%eax
  801c9e:	83 ec 0c             	sub    $0xc,%esp
  801ca1:	ff 75 0c             	pushl  0xc(%ebp)
  801ca4:	ff 75 08             	pushl  0x8(%ebp)
  801ca7:	50                   	push   %eax
  801ca8:	68 e0 52 80 00       	push   $0x8052e0
  801cad:	6a 74                	push   $0x74
  801caf:	e8 b2 02 00 00       	call   801f66 <cprintf_colored>
  801cb4:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801cb7:	8b 45 10             	mov    0x10(%ebp),%eax
  801cba:	83 ec 08             	sub    $0x8,%esp
  801cbd:	ff 75 f4             	pushl  -0xc(%ebp)
  801cc0:	50                   	push   %eax
  801cc1:	e8 04 02 00 00       	call   801eca <vcprintf>
  801cc6:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801cc9:	83 ec 08             	sub    $0x8,%esp
  801ccc:	6a 00                	push   $0x0
  801cce:	68 08 53 80 00       	push   $0x805308
  801cd3:	e8 f2 01 00 00       	call   801eca <vcprintf>
  801cd8:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801cdb:	e8 7d ff ff ff       	call   801c5d <exit>

	// should not return here
	while (1) ;
  801ce0:	eb fe                	jmp    801ce0 <_panic+0x75>

00801ce2 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801ce2:	55                   	push   %ebp
  801ce3:	89 e5                	mov    %esp,%ebp
  801ce5:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801ce8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ced:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf6:	39 c2                	cmp    %eax,%edx
  801cf8:	74 14                	je     801d0e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801cfa:	83 ec 04             	sub    $0x4,%esp
  801cfd:	68 0c 53 80 00       	push   $0x80530c
  801d02:	6a 26                	push   $0x26
  801d04:	68 58 53 80 00       	push   $0x805358
  801d09:	e8 5d ff ff ff       	call   801c6b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801d0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801d15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1c:	e9 c5 00 00 00       	jmp    801de6 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801d21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d24:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2e:	01 d0                	add    %edx,%eax
  801d30:	8b 00                	mov    (%eax),%eax
  801d32:	85 c0                	test   %eax,%eax
  801d34:	75 08                	jne    801d3e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801d36:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801d39:	e9 a5 00 00 00       	jmp    801de3 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801d3e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d45:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801d4c:	eb 69                	jmp    801db7 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801d4e:	a1 38 62 94 00       	mov    0x946238,%eax
  801d53:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d59:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d5c:	89 d0                	mov    %edx,%eax
  801d5e:	01 c0                	add    %eax,%eax
  801d60:	01 d0                	add    %edx,%eax
  801d62:	c1 e0 03             	shl    $0x3,%eax
  801d65:	01 c8                	add    %ecx,%eax
  801d67:	8a 40 04             	mov    0x4(%eax),%al
  801d6a:	84 c0                	test   %al,%al
  801d6c:	75 46                	jne    801db4 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801d6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801d73:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d79:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d7c:	89 d0                	mov    %edx,%eax
  801d7e:	01 c0                	add    %eax,%eax
  801d80:	01 d0                	add    %edx,%eax
  801d82:	c1 e0 03             	shl    $0x3,%eax
  801d85:	01 c8                	add    %ecx,%eax
  801d87:	8b 00                	mov    (%eax),%eax
  801d89:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801d8c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d8f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801d94:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801d96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d99:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801da0:	8b 45 08             	mov    0x8(%ebp),%eax
  801da3:	01 c8                	add    %ecx,%eax
  801da5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801da7:	39 c2                	cmp    %eax,%edx
  801da9:	75 09                	jne    801db4 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801dab:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801db2:	eb 15                	jmp    801dc9 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801db4:	ff 45 e8             	incl   -0x18(%ebp)
  801db7:	a1 38 62 94 00       	mov    0x946238,%eax
  801dbc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801dc2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc5:	39 c2                	cmp    %eax,%edx
  801dc7:	77 85                	ja     801d4e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801dc9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801dcd:	75 14                	jne    801de3 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801dcf:	83 ec 04             	sub    $0x4,%esp
  801dd2:	68 64 53 80 00       	push   $0x805364
  801dd7:	6a 3a                	push   $0x3a
  801dd9:	68 58 53 80 00       	push   $0x805358
  801dde:	e8 88 fe ff ff       	call   801c6b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801de3:	ff 45 f0             	incl   -0x10(%ebp)
  801de6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801dec:	0f 8c 2f ff ff ff    	jl     801d21 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801df2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801df9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e00:	eb 26                	jmp    801e28 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e02:	a1 38 62 94 00       	mov    0x946238,%eax
  801e07:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e0d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e10:	89 d0                	mov    %edx,%eax
  801e12:	01 c0                	add    %eax,%eax
  801e14:	01 d0                	add    %edx,%eax
  801e16:	c1 e0 03             	shl    $0x3,%eax
  801e19:	01 c8                	add    %ecx,%eax
  801e1b:	8a 40 04             	mov    0x4(%eax),%al
  801e1e:	3c 01                	cmp    $0x1,%al
  801e20:	75 03                	jne    801e25 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801e22:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e25:	ff 45 e0             	incl   -0x20(%ebp)
  801e28:	a1 38 62 94 00       	mov    0x946238,%eax
  801e2d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e33:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e36:	39 c2                	cmp    %eax,%edx
  801e38:	77 c8                	ja     801e02 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801e3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801e40:	74 14                	je     801e56 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801e42:	83 ec 04             	sub    $0x4,%esp
  801e45:	68 b8 53 80 00       	push   $0x8053b8
  801e4a:	6a 44                	push   $0x44
  801e4c:	68 58 53 80 00       	push   $0x805358
  801e51:	e8 15 fe ff ff       	call   801c6b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801e56:	90                   	nop
  801e57:	c9                   	leave  
  801e58:	c3                   	ret    

00801e59 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801e59:	55                   	push   %ebp
  801e5a:	89 e5                	mov    %esp,%ebp
  801e5c:	53                   	push   %ebx
  801e5d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801e60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e63:	8b 00                	mov    (%eax),%eax
  801e65:	8d 48 01             	lea    0x1(%eax),%ecx
  801e68:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e6b:	89 0a                	mov    %ecx,(%edx)
  801e6d:	8b 55 08             	mov    0x8(%ebp),%edx
  801e70:	88 d1                	mov    %dl,%cl
  801e72:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e75:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801e79:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e7c:	8b 00                	mov    (%eax),%eax
  801e7e:	3d ff 00 00 00       	cmp    $0xff,%eax
  801e83:	75 30                	jne    801eb5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801e85:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801e8b:	a0 40 62 94 00       	mov    0x946240,%al
  801e90:	0f b6 c0             	movzbl %al,%eax
  801e93:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801e96:	8b 09                	mov    (%ecx),%ecx
  801e98:	89 cb                	mov    %ecx,%ebx
  801e9a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801e9d:	83 c1 08             	add    $0x8,%ecx
  801ea0:	52                   	push   %edx
  801ea1:	50                   	push   %eax
  801ea2:	53                   	push   %ebx
  801ea3:	51                   	push   %ecx
  801ea4:	e8 79 17 00 00       	call   803622 <sys_cputs>
  801ea9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801eac:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eaf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801eb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eb8:	8b 40 04             	mov    0x4(%eax),%eax
  801ebb:	8d 50 01             	lea    0x1(%eax),%edx
  801ebe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ec1:	89 50 04             	mov    %edx,0x4(%eax)
}
  801ec4:	90                   	nop
  801ec5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ec8:	c9                   	leave  
  801ec9:	c3                   	ret    

00801eca <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801eca:	55                   	push   %ebp
  801ecb:	89 e5                	mov    %esp,%ebp
  801ecd:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801ed3:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801eda:	00 00 00 
	b.cnt = 0;
  801edd:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801ee4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801ee7:	ff 75 0c             	pushl  0xc(%ebp)
  801eea:	ff 75 08             	pushl  0x8(%ebp)
  801eed:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801ef3:	50                   	push   %eax
  801ef4:	68 59 1e 80 00       	push   $0x801e59
  801ef9:	e8 5a 02 00 00       	call   802158 <vprintfmt>
  801efe:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f01:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f07:	a0 40 62 94 00       	mov    0x946240,%al
  801f0c:	0f b6 c0             	movzbl %al,%eax
  801f0f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801f15:	52                   	push   %edx
  801f16:	50                   	push   %eax
  801f17:	51                   	push   %ecx
  801f18:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f1e:	83 c0 08             	add    $0x8,%eax
  801f21:	50                   	push   %eax
  801f22:	e8 fb 16 00 00       	call   803622 <sys_cputs>
  801f27:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801f2a:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801f31:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
  801f3c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f3f:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801f46:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f49:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4f:	83 ec 08             	sub    $0x8,%esp
  801f52:	ff 75 f4             	pushl  -0xc(%ebp)
  801f55:	50                   	push   %eax
  801f56:	e8 6f ff ff ff       	call   801eca <vcprintf>
  801f5b:	83 c4 10             	add    $0x10,%esp
  801f5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f64:	c9                   	leave  
  801f65:	c3                   	ret    

00801f66 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801f66:	55                   	push   %ebp
  801f67:	89 e5                	mov    %esp,%ebp
  801f69:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f6c:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801f73:	8b 45 08             	mov    0x8(%ebp),%eax
  801f76:	c1 e0 08             	shl    $0x8,%eax
  801f79:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801f7e:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f81:	83 c0 04             	add    $0x4,%eax
  801f84:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801f87:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8a:	83 ec 08             	sub    $0x8,%esp
  801f8d:	ff 75 f4             	pushl  -0xc(%ebp)
  801f90:	50                   	push   %eax
  801f91:	e8 34 ff ff ff       	call   801eca <vcprintf>
  801f96:	83 c4 10             	add    $0x10,%esp
  801f99:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801f9c:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801fa3:	07 00 00 

	return cnt;
  801fa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fa9:	c9                   	leave  
  801faa:	c3                   	ret    

00801fab <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801fab:	55                   	push   %ebp
  801fac:	89 e5                	mov    %esp,%ebp
  801fae:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801fb1:	e8 b0 16 00 00       	call   803666 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801fb6:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbf:	83 ec 08             	sub    $0x8,%esp
  801fc2:	ff 75 f4             	pushl  -0xc(%ebp)
  801fc5:	50                   	push   %eax
  801fc6:	e8 ff fe ff ff       	call   801eca <vcprintf>
  801fcb:	83 c4 10             	add    $0x10,%esp
  801fce:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801fd1:	e8 aa 16 00 00       	call   803680 <sys_unlock_cons>
	return cnt;
  801fd6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fd9:	c9                   	leave  
  801fda:	c3                   	ret    

00801fdb <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801fdb:	55                   	push   %ebp
  801fdc:	89 e5                	mov    %esp,%ebp
  801fde:	53                   	push   %ebx
  801fdf:	83 ec 14             	sub    $0x14,%esp
  801fe2:	8b 45 10             	mov    0x10(%ebp),%eax
  801fe5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801fe8:	8b 45 14             	mov    0x14(%ebp),%eax
  801feb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801fee:	8b 45 18             	mov    0x18(%ebp),%eax
  801ff1:	ba 00 00 00 00       	mov    $0x0,%edx
  801ff6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801ff9:	77 55                	ja     802050 <printnum+0x75>
  801ffb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801ffe:	72 05                	jb     802005 <printnum+0x2a>
  802000:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802003:	77 4b                	ja     802050 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802005:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802008:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80200b:	8b 45 18             	mov    0x18(%ebp),%eax
  80200e:	ba 00 00 00 00       	mov    $0x0,%edx
  802013:	52                   	push   %edx
  802014:	50                   	push   %eax
  802015:	ff 75 f4             	pushl  -0xc(%ebp)
  802018:	ff 75 f0             	pushl  -0x10(%ebp)
  80201b:	e8 f8 22 00 00       	call   804318 <__udivdi3>
  802020:	83 c4 10             	add    $0x10,%esp
  802023:	83 ec 04             	sub    $0x4,%esp
  802026:	ff 75 20             	pushl  0x20(%ebp)
  802029:	53                   	push   %ebx
  80202a:	ff 75 18             	pushl  0x18(%ebp)
  80202d:	52                   	push   %edx
  80202e:	50                   	push   %eax
  80202f:	ff 75 0c             	pushl  0xc(%ebp)
  802032:	ff 75 08             	pushl  0x8(%ebp)
  802035:	e8 a1 ff ff ff       	call   801fdb <printnum>
  80203a:	83 c4 20             	add    $0x20,%esp
  80203d:	eb 1a                	jmp    802059 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80203f:	83 ec 08             	sub    $0x8,%esp
  802042:	ff 75 0c             	pushl  0xc(%ebp)
  802045:	ff 75 20             	pushl  0x20(%ebp)
  802048:	8b 45 08             	mov    0x8(%ebp),%eax
  80204b:	ff d0                	call   *%eax
  80204d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802050:	ff 4d 1c             	decl   0x1c(%ebp)
  802053:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802057:	7f e6                	jg     80203f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802059:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80205c:	bb 00 00 00 00       	mov    $0x0,%ebx
  802061:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802064:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802067:	53                   	push   %ebx
  802068:	51                   	push   %ecx
  802069:	52                   	push   %edx
  80206a:	50                   	push   %eax
  80206b:	e8 b8 23 00 00       	call   804428 <__umoddi3>
  802070:	83 c4 10             	add    $0x10,%esp
  802073:	05 34 56 80 00       	add    $0x805634,%eax
  802078:	8a 00                	mov    (%eax),%al
  80207a:	0f be c0             	movsbl %al,%eax
  80207d:	83 ec 08             	sub    $0x8,%esp
  802080:	ff 75 0c             	pushl  0xc(%ebp)
  802083:	50                   	push   %eax
  802084:	8b 45 08             	mov    0x8(%ebp),%eax
  802087:	ff d0                	call   *%eax
  802089:	83 c4 10             	add    $0x10,%esp
}
  80208c:	90                   	nop
  80208d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802090:	c9                   	leave  
  802091:	c3                   	ret    

00802092 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802092:	55                   	push   %ebp
  802093:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802095:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802099:	7e 1c                	jle    8020b7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80209b:	8b 45 08             	mov    0x8(%ebp),%eax
  80209e:	8b 00                	mov    (%eax),%eax
  8020a0:	8d 50 08             	lea    0x8(%eax),%edx
  8020a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a6:	89 10                	mov    %edx,(%eax)
  8020a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ab:	8b 00                	mov    (%eax),%eax
  8020ad:	83 e8 08             	sub    $0x8,%eax
  8020b0:	8b 50 04             	mov    0x4(%eax),%edx
  8020b3:	8b 00                	mov    (%eax),%eax
  8020b5:	eb 40                	jmp    8020f7 <getuint+0x65>
	else if (lflag)
  8020b7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020bb:	74 1e                	je     8020db <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8020bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c0:	8b 00                	mov    (%eax),%eax
  8020c2:	8d 50 04             	lea    0x4(%eax),%edx
  8020c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c8:	89 10                	mov    %edx,(%eax)
  8020ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8020cd:	8b 00                	mov    (%eax),%eax
  8020cf:	83 e8 04             	sub    $0x4,%eax
  8020d2:	8b 00                	mov    (%eax),%eax
  8020d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d9:	eb 1c                	jmp    8020f7 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8020db:	8b 45 08             	mov    0x8(%ebp),%eax
  8020de:	8b 00                	mov    (%eax),%eax
  8020e0:	8d 50 04             	lea    0x4(%eax),%edx
  8020e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e6:	89 10                	mov    %edx,(%eax)
  8020e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020eb:	8b 00                	mov    (%eax),%eax
  8020ed:	83 e8 04             	sub    $0x4,%eax
  8020f0:	8b 00                	mov    (%eax),%eax
  8020f2:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8020f7:	5d                   	pop    %ebp
  8020f8:	c3                   	ret    

008020f9 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8020f9:	55                   	push   %ebp
  8020fa:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8020fc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802100:	7e 1c                	jle    80211e <getint+0x25>
		return va_arg(*ap, long long);
  802102:	8b 45 08             	mov    0x8(%ebp),%eax
  802105:	8b 00                	mov    (%eax),%eax
  802107:	8d 50 08             	lea    0x8(%eax),%edx
  80210a:	8b 45 08             	mov    0x8(%ebp),%eax
  80210d:	89 10                	mov    %edx,(%eax)
  80210f:	8b 45 08             	mov    0x8(%ebp),%eax
  802112:	8b 00                	mov    (%eax),%eax
  802114:	83 e8 08             	sub    $0x8,%eax
  802117:	8b 50 04             	mov    0x4(%eax),%edx
  80211a:	8b 00                	mov    (%eax),%eax
  80211c:	eb 38                	jmp    802156 <getint+0x5d>
	else if (lflag)
  80211e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802122:	74 1a                	je     80213e <getint+0x45>
		return va_arg(*ap, long);
  802124:	8b 45 08             	mov    0x8(%ebp),%eax
  802127:	8b 00                	mov    (%eax),%eax
  802129:	8d 50 04             	lea    0x4(%eax),%edx
  80212c:	8b 45 08             	mov    0x8(%ebp),%eax
  80212f:	89 10                	mov    %edx,(%eax)
  802131:	8b 45 08             	mov    0x8(%ebp),%eax
  802134:	8b 00                	mov    (%eax),%eax
  802136:	83 e8 04             	sub    $0x4,%eax
  802139:	8b 00                	mov    (%eax),%eax
  80213b:	99                   	cltd   
  80213c:	eb 18                	jmp    802156 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80213e:	8b 45 08             	mov    0x8(%ebp),%eax
  802141:	8b 00                	mov    (%eax),%eax
  802143:	8d 50 04             	lea    0x4(%eax),%edx
  802146:	8b 45 08             	mov    0x8(%ebp),%eax
  802149:	89 10                	mov    %edx,(%eax)
  80214b:	8b 45 08             	mov    0x8(%ebp),%eax
  80214e:	8b 00                	mov    (%eax),%eax
  802150:	83 e8 04             	sub    $0x4,%eax
  802153:	8b 00                	mov    (%eax),%eax
  802155:	99                   	cltd   
}
  802156:	5d                   	pop    %ebp
  802157:	c3                   	ret    

00802158 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802158:	55                   	push   %ebp
  802159:	89 e5                	mov    %esp,%ebp
  80215b:	56                   	push   %esi
  80215c:	53                   	push   %ebx
  80215d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802160:	eb 17                	jmp    802179 <vprintfmt+0x21>
			if (ch == '\0')
  802162:	85 db                	test   %ebx,%ebx
  802164:	0f 84 c1 03 00 00    	je     80252b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80216a:	83 ec 08             	sub    $0x8,%esp
  80216d:	ff 75 0c             	pushl  0xc(%ebp)
  802170:	53                   	push   %ebx
  802171:	8b 45 08             	mov    0x8(%ebp),%eax
  802174:	ff d0                	call   *%eax
  802176:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802179:	8b 45 10             	mov    0x10(%ebp),%eax
  80217c:	8d 50 01             	lea    0x1(%eax),%edx
  80217f:	89 55 10             	mov    %edx,0x10(%ebp)
  802182:	8a 00                	mov    (%eax),%al
  802184:	0f b6 d8             	movzbl %al,%ebx
  802187:	83 fb 25             	cmp    $0x25,%ebx
  80218a:	75 d6                	jne    802162 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80218c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802190:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802197:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80219e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8021a5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8021ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8021af:	8d 50 01             	lea    0x1(%eax),%edx
  8021b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8021b5:	8a 00                	mov    (%eax),%al
  8021b7:	0f b6 d8             	movzbl %al,%ebx
  8021ba:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8021bd:	83 f8 5b             	cmp    $0x5b,%eax
  8021c0:	0f 87 3d 03 00 00    	ja     802503 <vprintfmt+0x3ab>
  8021c6:	8b 04 85 58 56 80 00 	mov    0x805658(,%eax,4),%eax
  8021cd:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8021cf:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8021d3:	eb d7                	jmp    8021ac <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8021d5:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8021d9:	eb d1                	jmp    8021ac <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8021db:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8021e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021e5:	89 d0                	mov    %edx,%eax
  8021e7:	c1 e0 02             	shl    $0x2,%eax
  8021ea:	01 d0                	add    %edx,%eax
  8021ec:	01 c0                	add    %eax,%eax
  8021ee:	01 d8                	add    %ebx,%eax
  8021f0:	83 e8 30             	sub    $0x30,%eax
  8021f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8021f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8021f9:	8a 00                	mov    (%eax),%al
  8021fb:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8021fe:	83 fb 2f             	cmp    $0x2f,%ebx
  802201:	7e 3e                	jle    802241 <vprintfmt+0xe9>
  802203:	83 fb 39             	cmp    $0x39,%ebx
  802206:	7f 39                	jg     802241 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802208:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80220b:	eb d5                	jmp    8021e2 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80220d:	8b 45 14             	mov    0x14(%ebp),%eax
  802210:	83 c0 04             	add    $0x4,%eax
  802213:	89 45 14             	mov    %eax,0x14(%ebp)
  802216:	8b 45 14             	mov    0x14(%ebp),%eax
  802219:	83 e8 04             	sub    $0x4,%eax
  80221c:	8b 00                	mov    (%eax),%eax
  80221e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802221:	eb 1f                	jmp    802242 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802223:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802227:	79 83                	jns    8021ac <vprintfmt+0x54>
				width = 0;
  802229:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802230:	e9 77 ff ff ff       	jmp    8021ac <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802235:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80223c:	e9 6b ff ff ff       	jmp    8021ac <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802241:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802242:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802246:	0f 89 60 ff ff ff    	jns    8021ac <vprintfmt+0x54>
				width = precision, precision = -1;
  80224c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80224f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802252:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802259:	e9 4e ff ff ff       	jmp    8021ac <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80225e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802261:	e9 46 ff ff ff       	jmp    8021ac <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802266:	8b 45 14             	mov    0x14(%ebp),%eax
  802269:	83 c0 04             	add    $0x4,%eax
  80226c:	89 45 14             	mov    %eax,0x14(%ebp)
  80226f:	8b 45 14             	mov    0x14(%ebp),%eax
  802272:	83 e8 04             	sub    $0x4,%eax
  802275:	8b 00                	mov    (%eax),%eax
  802277:	83 ec 08             	sub    $0x8,%esp
  80227a:	ff 75 0c             	pushl  0xc(%ebp)
  80227d:	50                   	push   %eax
  80227e:	8b 45 08             	mov    0x8(%ebp),%eax
  802281:	ff d0                	call   *%eax
  802283:	83 c4 10             	add    $0x10,%esp
			break;
  802286:	e9 9b 02 00 00       	jmp    802526 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80228b:	8b 45 14             	mov    0x14(%ebp),%eax
  80228e:	83 c0 04             	add    $0x4,%eax
  802291:	89 45 14             	mov    %eax,0x14(%ebp)
  802294:	8b 45 14             	mov    0x14(%ebp),%eax
  802297:	83 e8 04             	sub    $0x4,%eax
  80229a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80229c:	85 db                	test   %ebx,%ebx
  80229e:	79 02                	jns    8022a2 <vprintfmt+0x14a>
				err = -err;
  8022a0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8022a2:	83 fb 64             	cmp    $0x64,%ebx
  8022a5:	7f 0b                	jg     8022b2 <vprintfmt+0x15a>
  8022a7:	8b 34 9d a0 54 80 00 	mov    0x8054a0(,%ebx,4),%esi
  8022ae:	85 f6                	test   %esi,%esi
  8022b0:	75 19                	jne    8022cb <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8022b2:	53                   	push   %ebx
  8022b3:	68 45 56 80 00       	push   $0x805645
  8022b8:	ff 75 0c             	pushl  0xc(%ebp)
  8022bb:	ff 75 08             	pushl  0x8(%ebp)
  8022be:	e8 70 02 00 00       	call   802533 <printfmt>
  8022c3:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8022c6:	e9 5b 02 00 00       	jmp    802526 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8022cb:	56                   	push   %esi
  8022cc:	68 4e 56 80 00       	push   $0x80564e
  8022d1:	ff 75 0c             	pushl  0xc(%ebp)
  8022d4:	ff 75 08             	pushl  0x8(%ebp)
  8022d7:	e8 57 02 00 00       	call   802533 <printfmt>
  8022dc:	83 c4 10             	add    $0x10,%esp
			break;
  8022df:	e9 42 02 00 00       	jmp    802526 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8022e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8022e7:	83 c0 04             	add    $0x4,%eax
  8022ea:	89 45 14             	mov    %eax,0x14(%ebp)
  8022ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f0:	83 e8 04             	sub    $0x4,%eax
  8022f3:	8b 30                	mov    (%eax),%esi
  8022f5:	85 f6                	test   %esi,%esi
  8022f7:	75 05                	jne    8022fe <vprintfmt+0x1a6>
				p = "(null)";
  8022f9:	be 51 56 80 00       	mov    $0x805651,%esi
			if (width > 0 && padc != '-')
  8022fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802302:	7e 6d                	jle    802371 <vprintfmt+0x219>
  802304:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802308:	74 67                	je     802371 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80230a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230d:	83 ec 08             	sub    $0x8,%esp
  802310:	50                   	push   %eax
  802311:	56                   	push   %esi
  802312:	e8 1e 03 00 00       	call   802635 <strnlen>
  802317:	83 c4 10             	add    $0x10,%esp
  80231a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80231d:	eb 16                	jmp    802335 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80231f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802323:	83 ec 08             	sub    $0x8,%esp
  802326:	ff 75 0c             	pushl  0xc(%ebp)
  802329:	50                   	push   %eax
  80232a:	8b 45 08             	mov    0x8(%ebp),%eax
  80232d:	ff d0                	call   *%eax
  80232f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802332:	ff 4d e4             	decl   -0x1c(%ebp)
  802335:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802339:	7f e4                	jg     80231f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80233b:	eb 34                	jmp    802371 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80233d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802341:	74 1c                	je     80235f <vprintfmt+0x207>
  802343:	83 fb 1f             	cmp    $0x1f,%ebx
  802346:	7e 05                	jle    80234d <vprintfmt+0x1f5>
  802348:	83 fb 7e             	cmp    $0x7e,%ebx
  80234b:	7e 12                	jle    80235f <vprintfmt+0x207>
					putch('?', putdat);
  80234d:	83 ec 08             	sub    $0x8,%esp
  802350:	ff 75 0c             	pushl  0xc(%ebp)
  802353:	6a 3f                	push   $0x3f
  802355:	8b 45 08             	mov    0x8(%ebp),%eax
  802358:	ff d0                	call   *%eax
  80235a:	83 c4 10             	add    $0x10,%esp
  80235d:	eb 0f                	jmp    80236e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80235f:	83 ec 08             	sub    $0x8,%esp
  802362:	ff 75 0c             	pushl  0xc(%ebp)
  802365:	53                   	push   %ebx
  802366:	8b 45 08             	mov    0x8(%ebp),%eax
  802369:	ff d0                	call   *%eax
  80236b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80236e:	ff 4d e4             	decl   -0x1c(%ebp)
  802371:	89 f0                	mov    %esi,%eax
  802373:	8d 70 01             	lea    0x1(%eax),%esi
  802376:	8a 00                	mov    (%eax),%al
  802378:	0f be d8             	movsbl %al,%ebx
  80237b:	85 db                	test   %ebx,%ebx
  80237d:	74 24                	je     8023a3 <vprintfmt+0x24b>
  80237f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802383:	78 b8                	js     80233d <vprintfmt+0x1e5>
  802385:	ff 4d e0             	decl   -0x20(%ebp)
  802388:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80238c:	79 af                	jns    80233d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80238e:	eb 13                	jmp    8023a3 <vprintfmt+0x24b>
				putch(' ', putdat);
  802390:	83 ec 08             	sub    $0x8,%esp
  802393:	ff 75 0c             	pushl  0xc(%ebp)
  802396:	6a 20                	push   $0x20
  802398:	8b 45 08             	mov    0x8(%ebp),%eax
  80239b:	ff d0                	call   *%eax
  80239d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8023a0:	ff 4d e4             	decl   -0x1c(%ebp)
  8023a3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023a7:	7f e7                	jg     802390 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8023a9:	e9 78 01 00 00       	jmp    802526 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8023ae:	83 ec 08             	sub    $0x8,%esp
  8023b1:	ff 75 e8             	pushl  -0x18(%ebp)
  8023b4:	8d 45 14             	lea    0x14(%ebp),%eax
  8023b7:	50                   	push   %eax
  8023b8:	e8 3c fd ff ff       	call   8020f9 <getint>
  8023bd:	83 c4 10             	add    $0x10,%esp
  8023c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023c3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8023c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023cc:	85 d2                	test   %edx,%edx
  8023ce:	79 23                	jns    8023f3 <vprintfmt+0x29b>
				putch('-', putdat);
  8023d0:	83 ec 08             	sub    $0x8,%esp
  8023d3:	ff 75 0c             	pushl  0xc(%ebp)
  8023d6:	6a 2d                	push   $0x2d
  8023d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023db:	ff d0                	call   *%eax
  8023dd:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8023e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023e6:	f7 d8                	neg    %eax
  8023e8:	83 d2 00             	adc    $0x0,%edx
  8023eb:	f7 da                	neg    %edx
  8023ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8023f3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8023fa:	e9 bc 00 00 00       	jmp    8024bb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8023ff:	83 ec 08             	sub    $0x8,%esp
  802402:	ff 75 e8             	pushl  -0x18(%ebp)
  802405:	8d 45 14             	lea    0x14(%ebp),%eax
  802408:	50                   	push   %eax
  802409:	e8 84 fc ff ff       	call   802092 <getuint>
  80240e:	83 c4 10             	add    $0x10,%esp
  802411:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802414:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802417:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80241e:	e9 98 00 00 00       	jmp    8024bb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802423:	83 ec 08             	sub    $0x8,%esp
  802426:	ff 75 0c             	pushl  0xc(%ebp)
  802429:	6a 58                	push   $0x58
  80242b:	8b 45 08             	mov    0x8(%ebp),%eax
  80242e:	ff d0                	call   *%eax
  802430:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802433:	83 ec 08             	sub    $0x8,%esp
  802436:	ff 75 0c             	pushl  0xc(%ebp)
  802439:	6a 58                	push   $0x58
  80243b:	8b 45 08             	mov    0x8(%ebp),%eax
  80243e:	ff d0                	call   *%eax
  802440:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802443:	83 ec 08             	sub    $0x8,%esp
  802446:	ff 75 0c             	pushl  0xc(%ebp)
  802449:	6a 58                	push   $0x58
  80244b:	8b 45 08             	mov    0x8(%ebp),%eax
  80244e:	ff d0                	call   *%eax
  802450:	83 c4 10             	add    $0x10,%esp
			break;
  802453:	e9 ce 00 00 00       	jmp    802526 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802458:	83 ec 08             	sub    $0x8,%esp
  80245b:	ff 75 0c             	pushl  0xc(%ebp)
  80245e:	6a 30                	push   $0x30
  802460:	8b 45 08             	mov    0x8(%ebp),%eax
  802463:	ff d0                	call   *%eax
  802465:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802468:	83 ec 08             	sub    $0x8,%esp
  80246b:	ff 75 0c             	pushl  0xc(%ebp)
  80246e:	6a 78                	push   $0x78
  802470:	8b 45 08             	mov    0x8(%ebp),%eax
  802473:	ff d0                	call   *%eax
  802475:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802478:	8b 45 14             	mov    0x14(%ebp),%eax
  80247b:	83 c0 04             	add    $0x4,%eax
  80247e:	89 45 14             	mov    %eax,0x14(%ebp)
  802481:	8b 45 14             	mov    0x14(%ebp),%eax
  802484:	83 e8 04             	sub    $0x4,%eax
  802487:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802489:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80248c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802493:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80249a:	eb 1f                	jmp    8024bb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80249c:	83 ec 08             	sub    $0x8,%esp
  80249f:	ff 75 e8             	pushl  -0x18(%ebp)
  8024a2:	8d 45 14             	lea    0x14(%ebp),%eax
  8024a5:	50                   	push   %eax
  8024a6:	e8 e7 fb ff ff       	call   802092 <getuint>
  8024ab:	83 c4 10             	add    $0x10,%esp
  8024ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024b1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8024b4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8024bb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8024bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024c2:	83 ec 04             	sub    $0x4,%esp
  8024c5:	52                   	push   %edx
  8024c6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024c9:	50                   	push   %eax
  8024ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8024cd:	ff 75 f0             	pushl  -0x10(%ebp)
  8024d0:	ff 75 0c             	pushl  0xc(%ebp)
  8024d3:	ff 75 08             	pushl  0x8(%ebp)
  8024d6:	e8 00 fb ff ff       	call   801fdb <printnum>
  8024db:	83 c4 20             	add    $0x20,%esp
			break;
  8024de:	eb 46                	jmp    802526 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8024e0:	83 ec 08             	sub    $0x8,%esp
  8024e3:	ff 75 0c             	pushl  0xc(%ebp)
  8024e6:	53                   	push   %ebx
  8024e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ea:	ff d0                	call   *%eax
  8024ec:	83 c4 10             	add    $0x10,%esp
			break;
  8024ef:	eb 35                	jmp    802526 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8024f1:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8024f8:	eb 2c                	jmp    802526 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8024fa:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802501:	eb 23                	jmp    802526 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802503:	83 ec 08             	sub    $0x8,%esp
  802506:	ff 75 0c             	pushl  0xc(%ebp)
  802509:	6a 25                	push   $0x25
  80250b:	8b 45 08             	mov    0x8(%ebp),%eax
  80250e:	ff d0                	call   *%eax
  802510:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802513:	ff 4d 10             	decl   0x10(%ebp)
  802516:	eb 03                	jmp    80251b <vprintfmt+0x3c3>
  802518:	ff 4d 10             	decl   0x10(%ebp)
  80251b:	8b 45 10             	mov    0x10(%ebp),%eax
  80251e:	48                   	dec    %eax
  80251f:	8a 00                	mov    (%eax),%al
  802521:	3c 25                	cmp    $0x25,%al
  802523:	75 f3                	jne    802518 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802525:	90                   	nop
		}
	}
  802526:	e9 35 fc ff ff       	jmp    802160 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80252b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80252c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80252f:	5b                   	pop    %ebx
  802530:	5e                   	pop    %esi
  802531:	5d                   	pop    %ebp
  802532:	c3                   	ret    

00802533 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802533:	55                   	push   %ebp
  802534:	89 e5                	mov    %esp,%ebp
  802536:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802539:	8d 45 10             	lea    0x10(%ebp),%eax
  80253c:	83 c0 04             	add    $0x4,%eax
  80253f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802542:	8b 45 10             	mov    0x10(%ebp),%eax
  802545:	ff 75 f4             	pushl  -0xc(%ebp)
  802548:	50                   	push   %eax
  802549:	ff 75 0c             	pushl  0xc(%ebp)
  80254c:	ff 75 08             	pushl  0x8(%ebp)
  80254f:	e8 04 fc ff ff       	call   802158 <vprintfmt>
  802554:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802557:	90                   	nop
  802558:	c9                   	leave  
  802559:	c3                   	ret    

0080255a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80255a:	55                   	push   %ebp
  80255b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80255d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802560:	8b 40 08             	mov    0x8(%eax),%eax
  802563:	8d 50 01             	lea    0x1(%eax),%edx
  802566:	8b 45 0c             	mov    0xc(%ebp),%eax
  802569:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80256c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80256f:	8b 10                	mov    (%eax),%edx
  802571:	8b 45 0c             	mov    0xc(%ebp),%eax
  802574:	8b 40 04             	mov    0x4(%eax),%eax
  802577:	39 c2                	cmp    %eax,%edx
  802579:	73 12                	jae    80258d <sprintputch+0x33>
		*b->buf++ = ch;
  80257b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80257e:	8b 00                	mov    (%eax),%eax
  802580:	8d 48 01             	lea    0x1(%eax),%ecx
  802583:	8b 55 0c             	mov    0xc(%ebp),%edx
  802586:	89 0a                	mov    %ecx,(%edx)
  802588:	8b 55 08             	mov    0x8(%ebp),%edx
  80258b:	88 10                	mov    %dl,(%eax)
}
  80258d:	90                   	nop
  80258e:	5d                   	pop    %ebp
  80258f:	c3                   	ret    

00802590 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802590:	55                   	push   %ebp
  802591:	89 e5                	mov    %esp,%ebp
  802593:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802596:	8b 45 08             	mov    0x8(%ebp),%eax
  802599:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80259c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a5:	01 d0                	add    %edx,%eax
  8025a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025aa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8025b1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025b5:	74 06                	je     8025bd <vsnprintf+0x2d>
  8025b7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025bb:	7f 07                	jg     8025c4 <vsnprintf+0x34>
		return -E_INVAL;
  8025bd:	b8 03 00 00 00       	mov    $0x3,%eax
  8025c2:	eb 20                	jmp    8025e4 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8025c4:	ff 75 14             	pushl  0x14(%ebp)
  8025c7:	ff 75 10             	pushl  0x10(%ebp)
  8025ca:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8025cd:	50                   	push   %eax
  8025ce:	68 5a 25 80 00       	push   $0x80255a
  8025d3:	e8 80 fb ff ff       	call   802158 <vprintfmt>
  8025d8:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8025db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025de:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8025e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8025e4:	c9                   	leave  
  8025e5:	c3                   	ret    

008025e6 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8025e6:	55                   	push   %ebp
  8025e7:	89 e5                	mov    %esp,%ebp
  8025e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8025ec:	8d 45 10             	lea    0x10(%ebp),%eax
  8025ef:	83 c0 04             	add    $0x4,%eax
  8025f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8025f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8025f8:	ff 75 f4             	pushl  -0xc(%ebp)
  8025fb:	50                   	push   %eax
  8025fc:	ff 75 0c             	pushl  0xc(%ebp)
  8025ff:	ff 75 08             	pushl  0x8(%ebp)
  802602:	e8 89 ff ff ff       	call   802590 <vsnprintf>
  802607:	83 c4 10             	add    $0x10,%esp
  80260a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80260d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802610:	c9                   	leave  
  802611:	c3                   	ret    

00802612 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802612:	55                   	push   %ebp
  802613:	89 e5                	mov    %esp,%ebp
  802615:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802618:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80261f:	eb 06                	jmp    802627 <strlen+0x15>
		n++;
  802621:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802624:	ff 45 08             	incl   0x8(%ebp)
  802627:	8b 45 08             	mov    0x8(%ebp),%eax
  80262a:	8a 00                	mov    (%eax),%al
  80262c:	84 c0                	test   %al,%al
  80262e:	75 f1                	jne    802621 <strlen+0xf>
		n++;
	return n;
  802630:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802633:	c9                   	leave  
  802634:	c3                   	ret    

00802635 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802635:	55                   	push   %ebp
  802636:	89 e5                	mov    %esp,%ebp
  802638:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80263b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802642:	eb 09                	jmp    80264d <strnlen+0x18>
		n++;
  802644:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802647:	ff 45 08             	incl   0x8(%ebp)
  80264a:	ff 4d 0c             	decl   0xc(%ebp)
  80264d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802651:	74 09                	je     80265c <strnlen+0x27>
  802653:	8b 45 08             	mov    0x8(%ebp),%eax
  802656:	8a 00                	mov    (%eax),%al
  802658:	84 c0                	test   %al,%al
  80265a:	75 e8                	jne    802644 <strnlen+0xf>
		n++;
	return n;
  80265c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80265f:	c9                   	leave  
  802660:	c3                   	ret    

00802661 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802661:	55                   	push   %ebp
  802662:	89 e5                	mov    %esp,%ebp
  802664:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802667:	8b 45 08             	mov    0x8(%ebp),%eax
  80266a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80266d:	90                   	nop
  80266e:	8b 45 08             	mov    0x8(%ebp),%eax
  802671:	8d 50 01             	lea    0x1(%eax),%edx
  802674:	89 55 08             	mov    %edx,0x8(%ebp)
  802677:	8b 55 0c             	mov    0xc(%ebp),%edx
  80267a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80267d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802680:	8a 12                	mov    (%edx),%dl
  802682:	88 10                	mov    %dl,(%eax)
  802684:	8a 00                	mov    (%eax),%al
  802686:	84 c0                	test   %al,%al
  802688:	75 e4                	jne    80266e <strcpy+0xd>
		/* do nothing */;
	return ret;
  80268a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80268d:	c9                   	leave  
  80268e:	c3                   	ret    

0080268f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80268f:	55                   	push   %ebp
  802690:	89 e5                	mov    %esp,%ebp
  802692:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802695:	8b 45 08             	mov    0x8(%ebp),%eax
  802698:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80269b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026a2:	eb 1f                	jmp    8026c3 <strncpy+0x34>
		*dst++ = *src;
  8026a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a7:	8d 50 01             	lea    0x1(%eax),%edx
  8026aa:	89 55 08             	mov    %edx,0x8(%ebp)
  8026ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026b0:	8a 12                	mov    (%edx),%dl
  8026b2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8026b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026b7:	8a 00                	mov    (%eax),%al
  8026b9:	84 c0                	test   %al,%al
  8026bb:	74 03                	je     8026c0 <strncpy+0x31>
			src++;
  8026bd:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8026c0:	ff 45 fc             	incl   -0x4(%ebp)
  8026c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026c6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8026c9:	72 d9                	jb     8026a4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8026cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8026ce:	c9                   	leave  
  8026cf:	c3                   	ret    

008026d0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8026d0:	55                   	push   %ebp
  8026d1:	89 e5                	mov    %esp,%ebp
  8026d3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8026d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8026dc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026e0:	74 30                	je     802712 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8026e2:	eb 16                	jmp    8026fa <strlcpy+0x2a>
			*dst++ = *src++;
  8026e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e7:	8d 50 01             	lea    0x1(%eax),%edx
  8026ea:	89 55 08             	mov    %edx,0x8(%ebp)
  8026ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026f0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8026f3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8026f6:	8a 12                	mov    (%edx),%dl
  8026f8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8026fa:	ff 4d 10             	decl   0x10(%ebp)
  8026fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802701:	74 09                	je     80270c <strlcpy+0x3c>
  802703:	8b 45 0c             	mov    0xc(%ebp),%eax
  802706:	8a 00                	mov    (%eax),%al
  802708:	84 c0                	test   %al,%al
  80270a:	75 d8                	jne    8026e4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80270c:	8b 45 08             	mov    0x8(%ebp),%eax
  80270f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802712:	8b 55 08             	mov    0x8(%ebp),%edx
  802715:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802718:	29 c2                	sub    %eax,%edx
  80271a:	89 d0                	mov    %edx,%eax
}
  80271c:	c9                   	leave  
  80271d:	c3                   	ret    

0080271e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80271e:	55                   	push   %ebp
  80271f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802721:	eb 06                	jmp    802729 <strcmp+0xb>
		p++, q++;
  802723:	ff 45 08             	incl   0x8(%ebp)
  802726:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802729:	8b 45 08             	mov    0x8(%ebp),%eax
  80272c:	8a 00                	mov    (%eax),%al
  80272e:	84 c0                	test   %al,%al
  802730:	74 0e                	je     802740 <strcmp+0x22>
  802732:	8b 45 08             	mov    0x8(%ebp),%eax
  802735:	8a 10                	mov    (%eax),%dl
  802737:	8b 45 0c             	mov    0xc(%ebp),%eax
  80273a:	8a 00                	mov    (%eax),%al
  80273c:	38 c2                	cmp    %al,%dl
  80273e:	74 e3                	je     802723 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802740:	8b 45 08             	mov    0x8(%ebp),%eax
  802743:	8a 00                	mov    (%eax),%al
  802745:	0f b6 d0             	movzbl %al,%edx
  802748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80274b:	8a 00                	mov    (%eax),%al
  80274d:	0f b6 c0             	movzbl %al,%eax
  802750:	29 c2                	sub    %eax,%edx
  802752:	89 d0                	mov    %edx,%eax
}
  802754:	5d                   	pop    %ebp
  802755:	c3                   	ret    

00802756 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802756:	55                   	push   %ebp
  802757:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802759:	eb 09                	jmp    802764 <strncmp+0xe>
		n--, p++, q++;
  80275b:	ff 4d 10             	decl   0x10(%ebp)
  80275e:	ff 45 08             	incl   0x8(%ebp)
  802761:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802764:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802768:	74 17                	je     802781 <strncmp+0x2b>
  80276a:	8b 45 08             	mov    0x8(%ebp),%eax
  80276d:	8a 00                	mov    (%eax),%al
  80276f:	84 c0                	test   %al,%al
  802771:	74 0e                	je     802781 <strncmp+0x2b>
  802773:	8b 45 08             	mov    0x8(%ebp),%eax
  802776:	8a 10                	mov    (%eax),%dl
  802778:	8b 45 0c             	mov    0xc(%ebp),%eax
  80277b:	8a 00                	mov    (%eax),%al
  80277d:	38 c2                	cmp    %al,%dl
  80277f:	74 da                	je     80275b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802781:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802785:	75 07                	jne    80278e <strncmp+0x38>
		return 0;
  802787:	b8 00 00 00 00       	mov    $0x0,%eax
  80278c:	eb 14                	jmp    8027a2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80278e:	8b 45 08             	mov    0x8(%ebp),%eax
  802791:	8a 00                	mov    (%eax),%al
  802793:	0f b6 d0             	movzbl %al,%edx
  802796:	8b 45 0c             	mov    0xc(%ebp),%eax
  802799:	8a 00                	mov    (%eax),%al
  80279b:	0f b6 c0             	movzbl %al,%eax
  80279e:	29 c2                	sub    %eax,%edx
  8027a0:	89 d0                	mov    %edx,%eax
}
  8027a2:	5d                   	pop    %ebp
  8027a3:	c3                   	ret    

008027a4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8027a4:	55                   	push   %ebp
  8027a5:	89 e5                	mov    %esp,%ebp
  8027a7:	83 ec 04             	sub    $0x4,%esp
  8027aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027ad:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027b0:	eb 12                	jmp    8027c4 <strchr+0x20>
		if (*s == c)
  8027b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b5:	8a 00                	mov    (%eax),%al
  8027b7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8027ba:	75 05                	jne    8027c1 <strchr+0x1d>
			return (char *) s;
  8027bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bf:	eb 11                	jmp    8027d2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8027c1:	ff 45 08             	incl   0x8(%ebp)
  8027c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c7:	8a 00                	mov    (%eax),%al
  8027c9:	84 c0                	test   %al,%al
  8027cb:	75 e5                	jne    8027b2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8027cd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8027d2:	c9                   	leave  
  8027d3:	c3                   	ret    

008027d4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8027d4:	55                   	push   %ebp
  8027d5:	89 e5                	mov    %esp,%ebp
  8027d7:	83 ec 04             	sub    $0x4,%esp
  8027da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027e0:	eb 0d                	jmp    8027ef <strfind+0x1b>
		if (*s == c)
  8027e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e5:	8a 00                	mov    (%eax),%al
  8027e7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8027ea:	74 0e                	je     8027fa <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8027ec:	ff 45 08             	incl   0x8(%ebp)
  8027ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f2:	8a 00                	mov    (%eax),%al
  8027f4:	84 c0                	test   %al,%al
  8027f6:	75 ea                	jne    8027e2 <strfind+0xe>
  8027f8:	eb 01                	jmp    8027fb <strfind+0x27>
		if (*s == c)
			break;
  8027fa:	90                   	nop
	return (char *) s;
  8027fb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027fe:	c9                   	leave  
  8027ff:	c3                   	ret    

00802800 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802800:	55                   	push   %ebp
  802801:	89 e5                	mov    %esp,%ebp
  802803:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80280c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802810:	76 63                	jbe    802875 <memset+0x75>
		uint64 data_block = c;
  802812:	8b 45 0c             	mov    0xc(%ebp),%eax
  802815:	99                   	cltd   
  802816:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802819:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80281c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80281f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802822:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802826:	c1 e0 08             	shl    $0x8,%eax
  802829:	09 45 f0             	or     %eax,-0x10(%ebp)
  80282c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80282f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802832:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802835:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802839:	c1 e0 10             	shl    $0x10,%eax
  80283c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80283f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802842:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802845:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802848:	89 c2                	mov    %eax,%edx
  80284a:	b8 00 00 00 00       	mov    $0x0,%eax
  80284f:	09 45 f0             	or     %eax,-0x10(%ebp)
  802852:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802855:	eb 18                	jmp    80286f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802857:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80285a:	8d 41 08             	lea    0x8(%ecx),%eax
  80285d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802860:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802863:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802866:	89 01                	mov    %eax,(%ecx)
  802868:	89 51 04             	mov    %edx,0x4(%ecx)
  80286b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80286f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802873:	77 e2                	ja     802857 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802875:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802879:	74 23                	je     80289e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80287b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80287e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802881:	eb 0e                	jmp    802891 <memset+0x91>
			*p8++ = (uint8)c;
  802883:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802886:	8d 50 01             	lea    0x1(%eax),%edx
  802889:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80288c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802891:	8b 45 10             	mov    0x10(%ebp),%eax
  802894:	8d 50 ff             	lea    -0x1(%eax),%edx
  802897:	89 55 10             	mov    %edx,0x10(%ebp)
  80289a:	85 c0                	test   %eax,%eax
  80289c:	75 e5                	jne    802883 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80289e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028a1:	c9                   	leave  
  8028a2:	c3                   	ret    

008028a3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8028a3:	55                   	push   %ebp
  8028a4:	89 e5                	mov    %esp,%ebp
  8028a6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8028a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8028af:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8028b5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028b9:	76 24                	jbe    8028df <memcpy+0x3c>
		while(n >= 8){
  8028bb:	eb 1c                	jmp    8028d9 <memcpy+0x36>
			*d64 = *s64;
  8028bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028c0:	8b 50 04             	mov    0x4(%eax),%edx
  8028c3:	8b 00                	mov    (%eax),%eax
  8028c5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8028c8:	89 01                	mov    %eax,(%ecx)
  8028ca:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8028cd:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8028d1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8028d5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8028d9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028dd:	77 de                	ja     8028bd <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8028df:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028e3:	74 31                	je     802916 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8028e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8028eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8028f1:	eb 16                	jmp    802909 <memcpy+0x66>
			*d8++ = *s8++;
  8028f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f6:	8d 50 01             	lea    0x1(%eax),%edx
  8028f9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8028fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028ff:	8d 4a 01             	lea    0x1(%edx),%ecx
  802902:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802905:	8a 12                	mov    (%edx),%dl
  802907:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802909:	8b 45 10             	mov    0x10(%ebp),%eax
  80290c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80290f:	89 55 10             	mov    %edx,0x10(%ebp)
  802912:	85 c0                	test   %eax,%eax
  802914:	75 dd                	jne    8028f3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802916:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802919:	c9                   	leave  
  80291a:	c3                   	ret    

0080291b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80291b:	55                   	push   %ebp
  80291c:	89 e5                	mov    %esp,%ebp
  80291e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802921:	8b 45 0c             	mov    0xc(%ebp),%eax
  802924:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802927:	8b 45 08             	mov    0x8(%ebp),%eax
  80292a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80292d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802930:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802933:	73 50                	jae    802985 <memmove+0x6a>
  802935:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802938:	8b 45 10             	mov    0x10(%ebp),%eax
  80293b:	01 d0                	add    %edx,%eax
  80293d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802940:	76 43                	jbe    802985 <memmove+0x6a>
		s += n;
  802942:	8b 45 10             	mov    0x10(%ebp),%eax
  802945:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802948:	8b 45 10             	mov    0x10(%ebp),%eax
  80294b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80294e:	eb 10                	jmp    802960 <memmove+0x45>
			*--d = *--s;
  802950:	ff 4d f8             	decl   -0x8(%ebp)
  802953:	ff 4d fc             	decl   -0x4(%ebp)
  802956:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802959:	8a 10                	mov    (%eax),%dl
  80295b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80295e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802960:	8b 45 10             	mov    0x10(%ebp),%eax
  802963:	8d 50 ff             	lea    -0x1(%eax),%edx
  802966:	89 55 10             	mov    %edx,0x10(%ebp)
  802969:	85 c0                	test   %eax,%eax
  80296b:	75 e3                	jne    802950 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80296d:	eb 23                	jmp    802992 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80296f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802972:	8d 50 01             	lea    0x1(%eax),%edx
  802975:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802978:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80297b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80297e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802981:	8a 12                	mov    (%edx),%dl
  802983:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802985:	8b 45 10             	mov    0x10(%ebp),%eax
  802988:	8d 50 ff             	lea    -0x1(%eax),%edx
  80298b:	89 55 10             	mov    %edx,0x10(%ebp)
  80298e:	85 c0                	test   %eax,%eax
  802990:	75 dd                	jne    80296f <memmove+0x54>
			*d++ = *s++;

	return dst;
  802992:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802995:	c9                   	leave  
  802996:	c3                   	ret    

00802997 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802997:	55                   	push   %ebp
  802998:	89 e5                	mov    %esp,%ebp
  80299a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80299d:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8029a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029a6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8029a9:	eb 2a                	jmp    8029d5 <memcmp+0x3e>
		if (*s1 != *s2)
  8029ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ae:	8a 10                	mov    (%eax),%dl
  8029b0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029b3:	8a 00                	mov    (%eax),%al
  8029b5:	38 c2                	cmp    %al,%dl
  8029b7:	74 16                	je     8029cf <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8029b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029bc:	8a 00                	mov    (%eax),%al
  8029be:	0f b6 d0             	movzbl %al,%edx
  8029c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029c4:	8a 00                	mov    (%eax),%al
  8029c6:	0f b6 c0             	movzbl %al,%eax
  8029c9:	29 c2                	sub    %eax,%edx
  8029cb:	89 d0                	mov    %edx,%eax
  8029cd:	eb 18                	jmp    8029e7 <memcmp+0x50>
		s1++, s2++;
  8029cf:	ff 45 fc             	incl   -0x4(%ebp)
  8029d2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8029d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8029d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029db:	89 55 10             	mov    %edx,0x10(%ebp)
  8029de:	85 c0                	test   %eax,%eax
  8029e0:	75 c9                	jne    8029ab <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8029e2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8029e7:	c9                   	leave  
  8029e8:	c3                   	ret    

008029e9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8029e9:	55                   	push   %ebp
  8029ea:	89 e5                	mov    %esp,%ebp
  8029ec:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8029ef:	8b 55 08             	mov    0x8(%ebp),%edx
  8029f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f5:	01 d0                	add    %edx,%eax
  8029f7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8029fa:	eb 15                	jmp    802a11 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8029fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ff:	8a 00                	mov    (%eax),%al
  802a01:	0f b6 d0             	movzbl %al,%edx
  802a04:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a07:	0f b6 c0             	movzbl %al,%eax
  802a0a:	39 c2                	cmp    %eax,%edx
  802a0c:	74 0d                	je     802a1b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802a0e:	ff 45 08             	incl   0x8(%ebp)
  802a11:	8b 45 08             	mov    0x8(%ebp),%eax
  802a14:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802a17:	72 e3                	jb     8029fc <memfind+0x13>
  802a19:	eb 01                	jmp    802a1c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802a1b:	90                   	nop
	return (void *) s;
  802a1c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a1f:	c9                   	leave  
  802a20:	c3                   	ret    

00802a21 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802a21:	55                   	push   %ebp
  802a22:	89 e5                	mov    %esp,%ebp
  802a24:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802a27:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802a2e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a35:	eb 03                	jmp    802a3a <strtol+0x19>
		s++;
  802a37:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3d:	8a 00                	mov    (%eax),%al
  802a3f:	3c 20                	cmp    $0x20,%al
  802a41:	74 f4                	je     802a37 <strtol+0x16>
  802a43:	8b 45 08             	mov    0x8(%ebp),%eax
  802a46:	8a 00                	mov    (%eax),%al
  802a48:	3c 09                	cmp    $0x9,%al
  802a4a:	74 eb                	je     802a37 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4f:	8a 00                	mov    (%eax),%al
  802a51:	3c 2b                	cmp    $0x2b,%al
  802a53:	75 05                	jne    802a5a <strtol+0x39>
		s++;
  802a55:	ff 45 08             	incl   0x8(%ebp)
  802a58:	eb 13                	jmp    802a6d <strtol+0x4c>
	else if (*s == '-')
  802a5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5d:	8a 00                	mov    (%eax),%al
  802a5f:	3c 2d                	cmp    $0x2d,%al
  802a61:	75 0a                	jne    802a6d <strtol+0x4c>
		s++, neg = 1;
  802a63:	ff 45 08             	incl   0x8(%ebp)
  802a66:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802a6d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a71:	74 06                	je     802a79 <strtol+0x58>
  802a73:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802a77:	75 20                	jne    802a99 <strtol+0x78>
  802a79:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7c:	8a 00                	mov    (%eax),%al
  802a7e:	3c 30                	cmp    $0x30,%al
  802a80:	75 17                	jne    802a99 <strtol+0x78>
  802a82:	8b 45 08             	mov    0x8(%ebp),%eax
  802a85:	40                   	inc    %eax
  802a86:	8a 00                	mov    (%eax),%al
  802a88:	3c 78                	cmp    $0x78,%al
  802a8a:	75 0d                	jne    802a99 <strtol+0x78>
		s += 2, base = 16;
  802a8c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802a90:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802a97:	eb 28                	jmp    802ac1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802a99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a9d:	75 15                	jne    802ab4 <strtol+0x93>
  802a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa2:	8a 00                	mov    (%eax),%al
  802aa4:	3c 30                	cmp    $0x30,%al
  802aa6:	75 0c                	jne    802ab4 <strtol+0x93>
		s++, base = 8;
  802aa8:	ff 45 08             	incl   0x8(%ebp)
  802aab:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802ab2:	eb 0d                	jmp    802ac1 <strtol+0xa0>
	else if (base == 0)
  802ab4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ab8:	75 07                	jne    802ac1 <strtol+0xa0>
		base = 10;
  802aba:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac4:	8a 00                	mov    (%eax),%al
  802ac6:	3c 2f                	cmp    $0x2f,%al
  802ac8:	7e 19                	jle    802ae3 <strtol+0xc2>
  802aca:	8b 45 08             	mov    0x8(%ebp),%eax
  802acd:	8a 00                	mov    (%eax),%al
  802acf:	3c 39                	cmp    $0x39,%al
  802ad1:	7f 10                	jg     802ae3 <strtol+0xc2>
			dig = *s - '0';
  802ad3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad6:	8a 00                	mov    (%eax),%al
  802ad8:	0f be c0             	movsbl %al,%eax
  802adb:	83 e8 30             	sub    $0x30,%eax
  802ade:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ae1:	eb 42                	jmp    802b25 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae6:	8a 00                	mov    (%eax),%al
  802ae8:	3c 60                	cmp    $0x60,%al
  802aea:	7e 19                	jle    802b05 <strtol+0xe4>
  802aec:	8b 45 08             	mov    0x8(%ebp),%eax
  802aef:	8a 00                	mov    (%eax),%al
  802af1:	3c 7a                	cmp    $0x7a,%al
  802af3:	7f 10                	jg     802b05 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802af5:	8b 45 08             	mov    0x8(%ebp),%eax
  802af8:	8a 00                	mov    (%eax),%al
  802afa:	0f be c0             	movsbl %al,%eax
  802afd:	83 e8 57             	sub    $0x57,%eax
  802b00:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b03:	eb 20                	jmp    802b25 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b05:	8b 45 08             	mov    0x8(%ebp),%eax
  802b08:	8a 00                	mov    (%eax),%al
  802b0a:	3c 40                	cmp    $0x40,%al
  802b0c:	7e 39                	jle    802b47 <strtol+0x126>
  802b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b11:	8a 00                	mov    (%eax),%al
  802b13:	3c 5a                	cmp    $0x5a,%al
  802b15:	7f 30                	jg     802b47 <strtol+0x126>
			dig = *s - 'A' + 10;
  802b17:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1a:	8a 00                	mov    (%eax),%al
  802b1c:	0f be c0             	movsbl %al,%eax
  802b1f:	83 e8 37             	sub    $0x37,%eax
  802b22:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802b25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b28:	3b 45 10             	cmp    0x10(%ebp),%eax
  802b2b:	7d 19                	jge    802b46 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802b2d:	ff 45 08             	incl   0x8(%ebp)
  802b30:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b33:	0f af 45 10          	imul   0x10(%ebp),%eax
  802b37:	89 c2                	mov    %eax,%edx
  802b39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b3c:	01 d0                	add    %edx,%eax
  802b3e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802b41:	e9 7b ff ff ff       	jmp    802ac1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802b46:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802b47:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b4b:	74 08                	je     802b55 <strtol+0x134>
		*endptr = (char *) s;
  802b4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b50:	8b 55 08             	mov    0x8(%ebp),%edx
  802b53:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802b55:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b59:	74 07                	je     802b62 <strtol+0x141>
  802b5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5e:	f7 d8                	neg    %eax
  802b60:	eb 03                	jmp    802b65 <strtol+0x144>
  802b62:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802b65:	c9                   	leave  
  802b66:	c3                   	ret    

00802b67 <ltostr>:

void
ltostr(long value, char *str)
{
  802b67:	55                   	push   %ebp
  802b68:	89 e5                	mov    %esp,%ebp
  802b6a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802b6d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802b74:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802b7b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b7f:	79 13                	jns    802b94 <ltostr+0x2d>
	{
		neg = 1;
  802b81:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802b88:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b8b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802b8e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802b91:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802b94:	8b 45 08             	mov    0x8(%ebp),%eax
  802b97:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802b9c:	99                   	cltd   
  802b9d:	f7 f9                	idiv   %ecx
  802b9f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802ba2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ba5:	8d 50 01             	lea    0x1(%eax),%edx
  802ba8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bab:	89 c2                	mov    %eax,%edx
  802bad:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bb0:	01 d0                	add    %edx,%eax
  802bb2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bb5:	83 c2 30             	add    $0x30,%edx
  802bb8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802bba:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802bbd:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802bc2:	f7 e9                	imul   %ecx
  802bc4:	c1 fa 02             	sar    $0x2,%edx
  802bc7:	89 c8                	mov    %ecx,%eax
  802bc9:	c1 f8 1f             	sar    $0x1f,%eax
  802bcc:	29 c2                	sub    %eax,%edx
  802bce:	89 d0                	mov    %edx,%eax
  802bd0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802bd3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bd7:	75 bb                	jne    802b94 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802bd9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802be0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802be3:	48                   	dec    %eax
  802be4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802be7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802beb:	74 3d                	je     802c2a <ltostr+0xc3>
		start = 1 ;
  802bed:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802bf4:	eb 34                	jmp    802c2a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802bf6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bfc:	01 d0                	add    %edx,%eax
  802bfe:	8a 00                	mov    (%eax),%al
  802c00:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c06:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c09:	01 c2                	add    %eax,%edx
  802c0b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c11:	01 c8                	add    %ecx,%eax
  802c13:	8a 00                	mov    (%eax),%al
  802c15:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802c17:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1d:	01 c2                	add    %eax,%edx
  802c1f:	8a 45 eb             	mov    -0x15(%ebp),%al
  802c22:	88 02                	mov    %al,(%edx)
		start++ ;
  802c24:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802c27:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802c2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c2d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c30:	7c c4                	jl     802bf6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802c32:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802c35:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c38:	01 d0                	add    %edx,%eax
  802c3a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802c3d:	90                   	nop
  802c3e:	c9                   	leave  
  802c3f:	c3                   	ret    

00802c40 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802c40:	55                   	push   %ebp
  802c41:	89 e5                	mov    %esp,%ebp
  802c43:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802c46:	ff 75 08             	pushl  0x8(%ebp)
  802c49:	e8 c4 f9 ff ff       	call   802612 <strlen>
  802c4e:	83 c4 04             	add    $0x4,%esp
  802c51:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802c54:	ff 75 0c             	pushl  0xc(%ebp)
  802c57:	e8 b6 f9 ff ff       	call   802612 <strlen>
  802c5c:	83 c4 04             	add    $0x4,%esp
  802c5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802c62:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802c69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c70:	eb 17                	jmp    802c89 <strcconcat+0x49>
		final[s] = str1[s] ;
  802c72:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c75:	8b 45 10             	mov    0x10(%ebp),%eax
  802c78:	01 c2                	add    %eax,%edx
  802c7a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c80:	01 c8                	add    %ecx,%eax
  802c82:	8a 00                	mov    (%eax),%al
  802c84:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802c86:	ff 45 fc             	incl   -0x4(%ebp)
  802c89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c8c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c8f:	7c e1                	jl     802c72 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802c91:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802c98:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802c9f:	eb 1f                	jmp    802cc0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802ca1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ca4:	8d 50 01             	lea    0x1(%eax),%edx
  802ca7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802caa:	89 c2                	mov    %eax,%edx
  802cac:	8b 45 10             	mov    0x10(%ebp),%eax
  802caf:	01 c2                	add    %eax,%edx
  802cb1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802cb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cb7:	01 c8                	add    %ecx,%eax
  802cb9:	8a 00                	mov    (%eax),%al
  802cbb:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802cbd:	ff 45 f8             	incl   -0x8(%ebp)
  802cc0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cc3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cc6:	7c d9                	jl     802ca1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802cc8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ccb:	8b 45 10             	mov    0x10(%ebp),%eax
  802cce:	01 d0                	add    %edx,%eax
  802cd0:	c6 00 00             	movb   $0x0,(%eax)
}
  802cd3:	90                   	nop
  802cd4:	c9                   	leave  
  802cd5:	c3                   	ret    

00802cd6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802cd6:	55                   	push   %ebp
  802cd7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802cd9:	8b 45 14             	mov    0x14(%ebp),%eax
  802cdc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802ce2:	8b 45 14             	mov    0x14(%ebp),%eax
  802ce5:	8b 00                	mov    (%eax),%eax
  802ce7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802cee:	8b 45 10             	mov    0x10(%ebp),%eax
  802cf1:	01 d0                	add    %edx,%eax
  802cf3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802cf9:	eb 0c                	jmp    802d07 <strsplit+0x31>
			*string++ = 0;
  802cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfe:	8d 50 01             	lea    0x1(%eax),%edx
  802d01:	89 55 08             	mov    %edx,0x8(%ebp)
  802d04:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d07:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0a:	8a 00                	mov    (%eax),%al
  802d0c:	84 c0                	test   %al,%al
  802d0e:	74 18                	je     802d28 <strsplit+0x52>
  802d10:	8b 45 08             	mov    0x8(%ebp),%eax
  802d13:	8a 00                	mov    (%eax),%al
  802d15:	0f be c0             	movsbl %al,%eax
  802d18:	50                   	push   %eax
  802d19:	ff 75 0c             	pushl  0xc(%ebp)
  802d1c:	e8 83 fa ff ff       	call   8027a4 <strchr>
  802d21:	83 c4 08             	add    $0x8,%esp
  802d24:	85 c0                	test   %eax,%eax
  802d26:	75 d3                	jne    802cfb <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802d28:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2b:	8a 00                	mov    (%eax),%al
  802d2d:	84 c0                	test   %al,%al
  802d2f:	74 5a                	je     802d8b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802d31:	8b 45 14             	mov    0x14(%ebp),%eax
  802d34:	8b 00                	mov    (%eax),%eax
  802d36:	83 f8 0f             	cmp    $0xf,%eax
  802d39:	75 07                	jne    802d42 <strsplit+0x6c>
		{
			return 0;
  802d3b:	b8 00 00 00 00       	mov    $0x0,%eax
  802d40:	eb 66                	jmp    802da8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802d42:	8b 45 14             	mov    0x14(%ebp),%eax
  802d45:	8b 00                	mov    (%eax),%eax
  802d47:	8d 48 01             	lea    0x1(%eax),%ecx
  802d4a:	8b 55 14             	mov    0x14(%ebp),%edx
  802d4d:	89 0a                	mov    %ecx,(%edx)
  802d4f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d56:	8b 45 10             	mov    0x10(%ebp),%eax
  802d59:	01 c2                	add    %eax,%edx
  802d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d60:	eb 03                	jmp    802d65 <strsplit+0x8f>
			string++;
  802d62:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d65:	8b 45 08             	mov    0x8(%ebp),%eax
  802d68:	8a 00                	mov    (%eax),%al
  802d6a:	84 c0                	test   %al,%al
  802d6c:	74 8b                	je     802cf9 <strsplit+0x23>
  802d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d71:	8a 00                	mov    (%eax),%al
  802d73:	0f be c0             	movsbl %al,%eax
  802d76:	50                   	push   %eax
  802d77:	ff 75 0c             	pushl  0xc(%ebp)
  802d7a:	e8 25 fa ff ff       	call   8027a4 <strchr>
  802d7f:	83 c4 08             	add    $0x8,%esp
  802d82:	85 c0                	test   %eax,%eax
  802d84:	74 dc                	je     802d62 <strsplit+0x8c>
			string++;
	}
  802d86:	e9 6e ff ff ff       	jmp    802cf9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802d8b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802d8c:	8b 45 14             	mov    0x14(%ebp),%eax
  802d8f:	8b 00                	mov    (%eax),%eax
  802d91:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d98:	8b 45 10             	mov    0x10(%ebp),%eax
  802d9b:	01 d0                	add    %edx,%eax
  802d9d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802da3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802da8:	c9                   	leave  
  802da9:	c3                   	ret    

00802daa <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802daa:	55                   	push   %ebp
  802dab:	89 e5                	mov    %esp,%ebp
  802dad:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802db0:	8b 45 08             	mov    0x8(%ebp),%eax
  802db3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802db6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802dbd:	eb 4a                	jmp    802e09 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802dbf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802dc2:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc5:	01 c2                	add    %eax,%edx
  802dc7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802dca:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dcd:	01 c8                	add    %ecx,%eax
  802dcf:	8a 00                	mov    (%eax),%al
  802dd1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802dd3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802dd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd9:	01 d0                	add    %edx,%eax
  802ddb:	8a 00                	mov    (%eax),%al
  802ddd:	3c 40                	cmp    $0x40,%al
  802ddf:	7e 25                	jle    802e06 <str2lower+0x5c>
  802de1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802de4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de7:	01 d0                	add    %edx,%eax
  802de9:	8a 00                	mov    (%eax),%al
  802deb:	3c 5a                	cmp    $0x5a,%al
  802ded:	7f 17                	jg     802e06 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802def:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802df2:	8b 45 08             	mov    0x8(%ebp),%eax
  802df5:	01 d0                	add    %edx,%eax
  802df7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802dfa:	8b 55 08             	mov    0x8(%ebp),%edx
  802dfd:	01 ca                	add    %ecx,%edx
  802dff:	8a 12                	mov    (%edx),%dl
  802e01:	83 c2 20             	add    $0x20,%edx
  802e04:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e06:	ff 45 fc             	incl   -0x4(%ebp)
  802e09:	ff 75 0c             	pushl  0xc(%ebp)
  802e0c:	e8 01 f8 ff ff       	call   802612 <strlen>
  802e11:	83 c4 04             	add    $0x4,%esp
  802e14:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802e17:	7f a6                	jg     802dbf <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802e19:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e1c:	c9                   	leave  
  802e1d:	c3                   	ret    

00802e1e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802e1e:	55                   	push   %ebp
  802e1f:	89 e5                	mov    %esp,%ebp
  802e21:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802e24:	a1 10 60 80 00       	mov    0x806010,%eax
  802e29:	85 c0                	test   %eax,%eax
  802e2b:	74 2d                	je     802e5a <uheap_init+0x3c>
	{
		buddy_init();
  802e2d:	e8 38 0d 00 00       	call   803b6a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802e32:	e8 e2 0b 00 00       	call   803a19 <sys_get_uheap_strategy>
  802e37:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802e3c:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802e43:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802e46:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802e4d:	00 00 80 
		__firstTimeFlag = 0;
  802e50:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802e57:	00 00 00 
	}
}
  802e5a:	90                   	nop
  802e5b:	c9                   	leave  
  802e5c:	c3                   	ret    

00802e5d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802e5d:	55                   	push   %ebp
  802e5e:	89 e5                	mov    %esp,%ebp
  802e60:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802e63:	8b 45 08             	mov    0x8(%ebp),%eax
  802e66:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802e69:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e6c:	05 00 00 00 80       	add    $0x80000000,%eax
  802e71:	c1 e8 0c             	shr    $0xc,%eax
  802e74:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802e77:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e7a:	c9                   	leave  
  802e7b:	c3                   	ret    

00802e7c <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802e7c:	55                   	push   %ebp
  802e7d:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e82:	05 00 00 08 00       	add    $0x80000,%eax
  802e87:	c1 e0 0c             	shl    $0xc,%eax
}
  802e8a:	5d                   	pop    %ebp
  802e8b:	c3                   	ret    

00802e8c <uremgap>:

void uremgap(uint32 curgap)
{
  802e8c:	55                   	push   %ebp
  802e8d:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e92:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e99:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e9e:	74 1d                	je     802ebd <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea3:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802eaa:	8b 55 08             	mov    0x8(%ebp),%edx
  802ead:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802eb4:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802ebb:	eb 0f                	jmp    802ecc <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec0:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802ec7:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  802ecf:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802ed6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802edb:	74 1d                	je     802efa <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802edd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee0:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802ee7:	8b 55 08             	mov    0x8(%ebp),%edx
  802eea:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802ef1:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802ef8:	eb 0f                	jmp    802f09 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802efa:	8b 45 08             	mov    0x8(%ebp),%eax
  802efd:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f04:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802f09:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0c:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802f13:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802f17:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1a:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802f21:	00 00 00 a0 
}
  802f25:	90                   	nop
  802f26:	5d                   	pop    %ebp
  802f27:	c3                   	ret    

00802f28 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802f28:	55                   	push   %ebp
  802f29:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f2e:	8b 55 08             	mov    0x8(%ebp),%edx
  802f31:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802f38:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802f3f:	75 1a                	jne    802f5b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802f41:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802f47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f4a:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802f51:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f54:	a3 08 60 80 00       	mov    %eax,0x806008
  802f59:	eb 21                	jmp    802f7c <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f5e:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802f65:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f68:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f72:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f75:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802f7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f7f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f86:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f8b:	74 16                	je     802fa3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802f8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f90:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f97:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f9a:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802fa1:	eb 08                	jmp    802fab <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802fa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fa6:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802fab:	90                   	nop
  802fac:	5d                   	pop    %ebp
  802fad:	c3                   	ret    

00802fae <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802fae:	55                   	push   %ebp
  802faf:	89 e5                	mov    %esp,%ebp
  802fb1:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802fb4:	83 ec 0c             	sub    $0xc,%esp
  802fb7:	68 00 10 00 00       	push   $0x1000
  802fbc:	e8 6a 00 00 00       	call   80302b <malloc>
  802fc1:	83 c4 10             	add    $0x10,%esp
  802fc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802fc7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802fcb:	75 07                	jne    802fd4 <create_buddy_space+0x26>
  802fcd:	b8 00 00 00 00       	mov    $0x0,%eax
  802fd2:	eb 22                	jmp    802ff6 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802fd4:	83 ec 0c             	sub    $0xc,%esp
  802fd7:	ff 75 f4             	pushl  -0xc(%ebp)
  802fda:	e8 7e fe ff ff       	call   802e5d <ugetindex>
  802fdf:	83 c4 10             	add    $0x10,%esp
  802fe2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802fe5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe8:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802fef:	01 00 00 00 
	return va;
  802ff3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802ff6:	c9                   	leave  
  802ff7:	c3                   	ret    

00802ff8 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802ff8:	55                   	push   %ebp
  802ff9:	89 e5                	mov    %esp,%ebp
  802ffb:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802ffe:	ff 75 08             	pushl  0x8(%ebp)
  803001:	e8 57 fe ff ff       	call   802e5d <ugetindex>
  803006:	83 c4 04             	add    $0x4,%esp
  803009:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80300c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80300f:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  803016:	00 00 00 00 
	free(va);
  80301a:	83 ec 0c             	sub    $0xc,%esp
  80301d:	ff 75 08             	pushl  0x8(%ebp)
  803020:	e8 4c 02 00 00       	call   803271 <free>
  803025:	83 c4 10             	add    $0x10,%esp
}
  803028:	90                   	nop
  803029:	c9                   	leave  
  80302a:	c3                   	ret    

0080302b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80302b:	55                   	push   %ebp
  80302c:	89 e5                	mov    %esp,%ebp
  80302e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803031:	e8 e8 fd ff ff       	call   802e1e <uheap_init>
	if (size == 0) return NULL ;
  803036:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80303a:	75 0a                	jne    803046 <malloc+0x1b>
  80303c:	b8 00 00 00 00       	mov    $0x0,%eax
  803041:	e9 29 02 00 00       	jmp    80326f <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803046:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80304d:	77 13                	ja     803062 <malloc+0x37>
  80304f:	83 ec 0c             	sub    $0xc,%esp
  803052:	ff 75 08             	pushl  0x8(%ebp)
  803055:	e8 ca 0b 00 00       	call   803c24 <alloc_block>
  80305a:	83 c4 10             	add    $0x10,%esp
  80305d:	e9 0d 02 00 00       	jmp    80326f <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803062:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803069:	76 0a                	jbe    803075 <malloc+0x4a>
  80306b:	b8 00 00 00 00       	mov    $0x0,%eax
  803070:	e9 fa 01 00 00       	jmp    80326f <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803075:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80307c:	8b 55 08             	mov    0x8(%ebp),%edx
  80307f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803082:	01 d0                	add    %edx,%eax
  803084:	48                   	dec    %eax
  803085:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803088:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80308b:	ba 00 00 00 00       	mov    $0x0,%edx
  803090:	f7 75 ec             	divl   -0x14(%ebp)
  803093:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803096:	29 d0                	sub    %edx,%eax
  803098:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80309b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8030a2:	a1 08 60 80 00       	mov    0x806008,%eax
  8030a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8030aa:	eb 4b                	jmp    8030f7 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8030ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030af:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8030b6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8030b9:	75 08                	jne    8030c3 <malloc+0x98>
			mx = cur;
  8030bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030be:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8030c1:	eb 3d                	jmp    803100 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8030c3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8030ca:	74 18                	je     8030e4 <malloc+0xb9>
  8030cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cf:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8030d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d9:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8030e0:	39 c2                	cmp    %eax,%edx
  8030e2:	73 06                	jae    8030ea <malloc+0xbf>
  8030e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8030ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ed:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8030f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8030f7:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8030fe:	75 ac                	jne    8030ac <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803100:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803107:	0f 84 a3 00 00 00    	je     8031b0 <malloc+0x185>
  80310d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803110:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803117:	3b 45 08             	cmp    0x8(%ebp),%eax
  80311a:	0f 86 90 00 00 00    	jbe    8031b0 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803120:	83 ec 0c             	sub    $0xc,%esp
  803123:	ff 75 f0             	pushl  -0x10(%ebp)
  803126:	e8 51 fd ff ff       	call   802e7c <ugetaddr>
  80312b:	83 c4 10             	add    $0x10,%esp
  80312e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803131:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803134:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80313b:	2b 45 08             	sub    0x8(%ebp),%eax
  80313e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803141:	8b 45 08             	mov    0x8(%ebp),%eax
  803144:	c1 e8 0c             	shr    $0xc,%eax
  803147:	89 c2                	mov    %eax,%edx
  803149:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314c:	01 d0                	add    %edx,%eax
  80314e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803151:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803154:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80315b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80315e:	83 ec 0c             	sub    $0xc,%esp
  803161:	ff 75 f0             	pushl  -0x10(%ebp)
  803164:	e8 23 fd ff ff       	call   802e8c <uremgap>
  803169:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80316c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316f:	8b 55 08             	mov    0x8(%ebp),%edx
  803172:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  803179:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80317c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80317f:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803186:	83 ec 08             	sub    $0x8,%esp
  803189:	ff 75 dc             	pushl  -0x24(%ebp)
  80318c:	ff 75 d8             	pushl  -0x28(%ebp)
  80318f:	e8 94 fd ff ff       	call   802f28 <uaddgap>
  803194:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803197:	83 ec 08             	sub    $0x8,%esp
  80319a:	ff 75 08             	pushl  0x8(%ebp)
  80319d:	ff 75 e4             	pushl  -0x1c(%ebp)
  8031a0:	e8 a9 09 00 00       	call   803b4e <sys_allocate_user_mem>
  8031a5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8031a8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ab:	e9 bf 00 00 00       	jmp    80326f <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8031b0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031b7:	74 51                	je     80320a <malloc+0x1df>
  8031b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031bc:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031c3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031c6:	75 42                	jne    80320a <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8031c8:	83 ec 0c             	sub    $0xc,%esp
  8031cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8031ce:	e8 a9 fc ff ff       	call   802e7c <ugetaddr>
  8031d3:	83 c4 10             	add    $0x10,%esp
  8031d6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8031d9:	83 ec 0c             	sub    $0xc,%esp
  8031dc:	ff 75 f0             	pushl  -0x10(%ebp)
  8031df:	e8 a8 fc ff ff       	call   802e8c <uremgap>
  8031e4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8031e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8031ed:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8031f4:	83 ec 08             	sub    $0x8,%esp
  8031f7:	ff 75 08             	pushl  0x8(%ebp)
  8031fa:	ff 75 d4             	pushl  -0x2c(%ebp)
  8031fd:	e8 4c 09 00 00       	call   803b4e <sys_allocate_user_mem>
  803202:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803205:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803208:	eb 65                	jmp    80326f <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80320a:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80320f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803214:	29 c2                	sub    %eax,%edx
  803216:	89 d0                	mov    %edx,%eax
  803218:	3b 45 08             	cmp    0x8(%ebp),%eax
  80321b:	73 07                	jae    803224 <malloc+0x1f9>
  80321d:	b8 00 00 00 00       	mov    $0x0,%eax
  803222:	eb 4b                	jmp    80326f <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  803224:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803229:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80322c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80322f:	83 ec 0c             	sub    $0xc,%esp
  803232:	50                   	push   %eax
  803233:	e8 25 fc ff ff       	call   802e5d <ugetindex>
  803238:	83 c4 10             	add    $0x10,%esp
  80323b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80323e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803241:	8b 55 08             	mov    0x8(%ebp),%edx
  803244:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  80324b:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  803251:	8b 45 08             	mov    0x8(%ebp),%eax
  803254:	01 d0                	add    %edx,%eax
  803256:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  80325b:	83 ec 08             	sub    $0x8,%esp
  80325e:	ff 75 08             	pushl  0x8(%ebp)
  803261:	ff 75 d0             	pushl  -0x30(%ebp)
  803264:	e8 e5 08 00 00       	call   803b4e <sys_allocate_user_mem>
  803269:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80326c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80326f:	c9                   	leave  
  803270:	c3                   	ret    

00803271 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803271:	55                   	push   %ebp
  803272:	89 e5                	mov    %esp,%ebp
  803274:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803277:	8b 45 08             	mov    0x8(%ebp),%eax
  80327a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80327d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803280:	85 c0                	test   %eax,%eax
  803282:	0f 89 fd 01 00 00    	jns    803485 <free+0x214>
  803288:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80328d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803290:	0f 83 ef 01 00 00    	jae    803485 <free+0x214>
  803296:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80329a:	0f 84 e5 01 00 00    	je     803485 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8032a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a3:	50                   	push   %eax
  8032a4:	e8 b4 fb ff ff       	call   802e5d <ugetindex>
  8032a9:	83 c4 04             	add    $0x4,%esp
  8032ac:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8032af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b2:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  8032b9:	85 c0                	test   %eax,%eax
  8032bb:	74 13                	je     8032d0 <free+0x5f>
		free_block(virtual_address);
  8032bd:	83 ec 0c             	sub    $0xc,%esp
  8032c0:	ff 75 08             	pushl  0x8(%ebp)
  8032c3:	e8 12 0e 00 00       	call   8040da <free_block>
  8032c8:	83 c4 10             	add    $0x10,%esp
		return;
  8032cb:	e9 b9 01 00 00       	jmp    803489 <free+0x218>
	}
	uint32 size = usz[index];
  8032d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d3:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032da:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8032dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8032e3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8032ea:	a1 08 60 80 00       	mov    0x806008,%eax
  8032ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032f2:	eb 1b                	jmp    80330f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8032f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8032fa:	73 1e                	jae    80331a <free+0xa9>
  8032fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803302:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803305:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80330c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80330f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803316:	75 dc                	jne    8032f4 <free+0x83>
  803318:	eb 01                	jmp    80331b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80331a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80331b:	83 ec 08             	sub    $0x8,%esp
  80331e:	ff 75 e0             	pushl  -0x20(%ebp)
  803321:	ff 75 f0             	pushl  -0x10(%ebp)
  803324:	e8 ff fb ff ff       	call   802f28 <uaddgap>
  803329:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80332c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80332f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803336:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80333c:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803343:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803346:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80334d:	74 55                	je     8033a4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80334f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803352:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803359:	c1 e8 0c             	shr    $0xc,%eax
  80335c:	89 c2                	mov    %eax,%edx
  80335e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803361:	01 d0                	add    %edx,%eax
  803363:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803366:	75 3c                	jne    8033a4 <free+0x133>
			usz[cur] += usz[nxt];
  803368:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80336b:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803372:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803375:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80337c:	01 c2                	add    %eax,%edx
  80337e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803381:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803388:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80338b:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803392:	00 00 00 00 
			uremgap(nxt);
  803396:	83 ec 0c             	sub    $0xc,%esp
  803399:	ff 75 dc             	pushl  -0x24(%ebp)
  80339c:	e8 eb fa ff ff       	call   802e8c <uremgap>
  8033a1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8033a4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8033ab:	74 5b                	je     803408 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8033ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033b0:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033b7:	c1 e8 0c             	shr    $0xc,%eax
  8033ba:	89 c2                	mov    %eax,%edx
  8033bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033bf:	01 d0                	add    %edx,%eax
  8033c1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033c4:	75 42                	jne    803408 <free+0x197>
			usz[prv] += usz[cur];
  8033c6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033c9:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8033d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d3:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033da:	01 c2                	add    %eax,%edx
  8033dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033df:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  8033e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033e9:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8033f0:	00 00 00 00 
			uremgap(cur);
  8033f4:	83 ec 0c             	sub    $0xc,%esp
  8033f7:	ff 75 e0             	pushl  -0x20(%ebp)
  8033fa:	e8 8d fa ff ff       	call   802e8c <uremgap>
  8033ff:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803402:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803405:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803408:	83 ec 08             	sub    $0x8,%esp
  80340b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80340e:	ff 75 ec             	pushl  -0x14(%ebp)
  803411:	e8 1c 07 00 00       	call   803b32 <sys_free_user_mem>
  803416:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803419:	eb 5c                	jmp    803477 <free+0x206>
		uint32 tmp = ULastGap;
  80341b:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803420:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803423:	83 ec 0c             	sub    $0xc,%esp
  803426:	ff 75 d4             	pushl  -0x2c(%ebp)
  803429:	e8 4e fa ff ff       	call   802e7c <ugetaddr>
  80342e:	83 c4 10             	add    $0x10,%esp
  803431:	89 c2                	mov    %eax,%edx
  803433:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803436:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80343d:	01 c2                	add    %eax,%edx
  80343f:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803444:	39 c2                	cmp    %eax,%edx
  803446:	75 40                	jne    803488 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803448:	83 ec 0c             	sub    $0xc,%esp
  80344b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80344e:	e8 29 fa ff ff       	call   802e7c <ugetaddr>
  803453:	83 c4 10             	add    $0x10,%esp
  803456:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  80345b:	83 ec 0c             	sub    $0xc,%esp
  80345e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803461:	e8 26 fa ff ff       	call   802e8c <uremgap>
  803466:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803469:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80346c:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803473:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803477:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80347c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803481:	75 98                	jne    80341b <free+0x1aa>
  803483:	eb 04                	jmp    803489 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803485:	90                   	nop
  803486:	eb 01                	jmp    803489 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803488:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803489:	c9                   	leave  
  80348a:	c3                   	ret    

0080348b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80348b:	55                   	push   %ebp
  80348c:	89 e5                	mov    %esp,%ebp
  80348e:	83 ec 38             	sub    $0x38,%esp
  803491:	8b 45 10             	mov    0x10(%ebp),%eax
  803494:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803497:	e8 82 f9 ff ff       	call   802e1e <uheap_init>
	if (size == 0) return NULL ;
  80349c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034a0:	75 0a                	jne    8034ac <smalloc+0x21>
  8034a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8034a7:	e9 87 00 00 00       	jmp    803533 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8034ac:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8034b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8034b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034b9:	01 d0                	add    %edx,%eax
  8034bb:	48                   	dec    %eax
  8034bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8034bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c2:	ba 00 00 00 00       	mov    $0x0,%edx
  8034c7:	f7 75 f4             	divl   -0xc(%ebp)
  8034ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034cd:	29 d0                	sub    %edx,%eax
  8034cf:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8034d2:	83 ec 0c             	sub    $0xc,%esp
  8034d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8034d8:	e8 4e fb ff ff       	call   80302b <malloc>
  8034dd:	83 c4 10             	add    $0x10,%esp
  8034e0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8034e3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034e7:	75 07                	jne    8034f0 <smalloc+0x65>
  8034e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8034ee:	eb 43                	jmp    803533 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8034f0:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8034f4:	ff 75 e8             	pushl  -0x18(%ebp)
  8034f7:	50                   	push   %eax
  8034f8:	ff 75 0c             	pushl  0xc(%ebp)
  8034fb:	ff 75 08             	pushl  0x8(%ebp)
  8034fe:	e8 eb 02 00 00       	call   8037ee <sys_create_shared_object>
  803503:	83 c4 10             	add    $0x10,%esp
  803506:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803509:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80350d:	74 0c                	je     80351b <smalloc+0x90>
  80350f:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803513:	74 06                	je     80351b <smalloc+0x90>
  803515:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803519:	75 15                	jne    803530 <smalloc+0xa5>
		free(va);
  80351b:	83 ec 0c             	sub    $0xc,%esp
  80351e:	ff 75 e8             	pushl  -0x18(%ebp)
  803521:	e8 4b fd ff ff       	call   803271 <free>
  803526:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803529:	b8 00 00 00 00       	mov    $0x0,%eax
  80352e:	eb 03                	jmp    803533 <smalloc+0xa8>
	}
	return va;
  803530:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803533:	c9                   	leave  
  803534:	c3                   	ret    

00803535 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803535:	55                   	push   %ebp
  803536:	89 e5                	mov    %esp,%ebp
  803538:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80353b:	e8 de f8 ff ff       	call   802e1e <uheap_init>
	//==============================================================
	int size = 0;
  803540:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803547:	8b 45 08             	mov    0x8(%ebp),%eax
  80354a:	83 ec 04             	sub    $0x4,%esp
  80354d:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803550:	52                   	push   %edx
  803551:	ff 75 0c             	pushl  0xc(%ebp)
  803554:	50                   	push   %eax
  803555:	e8 be 02 00 00       	call   803818 <sys_get_share_info>
  80355a:	83 c4 10             	add    $0x10,%esp
  80355d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803560:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803564:	75 07                	jne    80356d <sget+0x38>
  803566:	b8 00 00 00 00       	mov    $0x0,%eax
  80356b:	eb 6b                	jmp    8035d8 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80356d:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803574:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803577:	89 c2                	mov    %eax,%edx
  803579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80357c:	01 d0                	add    %edx,%eax
  80357e:	48                   	dec    %eax
  80357f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803582:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803585:	ba 00 00 00 00       	mov    $0x0,%edx
  80358a:	f7 75 f0             	divl   -0x10(%ebp)
  80358d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803590:	29 d0                	sub    %edx,%eax
  803592:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803595:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803598:	83 ec 0c             	sub    $0xc,%esp
  80359b:	50                   	push   %eax
  80359c:	e8 8a fa ff ff       	call   80302b <malloc>
  8035a1:	83 c4 10             	add    $0x10,%esp
  8035a4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8035a7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8035ab:	75 07                	jne    8035b4 <sget+0x7f>
  8035ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8035b2:	eb 24                	jmp    8035d8 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8035b4:	83 ec 08             	sub    $0x8,%esp
  8035b7:	ff 75 e8             	pushl  -0x18(%ebp)
  8035ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8035bd:	e8 74 02 00 00       	call   803836 <sys_get_shared_object>
  8035c2:	83 c4 10             	add    $0x10,%esp
  8035c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8035c8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8035cc:	75 05                	jne    8035d3 <sget+0x9e>
  8035ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035d1:	eb 05                	jmp    8035d8 <sget+0xa3>
	else return NULL;
  8035d3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8035d8:	c9                   	leave  
  8035d9:	c3                   	ret    

008035da <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8035da:	55                   	push   %ebp
  8035db:	89 e5                	mov    %esp,%ebp
  8035dd:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8035e0:	83 ec 04             	sub    $0x4,%esp
  8035e3:	68 c8 57 80 00       	push   $0x8057c8
  8035e8:	68 0b 01 00 00       	push   $0x10b
  8035ed:	68 ec 57 80 00       	push   $0x8057ec
  8035f2:	e8 74 e6 ff ff       	call   801c6b <_panic>

008035f7 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8035f7:	55                   	push   %ebp
  8035f8:	89 e5                	mov    %esp,%ebp
  8035fa:	57                   	push   %edi
  8035fb:	56                   	push   %esi
  8035fc:	53                   	push   %ebx
  8035fd:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803600:	8b 45 08             	mov    0x8(%ebp),%eax
  803603:	8b 55 0c             	mov    0xc(%ebp),%edx
  803606:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803609:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80360c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80360f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803612:	cd 30                	int    $0x30
  803614:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803617:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80361a:	83 c4 10             	add    $0x10,%esp
  80361d:	5b                   	pop    %ebx
  80361e:	5e                   	pop    %esi
  80361f:	5f                   	pop    %edi
  803620:	5d                   	pop    %ebp
  803621:	c3                   	ret    

00803622 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803622:	55                   	push   %ebp
  803623:	89 e5                	mov    %esp,%ebp
  803625:	83 ec 04             	sub    $0x4,%esp
  803628:	8b 45 10             	mov    0x10(%ebp),%eax
  80362b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80362e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803631:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803635:	8b 45 08             	mov    0x8(%ebp),%eax
  803638:	6a 00                	push   $0x0
  80363a:	51                   	push   %ecx
  80363b:	52                   	push   %edx
  80363c:	ff 75 0c             	pushl  0xc(%ebp)
  80363f:	50                   	push   %eax
  803640:	6a 00                	push   $0x0
  803642:	e8 b0 ff ff ff       	call   8035f7 <syscall>
  803647:	83 c4 18             	add    $0x18,%esp
}
  80364a:	90                   	nop
  80364b:	c9                   	leave  
  80364c:	c3                   	ret    

0080364d <sys_cgetc>:

int
sys_cgetc(void)
{
  80364d:	55                   	push   %ebp
  80364e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803650:	6a 00                	push   $0x0
  803652:	6a 00                	push   $0x0
  803654:	6a 00                	push   $0x0
  803656:	6a 00                	push   $0x0
  803658:	6a 00                	push   $0x0
  80365a:	6a 02                	push   $0x2
  80365c:	e8 96 ff ff ff       	call   8035f7 <syscall>
  803661:	83 c4 18             	add    $0x18,%esp
}
  803664:	c9                   	leave  
  803665:	c3                   	ret    

00803666 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803666:	55                   	push   %ebp
  803667:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803669:	6a 00                	push   $0x0
  80366b:	6a 00                	push   $0x0
  80366d:	6a 00                	push   $0x0
  80366f:	6a 00                	push   $0x0
  803671:	6a 00                	push   $0x0
  803673:	6a 03                	push   $0x3
  803675:	e8 7d ff ff ff       	call   8035f7 <syscall>
  80367a:	83 c4 18             	add    $0x18,%esp
}
  80367d:	90                   	nop
  80367e:	c9                   	leave  
  80367f:	c3                   	ret    

00803680 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803680:	55                   	push   %ebp
  803681:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803683:	6a 00                	push   $0x0
  803685:	6a 00                	push   $0x0
  803687:	6a 00                	push   $0x0
  803689:	6a 00                	push   $0x0
  80368b:	6a 00                	push   $0x0
  80368d:	6a 04                	push   $0x4
  80368f:	e8 63 ff ff ff       	call   8035f7 <syscall>
  803694:	83 c4 18             	add    $0x18,%esp
}
  803697:	90                   	nop
  803698:	c9                   	leave  
  803699:	c3                   	ret    

0080369a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80369a:	55                   	push   %ebp
  80369b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80369d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8036a3:	6a 00                	push   $0x0
  8036a5:	6a 00                	push   $0x0
  8036a7:	6a 00                	push   $0x0
  8036a9:	52                   	push   %edx
  8036aa:	50                   	push   %eax
  8036ab:	6a 08                	push   $0x8
  8036ad:	e8 45 ff ff ff       	call   8035f7 <syscall>
  8036b2:	83 c4 18             	add    $0x18,%esp
}
  8036b5:	c9                   	leave  
  8036b6:	c3                   	ret    

008036b7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8036b7:	55                   	push   %ebp
  8036b8:	89 e5                	mov    %esp,%ebp
  8036ba:	56                   	push   %esi
  8036bb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8036bc:	8b 75 18             	mov    0x18(%ebp),%esi
  8036bf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8036c2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8036c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8036cb:	56                   	push   %esi
  8036cc:	53                   	push   %ebx
  8036cd:	51                   	push   %ecx
  8036ce:	52                   	push   %edx
  8036cf:	50                   	push   %eax
  8036d0:	6a 09                	push   $0x9
  8036d2:	e8 20 ff ff ff       	call   8035f7 <syscall>
  8036d7:	83 c4 18             	add    $0x18,%esp
}
  8036da:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8036dd:	5b                   	pop    %ebx
  8036de:	5e                   	pop    %esi
  8036df:	5d                   	pop    %ebp
  8036e0:	c3                   	ret    

008036e1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8036e1:	55                   	push   %ebp
  8036e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8036e4:	6a 00                	push   $0x0
  8036e6:	6a 00                	push   $0x0
  8036e8:	6a 00                	push   $0x0
  8036ea:	6a 00                	push   $0x0
  8036ec:	ff 75 08             	pushl  0x8(%ebp)
  8036ef:	6a 0a                	push   $0xa
  8036f1:	e8 01 ff ff ff       	call   8035f7 <syscall>
  8036f6:	83 c4 18             	add    $0x18,%esp
}
  8036f9:	c9                   	leave  
  8036fa:	c3                   	ret    

008036fb <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8036fb:	55                   	push   %ebp
  8036fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8036fe:	6a 00                	push   $0x0
  803700:	6a 00                	push   $0x0
  803702:	6a 00                	push   $0x0
  803704:	ff 75 0c             	pushl  0xc(%ebp)
  803707:	ff 75 08             	pushl  0x8(%ebp)
  80370a:	6a 0b                	push   $0xb
  80370c:	e8 e6 fe ff ff       	call   8035f7 <syscall>
  803711:	83 c4 18             	add    $0x18,%esp
}
  803714:	c9                   	leave  
  803715:	c3                   	ret    

00803716 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803716:	55                   	push   %ebp
  803717:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803719:	6a 00                	push   $0x0
  80371b:	6a 00                	push   $0x0
  80371d:	6a 00                	push   $0x0
  80371f:	6a 00                	push   $0x0
  803721:	6a 00                	push   $0x0
  803723:	6a 0c                	push   $0xc
  803725:	e8 cd fe ff ff       	call   8035f7 <syscall>
  80372a:	83 c4 18             	add    $0x18,%esp
}
  80372d:	c9                   	leave  
  80372e:	c3                   	ret    

0080372f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80372f:	55                   	push   %ebp
  803730:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803732:	6a 00                	push   $0x0
  803734:	6a 00                	push   $0x0
  803736:	6a 00                	push   $0x0
  803738:	6a 00                	push   $0x0
  80373a:	6a 00                	push   $0x0
  80373c:	6a 0d                	push   $0xd
  80373e:	e8 b4 fe ff ff       	call   8035f7 <syscall>
  803743:	83 c4 18             	add    $0x18,%esp
}
  803746:	c9                   	leave  
  803747:	c3                   	ret    

00803748 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803748:	55                   	push   %ebp
  803749:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80374b:	6a 00                	push   $0x0
  80374d:	6a 00                	push   $0x0
  80374f:	6a 00                	push   $0x0
  803751:	6a 00                	push   $0x0
  803753:	6a 00                	push   $0x0
  803755:	6a 0e                	push   $0xe
  803757:	e8 9b fe ff ff       	call   8035f7 <syscall>
  80375c:	83 c4 18             	add    $0x18,%esp
}
  80375f:	c9                   	leave  
  803760:	c3                   	ret    

00803761 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803761:	55                   	push   %ebp
  803762:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803764:	6a 00                	push   $0x0
  803766:	6a 00                	push   $0x0
  803768:	6a 00                	push   $0x0
  80376a:	6a 00                	push   $0x0
  80376c:	6a 00                	push   $0x0
  80376e:	6a 0f                	push   $0xf
  803770:	e8 82 fe ff ff       	call   8035f7 <syscall>
  803775:	83 c4 18             	add    $0x18,%esp
}
  803778:	c9                   	leave  
  803779:	c3                   	ret    

0080377a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80377a:	55                   	push   %ebp
  80377b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80377d:	6a 00                	push   $0x0
  80377f:	6a 00                	push   $0x0
  803781:	6a 00                	push   $0x0
  803783:	6a 00                	push   $0x0
  803785:	ff 75 08             	pushl  0x8(%ebp)
  803788:	6a 10                	push   $0x10
  80378a:	e8 68 fe ff ff       	call   8035f7 <syscall>
  80378f:	83 c4 18             	add    $0x18,%esp
}
  803792:	c9                   	leave  
  803793:	c3                   	ret    

00803794 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803794:	55                   	push   %ebp
  803795:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803797:	6a 00                	push   $0x0
  803799:	6a 00                	push   $0x0
  80379b:	6a 00                	push   $0x0
  80379d:	6a 00                	push   $0x0
  80379f:	6a 00                	push   $0x0
  8037a1:	6a 11                	push   $0x11
  8037a3:	e8 4f fe ff ff       	call   8035f7 <syscall>
  8037a8:	83 c4 18             	add    $0x18,%esp
}
  8037ab:	90                   	nop
  8037ac:	c9                   	leave  
  8037ad:	c3                   	ret    

008037ae <sys_cputc>:

void
sys_cputc(const char c)
{
  8037ae:	55                   	push   %ebp
  8037af:	89 e5                	mov    %esp,%ebp
  8037b1:	83 ec 04             	sub    $0x4,%esp
  8037b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8037b7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8037ba:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8037be:	6a 00                	push   $0x0
  8037c0:	6a 00                	push   $0x0
  8037c2:	6a 00                	push   $0x0
  8037c4:	6a 00                	push   $0x0
  8037c6:	50                   	push   %eax
  8037c7:	6a 01                	push   $0x1
  8037c9:	e8 29 fe ff ff       	call   8035f7 <syscall>
  8037ce:	83 c4 18             	add    $0x18,%esp
}
  8037d1:	90                   	nop
  8037d2:	c9                   	leave  
  8037d3:	c3                   	ret    

008037d4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8037d4:	55                   	push   %ebp
  8037d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8037d7:	6a 00                	push   $0x0
  8037d9:	6a 00                	push   $0x0
  8037db:	6a 00                	push   $0x0
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 00                	push   $0x0
  8037e1:	6a 14                	push   $0x14
  8037e3:	e8 0f fe ff ff       	call   8035f7 <syscall>
  8037e8:	83 c4 18             	add    $0x18,%esp
}
  8037eb:	90                   	nop
  8037ec:	c9                   	leave  
  8037ed:	c3                   	ret    

008037ee <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8037ee:	55                   	push   %ebp
  8037ef:	89 e5                	mov    %esp,%ebp
  8037f1:	83 ec 04             	sub    $0x4,%esp
  8037f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8037f7:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8037fa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8037fd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803801:	8b 45 08             	mov    0x8(%ebp),%eax
  803804:	6a 00                	push   $0x0
  803806:	51                   	push   %ecx
  803807:	52                   	push   %edx
  803808:	ff 75 0c             	pushl  0xc(%ebp)
  80380b:	50                   	push   %eax
  80380c:	6a 15                	push   $0x15
  80380e:	e8 e4 fd ff ff       	call   8035f7 <syscall>
  803813:	83 c4 18             	add    $0x18,%esp
}
  803816:	c9                   	leave  
  803817:	c3                   	ret    

00803818 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803818:	55                   	push   %ebp
  803819:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80381b:	8b 55 10             	mov    0x10(%ebp),%edx
  80381e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803821:	6a 00                	push   $0x0
  803823:	6a 00                	push   $0x0
  803825:	52                   	push   %edx
  803826:	50                   	push   %eax
  803827:	ff 75 08             	pushl  0x8(%ebp)
  80382a:	6a 16                	push   $0x16
  80382c:	e8 c6 fd ff ff       	call   8035f7 <syscall>
  803831:	83 c4 18             	add    $0x18,%esp
}
  803834:	c9                   	leave  
  803835:	c3                   	ret    

00803836 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803836:	55                   	push   %ebp
  803837:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803839:	8b 55 0c             	mov    0xc(%ebp),%edx
  80383c:	8b 45 08             	mov    0x8(%ebp),%eax
  80383f:	6a 00                	push   $0x0
  803841:	6a 00                	push   $0x0
  803843:	6a 00                	push   $0x0
  803845:	52                   	push   %edx
  803846:	50                   	push   %eax
  803847:	6a 17                	push   $0x17
  803849:	e8 a9 fd ff ff       	call   8035f7 <syscall>
  80384e:	83 c4 18             	add    $0x18,%esp
}
  803851:	c9                   	leave  
  803852:	c3                   	ret    

00803853 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803853:	55                   	push   %ebp
  803854:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803856:	8b 55 0c             	mov    0xc(%ebp),%edx
  803859:	8b 45 08             	mov    0x8(%ebp),%eax
  80385c:	6a 00                	push   $0x0
  80385e:	6a 00                	push   $0x0
  803860:	6a 00                	push   $0x0
  803862:	52                   	push   %edx
  803863:	50                   	push   %eax
  803864:	6a 18                	push   $0x18
  803866:	e8 8c fd ff ff       	call   8035f7 <syscall>
  80386b:	83 c4 18             	add    $0x18,%esp
}
  80386e:	c9                   	leave  
  80386f:	c3                   	ret    

00803870 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803870:	55                   	push   %ebp
  803871:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803873:	8b 45 08             	mov    0x8(%ebp),%eax
  803876:	6a 00                	push   $0x0
  803878:	ff 75 14             	pushl  0x14(%ebp)
  80387b:	ff 75 10             	pushl  0x10(%ebp)
  80387e:	ff 75 0c             	pushl  0xc(%ebp)
  803881:	50                   	push   %eax
  803882:	6a 19                	push   $0x19
  803884:	e8 6e fd ff ff       	call   8035f7 <syscall>
  803889:	83 c4 18             	add    $0x18,%esp
}
  80388c:	c9                   	leave  
  80388d:	c3                   	ret    

0080388e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80388e:	55                   	push   %ebp
  80388f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803891:	8b 45 08             	mov    0x8(%ebp),%eax
  803894:	6a 00                	push   $0x0
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	50                   	push   %eax
  80389d:	6a 1a                	push   $0x1a
  80389f:	e8 53 fd ff ff       	call   8035f7 <syscall>
  8038a4:	83 c4 18             	add    $0x18,%esp
}
  8038a7:	90                   	nop
  8038a8:	c9                   	leave  
  8038a9:	c3                   	ret    

008038aa <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8038aa:	55                   	push   %ebp
  8038ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8038ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8038b0:	6a 00                	push   $0x0
  8038b2:	6a 00                	push   $0x0
  8038b4:	6a 00                	push   $0x0
  8038b6:	6a 00                	push   $0x0
  8038b8:	50                   	push   %eax
  8038b9:	6a 1b                	push   $0x1b
  8038bb:	e8 37 fd ff ff       	call   8035f7 <syscall>
  8038c0:	83 c4 18             	add    $0x18,%esp
}
  8038c3:	c9                   	leave  
  8038c4:	c3                   	ret    

008038c5 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8038c5:	55                   	push   %ebp
  8038c6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8038c8:	6a 00                	push   $0x0
  8038ca:	6a 00                	push   $0x0
  8038cc:	6a 00                	push   $0x0
  8038ce:	6a 00                	push   $0x0
  8038d0:	6a 00                	push   $0x0
  8038d2:	6a 05                	push   $0x5
  8038d4:	e8 1e fd ff ff       	call   8035f7 <syscall>
  8038d9:	83 c4 18             	add    $0x18,%esp
}
  8038dc:	c9                   	leave  
  8038dd:	c3                   	ret    

008038de <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8038de:	55                   	push   %ebp
  8038df:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8038e1:	6a 00                	push   $0x0
  8038e3:	6a 00                	push   $0x0
  8038e5:	6a 00                	push   $0x0
  8038e7:	6a 00                	push   $0x0
  8038e9:	6a 00                	push   $0x0
  8038eb:	6a 06                	push   $0x6
  8038ed:	e8 05 fd ff ff       	call   8035f7 <syscall>
  8038f2:	83 c4 18             	add    $0x18,%esp
}
  8038f5:	c9                   	leave  
  8038f6:	c3                   	ret    

008038f7 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8038f7:	55                   	push   %ebp
  8038f8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8038fa:	6a 00                	push   $0x0
  8038fc:	6a 00                	push   $0x0
  8038fe:	6a 00                	push   $0x0
  803900:	6a 00                	push   $0x0
  803902:	6a 00                	push   $0x0
  803904:	6a 07                	push   $0x7
  803906:	e8 ec fc ff ff       	call   8035f7 <syscall>
  80390b:	83 c4 18             	add    $0x18,%esp
}
  80390e:	c9                   	leave  
  80390f:	c3                   	ret    

00803910 <sys_exit_env>:


void sys_exit_env(void)
{
  803910:	55                   	push   %ebp
  803911:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803913:	6a 00                	push   $0x0
  803915:	6a 00                	push   $0x0
  803917:	6a 00                	push   $0x0
  803919:	6a 00                	push   $0x0
  80391b:	6a 00                	push   $0x0
  80391d:	6a 1c                	push   $0x1c
  80391f:	e8 d3 fc ff ff       	call   8035f7 <syscall>
  803924:	83 c4 18             	add    $0x18,%esp
}
  803927:	90                   	nop
  803928:	c9                   	leave  
  803929:	c3                   	ret    

0080392a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80392a:	55                   	push   %ebp
  80392b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80392d:	6a 00                	push   $0x0
  80392f:	6a 00                	push   $0x0
  803931:	ff 75 10             	pushl  0x10(%ebp)
  803934:	ff 75 0c             	pushl  0xc(%ebp)
  803937:	ff 75 08             	pushl  0x8(%ebp)
  80393a:	6a 13                	push   $0x13
  80393c:	e8 b6 fc ff ff       	call   8035f7 <syscall>
  803941:	83 c4 18             	add    $0x18,%esp
	return ;
  803944:	90                   	nop
}
  803945:	c9                   	leave  
  803946:	c3                   	ret    

00803947 <sys_rcr2>:
uint32 sys_rcr2()
{
  803947:	55                   	push   %ebp
  803948:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80394a:	6a 00                	push   $0x0
  80394c:	6a 00                	push   $0x0
  80394e:	6a 00                	push   $0x0
  803950:	6a 00                	push   $0x0
  803952:	6a 00                	push   $0x0
  803954:	6a 1e                	push   $0x1e
  803956:	e8 9c fc ff ff       	call   8035f7 <syscall>
  80395b:	83 c4 18             	add    $0x18,%esp
}
  80395e:	c9                   	leave  
  80395f:	c3                   	ret    

00803960 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803960:	55                   	push   %ebp
  803961:	89 e5                	mov    %esp,%ebp
  803963:	83 ec 04             	sub    $0x4,%esp
  803966:	8b 45 08             	mov    0x8(%ebp),%eax
  803969:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80396c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803970:	6a 00                	push   $0x0
  803972:	6a 00                	push   $0x0
  803974:	6a 00                	push   $0x0
  803976:	6a 00                	push   $0x0
  803978:	50                   	push   %eax
  803979:	6a 1f                	push   $0x1f
  80397b:	e8 77 fc ff ff       	call   8035f7 <syscall>
  803980:	83 c4 18             	add    $0x18,%esp
	return ;
  803983:	90                   	nop
}
  803984:	c9                   	leave  
  803985:	c3                   	ret    

00803986 <rsttst>:
void rsttst()
{
  803986:	55                   	push   %ebp
  803987:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803989:	6a 00                	push   $0x0
  80398b:	6a 00                	push   $0x0
  80398d:	6a 00                	push   $0x0
  80398f:	6a 00                	push   $0x0
  803991:	6a 00                	push   $0x0
  803993:	6a 21                	push   $0x21
  803995:	e8 5d fc ff ff       	call   8035f7 <syscall>
  80399a:	83 c4 18             	add    $0x18,%esp
	return ;
  80399d:	90                   	nop
}
  80399e:	c9                   	leave  
  80399f:	c3                   	ret    

008039a0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8039a0:	55                   	push   %ebp
  8039a1:	89 e5                	mov    %esp,%ebp
  8039a3:	83 ec 04             	sub    $0x4,%esp
  8039a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8039a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8039ac:	8b 55 18             	mov    0x18(%ebp),%edx
  8039af:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8039b3:	52                   	push   %edx
  8039b4:	50                   	push   %eax
  8039b5:	ff 75 10             	pushl  0x10(%ebp)
  8039b8:	ff 75 0c             	pushl  0xc(%ebp)
  8039bb:	ff 75 08             	pushl  0x8(%ebp)
  8039be:	6a 20                	push   $0x20
  8039c0:	e8 32 fc ff ff       	call   8035f7 <syscall>
  8039c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8039c8:	90                   	nop
}
  8039c9:	c9                   	leave  
  8039ca:	c3                   	ret    

008039cb <chktst>:
void chktst(uint32 n)
{
  8039cb:	55                   	push   %ebp
  8039cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8039ce:	6a 00                	push   $0x0
  8039d0:	6a 00                	push   $0x0
  8039d2:	6a 00                	push   $0x0
  8039d4:	6a 00                	push   $0x0
  8039d6:	ff 75 08             	pushl  0x8(%ebp)
  8039d9:	6a 22                	push   $0x22
  8039db:	e8 17 fc ff ff       	call   8035f7 <syscall>
  8039e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8039e3:	90                   	nop
}
  8039e4:	c9                   	leave  
  8039e5:	c3                   	ret    

008039e6 <inctst>:

void inctst()
{
  8039e6:	55                   	push   %ebp
  8039e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8039e9:	6a 00                	push   $0x0
  8039eb:	6a 00                	push   $0x0
  8039ed:	6a 00                	push   $0x0
  8039ef:	6a 00                	push   $0x0
  8039f1:	6a 00                	push   $0x0
  8039f3:	6a 23                	push   $0x23
  8039f5:	e8 fd fb ff ff       	call   8035f7 <syscall>
  8039fa:	83 c4 18             	add    $0x18,%esp
	return ;
  8039fd:	90                   	nop
}
  8039fe:	c9                   	leave  
  8039ff:	c3                   	ret    

00803a00 <gettst>:
uint32 gettst()
{
  803a00:	55                   	push   %ebp
  803a01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803a03:	6a 00                	push   $0x0
  803a05:	6a 00                	push   $0x0
  803a07:	6a 00                	push   $0x0
  803a09:	6a 00                	push   $0x0
  803a0b:	6a 00                	push   $0x0
  803a0d:	6a 24                	push   $0x24
  803a0f:	e8 e3 fb ff ff       	call   8035f7 <syscall>
  803a14:	83 c4 18             	add    $0x18,%esp
}
  803a17:	c9                   	leave  
  803a18:	c3                   	ret    

00803a19 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803a19:	55                   	push   %ebp
  803a1a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803a1c:	6a 00                	push   $0x0
  803a1e:	6a 00                	push   $0x0
  803a20:	6a 00                	push   $0x0
  803a22:	6a 00                	push   $0x0
  803a24:	6a 00                	push   $0x0
  803a26:	6a 25                	push   $0x25
  803a28:	e8 ca fb ff ff       	call   8035f7 <syscall>
  803a2d:	83 c4 18             	add    $0x18,%esp
  803a30:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803a35:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803a3a:	c9                   	leave  
  803a3b:	c3                   	ret    

00803a3c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803a3c:	55                   	push   %ebp
  803a3d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  803a42:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803a47:	6a 00                	push   $0x0
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	ff 75 08             	pushl  0x8(%ebp)
  803a52:	6a 26                	push   $0x26
  803a54:	e8 9e fb ff ff       	call   8035f7 <syscall>
  803a59:	83 c4 18             	add    $0x18,%esp
	return ;
  803a5c:	90                   	nop
}
  803a5d:	c9                   	leave  
  803a5e:	c3                   	ret    

00803a5f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803a5f:	55                   	push   %ebp
  803a60:	89 e5                	mov    %esp,%ebp
  803a62:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803a63:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a66:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a69:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  803a6f:	6a 00                	push   $0x0
  803a71:	53                   	push   %ebx
  803a72:	51                   	push   %ecx
  803a73:	52                   	push   %edx
  803a74:	50                   	push   %eax
  803a75:	6a 27                	push   $0x27
  803a77:	e8 7b fb ff ff       	call   8035f7 <syscall>
  803a7c:	83 c4 18             	add    $0x18,%esp
}
  803a7f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803a82:	c9                   	leave  
  803a83:	c3                   	ret    

00803a84 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803a84:	55                   	push   %ebp
  803a85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803a87:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  803a8d:	6a 00                	push   $0x0
  803a8f:	6a 00                	push   $0x0
  803a91:	6a 00                	push   $0x0
  803a93:	52                   	push   %edx
  803a94:	50                   	push   %eax
  803a95:	6a 28                	push   $0x28
  803a97:	e8 5b fb ff ff       	call   8035f7 <syscall>
  803a9c:	83 c4 18             	add    $0x18,%esp
}
  803a9f:	c9                   	leave  
  803aa0:	c3                   	ret    

00803aa1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803aa1:	55                   	push   %ebp
  803aa2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803aa4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803aa7:	8b 55 0c             	mov    0xc(%ebp),%edx
  803aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  803aad:	6a 00                	push   $0x0
  803aaf:	51                   	push   %ecx
  803ab0:	ff 75 10             	pushl  0x10(%ebp)
  803ab3:	52                   	push   %edx
  803ab4:	50                   	push   %eax
  803ab5:	6a 29                	push   $0x29
  803ab7:	e8 3b fb ff ff       	call   8035f7 <syscall>
  803abc:	83 c4 18             	add    $0x18,%esp
}
  803abf:	c9                   	leave  
  803ac0:	c3                   	ret    

00803ac1 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803ac1:	55                   	push   %ebp
  803ac2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803ac4:	6a 00                	push   $0x0
  803ac6:	6a 00                	push   $0x0
  803ac8:	ff 75 10             	pushl  0x10(%ebp)
  803acb:	ff 75 0c             	pushl  0xc(%ebp)
  803ace:	ff 75 08             	pushl  0x8(%ebp)
  803ad1:	6a 12                	push   $0x12
  803ad3:	e8 1f fb ff ff       	call   8035f7 <syscall>
  803ad8:	83 c4 18             	add    $0x18,%esp
	return ;
  803adb:	90                   	nop
}
  803adc:	c9                   	leave  
  803add:	c3                   	ret    

00803ade <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803ade:	55                   	push   %ebp
  803adf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803ae1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae7:	6a 00                	push   $0x0
  803ae9:	6a 00                	push   $0x0
  803aeb:	6a 00                	push   $0x0
  803aed:	52                   	push   %edx
  803aee:	50                   	push   %eax
  803aef:	6a 2a                	push   $0x2a
  803af1:	e8 01 fb ff ff       	call   8035f7 <syscall>
  803af6:	83 c4 18             	add    $0x18,%esp
	return;
  803af9:	90                   	nop
}
  803afa:	c9                   	leave  
  803afb:	c3                   	ret    

00803afc <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803afc:	55                   	push   %ebp
  803afd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803aff:	6a 00                	push   $0x0
  803b01:	6a 00                	push   $0x0
  803b03:	6a 00                	push   $0x0
  803b05:	6a 00                	push   $0x0
  803b07:	6a 00                	push   $0x0
  803b09:	6a 2b                	push   $0x2b
  803b0b:	e8 e7 fa ff ff       	call   8035f7 <syscall>
  803b10:	83 c4 18             	add    $0x18,%esp
}
  803b13:	c9                   	leave  
  803b14:	c3                   	ret    

00803b15 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803b15:	55                   	push   %ebp
  803b16:	89 e5                	mov    %esp,%ebp
  803b18:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803b1b:	83 ec 04             	sub    $0x4,%esp
  803b1e:	68 f8 57 80 00       	push   $0x8057f8
  803b23:	68 0a 01 00 00       	push   $0x10a
  803b28:	68 08 58 80 00       	push   $0x805808
  803b2d:	e8 39 e1 ff ff       	call   801c6b <_panic>

00803b32 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803b32:	55                   	push   %ebp
  803b33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	6a 00                	push   $0x0
  803b3b:	ff 75 0c             	pushl  0xc(%ebp)
  803b3e:	ff 75 08             	pushl  0x8(%ebp)
  803b41:	6a 33                	push   $0x33
  803b43:	e8 af fa ff ff       	call   8035f7 <syscall>
  803b48:	83 c4 18             	add    $0x18,%esp
	return;
  803b4b:	90                   	nop
}
  803b4c:	c9                   	leave  
  803b4d:	c3                   	ret    

00803b4e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803b4e:	55                   	push   %ebp
  803b4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803b51:	6a 00                	push   $0x0
  803b53:	6a 00                	push   $0x0
  803b55:	6a 00                	push   $0x0
  803b57:	ff 75 0c             	pushl  0xc(%ebp)
  803b5a:	ff 75 08             	pushl  0x8(%ebp)
  803b5d:	6a 34                	push   $0x34
  803b5f:	e8 93 fa ff ff       	call   8035f7 <syscall>
  803b64:	83 c4 18             	add    $0x18,%esp
	return ;
  803b67:	90                   	nop
}
  803b68:	c9                   	leave  
  803b69:	c3                   	ret    

00803b6a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803b6a:	55                   	push   %ebp
  803b6b:	89 e5                	mov    %esp,%ebp
  803b6d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803b70:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803b77:	eb 36                	jmp    803baf <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803b79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b7c:	c1 e0 04             	shl    $0x4,%eax
  803b7f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803b84:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b8d:	c1 e0 04             	shl    $0x4,%eax
  803b90:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803b95:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b9e:	c1 e0 04             	shl    $0x4,%eax
  803ba1:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ba6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803bac:	ff 45 fc             	incl   -0x4(%ebp)
  803baf:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803bb3:	7e c4                	jle    803b79 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803bb5:	90                   	nop
  803bb6:	c9                   	leave  
  803bb7:	c3                   	ret    

00803bb8 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803bb8:	55                   	push   %ebp
  803bb9:	89 e5                	mov    %esp,%ebp
  803bbb:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803bbe:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803bc5:	eb 24                	jmp    803beb <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803bc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bca:	c1 e0 04             	shl    $0x4,%eax
  803bcd:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803bd2:	8b 00                	mov    (%eax),%eax
  803bd4:	83 ec 04             	sub    $0x4,%esp
  803bd7:	50                   	push   %eax
  803bd8:	ff 75 f4             	pushl  -0xc(%ebp)
  803bdb:	68 18 58 80 00       	push   $0x805818
  803be0:	e8 54 e3 ff ff       	call   801f39 <cprintf>
  803be5:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803be8:	ff 45 f4             	incl   -0xc(%ebp)
  803beb:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803bef:	7e d6                	jle    803bc7 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803bf1:	90                   	nop
  803bf2:	c9                   	leave  
  803bf3:	c3                   	ret    

00803bf4 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803bf4:	55                   	push   %ebp
  803bf5:	89 e5                	mov    %esp,%ebp
  803bf7:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  803bfd:	83 e8 0a             	sub    $0xa,%eax
  803c00:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803c03:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c06:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803c09:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803c0c:	8a 00                	mov    (%eax),%al
  803c0e:	0f b6 c0             	movzbl %al,%eax
  803c11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803c14:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c17:	ba 01 00 00 00       	mov    $0x1,%edx
  803c1c:	88 c1                	mov    %al,%cl
  803c1e:	d3 e2                	shl    %cl,%edx
  803c20:	89 d0                	mov    %edx,%eax

}
  803c22:	c9                   	leave  
  803c23:	c3                   	ret    

00803c24 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803c24:	55                   	push   %ebp
  803c25:	89 e5                	mov    %esp,%ebp
  803c27:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803c2a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803c2e:	75 0a                	jne    803c3a <alloc_block+0x16>
  803c30:	b8 00 00 00 00       	mov    $0x0,%eax
  803c35:	e9 9e 04 00 00       	jmp    8040d8 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  803c3d:	83 c0 0a             	add    $0xa,%eax
  803c40:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803c43:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803c4a:	eb 1e                	jmp    803c6a <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803c4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c4f:	ba 01 00 00 00       	mov    $0x1,%edx
  803c54:	88 c1                	mov    %al,%cl
  803c56:	d3 e2                	shl    %cl,%edx
  803c58:	89 d0                	mov    %edx,%eax
  803c5a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803c5d:	72 08                	jb     803c67 <alloc_block+0x43>
			level=i;
  803c5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c62:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803c65:	eb 09                	jmp    803c70 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803c67:	ff 45 f0             	incl   -0x10(%ebp)
  803c6a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803c6e:	7e dc                	jle    803c4c <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803c70:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803c77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c7a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803c7d:	eb 23                	jmp    803ca2 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803c7f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c82:	c1 e0 04             	shl    $0x4,%eax
  803c85:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c8a:	8b 00                	mov    (%eax),%eax
  803c8c:	85 c0                	test   %eax,%eax
  803c8e:	74 0f                	je     803c9f <alloc_block+0x7b>
			found = 1;
  803c90:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803c97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c9a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803c9d:	eb 09                	jmp    803ca8 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803c9f:	ff 45 e4             	incl   -0x1c(%ebp)
  803ca2:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803ca6:	7e d7                	jle    803c7f <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803ca8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803cac:	0f 85 4e 03 00 00    	jne    804000 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803cb2:	e8 f7 f2 ff ff       	call   802fae <create_buddy_space>
  803cb7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803cba:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803cbe:	75 0a                	jne    803cca <alloc_block+0xa6>
  803cc0:	b8 00 00 00 00       	mov    $0x0,%eax
  803cc5:	e9 0e 04 00 00       	jmp    8040d8 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803cca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803ccd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803cd0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803cd3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803cd6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803cd9:	05 00 08 00 00       	add    $0x800,%eax
  803cde:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803ce1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803ce4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803ce7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803cee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cf1:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803cf4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cf7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803cfb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cfe:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803d01:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803d05:	75 14                	jne    803d1b <alloc_block+0xf7>
  803d07:	83 ec 04             	sub    $0x4,%esp
  803d0a:	68 28 58 80 00       	push   $0x805828
  803d0f:	6a 5a                	push   $0x5a
  803d11:	68 4b 58 80 00       	push   $0x80584b
  803d16:	e8 50 df ff ff       	call   801c6b <_panic>
  803d1b:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803d21:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d24:	89 50 02             	mov    %edx,0x2(%eax)
  803d27:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d2a:	8b 40 02             	mov    0x2(%eax),%eax
  803d2d:	85 c0                	test   %eax,%eax
  803d2f:	74 0d                	je     803d3e <alloc_block+0x11a>
  803d31:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803d36:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803d39:	89 50 06             	mov    %edx,0x6(%eax)
  803d3c:	eb 08                	jmp    803d46 <alloc_block+0x122>
  803d3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d41:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803d46:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d49:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803d4e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d51:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d58:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803d5d:	40                   	inc    %eax
  803d5e:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803d63:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803d67:	75 14                	jne    803d7d <alloc_block+0x159>
  803d69:	83 ec 04             	sub    $0x4,%esp
  803d6c:	68 28 58 80 00       	push   $0x805828
  803d71:	6a 5b                	push   $0x5b
  803d73:	68 4b 58 80 00       	push   $0x80584b
  803d78:	e8 ee de ff ff       	call   801c6b <_panic>
  803d7d:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803d83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d86:	89 50 02             	mov    %edx,0x2(%eax)
  803d89:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d8c:	8b 40 02             	mov    0x2(%eax),%eax
  803d8f:	85 c0                	test   %eax,%eax
  803d91:	74 0d                	je     803da0 <alloc_block+0x17c>
  803d93:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803d98:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803d9b:	89 50 06             	mov    %edx,0x6(%eax)
  803d9e:	eb 08                	jmp    803da8 <alloc_block+0x184>
  803da0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803da3:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803da8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dab:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803db0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803db3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dba:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803dbf:	40                   	inc    %eax
  803dc0:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803dc5:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803dcc:	e9 2f 02 00 00       	jmp    804000 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803dd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dd4:	c1 e0 04             	shl    $0x4,%eax
  803dd7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ddc:	8b 00                	mov    (%eax),%eax
  803dde:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803de1:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803de5:	75 14                	jne    803dfb <alloc_block+0x1d7>
  803de7:	83 ec 04             	sub    $0x4,%esp
  803dea:	68 63 58 80 00       	push   $0x805863
  803def:	6a 62                	push   $0x62
  803df1:	68 4b 58 80 00       	push   $0x80584b
  803df6:	e8 70 de ff ff       	call   801c6b <_panic>
  803dfb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803dfe:	8b 40 02             	mov    0x2(%eax),%eax
  803e01:	85 c0                	test   %eax,%eax
  803e03:	74 11                	je     803e16 <alloc_block+0x1f2>
  803e05:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e08:	8b 40 02             	mov    0x2(%eax),%eax
  803e0b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e0e:	8b 52 06             	mov    0x6(%edx),%edx
  803e11:	89 50 06             	mov    %edx,0x6(%eax)
  803e14:	eb 14                	jmp    803e2a <alloc_block+0x206>
  803e16:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e19:	8b 40 06             	mov    0x6(%eax),%eax
  803e1c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e1f:	c1 e2 04             	shl    $0x4,%edx
  803e22:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803e28:	89 02                	mov    %eax,(%edx)
  803e2a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e2d:	8b 40 06             	mov    0x6(%eax),%eax
  803e30:	85 c0                	test   %eax,%eax
  803e32:	74 11                	je     803e45 <alloc_block+0x221>
  803e34:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e37:	8b 40 06             	mov    0x6(%eax),%eax
  803e3a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e3d:	8b 52 02             	mov    0x2(%edx),%edx
  803e40:	89 50 02             	mov    %edx,0x2(%eax)
  803e43:	eb 14                	jmp    803e59 <alloc_block+0x235>
  803e45:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e48:	8b 40 02             	mov    0x2(%eax),%eax
  803e4b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e4e:	c1 e2 04             	shl    $0x4,%edx
  803e51:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803e57:	89 02                	mov    %eax,(%edx)
  803e59:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e5c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e63:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e66:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e70:	c1 e0 04             	shl    $0x4,%eax
  803e73:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e78:	8b 00                	mov    (%eax),%eax
  803e7a:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e80:	c1 e0 04             	shl    $0x4,%eax
  803e83:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e88:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803e8a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e8d:	48                   	dec    %eax
  803e8e:	ba 01 00 00 00       	mov    $0x1,%edx
  803e93:	88 c1                	mov    %al,%cl
  803e95:	d3 e2                	shl    %cl,%edx
  803e97:	89 d0                	mov    %edx,%eax
  803e99:	89 c2                	mov    %eax,%edx
  803e9b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e9e:	31 d0                	xor    %edx,%eax
  803ea0:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803ea3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803ea6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803ea9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eac:	8d 50 ff             	lea    -0x1(%eax),%edx
  803eaf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803eb2:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803eb4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803eb7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803ebb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ebe:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803ec2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ec5:	8d 50 ff             	lea    -0x1(%eax),%edx
  803ec8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ecb:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803ecd:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803ed1:	75 14                	jne    803ee7 <alloc_block+0x2c3>
  803ed3:	83 ec 04             	sub    $0x4,%esp
  803ed6:	68 28 58 80 00       	push   $0x805828
  803edb:	6a 69                	push   $0x69
  803edd:	68 4b 58 80 00       	push   $0x80584b
  803ee2:	e8 84 dd ff ff       	call   801c6b <_panic>
  803ee7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eea:	48                   	dec    %eax
  803eeb:	c1 e0 04             	shl    $0x4,%eax
  803eee:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ef3:	8b 10                	mov    (%eax),%edx
  803ef5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ef8:	89 50 02             	mov    %edx,0x2(%eax)
  803efb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803efe:	8b 40 02             	mov    0x2(%eax),%eax
  803f01:	85 c0                	test   %eax,%eax
  803f03:	74 16                	je     803f1b <alloc_block+0x2f7>
  803f05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f08:	48                   	dec    %eax
  803f09:	c1 e0 04             	shl    $0x4,%eax
  803f0c:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f11:	8b 00                	mov    (%eax),%eax
  803f13:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803f16:	89 50 06             	mov    %edx,0x6(%eax)
  803f19:	eb 12                	jmp    803f2d <alloc_block+0x309>
  803f1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f1e:	48                   	dec    %eax
  803f1f:	c1 e0 04             	shl    $0x4,%eax
  803f22:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803f28:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f2b:	89 02                	mov    %eax,(%edx)
  803f2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f30:	48                   	dec    %eax
  803f31:	c1 e0 04             	shl    $0x4,%eax
  803f34:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803f3a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f3d:	89 02                	mov    %eax,(%edx)
  803f3f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f42:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4c:	48                   	dec    %eax
  803f4d:	89 c2                	mov    %eax,%edx
  803f4f:	c1 e2 04             	shl    $0x4,%edx
  803f52:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803f58:	8b 12                	mov    (%edx),%edx
  803f5a:	42                   	inc    %edx
  803f5b:	c1 e0 04             	shl    $0x4,%eax
  803f5e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f63:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803f65:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f69:	75 14                	jne    803f7f <alloc_block+0x35b>
  803f6b:	83 ec 04             	sub    $0x4,%esp
  803f6e:	68 28 58 80 00       	push   $0x805828
  803f73:	6a 6a                	push   $0x6a
  803f75:	68 4b 58 80 00       	push   $0x80584b
  803f7a:	e8 ec dc ff ff       	call   801c6b <_panic>
  803f7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f82:	48                   	dec    %eax
  803f83:	c1 e0 04             	shl    $0x4,%eax
  803f86:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f8b:	8b 10                	mov    (%eax),%edx
  803f8d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f90:	89 50 02             	mov    %edx,0x2(%eax)
  803f93:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f96:	8b 40 02             	mov    0x2(%eax),%eax
  803f99:	85 c0                	test   %eax,%eax
  803f9b:	74 16                	je     803fb3 <alloc_block+0x38f>
  803f9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fa0:	48                   	dec    %eax
  803fa1:	c1 e0 04             	shl    $0x4,%eax
  803fa4:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803fa9:	8b 00                	mov    (%eax),%eax
  803fab:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fae:	89 50 06             	mov    %edx,0x6(%eax)
  803fb1:	eb 12                	jmp    803fc5 <alloc_block+0x3a1>
  803fb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fb6:	48                   	dec    %eax
  803fb7:	c1 e0 04             	shl    $0x4,%eax
  803fba:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803fc0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fc3:	89 02                	mov    %eax,(%edx)
  803fc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc8:	48                   	dec    %eax
  803fc9:	c1 e0 04             	shl    $0x4,%eax
  803fcc:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803fd2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fd5:	89 02                	mov    %eax,(%edx)
  803fd7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fda:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fe1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fe4:	48                   	dec    %eax
  803fe5:	89 c2                	mov    %eax,%edx
  803fe7:	c1 e2 04             	shl    $0x4,%edx
  803fea:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803ff0:	8b 12                	mov    (%edx),%edx
  803ff2:	42                   	inc    %edx
  803ff3:	c1 e0 04             	shl    $0x4,%eax
  803ff6:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ffb:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803ffd:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804000:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804003:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804006:	0f 87 c5 fd ff ff    	ja     803dd1 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80400c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80400f:	c1 e0 04             	shl    $0x4,%eax
  804012:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804017:	8b 00                	mov    (%eax),%eax
  804019:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80401c:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804020:	75 14                	jne    804036 <alloc_block+0x412>
  804022:	83 ec 04             	sub    $0x4,%esp
  804025:	68 63 58 80 00       	push   $0x805863
  80402a:	6a 6e                	push   $0x6e
  80402c:	68 4b 58 80 00       	push   $0x80584b
  804031:	e8 35 dc ff ff       	call   801c6b <_panic>
  804036:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804039:	8b 40 02             	mov    0x2(%eax),%eax
  80403c:	85 c0                	test   %eax,%eax
  80403e:	74 11                	je     804051 <alloc_block+0x42d>
  804040:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804043:	8b 40 02             	mov    0x2(%eax),%eax
  804046:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804049:	8b 52 06             	mov    0x6(%edx),%edx
  80404c:	89 50 06             	mov    %edx,0x6(%eax)
  80404f:	eb 14                	jmp    804065 <alloc_block+0x441>
  804051:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804054:	8b 40 06             	mov    0x6(%eax),%eax
  804057:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80405a:	c1 e2 04             	shl    $0x4,%edx
  80405d:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804063:	89 02                	mov    %eax,(%edx)
  804065:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804068:	8b 40 06             	mov    0x6(%eax),%eax
  80406b:	85 c0                	test   %eax,%eax
  80406d:	74 11                	je     804080 <alloc_block+0x45c>
  80406f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804072:	8b 40 06             	mov    0x6(%eax),%eax
  804075:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804078:	8b 52 02             	mov    0x2(%edx),%edx
  80407b:	89 50 02             	mov    %edx,0x2(%eax)
  80407e:	eb 14                	jmp    804094 <alloc_block+0x470>
  804080:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804083:	8b 40 02             	mov    0x2(%eax),%eax
  804086:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804089:	c1 e2 04             	shl    $0x4,%edx
  80408c:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804092:	89 02                	mov    %eax,(%edx)
  804094:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804097:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80409e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040a1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040ab:	c1 e0 04             	shl    $0x4,%eax
  8040ae:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040b3:	8b 00                	mov    (%eax),%eax
  8040b5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8040b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040bb:	c1 e0 04             	shl    $0x4,%eax
  8040be:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040c3:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8040c5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040c8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8040cc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040cf:	83 c0 0a             	add    $0xa,%eax
  8040d2:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8040d5:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8040d8:	c9                   	leave  
  8040d9:	c3                   	ret    

008040da <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8040da:	55                   	push   %ebp
  8040db:	89 e5                	mov    %esp,%ebp
  8040dd:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8040e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8040e3:	83 e8 0a             	sub    $0xa,%eax
  8040e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8040e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8040ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8040f6:	e9 1a 01 00 00       	jmp    804215 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8040fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040fe:	83 c0 0a             	add    $0xa,%eax
  804101:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804104:	ff 75 ec             	pushl  -0x14(%ebp)
  804107:	e8 e8 fa ff ff       	call   803bf4 <get_block_size>
  80410c:	83 c4 04             	add    $0x4,%esp
  80410f:	33 45 f4             	xor    -0xc(%ebp),%eax
  804112:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804115:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804118:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80411b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80411e:	8a 40 01             	mov    0x1(%eax),%al
  804121:	3c 01                	cmp    $0x1,%al
  804123:	0f 85 f9 00 00 00    	jne    804222 <free_block+0x148>
  804129:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80412c:	8a 10                	mov    (%eax),%dl
  80412e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804131:	8a 00                	mov    (%eax),%al
  804133:	38 c2                	cmp    %al,%dl
  804135:	0f 85 e7 00 00 00    	jne    804222 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80413b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80413e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804141:	73 06                	jae    804149 <free_block+0x6f>
  804143:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804146:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804149:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80414d:	75 17                	jne    804166 <free_block+0x8c>
  80414f:	83 ec 04             	sub    $0x4,%esp
  804152:	68 63 58 80 00       	push   $0x805863
  804157:	68 83 00 00 00       	push   $0x83
  80415c:	68 4b 58 80 00       	push   $0x80584b
  804161:	e8 05 db ff ff       	call   801c6b <_panic>
  804166:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804169:	8b 40 02             	mov    0x2(%eax),%eax
  80416c:	85 c0                	test   %eax,%eax
  80416e:	74 11                	je     804181 <free_block+0xa7>
  804170:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804173:	8b 40 02             	mov    0x2(%eax),%eax
  804176:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804179:	8b 52 06             	mov    0x6(%edx),%edx
  80417c:	89 50 06             	mov    %edx,0x6(%eax)
  80417f:	eb 19                	jmp    80419a <free_block+0xc0>
  804181:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804184:	8a 00                	mov    (%eax),%al
  804186:	0f b6 d0             	movzbl %al,%edx
  804189:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80418c:	8b 40 06             	mov    0x6(%eax),%eax
  80418f:	c1 e2 04             	shl    $0x4,%edx
  804192:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804198:	89 02                	mov    %eax,(%edx)
  80419a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80419d:	8b 40 06             	mov    0x6(%eax),%eax
  8041a0:	85 c0                	test   %eax,%eax
  8041a2:	74 11                	je     8041b5 <free_block+0xdb>
  8041a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041a7:	8b 40 06             	mov    0x6(%eax),%eax
  8041aa:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8041ad:	8b 52 02             	mov    0x2(%edx),%edx
  8041b0:	89 50 02             	mov    %edx,0x2(%eax)
  8041b3:	eb 19                	jmp    8041ce <free_block+0xf4>
  8041b5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041b8:	8a 00                	mov    (%eax),%al
  8041ba:	0f b6 d0             	movzbl %al,%edx
  8041bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041c0:	8b 40 02             	mov    0x2(%eax),%eax
  8041c3:	c1 e2 04             	shl    $0x4,%edx
  8041c6:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8041cc:	89 02                	mov    %eax,(%edx)
  8041ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041d1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041db:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041e5:	8a 00                	mov    (%eax),%al
  8041e7:	0f b6 c0             	movzbl %al,%eax
  8041ea:	89 c2                	mov    %eax,%edx
  8041ec:	c1 e2 04             	shl    $0x4,%edx
  8041ef:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8041f5:	8b 12                	mov    (%edx),%edx
  8041f7:	4a                   	dec    %edx
  8041f8:	c1 e0 04             	shl    $0x4,%eax
  8041fb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804200:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804202:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804205:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804208:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80420b:	8a 00                	mov    (%eax),%al
  80420d:	8d 50 01             	lea    0x1(%eax),%edx
  804210:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804213:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804215:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804218:	8a 00                	mov    (%eax),%al
  80421a:	3c 0b                	cmp    $0xb,%al
  80421c:	0f 86 d9 fe ff ff    	jbe    8040fb <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804225:	8a 00                	mov    (%eax),%al
  804227:	3c 0b                	cmp    $0xb,%al
  804229:	76 1c                	jbe    804247 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80422b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80422e:	83 c0 0a             	add    $0xa,%eax
  804231:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804234:	83 ec 0c             	sub    $0xc,%esp
  804237:	ff 75 e0             	pushl  -0x20(%ebp)
  80423a:	e8 b9 ed ff ff       	call   802ff8 <delete_buddy_space>
  80423f:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804242:	e9 af 00 00 00       	jmp    8042f6 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804247:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80424b:	75 17                	jne    804264 <free_block+0x18a>
  80424d:	83 ec 04             	sub    $0x4,%esp
  804250:	68 28 58 80 00       	push   $0x805828
  804255:	68 8d 00 00 00       	push   $0x8d
  80425a:	68 4b 58 80 00       	push   $0x80584b
  80425f:	e8 07 da ff ff       	call   801c6b <_panic>
  804264:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804267:	8a 00                	mov    (%eax),%al
  804269:	0f b6 c0             	movzbl %al,%eax
  80426c:	c1 e0 04             	shl    $0x4,%eax
  80426f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804274:	8b 10                	mov    (%eax),%edx
  804276:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804279:	89 50 02             	mov    %edx,0x2(%eax)
  80427c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80427f:	8b 40 02             	mov    0x2(%eax),%eax
  804282:	85 c0                	test   %eax,%eax
  804284:	74 1a                	je     8042a0 <free_block+0x1c6>
  804286:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804289:	8a 00                	mov    (%eax),%al
  80428b:	0f b6 c0             	movzbl %al,%eax
  80428e:	c1 e0 04             	shl    $0x4,%eax
  804291:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804296:	8b 00                	mov    (%eax),%eax
  804298:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80429b:	89 50 06             	mov    %edx,0x6(%eax)
  80429e:	eb 16                	jmp    8042b6 <free_block+0x1dc>
  8042a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042a3:	8a 00                	mov    (%eax),%al
  8042a5:	0f b6 c0             	movzbl %al,%eax
  8042a8:	c1 e0 04             	shl    $0x4,%eax
  8042ab:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8042b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042b4:	89 02                	mov    %eax,(%edx)
  8042b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042b9:	8a 00                	mov    (%eax),%al
  8042bb:	0f b6 c0             	movzbl %al,%eax
  8042be:	c1 e0 04             	shl    $0x4,%eax
  8042c1:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  8042c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042ca:	89 02                	mov    %eax,(%edx)
  8042cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d9:	8a 00                	mov    (%eax),%al
  8042db:	0f b6 c0             	movzbl %al,%eax
  8042de:	89 c2                	mov    %eax,%edx
  8042e0:	c1 e2 04             	shl    $0x4,%edx
  8042e3:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042e9:	8b 12                	mov    (%edx),%edx
  8042eb:	42                   	inc    %edx
  8042ec:	c1 e0 04             	shl    $0x4,%eax
  8042ef:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042f4:	89 10                	mov    %edx,(%eax)
}
  8042f6:	90                   	nop
  8042f7:	c9                   	leave  
  8042f8:	c3                   	ret    

008042f9 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8042f9:	55                   	push   %ebp
  8042fa:	89 e5                	mov    %esp,%ebp
  8042fc:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8042ff:	83 ec 04             	sub    $0x4,%esp
  804302:	68 84 58 80 00       	push   $0x805884
  804307:	68 9c 00 00 00       	push   $0x9c
  80430c:	68 4b 58 80 00       	push   $0x80584b
  804311:	e8 55 d9 ff ff       	call   801c6b <_panic>
  804316:	66 90                	xchg   %ax,%ax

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
