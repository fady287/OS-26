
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
  800067:	e8 66 37 00 00       	call   8037d2 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 a9 37 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 80 2f 00 00       	call   803047 <malloc>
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
  8000df:	e8 ee 36 00 00       	call   8037d2 <sys_calculate_free_frames>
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
  800125:	68 00 4a 80 00       	push   $0x804a00
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 51 1e 00 00       	call   801f82 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 e4 36 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 7c 4a 80 00       	push   $0x804a7c
  800150:	6a 0c                	push   $0xc
  800152:	e8 2b 1e 00 00       	call   801f82 <cprintf_colored>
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
  800174:	e8 59 36 00 00       	call   8037d2 <sys_calculate_free_frames>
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
  8001b9:	e8 14 36 00 00       	call   8037d2 <sys_calculate_free_frames>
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
  8001f8:	68 f4 4a 80 00       	push   $0x804af4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 7e 1d 00 00       	call   801f82 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 11 36 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 80 4b 80 00       	push   $0x804b80
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 51 1d 00 00       	call   801f82 <cprintf_colored>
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
  800270:	e8 e8 38 00 00       	call   803b5d <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 f8 4b 80 00       	push   $0x804bf8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 ec 1c 00 00       	call   801f82 <cprintf_colored>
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
  8002ae:	e8 1f 35 00 00       	call   8037d2 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 62 35 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 c0 2f 00 00       	call   803291 <free>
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
  8002fc:	e8 1c 35 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 30 4c 80 00       	push   $0x804c30
  800318:	6a 0c                	push   $0xc
  80031a:	e8 63 1c 00 00       	call   801f82 <cprintf_colored>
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
  8003b4:	68 7c 4c 80 00       	push   $0x804c7c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 c2 1b 00 00       	call   801f82 <cprintf_colored>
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
  8003d8:	e8 80 37 00 00       	call   803b5d <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 b8 4c 80 00       	push   $0x804cb8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 84 1b 00 00       	call   801f82 <cprintf_colored>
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
  800414:	68 f0 4c 80 00       	push   $0x804cf0
  800419:	6a 03                	push   $0x3
  80041b:	e8 62 1b 00 00       	call   801f82 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 1a 2c 00 00       	call   803047 <malloc>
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
  800479:	68 3c 4d 80 00       	push   $0x804d3c
  80047e:	6a 03                	push   $0x3
  800480:	e8 fd 1a 00 00       	call   801f82 <cprintf_colored>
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
  800542:	68 6c 4d 80 00       	push   $0x804d6c
  800547:	6a 0c                	push   $0xc
  800549:	e8 34 1a 00 00       	call   801f82 <cprintf_colored>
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
  80061c:	68 6c 4d 80 00       	push   $0x804d6c
  800621:	6a 0c                	push   $0xc
  800623:	e8 5a 19 00 00       	call   801f82 <cprintf_colored>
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
  8006f6:	68 6c 4d 80 00       	push   $0x804d6c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 80 18 00 00       	call   801f82 <cprintf_colored>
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
  8007d0:	68 6c 4d 80 00       	push   $0x804d6c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 a6 17 00 00       	call   801f82 <cprintf_colored>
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
  8008aa:	68 6c 4d 80 00       	push   $0x804d6c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 cc 16 00 00       	call   801f82 <cprintf_colored>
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
  800984:	68 6c 4d 80 00       	push   $0x804d6c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 f2 15 00 00       	call   801f82 <cprintf_colored>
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
  800a82:	68 6c 4d 80 00       	push   $0x804d6c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 f4 14 00 00       	call   801f82 <cprintf_colored>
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
  800b80:	68 6c 4d 80 00       	push   $0x804d6c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 f6 13 00 00       	call   801f82 <cprintf_colored>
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
  800c7e:	68 6c 4d 80 00       	push   $0x804d6c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 f8 12 00 00       	call   801f82 <cprintf_colored>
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
  800d7c:	68 6c 4d 80 00       	push   $0x804d6c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 fa 11 00 00       	call   801f82 <cprintf_colored>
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
  800e69:	68 6c 4d 80 00       	push   $0x804d6c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 0d 11 00 00       	call   801f82 <cprintf_colored>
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
  800f56:	68 6c 4d 80 00       	push   $0x804d6c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 20 10 00 00       	call   801f82 <cprintf_colored>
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
  801043:	68 6c 4d 80 00       	push   $0x804d6c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 33 0f 00 00       	call   801f82 <cprintf_colored>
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
  801066:	68 be 4d 80 00       	push   $0x804dbe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 10 0f 00 00       	call   801f82 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 47 27 00 00       	call   8037d2 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 87 27 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 81 1f 00 00       	call   803047 <malloc>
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
  8010f0:	68 dc 4d 80 00       	push   $0x804ddc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 86 0e 00 00       	call   801f82 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 19 27 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 18 4e 80 00       	push   $0x804e18
  801121:	6a 0c                	push   $0xc
  801123:	e8 5a 0e 00 00       	call   801f82 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 a2 26 00 00       	call   8037d2 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 88 4e 80 00       	push   $0x804e88
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 2e 0e 00 00       	call   801f82 <cprintf_colored>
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
  80117e:	e8 c4 1e 00 00       	call   803047 <malloc>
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
  801225:	68 d0 4e 80 00       	push   $0x804ed0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 51 0d 00 00       	call   801f82 <cprintf_colored>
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
  801256:	e8 02 29 00 00       	call   803b5d <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 30 4f 80 00       	push   $0x804f30
  801275:	6a 0c                	push   $0xc
  801277:	e8 06 0d 00 00       	call   801f82 <cprintf_colored>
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
  801297:	e8 80 15 00 00       	call   80281c <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 16 25 00 00       	call   8037d2 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 59 25 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 74 4f 80 00       	push   $0x804f74
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 90 0c 00 00       	call   801f82 <cprintf_colored>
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
  801339:	68 ac 4f 80 00       	push   $0x804fac
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 cb 4f 80 00       	push   $0x804fcb
  801348:	e8 3a 09 00 00       	call   801c87 <_panic>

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
  801391:	68 e8 4f 80 00       	push   $0x804fe8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 cb 4f 80 00       	push   $0x804fcb
  8013a0:	e8 e2 08 00 00       	call   801c87 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 08 50 80 00       	push   $0x805008
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 ce 0b 00 00       	call   801f82 <cprintf_colored>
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
  8013e3:	68 60 50 80 00       	push   $0x805060
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 93 0b 00 00       	call   801f82 <cprintf_colored>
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
  801420:	68 ac 50 80 00       	push   $0x8050ac
  801425:	6a 03                	push   $0x3
  801427:	e8 56 0b 00 00       	call   801f82 <cprintf_colored>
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
  80149f:	68 ec 50 80 00       	push   $0x8050ec
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 d7 0a 00 00       	call   801f82 <cprintf_colored>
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
  80155a:	68 44 51 80 00       	push   $0x805144
  80155f:	6a 03                	push   $0x3
  801561:	e8 1c 0a 00 00       	call   801f82 <cprintf_colored>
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
  8015fe:	68 6b 51 80 00       	push   $0x80516b
  801603:	6a 0c                	push   $0xc
  801605:	e8 78 09 00 00       	call   801f82 <cprintf_colored>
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
  80162b:	68 80 51 80 00       	push   $0x805180
  801630:	6a 03                	push   $0x3
  801632:	e8 4b 09 00 00       	call   801f82 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 d0 21 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ac 51 80 00       	push   $0x8051ac
  801667:	6a 0c                	push   $0xc
  801669:	e8 14 09 00 00       	call   801f82 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 59 21 00 00       	call   8037d2 <sys_calculate_free_frames>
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
  8016cd:	68 18 52 80 00       	push   $0x805218
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 a9 08 00 00       	call   801f82 <cprintf_colored>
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
  801713:	68 70 52 80 00       	push   $0x805270
  801718:	6a 0f                	push   $0xf
  80171a:	68 9d 52 80 00       	push   $0x80529d
  80171f:	e8 63 05 00 00       	call   801c87 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801724:	c7 45 f0 00 00 00 80 	movl   $0x80000000,-0x10(%ebp)

	int extraPages = 2;
  80172b:	c7 45 f4 02 00 00 00 	movl   $0x2,-0xc(%ebp)
	int32 parentenvID = sys_getparentenvid();
  801732:	e8 7c 22 00 00       	call   8039b3 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int diff, expected;
	int freeFrames, usedDiskPages ;

	//GET: z then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 e3 1f 00 00       	call   803722 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 8e 20 00 00       	call   8037d2 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 d1 20 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 b8 52 80 00       	push   $0x8052b8
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 02 1e 00 00       	call   803561 <sget>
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
  80177c:	68 bc 52 80 00       	push   $0x8052bc
  801781:	6a 26                	push   $0x26
  801783:	68 9d 52 80 00       	push   $0x80529d
  801788:	e8 fa 04 00 00       	call   801c87 <_panic>
		expected = 1 ; /* 1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 36 20 00 00       	call   8037d2 <sys_calculate_free_frames>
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
  8017ca:	e8 03 20 00 00       	call   8037d2 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 38 53 80 00       	push   $0x805338
  8017e0:	6a 2a                	push   $0x2a
  8017e2:	68 9d 52 80 00       	push   $0x80529d
  8017e7:	e8 9b 04 00 00       	call   801c87 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 2c 20 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 d6 53 80 00       	push   $0x8053d6
  8017fe:	6a 2b                	push   $0x2b
  801800:	68 9d 52 80 00       	push   $0x80529d
  801805:	e8 7d 04 00 00       	call   801c87 <_panic>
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
  801835:	e8 02 1f 00 00       	call   80373c <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 e3 1e 00 00       	call   803722 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 8e 1f 00 00       	call   8037d2 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 d1 1f 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 f3 53 80 00       	push   $0x8053f3
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 02 1d 00 00       	call   803561 <sget>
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
  801881:	68 bc 52 80 00       	push   $0x8052bc
  801886:	6a 37                	push   $0x37
  801888:	68 9d 52 80 00       	push   $0x80529d
  80188d:	e8 f5 03 00 00       	call   801c87 <_panic>
		expected = 0;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 31 1f 00 00       	call   8037d2 <sys_calculate_free_frames>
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
  8018c9:	e8 04 1f 00 00       	call   8037d2 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 f8 53 80 00       	push   $0x8053f8
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 9d 52 80 00       	push   $0x80529d
  8018e5:	e8 9d 03 00 00       	call   801c87 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 2e 1f 00 00       	call   80381d <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 d6 53 80 00       	push   $0x8053d6
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 9d 52 80 00       	push   $0x80529d
  801903:	e8 7f 03 00 00       	call   801c87 <_panic>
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
  801933:	e8 04 1e 00 00       	call   80373c <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 0a             	cmp    $0xa,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 90 54 80 00       	push   $0x805490
  80194a:	6a 42                	push   $0x42
  80194c:	68 9d 52 80 00       	push   $0x80529d
  801951:	e8 31 03 00 00       	call   801c87 <_panic>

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
  80196c:	68 90 54 80 00       	push   $0x805490
  801971:	6a 46                	push   $0x46
  801973:	68 9d 52 80 00       	push   $0x80529d
  801978:	e8 0a 03 00 00       	call   801c87 <_panic>

	inctst();
  80197d:	e8 20 21 00 00       	call   803aa2 <inctst>

	//sync with master
	while (gettst() != 5) ;
  801982:	90                   	nop
  801983:	e8 34 21 00 00       	call   803abc <gettst>
  801988:	83 f8 05             	cmp    $0x5,%eax
  80198b:	75 f6                	jne    801983 <_main+0x295>

	//Attempt to edit the ReadOnly object, it should panic
	sys_bypassPageFault(6);
  80198d:	83 ec 0c             	sub    $0xc,%esp
  801990:	6a 06                	push   $0x6
  801992:	e8 85 20 00 00       	call   803a1c <sys_bypassPageFault>
  801997:	83 c4 10             	add    $0x10,%esp
	atomic_cprintf("Attempt to edit the ReadOnly object @ va = %x\n", x);
  80199a:	83 ec 08             	sub    $0x8,%esp
  80199d:	ff 75 d0             	pushl  -0x30(%ebp)
  8019a0:	68 c8 54 80 00       	push   $0x8054c8
  8019a5:	e8 1d 06 00 00       	call   801fc7 <atomic_cprintf>
  8019aa:	83 c4 10             	add    $0x10,%esp
	*x = 100;
  8019ad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b0:	c7 00 64 00 00 00    	movl   $0x64,(%eax)

	sys_bypassPageFault(0);
  8019b6:	83 ec 0c             	sub    $0xc,%esp
  8019b9:	6a 00                	push   $0x0
  8019bb:	e8 5c 20 00 00       	call   803a1c <sys_bypassPageFault>
  8019c0:	83 c4 10             	add    $0x10,%esp

	inctst();
  8019c3:	e8 da 20 00 00       	call   803aa2 <inctst>
	if (*x == 100)
  8019c8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019cb:	8b 00                	mov    (%eax),%eax
  8019cd:	83 f8 64             	cmp    $0x64,%eax
  8019d0:	75 14                	jne    8019e6 <_main+0x2f8>
		panic("Test FAILED! it should not edit the variable x since it's a read-only!") ;
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	68 f8 54 80 00       	push   $0x8054f8
  8019da:	6a 56                	push   $0x56
  8019dc:	68 9d 52 80 00       	push   $0x80529d
  8019e1:	e8 a1 02 00 00       	call   801c87 <_panic>

	cprintf_colored(TEXT_green, "Slave2 completed.\n");
  8019e6:	83 ec 08             	sub    $0x8,%esp
  8019e9:	68 3f 55 80 00       	push   $0x80553f
  8019ee:	6a 02                	push   $0x2
  8019f0:	e8 8d 05 00 00       	call   801f82 <cprintf_colored>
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
  801a16:	e8 7f 1f 00 00       	call   80399a <sys_getenvindex>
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
  801a7b:	0f 84 d4 01 00 00    	je     801c55 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801a81:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801a87:	bb cf 56 80 00       	mov    $0x8056cf,%ebx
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
  801abf:	e8 d6 20 00 00       	call   803b9a <sys_utilities>
  801ac4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801ac7:	e8 56 1c 00 00       	call   803722 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801acc:	83 ec 0c             	sub    $0xc,%esp
  801acf:	68 6c 55 80 00       	push   $0x80556c
  801ad4:	e8 7c 04 00 00       	call   801f55 <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801adc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801adf:	85 c0                	test   %eax,%eax
  801ae1:	74 58                	je     801b3b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ae3:	e8 d0 20 00 00       	call   803bb8 <sys_get_optimal_num_faults>
  801ae8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801aeb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801af1:	bb 33 57 80 00       	mov    $0x805733,%ebx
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
  801b1e:	e8 77 20 00 00       	call   803b9a <sys_utilities>
  801b23:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b26:	83 ec 08             	sub    $0x8,%esp
  801b29:	ff 75 dc             	pushl  -0x24(%ebp)
  801b2c:	68 94 55 80 00       	push   $0x805594
  801b31:	e8 1f 04 00 00       	call   801f55 <cprintf>
  801b36:	83 c4 10             	add    $0x10,%esp
  801b39:	eb 59                	jmp    801b94 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801b3b:	a1 38 62 94 00       	mov    0x946238,%eax
  801b40:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801b46:	a1 38 62 94 00       	mov    0x946238,%eax
  801b4b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801b51:	83 ec 04             	sub    $0x4,%esp
  801b54:	52                   	push   %edx
  801b55:	50                   	push   %eax
  801b56:	68 b8 55 80 00       	push   $0x8055b8
  801b5b:	e8 f5 03 00 00       	call   801f55 <cprintf>
  801b60:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801b63:	a1 38 62 94 00       	mov    0x946238,%eax
  801b68:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801b6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b73:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801b79:	a1 38 62 94 00       	mov    0x946238,%eax
  801b7e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801b84:	51                   	push   %ecx
  801b85:	52                   	push   %edx
  801b86:	50                   	push   %eax
  801b87:	68 e4 55 80 00       	push   $0x8055e4
  801b8c:	e8 c4 03 00 00       	call   801f55 <cprintf>
  801b91:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801b94:	a1 38 62 94 00       	mov    0x946238,%eax
  801b99:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801b9f:	83 ec 08             	sub    $0x8,%esp
  801ba2:	50                   	push   %eax
  801ba3:	68 41 56 80 00       	push   $0x805641
  801ba8:	e8 a8 03 00 00       	call   801f55 <cprintf>
  801bad:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801bb0:	83 ec 0c             	sub    $0xc,%esp
  801bb3:	68 5a 56 80 00       	push   $0x80565a
  801bb8:	e8 98 03 00 00       	call   801f55 <cprintf>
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
  801be2:	68 76 56 80 00       	push   $0x805676
  801be7:	e8 69 03 00 00       	call   801f55 <cprintf>
  801bec:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bef:	ff 45 e4             	incl   -0x1c(%ebp)
  801bf2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801bf6:	7e d1                	jle    801bc9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801bf8:	83 ec 0c             	sub    $0xc,%esp
  801bfb:	68 85 56 80 00       	push   $0x805685
  801c00:	e8 50 03 00 00       	call   801f55 <cprintf>
  801c05:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801c08:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801c13:	83 ec 08             	sub    $0x8,%esp
  801c16:	50                   	push   %eax
  801c17:	68 8c 56 80 00       	push   $0x80568c
  801c1c:	e8 34 03 00 00       	call   801f55 <cprintf>
  801c21:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801c24:	a1 38 62 94 00       	mov    0x946238,%eax
  801c29:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801c2f:	83 ec 08             	sub    $0x8,%esp
  801c32:	50                   	push   %eax
  801c33:	68 ac 56 80 00       	push   $0x8056ac
  801c38:	e8 18 03 00 00       	call   801f55 <cprintf>
  801c3d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801c40:	83 ec 0c             	sub    $0xc,%esp
  801c43:	68 6c 55 80 00       	push   $0x80556c
  801c48:	e8 08 03 00 00       	call   801f55 <cprintf>
  801c4d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801c50:	e8 e7 1a 00 00       	call   80373c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801c55:	e8 1f 00 00 00       	call   801c79 <exit>
}
  801c5a:	90                   	nop
  801c5b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801c5e:	5b                   	pop    %ebx
  801c5f:	5e                   	pop    %esi
  801c60:	5f                   	pop    %edi
  801c61:	5d                   	pop    %ebp
  801c62:	c3                   	ret    

00801c63 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801c63:	55                   	push   %ebp
  801c64:	89 e5                	mov    %esp,%ebp
  801c66:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801c69:	83 ec 0c             	sub    $0xc,%esp
  801c6c:	6a 00                	push   $0x0
  801c6e:	e8 f3 1c 00 00       	call   803966 <sys_destroy_env>
  801c73:	83 c4 10             	add    $0x10,%esp
}
  801c76:	90                   	nop
  801c77:	c9                   	leave  
  801c78:	c3                   	ret    

00801c79 <exit>:

void
exit(void)
{
  801c79:	55                   	push   %ebp
  801c7a:	89 e5                	mov    %esp,%ebp
  801c7c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801c7f:	e8 48 1d 00 00       	call   8039cc <sys_exit_env>
}
  801c84:	90                   	nop
  801c85:	c9                   	leave  
  801c86:	c3                   	ret    

00801c87 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801c87:	55                   	push   %ebp
  801c88:	89 e5                	mov    %esp,%ebp
  801c8a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801c8d:	8d 45 10             	lea    0x10(%ebp),%eax
  801c90:	83 c0 04             	add    $0x4,%eax
  801c93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801c96:	a1 28 63 94 00       	mov    0x946328,%eax
  801c9b:	85 c0                	test   %eax,%eax
  801c9d:	74 16                	je     801cb5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801c9f:	a1 28 63 94 00       	mov    0x946328,%eax
  801ca4:	83 ec 08             	sub    $0x8,%esp
  801ca7:	50                   	push   %eax
  801ca8:	68 98 57 80 00       	push   $0x805798
  801cad:	e8 a3 02 00 00       	call   801f55 <cprintf>
  801cb2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801cb5:	a1 04 60 80 00       	mov    0x806004,%eax
  801cba:	83 ec 0c             	sub    $0xc,%esp
  801cbd:	ff 75 0c             	pushl  0xc(%ebp)
  801cc0:	ff 75 08             	pushl  0x8(%ebp)
  801cc3:	50                   	push   %eax
  801cc4:	68 a0 57 80 00       	push   $0x8057a0
  801cc9:	6a 74                	push   $0x74
  801ccb:	e8 b2 02 00 00       	call   801f82 <cprintf_colored>
  801cd0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801cd3:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd6:	83 ec 08             	sub    $0x8,%esp
  801cd9:	ff 75 f4             	pushl  -0xc(%ebp)
  801cdc:	50                   	push   %eax
  801cdd:	e8 04 02 00 00       	call   801ee6 <vcprintf>
  801ce2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801ce5:	83 ec 08             	sub    $0x8,%esp
  801ce8:	6a 00                	push   $0x0
  801cea:	68 c8 57 80 00       	push   $0x8057c8
  801cef:	e8 f2 01 00 00       	call   801ee6 <vcprintf>
  801cf4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801cf7:	e8 7d ff ff ff       	call   801c79 <exit>

	// should not return here
	while (1) ;
  801cfc:	eb fe                	jmp    801cfc <_panic+0x75>

00801cfe <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801cfe:	55                   	push   %ebp
  801cff:	89 e5                	mov    %esp,%ebp
  801d01:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801d04:	a1 38 62 94 00       	mov    0x946238,%eax
  801d09:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d12:	39 c2                	cmp    %eax,%edx
  801d14:	74 14                	je     801d2a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801d16:	83 ec 04             	sub    $0x4,%esp
  801d19:	68 cc 57 80 00       	push   $0x8057cc
  801d1e:	6a 26                	push   $0x26
  801d20:	68 18 58 80 00       	push   $0x805818
  801d25:	e8 5d ff ff ff       	call   801c87 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801d2a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801d31:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d38:	e9 c5 00 00 00       	jmp    801e02 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801d3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d40:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d47:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4a:	01 d0                	add    %edx,%eax
  801d4c:	8b 00                	mov    (%eax),%eax
  801d4e:	85 c0                	test   %eax,%eax
  801d50:	75 08                	jne    801d5a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801d52:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801d55:	e9 a5 00 00 00       	jmp    801dff <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801d5a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d61:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801d68:	eb 69                	jmp    801dd3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801d6a:	a1 38 62 94 00       	mov    0x946238,%eax
  801d6f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d75:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d78:	89 d0                	mov    %edx,%eax
  801d7a:	01 c0                	add    %eax,%eax
  801d7c:	01 d0                	add    %edx,%eax
  801d7e:	c1 e0 03             	shl    $0x3,%eax
  801d81:	01 c8                	add    %ecx,%eax
  801d83:	8a 40 04             	mov    0x4(%eax),%al
  801d86:	84 c0                	test   %al,%al
  801d88:	75 46                	jne    801dd0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801d8a:	a1 38 62 94 00       	mov    0x946238,%eax
  801d8f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d95:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d98:	89 d0                	mov    %edx,%eax
  801d9a:	01 c0                	add    %eax,%eax
  801d9c:	01 d0                	add    %edx,%eax
  801d9e:	c1 e0 03             	shl    $0x3,%eax
  801da1:	01 c8                	add    %ecx,%eax
  801da3:	8b 00                	mov    (%eax),%eax
  801da5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801da8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dab:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801db0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801db2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbf:	01 c8                	add    %ecx,%eax
  801dc1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801dc3:	39 c2                	cmp    %eax,%edx
  801dc5:	75 09                	jne    801dd0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801dc7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801dce:	eb 15                	jmp    801de5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801dd0:	ff 45 e8             	incl   -0x18(%ebp)
  801dd3:	a1 38 62 94 00       	mov    0x946238,%eax
  801dd8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801dde:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de1:	39 c2                	cmp    %eax,%edx
  801de3:	77 85                	ja     801d6a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801de5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801de9:	75 14                	jne    801dff <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801deb:	83 ec 04             	sub    $0x4,%esp
  801dee:	68 24 58 80 00       	push   $0x805824
  801df3:	6a 3a                	push   $0x3a
  801df5:	68 18 58 80 00       	push   $0x805818
  801dfa:	e8 88 fe ff ff       	call   801c87 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801dff:	ff 45 f0             	incl   -0x10(%ebp)
  801e02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e05:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801e08:	0f 8c 2f ff ff ff    	jl     801d3d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801e0e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e15:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e1c:	eb 26                	jmp    801e44 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e1e:	a1 38 62 94 00       	mov    0x946238,%eax
  801e23:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e29:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e2c:	89 d0                	mov    %edx,%eax
  801e2e:	01 c0                	add    %eax,%eax
  801e30:	01 d0                	add    %edx,%eax
  801e32:	c1 e0 03             	shl    $0x3,%eax
  801e35:	01 c8                	add    %ecx,%eax
  801e37:	8a 40 04             	mov    0x4(%eax),%al
  801e3a:	3c 01                	cmp    $0x1,%al
  801e3c:	75 03                	jne    801e41 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801e3e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e41:	ff 45 e0             	incl   -0x20(%ebp)
  801e44:	a1 38 62 94 00       	mov    0x946238,%eax
  801e49:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e4f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e52:	39 c2                	cmp    %eax,%edx
  801e54:	77 c8                	ja     801e1e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801e56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e59:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801e5c:	74 14                	je     801e72 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801e5e:	83 ec 04             	sub    $0x4,%esp
  801e61:	68 78 58 80 00       	push   $0x805878
  801e66:	6a 44                	push   $0x44
  801e68:	68 18 58 80 00       	push   $0x805818
  801e6d:	e8 15 fe ff ff       	call   801c87 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801e72:	90                   	nop
  801e73:	c9                   	leave  
  801e74:	c3                   	ret    

00801e75 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
  801e78:	53                   	push   %ebx
  801e79:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801e7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e7f:	8b 00                	mov    (%eax),%eax
  801e81:	8d 48 01             	lea    0x1(%eax),%ecx
  801e84:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e87:	89 0a                	mov    %ecx,(%edx)
  801e89:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8c:	88 d1                	mov    %dl,%cl
  801e8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e91:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801e95:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e98:	8b 00                	mov    (%eax),%eax
  801e9a:	3d ff 00 00 00       	cmp    $0xff,%eax
  801e9f:	75 30                	jne    801ed1 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801ea1:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801ea7:	a0 40 62 94 00       	mov    0x946240,%al
  801eac:	0f b6 c0             	movzbl %al,%eax
  801eaf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801eb2:	8b 09                	mov    (%ecx),%ecx
  801eb4:	89 cb                	mov    %ecx,%ebx
  801eb6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801eb9:	83 c1 08             	add    $0x8,%ecx
  801ebc:	52                   	push   %edx
  801ebd:	50                   	push   %eax
  801ebe:	53                   	push   %ebx
  801ebf:	51                   	push   %ecx
  801ec0:	e8 19 18 00 00       	call   8036de <sys_cputs>
  801ec5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ecb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801ed1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed4:	8b 40 04             	mov    0x4(%eax),%eax
  801ed7:	8d 50 01             	lea    0x1(%eax),%edx
  801eda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801edd:	89 50 04             	mov    %edx,0x4(%eax)
}
  801ee0:	90                   	nop
  801ee1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ee4:	c9                   	leave  
  801ee5:	c3                   	ret    

00801ee6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801ee6:	55                   	push   %ebp
  801ee7:	89 e5                	mov    %esp,%ebp
  801ee9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801eef:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801ef6:	00 00 00 
	b.cnt = 0;
  801ef9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801f00:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801f03:	ff 75 0c             	pushl  0xc(%ebp)
  801f06:	ff 75 08             	pushl  0x8(%ebp)
  801f09:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f0f:	50                   	push   %eax
  801f10:	68 75 1e 80 00       	push   $0x801e75
  801f15:	e8 5a 02 00 00       	call   802174 <vprintfmt>
  801f1a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f1d:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801f23:	a0 40 62 94 00       	mov    0x946240,%al
  801f28:	0f b6 c0             	movzbl %al,%eax
  801f2b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801f31:	52                   	push   %edx
  801f32:	50                   	push   %eax
  801f33:	51                   	push   %ecx
  801f34:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f3a:	83 c0 08             	add    $0x8,%eax
  801f3d:	50                   	push   %eax
  801f3e:	e8 9b 17 00 00       	call   8036de <sys_cputs>
  801f43:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801f46:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801f4d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
  801f58:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f5b:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801f62:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f65:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801f68:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6b:	83 ec 08             	sub    $0x8,%esp
  801f6e:	ff 75 f4             	pushl  -0xc(%ebp)
  801f71:	50                   	push   %eax
  801f72:	e8 6f ff ff ff       	call   801ee6 <vcprintf>
  801f77:	83 c4 10             	add    $0x10,%esp
  801f7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f80:	c9                   	leave  
  801f81:	c3                   	ret    

00801f82 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801f82:	55                   	push   %ebp
  801f83:	89 e5                	mov    %esp,%ebp
  801f85:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f88:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f92:	c1 e0 08             	shl    $0x8,%eax
  801f95:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801f9a:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f9d:	83 c0 04             	add    $0x4,%eax
  801fa0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa6:	83 ec 08             	sub    $0x8,%esp
  801fa9:	ff 75 f4             	pushl  -0xc(%ebp)
  801fac:	50                   	push   %eax
  801fad:	e8 34 ff ff ff       	call   801ee6 <vcprintf>
  801fb2:	83 c4 10             	add    $0x10,%esp
  801fb5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801fb8:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801fbf:	07 00 00 

	return cnt;
  801fc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fc5:	c9                   	leave  
  801fc6:	c3                   	ret    

00801fc7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801fc7:	55                   	push   %ebp
  801fc8:	89 e5                	mov    %esp,%ebp
  801fca:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801fcd:	e8 50 17 00 00       	call   803722 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801fd2:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdb:	83 ec 08             	sub    $0x8,%esp
  801fde:	ff 75 f4             	pushl  -0xc(%ebp)
  801fe1:	50                   	push   %eax
  801fe2:	e8 ff fe ff ff       	call   801ee6 <vcprintf>
  801fe7:	83 c4 10             	add    $0x10,%esp
  801fea:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801fed:	e8 4a 17 00 00       	call   80373c <sys_unlock_cons>
	return cnt;
  801ff2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ff5:	c9                   	leave  
  801ff6:	c3                   	ret    

00801ff7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801ff7:	55                   	push   %ebp
  801ff8:	89 e5                	mov    %esp,%ebp
  801ffa:	53                   	push   %ebx
  801ffb:	83 ec 14             	sub    $0x14,%esp
  801ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  802001:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802004:	8b 45 14             	mov    0x14(%ebp),%eax
  802007:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80200a:	8b 45 18             	mov    0x18(%ebp),%eax
  80200d:	ba 00 00 00 00       	mov    $0x0,%edx
  802012:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802015:	77 55                	ja     80206c <printnum+0x75>
  802017:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80201a:	72 05                	jb     802021 <printnum+0x2a>
  80201c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80201f:	77 4b                	ja     80206c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802021:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802024:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802027:	8b 45 18             	mov    0x18(%ebp),%eax
  80202a:	ba 00 00 00 00       	mov    $0x0,%edx
  80202f:	52                   	push   %edx
  802030:	50                   	push   %eax
  802031:	ff 75 f4             	pushl  -0xc(%ebp)
  802034:	ff 75 f0             	pushl  -0x10(%ebp)
  802037:	e8 44 27 00 00       	call   804780 <__udivdi3>
  80203c:	83 c4 10             	add    $0x10,%esp
  80203f:	83 ec 04             	sub    $0x4,%esp
  802042:	ff 75 20             	pushl  0x20(%ebp)
  802045:	53                   	push   %ebx
  802046:	ff 75 18             	pushl  0x18(%ebp)
  802049:	52                   	push   %edx
  80204a:	50                   	push   %eax
  80204b:	ff 75 0c             	pushl  0xc(%ebp)
  80204e:	ff 75 08             	pushl  0x8(%ebp)
  802051:	e8 a1 ff ff ff       	call   801ff7 <printnum>
  802056:	83 c4 20             	add    $0x20,%esp
  802059:	eb 1a                	jmp    802075 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80205b:	83 ec 08             	sub    $0x8,%esp
  80205e:	ff 75 0c             	pushl  0xc(%ebp)
  802061:	ff 75 20             	pushl  0x20(%ebp)
  802064:	8b 45 08             	mov    0x8(%ebp),%eax
  802067:	ff d0                	call   *%eax
  802069:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80206c:	ff 4d 1c             	decl   0x1c(%ebp)
  80206f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802073:	7f e6                	jg     80205b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802075:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802078:	bb 00 00 00 00       	mov    $0x0,%ebx
  80207d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802080:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802083:	53                   	push   %ebx
  802084:	51                   	push   %ecx
  802085:	52                   	push   %edx
  802086:	50                   	push   %eax
  802087:	e8 04 28 00 00       	call   804890 <__umoddi3>
  80208c:	83 c4 10             	add    $0x10,%esp
  80208f:	05 f4 5a 80 00       	add    $0x805af4,%eax
  802094:	8a 00                	mov    (%eax),%al
  802096:	0f be c0             	movsbl %al,%eax
  802099:	83 ec 08             	sub    $0x8,%esp
  80209c:	ff 75 0c             	pushl  0xc(%ebp)
  80209f:	50                   	push   %eax
  8020a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a3:	ff d0                	call   *%eax
  8020a5:	83 c4 10             	add    $0x10,%esp
}
  8020a8:	90                   	nop
  8020a9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8020b1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8020b5:	7e 1c                	jle    8020d3 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8020b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ba:	8b 00                	mov    (%eax),%eax
  8020bc:	8d 50 08             	lea    0x8(%eax),%edx
  8020bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c2:	89 10                	mov    %edx,(%eax)
  8020c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c7:	8b 00                	mov    (%eax),%eax
  8020c9:	83 e8 08             	sub    $0x8,%eax
  8020cc:	8b 50 04             	mov    0x4(%eax),%edx
  8020cf:	8b 00                	mov    (%eax),%eax
  8020d1:	eb 40                	jmp    802113 <getuint+0x65>
	else if (lflag)
  8020d3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020d7:	74 1e                	je     8020f7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8020d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020dc:	8b 00                	mov    (%eax),%eax
  8020de:	8d 50 04             	lea    0x4(%eax),%edx
  8020e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e4:	89 10                	mov    %edx,(%eax)
  8020e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e9:	8b 00                	mov    (%eax),%eax
  8020eb:	83 e8 04             	sub    $0x4,%eax
  8020ee:	8b 00                	mov    (%eax),%eax
  8020f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8020f5:	eb 1c                	jmp    802113 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8020f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020fa:	8b 00                	mov    (%eax),%eax
  8020fc:	8d 50 04             	lea    0x4(%eax),%edx
  8020ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802102:	89 10                	mov    %edx,(%eax)
  802104:	8b 45 08             	mov    0x8(%ebp),%eax
  802107:	8b 00                	mov    (%eax),%eax
  802109:	83 e8 04             	sub    $0x4,%eax
  80210c:	8b 00                	mov    (%eax),%eax
  80210e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802113:	5d                   	pop    %ebp
  802114:	c3                   	ret    

00802115 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802115:	55                   	push   %ebp
  802116:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802118:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80211c:	7e 1c                	jle    80213a <getint+0x25>
		return va_arg(*ap, long long);
  80211e:	8b 45 08             	mov    0x8(%ebp),%eax
  802121:	8b 00                	mov    (%eax),%eax
  802123:	8d 50 08             	lea    0x8(%eax),%edx
  802126:	8b 45 08             	mov    0x8(%ebp),%eax
  802129:	89 10                	mov    %edx,(%eax)
  80212b:	8b 45 08             	mov    0x8(%ebp),%eax
  80212e:	8b 00                	mov    (%eax),%eax
  802130:	83 e8 08             	sub    $0x8,%eax
  802133:	8b 50 04             	mov    0x4(%eax),%edx
  802136:	8b 00                	mov    (%eax),%eax
  802138:	eb 38                	jmp    802172 <getint+0x5d>
	else if (lflag)
  80213a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80213e:	74 1a                	je     80215a <getint+0x45>
		return va_arg(*ap, long);
  802140:	8b 45 08             	mov    0x8(%ebp),%eax
  802143:	8b 00                	mov    (%eax),%eax
  802145:	8d 50 04             	lea    0x4(%eax),%edx
  802148:	8b 45 08             	mov    0x8(%ebp),%eax
  80214b:	89 10                	mov    %edx,(%eax)
  80214d:	8b 45 08             	mov    0x8(%ebp),%eax
  802150:	8b 00                	mov    (%eax),%eax
  802152:	83 e8 04             	sub    $0x4,%eax
  802155:	8b 00                	mov    (%eax),%eax
  802157:	99                   	cltd   
  802158:	eb 18                	jmp    802172 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80215a:	8b 45 08             	mov    0x8(%ebp),%eax
  80215d:	8b 00                	mov    (%eax),%eax
  80215f:	8d 50 04             	lea    0x4(%eax),%edx
  802162:	8b 45 08             	mov    0x8(%ebp),%eax
  802165:	89 10                	mov    %edx,(%eax)
  802167:	8b 45 08             	mov    0x8(%ebp),%eax
  80216a:	8b 00                	mov    (%eax),%eax
  80216c:	83 e8 04             	sub    $0x4,%eax
  80216f:	8b 00                	mov    (%eax),%eax
  802171:	99                   	cltd   
}
  802172:	5d                   	pop    %ebp
  802173:	c3                   	ret    

00802174 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802174:	55                   	push   %ebp
  802175:	89 e5                	mov    %esp,%ebp
  802177:	56                   	push   %esi
  802178:	53                   	push   %ebx
  802179:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80217c:	eb 17                	jmp    802195 <vprintfmt+0x21>
			if (ch == '\0')
  80217e:	85 db                	test   %ebx,%ebx
  802180:	0f 84 c1 03 00 00    	je     802547 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802186:	83 ec 08             	sub    $0x8,%esp
  802189:	ff 75 0c             	pushl  0xc(%ebp)
  80218c:	53                   	push   %ebx
  80218d:	8b 45 08             	mov    0x8(%ebp),%eax
  802190:	ff d0                	call   *%eax
  802192:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802195:	8b 45 10             	mov    0x10(%ebp),%eax
  802198:	8d 50 01             	lea    0x1(%eax),%edx
  80219b:	89 55 10             	mov    %edx,0x10(%ebp)
  80219e:	8a 00                	mov    (%eax),%al
  8021a0:	0f b6 d8             	movzbl %al,%ebx
  8021a3:	83 fb 25             	cmp    $0x25,%ebx
  8021a6:	75 d6                	jne    80217e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8021a8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8021ac:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8021b3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8021ba:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8021c1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8021c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8021cb:	8d 50 01             	lea    0x1(%eax),%edx
  8021ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8021d1:	8a 00                	mov    (%eax),%al
  8021d3:	0f b6 d8             	movzbl %al,%ebx
  8021d6:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8021d9:	83 f8 5b             	cmp    $0x5b,%eax
  8021dc:	0f 87 3d 03 00 00    	ja     80251f <vprintfmt+0x3ab>
  8021e2:	8b 04 85 18 5b 80 00 	mov    0x805b18(,%eax,4),%eax
  8021e9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8021eb:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8021ef:	eb d7                	jmp    8021c8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8021f1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8021f5:	eb d1                	jmp    8021c8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8021f7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8021fe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802201:	89 d0                	mov    %edx,%eax
  802203:	c1 e0 02             	shl    $0x2,%eax
  802206:	01 d0                	add    %edx,%eax
  802208:	01 c0                	add    %eax,%eax
  80220a:	01 d8                	add    %ebx,%eax
  80220c:	83 e8 30             	sub    $0x30,%eax
  80220f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802212:	8b 45 10             	mov    0x10(%ebp),%eax
  802215:	8a 00                	mov    (%eax),%al
  802217:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80221a:	83 fb 2f             	cmp    $0x2f,%ebx
  80221d:	7e 3e                	jle    80225d <vprintfmt+0xe9>
  80221f:	83 fb 39             	cmp    $0x39,%ebx
  802222:	7f 39                	jg     80225d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802224:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802227:	eb d5                	jmp    8021fe <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802229:	8b 45 14             	mov    0x14(%ebp),%eax
  80222c:	83 c0 04             	add    $0x4,%eax
  80222f:	89 45 14             	mov    %eax,0x14(%ebp)
  802232:	8b 45 14             	mov    0x14(%ebp),%eax
  802235:	83 e8 04             	sub    $0x4,%eax
  802238:	8b 00                	mov    (%eax),%eax
  80223a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80223d:	eb 1f                	jmp    80225e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80223f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802243:	79 83                	jns    8021c8 <vprintfmt+0x54>
				width = 0;
  802245:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80224c:	e9 77 ff ff ff       	jmp    8021c8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802251:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802258:	e9 6b ff ff ff       	jmp    8021c8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80225d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80225e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802262:	0f 89 60 ff ff ff    	jns    8021c8 <vprintfmt+0x54>
				width = precision, precision = -1;
  802268:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80226b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80226e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802275:	e9 4e ff ff ff       	jmp    8021c8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80227a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80227d:	e9 46 ff ff ff       	jmp    8021c8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802282:	8b 45 14             	mov    0x14(%ebp),%eax
  802285:	83 c0 04             	add    $0x4,%eax
  802288:	89 45 14             	mov    %eax,0x14(%ebp)
  80228b:	8b 45 14             	mov    0x14(%ebp),%eax
  80228e:	83 e8 04             	sub    $0x4,%eax
  802291:	8b 00                	mov    (%eax),%eax
  802293:	83 ec 08             	sub    $0x8,%esp
  802296:	ff 75 0c             	pushl  0xc(%ebp)
  802299:	50                   	push   %eax
  80229a:	8b 45 08             	mov    0x8(%ebp),%eax
  80229d:	ff d0                	call   *%eax
  80229f:	83 c4 10             	add    $0x10,%esp
			break;
  8022a2:	e9 9b 02 00 00       	jmp    802542 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8022a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8022aa:	83 c0 04             	add    $0x4,%eax
  8022ad:	89 45 14             	mov    %eax,0x14(%ebp)
  8022b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8022b3:	83 e8 04             	sub    $0x4,%eax
  8022b6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8022b8:	85 db                	test   %ebx,%ebx
  8022ba:	79 02                	jns    8022be <vprintfmt+0x14a>
				err = -err;
  8022bc:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8022be:	83 fb 64             	cmp    $0x64,%ebx
  8022c1:	7f 0b                	jg     8022ce <vprintfmt+0x15a>
  8022c3:	8b 34 9d 60 59 80 00 	mov    0x805960(,%ebx,4),%esi
  8022ca:	85 f6                	test   %esi,%esi
  8022cc:	75 19                	jne    8022e7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8022ce:	53                   	push   %ebx
  8022cf:	68 05 5b 80 00       	push   $0x805b05
  8022d4:	ff 75 0c             	pushl  0xc(%ebp)
  8022d7:	ff 75 08             	pushl  0x8(%ebp)
  8022da:	e8 70 02 00 00       	call   80254f <printfmt>
  8022df:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8022e2:	e9 5b 02 00 00       	jmp    802542 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8022e7:	56                   	push   %esi
  8022e8:	68 0e 5b 80 00       	push   $0x805b0e
  8022ed:	ff 75 0c             	pushl  0xc(%ebp)
  8022f0:	ff 75 08             	pushl  0x8(%ebp)
  8022f3:	e8 57 02 00 00       	call   80254f <printfmt>
  8022f8:	83 c4 10             	add    $0x10,%esp
			break;
  8022fb:	e9 42 02 00 00       	jmp    802542 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802300:	8b 45 14             	mov    0x14(%ebp),%eax
  802303:	83 c0 04             	add    $0x4,%eax
  802306:	89 45 14             	mov    %eax,0x14(%ebp)
  802309:	8b 45 14             	mov    0x14(%ebp),%eax
  80230c:	83 e8 04             	sub    $0x4,%eax
  80230f:	8b 30                	mov    (%eax),%esi
  802311:	85 f6                	test   %esi,%esi
  802313:	75 05                	jne    80231a <vprintfmt+0x1a6>
				p = "(null)";
  802315:	be 11 5b 80 00       	mov    $0x805b11,%esi
			if (width > 0 && padc != '-')
  80231a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80231e:	7e 6d                	jle    80238d <vprintfmt+0x219>
  802320:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802324:	74 67                	je     80238d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802326:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802329:	83 ec 08             	sub    $0x8,%esp
  80232c:	50                   	push   %eax
  80232d:	56                   	push   %esi
  80232e:	e8 1e 03 00 00       	call   802651 <strnlen>
  802333:	83 c4 10             	add    $0x10,%esp
  802336:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802339:	eb 16                	jmp    802351 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80233b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80233f:	83 ec 08             	sub    $0x8,%esp
  802342:	ff 75 0c             	pushl  0xc(%ebp)
  802345:	50                   	push   %eax
  802346:	8b 45 08             	mov    0x8(%ebp),%eax
  802349:	ff d0                	call   *%eax
  80234b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80234e:	ff 4d e4             	decl   -0x1c(%ebp)
  802351:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802355:	7f e4                	jg     80233b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802357:	eb 34                	jmp    80238d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802359:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80235d:	74 1c                	je     80237b <vprintfmt+0x207>
  80235f:	83 fb 1f             	cmp    $0x1f,%ebx
  802362:	7e 05                	jle    802369 <vprintfmt+0x1f5>
  802364:	83 fb 7e             	cmp    $0x7e,%ebx
  802367:	7e 12                	jle    80237b <vprintfmt+0x207>
					putch('?', putdat);
  802369:	83 ec 08             	sub    $0x8,%esp
  80236c:	ff 75 0c             	pushl  0xc(%ebp)
  80236f:	6a 3f                	push   $0x3f
  802371:	8b 45 08             	mov    0x8(%ebp),%eax
  802374:	ff d0                	call   *%eax
  802376:	83 c4 10             	add    $0x10,%esp
  802379:	eb 0f                	jmp    80238a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80237b:	83 ec 08             	sub    $0x8,%esp
  80237e:	ff 75 0c             	pushl  0xc(%ebp)
  802381:	53                   	push   %ebx
  802382:	8b 45 08             	mov    0x8(%ebp),%eax
  802385:	ff d0                	call   *%eax
  802387:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80238a:	ff 4d e4             	decl   -0x1c(%ebp)
  80238d:	89 f0                	mov    %esi,%eax
  80238f:	8d 70 01             	lea    0x1(%eax),%esi
  802392:	8a 00                	mov    (%eax),%al
  802394:	0f be d8             	movsbl %al,%ebx
  802397:	85 db                	test   %ebx,%ebx
  802399:	74 24                	je     8023bf <vprintfmt+0x24b>
  80239b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80239f:	78 b8                	js     802359 <vprintfmt+0x1e5>
  8023a1:	ff 4d e0             	decl   -0x20(%ebp)
  8023a4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023a8:	79 af                	jns    802359 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8023aa:	eb 13                	jmp    8023bf <vprintfmt+0x24b>
				putch(' ', putdat);
  8023ac:	83 ec 08             	sub    $0x8,%esp
  8023af:	ff 75 0c             	pushl  0xc(%ebp)
  8023b2:	6a 20                	push   $0x20
  8023b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b7:	ff d0                	call   *%eax
  8023b9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8023bc:	ff 4d e4             	decl   -0x1c(%ebp)
  8023bf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023c3:	7f e7                	jg     8023ac <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8023c5:	e9 78 01 00 00       	jmp    802542 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8023ca:	83 ec 08             	sub    $0x8,%esp
  8023cd:	ff 75 e8             	pushl  -0x18(%ebp)
  8023d0:	8d 45 14             	lea    0x14(%ebp),%eax
  8023d3:	50                   	push   %eax
  8023d4:	e8 3c fd ff ff       	call   802115 <getint>
  8023d9:	83 c4 10             	add    $0x10,%esp
  8023dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023df:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8023e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023e8:	85 d2                	test   %edx,%edx
  8023ea:	79 23                	jns    80240f <vprintfmt+0x29b>
				putch('-', putdat);
  8023ec:	83 ec 08             	sub    $0x8,%esp
  8023ef:	ff 75 0c             	pushl  0xc(%ebp)
  8023f2:	6a 2d                	push   $0x2d
  8023f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f7:	ff d0                	call   *%eax
  8023f9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8023fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802402:	f7 d8                	neg    %eax
  802404:	83 d2 00             	adc    $0x0,%edx
  802407:	f7 da                	neg    %edx
  802409:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80240c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80240f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802416:	e9 bc 00 00 00       	jmp    8024d7 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80241b:	83 ec 08             	sub    $0x8,%esp
  80241e:	ff 75 e8             	pushl  -0x18(%ebp)
  802421:	8d 45 14             	lea    0x14(%ebp),%eax
  802424:	50                   	push   %eax
  802425:	e8 84 fc ff ff       	call   8020ae <getuint>
  80242a:	83 c4 10             	add    $0x10,%esp
  80242d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802430:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802433:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80243a:	e9 98 00 00 00       	jmp    8024d7 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80243f:	83 ec 08             	sub    $0x8,%esp
  802442:	ff 75 0c             	pushl  0xc(%ebp)
  802445:	6a 58                	push   $0x58
  802447:	8b 45 08             	mov    0x8(%ebp),%eax
  80244a:	ff d0                	call   *%eax
  80244c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80244f:	83 ec 08             	sub    $0x8,%esp
  802452:	ff 75 0c             	pushl  0xc(%ebp)
  802455:	6a 58                	push   $0x58
  802457:	8b 45 08             	mov    0x8(%ebp),%eax
  80245a:	ff d0                	call   *%eax
  80245c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80245f:	83 ec 08             	sub    $0x8,%esp
  802462:	ff 75 0c             	pushl  0xc(%ebp)
  802465:	6a 58                	push   $0x58
  802467:	8b 45 08             	mov    0x8(%ebp),%eax
  80246a:	ff d0                	call   *%eax
  80246c:	83 c4 10             	add    $0x10,%esp
			break;
  80246f:	e9 ce 00 00 00       	jmp    802542 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802474:	83 ec 08             	sub    $0x8,%esp
  802477:	ff 75 0c             	pushl  0xc(%ebp)
  80247a:	6a 30                	push   $0x30
  80247c:	8b 45 08             	mov    0x8(%ebp),%eax
  80247f:	ff d0                	call   *%eax
  802481:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802484:	83 ec 08             	sub    $0x8,%esp
  802487:	ff 75 0c             	pushl  0xc(%ebp)
  80248a:	6a 78                	push   $0x78
  80248c:	8b 45 08             	mov    0x8(%ebp),%eax
  80248f:	ff d0                	call   *%eax
  802491:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802494:	8b 45 14             	mov    0x14(%ebp),%eax
  802497:	83 c0 04             	add    $0x4,%eax
  80249a:	89 45 14             	mov    %eax,0x14(%ebp)
  80249d:	8b 45 14             	mov    0x14(%ebp),%eax
  8024a0:	83 e8 04             	sub    $0x4,%eax
  8024a3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8024a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024a8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8024af:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8024b6:	eb 1f                	jmp    8024d7 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8024b8:	83 ec 08             	sub    $0x8,%esp
  8024bb:	ff 75 e8             	pushl  -0x18(%ebp)
  8024be:	8d 45 14             	lea    0x14(%ebp),%eax
  8024c1:	50                   	push   %eax
  8024c2:	e8 e7 fb ff ff       	call   8020ae <getuint>
  8024c7:	83 c4 10             	add    $0x10,%esp
  8024ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024cd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8024d0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8024d7:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8024db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024de:	83 ec 04             	sub    $0x4,%esp
  8024e1:	52                   	push   %edx
  8024e2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024e5:	50                   	push   %eax
  8024e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8024e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8024ec:	ff 75 0c             	pushl  0xc(%ebp)
  8024ef:	ff 75 08             	pushl  0x8(%ebp)
  8024f2:	e8 00 fb ff ff       	call   801ff7 <printnum>
  8024f7:	83 c4 20             	add    $0x20,%esp
			break;
  8024fa:	eb 46                	jmp    802542 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8024fc:	83 ec 08             	sub    $0x8,%esp
  8024ff:	ff 75 0c             	pushl  0xc(%ebp)
  802502:	53                   	push   %ebx
  802503:	8b 45 08             	mov    0x8(%ebp),%eax
  802506:	ff d0                	call   *%eax
  802508:	83 c4 10             	add    $0x10,%esp
			break;
  80250b:	eb 35                	jmp    802542 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80250d:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802514:	eb 2c                	jmp    802542 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802516:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80251d:	eb 23                	jmp    802542 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80251f:	83 ec 08             	sub    $0x8,%esp
  802522:	ff 75 0c             	pushl  0xc(%ebp)
  802525:	6a 25                	push   $0x25
  802527:	8b 45 08             	mov    0x8(%ebp),%eax
  80252a:	ff d0                	call   *%eax
  80252c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80252f:	ff 4d 10             	decl   0x10(%ebp)
  802532:	eb 03                	jmp    802537 <vprintfmt+0x3c3>
  802534:	ff 4d 10             	decl   0x10(%ebp)
  802537:	8b 45 10             	mov    0x10(%ebp),%eax
  80253a:	48                   	dec    %eax
  80253b:	8a 00                	mov    (%eax),%al
  80253d:	3c 25                	cmp    $0x25,%al
  80253f:	75 f3                	jne    802534 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802541:	90                   	nop
		}
	}
  802542:	e9 35 fc ff ff       	jmp    80217c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802547:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802548:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80254b:	5b                   	pop    %ebx
  80254c:	5e                   	pop    %esi
  80254d:	5d                   	pop    %ebp
  80254e:	c3                   	ret    

0080254f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80254f:	55                   	push   %ebp
  802550:	89 e5                	mov    %esp,%ebp
  802552:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802555:	8d 45 10             	lea    0x10(%ebp),%eax
  802558:	83 c0 04             	add    $0x4,%eax
  80255b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80255e:	8b 45 10             	mov    0x10(%ebp),%eax
  802561:	ff 75 f4             	pushl  -0xc(%ebp)
  802564:	50                   	push   %eax
  802565:	ff 75 0c             	pushl  0xc(%ebp)
  802568:	ff 75 08             	pushl  0x8(%ebp)
  80256b:	e8 04 fc ff ff       	call   802174 <vprintfmt>
  802570:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802573:	90                   	nop
  802574:	c9                   	leave  
  802575:	c3                   	ret    

00802576 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802576:	55                   	push   %ebp
  802577:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802579:	8b 45 0c             	mov    0xc(%ebp),%eax
  80257c:	8b 40 08             	mov    0x8(%eax),%eax
  80257f:	8d 50 01             	lea    0x1(%eax),%edx
  802582:	8b 45 0c             	mov    0xc(%ebp),%eax
  802585:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802588:	8b 45 0c             	mov    0xc(%ebp),%eax
  80258b:	8b 10                	mov    (%eax),%edx
  80258d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802590:	8b 40 04             	mov    0x4(%eax),%eax
  802593:	39 c2                	cmp    %eax,%edx
  802595:	73 12                	jae    8025a9 <sprintputch+0x33>
		*b->buf++ = ch;
  802597:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259a:	8b 00                	mov    (%eax),%eax
  80259c:	8d 48 01             	lea    0x1(%eax),%ecx
  80259f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025a2:	89 0a                	mov    %ecx,(%edx)
  8025a4:	8b 55 08             	mov    0x8(%ebp),%edx
  8025a7:	88 10                	mov    %dl,(%eax)
}
  8025a9:	90                   	nop
  8025aa:	5d                   	pop    %ebp
  8025ab:	c3                   	ret    

008025ac <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8025ac:	55                   	push   %ebp
  8025ad:	89 e5                	mov    %esp,%ebp
  8025af:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8025b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025bb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025be:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c1:	01 d0                	add    %edx,%eax
  8025c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025c6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8025cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025d1:	74 06                	je     8025d9 <vsnprintf+0x2d>
  8025d3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025d7:	7f 07                	jg     8025e0 <vsnprintf+0x34>
		return -E_INVAL;
  8025d9:	b8 03 00 00 00       	mov    $0x3,%eax
  8025de:	eb 20                	jmp    802600 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8025e0:	ff 75 14             	pushl  0x14(%ebp)
  8025e3:	ff 75 10             	pushl  0x10(%ebp)
  8025e6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8025e9:	50                   	push   %eax
  8025ea:	68 76 25 80 00       	push   $0x802576
  8025ef:	e8 80 fb ff ff       	call   802174 <vprintfmt>
  8025f4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8025f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025fa:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8025fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802600:	c9                   	leave  
  802601:	c3                   	ret    

00802602 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802602:	55                   	push   %ebp
  802603:	89 e5                	mov    %esp,%ebp
  802605:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802608:	8d 45 10             	lea    0x10(%ebp),%eax
  80260b:	83 c0 04             	add    $0x4,%eax
  80260e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802611:	8b 45 10             	mov    0x10(%ebp),%eax
  802614:	ff 75 f4             	pushl  -0xc(%ebp)
  802617:	50                   	push   %eax
  802618:	ff 75 0c             	pushl  0xc(%ebp)
  80261b:	ff 75 08             	pushl  0x8(%ebp)
  80261e:	e8 89 ff ff ff       	call   8025ac <vsnprintf>
  802623:	83 c4 10             	add    $0x10,%esp
  802626:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802629:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80262c:	c9                   	leave  
  80262d:	c3                   	ret    

0080262e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80262e:	55                   	push   %ebp
  80262f:	89 e5                	mov    %esp,%ebp
  802631:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802634:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80263b:	eb 06                	jmp    802643 <strlen+0x15>
		n++;
  80263d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802640:	ff 45 08             	incl   0x8(%ebp)
  802643:	8b 45 08             	mov    0x8(%ebp),%eax
  802646:	8a 00                	mov    (%eax),%al
  802648:	84 c0                	test   %al,%al
  80264a:	75 f1                	jne    80263d <strlen+0xf>
		n++;
	return n;
  80264c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80264f:	c9                   	leave  
  802650:	c3                   	ret    

00802651 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802651:	55                   	push   %ebp
  802652:	89 e5                	mov    %esp,%ebp
  802654:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802657:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80265e:	eb 09                	jmp    802669 <strnlen+0x18>
		n++;
  802660:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802663:	ff 45 08             	incl   0x8(%ebp)
  802666:	ff 4d 0c             	decl   0xc(%ebp)
  802669:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80266d:	74 09                	je     802678 <strnlen+0x27>
  80266f:	8b 45 08             	mov    0x8(%ebp),%eax
  802672:	8a 00                	mov    (%eax),%al
  802674:	84 c0                	test   %al,%al
  802676:	75 e8                	jne    802660 <strnlen+0xf>
		n++;
	return n;
  802678:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
  802680:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802683:	8b 45 08             	mov    0x8(%ebp),%eax
  802686:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802689:	90                   	nop
  80268a:	8b 45 08             	mov    0x8(%ebp),%eax
  80268d:	8d 50 01             	lea    0x1(%eax),%edx
  802690:	89 55 08             	mov    %edx,0x8(%ebp)
  802693:	8b 55 0c             	mov    0xc(%ebp),%edx
  802696:	8d 4a 01             	lea    0x1(%edx),%ecx
  802699:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80269c:	8a 12                	mov    (%edx),%dl
  80269e:	88 10                	mov    %dl,(%eax)
  8026a0:	8a 00                	mov    (%eax),%al
  8026a2:	84 c0                	test   %al,%al
  8026a4:	75 e4                	jne    80268a <strcpy+0xd>
		/* do nothing */;
	return ret;
  8026a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026a9:	c9                   	leave  
  8026aa:	c3                   	ret    

008026ab <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8026ab:	55                   	push   %ebp
  8026ac:	89 e5                	mov    %esp,%ebp
  8026ae:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8026b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8026b7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026be:	eb 1f                	jmp    8026df <strncpy+0x34>
		*dst++ = *src;
  8026c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c3:	8d 50 01             	lea    0x1(%eax),%edx
  8026c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8026c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026cc:	8a 12                	mov    (%edx),%dl
  8026ce:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8026d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026d3:	8a 00                	mov    (%eax),%al
  8026d5:	84 c0                	test   %al,%al
  8026d7:	74 03                	je     8026dc <strncpy+0x31>
			src++;
  8026d9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8026dc:	ff 45 fc             	incl   -0x4(%ebp)
  8026df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026e2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8026e5:	72 d9                	jb     8026c0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8026e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8026ea:	c9                   	leave  
  8026eb:	c3                   	ret    

008026ec <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8026ec:	55                   	push   %ebp
  8026ed:	89 e5                	mov    %esp,%ebp
  8026ef:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8026f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8026f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026fc:	74 30                	je     80272e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8026fe:	eb 16                	jmp    802716 <strlcpy+0x2a>
			*dst++ = *src++;
  802700:	8b 45 08             	mov    0x8(%ebp),%eax
  802703:	8d 50 01             	lea    0x1(%eax),%edx
  802706:	89 55 08             	mov    %edx,0x8(%ebp)
  802709:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80270f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802712:	8a 12                	mov    (%edx),%dl
  802714:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802716:	ff 4d 10             	decl   0x10(%ebp)
  802719:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80271d:	74 09                	je     802728 <strlcpy+0x3c>
  80271f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802722:	8a 00                	mov    (%eax),%al
  802724:	84 c0                	test   %al,%al
  802726:	75 d8                	jne    802700 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802728:	8b 45 08             	mov    0x8(%ebp),%eax
  80272b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80272e:	8b 55 08             	mov    0x8(%ebp),%edx
  802731:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802734:	29 c2                	sub    %eax,%edx
  802736:	89 d0                	mov    %edx,%eax
}
  802738:	c9                   	leave  
  802739:	c3                   	ret    

0080273a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80273a:	55                   	push   %ebp
  80273b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80273d:	eb 06                	jmp    802745 <strcmp+0xb>
		p++, q++;
  80273f:	ff 45 08             	incl   0x8(%ebp)
  802742:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802745:	8b 45 08             	mov    0x8(%ebp),%eax
  802748:	8a 00                	mov    (%eax),%al
  80274a:	84 c0                	test   %al,%al
  80274c:	74 0e                	je     80275c <strcmp+0x22>
  80274e:	8b 45 08             	mov    0x8(%ebp),%eax
  802751:	8a 10                	mov    (%eax),%dl
  802753:	8b 45 0c             	mov    0xc(%ebp),%eax
  802756:	8a 00                	mov    (%eax),%al
  802758:	38 c2                	cmp    %al,%dl
  80275a:	74 e3                	je     80273f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80275c:	8b 45 08             	mov    0x8(%ebp),%eax
  80275f:	8a 00                	mov    (%eax),%al
  802761:	0f b6 d0             	movzbl %al,%edx
  802764:	8b 45 0c             	mov    0xc(%ebp),%eax
  802767:	8a 00                	mov    (%eax),%al
  802769:	0f b6 c0             	movzbl %al,%eax
  80276c:	29 c2                	sub    %eax,%edx
  80276e:	89 d0                	mov    %edx,%eax
}
  802770:	5d                   	pop    %ebp
  802771:	c3                   	ret    

00802772 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802772:	55                   	push   %ebp
  802773:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802775:	eb 09                	jmp    802780 <strncmp+0xe>
		n--, p++, q++;
  802777:	ff 4d 10             	decl   0x10(%ebp)
  80277a:	ff 45 08             	incl   0x8(%ebp)
  80277d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802780:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802784:	74 17                	je     80279d <strncmp+0x2b>
  802786:	8b 45 08             	mov    0x8(%ebp),%eax
  802789:	8a 00                	mov    (%eax),%al
  80278b:	84 c0                	test   %al,%al
  80278d:	74 0e                	je     80279d <strncmp+0x2b>
  80278f:	8b 45 08             	mov    0x8(%ebp),%eax
  802792:	8a 10                	mov    (%eax),%dl
  802794:	8b 45 0c             	mov    0xc(%ebp),%eax
  802797:	8a 00                	mov    (%eax),%al
  802799:	38 c2                	cmp    %al,%dl
  80279b:	74 da                	je     802777 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80279d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027a1:	75 07                	jne    8027aa <strncmp+0x38>
		return 0;
  8027a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8027a8:	eb 14                	jmp    8027be <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8027aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ad:	8a 00                	mov    (%eax),%al
  8027af:	0f b6 d0             	movzbl %al,%edx
  8027b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027b5:	8a 00                	mov    (%eax),%al
  8027b7:	0f b6 c0             	movzbl %al,%eax
  8027ba:	29 c2                	sub    %eax,%edx
  8027bc:	89 d0                	mov    %edx,%eax
}
  8027be:	5d                   	pop    %ebp
  8027bf:	c3                   	ret    

008027c0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8027c0:	55                   	push   %ebp
  8027c1:	89 e5                	mov    %esp,%ebp
  8027c3:	83 ec 04             	sub    $0x4,%esp
  8027c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027c9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027cc:	eb 12                	jmp    8027e0 <strchr+0x20>
		if (*s == c)
  8027ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d1:	8a 00                	mov    (%eax),%al
  8027d3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8027d6:	75 05                	jne    8027dd <strchr+0x1d>
			return (char *) s;
  8027d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027db:	eb 11                	jmp    8027ee <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8027dd:	ff 45 08             	incl   0x8(%ebp)
  8027e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e3:	8a 00                	mov    (%eax),%al
  8027e5:	84 c0                	test   %al,%al
  8027e7:	75 e5                	jne    8027ce <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8027e9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8027ee:	c9                   	leave  
  8027ef:	c3                   	ret    

008027f0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8027f0:	55                   	push   %ebp
  8027f1:	89 e5                	mov    %esp,%ebp
  8027f3:	83 ec 04             	sub    $0x4,%esp
  8027f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027fc:	eb 0d                	jmp    80280b <strfind+0x1b>
		if (*s == c)
  8027fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802801:	8a 00                	mov    (%eax),%al
  802803:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802806:	74 0e                	je     802816 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802808:	ff 45 08             	incl   0x8(%ebp)
  80280b:	8b 45 08             	mov    0x8(%ebp),%eax
  80280e:	8a 00                	mov    (%eax),%al
  802810:	84 c0                	test   %al,%al
  802812:	75 ea                	jne    8027fe <strfind+0xe>
  802814:	eb 01                	jmp    802817 <strfind+0x27>
		if (*s == c)
			break;
  802816:	90                   	nop
	return (char *) s;
  802817:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80281a:	c9                   	leave  
  80281b:	c3                   	ret    

0080281c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80281c:	55                   	push   %ebp
  80281d:	89 e5                	mov    %esp,%ebp
  80281f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802822:	8b 45 08             	mov    0x8(%ebp),%eax
  802825:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802828:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80282c:	76 63                	jbe    802891 <memset+0x75>
		uint64 data_block = c;
  80282e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802831:	99                   	cltd   
  802832:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802835:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802838:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80283e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802842:	c1 e0 08             	shl    $0x8,%eax
  802845:	09 45 f0             	or     %eax,-0x10(%ebp)
  802848:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80284b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80284e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802851:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802855:	c1 e0 10             	shl    $0x10,%eax
  802858:	09 45 f0             	or     %eax,-0x10(%ebp)
  80285b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80285e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802861:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802864:	89 c2                	mov    %eax,%edx
  802866:	b8 00 00 00 00       	mov    $0x0,%eax
  80286b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80286e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802871:	eb 18                	jmp    80288b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802873:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802876:	8d 41 08             	lea    0x8(%ecx),%eax
  802879:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80287c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80287f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802882:	89 01                	mov    %eax,(%ecx)
  802884:	89 51 04             	mov    %edx,0x4(%ecx)
  802887:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80288b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80288f:	77 e2                	ja     802873 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802891:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802895:	74 23                	je     8028ba <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802897:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80289a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80289d:	eb 0e                	jmp    8028ad <memset+0x91>
			*p8++ = (uint8)c;
  80289f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028a2:	8d 50 01             	lea    0x1(%eax),%edx
  8028a5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8028a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ab:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8028ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8028b0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028b3:	89 55 10             	mov    %edx,0x10(%ebp)
  8028b6:	85 c0                	test   %eax,%eax
  8028b8:	75 e5                	jne    80289f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8028ba:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
  8028c2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8028c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8028cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8028d1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028d5:	76 24                	jbe    8028fb <memcpy+0x3c>
		while(n >= 8){
  8028d7:	eb 1c                	jmp    8028f5 <memcpy+0x36>
			*d64 = *s64;
  8028d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028dc:	8b 50 04             	mov    0x4(%eax),%edx
  8028df:	8b 00                	mov    (%eax),%eax
  8028e1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8028e4:	89 01                	mov    %eax,(%ecx)
  8028e6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8028e9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8028ed:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8028f1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8028f5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028f9:	77 de                	ja     8028d9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8028fb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028ff:	74 31                	je     802932 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802901:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802904:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802907:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80290a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80290d:	eb 16                	jmp    802925 <memcpy+0x66>
			*d8++ = *s8++;
  80290f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802912:	8d 50 01             	lea    0x1(%eax),%edx
  802915:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802918:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80291b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80291e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802921:	8a 12                	mov    (%edx),%dl
  802923:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802925:	8b 45 10             	mov    0x10(%ebp),%eax
  802928:	8d 50 ff             	lea    -0x1(%eax),%edx
  80292b:	89 55 10             	mov    %edx,0x10(%ebp)
  80292e:	85 c0                	test   %eax,%eax
  802930:	75 dd                	jne    80290f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802932:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802935:	c9                   	leave  
  802936:	c3                   	ret    

00802937 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802937:	55                   	push   %ebp
  802938:	89 e5                	mov    %esp,%ebp
  80293a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80293d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802940:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802943:	8b 45 08             	mov    0x8(%ebp),%eax
  802946:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802949:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80294c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80294f:	73 50                	jae    8029a1 <memmove+0x6a>
  802951:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802954:	8b 45 10             	mov    0x10(%ebp),%eax
  802957:	01 d0                	add    %edx,%eax
  802959:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80295c:	76 43                	jbe    8029a1 <memmove+0x6a>
		s += n;
  80295e:	8b 45 10             	mov    0x10(%ebp),%eax
  802961:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802964:	8b 45 10             	mov    0x10(%ebp),%eax
  802967:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80296a:	eb 10                	jmp    80297c <memmove+0x45>
			*--d = *--s;
  80296c:	ff 4d f8             	decl   -0x8(%ebp)
  80296f:	ff 4d fc             	decl   -0x4(%ebp)
  802972:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802975:	8a 10                	mov    (%eax),%dl
  802977:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80297a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80297c:	8b 45 10             	mov    0x10(%ebp),%eax
  80297f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802982:	89 55 10             	mov    %edx,0x10(%ebp)
  802985:	85 c0                	test   %eax,%eax
  802987:	75 e3                	jne    80296c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802989:	eb 23                	jmp    8029ae <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80298b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80298e:	8d 50 01             	lea    0x1(%eax),%edx
  802991:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802994:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802997:	8d 4a 01             	lea    0x1(%edx),%ecx
  80299a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80299d:	8a 12                	mov    (%edx),%dl
  80299f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8029a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8029a4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029a7:	89 55 10             	mov    %edx,0x10(%ebp)
  8029aa:	85 c0                	test   %eax,%eax
  8029ac:	75 dd                	jne    80298b <memmove+0x54>
			*d++ = *s++;

	return dst;
  8029ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029b1:	c9                   	leave  
  8029b2:	c3                   	ret    

008029b3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8029b3:	55                   	push   %ebp
  8029b4:	89 e5                	mov    %esp,%ebp
  8029b6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8029b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8029bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8029c5:	eb 2a                	jmp    8029f1 <memcmp+0x3e>
		if (*s1 != *s2)
  8029c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ca:	8a 10                	mov    (%eax),%dl
  8029cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029cf:	8a 00                	mov    (%eax),%al
  8029d1:	38 c2                	cmp    %al,%dl
  8029d3:	74 16                	je     8029eb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8029d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d8:	8a 00                	mov    (%eax),%al
  8029da:	0f b6 d0             	movzbl %al,%edx
  8029dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029e0:	8a 00                	mov    (%eax),%al
  8029e2:	0f b6 c0             	movzbl %al,%eax
  8029e5:	29 c2                	sub    %eax,%edx
  8029e7:	89 d0                	mov    %edx,%eax
  8029e9:	eb 18                	jmp    802a03 <memcmp+0x50>
		s1++, s2++;
  8029eb:	ff 45 fc             	incl   -0x4(%ebp)
  8029ee:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8029f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8029fa:	85 c0                	test   %eax,%eax
  8029fc:	75 c9                	jne    8029c7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8029fe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a03:	c9                   	leave  
  802a04:	c3                   	ret    

00802a05 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802a05:	55                   	push   %ebp
  802a06:	89 e5                	mov    %esp,%ebp
  802a08:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802a0b:	8b 55 08             	mov    0x8(%ebp),%edx
  802a0e:	8b 45 10             	mov    0x10(%ebp),%eax
  802a11:	01 d0                	add    %edx,%eax
  802a13:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802a16:	eb 15                	jmp    802a2d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802a18:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1b:	8a 00                	mov    (%eax),%al
  802a1d:	0f b6 d0             	movzbl %al,%edx
  802a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a23:	0f b6 c0             	movzbl %al,%eax
  802a26:	39 c2                	cmp    %eax,%edx
  802a28:	74 0d                	je     802a37 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802a2a:	ff 45 08             	incl   0x8(%ebp)
  802a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a30:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802a33:	72 e3                	jb     802a18 <memfind+0x13>
  802a35:	eb 01                	jmp    802a38 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802a37:	90                   	nop
	return (void *) s;
  802a38:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a3b:	c9                   	leave  
  802a3c:	c3                   	ret    

00802a3d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802a3d:	55                   	push   %ebp
  802a3e:	89 e5                	mov    %esp,%ebp
  802a40:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802a43:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802a4a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a51:	eb 03                	jmp    802a56 <strtol+0x19>
		s++;
  802a53:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a56:	8b 45 08             	mov    0x8(%ebp),%eax
  802a59:	8a 00                	mov    (%eax),%al
  802a5b:	3c 20                	cmp    $0x20,%al
  802a5d:	74 f4                	je     802a53 <strtol+0x16>
  802a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a62:	8a 00                	mov    (%eax),%al
  802a64:	3c 09                	cmp    $0x9,%al
  802a66:	74 eb                	je     802a53 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802a68:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6b:	8a 00                	mov    (%eax),%al
  802a6d:	3c 2b                	cmp    $0x2b,%al
  802a6f:	75 05                	jne    802a76 <strtol+0x39>
		s++;
  802a71:	ff 45 08             	incl   0x8(%ebp)
  802a74:	eb 13                	jmp    802a89 <strtol+0x4c>
	else if (*s == '-')
  802a76:	8b 45 08             	mov    0x8(%ebp),%eax
  802a79:	8a 00                	mov    (%eax),%al
  802a7b:	3c 2d                	cmp    $0x2d,%al
  802a7d:	75 0a                	jne    802a89 <strtol+0x4c>
		s++, neg = 1;
  802a7f:	ff 45 08             	incl   0x8(%ebp)
  802a82:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802a89:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a8d:	74 06                	je     802a95 <strtol+0x58>
  802a8f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802a93:	75 20                	jne    802ab5 <strtol+0x78>
  802a95:	8b 45 08             	mov    0x8(%ebp),%eax
  802a98:	8a 00                	mov    (%eax),%al
  802a9a:	3c 30                	cmp    $0x30,%al
  802a9c:	75 17                	jne    802ab5 <strtol+0x78>
  802a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa1:	40                   	inc    %eax
  802aa2:	8a 00                	mov    (%eax),%al
  802aa4:	3c 78                	cmp    $0x78,%al
  802aa6:	75 0d                	jne    802ab5 <strtol+0x78>
		s += 2, base = 16;
  802aa8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802aac:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802ab3:	eb 28                	jmp    802add <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802ab5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ab9:	75 15                	jne    802ad0 <strtol+0x93>
  802abb:	8b 45 08             	mov    0x8(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	3c 30                	cmp    $0x30,%al
  802ac2:	75 0c                	jne    802ad0 <strtol+0x93>
		s++, base = 8;
  802ac4:	ff 45 08             	incl   0x8(%ebp)
  802ac7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802ace:	eb 0d                	jmp    802add <strtol+0xa0>
	else if (base == 0)
  802ad0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ad4:	75 07                	jne    802add <strtol+0xa0>
		base = 10;
  802ad6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802add:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae0:	8a 00                	mov    (%eax),%al
  802ae2:	3c 2f                	cmp    $0x2f,%al
  802ae4:	7e 19                	jle    802aff <strtol+0xc2>
  802ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae9:	8a 00                	mov    (%eax),%al
  802aeb:	3c 39                	cmp    $0x39,%al
  802aed:	7f 10                	jg     802aff <strtol+0xc2>
			dig = *s - '0';
  802aef:	8b 45 08             	mov    0x8(%ebp),%eax
  802af2:	8a 00                	mov    (%eax),%al
  802af4:	0f be c0             	movsbl %al,%eax
  802af7:	83 e8 30             	sub    $0x30,%eax
  802afa:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802afd:	eb 42                	jmp    802b41 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802aff:	8b 45 08             	mov    0x8(%ebp),%eax
  802b02:	8a 00                	mov    (%eax),%al
  802b04:	3c 60                	cmp    $0x60,%al
  802b06:	7e 19                	jle    802b21 <strtol+0xe4>
  802b08:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0b:	8a 00                	mov    (%eax),%al
  802b0d:	3c 7a                	cmp    $0x7a,%al
  802b0f:	7f 10                	jg     802b21 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802b11:	8b 45 08             	mov    0x8(%ebp),%eax
  802b14:	8a 00                	mov    (%eax),%al
  802b16:	0f be c0             	movsbl %al,%eax
  802b19:	83 e8 57             	sub    $0x57,%eax
  802b1c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b1f:	eb 20                	jmp    802b41 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b21:	8b 45 08             	mov    0x8(%ebp),%eax
  802b24:	8a 00                	mov    (%eax),%al
  802b26:	3c 40                	cmp    $0x40,%al
  802b28:	7e 39                	jle    802b63 <strtol+0x126>
  802b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2d:	8a 00                	mov    (%eax),%al
  802b2f:	3c 5a                	cmp    $0x5a,%al
  802b31:	7f 30                	jg     802b63 <strtol+0x126>
			dig = *s - 'A' + 10;
  802b33:	8b 45 08             	mov    0x8(%ebp),%eax
  802b36:	8a 00                	mov    (%eax),%al
  802b38:	0f be c0             	movsbl %al,%eax
  802b3b:	83 e8 37             	sub    $0x37,%eax
  802b3e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802b41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b44:	3b 45 10             	cmp    0x10(%ebp),%eax
  802b47:	7d 19                	jge    802b62 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802b49:	ff 45 08             	incl   0x8(%ebp)
  802b4c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b4f:	0f af 45 10          	imul   0x10(%ebp),%eax
  802b53:	89 c2                	mov    %eax,%edx
  802b55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b58:	01 d0                	add    %edx,%eax
  802b5a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802b5d:	e9 7b ff ff ff       	jmp    802add <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802b62:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802b63:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b67:	74 08                	je     802b71 <strtol+0x134>
		*endptr = (char *) s;
  802b69:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b6c:	8b 55 08             	mov    0x8(%ebp),%edx
  802b6f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802b71:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b75:	74 07                	je     802b7e <strtol+0x141>
  802b77:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b7a:	f7 d8                	neg    %eax
  802b7c:	eb 03                	jmp    802b81 <strtol+0x144>
  802b7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802b81:	c9                   	leave  
  802b82:	c3                   	ret    

00802b83 <ltostr>:

void
ltostr(long value, char *str)
{
  802b83:	55                   	push   %ebp
  802b84:	89 e5                	mov    %esp,%ebp
  802b86:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802b89:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802b90:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802b97:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b9b:	79 13                	jns    802bb0 <ltostr+0x2d>
	{
		neg = 1;
  802b9d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802baa:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802bad:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802bb8:	99                   	cltd   
  802bb9:	f7 f9                	idiv   %ecx
  802bbb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802bbe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bc1:	8d 50 01             	lea    0x1(%eax),%edx
  802bc4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bc7:	89 c2                	mov    %eax,%edx
  802bc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bcc:	01 d0                	add    %edx,%eax
  802bce:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bd1:	83 c2 30             	add    $0x30,%edx
  802bd4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802bd6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802bd9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802bde:	f7 e9                	imul   %ecx
  802be0:	c1 fa 02             	sar    $0x2,%edx
  802be3:	89 c8                	mov    %ecx,%eax
  802be5:	c1 f8 1f             	sar    $0x1f,%eax
  802be8:	29 c2                	sub    %eax,%edx
  802bea:	89 d0                	mov    %edx,%eax
  802bec:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802bef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf3:	75 bb                	jne    802bb0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802bf5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802bfc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bff:	48                   	dec    %eax
  802c00:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802c03:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c07:	74 3d                	je     802c46 <ltostr+0xc3>
		start = 1 ;
  802c09:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802c10:	eb 34                	jmp    802c46 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802c12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c18:	01 d0                	add    %edx,%eax
  802c1a:	8a 00                	mov    (%eax),%al
  802c1c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c1f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c25:	01 c2                	add    %eax,%edx
  802c27:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802c2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c2d:	01 c8                	add    %ecx,%eax
  802c2f:	8a 00                	mov    (%eax),%al
  802c31:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802c33:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c39:	01 c2                	add    %eax,%edx
  802c3b:	8a 45 eb             	mov    -0x15(%ebp),%al
  802c3e:	88 02                	mov    %al,(%edx)
		start++ ;
  802c40:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802c43:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802c46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c49:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c4c:	7c c4                	jl     802c12 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802c4e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802c51:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c54:	01 d0                	add    %edx,%eax
  802c56:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802c59:	90                   	nop
  802c5a:	c9                   	leave  
  802c5b:	c3                   	ret    

00802c5c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802c5c:	55                   	push   %ebp
  802c5d:	89 e5                	mov    %esp,%ebp
  802c5f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802c62:	ff 75 08             	pushl  0x8(%ebp)
  802c65:	e8 c4 f9 ff ff       	call   80262e <strlen>
  802c6a:	83 c4 04             	add    $0x4,%esp
  802c6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802c70:	ff 75 0c             	pushl  0xc(%ebp)
  802c73:	e8 b6 f9 ff ff       	call   80262e <strlen>
  802c78:	83 c4 04             	add    $0x4,%esp
  802c7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802c7e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802c85:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c8c:	eb 17                	jmp    802ca5 <strcconcat+0x49>
		final[s] = str1[s] ;
  802c8e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c91:	8b 45 10             	mov    0x10(%ebp),%eax
  802c94:	01 c2                	add    %eax,%edx
  802c96:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c99:	8b 45 08             	mov    0x8(%ebp),%eax
  802c9c:	01 c8                	add    %ecx,%eax
  802c9e:	8a 00                	mov    (%eax),%al
  802ca0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802ca2:	ff 45 fc             	incl   -0x4(%ebp)
  802ca5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ca8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cab:	7c e1                	jl     802c8e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802cad:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802cb4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802cbb:	eb 1f                	jmp    802cdc <strcconcat+0x80>
		final[s++] = str2[i] ;
  802cbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cc0:	8d 50 01             	lea    0x1(%eax),%edx
  802cc3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802cc6:	89 c2                	mov    %eax,%edx
  802cc8:	8b 45 10             	mov    0x10(%ebp),%eax
  802ccb:	01 c2                	add    %eax,%edx
  802ccd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802cd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cd3:	01 c8                	add    %ecx,%eax
  802cd5:	8a 00                	mov    (%eax),%al
  802cd7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802cd9:	ff 45 f8             	incl   -0x8(%ebp)
  802cdc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cdf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ce2:	7c d9                	jl     802cbd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802ce4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ce7:	8b 45 10             	mov    0x10(%ebp),%eax
  802cea:	01 d0                	add    %edx,%eax
  802cec:	c6 00 00             	movb   $0x0,(%eax)
}
  802cef:	90                   	nop
  802cf0:	c9                   	leave  
  802cf1:	c3                   	ret    

00802cf2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802cf2:	55                   	push   %ebp
  802cf3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802cf5:	8b 45 14             	mov    0x14(%ebp),%eax
  802cf8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802cfe:	8b 45 14             	mov    0x14(%ebp),%eax
  802d01:	8b 00                	mov    (%eax),%eax
  802d03:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d0a:	8b 45 10             	mov    0x10(%ebp),%eax
  802d0d:	01 d0                	add    %edx,%eax
  802d0f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d15:	eb 0c                	jmp    802d23 <strsplit+0x31>
			*string++ = 0;
  802d17:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1a:	8d 50 01             	lea    0x1(%eax),%edx
  802d1d:	89 55 08             	mov    %edx,0x8(%ebp)
  802d20:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d23:	8b 45 08             	mov    0x8(%ebp),%eax
  802d26:	8a 00                	mov    (%eax),%al
  802d28:	84 c0                	test   %al,%al
  802d2a:	74 18                	je     802d44 <strsplit+0x52>
  802d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2f:	8a 00                	mov    (%eax),%al
  802d31:	0f be c0             	movsbl %al,%eax
  802d34:	50                   	push   %eax
  802d35:	ff 75 0c             	pushl  0xc(%ebp)
  802d38:	e8 83 fa ff ff       	call   8027c0 <strchr>
  802d3d:	83 c4 08             	add    $0x8,%esp
  802d40:	85 c0                	test   %eax,%eax
  802d42:	75 d3                	jne    802d17 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802d44:	8b 45 08             	mov    0x8(%ebp),%eax
  802d47:	8a 00                	mov    (%eax),%al
  802d49:	84 c0                	test   %al,%al
  802d4b:	74 5a                	je     802da7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802d4d:	8b 45 14             	mov    0x14(%ebp),%eax
  802d50:	8b 00                	mov    (%eax),%eax
  802d52:	83 f8 0f             	cmp    $0xf,%eax
  802d55:	75 07                	jne    802d5e <strsplit+0x6c>
		{
			return 0;
  802d57:	b8 00 00 00 00       	mov    $0x0,%eax
  802d5c:	eb 66                	jmp    802dc4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802d5e:	8b 45 14             	mov    0x14(%ebp),%eax
  802d61:	8b 00                	mov    (%eax),%eax
  802d63:	8d 48 01             	lea    0x1(%eax),%ecx
  802d66:	8b 55 14             	mov    0x14(%ebp),%edx
  802d69:	89 0a                	mov    %ecx,(%edx)
  802d6b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d72:	8b 45 10             	mov    0x10(%ebp),%eax
  802d75:	01 c2                	add    %eax,%edx
  802d77:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d7c:	eb 03                	jmp    802d81 <strsplit+0x8f>
			string++;
  802d7e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d81:	8b 45 08             	mov    0x8(%ebp),%eax
  802d84:	8a 00                	mov    (%eax),%al
  802d86:	84 c0                	test   %al,%al
  802d88:	74 8b                	je     802d15 <strsplit+0x23>
  802d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8d:	8a 00                	mov    (%eax),%al
  802d8f:	0f be c0             	movsbl %al,%eax
  802d92:	50                   	push   %eax
  802d93:	ff 75 0c             	pushl  0xc(%ebp)
  802d96:	e8 25 fa ff ff       	call   8027c0 <strchr>
  802d9b:	83 c4 08             	add    $0x8,%esp
  802d9e:	85 c0                	test   %eax,%eax
  802da0:	74 dc                	je     802d7e <strsplit+0x8c>
			string++;
	}
  802da2:	e9 6e ff ff ff       	jmp    802d15 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802da7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802da8:	8b 45 14             	mov    0x14(%ebp),%eax
  802dab:	8b 00                	mov    (%eax),%eax
  802dad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802db4:	8b 45 10             	mov    0x10(%ebp),%eax
  802db7:	01 d0                	add    %edx,%eax
  802db9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802dbf:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802dc4:	c9                   	leave  
  802dc5:	c3                   	ret    

00802dc6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802dc6:	55                   	push   %ebp
  802dc7:	89 e5                	mov    %esp,%ebp
  802dc9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  802dcf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802dd2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802dd9:	eb 4a                	jmp    802e25 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802ddb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802dde:	8b 45 08             	mov    0x8(%ebp),%eax
  802de1:	01 c2                	add    %eax,%edx
  802de3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802de6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de9:	01 c8                	add    %ecx,%eax
  802deb:	8a 00                	mov    (%eax),%al
  802ded:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802def:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802df2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df5:	01 d0                	add    %edx,%eax
  802df7:	8a 00                	mov    (%eax),%al
  802df9:	3c 40                	cmp    $0x40,%al
  802dfb:	7e 25                	jle    802e22 <str2lower+0x5c>
  802dfd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e00:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e03:	01 d0                	add    %edx,%eax
  802e05:	8a 00                	mov    (%eax),%al
  802e07:	3c 5a                	cmp    $0x5a,%al
  802e09:	7f 17                	jg     802e22 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802e0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e11:	01 d0                	add    %edx,%eax
  802e13:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e16:	8b 55 08             	mov    0x8(%ebp),%edx
  802e19:	01 ca                	add    %ecx,%edx
  802e1b:	8a 12                	mov    (%edx),%dl
  802e1d:	83 c2 20             	add    $0x20,%edx
  802e20:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e22:	ff 45 fc             	incl   -0x4(%ebp)
  802e25:	ff 75 0c             	pushl  0xc(%ebp)
  802e28:	e8 01 f8 ff ff       	call   80262e <strlen>
  802e2d:	83 c4 04             	add    $0x4,%esp
  802e30:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802e33:	7f a6                	jg     802ddb <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802e35:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e38:	c9                   	leave  
  802e39:	c3                   	ret    

00802e3a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802e3a:	55                   	push   %ebp
  802e3b:	89 e5                	mov    %esp,%ebp
  802e3d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802e40:	a1 10 60 80 00       	mov    0x806010,%eax
  802e45:	85 c0                	test   %eax,%eax
  802e47:	74 2d                	je     802e76 <uheap_init+0x3c>
	{
		buddy_init();
  802e49:	e8 d8 0d 00 00       	call   803c26 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802e4e:	e8 82 0c 00 00       	call   803ad5 <sys_get_uheap_strategy>
  802e53:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802e58:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802e5f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802e62:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802e69:	00 00 80 
		__firstTimeFlag = 0;
  802e6c:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802e73:	00 00 00 
	}
}
  802e76:	90                   	nop
  802e77:	c9                   	leave  
  802e78:	c3                   	ret    

00802e79 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802e79:	55                   	push   %ebp
  802e7a:	89 e5                	mov    %esp,%ebp
  802e7c:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802e85:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e88:	05 00 00 00 80       	add    $0x80000000,%eax
  802e8d:	c1 e8 0c             	shr    $0xc,%eax
  802e90:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802e93:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e96:	c9                   	leave  
  802e97:	c3                   	ret    

00802e98 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802e98:	55                   	push   %ebp
  802e99:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e9e:	05 00 00 08 00       	add    $0x80000,%eax
  802ea3:	c1 e0 0c             	shl    $0xc,%eax
}
  802ea6:	5d                   	pop    %ebp
  802ea7:	c3                   	ret    

00802ea8 <uremgap>:

void uremgap(uint32 curgap)
{
  802ea8:	55                   	push   %ebp
  802ea9:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802eab:	8b 45 08             	mov    0x8(%ebp),%eax
  802eae:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802eb5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802eba:	74 1d                	je     802ed9 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  802ebf:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802ec6:	8b 55 08             	mov    0x8(%ebp),%edx
  802ec9:	8b 14 95 a0 63 ac 00 	mov    0xac63a0(,%edx,4),%edx
  802ed0:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
  802ed7:	eb 0f                	jmp    802ee8 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802ed9:	8b 45 08             	mov    0x8(%ebp),%eax
  802edc:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802ee3:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  802eeb:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802ef2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802ef7:	74 1d                	je     802f16 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  802efc:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802f03:	8b 55 08             	mov    0x8(%ebp),%edx
  802f06:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802f0d:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802f14:	eb 0f                	jmp    802f25 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802f16:	8b 45 08             	mov    0x8(%ebp),%eax
  802f19:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802f20:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802f25:	8b 45 08             	mov    0x8(%ebp),%eax
  802f28:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802f2f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802f33:	8b 45 08             	mov    0x8(%ebp),%eax
  802f36:	c7 04 85 a0 63 ac 00 	movl   $0xa0000000,0xac63a0(,%eax,4)
  802f3d:	00 00 00 a0 
}
  802f41:	90                   	nop
  802f42:	5d                   	pop    %ebp
  802f43:	c3                   	ret    

00802f44 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802f44:	55                   	push   %ebp
  802f45:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802f47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f4a:	8b 55 08             	mov    0x8(%ebp),%edx
  802f4d:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)

    if (idxafter == UMAXXING)
  802f54:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802f5b:	75 1a                	jne    802f77 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802f5d:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802f63:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f66:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        UFirstGap = curgap;
  802f6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f70:	a3 08 60 80 00       	mov    %eax,0x806008
  802f75:	eb 21                	jmp    802f98 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802f77:	8b 45 08             	mov    0x8(%ebp),%eax
  802f7a:	8b 14 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%edx
  802f81:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f84:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        unext[idxafter] = curgap;
  802f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f91:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802f98:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9b:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802fa2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802fa7:	74 16                	je     802fbf <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802fa9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fac:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802fb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  802fb6:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802fbd:	eb 08                	jmp    802fc7 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802fbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fc2:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802fc7:	90                   	nop
  802fc8:	5d                   	pop    %ebp
  802fc9:	c3                   	ret    

00802fca <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802fca:	55                   	push   %ebp
  802fcb:	89 e5                	mov    %esp,%ebp
  802fcd:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802fd0:	83 ec 0c             	sub    $0xc,%esp
  802fd3:	68 00 10 00 00       	push   $0x1000
  802fd8:	e8 6a 00 00 00       	call   803047 <malloc>
  802fdd:	83 c4 10             	add    $0x10,%esp
  802fe0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802fe3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802fe7:	75 07                	jne    802ff0 <create_buddy_space+0x26>
  802fe9:	b8 00 00 00 00       	mov    $0x0,%eax
  802fee:	eb 22                	jmp    803012 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802ff0:	83 ec 0c             	sub    $0xc,%esp
  802ff3:	ff 75 f4             	pushl  -0xc(%ebp)
  802ff6:	e8 7e fe ff ff       	call   802e79 <ugetindex>
  802ffb:	83 c4 10             	add    $0x10,%esp
  802ffe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803001:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803004:	c7 04 85 c0 63 b4 00 	movl   $0x1,0xb463c0(,%eax,4)
  80300b:	01 00 00 00 
	return va;
  80300f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803012:	c9                   	leave  
  803013:	c3                   	ret    

00803014 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803014:	55                   	push   %ebp
  803015:	89 e5                	mov    %esp,%ebp
  803017:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80301a:	ff 75 08             	pushl  0x8(%ebp)
  80301d:	e8 57 fe ff ff       	call   802e79 <ugetindex>
  803022:	83 c4 04             	add    $0x4,%esp
  803025:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  803028:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302b:	c7 04 85 c0 63 b4 00 	movl   $0x0,0xb463c0(,%eax,4)
  803032:	00 00 00 00 
	free(va);
  803036:	83 ec 0c             	sub    $0xc,%esp
  803039:	ff 75 08             	pushl  0x8(%ebp)
  80303c:	e8 50 02 00 00       	call   803291 <free>
  803041:	83 c4 10             	add    $0x10,%esp
}
  803044:	90                   	nop
  803045:	c9                   	leave  
  803046:	c3                   	ret    

00803047 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803047:	55                   	push   %ebp
  803048:	89 e5                	mov    %esp,%ebp
  80304a:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80304d:	e8 e8 fd ff ff       	call   802e3a <uheap_init>
	if (size == 0) return NULL ;
  803052:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803056:	75 0a                	jne    803062 <malloc+0x1b>
  803058:	b8 00 00 00 00       	mov    $0x0,%eax
  80305d:	e9 2d 02 00 00       	jmp    80328f <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803062:	8b 45 08             	mov    0x8(%ebp),%eax
  803065:	83 c0 0a             	add    $0xa,%eax
  803068:	3d 00 08 00 00       	cmp    $0x800,%eax
  80306d:	77 13                	ja     803082 <malloc+0x3b>
  80306f:	83 ec 0c             	sub    $0xc,%esp
  803072:	ff 75 08             	pushl  0x8(%ebp)
  803075:	e8 66 0c 00 00       	call   803ce0 <alloc_block>
  80307a:	83 c4 10             	add    $0x10,%esp
  80307d:	e9 0d 02 00 00       	jmp    80328f <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  803082:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  803089:	8b 55 08             	mov    0x8(%ebp),%edx
  80308c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80308f:	01 d0                	add    %edx,%eax
  803091:	48                   	dec    %eax
  803092:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803095:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803098:	ba 00 00 00 00       	mov    $0x0,%edx
  80309d:	f7 75 ec             	divl   -0x14(%ebp)
  8030a0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030a3:	29 d0                	sub    %edx,%eax
  8030a5:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8030a8:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8030af:	76 0a                	jbe    8030bb <malloc+0x74>
  8030b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8030b6:	e9 d4 01 00 00       	jmp    80328f <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8030bb:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8030c2:	a1 08 60 80 00       	mov    0x806008,%eax
  8030c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8030ca:	eb 4b                	jmp    803117 <malloc+0xd0>
	{
		if(usz[cur] == size){
  8030cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030cf:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8030d6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8030d9:	75 08                	jne    8030e3 <malloc+0x9c>
			mx = cur;
  8030db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030de:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8030e1:	eb 3d                	jmp    803120 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8030e3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8030ea:	74 18                	je     803104 <malloc+0xbd>
  8030ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ef:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  8030f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f9:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803100:	39 c2                	cmp    %eax,%edx
  803102:	73 06                	jae    80310a <malloc+0xc3>
  803104:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803107:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80310a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80310d:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803114:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803117:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80311e:	75 ac                	jne    8030cc <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803120:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803127:	0f 84 a3 00 00 00    	je     8031d0 <malloc+0x189>
  80312d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803130:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803137:	3b 45 08             	cmp    0x8(%ebp),%eax
  80313a:	0f 86 90 00 00 00    	jbe    8031d0 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  803140:	83 ec 0c             	sub    $0xc,%esp
  803143:	ff 75 f0             	pushl  -0x10(%ebp)
  803146:	e8 4d fd ff ff       	call   802e98 <ugetaddr>
  80314b:	83 c4 10             	add    $0x10,%esp
  80314e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803151:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803154:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80315b:	2b 45 08             	sub    0x8(%ebp),%eax
  80315e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803161:	8b 45 08             	mov    0x8(%ebp),%eax
  803164:	c1 e8 0c             	shr    $0xc,%eax
  803167:	89 c2                	mov    %eax,%edx
  803169:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316c:	01 d0                	add    %edx,%eax
  80316e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803171:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803174:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  80317b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80317e:	83 ec 0c             	sub    $0xc,%esp
  803181:	ff 75 f0             	pushl  -0x10(%ebp)
  803184:	e8 1f fd ff ff       	call   802ea8 <uremgap>
  803189:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80318c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80318f:	8b 55 08             	mov    0x8(%ebp),%edx
  803192:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		usz[newadd] = newsz;
  803199:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80319c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80319f:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uaddgap(prv, newadd);
  8031a6:	83 ec 08             	sub    $0x8,%esp
  8031a9:	ff 75 dc             	pushl  -0x24(%ebp)
  8031ac:	ff 75 d8             	pushl  -0x28(%ebp)
  8031af:	e8 90 fd ff ff       	call   802f44 <uaddgap>
  8031b4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8031b7:	83 ec 08             	sub    $0x8,%esp
  8031ba:	ff 75 08             	pushl  0x8(%ebp)
  8031bd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8031c0:	e8 45 0a 00 00       	call   803c0a <sys_allocate_user_mem>
  8031c5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8031c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031cb:	e9 bf 00 00 00       	jmp    80328f <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8031d0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031d7:	74 51                	je     80322a <malloc+0x1e3>
  8031d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031dc:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031e3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031e6:	75 42                	jne    80322a <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  8031e8:	83 ec 0c             	sub    $0xc,%esp
  8031eb:	ff 75 f0             	pushl  -0x10(%ebp)
  8031ee:	e8 a5 fc ff ff       	call   802e98 <ugetaddr>
  8031f3:	83 c4 10             	add    $0x10,%esp
  8031f6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8031f9:	83 ec 0c             	sub    $0xc,%esp
  8031fc:	ff 75 f0             	pushl  -0x10(%ebp)
  8031ff:	e8 a4 fc ff ff       	call   802ea8 <uremgap>
  803204:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803207:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320a:	8b 55 08             	mov    0x8(%ebp),%edx
  80320d:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803214:	83 ec 08             	sub    $0x8,%esp
  803217:	ff 75 08             	pushl  0x8(%ebp)
  80321a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80321d:	e8 e8 09 00 00       	call   803c0a <sys_allocate_user_mem>
  803222:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803225:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803228:	eb 65                	jmp    80328f <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80322a:	a1 54 62 94 00       	mov    0x946254,%eax
  80322f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803234:	29 c2                	sub    %eax,%edx
  803236:	89 d0                	mov    %edx,%eax
  803238:	3b 45 08             	cmp    0x8(%ebp),%eax
  80323b:	73 07                	jae    803244 <malloc+0x1fd>
  80323d:	b8 00 00 00 00       	mov    $0x0,%eax
  803242:	eb 4b                	jmp    80328f <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  803244:	a1 54 62 94 00       	mov    0x946254,%eax
  803249:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80324c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80324f:	83 ec 0c             	sub    $0xc,%esp
  803252:	50                   	push   %eax
  803253:	e8 21 fc ff ff       	call   802e79 <ugetindex>
  803258:	83 c4 10             	add    $0x10,%esp
  80325b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80325e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803261:	8b 55 08             	mov    0x8(%ebp),%edx
  803264:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uheapPageAllocBreak += size;
  80326b:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803271:	8b 45 08             	mov    0x8(%ebp),%eax
  803274:	01 d0                	add    %edx,%eax
  803276:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  80327b:	83 ec 08             	sub    $0x8,%esp
  80327e:	ff 75 08             	pushl  0x8(%ebp)
  803281:	ff 75 d0             	pushl  -0x30(%ebp)
  803284:	e8 81 09 00 00       	call   803c0a <sys_allocate_user_mem>
  803289:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80328c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80328f:	c9                   	leave  
  803290:	c3                   	ret    

00803291 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803291:	55                   	push   %ebp
  803292:	89 e5                	mov    %esp,%ebp
  803294:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803297:	8b 45 08             	mov    0x8(%ebp),%eax
  80329a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80329d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a0:	85 c0                	test   %eax,%eax
  8032a2:	0f 89 fd 01 00 00    	jns    8034a5 <free+0x214>
  8032a8:	a1 54 62 94 00       	mov    0x946254,%eax
  8032ad:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8032b0:	0f 83 ef 01 00 00    	jae    8034a5 <free+0x214>
  8032b6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8032ba:	0f 84 e5 01 00 00    	je     8034a5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8032c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c3:	50                   	push   %eax
  8032c4:	e8 b0 fb ff ff       	call   802e79 <ugetindex>
  8032c9:	83 c4 04             	add    $0x4,%esp
  8032cc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8032cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d2:	8b 04 85 c0 63 b4 00 	mov    0xb463c0(,%eax,4),%eax
  8032d9:	85 c0                	test   %eax,%eax
  8032db:	74 13                	je     8032f0 <free+0x5f>
		free_block(virtual_address);
  8032dd:	83 ec 0c             	sub    $0xc,%esp
  8032e0:	ff 75 08             	pushl  0x8(%ebp)
  8032e3:	e8 ae 0e 00 00       	call   804196 <free_block>
  8032e8:	83 c4 10             	add    $0x10,%esp
		return;
  8032eb:	e9 b9 01 00 00       	jmp    8034a9 <free+0x218>
	}
	uint32 size = usz[index];
  8032f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032f3:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8032fa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8032fd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803300:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803303:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80330a:	a1 08 60 80 00       	mov    0x806008,%eax
  80330f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803312:	eb 1b                	jmp    80332f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803314:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803317:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80331a:	73 1e                	jae    80333a <free+0xa9>
  80331c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80331f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803322:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803325:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  80332c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80332f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803336:	75 dc                	jne    803314 <free+0x83>
  803338:	eb 01                	jmp    80333b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80333a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80333b:	83 ec 08             	sub    $0x8,%esp
  80333e:	ff 75 e0             	pushl  -0x20(%ebp)
  803341:	ff 75 f0             	pushl  -0x10(%ebp)
  803344:	e8 fb fb ff ff       	call   802f44 <uaddgap>
  803349:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80334c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80334f:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803356:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803359:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80335c:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  803363:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803366:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80336d:	74 55                	je     8033c4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80336f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803372:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803379:	c1 e8 0c             	shr    $0xc,%eax
  80337c:	89 c2                	mov    %eax,%edx
  80337e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803381:	01 d0                	add    %edx,%eax
  803383:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803386:	75 3c                	jne    8033c4 <free+0x133>
			usz[cur] += usz[nxt];
  803388:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80338b:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  803392:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803395:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80339c:	01 c2                	add    %eax,%edx
  80339e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033a1:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[nxt] = 0;
  8033a8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033ab:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  8033b2:	00 00 00 00 
			uremgap(nxt);
  8033b6:	83 ec 0c             	sub    $0xc,%esp
  8033b9:	ff 75 dc             	pushl  -0x24(%ebp)
  8033bc:	e8 e7 fa ff ff       	call   802ea8 <uremgap>
  8033c1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8033c4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8033cb:	74 5b                	je     803428 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8033cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033d0:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8033d7:	c1 e8 0c             	shr    $0xc,%eax
  8033da:	89 c2                	mov    %eax,%edx
  8033dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033df:	01 d0                	add    %edx,%eax
  8033e1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033e4:	75 42                	jne    803428 <free+0x197>
			usz[prv] += usz[cur];
  8033e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033e9:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  8033f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033f3:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8033fa:	01 c2                	add    %eax,%edx
  8033fc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033ff:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[cur] = 0;
  803406:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803409:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803410:	00 00 00 00 
			uremgap(cur);
  803414:	83 ec 0c             	sub    $0xc,%esp
  803417:	ff 75 e0             	pushl  -0x20(%ebp)
  80341a:	e8 89 fa ff ff       	call   802ea8 <uremgap>
  80341f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803422:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803425:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803428:	83 ec 08             	sub    $0x8,%esp
  80342b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80342e:	ff 75 ec             	pushl  -0x14(%ebp)
  803431:	e8 b8 07 00 00       	call   803bee <sys_free_user_mem>
  803436:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803439:	eb 5c                	jmp    803497 <free+0x206>
		uint32 tmp = ULastGap;
  80343b:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803440:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803443:	83 ec 0c             	sub    $0xc,%esp
  803446:	ff 75 d4             	pushl  -0x2c(%ebp)
  803449:	e8 4a fa ff ff       	call   802e98 <ugetaddr>
  80344e:	83 c4 10             	add    $0x10,%esp
  803451:	89 c2                	mov    %eax,%edx
  803453:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803456:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80345d:	01 c2                	add    %eax,%edx
  80345f:	a1 54 62 94 00       	mov    0x946254,%eax
  803464:	39 c2                	cmp    %eax,%edx
  803466:	75 40                	jne    8034a8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803468:	83 ec 0c             	sub    $0xc,%esp
  80346b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80346e:	e8 25 fa ff ff       	call   802e98 <ugetaddr>
  803473:	83 c4 10             	add    $0x10,%esp
  803476:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  80347b:	83 ec 0c             	sub    $0xc,%esp
  80347e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803481:	e8 22 fa ff ff       	call   802ea8 <uremgap>
  803486:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803489:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80348c:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803493:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803497:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80349c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034a1:	75 98                	jne    80343b <free+0x1aa>
  8034a3:	eb 04                	jmp    8034a9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8034a5:	90                   	nop
  8034a6:	eb 01                	jmp    8034a9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8034a8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8034a9:	c9                   	leave  
  8034aa:	c3                   	ret    

008034ab <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8034ab:	55                   	push   %ebp
  8034ac:	89 e5                	mov    %esp,%ebp
  8034ae:	83 ec 38             	sub    $0x38,%esp
  8034b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8034b4:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8034b7:	e8 7e f9 ff ff       	call   802e3a <uheap_init>
	if (size == 0) return NULL ;
  8034bc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034c0:	75 0a                	jne    8034cc <smalloc+0x21>
  8034c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c7:	e9 93 00 00 00       	jmp    80355f <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8034cc:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8034d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8034d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034d9:	01 d0                	add    %edx,%eax
  8034db:	48                   	dec    %eax
  8034dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8034df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034e2:	ba 00 00 00 00       	mov    $0x0,%edx
  8034e7:	f7 75 f4             	divl   -0xc(%ebp)
  8034ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ed:	29 d0                	sub    %edx,%eax
  8034ef:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8034f2:	83 ec 0c             	sub    $0xc,%esp
  8034f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8034f8:	e8 4a fb ff ff       	call   803047 <malloc>
  8034fd:	83 c4 10             	add    $0x10,%esp
  803500:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803503:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803507:	75 07                	jne    803510 <smalloc+0x65>
  803509:	b8 00 00 00 00       	mov    $0x0,%eax
  80350e:	eb 4f                	jmp    80355f <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803510:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803514:	ff 75 e8             	pushl  -0x18(%ebp)
  803517:	50                   	push   %eax
  803518:	ff 75 0c             	pushl  0xc(%ebp)
  80351b:	ff 75 08             	pushl  0x8(%ebp)
  80351e:	e8 87 03 00 00       	call   8038aa <sys_create_shared_object>
  803523:	83 c4 10             	add    $0x10,%esp
  803526:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  803529:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80352d:	7f 15                	jg     803544 <smalloc+0x99>
		free(va);
  80352f:	83 ec 0c             	sub    $0xc,%esp
  803532:	ff 75 e8             	pushl  -0x18(%ebp)
  803535:	e8 57 fd ff ff       	call   803291 <free>
  80353a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80353d:	b8 00 00 00 00       	mov    $0x0,%eax
  803542:	eb 1b                	jmp    80355f <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  803544:	83 ec 0c             	sub    $0xc,%esp
  803547:	ff 75 e8             	pushl  -0x18(%ebp)
  80354a:	e8 2a f9 ff ff       	call   802e79 <ugetindex>
  80354f:	83 c4 10             	add    $0x10,%esp
  803552:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803555:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  80355c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80355f:	c9                   	leave  
  803560:	c3                   	ret    

00803561 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803561:	55                   	push   %ebp
  803562:	89 e5                	mov    %esp,%ebp
  803564:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803567:	e8 ce f8 ff ff       	call   802e3a <uheap_init>
	//==============================================================
	int size = 0;
  80356c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803573:	8b 45 08             	mov    0x8(%ebp),%eax
  803576:	83 ec 04             	sub    $0x4,%esp
  803579:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80357c:	52                   	push   %edx
  80357d:	ff 75 0c             	pushl  0xc(%ebp)
  803580:	50                   	push   %eax
  803581:	e8 4e 03 00 00       	call   8038d4 <sys_get_share_info>
  803586:	83 c4 10             	add    $0x10,%esp
  803589:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80358c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803590:	7f 0a                	jg     80359c <sget+0x3b>
  803592:	b8 00 00 00 00       	mov    $0x0,%eax
  803597:	e9 91 00 00 00       	jmp    80362d <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80359c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8035a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035a6:	89 c2                	mov    %eax,%edx
  8035a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035ab:	01 d0                	add    %edx,%eax
  8035ad:	48                   	dec    %eax
  8035ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8035b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035b4:	ba 00 00 00 00       	mov    $0x0,%edx
  8035b9:	f7 75 f0             	divl   -0x10(%ebp)
  8035bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035bf:	29 d0                	sub    %edx,%eax
  8035c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8035c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035c7:	83 ec 0c             	sub    $0xc,%esp
  8035ca:	50                   	push   %eax
  8035cb:	e8 77 fa ff ff       	call   803047 <malloc>
  8035d0:	83 c4 10             	add    $0x10,%esp
  8035d3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8035d6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8035da:	75 07                	jne    8035e3 <sget+0x82>
  8035dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8035e1:	eb 4a                	jmp    80362d <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8035e3:	83 ec 08             	sub    $0x8,%esp
  8035e6:	ff 75 e8             	pushl  -0x18(%ebp)
  8035e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8035ec:	e8 01 03 00 00       	call   8038f2 <sys_get_shared_object>
  8035f1:	83 c4 10             	add    $0x10,%esp
  8035f4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8035f7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8035fb:	74 15                	je     803612 <sget+0xb1>
		free(va);
  8035fd:	83 ec 0c             	sub    $0xc,%esp
  803600:	ff 75 e8             	pushl  -0x18(%ebp)
  803603:	e8 89 fc ff ff       	call   803291 <free>
  803608:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80360b:	b8 00 00 00 00       	mov    $0x0,%eax
  803610:	eb 1b                	jmp    80362d <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  803612:	83 ec 0c             	sub    $0xc,%esp
  803615:	ff 75 e8             	pushl  -0x18(%ebp)
  803618:	e8 5c f8 ff ff       	call   802e79 <ugetindex>
  80361d:	83 c4 10             	add    $0x10,%esp
  803620:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803623:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  80362a:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80362d:	c9                   	leave  
  80362e:	c3                   	ret    

0080362f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80362f:	55                   	push   %ebp
  803630:	89 e5                	mov    %esp,%ebp
  803632:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  803635:	8b 45 08             	mov    0x8(%ebp),%eax
  803638:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80363b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80363e:	85 c0                	test   %eax,%eax
  803640:	79 6b                	jns    8036ad <sfree+0x7e>
  803642:	a1 54 62 94 00       	mov    0x946254,%eax
  803647:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80364a:	73 61                	jae    8036ad <sfree+0x7e>
  80364c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80364f:	25 ff 0f 00 00       	and    $0xfff,%eax
  803654:	85 c0                	test   %eax,%eax
  803656:	75 55                	jne    8036ad <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  803658:	ff 75 08             	pushl  0x8(%ebp)
  80365b:	e8 19 f8 ff ff       	call   802e79 <ugetindex>
  803660:	83 c4 04             	add    $0x4,%esp
  803663:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  803666:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803669:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803670:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803673:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803677:	74 37                	je     8036b0 <sfree+0x81>
  803679:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80367c:	83 ec 08             	sub    $0x8,%esp
  80367f:	ff 75 08             	pushl  0x8(%ebp)
  803682:	50                   	push   %eax
  803683:	e8 87 02 00 00       	call   80390f <sys_delete_shared_object>
  803688:	83 c4 10             	add    $0x10,%esp
  80368b:	85 c0                	test   %eax,%eax
  80368d:	75 21                	jne    8036b0 <sfree+0x81>
	Shared_ID[i]=0;
  80368f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803692:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803699:	00 00 00 00 
	free(virtual_address);
  80369d:	83 ec 0c             	sub    $0xc,%esp
  8036a0:	ff 75 08             	pushl  0x8(%ebp)
  8036a3:	e8 e9 fb ff ff       	call   803291 <free>
  8036a8:	83 c4 10             	add    $0x10,%esp
  8036ab:	eb 04                	jmp    8036b1 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8036ad:	90                   	nop
  8036ae:	eb 01                	jmp    8036b1 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8036b0:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8036b1:	c9                   	leave  
  8036b2:	c3                   	ret    

008036b3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8036b3:	55                   	push   %ebp
  8036b4:	89 e5                	mov    %esp,%ebp
  8036b6:	57                   	push   %edi
  8036b7:	56                   	push   %esi
  8036b8:	53                   	push   %ebx
  8036b9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8036bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8036bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036c2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8036c5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8036c8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8036cb:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8036ce:	cd 30                	int    $0x30
  8036d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8036d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8036d6:	83 c4 10             	add    $0x10,%esp
  8036d9:	5b                   	pop    %ebx
  8036da:	5e                   	pop    %esi
  8036db:	5f                   	pop    %edi
  8036dc:	5d                   	pop    %ebp
  8036dd:	c3                   	ret    

008036de <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8036de:	55                   	push   %ebp
  8036df:	89 e5                	mov    %esp,%ebp
  8036e1:	83 ec 04             	sub    $0x4,%esp
  8036e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8036e7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8036ea:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8036ed:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8036f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f4:	6a 00                	push   $0x0
  8036f6:	51                   	push   %ecx
  8036f7:	52                   	push   %edx
  8036f8:	ff 75 0c             	pushl  0xc(%ebp)
  8036fb:	50                   	push   %eax
  8036fc:	6a 00                	push   $0x0
  8036fe:	e8 b0 ff ff ff       	call   8036b3 <syscall>
  803703:	83 c4 18             	add    $0x18,%esp
}
  803706:	90                   	nop
  803707:	c9                   	leave  
  803708:	c3                   	ret    

00803709 <sys_cgetc>:

int
sys_cgetc(void)
{
  803709:	55                   	push   %ebp
  80370a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80370c:	6a 00                	push   $0x0
  80370e:	6a 00                	push   $0x0
  803710:	6a 00                	push   $0x0
  803712:	6a 00                	push   $0x0
  803714:	6a 00                	push   $0x0
  803716:	6a 02                	push   $0x2
  803718:	e8 96 ff ff ff       	call   8036b3 <syscall>
  80371d:	83 c4 18             	add    $0x18,%esp
}
  803720:	c9                   	leave  
  803721:	c3                   	ret    

00803722 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803722:	55                   	push   %ebp
  803723:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803725:	6a 00                	push   $0x0
  803727:	6a 00                	push   $0x0
  803729:	6a 00                	push   $0x0
  80372b:	6a 00                	push   $0x0
  80372d:	6a 00                	push   $0x0
  80372f:	6a 03                	push   $0x3
  803731:	e8 7d ff ff ff       	call   8036b3 <syscall>
  803736:	83 c4 18             	add    $0x18,%esp
}
  803739:	90                   	nop
  80373a:	c9                   	leave  
  80373b:	c3                   	ret    

0080373c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80373c:	55                   	push   %ebp
  80373d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80373f:	6a 00                	push   $0x0
  803741:	6a 00                	push   $0x0
  803743:	6a 00                	push   $0x0
  803745:	6a 00                	push   $0x0
  803747:	6a 00                	push   $0x0
  803749:	6a 04                	push   $0x4
  80374b:	e8 63 ff ff ff       	call   8036b3 <syscall>
  803750:	83 c4 18             	add    $0x18,%esp
}
  803753:	90                   	nop
  803754:	c9                   	leave  
  803755:	c3                   	ret    

00803756 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803756:	55                   	push   %ebp
  803757:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803759:	8b 55 0c             	mov    0xc(%ebp),%edx
  80375c:	8b 45 08             	mov    0x8(%ebp),%eax
  80375f:	6a 00                	push   $0x0
  803761:	6a 00                	push   $0x0
  803763:	6a 00                	push   $0x0
  803765:	52                   	push   %edx
  803766:	50                   	push   %eax
  803767:	6a 08                	push   $0x8
  803769:	e8 45 ff ff ff       	call   8036b3 <syscall>
  80376e:	83 c4 18             	add    $0x18,%esp
}
  803771:	c9                   	leave  
  803772:	c3                   	ret    

00803773 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803773:	55                   	push   %ebp
  803774:	89 e5                	mov    %esp,%ebp
  803776:	56                   	push   %esi
  803777:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803778:	8b 75 18             	mov    0x18(%ebp),%esi
  80377b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80377e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803781:	8b 55 0c             	mov    0xc(%ebp),%edx
  803784:	8b 45 08             	mov    0x8(%ebp),%eax
  803787:	56                   	push   %esi
  803788:	53                   	push   %ebx
  803789:	51                   	push   %ecx
  80378a:	52                   	push   %edx
  80378b:	50                   	push   %eax
  80378c:	6a 09                	push   $0x9
  80378e:	e8 20 ff ff ff       	call   8036b3 <syscall>
  803793:	83 c4 18             	add    $0x18,%esp
}
  803796:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803799:	5b                   	pop    %ebx
  80379a:	5e                   	pop    %esi
  80379b:	5d                   	pop    %ebp
  80379c:	c3                   	ret    

0080379d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80379d:	55                   	push   %ebp
  80379e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8037a0:	6a 00                	push   $0x0
  8037a2:	6a 00                	push   $0x0
  8037a4:	6a 00                	push   $0x0
  8037a6:	6a 00                	push   $0x0
  8037a8:	ff 75 08             	pushl  0x8(%ebp)
  8037ab:	6a 0a                	push   $0xa
  8037ad:	e8 01 ff ff ff       	call   8036b3 <syscall>
  8037b2:	83 c4 18             	add    $0x18,%esp
}
  8037b5:	c9                   	leave  
  8037b6:	c3                   	ret    

008037b7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8037b7:	55                   	push   %ebp
  8037b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8037ba:	6a 00                	push   $0x0
  8037bc:	6a 00                	push   $0x0
  8037be:	6a 00                	push   $0x0
  8037c0:	ff 75 0c             	pushl  0xc(%ebp)
  8037c3:	ff 75 08             	pushl  0x8(%ebp)
  8037c6:	6a 0b                	push   $0xb
  8037c8:	e8 e6 fe ff ff       	call   8036b3 <syscall>
  8037cd:	83 c4 18             	add    $0x18,%esp
}
  8037d0:	c9                   	leave  
  8037d1:	c3                   	ret    

008037d2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8037d2:	55                   	push   %ebp
  8037d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8037d5:	6a 00                	push   $0x0
  8037d7:	6a 00                	push   $0x0
  8037d9:	6a 00                	push   $0x0
  8037db:	6a 00                	push   $0x0
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 0c                	push   $0xc
  8037e1:	e8 cd fe ff ff       	call   8036b3 <syscall>
  8037e6:	83 c4 18             	add    $0x18,%esp
}
  8037e9:	c9                   	leave  
  8037ea:	c3                   	ret    

008037eb <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8037eb:	55                   	push   %ebp
  8037ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8037ee:	6a 00                	push   $0x0
  8037f0:	6a 00                	push   $0x0
  8037f2:	6a 00                	push   $0x0
  8037f4:	6a 00                	push   $0x0
  8037f6:	6a 00                	push   $0x0
  8037f8:	6a 0d                	push   $0xd
  8037fa:	e8 b4 fe ff ff       	call   8036b3 <syscall>
  8037ff:	83 c4 18             	add    $0x18,%esp
}
  803802:	c9                   	leave  
  803803:	c3                   	ret    

00803804 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803804:	55                   	push   %ebp
  803805:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803807:	6a 00                	push   $0x0
  803809:	6a 00                	push   $0x0
  80380b:	6a 00                	push   $0x0
  80380d:	6a 00                	push   $0x0
  80380f:	6a 00                	push   $0x0
  803811:	6a 0e                	push   $0xe
  803813:	e8 9b fe ff ff       	call   8036b3 <syscall>
  803818:	83 c4 18             	add    $0x18,%esp
}
  80381b:	c9                   	leave  
  80381c:	c3                   	ret    

0080381d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80381d:	55                   	push   %ebp
  80381e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803820:	6a 00                	push   $0x0
  803822:	6a 00                	push   $0x0
  803824:	6a 00                	push   $0x0
  803826:	6a 00                	push   $0x0
  803828:	6a 00                	push   $0x0
  80382a:	6a 0f                	push   $0xf
  80382c:	e8 82 fe ff ff       	call   8036b3 <syscall>
  803831:	83 c4 18             	add    $0x18,%esp
}
  803834:	c9                   	leave  
  803835:	c3                   	ret    

00803836 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803836:	55                   	push   %ebp
  803837:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803839:	6a 00                	push   $0x0
  80383b:	6a 00                	push   $0x0
  80383d:	6a 00                	push   $0x0
  80383f:	6a 00                	push   $0x0
  803841:	ff 75 08             	pushl  0x8(%ebp)
  803844:	6a 10                	push   $0x10
  803846:	e8 68 fe ff ff       	call   8036b3 <syscall>
  80384b:	83 c4 18             	add    $0x18,%esp
}
  80384e:	c9                   	leave  
  80384f:	c3                   	ret    

00803850 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803850:	55                   	push   %ebp
  803851:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803853:	6a 00                	push   $0x0
  803855:	6a 00                	push   $0x0
  803857:	6a 00                	push   $0x0
  803859:	6a 00                	push   $0x0
  80385b:	6a 00                	push   $0x0
  80385d:	6a 11                	push   $0x11
  80385f:	e8 4f fe ff ff       	call   8036b3 <syscall>
  803864:	83 c4 18             	add    $0x18,%esp
}
  803867:	90                   	nop
  803868:	c9                   	leave  
  803869:	c3                   	ret    

0080386a <sys_cputc>:

void
sys_cputc(const char c)
{
  80386a:	55                   	push   %ebp
  80386b:	89 e5                	mov    %esp,%ebp
  80386d:	83 ec 04             	sub    $0x4,%esp
  803870:	8b 45 08             	mov    0x8(%ebp),%eax
  803873:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803876:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80387a:	6a 00                	push   $0x0
  80387c:	6a 00                	push   $0x0
  80387e:	6a 00                	push   $0x0
  803880:	6a 00                	push   $0x0
  803882:	50                   	push   %eax
  803883:	6a 01                	push   $0x1
  803885:	e8 29 fe ff ff       	call   8036b3 <syscall>
  80388a:	83 c4 18             	add    $0x18,%esp
}
  80388d:	90                   	nop
  80388e:	c9                   	leave  
  80388f:	c3                   	ret    

00803890 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803890:	55                   	push   %ebp
  803891:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803893:	6a 00                	push   $0x0
  803895:	6a 00                	push   $0x0
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	6a 14                	push   $0x14
  80389f:	e8 0f fe ff ff       	call   8036b3 <syscall>
  8038a4:	83 c4 18             	add    $0x18,%esp
}
  8038a7:	90                   	nop
  8038a8:	c9                   	leave  
  8038a9:	c3                   	ret    

008038aa <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8038aa:	55                   	push   %ebp
  8038ab:	89 e5                	mov    %esp,%ebp
  8038ad:	83 ec 04             	sub    $0x4,%esp
  8038b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8038b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8038b6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8038b9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8038bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8038c0:	6a 00                	push   $0x0
  8038c2:	51                   	push   %ecx
  8038c3:	52                   	push   %edx
  8038c4:	ff 75 0c             	pushl  0xc(%ebp)
  8038c7:	50                   	push   %eax
  8038c8:	6a 15                	push   $0x15
  8038ca:	e8 e4 fd ff ff       	call   8036b3 <syscall>
  8038cf:	83 c4 18             	add    $0x18,%esp
}
  8038d2:	c9                   	leave  
  8038d3:	c3                   	ret    

008038d4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8038d4:	55                   	push   %ebp
  8038d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8038d7:	8b 55 10             	mov    0x10(%ebp),%edx
  8038da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038dd:	6a 00                	push   $0x0
  8038df:	6a 00                	push   $0x0
  8038e1:	52                   	push   %edx
  8038e2:	50                   	push   %eax
  8038e3:	ff 75 08             	pushl  0x8(%ebp)
  8038e6:	6a 16                	push   $0x16
  8038e8:	e8 c6 fd ff ff       	call   8036b3 <syscall>
  8038ed:	83 c4 18             	add    $0x18,%esp
}
  8038f0:	c9                   	leave  
  8038f1:	c3                   	ret    

008038f2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8038f2:	55                   	push   %ebp
  8038f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8038f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8038fb:	6a 00                	push   $0x0
  8038fd:	6a 00                	push   $0x0
  8038ff:	6a 00                	push   $0x0
  803901:	52                   	push   %edx
  803902:	50                   	push   %eax
  803903:	6a 17                	push   $0x17
  803905:	e8 a9 fd ff ff       	call   8036b3 <syscall>
  80390a:	83 c4 18             	add    $0x18,%esp
}
  80390d:	c9                   	leave  
  80390e:	c3                   	ret    

0080390f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80390f:	55                   	push   %ebp
  803910:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803912:	8b 55 0c             	mov    0xc(%ebp),%edx
  803915:	8b 45 08             	mov    0x8(%ebp),%eax
  803918:	6a 00                	push   $0x0
  80391a:	6a 00                	push   $0x0
  80391c:	6a 00                	push   $0x0
  80391e:	52                   	push   %edx
  80391f:	50                   	push   %eax
  803920:	6a 18                	push   $0x18
  803922:	e8 8c fd ff ff       	call   8036b3 <syscall>
  803927:	83 c4 18             	add    $0x18,%esp
}
  80392a:	c9                   	leave  
  80392b:	c3                   	ret    

0080392c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80392c:	55                   	push   %ebp
  80392d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80392f:	8b 45 08             	mov    0x8(%ebp),%eax
  803932:	6a 00                	push   $0x0
  803934:	ff 75 14             	pushl  0x14(%ebp)
  803937:	ff 75 10             	pushl  0x10(%ebp)
  80393a:	ff 75 0c             	pushl  0xc(%ebp)
  80393d:	50                   	push   %eax
  80393e:	6a 19                	push   $0x19
  803940:	e8 6e fd ff ff       	call   8036b3 <syscall>
  803945:	83 c4 18             	add    $0x18,%esp
}
  803948:	c9                   	leave  
  803949:	c3                   	ret    

0080394a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80394a:	55                   	push   %ebp
  80394b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80394d:	8b 45 08             	mov    0x8(%ebp),%eax
  803950:	6a 00                	push   $0x0
  803952:	6a 00                	push   $0x0
  803954:	6a 00                	push   $0x0
  803956:	6a 00                	push   $0x0
  803958:	50                   	push   %eax
  803959:	6a 1a                	push   $0x1a
  80395b:	e8 53 fd ff ff       	call   8036b3 <syscall>
  803960:	83 c4 18             	add    $0x18,%esp
}
  803963:	90                   	nop
  803964:	c9                   	leave  
  803965:	c3                   	ret    

00803966 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803966:	55                   	push   %ebp
  803967:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803969:	8b 45 08             	mov    0x8(%ebp),%eax
  80396c:	6a 00                	push   $0x0
  80396e:	6a 00                	push   $0x0
  803970:	6a 00                	push   $0x0
  803972:	6a 00                	push   $0x0
  803974:	50                   	push   %eax
  803975:	6a 1b                	push   $0x1b
  803977:	e8 37 fd ff ff       	call   8036b3 <syscall>
  80397c:	83 c4 18             	add    $0x18,%esp
}
  80397f:	c9                   	leave  
  803980:	c3                   	ret    

00803981 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803981:	55                   	push   %ebp
  803982:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803984:	6a 00                	push   $0x0
  803986:	6a 00                	push   $0x0
  803988:	6a 00                	push   $0x0
  80398a:	6a 00                	push   $0x0
  80398c:	6a 00                	push   $0x0
  80398e:	6a 05                	push   $0x5
  803990:	e8 1e fd ff ff       	call   8036b3 <syscall>
  803995:	83 c4 18             	add    $0x18,%esp
}
  803998:	c9                   	leave  
  803999:	c3                   	ret    

0080399a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80399a:	55                   	push   %ebp
  80399b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80399d:	6a 00                	push   $0x0
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	6a 00                	push   $0x0
  8039a7:	6a 06                	push   $0x6
  8039a9:	e8 05 fd ff ff       	call   8036b3 <syscall>
  8039ae:	83 c4 18             	add    $0x18,%esp
}
  8039b1:	c9                   	leave  
  8039b2:	c3                   	ret    

008039b3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8039b3:	55                   	push   %ebp
  8039b4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8039b6:	6a 00                	push   $0x0
  8039b8:	6a 00                	push   $0x0
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 00                	push   $0x0
  8039be:	6a 00                	push   $0x0
  8039c0:	6a 07                	push   $0x7
  8039c2:	e8 ec fc ff ff       	call   8036b3 <syscall>
  8039c7:	83 c4 18             	add    $0x18,%esp
}
  8039ca:	c9                   	leave  
  8039cb:	c3                   	ret    

008039cc <sys_exit_env>:


void sys_exit_env(void)
{
  8039cc:	55                   	push   %ebp
  8039cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8039cf:	6a 00                	push   $0x0
  8039d1:	6a 00                	push   $0x0
  8039d3:	6a 00                	push   $0x0
  8039d5:	6a 00                	push   $0x0
  8039d7:	6a 00                	push   $0x0
  8039d9:	6a 1c                	push   $0x1c
  8039db:	e8 d3 fc ff ff       	call   8036b3 <syscall>
  8039e0:	83 c4 18             	add    $0x18,%esp
}
  8039e3:	90                   	nop
  8039e4:	c9                   	leave  
  8039e5:	c3                   	ret    

008039e6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8039e6:	55                   	push   %ebp
  8039e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8039e9:	6a 00                	push   $0x0
  8039eb:	6a 00                	push   $0x0
  8039ed:	ff 75 10             	pushl  0x10(%ebp)
  8039f0:	ff 75 0c             	pushl  0xc(%ebp)
  8039f3:	ff 75 08             	pushl  0x8(%ebp)
  8039f6:	6a 13                	push   $0x13
  8039f8:	e8 b6 fc ff ff       	call   8036b3 <syscall>
  8039fd:	83 c4 18             	add    $0x18,%esp
	return ;
  803a00:	90                   	nop
}
  803a01:	c9                   	leave  
  803a02:	c3                   	ret    

00803a03 <sys_rcr2>:
uint32 sys_rcr2()
{
  803a03:	55                   	push   %ebp
  803a04:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803a06:	6a 00                	push   $0x0
  803a08:	6a 00                	push   $0x0
  803a0a:	6a 00                	push   $0x0
  803a0c:	6a 00                	push   $0x0
  803a0e:	6a 00                	push   $0x0
  803a10:	6a 1e                	push   $0x1e
  803a12:	e8 9c fc ff ff       	call   8036b3 <syscall>
  803a17:	83 c4 18             	add    $0x18,%esp
}
  803a1a:	c9                   	leave  
  803a1b:	c3                   	ret    

00803a1c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803a1c:	55                   	push   %ebp
  803a1d:	89 e5                	mov    %esp,%ebp
  803a1f:	83 ec 04             	sub    $0x4,%esp
  803a22:	8b 45 08             	mov    0x8(%ebp),%eax
  803a25:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803a28:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803a2c:	6a 00                	push   $0x0
  803a2e:	6a 00                	push   $0x0
  803a30:	6a 00                	push   $0x0
  803a32:	6a 00                	push   $0x0
  803a34:	50                   	push   %eax
  803a35:	6a 1f                	push   $0x1f
  803a37:	e8 77 fc ff ff       	call   8036b3 <syscall>
  803a3c:	83 c4 18             	add    $0x18,%esp
	return ;
  803a3f:	90                   	nop
}
  803a40:	c9                   	leave  
  803a41:	c3                   	ret    

00803a42 <rsttst>:
void rsttst()
{
  803a42:	55                   	push   %ebp
  803a43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803a45:	6a 00                	push   $0x0
  803a47:	6a 00                	push   $0x0
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	6a 21                	push   $0x21
  803a51:	e8 5d fc ff ff       	call   8036b3 <syscall>
  803a56:	83 c4 18             	add    $0x18,%esp
	return ;
  803a59:	90                   	nop
}
  803a5a:	c9                   	leave  
  803a5b:	c3                   	ret    

00803a5c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803a5c:	55                   	push   %ebp
  803a5d:	89 e5                	mov    %esp,%ebp
  803a5f:	83 ec 04             	sub    $0x4,%esp
  803a62:	8b 45 14             	mov    0x14(%ebp),%eax
  803a65:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803a68:	8b 55 18             	mov    0x18(%ebp),%edx
  803a6b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a6f:	52                   	push   %edx
  803a70:	50                   	push   %eax
  803a71:	ff 75 10             	pushl  0x10(%ebp)
  803a74:	ff 75 0c             	pushl  0xc(%ebp)
  803a77:	ff 75 08             	pushl  0x8(%ebp)
  803a7a:	6a 20                	push   $0x20
  803a7c:	e8 32 fc ff ff       	call   8036b3 <syscall>
  803a81:	83 c4 18             	add    $0x18,%esp
	return ;
  803a84:	90                   	nop
}
  803a85:	c9                   	leave  
  803a86:	c3                   	ret    

00803a87 <chktst>:
void chktst(uint32 n)
{
  803a87:	55                   	push   %ebp
  803a88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803a8a:	6a 00                	push   $0x0
  803a8c:	6a 00                	push   $0x0
  803a8e:	6a 00                	push   $0x0
  803a90:	6a 00                	push   $0x0
  803a92:	ff 75 08             	pushl  0x8(%ebp)
  803a95:	6a 22                	push   $0x22
  803a97:	e8 17 fc ff ff       	call   8036b3 <syscall>
  803a9c:	83 c4 18             	add    $0x18,%esp
	return ;
  803a9f:	90                   	nop
}
  803aa0:	c9                   	leave  
  803aa1:	c3                   	ret    

00803aa2 <inctst>:

void inctst()
{
  803aa2:	55                   	push   %ebp
  803aa3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803aa5:	6a 00                	push   $0x0
  803aa7:	6a 00                	push   $0x0
  803aa9:	6a 00                	push   $0x0
  803aab:	6a 00                	push   $0x0
  803aad:	6a 00                	push   $0x0
  803aaf:	6a 23                	push   $0x23
  803ab1:	e8 fd fb ff ff       	call   8036b3 <syscall>
  803ab6:	83 c4 18             	add    $0x18,%esp
	return ;
  803ab9:	90                   	nop
}
  803aba:	c9                   	leave  
  803abb:	c3                   	ret    

00803abc <gettst>:
uint32 gettst()
{
  803abc:	55                   	push   %ebp
  803abd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803abf:	6a 00                	push   $0x0
  803ac1:	6a 00                	push   $0x0
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	6a 00                	push   $0x0
  803ac9:	6a 24                	push   $0x24
  803acb:	e8 e3 fb ff ff       	call   8036b3 <syscall>
  803ad0:	83 c4 18             	add    $0x18,%esp
}
  803ad3:	c9                   	leave  
  803ad4:	c3                   	ret    

00803ad5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803ad5:	55                   	push   %ebp
  803ad6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803ad8:	6a 00                	push   $0x0
  803ada:	6a 00                	push   $0x0
  803adc:	6a 00                	push   $0x0
  803ade:	6a 00                	push   $0x0
  803ae0:	6a 00                	push   $0x0
  803ae2:	6a 25                	push   $0x25
  803ae4:	e8 ca fb ff ff       	call   8036b3 <syscall>
  803ae9:	83 c4 18             	add    $0x18,%esp
  803aec:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803af1:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803af6:	c9                   	leave  
  803af7:	c3                   	ret    

00803af8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803af8:	55                   	push   %ebp
  803af9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803afb:	8b 45 08             	mov    0x8(%ebp),%eax
  803afe:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803b03:	6a 00                	push   $0x0
  803b05:	6a 00                	push   $0x0
  803b07:	6a 00                	push   $0x0
  803b09:	6a 00                	push   $0x0
  803b0b:	ff 75 08             	pushl  0x8(%ebp)
  803b0e:	6a 26                	push   $0x26
  803b10:	e8 9e fb ff ff       	call   8036b3 <syscall>
  803b15:	83 c4 18             	add    $0x18,%esp
	return ;
  803b18:	90                   	nop
}
  803b19:	c9                   	leave  
  803b1a:	c3                   	ret    

00803b1b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803b1b:	55                   	push   %ebp
  803b1c:	89 e5                	mov    %esp,%ebp
  803b1e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803b1f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803b22:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803b25:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b28:	8b 45 08             	mov    0x8(%ebp),%eax
  803b2b:	6a 00                	push   $0x0
  803b2d:	53                   	push   %ebx
  803b2e:	51                   	push   %ecx
  803b2f:	52                   	push   %edx
  803b30:	50                   	push   %eax
  803b31:	6a 27                	push   $0x27
  803b33:	e8 7b fb ff ff       	call   8036b3 <syscall>
  803b38:	83 c4 18             	add    $0x18,%esp
}
  803b3b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803b3e:	c9                   	leave  
  803b3f:	c3                   	ret    

00803b40 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803b40:	55                   	push   %ebp
  803b41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803b43:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b46:	8b 45 08             	mov    0x8(%ebp),%eax
  803b49:	6a 00                	push   $0x0
  803b4b:	6a 00                	push   $0x0
  803b4d:	6a 00                	push   $0x0
  803b4f:	52                   	push   %edx
  803b50:	50                   	push   %eax
  803b51:	6a 28                	push   $0x28
  803b53:	e8 5b fb ff ff       	call   8036b3 <syscall>
  803b58:	83 c4 18             	add    $0x18,%esp
}
  803b5b:	c9                   	leave  
  803b5c:	c3                   	ret    

00803b5d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803b5d:	55                   	push   %ebp
  803b5e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803b60:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b63:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b66:	8b 45 08             	mov    0x8(%ebp),%eax
  803b69:	6a 00                	push   $0x0
  803b6b:	51                   	push   %ecx
  803b6c:	ff 75 10             	pushl  0x10(%ebp)
  803b6f:	52                   	push   %edx
  803b70:	50                   	push   %eax
  803b71:	6a 29                	push   $0x29
  803b73:	e8 3b fb ff ff       	call   8036b3 <syscall>
  803b78:	83 c4 18             	add    $0x18,%esp
}
  803b7b:	c9                   	leave  
  803b7c:	c3                   	ret    

00803b7d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803b7d:	55                   	push   %ebp
  803b7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803b80:	6a 00                	push   $0x0
  803b82:	6a 00                	push   $0x0
  803b84:	ff 75 10             	pushl  0x10(%ebp)
  803b87:	ff 75 0c             	pushl  0xc(%ebp)
  803b8a:	ff 75 08             	pushl  0x8(%ebp)
  803b8d:	6a 12                	push   $0x12
  803b8f:	e8 1f fb ff ff       	call   8036b3 <syscall>
  803b94:	83 c4 18             	add    $0x18,%esp
	return ;
  803b97:	90                   	nop
}
  803b98:	c9                   	leave  
  803b99:	c3                   	ret    

00803b9a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803b9a:	55                   	push   %ebp
  803b9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803b9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ba0:	8b 45 08             	mov    0x8(%ebp),%eax
  803ba3:	6a 00                	push   $0x0
  803ba5:	6a 00                	push   $0x0
  803ba7:	6a 00                	push   $0x0
  803ba9:	52                   	push   %edx
  803baa:	50                   	push   %eax
  803bab:	6a 2a                	push   $0x2a
  803bad:	e8 01 fb ff ff       	call   8036b3 <syscall>
  803bb2:	83 c4 18             	add    $0x18,%esp
	return;
  803bb5:	90                   	nop
}
  803bb6:	c9                   	leave  
  803bb7:	c3                   	ret    

00803bb8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803bb8:	55                   	push   %ebp
  803bb9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803bbb:	6a 00                	push   $0x0
  803bbd:	6a 00                	push   $0x0
  803bbf:	6a 00                	push   $0x0
  803bc1:	6a 00                	push   $0x0
  803bc3:	6a 00                	push   $0x0
  803bc5:	6a 2b                	push   $0x2b
  803bc7:	e8 e7 fa ff ff       	call   8036b3 <syscall>
  803bcc:	83 c4 18             	add    $0x18,%esp
}
  803bcf:	c9                   	leave  
  803bd0:	c3                   	ret    

00803bd1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803bd1:	55                   	push   %ebp
  803bd2:	89 e5                	mov    %esp,%ebp
  803bd4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803bd7:	83 ec 04             	sub    $0x4,%esp
  803bda:	68 88 5c 80 00       	push   $0x805c88
  803bdf:	68 0a 01 00 00       	push   $0x10a
  803be4:	68 98 5c 80 00       	push   $0x805c98
  803be9:	e8 99 e0 ff ff       	call   801c87 <_panic>

00803bee <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803bee:	55                   	push   %ebp
  803bef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803bf1:	6a 00                	push   $0x0
  803bf3:	6a 00                	push   $0x0
  803bf5:	6a 00                	push   $0x0
  803bf7:	ff 75 0c             	pushl  0xc(%ebp)
  803bfa:	ff 75 08             	pushl  0x8(%ebp)
  803bfd:	6a 33                	push   $0x33
  803bff:	e8 af fa ff ff       	call   8036b3 <syscall>
  803c04:	83 c4 18             	add    $0x18,%esp
	return;
  803c07:	90                   	nop
}
  803c08:	c9                   	leave  
  803c09:	c3                   	ret    

00803c0a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803c0a:	55                   	push   %ebp
  803c0b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803c0d:	6a 00                	push   $0x0
  803c0f:	6a 00                	push   $0x0
  803c11:	6a 00                	push   $0x0
  803c13:	ff 75 0c             	pushl  0xc(%ebp)
  803c16:	ff 75 08             	pushl  0x8(%ebp)
  803c19:	6a 34                	push   $0x34
  803c1b:	e8 93 fa ff ff       	call   8036b3 <syscall>
  803c20:	83 c4 18             	add    $0x18,%esp
	return ;
  803c23:	90                   	nop
}
  803c24:	c9                   	leave  
  803c25:	c3                   	ret    

00803c26 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803c26:	55                   	push   %ebp
  803c27:	89 e5                	mov    %esp,%ebp
  803c29:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c2c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803c33:	eb 36                	jmp    803c6b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803c35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c38:	c1 e0 04             	shl    $0x4,%eax
  803c3b:	05 60 62 94 00       	add    $0x946260,%eax
  803c40:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c49:	c1 e0 04             	shl    $0x4,%eax
  803c4c:	05 64 62 94 00       	add    $0x946264,%eax
  803c51:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c57:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c5a:	c1 e0 04             	shl    $0x4,%eax
  803c5d:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c62:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c68:	ff 45 fc             	incl   -0x4(%ebp)
  803c6b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803c6f:	7e c4                	jle    803c35 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803c71:	90                   	nop
  803c72:	c9                   	leave  
  803c73:	c3                   	ret    

00803c74 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803c74:	55                   	push   %ebp
  803c75:	89 e5                	mov    %esp,%ebp
  803c77:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803c7a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803c81:	eb 24                	jmp    803ca7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803c83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c86:	c1 e0 04             	shl    $0x4,%eax
  803c89:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c8e:	8b 00                	mov    (%eax),%eax
  803c90:	83 ec 04             	sub    $0x4,%esp
  803c93:	50                   	push   %eax
  803c94:	ff 75 f4             	pushl  -0xc(%ebp)
  803c97:	68 a8 5c 80 00       	push   $0x805ca8
  803c9c:	e8 b4 e2 ff ff       	call   801f55 <cprintf>
  803ca1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803ca4:	ff 45 f4             	incl   -0xc(%ebp)
  803ca7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803cab:	7e d6                	jle    803c83 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803cad:	90                   	nop
  803cae:	c9                   	leave  
  803caf:	c3                   	ret    

00803cb0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803cb0:	55                   	push   %ebp
  803cb1:	89 e5                	mov    %esp,%ebp
  803cb3:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  803cb9:	83 e8 0a             	sub    $0xa,%eax
  803cbc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803cbf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cc2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803cc5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803cc8:	8a 00                	mov    (%eax),%al
  803cca:	0f b6 c0             	movzbl %al,%eax
  803ccd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803cd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cd3:	ba 01 00 00 00       	mov    $0x1,%edx
  803cd8:	88 c1                	mov    %al,%cl
  803cda:	d3 e2                	shl    %cl,%edx
  803cdc:	89 d0                	mov    %edx,%eax

}
  803cde:	c9                   	leave  
  803cdf:	c3                   	ret    

00803ce0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ce0:	55                   	push   %ebp
  803ce1:	89 e5                	mov    %esp,%ebp
  803ce3:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803ce6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803cea:	75 0a                	jne    803cf6 <alloc_block+0x16>
  803cec:	b8 00 00 00 00       	mov    $0x0,%eax
  803cf1:	e9 9e 04 00 00       	jmp    804194 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803cf6:	8b 45 08             	mov    0x8(%ebp),%eax
  803cf9:	83 c0 0a             	add    $0xa,%eax
  803cfc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803cff:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803d06:	eb 1e                	jmp    803d26 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803d08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d0b:	ba 01 00 00 00       	mov    $0x1,%edx
  803d10:	88 c1                	mov    %al,%cl
  803d12:	d3 e2                	shl    %cl,%edx
  803d14:	89 d0                	mov    %edx,%eax
  803d16:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803d19:	72 08                	jb     803d23 <alloc_block+0x43>
			level=i;
  803d1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d1e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803d21:	eb 09                	jmp    803d2c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803d23:	ff 45 f0             	incl   -0x10(%ebp)
  803d26:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803d2a:	7e dc                	jle    803d08 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803d2c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d36:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803d39:	eb 23                	jmp    803d5e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803d3b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d3e:	c1 e0 04             	shl    $0x4,%eax
  803d41:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d46:	8b 00                	mov    (%eax),%eax
  803d48:	85 c0                	test   %eax,%eax
  803d4a:	74 0f                	je     803d5b <alloc_block+0x7b>
			found = 1;
  803d4c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803d53:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d56:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803d59:	eb 09                	jmp    803d64 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d5b:	ff 45 e4             	incl   -0x1c(%ebp)
  803d5e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803d62:	7e d7                	jle    803d3b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803d64:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803d68:	0f 85 4e 03 00 00    	jne    8040bc <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803d6e:	e8 57 f2 ff ff       	call   802fca <create_buddy_space>
  803d73:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803d76:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803d7a:	75 0a                	jne    803d86 <alloc_block+0xa6>
  803d7c:	b8 00 00 00 00       	mov    $0x0,%eax
  803d81:	e9 0e 04 00 00       	jmp    804194 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803d86:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d89:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803d8c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d8f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803d92:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803d95:	05 00 08 00 00       	add    $0x800,%eax
  803d9a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803d9d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803da0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803da3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803da6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803daa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dad:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803db0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803db3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803db7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dba:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803dbd:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803dc1:	75 14                	jne    803dd7 <alloc_block+0xf7>
  803dc3:	83 ec 04             	sub    $0x4,%esp
  803dc6:	68 b8 5c 80 00       	push   $0x805cb8
  803dcb:	6a 5a                	push   $0x5a
  803dcd:	68 db 5c 80 00       	push   $0x805cdb
  803dd2:	e8 b0 de ff ff       	call   801c87 <_panic>
  803dd7:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803ddd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803de0:	89 50 02             	mov    %edx,0x2(%eax)
  803de3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803de6:	8b 40 02             	mov    0x2(%eax),%eax
  803de9:	85 c0                	test   %eax,%eax
  803deb:	74 0d                	je     803dfa <alloc_block+0x11a>
  803ded:	a1 10 63 94 00       	mov    0x946310,%eax
  803df2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803df5:	89 50 06             	mov    %edx,0x6(%eax)
  803df8:	eb 08                	jmp    803e02 <alloc_block+0x122>
  803dfa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dfd:	a3 14 63 94 00       	mov    %eax,0x946314
  803e02:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e05:	a3 10 63 94 00       	mov    %eax,0x946310
  803e0a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e0d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e14:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803e19:	40                   	inc    %eax
  803e1a:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803e1f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803e23:	75 14                	jne    803e39 <alloc_block+0x159>
  803e25:	83 ec 04             	sub    $0x4,%esp
  803e28:	68 b8 5c 80 00       	push   $0x805cb8
  803e2d:	6a 5b                	push   $0x5b
  803e2f:	68 db 5c 80 00       	push   $0x805cdb
  803e34:	e8 4e de ff ff       	call   801c87 <_panic>
  803e39:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803e3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e42:	89 50 02             	mov    %edx,0x2(%eax)
  803e45:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e48:	8b 40 02             	mov    0x2(%eax),%eax
  803e4b:	85 c0                	test   %eax,%eax
  803e4d:	74 0d                	je     803e5c <alloc_block+0x17c>
  803e4f:	a1 10 63 94 00       	mov    0x946310,%eax
  803e54:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e57:	89 50 06             	mov    %edx,0x6(%eax)
  803e5a:	eb 08                	jmp    803e64 <alloc_block+0x184>
  803e5c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e5f:	a3 14 63 94 00       	mov    %eax,0x946314
  803e64:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e67:	a3 10 63 94 00       	mov    %eax,0x946310
  803e6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e6f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e76:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803e7b:	40                   	inc    %eax
  803e7c:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803e81:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803e88:	e9 2f 02 00 00       	jmp    8040bc <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803e8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e90:	c1 e0 04             	shl    $0x4,%eax
  803e93:	05 60 62 94 00       	add    $0x946260,%eax
  803e98:	8b 00                	mov    (%eax),%eax
  803e9a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803e9d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803ea1:	75 14                	jne    803eb7 <alloc_block+0x1d7>
  803ea3:	83 ec 04             	sub    $0x4,%esp
  803ea6:	68 f3 5c 80 00       	push   $0x805cf3
  803eab:	6a 62                	push   $0x62
  803ead:	68 db 5c 80 00       	push   $0x805cdb
  803eb2:	e8 d0 dd ff ff       	call   801c87 <_panic>
  803eb7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eba:	8b 40 02             	mov    0x2(%eax),%eax
  803ebd:	85 c0                	test   %eax,%eax
  803ebf:	74 11                	je     803ed2 <alloc_block+0x1f2>
  803ec1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ec4:	8b 40 02             	mov    0x2(%eax),%eax
  803ec7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803eca:	8b 52 06             	mov    0x6(%edx),%edx
  803ecd:	89 50 06             	mov    %edx,0x6(%eax)
  803ed0:	eb 14                	jmp    803ee6 <alloc_block+0x206>
  803ed2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed5:	8b 40 06             	mov    0x6(%eax),%eax
  803ed8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803edb:	c1 e2 04             	shl    $0x4,%edx
  803ede:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803ee4:	89 02                	mov    %eax,(%edx)
  803ee6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ee9:	8b 40 06             	mov    0x6(%eax),%eax
  803eec:	85 c0                	test   %eax,%eax
  803eee:	74 11                	je     803f01 <alloc_block+0x221>
  803ef0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ef3:	8b 40 06             	mov    0x6(%eax),%eax
  803ef6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ef9:	8b 52 02             	mov    0x2(%edx),%edx
  803efc:	89 50 02             	mov    %edx,0x2(%eax)
  803eff:	eb 14                	jmp    803f15 <alloc_block+0x235>
  803f01:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f04:	8b 40 02             	mov    0x2(%eax),%eax
  803f07:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803f0a:	c1 e2 04             	shl    $0x4,%edx
  803f0d:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803f13:	89 02                	mov    %eax,(%edx)
  803f15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f18:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f1f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f22:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f2c:	c1 e0 04             	shl    $0x4,%eax
  803f2f:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f34:	8b 00                	mov    (%eax),%eax
  803f36:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f3c:	c1 e0 04             	shl    $0x4,%eax
  803f3f:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f44:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803f46:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f49:	48                   	dec    %eax
  803f4a:	ba 01 00 00 00       	mov    $0x1,%edx
  803f4f:	88 c1                	mov    %al,%cl
  803f51:	d3 e2                	shl    %cl,%edx
  803f53:	89 d0                	mov    %edx,%eax
  803f55:	89 c2                	mov    %eax,%edx
  803f57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f5a:	31 d0                	xor    %edx,%eax
  803f5c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803f5f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f62:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803f65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f68:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f6b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f6e:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803f70:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f73:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803f77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f7a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803f7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f81:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f84:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f87:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803f89:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803f8d:	75 14                	jne    803fa3 <alloc_block+0x2c3>
  803f8f:	83 ec 04             	sub    $0x4,%esp
  803f92:	68 b8 5c 80 00       	push   $0x805cb8
  803f97:	6a 69                	push   $0x69
  803f99:	68 db 5c 80 00       	push   $0x805cdb
  803f9e:	e8 e4 dc ff ff       	call   801c87 <_panic>
  803fa3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fa6:	48                   	dec    %eax
  803fa7:	c1 e0 04             	shl    $0x4,%eax
  803faa:	05 60 62 94 00       	add    $0x946260,%eax
  803faf:	8b 10                	mov    (%eax),%edx
  803fb1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fb4:	89 50 02             	mov    %edx,0x2(%eax)
  803fb7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fba:	8b 40 02             	mov    0x2(%eax),%eax
  803fbd:	85 c0                	test   %eax,%eax
  803fbf:	74 16                	je     803fd7 <alloc_block+0x2f7>
  803fc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc4:	48                   	dec    %eax
  803fc5:	c1 e0 04             	shl    $0x4,%eax
  803fc8:	05 60 62 94 00       	add    $0x946260,%eax
  803fcd:	8b 00                	mov    (%eax),%eax
  803fcf:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803fd2:	89 50 06             	mov    %edx,0x6(%eax)
  803fd5:	eb 12                	jmp    803fe9 <alloc_block+0x309>
  803fd7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fda:	48                   	dec    %eax
  803fdb:	c1 e0 04             	shl    $0x4,%eax
  803fde:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803fe4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fe7:	89 02                	mov    %eax,(%edx)
  803fe9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fec:	48                   	dec    %eax
  803fed:	c1 e0 04             	shl    $0x4,%eax
  803ff0:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803ff6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ff9:	89 02                	mov    %eax,(%edx)
  803ffb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ffe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804005:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804008:	48                   	dec    %eax
  804009:	89 c2                	mov    %eax,%edx
  80400b:	c1 e2 04             	shl    $0x4,%edx
  80400e:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804014:	8b 12                	mov    (%edx),%edx
  804016:	42                   	inc    %edx
  804017:	c1 e0 04             	shl    $0x4,%eax
  80401a:	05 6c 62 94 00       	add    $0x94626c,%eax
  80401f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804021:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804025:	75 14                	jne    80403b <alloc_block+0x35b>
  804027:	83 ec 04             	sub    $0x4,%esp
  80402a:	68 b8 5c 80 00       	push   $0x805cb8
  80402f:	6a 6a                	push   $0x6a
  804031:	68 db 5c 80 00       	push   $0x805cdb
  804036:	e8 4c dc ff ff       	call   801c87 <_panic>
  80403b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80403e:	48                   	dec    %eax
  80403f:	c1 e0 04             	shl    $0x4,%eax
  804042:	05 60 62 94 00       	add    $0x946260,%eax
  804047:	8b 10                	mov    (%eax),%edx
  804049:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80404c:	89 50 02             	mov    %edx,0x2(%eax)
  80404f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804052:	8b 40 02             	mov    0x2(%eax),%eax
  804055:	85 c0                	test   %eax,%eax
  804057:	74 16                	je     80406f <alloc_block+0x38f>
  804059:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80405c:	48                   	dec    %eax
  80405d:	c1 e0 04             	shl    $0x4,%eax
  804060:	05 60 62 94 00       	add    $0x946260,%eax
  804065:	8b 00                	mov    (%eax),%eax
  804067:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80406a:	89 50 06             	mov    %edx,0x6(%eax)
  80406d:	eb 12                	jmp    804081 <alloc_block+0x3a1>
  80406f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804072:	48                   	dec    %eax
  804073:	c1 e0 04             	shl    $0x4,%eax
  804076:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80407c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80407f:	89 02                	mov    %eax,(%edx)
  804081:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804084:	48                   	dec    %eax
  804085:	c1 e0 04             	shl    $0x4,%eax
  804088:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80408e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804091:	89 02                	mov    %eax,(%edx)
  804093:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804096:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80409d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040a0:	48                   	dec    %eax
  8040a1:	89 c2                	mov    %eax,%edx
  8040a3:	c1 e2 04             	shl    $0x4,%edx
  8040a6:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8040ac:	8b 12                	mov    (%edx),%edx
  8040ae:	42                   	inc    %edx
  8040af:	c1 e0 04             	shl    $0x4,%eax
  8040b2:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040b7:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8040b9:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8040bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040bf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8040c2:	0f 87 c5 fd ff ff    	ja     803e8d <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8040c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040cb:	c1 e0 04             	shl    $0x4,%eax
  8040ce:	05 60 62 94 00       	add    $0x946260,%eax
  8040d3:	8b 00                	mov    (%eax),%eax
  8040d5:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8040d8:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8040dc:	75 14                	jne    8040f2 <alloc_block+0x412>
  8040de:	83 ec 04             	sub    $0x4,%esp
  8040e1:	68 f3 5c 80 00       	push   $0x805cf3
  8040e6:	6a 6e                	push   $0x6e
  8040e8:	68 db 5c 80 00       	push   $0x805cdb
  8040ed:	e8 95 db ff ff       	call   801c87 <_panic>
  8040f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040f5:	8b 40 02             	mov    0x2(%eax),%eax
  8040f8:	85 c0                	test   %eax,%eax
  8040fa:	74 11                	je     80410d <alloc_block+0x42d>
  8040fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040ff:	8b 40 02             	mov    0x2(%eax),%eax
  804102:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804105:	8b 52 06             	mov    0x6(%edx),%edx
  804108:	89 50 06             	mov    %edx,0x6(%eax)
  80410b:	eb 14                	jmp    804121 <alloc_block+0x441>
  80410d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804110:	8b 40 06             	mov    0x6(%eax),%eax
  804113:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804116:	c1 e2 04             	shl    $0x4,%edx
  804119:	81 c2 64 62 94 00    	add    $0x946264,%edx
  80411f:	89 02                	mov    %eax,(%edx)
  804121:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804124:	8b 40 06             	mov    0x6(%eax),%eax
  804127:	85 c0                	test   %eax,%eax
  804129:	74 11                	je     80413c <alloc_block+0x45c>
  80412b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80412e:	8b 40 06             	mov    0x6(%eax),%eax
  804131:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804134:	8b 52 02             	mov    0x2(%edx),%edx
  804137:	89 50 02             	mov    %edx,0x2(%eax)
  80413a:	eb 14                	jmp    804150 <alloc_block+0x470>
  80413c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80413f:	8b 40 02             	mov    0x2(%eax),%eax
  804142:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804145:	c1 e2 04             	shl    $0x4,%edx
  804148:	81 c2 60 62 94 00    	add    $0x946260,%edx
  80414e:	89 02                	mov    %eax,(%edx)
  804150:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804153:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80415a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80415d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804164:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804167:	c1 e0 04             	shl    $0x4,%eax
  80416a:	05 6c 62 94 00       	add    $0x94626c,%eax
  80416f:	8b 00                	mov    (%eax),%eax
  804171:	8d 50 ff             	lea    -0x1(%eax),%edx
  804174:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804177:	c1 e0 04             	shl    $0x4,%eax
  80417a:	05 6c 62 94 00       	add    $0x94626c,%eax
  80417f:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804181:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804184:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804188:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80418b:	83 c0 0a             	add    $0xa,%eax
  80418e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804191:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804194:	c9                   	leave  
  804195:	c3                   	ret    

00804196 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804196:	55                   	push   %ebp
  804197:	89 e5                	mov    %esp,%ebp
  804199:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80419c:	8b 45 08             	mov    0x8(%ebp),%eax
  80419f:	83 e8 0a             	sub    $0xa,%eax
  8041a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8041a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8041ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ae:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8041b2:	e9 1a 01 00 00       	jmp    8042d1 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8041b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041ba:	83 c0 0a             	add    $0xa,%eax
  8041bd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8041c0:	ff 75 ec             	pushl  -0x14(%ebp)
  8041c3:	e8 e8 fa ff ff       	call   803cb0 <get_block_size>
  8041c8:	83 c4 04             	add    $0x4,%esp
  8041cb:	33 45 f4             	xor    -0xc(%ebp),%eax
  8041ce:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8041d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8041d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041da:	8a 40 01             	mov    0x1(%eax),%al
  8041dd:	3c 01                	cmp    $0x1,%al
  8041df:	0f 85 f9 00 00 00    	jne    8042de <free_block+0x148>
  8041e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041e8:	8a 10                	mov    (%eax),%dl
  8041ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ed:	8a 00                	mov    (%eax),%al
  8041ef:	38 c2                	cmp    %al,%dl
  8041f1:	0f 85 e7 00 00 00    	jne    8042de <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8041f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041fa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8041fd:	73 06                	jae    804205 <free_block+0x6f>
  8041ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804202:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804205:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804209:	75 17                	jne    804222 <free_block+0x8c>
  80420b:	83 ec 04             	sub    $0x4,%esp
  80420e:	68 f3 5c 80 00       	push   $0x805cf3
  804213:	68 83 00 00 00       	push   $0x83
  804218:	68 db 5c 80 00       	push   $0x805cdb
  80421d:	e8 65 da ff ff       	call   801c87 <_panic>
  804222:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804225:	8b 40 02             	mov    0x2(%eax),%eax
  804228:	85 c0                	test   %eax,%eax
  80422a:	74 11                	je     80423d <free_block+0xa7>
  80422c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80422f:	8b 40 02             	mov    0x2(%eax),%eax
  804232:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804235:	8b 52 06             	mov    0x6(%edx),%edx
  804238:	89 50 06             	mov    %edx,0x6(%eax)
  80423b:	eb 19                	jmp    804256 <free_block+0xc0>
  80423d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804240:	8a 00                	mov    (%eax),%al
  804242:	0f b6 d0             	movzbl %al,%edx
  804245:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804248:	8b 40 06             	mov    0x6(%eax),%eax
  80424b:	c1 e2 04             	shl    $0x4,%edx
  80424e:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804254:	89 02                	mov    %eax,(%edx)
  804256:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804259:	8b 40 06             	mov    0x6(%eax),%eax
  80425c:	85 c0                	test   %eax,%eax
  80425e:	74 11                	je     804271 <free_block+0xdb>
  804260:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804263:	8b 40 06             	mov    0x6(%eax),%eax
  804266:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804269:	8b 52 02             	mov    0x2(%edx),%edx
  80426c:	89 50 02             	mov    %edx,0x2(%eax)
  80426f:	eb 19                	jmp    80428a <free_block+0xf4>
  804271:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804274:	8a 00                	mov    (%eax),%al
  804276:	0f b6 d0             	movzbl %al,%edx
  804279:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80427c:	8b 40 02             	mov    0x2(%eax),%eax
  80427f:	c1 e2 04             	shl    $0x4,%edx
  804282:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804288:	89 02                	mov    %eax,(%edx)
  80428a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80428d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804294:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804297:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80429e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042a1:	8a 00                	mov    (%eax),%al
  8042a3:	0f b6 c0             	movzbl %al,%eax
  8042a6:	89 c2                	mov    %eax,%edx
  8042a8:	c1 e2 04             	shl    $0x4,%edx
  8042ab:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8042b1:	8b 12                	mov    (%edx),%edx
  8042b3:	4a                   	dec    %edx
  8042b4:	c1 e0 04             	shl    $0x4,%eax
  8042b7:	05 6c 62 94 00       	add    $0x94626c,%eax
  8042bc:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8042be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8042c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042c7:	8a 00                	mov    (%eax),%al
  8042c9:	8d 50 01             	lea    0x1(%eax),%edx
  8042cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042cf:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8042d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d4:	8a 00                	mov    (%eax),%al
  8042d6:	3c 0b                	cmp    $0xb,%al
  8042d8:	0f 86 d9 fe ff ff    	jbe    8041b7 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8042de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042e1:	8a 00                	mov    (%eax),%al
  8042e3:	3c 0b                	cmp    $0xb,%al
  8042e5:	76 1c                	jbe    804303 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8042e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042ea:	83 c0 0a             	add    $0xa,%eax
  8042ed:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8042f0:	83 ec 0c             	sub    $0xc,%esp
  8042f3:	ff 75 e0             	pushl  -0x20(%ebp)
  8042f6:	e8 19 ed ff ff       	call   803014 <delete_buddy_space>
  8042fb:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8042fe:	e9 af 00 00 00       	jmp    8043b2 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804303:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804307:	75 17                	jne    804320 <free_block+0x18a>
  804309:	83 ec 04             	sub    $0x4,%esp
  80430c:	68 b8 5c 80 00       	push   $0x805cb8
  804311:	68 8d 00 00 00       	push   $0x8d
  804316:	68 db 5c 80 00       	push   $0x805cdb
  80431b:	e8 67 d9 ff ff       	call   801c87 <_panic>
  804320:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804323:	8a 00                	mov    (%eax),%al
  804325:	0f b6 c0             	movzbl %al,%eax
  804328:	c1 e0 04             	shl    $0x4,%eax
  80432b:	05 60 62 94 00       	add    $0x946260,%eax
  804330:	8b 10                	mov    (%eax),%edx
  804332:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804335:	89 50 02             	mov    %edx,0x2(%eax)
  804338:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80433b:	8b 40 02             	mov    0x2(%eax),%eax
  80433e:	85 c0                	test   %eax,%eax
  804340:	74 1a                	je     80435c <free_block+0x1c6>
  804342:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804345:	8a 00                	mov    (%eax),%al
  804347:	0f b6 c0             	movzbl %al,%eax
  80434a:	c1 e0 04             	shl    $0x4,%eax
  80434d:	05 60 62 94 00       	add    $0x946260,%eax
  804352:	8b 00                	mov    (%eax),%eax
  804354:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804357:	89 50 06             	mov    %edx,0x6(%eax)
  80435a:	eb 16                	jmp    804372 <free_block+0x1dc>
  80435c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80435f:	8a 00                	mov    (%eax),%al
  804361:	0f b6 c0             	movzbl %al,%eax
  804364:	c1 e0 04             	shl    $0x4,%eax
  804367:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80436d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804370:	89 02                	mov    %eax,(%edx)
  804372:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804375:	8a 00                	mov    (%eax),%al
  804377:	0f b6 c0             	movzbl %al,%eax
  80437a:	c1 e0 04             	shl    $0x4,%eax
  80437d:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804383:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804386:	89 02                	mov    %eax,(%edx)
  804388:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80438b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804392:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804395:	8a 00                	mov    (%eax),%al
  804397:	0f b6 c0             	movzbl %al,%eax
  80439a:	89 c2                	mov    %eax,%edx
  80439c:	c1 e2 04             	shl    $0x4,%edx
  80439f:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8043a5:	8b 12                	mov    (%edx),%edx
  8043a7:	42                   	inc    %edx
  8043a8:	c1 e0 04             	shl    $0x4,%eax
  8043ab:	05 6c 62 94 00       	add    $0x94626c,%eax
  8043b0:	89 10                	mov    %edx,(%eax)
}
  8043b2:	90                   	nop
  8043b3:	c9                   	leave  
  8043b4:	c3                   	ret    

008043b5 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8043b5:	55                   	push   %ebp
  8043b6:	89 e5                	mov    %esp,%ebp
  8043b8:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8043bb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8043bf:	75 13                	jne    8043d4 <realloc_block+0x1f>
  8043c1:	83 ec 0c             	sub    $0xc,%esp
  8043c4:	ff 75 0c             	pushl  0xc(%ebp)
  8043c7:	e8 14 f9 ff ff       	call   803ce0 <alloc_block>
  8043cc:	83 c4 10             	add    $0x10,%esp
  8043cf:	e9 a7 03 00 00       	jmp    80477b <realloc_block+0x3c6>
	if(newSize==0){
  8043d4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8043d8:	75 18                	jne    8043f2 <realloc_block+0x3d>
		free_block(va);
  8043da:	83 ec 0c             	sub    $0xc,%esp
  8043dd:	ff 75 08             	pushl  0x8(%ebp)
  8043e0:	e8 b1 fd ff ff       	call   804196 <free_block>
  8043e5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8043e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8043ed:	e9 89 03 00 00       	jmp    80477b <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8043f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8043f5:	83 e8 0a             	sub    $0xa,%eax
  8043f8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8043fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043fe:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  804401:	8b 45 0c             	mov    0xc(%ebp),%eax
  804404:	83 c0 0a             	add    $0xa,%eax
  804407:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80440a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  804411:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  804418:	eb 1e                	jmp    804438 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80441a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80441d:	ba 01 00 00 00       	mov    $0x1,%edx
  804422:	88 c1                	mov    %al,%cl
  804424:	d3 e2                	shl    %cl,%edx
  804426:	89 d0                	mov    %edx,%eax
  804428:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80442b:	72 08                	jb     804435 <realloc_block+0x80>
			needed_level=i;
  80442d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804430:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  804433:	eb 09                	jmp    80443e <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  804435:	ff 45 f0             	incl   -0x10(%ebp)
  804438:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80443c:	7e dc                	jle    80441a <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80443e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  804442:	75 0a                	jne    80444e <realloc_block+0x99>
  804444:	b8 00 00 00 00       	mov    $0x0,%eax
  804449:	e9 2d 03 00 00       	jmp    80477b <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80444e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804451:	8a 00                	mov    (%eax),%al
  804453:	0f b6 c0             	movzbl %al,%eax
  804456:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804459:	0f 8c 0b 01 00 00    	jl     80456a <realloc_block+0x1b5>
		while(cur->level>needed_level){
  80445f:	e9 ed 00 00 00       	jmp    804551 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  804464:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804467:	8a 00                	mov    (%eax),%al
  804469:	0f b6 c0             	movzbl %al,%eax
  80446c:	48                   	dec    %eax
  80446d:	ba 01 00 00 00       	mov    $0x1,%edx
  804472:	88 c1                	mov    %al,%cl
  804474:	d3 e2                	shl    %cl,%edx
  804476:	89 d0                	mov    %edx,%eax
  804478:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80447b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80447e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804481:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  804484:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804487:	8a 00                	mov    (%eax),%al
  804489:	8d 50 ff             	lea    -0x1(%eax),%edx
  80448c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80448f:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  804491:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804494:	8a 10                	mov    (%eax),%dl
  804496:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804499:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80449b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80449e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8044a2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8044a6:	75 17                	jne    8044bf <realloc_block+0x10a>
  8044a8:	83 ec 04             	sub    $0x4,%esp
  8044ab:	68 b8 5c 80 00       	push   $0x805cb8
  8044b0:	68 b4 00 00 00       	push   $0xb4
  8044b5:	68 db 5c 80 00       	push   $0x805cdb
  8044ba:	e8 c8 d7 ff ff       	call   801c87 <_panic>
  8044bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8044c2:	8a 00                	mov    (%eax),%al
  8044c4:	0f b6 c0             	movzbl %al,%eax
  8044c7:	c1 e0 04             	shl    $0x4,%eax
  8044ca:	05 60 62 94 00       	add    $0x946260,%eax
  8044cf:	8b 10                	mov    (%eax),%edx
  8044d1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8044d4:	89 50 02             	mov    %edx,0x2(%eax)
  8044d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8044da:	8b 40 02             	mov    0x2(%eax),%eax
  8044dd:	85 c0                	test   %eax,%eax
  8044df:	74 1a                	je     8044fb <realloc_block+0x146>
  8044e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8044e4:	8a 00                	mov    (%eax),%al
  8044e6:	0f b6 c0             	movzbl %al,%eax
  8044e9:	c1 e0 04             	shl    $0x4,%eax
  8044ec:	05 60 62 94 00       	add    $0x946260,%eax
  8044f1:	8b 00                	mov    (%eax),%eax
  8044f3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8044f6:	89 50 06             	mov    %edx,0x6(%eax)
  8044f9:	eb 16                	jmp    804511 <realloc_block+0x15c>
  8044fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8044fe:	8a 00                	mov    (%eax),%al
  804500:	0f b6 c0             	movzbl %al,%eax
  804503:	c1 e0 04             	shl    $0x4,%eax
  804506:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80450c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80450f:	89 02                	mov    %eax,(%edx)
  804511:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804514:	8a 00                	mov    (%eax),%al
  804516:	0f b6 c0             	movzbl %al,%eax
  804519:	c1 e0 04             	shl    $0x4,%eax
  80451c:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804522:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804525:	89 02                	mov    %eax,(%edx)
  804527:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80452a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804531:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804534:	8a 00                	mov    (%eax),%al
  804536:	0f b6 c0             	movzbl %al,%eax
  804539:	89 c2                	mov    %eax,%edx
  80453b:	c1 e2 04             	shl    $0x4,%edx
  80453e:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804544:	8b 12                	mov    (%edx),%edx
  804546:	42                   	inc    %edx
  804547:	c1 e0 04             	shl    $0x4,%eax
  80454a:	05 6c 62 94 00       	add    $0x94626c,%eax
  80454f:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  804551:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804554:	8a 00                	mov    (%eax),%al
  804556:	0f b6 c0             	movzbl %al,%eax
  804559:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80455c:	0f 8f 02 ff ff ff    	jg     804464 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  804562:	8b 45 08             	mov    0x8(%ebp),%eax
  804565:	e9 11 02 00 00       	jmp    80477b <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80456a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80456d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  804570:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804573:	8a 00                	mov    (%eax),%al
  804575:	0f b6 c0             	movzbl %al,%eax
  804578:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80457b:	eb 42                	jmp    8045bf <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80457d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804580:	ba 01 00 00 00       	mov    $0x1,%edx
  804585:	88 c1                	mov    %al,%cl
  804587:	d3 e2                	shl    %cl,%edx
  804589:	89 d0                	mov    %edx,%eax
  80458b:	33 45 ec             	xor    -0x14(%ebp),%eax
  80458e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804591:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804594:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804597:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80459a:	8a 40 01             	mov    0x1(%eax),%al
  80459d:	3c 01                	cmp    $0x1,%al
  80459f:	75 26                	jne    8045c7 <realloc_block+0x212>
  8045a1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8045a4:	8a 00                	mov    (%eax),%al
  8045a6:	0f b6 c0             	movzbl %al,%eax
  8045a9:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8045ac:	75 19                	jne    8045c7 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8045ae:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8045b1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8045b4:	73 06                	jae    8045bc <realloc_block+0x207>
  8045b6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8045b9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8045bc:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8045bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8045c2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8045c5:	7c b6                	jl     80457d <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8045c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8045ca:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8045cd:	0f 85 56 01 00 00    	jne    804729 <realloc_block+0x374>
		check_address=address;
  8045d3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045d6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8045d9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8045dc:	8a 00                	mov    (%eax),%al
  8045de:	0f b6 c0             	movzbl %al,%eax
  8045e1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8045e4:	e9 e4 00 00 00       	jmp    8046cd <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8045e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8045ec:	ba 01 00 00 00       	mov    $0x1,%edx
  8045f1:	88 c1                	mov    %al,%cl
  8045f3:	d3 e2                	shl    %cl,%edx
  8045f5:	89 d0                	mov    %edx,%eax
  8045f7:	33 45 ec             	xor    -0x14(%ebp),%eax
  8045fa:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8045fd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804600:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804603:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804607:	75 17                	jne    804620 <realloc_block+0x26b>
  804609:	83 ec 04             	sub    $0x4,%esp
  80460c:	68 f3 5c 80 00       	push   $0x805cf3
  804611:	68 ca 00 00 00       	push   $0xca
  804616:	68 db 5c 80 00       	push   $0x805cdb
  80461b:	e8 67 d6 ff ff       	call   801c87 <_panic>
  804620:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804623:	8b 40 02             	mov    0x2(%eax),%eax
  804626:	85 c0                	test   %eax,%eax
  804628:	74 11                	je     80463b <realloc_block+0x286>
  80462a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80462d:	8b 40 02             	mov    0x2(%eax),%eax
  804630:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804633:	8b 52 06             	mov    0x6(%edx),%edx
  804636:	89 50 06             	mov    %edx,0x6(%eax)
  804639:	eb 19                	jmp    804654 <realloc_block+0x29f>
  80463b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80463e:	8a 00                	mov    (%eax),%al
  804640:	0f b6 d0             	movzbl %al,%edx
  804643:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804646:	8b 40 06             	mov    0x6(%eax),%eax
  804649:	c1 e2 04             	shl    $0x4,%edx
  80464c:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804652:	89 02                	mov    %eax,(%edx)
  804654:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804657:	8b 40 06             	mov    0x6(%eax),%eax
  80465a:	85 c0                	test   %eax,%eax
  80465c:	74 11                	je     80466f <realloc_block+0x2ba>
  80465e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804661:	8b 40 06             	mov    0x6(%eax),%eax
  804664:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804667:	8b 52 02             	mov    0x2(%edx),%edx
  80466a:	89 50 02             	mov    %edx,0x2(%eax)
  80466d:	eb 19                	jmp    804688 <realloc_block+0x2d3>
  80466f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804672:	8a 00                	mov    (%eax),%al
  804674:	0f b6 d0             	movzbl %al,%edx
  804677:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80467a:	8b 40 02             	mov    0x2(%eax),%eax
  80467d:	c1 e2 04             	shl    $0x4,%edx
  804680:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804686:	89 02                	mov    %eax,(%edx)
  804688:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80468b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804692:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804695:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80469c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80469f:	8a 00                	mov    (%eax),%al
  8046a1:	0f b6 c0             	movzbl %al,%eax
  8046a4:	89 c2                	mov    %eax,%edx
  8046a6:	c1 e2 04             	shl    $0x4,%edx
  8046a9:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8046af:	8b 12                	mov    (%edx),%edx
  8046b1:	4a                   	dec    %edx
  8046b2:	c1 e0 04             	shl    $0x4,%eax
  8046b5:	05 6c 62 94 00       	add    $0x94626c,%eax
  8046ba:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8046bc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8046bf:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8046c2:	73 06                	jae    8046ca <realloc_block+0x315>
  8046c4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8046c7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8046ca:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8046cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8046d0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8046d3:	0f 8c 10 ff ff ff    	jl     8045e9 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8046d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8046dc:	83 c0 0a             	add    $0xa,%eax
  8046df:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8046e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8046e5:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8046e8:	74 23                	je     80470d <realloc_block+0x358>
  8046ea:	83 ec 0c             	sub    $0xc,%esp
  8046ed:	ff 75 08             	pushl  0x8(%ebp)
  8046f0:	e8 bb f5 ff ff       	call   803cb0 <get_block_size>
  8046f5:	83 c4 10             	add    $0x10,%esp
  8046f8:	83 e8 0a             	sub    $0xa,%eax
  8046fb:	83 ec 04             	sub    $0x4,%esp
  8046fe:	50                   	push   %eax
  8046ff:	ff 75 08             	pushl  0x8(%ebp)
  804702:	ff 75 c0             	pushl  -0x40(%ebp)
  804705:	e8 2d e2 ff ff       	call   802937 <memmove>
  80470a:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80470d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804710:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  804713:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804716:	88 c2                	mov    %al,%dl
  804718:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80471b:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80471d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804720:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  804724:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804727:	eb 52                	jmp    80477b <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  804729:	83 ec 0c             	sub    $0xc,%esp
  80472c:	ff 75 0c             	pushl  0xc(%ebp)
  80472f:	e8 ac f5 ff ff       	call   803ce0 <alloc_block>
  804734:	83 c4 10             	add    $0x10,%esp
  804737:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80473a:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80473e:	74 36                	je     804776 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804740:	83 ec 0c             	sub    $0xc,%esp
  804743:	ff 75 08             	pushl  0x8(%ebp)
  804746:	e8 65 f5 ff ff       	call   803cb0 <get_block_size>
  80474b:	83 c4 10             	add    $0x10,%esp
  80474e:	83 e8 0a             	sub    $0xa,%eax
  804751:	83 ec 04             	sub    $0x4,%esp
  804754:	50                   	push   %eax
  804755:	ff 75 08             	pushl  0x8(%ebp)
  804758:	ff 75 b8             	pushl  -0x48(%ebp)
  80475b:	e8 5f e1 ff ff       	call   8028bf <memcpy>
  804760:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804763:	83 ec 0c             	sub    $0xc,%esp
  804766:	ff 75 08             	pushl  0x8(%ebp)
  804769:	e8 28 fa ff ff       	call   804196 <free_block>
  80476e:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804771:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804774:	eb 05                	jmp    80477b <realloc_block+0x3c6>
	}
	return NULL;
  804776:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80477b:	c9                   	leave  
  80477c:	c3                   	ret    
  80477d:	66 90                	xchg   %ax,%ax
  80477f:	90                   	nop

00804780 <__udivdi3>:
  804780:	55                   	push   %ebp
  804781:	57                   	push   %edi
  804782:	56                   	push   %esi
  804783:	53                   	push   %ebx
  804784:	83 ec 1c             	sub    $0x1c,%esp
  804787:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80478b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80478f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804793:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804797:	89 ca                	mov    %ecx,%edx
  804799:	89 f8                	mov    %edi,%eax
  80479b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80479f:	85 f6                	test   %esi,%esi
  8047a1:	75 2d                	jne    8047d0 <__udivdi3+0x50>
  8047a3:	39 cf                	cmp    %ecx,%edi
  8047a5:	77 65                	ja     80480c <__udivdi3+0x8c>
  8047a7:	89 fd                	mov    %edi,%ebp
  8047a9:	85 ff                	test   %edi,%edi
  8047ab:	75 0b                	jne    8047b8 <__udivdi3+0x38>
  8047ad:	b8 01 00 00 00       	mov    $0x1,%eax
  8047b2:	31 d2                	xor    %edx,%edx
  8047b4:	f7 f7                	div    %edi
  8047b6:	89 c5                	mov    %eax,%ebp
  8047b8:	31 d2                	xor    %edx,%edx
  8047ba:	89 c8                	mov    %ecx,%eax
  8047bc:	f7 f5                	div    %ebp
  8047be:	89 c1                	mov    %eax,%ecx
  8047c0:	89 d8                	mov    %ebx,%eax
  8047c2:	f7 f5                	div    %ebp
  8047c4:	89 cf                	mov    %ecx,%edi
  8047c6:	89 fa                	mov    %edi,%edx
  8047c8:	83 c4 1c             	add    $0x1c,%esp
  8047cb:	5b                   	pop    %ebx
  8047cc:	5e                   	pop    %esi
  8047cd:	5f                   	pop    %edi
  8047ce:	5d                   	pop    %ebp
  8047cf:	c3                   	ret    
  8047d0:	39 ce                	cmp    %ecx,%esi
  8047d2:	77 28                	ja     8047fc <__udivdi3+0x7c>
  8047d4:	0f bd fe             	bsr    %esi,%edi
  8047d7:	83 f7 1f             	xor    $0x1f,%edi
  8047da:	75 40                	jne    80481c <__udivdi3+0x9c>
  8047dc:	39 ce                	cmp    %ecx,%esi
  8047de:	72 0a                	jb     8047ea <__udivdi3+0x6a>
  8047e0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8047e4:	0f 87 9e 00 00 00    	ja     804888 <__udivdi3+0x108>
  8047ea:	b8 01 00 00 00       	mov    $0x1,%eax
  8047ef:	89 fa                	mov    %edi,%edx
  8047f1:	83 c4 1c             	add    $0x1c,%esp
  8047f4:	5b                   	pop    %ebx
  8047f5:	5e                   	pop    %esi
  8047f6:	5f                   	pop    %edi
  8047f7:	5d                   	pop    %ebp
  8047f8:	c3                   	ret    
  8047f9:	8d 76 00             	lea    0x0(%esi),%esi
  8047fc:	31 ff                	xor    %edi,%edi
  8047fe:	31 c0                	xor    %eax,%eax
  804800:	89 fa                	mov    %edi,%edx
  804802:	83 c4 1c             	add    $0x1c,%esp
  804805:	5b                   	pop    %ebx
  804806:	5e                   	pop    %esi
  804807:	5f                   	pop    %edi
  804808:	5d                   	pop    %ebp
  804809:	c3                   	ret    
  80480a:	66 90                	xchg   %ax,%ax
  80480c:	89 d8                	mov    %ebx,%eax
  80480e:	f7 f7                	div    %edi
  804810:	31 ff                	xor    %edi,%edi
  804812:	89 fa                	mov    %edi,%edx
  804814:	83 c4 1c             	add    $0x1c,%esp
  804817:	5b                   	pop    %ebx
  804818:	5e                   	pop    %esi
  804819:	5f                   	pop    %edi
  80481a:	5d                   	pop    %ebp
  80481b:	c3                   	ret    
  80481c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804821:	89 eb                	mov    %ebp,%ebx
  804823:	29 fb                	sub    %edi,%ebx
  804825:	89 f9                	mov    %edi,%ecx
  804827:	d3 e6                	shl    %cl,%esi
  804829:	89 c5                	mov    %eax,%ebp
  80482b:	88 d9                	mov    %bl,%cl
  80482d:	d3 ed                	shr    %cl,%ebp
  80482f:	89 e9                	mov    %ebp,%ecx
  804831:	09 f1                	or     %esi,%ecx
  804833:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804837:	89 f9                	mov    %edi,%ecx
  804839:	d3 e0                	shl    %cl,%eax
  80483b:	89 c5                	mov    %eax,%ebp
  80483d:	89 d6                	mov    %edx,%esi
  80483f:	88 d9                	mov    %bl,%cl
  804841:	d3 ee                	shr    %cl,%esi
  804843:	89 f9                	mov    %edi,%ecx
  804845:	d3 e2                	shl    %cl,%edx
  804847:	8b 44 24 08          	mov    0x8(%esp),%eax
  80484b:	88 d9                	mov    %bl,%cl
  80484d:	d3 e8                	shr    %cl,%eax
  80484f:	09 c2                	or     %eax,%edx
  804851:	89 d0                	mov    %edx,%eax
  804853:	89 f2                	mov    %esi,%edx
  804855:	f7 74 24 0c          	divl   0xc(%esp)
  804859:	89 d6                	mov    %edx,%esi
  80485b:	89 c3                	mov    %eax,%ebx
  80485d:	f7 e5                	mul    %ebp
  80485f:	39 d6                	cmp    %edx,%esi
  804861:	72 19                	jb     80487c <__udivdi3+0xfc>
  804863:	74 0b                	je     804870 <__udivdi3+0xf0>
  804865:	89 d8                	mov    %ebx,%eax
  804867:	31 ff                	xor    %edi,%edi
  804869:	e9 58 ff ff ff       	jmp    8047c6 <__udivdi3+0x46>
  80486e:	66 90                	xchg   %ax,%ax
  804870:	8b 54 24 08          	mov    0x8(%esp),%edx
  804874:	89 f9                	mov    %edi,%ecx
  804876:	d3 e2                	shl    %cl,%edx
  804878:	39 c2                	cmp    %eax,%edx
  80487a:	73 e9                	jae    804865 <__udivdi3+0xe5>
  80487c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80487f:	31 ff                	xor    %edi,%edi
  804881:	e9 40 ff ff ff       	jmp    8047c6 <__udivdi3+0x46>
  804886:	66 90                	xchg   %ax,%ax
  804888:	31 c0                	xor    %eax,%eax
  80488a:	e9 37 ff ff ff       	jmp    8047c6 <__udivdi3+0x46>
  80488f:	90                   	nop

00804890 <__umoddi3>:
  804890:	55                   	push   %ebp
  804891:	57                   	push   %edi
  804892:	56                   	push   %esi
  804893:	53                   	push   %ebx
  804894:	83 ec 1c             	sub    $0x1c,%esp
  804897:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80489b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80489f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8048a3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8048a7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8048ab:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8048af:	89 f3                	mov    %esi,%ebx
  8048b1:	89 fa                	mov    %edi,%edx
  8048b3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8048b7:	89 34 24             	mov    %esi,(%esp)
  8048ba:	85 c0                	test   %eax,%eax
  8048bc:	75 1a                	jne    8048d8 <__umoddi3+0x48>
  8048be:	39 f7                	cmp    %esi,%edi
  8048c0:	0f 86 a2 00 00 00    	jbe    804968 <__umoddi3+0xd8>
  8048c6:	89 c8                	mov    %ecx,%eax
  8048c8:	89 f2                	mov    %esi,%edx
  8048ca:	f7 f7                	div    %edi
  8048cc:	89 d0                	mov    %edx,%eax
  8048ce:	31 d2                	xor    %edx,%edx
  8048d0:	83 c4 1c             	add    $0x1c,%esp
  8048d3:	5b                   	pop    %ebx
  8048d4:	5e                   	pop    %esi
  8048d5:	5f                   	pop    %edi
  8048d6:	5d                   	pop    %ebp
  8048d7:	c3                   	ret    
  8048d8:	39 f0                	cmp    %esi,%eax
  8048da:	0f 87 ac 00 00 00    	ja     80498c <__umoddi3+0xfc>
  8048e0:	0f bd e8             	bsr    %eax,%ebp
  8048e3:	83 f5 1f             	xor    $0x1f,%ebp
  8048e6:	0f 84 ac 00 00 00    	je     804998 <__umoddi3+0x108>
  8048ec:	bf 20 00 00 00       	mov    $0x20,%edi
  8048f1:	29 ef                	sub    %ebp,%edi
  8048f3:	89 fe                	mov    %edi,%esi
  8048f5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8048f9:	89 e9                	mov    %ebp,%ecx
  8048fb:	d3 e0                	shl    %cl,%eax
  8048fd:	89 d7                	mov    %edx,%edi
  8048ff:	89 f1                	mov    %esi,%ecx
  804901:	d3 ef                	shr    %cl,%edi
  804903:	09 c7                	or     %eax,%edi
  804905:	89 e9                	mov    %ebp,%ecx
  804907:	d3 e2                	shl    %cl,%edx
  804909:	89 14 24             	mov    %edx,(%esp)
  80490c:	89 d8                	mov    %ebx,%eax
  80490e:	d3 e0                	shl    %cl,%eax
  804910:	89 c2                	mov    %eax,%edx
  804912:	8b 44 24 08          	mov    0x8(%esp),%eax
  804916:	d3 e0                	shl    %cl,%eax
  804918:	89 44 24 04          	mov    %eax,0x4(%esp)
  80491c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804920:	89 f1                	mov    %esi,%ecx
  804922:	d3 e8                	shr    %cl,%eax
  804924:	09 d0                	or     %edx,%eax
  804926:	d3 eb                	shr    %cl,%ebx
  804928:	89 da                	mov    %ebx,%edx
  80492a:	f7 f7                	div    %edi
  80492c:	89 d3                	mov    %edx,%ebx
  80492e:	f7 24 24             	mull   (%esp)
  804931:	89 c6                	mov    %eax,%esi
  804933:	89 d1                	mov    %edx,%ecx
  804935:	39 d3                	cmp    %edx,%ebx
  804937:	0f 82 87 00 00 00    	jb     8049c4 <__umoddi3+0x134>
  80493d:	0f 84 91 00 00 00    	je     8049d4 <__umoddi3+0x144>
  804943:	8b 54 24 04          	mov    0x4(%esp),%edx
  804947:	29 f2                	sub    %esi,%edx
  804949:	19 cb                	sbb    %ecx,%ebx
  80494b:	89 d8                	mov    %ebx,%eax
  80494d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804951:	d3 e0                	shl    %cl,%eax
  804953:	89 e9                	mov    %ebp,%ecx
  804955:	d3 ea                	shr    %cl,%edx
  804957:	09 d0                	or     %edx,%eax
  804959:	89 e9                	mov    %ebp,%ecx
  80495b:	d3 eb                	shr    %cl,%ebx
  80495d:	89 da                	mov    %ebx,%edx
  80495f:	83 c4 1c             	add    $0x1c,%esp
  804962:	5b                   	pop    %ebx
  804963:	5e                   	pop    %esi
  804964:	5f                   	pop    %edi
  804965:	5d                   	pop    %ebp
  804966:	c3                   	ret    
  804967:	90                   	nop
  804968:	89 fd                	mov    %edi,%ebp
  80496a:	85 ff                	test   %edi,%edi
  80496c:	75 0b                	jne    804979 <__umoddi3+0xe9>
  80496e:	b8 01 00 00 00       	mov    $0x1,%eax
  804973:	31 d2                	xor    %edx,%edx
  804975:	f7 f7                	div    %edi
  804977:	89 c5                	mov    %eax,%ebp
  804979:	89 f0                	mov    %esi,%eax
  80497b:	31 d2                	xor    %edx,%edx
  80497d:	f7 f5                	div    %ebp
  80497f:	89 c8                	mov    %ecx,%eax
  804981:	f7 f5                	div    %ebp
  804983:	89 d0                	mov    %edx,%eax
  804985:	e9 44 ff ff ff       	jmp    8048ce <__umoddi3+0x3e>
  80498a:	66 90                	xchg   %ax,%ax
  80498c:	89 c8                	mov    %ecx,%eax
  80498e:	89 f2                	mov    %esi,%edx
  804990:	83 c4 1c             	add    $0x1c,%esp
  804993:	5b                   	pop    %ebx
  804994:	5e                   	pop    %esi
  804995:	5f                   	pop    %edi
  804996:	5d                   	pop    %ebp
  804997:	c3                   	ret    
  804998:	3b 04 24             	cmp    (%esp),%eax
  80499b:	72 06                	jb     8049a3 <__umoddi3+0x113>
  80499d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8049a1:	77 0f                	ja     8049b2 <__umoddi3+0x122>
  8049a3:	89 f2                	mov    %esi,%edx
  8049a5:	29 f9                	sub    %edi,%ecx
  8049a7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8049ab:	89 14 24             	mov    %edx,(%esp)
  8049ae:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8049b2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8049b6:	8b 14 24             	mov    (%esp),%edx
  8049b9:	83 c4 1c             	add    $0x1c,%esp
  8049bc:	5b                   	pop    %ebx
  8049bd:	5e                   	pop    %esi
  8049be:	5f                   	pop    %edi
  8049bf:	5d                   	pop    %ebp
  8049c0:	c3                   	ret    
  8049c1:	8d 76 00             	lea    0x0(%esi),%esi
  8049c4:	2b 04 24             	sub    (%esp),%eax
  8049c7:	19 fa                	sbb    %edi,%edx
  8049c9:	89 d1                	mov    %edx,%ecx
  8049cb:	89 c6                	mov    %eax,%esi
  8049cd:	e9 71 ff ff ff       	jmp    804943 <__umoddi3+0xb3>
  8049d2:	66 90                	xchg   %ax,%ax
  8049d4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8049d8:	72 ea                	jb     8049c4 <__umoddi3+0x134>
  8049da:	89 d9                	mov    %ebx,%ecx
  8049dc:	e9 62 ff ff ff       	jmp    804943 <__umoddi3+0xb3>
