
obj/user/tst_sharing_1:     file format elf32-i386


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
  800031:	e8 1f 1d 00 00       	call   801d55 <libmain>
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
  800067:	e8 c2 3a 00 00       	call   803b2e <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 05 3b 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 dc 32 00 00       	call   8033a3 <malloc>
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
  8000df:	e8 4a 3a 00 00       	call   803b2e <sys_calculate_free_frames>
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
  800125:	68 40 4d 80 00       	push   $0x804d40
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 9c 21 00 00       	call   8022cd <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 40 3a 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 bc 4d 80 00       	push   $0x804dbc
  800150:	6a 0c                	push   $0xc
  800152:	e8 76 21 00 00       	call   8022cd <cprintf_colored>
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
  800174:	e8 b5 39 00 00       	call   803b2e <sys_calculate_free_frames>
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
  8001b9:	e8 70 39 00 00       	call   803b2e <sys_calculate_free_frames>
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
  8001f8:	68 34 4e 80 00       	push   $0x804e34
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c9 20 00 00       	call   8022cd <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 6d 39 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 c0 4e 80 00       	push   $0x804ec0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 9c 20 00 00       	call   8022cd <cprintf_colored>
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
  800270:	e8 44 3c 00 00       	call   803eb9 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 38 4f 80 00       	push   $0x804f38
  80028f:	6a 0c                	push   $0xc
  800291:	e8 37 20 00 00       	call   8022cd <cprintf_colored>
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
  8002ae:	e8 7b 38 00 00       	call   803b2e <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 be 38 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 1c 33 00 00       	call   8035ed <free>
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
  8002fc:	e8 78 38 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 70 4f 80 00       	push   $0x804f70
  800318:	6a 0c                	push   $0xc
  80031a:	e8 ae 1f 00 00       	call   8022cd <cprintf_colored>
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
  8003b4:	68 bc 4f 80 00       	push   $0x804fbc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 0d 1f 00 00       	call   8022cd <cprintf_colored>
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
  8003d8:	e8 dc 3a 00 00       	call   803eb9 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 f8 4f 80 00       	push   $0x804ff8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 cf 1e 00 00       	call   8022cd <cprintf_colored>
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
  800414:	68 30 50 80 00       	push   $0x805030
  800419:	6a 03                	push   $0x3
  80041b:	e8 ad 1e 00 00       	call   8022cd <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 76 2f 00 00       	call   8033a3 <malloc>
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
  800479:	68 7c 50 80 00       	push   $0x80507c
  80047e:	6a 03                	push   $0x3
  800480:	e8 48 1e 00 00       	call   8022cd <cprintf_colored>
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
  800542:	68 ac 50 80 00       	push   $0x8050ac
  800547:	6a 0c                	push   $0xc
  800549:	e8 7f 1d 00 00       	call   8022cd <cprintf_colored>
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
  80061c:	68 ac 50 80 00       	push   $0x8050ac
  800621:	6a 0c                	push   $0xc
  800623:	e8 a5 1c 00 00       	call   8022cd <cprintf_colored>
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
  8006f6:	68 ac 50 80 00       	push   $0x8050ac
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 cb 1b 00 00       	call   8022cd <cprintf_colored>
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
  8007d0:	68 ac 50 80 00       	push   $0x8050ac
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 f1 1a 00 00       	call   8022cd <cprintf_colored>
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
  8008aa:	68 ac 50 80 00       	push   $0x8050ac
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 17 1a 00 00       	call   8022cd <cprintf_colored>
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
  800984:	68 ac 50 80 00       	push   $0x8050ac
  800989:	6a 0c                	push   $0xc
  80098b:	e8 3d 19 00 00       	call   8022cd <cprintf_colored>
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
  800a82:	68 ac 50 80 00       	push   $0x8050ac
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 3f 18 00 00       	call   8022cd <cprintf_colored>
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
  800b80:	68 ac 50 80 00       	push   $0x8050ac
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 41 17 00 00       	call   8022cd <cprintf_colored>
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
  800c7e:	68 ac 50 80 00       	push   $0x8050ac
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 43 16 00 00       	call   8022cd <cprintf_colored>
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
  800d7c:	68 ac 50 80 00       	push   $0x8050ac
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 45 15 00 00       	call   8022cd <cprintf_colored>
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
  800e69:	68 ac 50 80 00       	push   $0x8050ac
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 58 14 00 00       	call   8022cd <cprintf_colored>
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
  800f56:	68 ac 50 80 00       	push   $0x8050ac
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 6b 13 00 00       	call   8022cd <cprintf_colored>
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
  801043:	68 ac 50 80 00       	push   $0x8050ac
  801048:	6a 0c                	push   $0xc
  80104a:	e8 7e 12 00 00       	call   8022cd <cprintf_colored>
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
  801066:	68 fe 50 80 00       	push   $0x8050fe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 5b 12 00 00       	call   8022cd <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 a3 2a 00 00       	call   803b2e <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 e3 2a 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 dd 22 00 00       	call   8033a3 <malloc>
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
  8010f0:	68 1c 51 80 00       	push   $0x80511c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 d1 11 00 00       	call   8022cd <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 75 2a 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 58 51 80 00       	push   $0x805158
  801121:	6a 0c                	push   $0xc
  801123:	e8 a5 11 00 00       	call   8022cd <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 fe 29 00 00       	call   803b2e <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 c8 51 80 00       	push   $0x8051c8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 79 11 00 00       	call   8022cd <cprintf_colored>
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
  80117e:	e8 20 22 00 00       	call   8033a3 <malloc>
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
  801225:	68 10 52 80 00       	push   $0x805210
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 9c 10 00 00       	call   8022cd <cprintf_colored>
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
  801256:	e8 5e 2c 00 00       	call   803eb9 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 70 52 80 00       	push   $0x805270
  801275:	6a 0c                	push   $0xc
  801277:	e8 51 10 00 00       	call   8022cd <cprintf_colored>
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
  801297:	e8 cb 18 00 00       	call   802b67 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 72 28 00 00       	call   803b2e <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 b5 28 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 b4 52 80 00       	push   $0x8052b4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 db 0f 00 00       	call   8022cd <cprintf_colored>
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
  801339:	68 ec 52 80 00       	push   $0x8052ec
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 0b 53 80 00       	push   $0x80530b
  801348:	e8 85 0c 00 00       	call   801fd2 <_panic>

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
  801391:	68 28 53 80 00       	push   $0x805328
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 0b 53 80 00       	push   $0x80530b
  8013a0:	e8 2d 0c 00 00       	call   801fd2 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 48 53 80 00       	push   $0x805348
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 19 0f 00 00       	call   8022cd <cprintf_colored>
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
  8013e3:	68 a0 53 80 00       	push   $0x8053a0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 de 0e 00 00       	call   8022cd <cprintf_colored>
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
  801420:	68 ec 53 80 00       	push   $0x8053ec
  801425:	6a 03                	push   $0x3
  801427:	e8 a1 0e 00 00       	call   8022cd <cprintf_colored>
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
  80149f:	68 2c 54 80 00       	push   $0x80542c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 22 0e 00 00       	call   8022cd <cprintf_colored>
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
  80155a:	68 84 54 80 00       	push   $0x805484
  80155f:	6a 03                	push   $0x3
  801561:	e8 67 0d 00 00       	call   8022cd <cprintf_colored>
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
  8015fe:	68 ab 54 80 00       	push   $0x8054ab
  801603:	6a 0c                	push   $0xc
  801605:	e8 c3 0c 00 00       	call   8022cd <cprintf_colored>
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
  80162b:	68 c0 54 80 00       	push   $0x8054c0
  801630:	6a 03                	push   $0x3
  801632:	e8 96 0c 00 00       	call   8022cd <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 2c 25 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ec 54 80 00       	push   $0x8054ec
  801667:	6a 0c                	push   $0xc
  801669:	e8 5f 0c 00 00       	call   8022cd <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 b5 24 00 00       	call   803b2e <sys_calculate_free_frames>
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
  8016cd:	68 58 55 80 00       	push   $0x805558
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 f4 0b 00 00       	call   8022cd <cprintf_colored>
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
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 b0 55 80 00       	push   $0x8055b0
  801708:	6a 0e                	push   $0xe
  80170a:	e8 be 0b 00 00       	call   8022cd <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 e4 55 80 00       	push   $0x8055e4
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 ac 0b 00 00       	call   8022cd <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 40 56 80 00       	push   $0x805640
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 9a 0b 00 00       	call   8022cd <cprintf_colored>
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
  801753:	68 78 56 80 00       	push   $0x805678
  801758:	6a 1b                	push   $0x1b
  80175a:	68 a5 56 80 00       	push   $0x8056a5
  80175f:	e8 6e 08 00 00       	call   801fd2 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	int extraPages = 1;
  801772:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
	uint32 *x, *y, *z ;
	uint32 expected ;
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801779:	c7 45 dc 00 00 00 80 	movl   $0x80000000,-0x24(%ebp)
	int freeFrames, usedDiskPages ;

	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking the creation of shared variables... [45%]\n");
  801780:	83 ec 08             	sub    $0x8,%esp
  801783:	68 bc 56 80 00       	push   $0x8056bc
  801788:	6a 03                	push   $0x3
  80178a:	e8 3e 0b 00 00       	call   8022cd <cprintf_colored>
  80178f:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801792:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801799:	e8 90 23 00 00       	call   803b2e <sys_calculate_free_frames>
  80179e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017a1:	e8 d3 23 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  8017a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017a9:	83 ec 04             	sub    $0x4,%esp
  8017ac:	6a 01                	push   $0x1
  8017ae:	68 00 10 00 00       	push   $0x1000
  8017b3:	68 fb 56 80 00       	push   $0x8056fb
  8017b8:	e8 4a 20 00 00       	call   803807 <smalloc>
  8017bd:	83 c4 10             	add    $0x10,%esp
  8017c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (x != (uint32*)pagealloc_start)
  8017c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c6:	39 45 d0             	cmp    %eax,-0x30(%ebp)
  8017c9:	74 19                	je     8017e4 <_main+0xf6>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8017cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017d2:	83 ec 08             	sub    $0x8,%esp
  8017d5:	68 00 57 80 00       	push   $0x805700
  8017da:	6a 0c                	push   $0xc
  8017dc:	e8 ec 0a 00 00       	call   8022cd <cprintf_colored>
  8017e1:	83 c4 10             	add    $0x10,%esp
		expected = 1+1 ; /*1page +1table*/
  8017e4:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		int diff = (freeFrames - sys_calculate_free_frames());
  8017eb:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  8017ee:	e8 3b 23 00 00       	call   803b2e <sys_calculate_free_frames>
  8017f3:	29 c3                	sub    %eax,%ebx
  8017f5:	89 d8                	mov    %ebx,%eax
  8017f7:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: Max 1 page for Buddy (if any)*/ ))
  8017fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801800:	01 d0                	add    %edx,%eax
  801802:	89 c2                	mov    %eax,%edx
  801804:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801807:	83 ec 04             	sub    $0x4,%esp
  80180a:	52                   	push   %edx
  80180b:	50                   	push   %eax
  80180c:	ff 75 c8             	pushl  -0x38(%ebp)
  80180f:	e8 24 e8 ff ff       	call   800038 <inRange>
  801814:	83 c4 10             	add    $0x10,%esp
  801817:	85 c0                	test   %eax,%eax
  801819:	75 30                	jne    80184b <_main+0x15d>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong allocation (actual=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  80181b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801822:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801825:	8d 58 03             	lea    0x3(%eax),%ebx
  801828:	8b 75 d8             	mov    -0x28(%ebp),%esi
  80182b:	e8 fe 22 00 00       	call   803b2e <sys_calculate_free_frames>
  801830:	29 c6                	sub    %eax,%esi
  801832:	89 f0                	mov    %esi,%eax
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	53                   	push   %ebx
  801838:	ff 75 cc             	pushl  -0x34(%ebp)
  80183b:	50                   	push   %eax
  80183c:	68 70 57 80 00       	push   $0x805770
  801841:	6a 0c                	push   $0xc
  801843:	e8 85 0a 00 00       	call   8022cd <cprintf_colored>
  801848:	83 c4 20             	add    $0x20,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80184b:	e8 29 23 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  801850:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801853:	74 19                	je     80186e <_main+0x180>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong page file allocation: ");}
  801855:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	68 14 58 80 00       	push   $0x805814
  801864:	6a 0c                	push   $0xc
  801866:	e8 62 0a 00 00       	call   8022cd <cprintf_colored>
  80186b:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80186e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801871:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801874:	01 c2                	add    %eax,%edx
  801876:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801879:	39 c2                	cmp    %eax,%edx
  80187b:	75 09                	jne    801886 <_main+0x198>
  80187d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801884:	eb 19                	jmp    80189f <_main+0x1b1>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801886:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801889:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80188c:	01 d0                	add    %edx,%eax
  80188e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801891:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801894:	39 c2                	cmp    %eax,%edx
  801896:	75 07                	jne    80189f <_main+0x1b1>
  801898:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  80189f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018a3:	74 04                	je     8018a9 <_main+0x1bb>
  8018a5:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8018a9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8018b0:	e8 79 22 00 00       	call   803b2e <sys_calculate_free_frames>
  8018b5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8018b8:	e8 bc 22 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  8018bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		z = smalloc("z", PAGE_SIZE + 4, 1);
  8018c0:	83 ec 04             	sub    $0x4,%esp
  8018c3:	6a 01                	push   $0x1
  8018c5:	68 04 10 00 00       	push   $0x1004
  8018ca:	68 35 58 80 00       	push   $0x805835
  8018cf:	e8 33 1f 00 00       	call   803807 <smalloc>
  8018d4:	83 c4 10             	add    $0x10,%esp
  8018d7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (z != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018dd:	05 00 10 00 00       	add    $0x1000,%eax
  8018e2:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8018e5:	74 19                	je     801900 <_main+0x212>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8018e7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018ee:	83 ec 08             	sub    $0x8,%esp
  8018f1:	68 38 58 80 00       	push   $0x805838
  8018f6:	6a 0c                	push   $0xc
  8018f8:	e8 d0 09 00 00       	call   8022cd <cprintf_colored>
  8018fd:	83 c4 10             	add    $0x10,%esp
		expected = 2 ; /*2 pages*/
  801900:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801907:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  80190a:	e8 1f 22 00 00       	call   803b2e <sys_calculate_free_frames>
  80190f:	29 c3                	sub    %eax,%ebx
  801911:	89 d8                	mov    %ebx,%eax
  801913:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801916:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801919:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	89 c2                	mov    %eax,%edx
  801920:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801923:	83 ec 04             	sub    $0x4,%esp
  801926:	52                   	push   %edx
  801927:	50                   	push   %eax
  801928:	ff 75 c8             	pushl  -0x38(%ebp)
  80192b:	e8 08 e7 ff ff       	call   800038 <inRange>
  801930:	83 c4 10             	add    $0x10,%esp
  801933:	85 c0                	test   %eax,%eax
  801935:	75 26                	jne    80195d <_main+0x26f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801937:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80193e:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801941:	e8 e8 21 00 00       	call   803b2e <sys_calculate_free_frames>
  801946:	29 c3                	sub    %eax,%ebx
  801948:	89 d8                	mov    %ebx,%eax
  80194a:	ff 75 cc             	pushl  -0x34(%ebp)
  80194d:	50                   	push   %eax
  80194e:	68 a8 58 80 00       	push   $0x8058a8
  801953:	6a 0c                	push   $0xc
  801955:	e8 73 09 00 00       	call   8022cd <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80195d:	e8 17 22 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  801962:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801965:	74 19                	je     801980 <_main+0x292>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong page file allocation: ");}
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	83 ec 08             	sub    $0x8,%esp
  801971:	68 44 59 80 00       	push   $0x805944
  801976:	6a 0c                	push   $0xc
  801978:	e8 50 09 00 00       	call   8022cd <cprintf_colored>
  80197d:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801980:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801983:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801986:	01 c2                	add    %eax,%edx
  801988:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80198b:	39 c2                	cmp    %eax,%edx
  80198d:	75 09                	jne    801998 <_main+0x2aa>
  80198f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801996:	eb 19                	jmp    8019b1 <_main+0x2c3>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801998:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80199b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80199e:	01 d0                	add    %edx,%eax
  8019a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019a6:	39 c2                	cmp    %eax,%edx
  8019a8:	75 07                	jne    8019b1 <_main+0x2c3>
  8019aa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  8019b1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019b5:	74 04                	je     8019bb <_main+0x2cd>
  8019b7:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8019bb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8019c2:	e8 67 21 00 00       	call   803b2e <sys_calculate_free_frames>
  8019c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019ca:	e8 aa 21 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		y = smalloc("y", 4, 1);
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	6a 01                	push   $0x1
  8019d7:	6a 04                	push   $0x4
  8019d9:	68 65 59 80 00       	push   $0x805965
  8019de:	e8 24 1e 00 00       	call   803807 <smalloc>
  8019e3:	83 c4 10             	add    $0x10,%esp
  8019e6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if (y != (uint32*)(pagealloc_start + 3 * PAGE_SIZE))
  8019e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019ec:	05 00 30 00 00       	add    $0x3000,%eax
  8019f1:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8019f4:	74 19                	je     801a0f <_main+0x321>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8019f6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019fd:	83 ec 08             	sub    $0x8,%esp
  801a00:	68 68 59 80 00       	push   $0x805968
  801a05:	6a 0c                	push   $0xc
  801a07:	e8 c1 08 00 00       	call   8022cd <cprintf_colored>
  801a0c:	83 c4 10             	add    $0x10,%esp
		expected = 1 ; /*1 page*/
  801a0f:	c7 45 cc 01 00 00 00 	movl   $0x1,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801a16:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a19:	e8 10 21 00 00       	call   803b2e <sys_calculate_free_frames>
  801a1e:	29 c3                	sub    %eax,%ebx
  801a20:	89 d8                	mov    %ebx,%eax
  801a22:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801a25:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	89 c2                	mov    %eax,%edx
  801a2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a32:	83 ec 04             	sub    $0x4,%esp
  801a35:	52                   	push   %edx
  801a36:	50                   	push   %eax
  801a37:	ff 75 c8             	pushl  -0x38(%ebp)
  801a3a:	e8 f9 e5 ff ff       	call   800038 <inRange>
  801a3f:	83 c4 10             	add    $0x10,%esp
  801a42:	85 c0                	test   %eax,%eax
  801a44:	75 26                	jne    801a6c <_main+0x37e>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801a46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a4d:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a50:	e8 d9 20 00 00       	call   803b2e <sys_calculate_free_frames>
  801a55:	29 c3                	sub    %eax,%ebx
  801a57:	89 d8                	mov    %ebx,%eax
  801a59:	ff 75 cc             	pushl  -0x34(%ebp)
  801a5c:	50                   	push   %eax
  801a5d:	68 d8 59 80 00       	push   $0x8059d8
  801a62:	6a 0c                	push   $0xc
  801a64:	e8 64 08 00 00       	call   8022cd <cprintf_colored>
  801a69:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a6c:	e8 08 21 00 00       	call   803b79 <sys_pf_calculate_allocated_pages>
  801a71:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a74:	74 19                	je     801a8f <_main+0x3a1>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong page file allocation: ");}
  801a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a7d:	83 ec 08             	sub    $0x8,%esp
  801a80:	68 74 5a 80 00       	push   $0x805a74
  801a85:	6a 0c                	push   $0xc
  801a87:	e8 41 08 00 00       	call   8022cd <cprintf_colored>
  801a8c:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a8f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a95:	01 c2                	add    %eax,%edx
  801a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a9a:	39 c2                	cmp    %eax,%edx
  801a9c:	75 09                	jne    801aa7 <_main+0x3b9>
  801a9e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa5:	eb 19                	jmp    801ac0 <_main+0x3d2>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801aa7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801aaa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801aad:	01 d0                	add    %edx,%eax
  801aaf:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ab2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ab5:	39 c2                	cmp    %eax,%edx
  801ab7:	75 07                	jne    801ac0 <_main+0x3d2>
  801ab9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  801ac0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801ac4:	74 04                	je     801aca <_main+0x3dc>
  801ac6:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
	}

	is_correct = 1;
  801aca:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking the handles... [30%]\n");
  801ad1:	83 ec 08             	sub    $0x8,%esp
  801ad4:	68 98 5a 80 00       	push   $0x805a98
  801ad9:	6a 03                	push   $0x3
  801adb:	e8 ed 07 00 00       	call   8022cd <cprintf_colored>
  801ae0:	83 c4 10             	add    $0x10,%esp
	{
		if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801ae3:	a1 38 72 94 00       	mov    0x947238,%eax
  801ae8:	8b 80 2c 0f 00 00    	mov    0xf2c(%eax),%eax
  801aee:	83 f8 03             	cmp    $0x3,%eax
  801af1:	74 19                	je     801b0c <_main+0x41e>
		{
			is_correct = 0;
  801af3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801afa:	83 ec 08             	sub    $0x8,%esp
  801afd:	68 c4 5a 80 00       	push   $0x805ac4
  801b02:	6a 0c                	push   $0xc
  801b04:	e8 c4 07 00 00       	call   8022cd <cprintf_colored>
  801b09:	83 c4 10             	add    $0x10,%esp
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
  801b0c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b1a:	eb 7c                	jmp    801b98 <_main+0x4aa>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
  801b1c:	8b 0d 38 72 94 00    	mov    0x947238,%ecx
  801b22:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b25:	89 d0                	mov    %edx,%eax
  801b27:	c1 e0 03             	shl    $0x3,%eax
  801b2a:	01 d0                	add    %edx,%eax
  801b2c:	01 c0                	add    %eax,%eax
  801b2e:	01 d0                	add    %edx,%eax
  801b30:	c1 e0 02             	shl    $0x2,%eax
  801b33:	01 c8                	add    %ecx,%eax
  801b35:	05 90 05 00 00       	add    $0x590,%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	3c 78                	cmp    $0x78,%al
  801b3e:	75 05                	jne    801b45 <_main+0x457>
  801b40:	ff 45 e8             	incl   -0x18(%ebp)
  801b43:	eb 50                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
  801b45:	8b 0d 38 72 94 00    	mov    0x947238,%ecx
  801b4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b4e:	89 d0                	mov    %edx,%eax
  801b50:	c1 e0 03             	shl    $0x3,%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	01 c0                	add    %eax,%eax
  801b57:	01 d0                	add    %edx,%eax
  801b59:	c1 e0 02             	shl    $0x2,%eax
  801b5c:	01 c8                	add    %ecx,%eax
  801b5e:	05 90 05 00 00       	add    $0x590,%eax
  801b63:	8a 00                	mov    (%eax),%al
  801b65:	3c 79                	cmp    $0x79,%al
  801b67:	75 05                	jne    801b6e <_main+0x480>
  801b69:	ff 45 e8             	incl   -0x18(%ebp)
  801b6c:	eb 27                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
  801b6e:	8b 0d 38 72 94 00    	mov    0x947238,%ecx
  801b74:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b77:	89 d0                	mov    %edx,%eax
  801b79:	c1 e0 03             	shl    $0x3,%eax
  801b7c:	01 d0                	add    %edx,%eax
  801b7e:	01 c0                	add    %eax,%eax
  801b80:	01 d0                	add    %edx,%eax
  801b82:	c1 e0 02             	shl    $0x2,%eax
  801b85:	01 c8                	add    %ecx,%eax
  801b87:	05 90 05 00 00       	add    $0x590,%eax
  801b8c:	8a 00                	mov    (%eax),%al
  801b8e:	3c 7a                	cmp    $0x7a,%al
  801b90:	75 03                	jne    801b95 <_main+0x4a7>
  801b92:	ff 45 e8             	incl   -0x18(%ebp)
			is_correct = 0;
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b95:	ff 45 e4             	incl   -0x1c(%ebp)
  801b98:	83 7d e4 1f          	cmpl   $0x1f,-0x1c(%ebp)
  801b9c:	0f 8e 7a ff ff ff    	jle    801b1c <_main+0x42e>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
		}
		if (numOfCorrectHandles != 3)
  801ba2:	83 7d e8 03          	cmpl   $0x3,-0x18(%ebp)
  801ba6:	74 19                	je     801bc1 <_main+0x4d3>
		{
			is_correct = 0;
  801ba8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles info is not stored correctly\n");
  801baf:	83 ec 08             	sub    $0x8,%esp
  801bb2:	68 f0 5a 80 00       	push   $0x805af0
  801bb7:	6a 0c                	push   $0xc
  801bb9:	e8 0f 07 00 00       	call   8022cd <cprintf_colored>
  801bbe:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 30 ;
  801bc1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bc5:	74 04                	je     801bcb <_main+0x4dd>
  801bc7:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)

	is_correct = 1;
  801bcb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
  801bd2:	83 ec 08             	sub    $0x8,%esp
  801bd5:	68 20 5b 80 00       	push   $0x805b20
  801bda:	6a 03                	push   $0x3
  801bdc:	e8 ec 06 00 00       	call   8022cd <cprintf_colored>
  801be1:	83 c4 10             	add    $0x10,%esp
	{
		int i=0;
  801be4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<PAGE_SIZE/4;i++)
  801beb:	eb 2d                	jmp    801c1a <_main+0x52c>
		{
			x[i] = -1;
  801bed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bf7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bfa:	01 d0                	add    %edx,%eax
  801bfc:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			y[i] = -1;
  801c02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c05:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c0c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c0f:	01 d0                	add    %edx,%eax
  801c11:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

	is_correct = 1;
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
	{
		int i=0;
		for(;i<PAGE_SIZE/4;i++)
  801c17:	ff 45 e0             	incl   -0x20(%ebp)
  801c1a:	81 7d e0 ff 03 00 00 	cmpl   $0x3ff,-0x20(%ebp)
  801c21:	7e ca                	jle    801bed <_main+0x4ff>
		{
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
  801c23:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<2*PAGE_SIZE/4;i++)
  801c2a:	eb 18                	jmp    801c44 <_main+0x556>
		{
			z[i] = -1;
  801c2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c2f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801c39:	01 d0                	add    %edx,%eax
  801c3b:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
		for(;i<2*PAGE_SIZE/4;i++)
  801c41:	ff 45 e0             	incl   -0x20(%ebp)
  801c44:	81 7d e0 ff 07 00 00 	cmpl   $0x7ff,-0x20(%ebp)
  801c4b:	7e df                	jle    801c2c <_main+0x53e>
		{
			z[i] = -1;
		}

		if( x[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c4d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c50:	8b 00                	mov    (%eax),%eax
  801c52:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c55:	74 19                	je     801c70 <_main+0x582>
  801c57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c5e:	83 ec 08             	sub    $0x8,%esp
  801c61:	68 50 5b 80 00       	push   $0x805b50
  801c66:	6a 0c                	push   $0xc
  801c68:	e8 60 06 00 00       	call   8022cd <cprintf_colored>
  801c6d:	83 c4 10             	add    $0x10,%esp
		if( x[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c70:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c73:	05 fc 0f 00 00       	add    $0xffc,%eax
  801c78:	8b 00                	mov    (%eax),%eax
  801c7a:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c7d:	74 19                	je     801c98 <_main+0x5aa>
  801c7f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c86:	83 ec 08             	sub    $0x8,%esp
  801c89:	68 50 5b 80 00       	push   $0x805b50
  801c8e:	6a 0c                	push   $0xc
  801c90:	e8 38 06 00 00       	call   8022cd <cprintf_colored>
  801c95:	83 c4 10             	add    $0x10,%esp

		if( y[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c98:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ca0:	74 19                	je     801cbb <_main+0x5cd>
  801ca2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	68 50 5b 80 00       	push   $0x805b50
  801cb1:	6a 0c                	push   $0xc
  801cb3:	e8 15 06 00 00       	call   8022cd <cprintf_colored>
  801cb8:	83 c4 10             	add    $0x10,%esp
		if( y[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801cbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801cbe:	05 fc 0f 00 00       	add    $0xffc,%eax
  801cc3:	8b 00                	mov    (%eax),%eax
  801cc5:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cc8:	74 19                	je     801ce3 <_main+0x5f5>
  801cca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cd1:	83 ec 08             	sub    $0x8,%esp
  801cd4:	68 50 5b 80 00       	push   $0x805b50
  801cd9:	6a 0c                	push   $0xc
  801cdb:	e8 ed 05 00 00       	call   8022cd <cprintf_colored>
  801ce0:	83 c4 10             	add    $0x10,%esp

		if( z[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801ce3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ce6:	8b 00                	mov    (%eax),%eax
  801ce8:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ceb:	74 19                	je     801d06 <_main+0x618>
  801ced:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cf4:	83 ec 08             	sub    $0x8,%esp
  801cf7:	68 50 5b 80 00       	push   $0x805b50
  801cfc:	6a 0c                	push   $0xc
  801cfe:	e8 ca 05 00 00       	call   8022cd <cprintf_colored>
  801d03:	83 c4 10             	add    $0x10,%esp
		if( z[2*PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801d06:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d09:	05 fc 1f 00 00       	add    $0x1ffc,%eax
  801d0e:	8b 00                	mov    (%eax),%eax
  801d10:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d13:	74 19                	je     801d2e <_main+0x640>
  801d15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1c:	83 ec 08             	sub    $0x8,%esp
  801d1f:	68 50 5b 80 00       	push   $0x805b50
  801d24:	6a 0c                	push   $0xc
  801d26:	e8 a2 05 00 00       	call   8022cd <cprintf_colored>
  801d2b:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)
  801d2e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d32:	74 04                	je     801d38 <_main+0x64a>
		eval += 25 ;
  801d34:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	cprintf_colored(TEXT_light_green, "%~\n%~Test of Shared Variables [Create] [1] completed. Eval = %d%%\n\n", eval);
  801d38:	83 ec 04             	sub    $0x4,%esp
  801d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3e:	68 80 5b 80 00       	push   $0x805b80
  801d43:	6a 0a                	push   $0xa
  801d45:	e8 83 05 00 00       	call   8022cd <cprintf_colored>
  801d4a:	83 c4 10             	add    $0x10,%esp

	return;
  801d4d:	90                   	nop
}
  801d4e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d51:	5b                   	pop    %ebx
  801d52:	5e                   	pop    %esi
  801d53:	5d                   	pop    %ebp
  801d54:	c3                   	ret    

00801d55 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801d55:	55                   	push   %ebp
  801d56:	89 e5                	mov    %esp,%ebp
  801d58:	57                   	push   %edi
  801d59:	56                   	push   %esi
  801d5a:	53                   	push   %ebx
  801d5b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801d61:	e8 90 1f 00 00       	call   803cf6 <sys_getenvindex>
  801d66:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d69:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d6c:	89 d0                	mov    %edx,%eax
  801d6e:	c1 e0 03             	shl    $0x3,%eax
  801d71:	01 d0                	add    %edx,%eax
  801d73:	c1 e0 07             	shl    $0x7,%eax
  801d76:	01 d0                	add    %edx,%eax
  801d78:	c1 e0 02             	shl    $0x2,%eax
  801d7b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d80:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d85:	a1 38 72 94 00       	mov    0x947238,%eax
  801d8a:	8a 40 18             	mov    0x18(%eax),%al
  801d8d:	84 c0                	test   %al,%al
  801d8f:	74 0d                	je     801d9e <libmain+0x49>
		binaryname = myEnv->prog_name;
  801d91:	a1 38 72 94 00       	mov    0x947238,%eax
  801d96:	83 c0 18             	add    $0x18,%eax
  801d99:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801d9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da2:	7e 0a                	jle    801dae <libmain+0x59>
		binaryname = argv[0];
  801da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da7:	8b 00                	mov    (%eax),%eax
  801da9:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801dae:	83 ec 08             	sub    $0x8,%esp
  801db1:	ff 75 0c             	pushl  0xc(%ebp)
  801db4:	ff 75 08             	pushl  0x8(%ebp)
  801db7:	e8 32 f9 ff ff       	call   8016ee <_main>
  801dbc:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dbf:	a1 00 70 80 00       	mov    0x807000,%eax
  801dc4:	85 c0                	test   %eax,%eax
  801dc6:	0f 84 d4 01 00 00    	je     801fa0 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801dcc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801dd2:	bb 3f 5d 80 00       	mov    $0x805d3f,%ebx
  801dd7:	ba 0e 00 00 00       	mov    $0xe,%edx
  801ddc:	89 c7                	mov    %eax,%edi
  801dde:	89 de                	mov    %ebx,%esi
  801de0:	89 d1                	mov    %edx,%ecx
  801de2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801de4:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801dea:	b9 56 00 00 00       	mov    $0x56,%ecx
  801def:	b0 00                	mov    $0x0,%al
  801df1:	89 d7                	mov    %edx,%edi
  801df3:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801df5:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801dfc:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801dff:	83 ec 08             	sub    $0x8,%esp
  801e02:	50                   	push   %eax
  801e03:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801e09:	50                   	push   %eax
  801e0a:	e8 e7 20 00 00       	call   803ef6 <sys_utilities>
  801e0f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e12:	e8 67 1c 00 00       	call   803a7e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	68 dc 5b 80 00       	push   $0x805bdc
  801e1f:	e8 7c 04 00 00       	call   8022a0 <cprintf>
  801e24:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	74 58                	je     801e86 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e2e:	e8 e1 20 00 00       	call   803f14 <sys_get_optimal_num_faults>
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e36:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e3c:	bb a3 5d 80 00       	mov    $0x805da3,%ebx
  801e41:	ba 11 00 00 00       	mov    $0x11,%edx
  801e46:	89 c7                	mov    %eax,%edi
  801e48:	89 de                	mov    %ebx,%esi
  801e4a:	89 d1                	mov    %edx,%ecx
  801e4c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801e4e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801e51:	b9 53 00 00 00       	mov    $0x53,%ecx
  801e56:	b0 00                	mov    $0x0,%al
  801e58:	89 d7                	mov    %edx,%edi
  801e5a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801e5c:	83 ec 08             	sub    $0x8,%esp
  801e5f:	ff 75 dc             	pushl  -0x24(%ebp)
  801e62:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e68:	50                   	push   %eax
  801e69:	e8 88 20 00 00       	call   803ef6 <sys_utilities>
  801e6e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e71:	83 ec 08             	sub    $0x8,%esp
  801e74:	ff 75 dc             	pushl  -0x24(%ebp)
  801e77:	68 04 5c 80 00       	push   $0x805c04
  801e7c:	e8 1f 04 00 00       	call   8022a0 <cprintf>
  801e81:	83 c4 10             	add    $0x10,%esp
  801e84:	eb 59                	jmp    801edf <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e86:	a1 38 72 94 00       	mov    0x947238,%eax
  801e8b:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801e91:	a1 38 72 94 00       	mov    0x947238,%eax
  801e96:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	52                   	push   %edx
  801ea0:	50                   	push   %eax
  801ea1:	68 28 5c 80 00       	push   $0x805c28
  801ea6:	e8 f5 03 00 00       	call   8022a0 <cprintf>
  801eab:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801eae:	a1 38 72 94 00       	mov    0x947238,%eax
  801eb3:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801eb9:	a1 38 72 94 00       	mov    0x947238,%eax
  801ebe:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801ec4:	a1 38 72 94 00       	mov    0x947238,%eax
  801ec9:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801ecf:	51                   	push   %ecx
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	68 54 5c 80 00       	push   $0x805c54
  801ed7:	e8 c4 03 00 00       	call   8022a0 <cprintf>
  801edc:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801edf:	a1 38 72 94 00       	mov    0x947238,%eax
  801ee4:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	50                   	push   %eax
  801eee:	68 b1 5c 80 00       	push   $0x805cb1
  801ef3:	e8 a8 03 00 00       	call   8022a0 <cprintf>
  801ef8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801efb:	83 ec 0c             	sub    $0xc,%esp
  801efe:	68 ca 5c 80 00       	push   $0x805cca
  801f03:	e8 98 03 00 00       	call   8022a0 <cprintf>
  801f08:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f0b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f12:	eb 29                	jmp    801f3d <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f14:	a1 38 72 94 00       	mov    0x947238,%eax
  801f19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f1c:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f22:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801f26:	83 ec 04             	sub    $0x4,%esp
  801f29:	50                   	push   %eax
  801f2a:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f2d:	68 e6 5c 80 00       	push   $0x805ce6
  801f32:	e8 69 03 00 00       	call   8022a0 <cprintf>
  801f37:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f3a:	ff 45 e4             	incl   -0x1c(%ebp)
  801f3d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801f41:	7e d1                	jle    801f14 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f43:	83 ec 0c             	sub    $0xc,%esp
  801f46:	68 f5 5c 80 00       	push   $0x805cf5
  801f4b:	e8 50 03 00 00       	call   8022a0 <cprintf>
  801f50:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801f53:	a1 38 72 94 00       	mov    0x947238,%eax
  801f58:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801f5e:	83 ec 08             	sub    $0x8,%esp
  801f61:	50                   	push   %eax
  801f62:	68 fc 5c 80 00       	push   $0x805cfc
  801f67:	e8 34 03 00 00       	call   8022a0 <cprintf>
  801f6c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801f6f:	a1 38 72 94 00       	mov    0x947238,%eax
  801f74:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801f7a:	83 ec 08             	sub    $0x8,%esp
  801f7d:	50                   	push   %eax
  801f7e:	68 1c 5d 80 00       	push   $0x805d1c
  801f83:	e8 18 03 00 00       	call   8022a0 <cprintf>
  801f88:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f8b:	83 ec 0c             	sub    $0xc,%esp
  801f8e:	68 dc 5b 80 00       	push   $0x805bdc
  801f93:	e8 08 03 00 00       	call   8022a0 <cprintf>
  801f98:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f9b:	e8 f8 1a 00 00       	call   803a98 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801fa0:	e8 1f 00 00 00       	call   801fc4 <exit>
}
  801fa5:	90                   	nop
  801fa6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fa9:	5b                   	pop    %ebx
  801faa:	5e                   	pop    %esi
  801fab:	5f                   	pop    %edi
  801fac:	5d                   	pop    %ebp
  801fad:	c3                   	ret    

00801fae <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fae:	55                   	push   %ebp
  801faf:	89 e5                	mov    %esp,%ebp
  801fb1:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fb4:	83 ec 0c             	sub    $0xc,%esp
  801fb7:	6a 00                	push   $0x0
  801fb9:	e8 04 1d 00 00       	call   803cc2 <sys_destroy_env>
  801fbe:	83 c4 10             	add    $0x10,%esp
}
  801fc1:	90                   	nop
  801fc2:	c9                   	leave  
  801fc3:	c3                   	ret    

00801fc4 <exit>:

void
exit(void)
{
  801fc4:	55                   	push   %ebp
  801fc5:	89 e5                	mov    %esp,%ebp
  801fc7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fca:	e8 59 1d 00 00       	call   803d28 <sys_exit_env>
}
  801fcf:	90                   	nop
  801fd0:	c9                   	leave  
  801fd1:	c3                   	ret    

00801fd2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fd2:	55                   	push   %ebp
  801fd3:	89 e5                	mov    %esp,%ebp
  801fd5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fd8:	8d 45 10             	lea    0x10(%ebp),%eax
  801fdb:	83 c0 04             	add    $0x4,%eax
  801fde:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fe1:	a1 28 73 94 00       	mov    0x947328,%eax
  801fe6:	85 c0                	test   %eax,%eax
  801fe8:	74 16                	je     802000 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fea:	a1 28 73 94 00       	mov    0x947328,%eax
  801fef:	83 ec 08             	sub    $0x8,%esp
  801ff2:	50                   	push   %eax
  801ff3:	68 08 5e 80 00       	push   $0x805e08
  801ff8:	e8 a3 02 00 00       	call   8022a0 <cprintf>
  801ffd:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802000:	a1 04 70 80 00       	mov    0x807004,%eax
  802005:	83 ec 0c             	sub    $0xc,%esp
  802008:	ff 75 0c             	pushl  0xc(%ebp)
  80200b:	ff 75 08             	pushl  0x8(%ebp)
  80200e:	50                   	push   %eax
  80200f:	68 10 5e 80 00       	push   $0x805e10
  802014:	6a 74                	push   $0x74
  802016:	e8 b2 02 00 00       	call   8022cd <cprintf_colored>
  80201b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80201e:	8b 45 10             	mov    0x10(%ebp),%eax
  802021:	83 ec 08             	sub    $0x8,%esp
  802024:	ff 75 f4             	pushl  -0xc(%ebp)
  802027:	50                   	push   %eax
  802028:	e8 04 02 00 00       	call   802231 <vcprintf>
  80202d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802030:	83 ec 08             	sub    $0x8,%esp
  802033:	6a 00                	push   $0x0
  802035:	68 38 5e 80 00       	push   $0x805e38
  80203a:	e8 f2 01 00 00       	call   802231 <vcprintf>
  80203f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802042:	e8 7d ff ff ff       	call   801fc4 <exit>

	// should not return here
	while (1) ;
  802047:	eb fe                	jmp    802047 <_panic+0x75>

00802049 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802049:	55                   	push   %ebp
  80204a:	89 e5                	mov    %esp,%ebp
  80204c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80204f:	a1 38 72 94 00       	mov    0x947238,%eax
  802054:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80205a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205d:	39 c2                	cmp    %eax,%edx
  80205f:	74 14                	je     802075 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802061:	83 ec 04             	sub    $0x4,%esp
  802064:	68 3c 5e 80 00       	push   $0x805e3c
  802069:	6a 26                	push   $0x26
  80206b:	68 88 5e 80 00       	push   $0x805e88
  802070:	e8 5d ff ff ff       	call   801fd2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802075:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80207c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802083:	e9 c5 00 00 00       	jmp    80214d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802092:	8b 45 08             	mov    0x8(%ebp),%eax
  802095:	01 d0                	add    %edx,%eax
  802097:	8b 00                	mov    (%eax),%eax
  802099:	85 c0                	test   %eax,%eax
  80209b:	75 08                	jne    8020a5 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80209d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8020a0:	e9 a5 00 00 00       	jmp    80214a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8020a5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020ac:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020b3:	eb 69                	jmp    80211e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020b5:	a1 38 72 94 00       	mov    0x947238,%eax
  8020ba:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020c0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020c3:	89 d0                	mov    %edx,%eax
  8020c5:	01 c0                	add    %eax,%eax
  8020c7:	01 d0                	add    %edx,%eax
  8020c9:	c1 e0 03             	shl    $0x3,%eax
  8020cc:	01 c8                	add    %ecx,%eax
  8020ce:	8a 40 04             	mov    0x4(%eax),%al
  8020d1:	84 c0                	test   %al,%al
  8020d3:	75 46                	jne    80211b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020d5:	a1 38 72 94 00       	mov    0x947238,%eax
  8020da:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020e0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020e3:	89 d0                	mov    %edx,%eax
  8020e5:	01 c0                	add    %eax,%eax
  8020e7:	01 d0                	add    %edx,%eax
  8020e9:	c1 e0 03             	shl    $0x3,%eax
  8020ec:	01 c8                	add    %ecx,%eax
  8020ee:	8b 00                	mov    (%eax),%eax
  8020f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020f3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020fb:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802100:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802107:	8b 45 08             	mov    0x8(%ebp),%eax
  80210a:	01 c8                	add    %ecx,%eax
  80210c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80210e:	39 c2                	cmp    %eax,%edx
  802110:	75 09                	jne    80211b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802112:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802119:	eb 15                	jmp    802130 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80211b:	ff 45 e8             	incl   -0x18(%ebp)
  80211e:	a1 38 72 94 00       	mov    0x947238,%eax
  802123:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802129:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80212c:	39 c2                	cmp    %eax,%edx
  80212e:	77 85                	ja     8020b5 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802130:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802134:	75 14                	jne    80214a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802136:	83 ec 04             	sub    $0x4,%esp
  802139:	68 94 5e 80 00       	push   $0x805e94
  80213e:	6a 3a                	push   $0x3a
  802140:	68 88 5e 80 00       	push   $0x805e88
  802145:	e8 88 fe ff ff       	call   801fd2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80214a:	ff 45 f0             	incl   -0x10(%ebp)
  80214d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802150:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802153:	0f 8c 2f ff ff ff    	jl     802088 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802159:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802160:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802167:	eb 26                	jmp    80218f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802169:	a1 38 72 94 00       	mov    0x947238,%eax
  80216e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802174:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802177:	89 d0                	mov    %edx,%eax
  802179:	01 c0                	add    %eax,%eax
  80217b:	01 d0                	add    %edx,%eax
  80217d:	c1 e0 03             	shl    $0x3,%eax
  802180:	01 c8                	add    %ecx,%eax
  802182:	8a 40 04             	mov    0x4(%eax),%al
  802185:	3c 01                	cmp    $0x1,%al
  802187:	75 03                	jne    80218c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802189:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80218c:	ff 45 e0             	incl   -0x20(%ebp)
  80218f:	a1 38 72 94 00       	mov    0x947238,%eax
  802194:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80219a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80219d:	39 c2                	cmp    %eax,%edx
  80219f:	77 c8                	ja     802169 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8021a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a4:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8021a7:	74 14                	je     8021bd <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021a9:	83 ec 04             	sub    $0x4,%esp
  8021ac:	68 e8 5e 80 00       	push   $0x805ee8
  8021b1:	6a 44                	push   $0x44
  8021b3:	68 88 5e 80 00       	push   $0x805e88
  8021b8:	e8 15 fe ff ff       	call   801fd2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021bd:	90                   	nop
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
  8021c3:	53                   	push   %ebx
  8021c4:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ca:	8b 00                	mov    (%eax),%eax
  8021cc:	8d 48 01             	lea    0x1(%eax),%ecx
  8021cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d2:	89 0a                	mov    %ecx,(%edx)
  8021d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8021d7:	88 d1                	mov    %dl,%cl
  8021d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021dc:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021e3:	8b 00                	mov    (%eax),%eax
  8021e5:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021ea:	75 30                	jne    80221c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021ec:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  8021f2:	a0 40 72 94 00       	mov    0x947240,%al
  8021f7:	0f b6 c0             	movzbl %al,%eax
  8021fa:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021fd:	8b 09                	mov    (%ecx),%ecx
  8021ff:	89 cb                	mov    %ecx,%ebx
  802201:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802204:	83 c1 08             	add    $0x8,%ecx
  802207:	52                   	push   %edx
  802208:	50                   	push   %eax
  802209:	53                   	push   %ebx
  80220a:	51                   	push   %ecx
  80220b:	e8 2a 18 00 00       	call   803a3a <sys_cputs>
  802210:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802213:	8b 45 0c             	mov    0xc(%ebp),%eax
  802216:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80221c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80221f:	8b 40 04             	mov    0x4(%eax),%eax
  802222:	8d 50 01             	lea    0x1(%eax),%edx
  802225:	8b 45 0c             	mov    0xc(%ebp),%eax
  802228:	89 50 04             	mov    %edx,0x4(%eax)
}
  80222b:	90                   	nop
  80222c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80222f:	c9                   	leave  
  802230:	c3                   	ret    

00802231 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
  802234:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80223a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802241:	00 00 00 
	b.cnt = 0;
  802244:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80224b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80224e:	ff 75 0c             	pushl  0xc(%ebp)
  802251:	ff 75 08             	pushl  0x8(%ebp)
  802254:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80225a:	50                   	push   %eax
  80225b:	68 c0 21 80 00       	push   $0x8021c0
  802260:	e8 5a 02 00 00       	call   8024bf <vprintfmt>
  802265:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802268:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  80226e:	a0 40 72 94 00       	mov    0x947240,%al
  802273:	0f b6 c0             	movzbl %al,%eax
  802276:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80227c:	52                   	push   %edx
  80227d:	50                   	push   %eax
  80227e:	51                   	push   %ecx
  80227f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802285:	83 c0 08             	add    $0x8,%eax
  802288:	50                   	push   %eax
  802289:	e8 ac 17 00 00       	call   803a3a <sys_cputs>
  80228e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802291:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  802298:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80229e:	c9                   	leave  
  80229f:	c3                   	ret    

008022a0 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8022a0:	55                   	push   %ebp
  8022a1:	89 e5                	mov    %esp,%ebp
  8022a3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022a6:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  8022ad:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b6:	83 ec 08             	sub    $0x8,%esp
  8022b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8022bc:	50                   	push   %eax
  8022bd:	e8 6f ff ff ff       	call   802231 <vcprintf>
  8022c2:	83 c4 10             	add    $0x10,%esp
  8022c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022cb:	c9                   	leave  
  8022cc:	c3                   	ret    

008022cd <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022cd:	55                   	push   %ebp
  8022ce:	89 e5                	mov    %esp,%ebp
  8022d0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022d3:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022da:	8b 45 08             	mov    0x8(%ebp),%eax
  8022dd:	c1 e0 08             	shl    $0x8,%eax
  8022e0:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  8022e5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022e8:	83 c0 04             	add    $0x4,%eax
  8022eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022f1:	83 ec 08             	sub    $0x8,%esp
  8022f4:	ff 75 f4             	pushl  -0xc(%ebp)
  8022f7:	50                   	push   %eax
  8022f8:	e8 34 ff ff ff       	call   802231 <vcprintf>
  8022fd:	83 c4 10             	add    $0x10,%esp
  802300:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802303:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  80230a:	07 00 00 

	return cnt;
  80230d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802310:	c9                   	leave  
  802311:	c3                   	ret    

00802312 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802312:	55                   	push   %ebp
  802313:	89 e5                	mov    %esp,%ebp
  802315:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802318:	e8 61 17 00 00       	call   803a7e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80231d:	8d 45 0c             	lea    0xc(%ebp),%eax
  802320:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802323:	8b 45 08             	mov    0x8(%ebp),%eax
  802326:	83 ec 08             	sub    $0x8,%esp
  802329:	ff 75 f4             	pushl  -0xc(%ebp)
  80232c:	50                   	push   %eax
  80232d:	e8 ff fe ff ff       	call   802231 <vcprintf>
  802332:	83 c4 10             	add    $0x10,%esp
  802335:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802338:	e8 5b 17 00 00       	call   803a98 <sys_unlock_cons>
	return cnt;
  80233d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802340:	c9                   	leave  
  802341:	c3                   	ret    

00802342 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802342:	55                   	push   %ebp
  802343:	89 e5                	mov    %esp,%ebp
  802345:	53                   	push   %ebx
  802346:	83 ec 14             	sub    $0x14,%esp
  802349:	8b 45 10             	mov    0x10(%ebp),%eax
  80234c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80234f:	8b 45 14             	mov    0x14(%ebp),%eax
  802352:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802355:	8b 45 18             	mov    0x18(%ebp),%eax
  802358:	ba 00 00 00 00       	mov    $0x0,%edx
  80235d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802360:	77 55                	ja     8023b7 <printnum+0x75>
  802362:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802365:	72 05                	jb     80236c <printnum+0x2a>
  802367:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80236a:	77 4b                	ja     8023b7 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80236c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80236f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802372:	8b 45 18             	mov    0x18(%ebp),%eax
  802375:	ba 00 00 00 00       	mov    $0x0,%edx
  80237a:	52                   	push   %edx
  80237b:	50                   	push   %eax
  80237c:	ff 75 f4             	pushl  -0xc(%ebp)
  80237f:	ff 75 f0             	pushl  -0x10(%ebp)
  802382:	e8 55 27 00 00       	call   804adc <__udivdi3>
  802387:	83 c4 10             	add    $0x10,%esp
  80238a:	83 ec 04             	sub    $0x4,%esp
  80238d:	ff 75 20             	pushl  0x20(%ebp)
  802390:	53                   	push   %ebx
  802391:	ff 75 18             	pushl  0x18(%ebp)
  802394:	52                   	push   %edx
  802395:	50                   	push   %eax
  802396:	ff 75 0c             	pushl  0xc(%ebp)
  802399:	ff 75 08             	pushl  0x8(%ebp)
  80239c:	e8 a1 ff ff ff       	call   802342 <printnum>
  8023a1:	83 c4 20             	add    $0x20,%esp
  8023a4:	eb 1a                	jmp    8023c0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8023a6:	83 ec 08             	sub    $0x8,%esp
  8023a9:	ff 75 0c             	pushl  0xc(%ebp)
  8023ac:	ff 75 20             	pushl  0x20(%ebp)
  8023af:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b2:	ff d0                	call   *%eax
  8023b4:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023b7:	ff 4d 1c             	decl   0x1c(%ebp)
  8023ba:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023be:	7f e6                	jg     8023a6 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023c0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023c3:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023ce:	53                   	push   %ebx
  8023cf:	51                   	push   %ecx
  8023d0:	52                   	push   %edx
  8023d1:	50                   	push   %eax
  8023d2:	e8 15 28 00 00       	call   804bec <__umoddi3>
  8023d7:	83 c4 10             	add    $0x10,%esp
  8023da:	05 54 61 80 00       	add    $0x806154,%eax
  8023df:	8a 00                	mov    (%eax),%al
  8023e1:	0f be c0             	movsbl %al,%eax
  8023e4:	83 ec 08             	sub    $0x8,%esp
  8023e7:	ff 75 0c             	pushl  0xc(%ebp)
  8023ea:	50                   	push   %eax
  8023eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ee:	ff d0                	call   *%eax
  8023f0:	83 c4 10             	add    $0x10,%esp
}
  8023f3:	90                   	nop
  8023f4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023f7:	c9                   	leave  
  8023f8:	c3                   	ret    

008023f9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023f9:	55                   	push   %ebp
  8023fa:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023fc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802400:	7e 1c                	jle    80241e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802402:	8b 45 08             	mov    0x8(%ebp),%eax
  802405:	8b 00                	mov    (%eax),%eax
  802407:	8d 50 08             	lea    0x8(%eax),%edx
  80240a:	8b 45 08             	mov    0x8(%ebp),%eax
  80240d:	89 10                	mov    %edx,(%eax)
  80240f:	8b 45 08             	mov    0x8(%ebp),%eax
  802412:	8b 00                	mov    (%eax),%eax
  802414:	83 e8 08             	sub    $0x8,%eax
  802417:	8b 50 04             	mov    0x4(%eax),%edx
  80241a:	8b 00                	mov    (%eax),%eax
  80241c:	eb 40                	jmp    80245e <getuint+0x65>
	else if (lflag)
  80241e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802422:	74 1e                	je     802442 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802424:	8b 45 08             	mov    0x8(%ebp),%eax
  802427:	8b 00                	mov    (%eax),%eax
  802429:	8d 50 04             	lea    0x4(%eax),%edx
  80242c:	8b 45 08             	mov    0x8(%ebp),%eax
  80242f:	89 10                	mov    %edx,(%eax)
  802431:	8b 45 08             	mov    0x8(%ebp),%eax
  802434:	8b 00                	mov    (%eax),%eax
  802436:	83 e8 04             	sub    $0x4,%eax
  802439:	8b 00                	mov    (%eax),%eax
  80243b:	ba 00 00 00 00       	mov    $0x0,%edx
  802440:	eb 1c                	jmp    80245e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	8b 00                	mov    (%eax),%eax
  802447:	8d 50 04             	lea    0x4(%eax),%edx
  80244a:	8b 45 08             	mov    0x8(%ebp),%eax
  80244d:	89 10                	mov    %edx,(%eax)
  80244f:	8b 45 08             	mov    0x8(%ebp),%eax
  802452:	8b 00                	mov    (%eax),%eax
  802454:	83 e8 04             	sub    $0x4,%eax
  802457:	8b 00                	mov    (%eax),%eax
  802459:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80245e:	5d                   	pop    %ebp
  80245f:	c3                   	ret    

00802460 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802460:	55                   	push   %ebp
  802461:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802463:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802467:	7e 1c                	jle    802485 <getint+0x25>
		return va_arg(*ap, long long);
  802469:	8b 45 08             	mov    0x8(%ebp),%eax
  80246c:	8b 00                	mov    (%eax),%eax
  80246e:	8d 50 08             	lea    0x8(%eax),%edx
  802471:	8b 45 08             	mov    0x8(%ebp),%eax
  802474:	89 10                	mov    %edx,(%eax)
  802476:	8b 45 08             	mov    0x8(%ebp),%eax
  802479:	8b 00                	mov    (%eax),%eax
  80247b:	83 e8 08             	sub    $0x8,%eax
  80247e:	8b 50 04             	mov    0x4(%eax),%edx
  802481:	8b 00                	mov    (%eax),%eax
  802483:	eb 38                	jmp    8024bd <getint+0x5d>
	else if (lflag)
  802485:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802489:	74 1a                	je     8024a5 <getint+0x45>
		return va_arg(*ap, long);
  80248b:	8b 45 08             	mov    0x8(%ebp),%eax
  80248e:	8b 00                	mov    (%eax),%eax
  802490:	8d 50 04             	lea    0x4(%eax),%edx
  802493:	8b 45 08             	mov    0x8(%ebp),%eax
  802496:	89 10                	mov    %edx,(%eax)
  802498:	8b 45 08             	mov    0x8(%ebp),%eax
  80249b:	8b 00                	mov    (%eax),%eax
  80249d:	83 e8 04             	sub    $0x4,%eax
  8024a0:	8b 00                	mov    (%eax),%eax
  8024a2:	99                   	cltd   
  8024a3:	eb 18                	jmp    8024bd <getint+0x5d>
	else
		return va_arg(*ap, int);
  8024a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a8:	8b 00                	mov    (%eax),%eax
  8024aa:	8d 50 04             	lea    0x4(%eax),%edx
  8024ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b0:	89 10                	mov    %edx,(%eax)
  8024b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b5:	8b 00                	mov    (%eax),%eax
  8024b7:	83 e8 04             	sub    $0x4,%eax
  8024ba:	8b 00                	mov    (%eax),%eax
  8024bc:	99                   	cltd   
}
  8024bd:	5d                   	pop    %ebp
  8024be:	c3                   	ret    

008024bf <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024bf:	55                   	push   %ebp
  8024c0:	89 e5                	mov    %esp,%ebp
  8024c2:	56                   	push   %esi
  8024c3:	53                   	push   %ebx
  8024c4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024c7:	eb 17                	jmp    8024e0 <vprintfmt+0x21>
			if (ch == '\0')
  8024c9:	85 db                	test   %ebx,%ebx
  8024cb:	0f 84 c1 03 00 00    	je     802892 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024d1:	83 ec 08             	sub    $0x8,%esp
  8024d4:	ff 75 0c             	pushl  0xc(%ebp)
  8024d7:	53                   	push   %ebx
  8024d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024db:	ff d0                	call   *%eax
  8024dd:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8024e3:	8d 50 01             	lea    0x1(%eax),%edx
  8024e6:	89 55 10             	mov    %edx,0x10(%ebp)
  8024e9:	8a 00                	mov    (%eax),%al
  8024eb:	0f b6 d8             	movzbl %al,%ebx
  8024ee:	83 fb 25             	cmp    $0x25,%ebx
  8024f1:	75 d6                	jne    8024c9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024f3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024f7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024fe:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802505:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80250c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802513:	8b 45 10             	mov    0x10(%ebp),%eax
  802516:	8d 50 01             	lea    0x1(%eax),%edx
  802519:	89 55 10             	mov    %edx,0x10(%ebp)
  80251c:	8a 00                	mov    (%eax),%al
  80251e:	0f b6 d8             	movzbl %al,%ebx
  802521:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802524:	83 f8 5b             	cmp    $0x5b,%eax
  802527:	0f 87 3d 03 00 00    	ja     80286a <vprintfmt+0x3ab>
  80252d:	8b 04 85 78 61 80 00 	mov    0x806178(,%eax,4),%eax
  802534:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802536:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80253a:	eb d7                	jmp    802513 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80253c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802540:	eb d1                	jmp    802513 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802542:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802549:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80254c:	89 d0                	mov    %edx,%eax
  80254e:	c1 e0 02             	shl    $0x2,%eax
  802551:	01 d0                	add    %edx,%eax
  802553:	01 c0                	add    %eax,%eax
  802555:	01 d8                	add    %ebx,%eax
  802557:	83 e8 30             	sub    $0x30,%eax
  80255a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80255d:	8b 45 10             	mov    0x10(%ebp),%eax
  802560:	8a 00                	mov    (%eax),%al
  802562:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802565:	83 fb 2f             	cmp    $0x2f,%ebx
  802568:	7e 3e                	jle    8025a8 <vprintfmt+0xe9>
  80256a:	83 fb 39             	cmp    $0x39,%ebx
  80256d:	7f 39                	jg     8025a8 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80256f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802572:	eb d5                	jmp    802549 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802574:	8b 45 14             	mov    0x14(%ebp),%eax
  802577:	83 c0 04             	add    $0x4,%eax
  80257a:	89 45 14             	mov    %eax,0x14(%ebp)
  80257d:	8b 45 14             	mov    0x14(%ebp),%eax
  802580:	83 e8 04             	sub    $0x4,%eax
  802583:	8b 00                	mov    (%eax),%eax
  802585:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802588:	eb 1f                	jmp    8025a9 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80258a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80258e:	79 83                	jns    802513 <vprintfmt+0x54>
				width = 0;
  802590:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802597:	e9 77 ff ff ff       	jmp    802513 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80259c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8025a3:	e9 6b ff ff ff       	jmp    802513 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8025a8:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025a9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025ad:	0f 89 60 ff ff ff    	jns    802513 <vprintfmt+0x54>
				width = precision, precision = -1;
  8025b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025b9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025c0:	e9 4e ff ff ff       	jmp    802513 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025c5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025c8:	e9 46 ff ff ff       	jmp    802513 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d0:	83 c0 04             	add    $0x4,%eax
  8025d3:	89 45 14             	mov    %eax,0x14(%ebp)
  8025d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d9:	83 e8 04             	sub    $0x4,%eax
  8025dc:	8b 00                	mov    (%eax),%eax
  8025de:	83 ec 08             	sub    $0x8,%esp
  8025e1:	ff 75 0c             	pushl  0xc(%ebp)
  8025e4:	50                   	push   %eax
  8025e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e8:	ff d0                	call   *%eax
  8025ea:	83 c4 10             	add    $0x10,%esp
			break;
  8025ed:	e9 9b 02 00 00       	jmp    80288d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8025f5:	83 c0 04             	add    $0x4,%eax
  8025f8:	89 45 14             	mov    %eax,0x14(%ebp)
  8025fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8025fe:	83 e8 04             	sub    $0x4,%eax
  802601:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802603:	85 db                	test   %ebx,%ebx
  802605:	79 02                	jns    802609 <vprintfmt+0x14a>
				err = -err;
  802607:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802609:	83 fb 64             	cmp    $0x64,%ebx
  80260c:	7f 0b                	jg     802619 <vprintfmt+0x15a>
  80260e:	8b 34 9d c0 5f 80 00 	mov    0x805fc0(,%ebx,4),%esi
  802615:	85 f6                	test   %esi,%esi
  802617:	75 19                	jne    802632 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802619:	53                   	push   %ebx
  80261a:	68 65 61 80 00       	push   $0x806165
  80261f:	ff 75 0c             	pushl  0xc(%ebp)
  802622:	ff 75 08             	pushl  0x8(%ebp)
  802625:	e8 70 02 00 00       	call   80289a <printfmt>
  80262a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80262d:	e9 5b 02 00 00       	jmp    80288d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802632:	56                   	push   %esi
  802633:	68 6e 61 80 00       	push   $0x80616e
  802638:	ff 75 0c             	pushl  0xc(%ebp)
  80263b:	ff 75 08             	pushl  0x8(%ebp)
  80263e:	e8 57 02 00 00       	call   80289a <printfmt>
  802643:	83 c4 10             	add    $0x10,%esp
			break;
  802646:	e9 42 02 00 00       	jmp    80288d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80264b:	8b 45 14             	mov    0x14(%ebp),%eax
  80264e:	83 c0 04             	add    $0x4,%eax
  802651:	89 45 14             	mov    %eax,0x14(%ebp)
  802654:	8b 45 14             	mov    0x14(%ebp),%eax
  802657:	83 e8 04             	sub    $0x4,%eax
  80265a:	8b 30                	mov    (%eax),%esi
  80265c:	85 f6                	test   %esi,%esi
  80265e:	75 05                	jne    802665 <vprintfmt+0x1a6>
				p = "(null)";
  802660:	be 71 61 80 00       	mov    $0x806171,%esi
			if (width > 0 && padc != '-')
  802665:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802669:	7e 6d                	jle    8026d8 <vprintfmt+0x219>
  80266b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80266f:	74 67                	je     8026d8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802671:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802674:	83 ec 08             	sub    $0x8,%esp
  802677:	50                   	push   %eax
  802678:	56                   	push   %esi
  802679:	e8 1e 03 00 00       	call   80299c <strnlen>
  80267e:	83 c4 10             	add    $0x10,%esp
  802681:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802684:	eb 16                	jmp    80269c <vprintfmt+0x1dd>
					putch(padc, putdat);
  802686:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80268a:	83 ec 08             	sub    $0x8,%esp
  80268d:	ff 75 0c             	pushl  0xc(%ebp)
  802690:	50                   	push   %eax
  802691:	8b 45 08             	mov    0x8(%ebp),%eax
  802694:	ff d0                	call   *%eax
  802696:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802699:	ff 4d e4             	decl   -0x1c(%ebp)
  80269c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026a0:	7f e4                	jg     802686 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026a2:	eb 34                	jmp    8026d8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8026a4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8026a8:	74 1c                	je     8026c6 <vprintfmt+0x207>
  8026aa:	83 fb 1f             	cmp    $0x1f,%ebx
  8026ad:	7e 05                	jle    8026b4 <vprintfmt+0x1f5>
  8026af:	83 fb 7e             	cmp    $0x7e,%ebx
  8026b2:	7e 12                	jle    8026c6 <vprintfmt+0x207>
					putch('?', putdat);
  8026b4:	83 ec 08             	sub    $0x8,%esp
  8026b7:	ff 75 0c             	pushl  0xc(%ebp)
  8026ba:	6a 3f                	push   $0x3f
  8026bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bf:	ff d0                	call   *%eax
  8026c1:	83 c4 10             	add    $0x10,%esp
  8026c4:	eb 0f                	jmp    8026d5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026c6:	83 ec 08             	sub    $0x8,%esp
  8026c9:	ff 75 0c             	pushl  0xc(%ebp)
  8026cc:	53                   	push   %ebx
  8026cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d0:	ff d0                	call   *%eax
  8026d2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026d5:	ff 4d e4             	decl   -0x1c(%ebp)
  8026d8:	89 f0                	mov    %esi,%eax
  8026da:	8d 70 01             	lea    0x1(%eax),%esi
  8026dd:	8a 00                	mov    (%eax),%al
  8026df:	0f be d8             	movsbl %al,%ebx
  8026e2:	85 db                	test   %ebx,%ebx
  8026e4:	74 24                	je     80270a <vprintfmt+0x24b>
  8026e6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026ea:	78 b8                	js     8026a4 <vprintfmt+0x1e5>
  8026ec:	ff 4d e0             	decl   -0x20(%ebp)
  8026ef:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026f3:	79 af                	jns    8026a4 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026f5:	eb 13                	jmp    80270a <vprintfmt+0x24b>
				putch(' ', putdat);
  8026f7:	83 ec 08             	sub    $0x8,%esp
  8026fa:	ff 75 0c             	pushl  0xc(%ebp)
  8026fd:	6a 20                	push   $0x20
  8026ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802702:	ff d0                	call   *%eax
  802704:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802707:	ff 4d e4             	decl   -0x1c(%ebp)
  80270a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80270e:	7f e7                	jg     8026f7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802710:	e9 78 01 00 00       	jmp    80288d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802715:	83 ec 08             	sub    $0x8,%esp
  802718:	ff 75 e8             	pushl  -0x18(%ebp)
  80271b:	8d 45 14             	lea    0x14(%ebp),%eax
  80271e:	50                   	push   %eax
  80271f:	e8 3c fd ff ff       	call   802460 <getint>
  802724:	83 c4 10             	add    $0x10,%esp
  802727:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80272a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80272d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802730:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802733:	85 d2                	test   %edx,%edx
  802735:	79 23                	jns    80275a <vprintfmt+0x29b>
				putch('-', putdat);
  802737:	83 ec 08             	sub    $0x8,%esp
  80273a:	ff 75 0c             	pushl  0xc(%ebp)
  80273d:	6a 2d                	push   $0x2d
  80273f:	8b 45 08             	mov    0x8(%ebp),%eax
  802742:	ff d0                	call   *%eax
  802744:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802747:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80274a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80274d:	f7 d8                	neg    %eax
  80274f:	83 d2 00             	adc    $0x0,%edx
  802752:	f7 da                	neg    %edx
  802754:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802757:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80275a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802761:	e9 bc 00 00 00       	jmp    802822 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802766:	83 ec 08             	sub    $0x8,%esp
  802769:	ff 75 e8             	pushl  -0x18(%ebp)
  80276c:	8d 45 14             	lea    0x14(%ebp),%eax
  80276f:	50                   	push   %eax
  802770:	e8 84 fc ff ff       	call   8023f9 <getuint>
  802775:	83 c4 10             	add    $0x10,%esp
  802778:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80277b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80277e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802785:	e9 98 00 00 00       	jmp    802822 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80278a:	83 ec 08             	sub    $0x8,%esp
  80278d:	ff 75 0c             	pushl  0xc(%ebp)
  802790:	6a 58                	push   $0x58
  802792:	8b 45 08             	mov    0x8(%ebp),%eax
  802795:	ff d0                	call   *%eax
  802797:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80279a:	83 ec 08             	sub    $0x8,%esp
  80279d:	ff 75 0c             	pushl  0xc(%ebp)
  8027a0:	6a 58                	push   $0x58
  8027a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a5:	ff d0                	call   *%eax
  8027a7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027aa:	83 ec 08             	sub    $0x8,%esp
  8027ad:	ff 75 0c             	pushl  0xc(%ebp)
  8027b0:	6a 58                	push   $0x58
  8027b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b5:	ff d0                	call   *%eax
  8027b7:	83 c4 10             	add    $0x10,%esp
			break;
  8027ba:	e9 ce 00 00 00       	jmp    80288d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027bf:	83 ec 08             	sub    $0x8,%esp
  8027c2:	ff 75 0c             	pushl  0xc(%ebp)
  8027c5:	6a 30                	push   $0x30
  8027c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ca:	ff d0                	call   *%eax
  8027cc:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027cf:	83 ec 08             	sub    $0x8,%esp
  8027d2:	ff 75 0c             	pushl  0xc(%ebp)
  8027d5:	6a 78                	push   $0x78
  8027d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027da:	ff d0                	call   *%eax
  8027dc:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027df:	8b 45 14             	mov    0x14(%ebp),%eax
  8027e2:	83 c0 04             	add    $0x4,%eax
  8027e5:	89 45 14             	mov    %eax,0x14(%ebp)
  8027e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8027eb:	83 e8 04             	sub    $0x4,%eax
  8027ee:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027f3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027fa:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802801:	eb 1f                	jmp    802822 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802803:	83 ec 08             	sub    $0x8,%esp
  802806:	ff 75 e8             	pushl  -0x18(%ebp)
  802809:	8d 45 14             	lea    0x14(%ebp),%eax
  80280c:	50                   	push   %eax
  80280d:	e8 e7 fb ff ff       	call   8023f9 <getuint>
  802812:	83 c4 10             	add    $0x10,%esp
  802815:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802818:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80281b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802822:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802826:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802829:	83 ec 04             	sub    $0x4,%esp
  80282c:	52                   	push   %edx
  80282d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802830:	50                   	push   %eax
  802831:	ff 75 f4             	pushl  -0xc(%ebp)
  802834:	ff 75 f0             	pushl  -0x10(%ebp)
  802837:	ff 75 0c             	pushl  0xc(%ebp)
  80283a:	ff 75 08             	pushl  0x8(%ebp)
  80283d:	e8 00 fb ff ff       	call   802342 <printnum>
  802842:	83 c4 20             	add    $0x20,%esp
			break;
  802845:	eb 46                	jmp    80288d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802847:	83 ec 08             	sub    $0x8,%esp
  80284a:	ff 75 0c             	pushl  0xc(%ebp)
  80284d:	53                   	push   %ebx
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	ff d0                	call   *%eax
  802853:	83 c4 10             	add    $0x10,%esp
			break;
  802856:	eb 35                	jmp    80288d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802858:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  80285f:	eb 2c                	jmp    80288d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802861:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  802868:	eb 23                	jmp    80288d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80286a:	83 ec 08             	sub    $0x8,%esp
  80286d:	ff 75 0c             	pushl  0xc(%ebp)
  802870:	6a 25                	push   $0x25
  802872:	8b 45 08             	mov    0x8(%ebp),%eax
  802875:	ff d0                	call   *%eax
  802877:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80287a:	ff 4d 10             	decl   0x10(%ebp)
  80287d:	eb 03                	jmp    802882 <vprintfmt+0x3c3>
  80287f:	ff 4d 10             	decl   0x10(%ebp)
  802882:	8b 45 10             	mov    0x10(%ebp),%eax
  802885:	48                   	dec    %eax
  802886:	8a 00                	mov    (%eax),%al
  802888:	3c 25                	cmp    $0x25,%al
  80288a:	75 f3                	jne    80287f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80288c:	90                   	nop
		}
	}
  80288d:	e9 35 fc ff ff       	jmp    8024c7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802892:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802893:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802896:	5b                   	pop    %ebx
  802897:	5e                   	pop    %esi
  802898:	5d                   	pop    %ebp
  802899:	c3                   	ret    

0080289a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80289a:	55                   	push   %ebp
  80289b:	89 e5                	mov    %esp,%ebp
  80289d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8028a0:	8d 45 10             	lea    0x10(%ebp),%eax
  8028a3:	83 c0 04             	add    $0x4,%eax
  8028a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8028ac:	ff 75 f4             	pushl  -0xc(%ebp)
  8028af:	50                   	push   %eax
  8028b0:	ff 75 0c             	pushl  0xc(%ebp)
  8028b3:	ff 75 08             	pushl  0x8(%ebp)
  8028b6:	e8 04 fc ff ff       	call   8024bf <vprintfmt>
  8028bb:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028be:	90                   	nop
  8028bf:	c9                   	leave  
  8028c0:	c3                   	ret    

008028c1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028c1:	55                   	push   %ebp
  8028c2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c7:	8b 40 08             	mov    0x8(%eax),%eax
  8028ca:	8d 50 01             	lea    0x1(%eax),%edx
  8028cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d6:	8b 10                	mov    (%eax),%edx
  8028d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028db:	8b 40 04             	mov    0x4(%eax),%eax
  8028de:	39 c2                	cmp    %eax,%edx
  8028e0:	73 12                	jae    8028f4 <sprintputch+0x33>
		*b->buf++ = ch;
  8028e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e5:	8b 00                	mov    (%eax),%eax
  8028e7:	8d 48 01             	lea    0x1(%eax),%ecx
  8028ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ed:	89 0a                	mov    %ecx,(%edx)
  8028ef:	8b 55 08             	mov    0x8(%ebp),%edx
  8028f2:	88 10                	mov    %dl,(%eax)
}
  8028f4:	90                   	nop
  8028f5:	5d                   	pop    %ebp
  8028f6:	c3                   	ret    

008028f7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028f7:	55                   	push   %ebp
  8028f8:	89 e5                	mov    %esp,%ebp
  8028fa:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802900:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802903:	8b 45 0c             	mov    0xc(%ebp),%eax
  802906:	8d 50 ff             	lea    -0x1(%eax),%edx
  802909:	8b 45 08             	mov    0x8(%ebp),%eax
  80290c:	01 d0                	add    %edx,%eax
  80290e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802911:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802918:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80291c:	74 06                	je     802924 <vsnprintf+0x2d>
  80291e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802922:	7f 07                	jg     80292b <vsnprintf+0x34>
		return -E_INVAL;
  802924:	b8 03 00 00 00       	mov    $0x3,%eax
  802929:	eb 20                	jmp    80294b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80292b:	ff 75 14             	pushl  0x14(%ebp)
  80292e:	ff 75 10             	pushl  0x10(%ebp)
  802931:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802934:	50                   	push   %eax
  802935:	68 c1 28 80 00       	push   $0x8028c1
  80293a:	e8 80 fb ff ff       	call   8024bf <vprintfmt>
  80293f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802942:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802945:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802948:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80294b:	c9                   	leave  
  80294c:	c3                   	ret    

0080294d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80294d:	55                   	push   %ebp
  80294e:	89 e5                	mov    %esp,%ebp
  802950:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802953:	8d 45 10             	lea    0x10(%ebp),%eax
  802956:	83 c0 04             	add    $0x4,%eax
  802959:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80295c:	8b 45 10             	mov    0x10(%ebp),%eax
  80295f:	ff 75 f4             	pushl  -0xc(%ebp)
  802962:	50                   	push   %eax
  802963:	ff 75 0c             	pushl  0xc(%ebp)
  802966:	ff 75 08             	pushl  0x8(%ebp)
  802969:	e8 89 ff ff ff       	call   8028f7 <vsnprintf>
  80296e:	83 c4 10             	add    $0x10,%esp
  802971:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802974:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802977:	c9                   	leave  
  802978:	c3                   	ret    

00802979 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802979:	55                   	push   %ebp
  80297a:	89 e5                	mov    %esp,%ebp
  80297c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80297f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802986:	eb 06                	jmp    80298e <strlen+0x15>
		n++;
  802988:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80298b:	ff 45 08             	incl   0x8(%ebp)
  80298e:	8b 45 08             	mov    0x8(%ebp),%eax
  802991:	8a 00                	mov    (%eax),%al
  802993:	84 c0                	test   %al,%al
  802995:	75 f1                	jne    802988 <strlen+0xf>
		n++;
	return n;
  802997:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80299a:	c9                   	leave  
  80299b:	c3                   	ret    

0080299c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80299c:	55                   	push   %ebp
  80299d:	89 e5                	mov    %esp,%ebp
  80299f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029a9:	eb 09                	jmp    8029b4 <strnlen+0x18>
		n++;
  8029ab:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029ae:	ff 45 08             	incl   0x8(%ebp)
  8029b1:	ff 4d 0c             	decl   0xc(%ebp)
  8029b4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029b8:	74 09                	je     8029c3 <strnlen+0x27>
  8029ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bd:	8a 00                	mov    (%eax),%al
  8029bf:	84 c0                	test   %al,%al
  8029c1:	75 e8                	jne    8029ab <strnlen+0xf>
		n++;
	return n;
  8029c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029c6:	c9                   	leave  
  8029c7:	c3                   	ret    

008029c8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029c8:	55                   	push   %ebp
  8029c9:	89 e5                	mov    %esp,%ebp
  8029cb:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029d4:	90                   	nop
  8029d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d8:	8d 50 01             	lea    0x1(%eax),%edx
  8029db:	89 55 08             	mov    %edx,0x8(%ebp)
  8029de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029e4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029e7:	8a 12                	mov    (%edx),%dl
  8029e9:	88 10                	mov    %dl,(%eax)
  8029eb:	8a 00                	mov    (%eax),%al
  8029ed:	84 c0                	test   %al,%al
  8029ef:	75 e4                	jne    8029d5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029f4:	c9                   	leave  
  8029f5:	c3                   	ret    

008029f6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029f6:	55                   	push   %ebp
  8029f7:	89 e5                	mov    %esp,%ebp
  8029f9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ff:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802a02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a09:	eb 1f                	jmp    802a2a <strncpy+0x34>
		*dst++ = *src;
  802a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0e:	8d 50 01             	lea    0x1(%eax),%edx
  802a11:	89 55 08             	mov    %edx,0x8(%ebp)
  802a14:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a17:	8a 12                	mov    (%edx),%dl
  802a19:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1e:	8a 00                	mov    (%eax),%al
  802a20:	84 c0                	test   %al,%al
  802a22:	74 03                	je     802a27 <strncpy+0x31>
			src++;
  802a24:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a27:	ff 45 fc             	incl   -0x4(%ebp)
  802a2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a2d:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a30:	72 d9                	jb     802a0b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a32:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a35:	c9                   	leave  
  802a36:	c3                   	ret    

00802a37 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a37:	55                   	push   %ebp
  802a38:	89 e5                	mov    %esp,%ebp
  802a3a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a40:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a47:	74 30                	je     802a79 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a49:	eb 16                	jmp    802a61 <strlcpy+0x2a>
			*dst++ = *src++;
  802a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4e:	8d 50 01             	lea    0x1(%eax),%edx
  802a51:	89 55 08             	mov    %edx,0x8(%ebp)
  802a54:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a57:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a5a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a5d:	8a 12                	mov    (%edx),%dl
  802a5f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a61:	ff 4d 10             	decl   0x10(%ebp)
  802a64:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a68:	74 09                	je     802a73 <strlcpy+0x3c>
  802a6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a6d:	8a 00                	mov    (%eax),%al
  802a6f:	84 c0                	test   %al,%al
  802a71:	75 d8                	jne    802a4b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a73:	8b 45 08             	mov    0x8(%ebp),%eax
  802a76:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a79:	8b 55 08             	mov    0x8(%ebp),%edx
  802a7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a7f:	29 c2                	sub    %eax,%edx
  802a81:	89 d0                	mov    %edx,%eax
}
  802a83:	c9                   	leave  
  802a84:	c3                   	ret    

00802a85 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a85:	55                   	push   %ebp
  802a86:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a88:	eb 06                	jmp    802a90 <strcmp+0xb>
		p++, q++;
  802a8a:	ff 45 08             	incl   0x8(%ebp)
  802a8d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a90:	8b 45 08             	mov    0x8(%ebp),%eax
  802a93:	8a 00                	mov    (%eax),%al
  802a95:	84 c0                	test   %al,%al
  802a97:	74 0e                	je     802aa7 <strcmp+0x22>
  802a99:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9c:	8a 10                	mov    (%eax),%dl
  802a9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa1:	8a 00                	mov    (%eax),%al
  802aa3:	38 c2                	cmp    %al,%dl
  802aa5:	74 e3                	je     802a8a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  802aaa:	8a 00                	mov    (%eax),%al
  802aac:	0f b6 d0             	movzbl %al,%edx
  802aaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab2:	8a 00                	mov    (%eax),%al
  802ab4:	0f b6 c0             	movzbl %al,%eax
  802ab7:	29 c2                	sub    %eax,%edx
  802ab9:	89 d0                	mov    %edx,%eax
}
  802abb:	5d                   	pop    %ebp
  802abc:	c3                   	ret    

00802abd <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802ac0:	eb 09                	jmp    802acb <strncmp+0xe>
		n--, p++, q++;
  802ac2:	ff 4d 10             	decl   0x10(%ebp)
  802ac5:	ff 45 08             	incl   0x8(%ebp)
  802ac8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802acb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802acf:	74 17                	je     802ae8 <strncmp+0x2b>
  802ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad4:	8a 00                	mov    (%eax),%al
  802ad6:	84 c0                	test   %al,%al
  802ad8:	74 0e                	je     802ae8 <strncmp+0x2b>
  802ada:	8b 45 08             	mov    0x8(%ebp),%eax
  802add:	8a 10                	mov    (%eax),%dl
  802adf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae2:	8a 00                	mov    (%eax),%al
  802ae4:	38 c2                	cmp    %al,%dl
  802ae6:	74 da                	je     802ac2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802ae8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802aec:	75 07                	jne    802af5 <strncmp+0x38>
		return 0;
  802aee:	b8 00 00 00 00       	mov    $0x0,%eax
  802af3:	eb 14                	jmp    802b09 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802af5:	8b 45 08             	mov    0x8(%ebp),%eax
  802af8:	8a 00                	mov    (%eax),%al
  802afa:	0f b6 d0             	movzbl %al,%edx
  802afd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b00:	8a 00                	mov    (%eax),%al
  802b02:	0f b6 c0             	movzbl %al,%eax
  802b05:	29 c2                	sub    %eax,%edx
  802b07:	89 d0                	mov    %edx,%eax
}
  802b09:	5d                   	pop    %ebp
  802b0a:	c3                   	ret    

00802b0b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b0b:	55                   	push   %ebp
  802b0c:	89 e5                	mov    %esp,%ebp
  802b0e:	83 ec 04             	sub    $0x4,%esp
  802b11:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b14:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b17:	eb 12                	jmp    802b2b <strchr+0x20>
		if (*s == c)
  802b19:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1c:	8a 00                	mov    (%eax),%al
  802b1e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b21:	75 05                	jne    802b28 <strchr+0x1d>
			return (char *) s;
  802b23:	8b 45 08             	mov    0x8(%ebp),%eax
  802b26:	eb 11                	jmp    802b39 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b28:	ff 45 08             	incl   0x8(%ebp)
  802b2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2e:	8a 00                	mov    (%eax),%al
  802b30:	84 c0                	test   %al,%al
  802b32:	75 e5                	jne    802b19 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b34:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b39:	c9                   	leave  
  802b3a:	c3                   	ret    

00802b3b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b3b:	55                   	push   %ebp
  802b3c:	89 e5                	mov    %esp,%ebp
  802b3e:	83 ec 04             	sub    $0x4,%esp
  802b41:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b44:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b47:	eb 0d                	jmp    802b56 <strfind+0x1b>
		if (*s == c)
  802b49:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4c:	8a 00                	mov    (%eax),%al
  802b4e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b51:	74 0e                	je     802b61 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b53:	ff 45 08             	incl   0x8(%ebp)
  802b56:	8b 45 08             	mov    0x8(%ebp),%eax
  802b59:	8a 00                	mov    (%eax),%al
  802b5b:	84 c0                	test   %al,%al
  802b5d:	75 ea                	jne    802b49 <strfind+0xe>
  802b5f:	eb 01                	jmp    802b62 <strfind+0x27>
		if (*s == c)
			break;
  802b61:	90                   	nop
	return (char *) s;
  802b62:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b65:	c9                   	leave  
  802b66:	c3                   	ret    

00802b67 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b67:	55                   	push   %ebp
  802b68:	89 e5                	mov    %esp,%ebp
  802b6a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b70:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b73:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b77:	76 63                	jbe    802bdc <memset+0x75>
		uint64 data_block = c;
  802b79:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b7c:	99                   	cltd   
  802b7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b80:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b89:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b8d:	c1 e0 08             	shl    $0x8,%eax
  802b90:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b93:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b99:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b9c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802ba0:	c1 e0 10             	shl    $0x10,%eax
  802ba3:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ba6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802baf:	89 c2                	mov    %eax,%edx
  802bb1:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb6:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bb9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bbc:	eb 18                	jmp    802bd6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bbe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bc1:	8d 41 08             	lea    0x8(%ecx),%eax
  802bc4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bcd:	89 01                	mov    %eax,(%ecx)
  802bcf:	89 51 04             	mov    %edx,0x4(%ecx)
  802bd2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bd6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bda:	77 e2                	ja     802bbe <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bdc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802be0:	74 23                	je     802c05 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802be2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802be5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802be8:	eb 0e                	jmp    802bf8 <memset+0x91>
			*p8++ = (uint8)c;
  802bea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bed:	8d 50 01             	lea    0x1(%eax),%edx
  802bf0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bf3:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bf6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bf8:	8b 45 10             	mov    0x10(%ebp),%eax
  802bfb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bfe:	89 55 10             	mov    %edx,0x10(%ebp)
  802c01:	85 c0                	test   %eax,%eax
  802c03:	75 e5                	jne    802bea <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802c05:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c08:	c9                   	leave  
  802c09:	c3                   	ret    

00802c0a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c0a:	55                   	push   %ebp
  802c0b:	89 e5                	mov    %esp,%ebp
  802c0d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c13:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c16:	8b 45 08             	mov    0x8(%ebp),%eax
  802c19:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c1c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c20:	76 24                	jbe    802c46 <memcpy+0x3c>
		while(n >= 8){
  802c22:	eb 1c                	jmp    802c40 <memcpy+0x36>
			*d64 = *s64;
  802c24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c27:	8b 50 04             	mov    0x4(%eax),%edx
  802c2a:	8b 00                	mov    (%eax),%eax
  802c2c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c2f:	89 01                	mov    %eax,(%ecx)
  802c31:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c34:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c38:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c3c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c40:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c44:	77 de                	ja     802c24 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c46:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c4a:	74 31                	je     802c7d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c52:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c55:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c58:	eb 16                	jmp    802c70 <memcpy+0x66>
			*d8++ = *s8++;
  802c5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5d:	8d 50 01             	lea    0x1(%eax),%edx
  802c60:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c63:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c66:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c69:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c6c:	8a 12                	mov    (%edx),%dl
  802c6e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c70:	8b 45 10             	mov    0x10(%ebp),%eax
  802c73:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c76:	89 55 10             	mov    %edx,0x10(%ebp)
  802c79:	85 c0                	test   %eax,%eax
  802c7b:	75 dd                	jne    802c5a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c7d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c80:	c9                   	leave  
  802c81:	c3                   	ret    

00802c82 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c82:	55                   	push   %ebp
  802c83:	89 e5                	mov    %esp,%ebp
  802c85:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c8b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c91:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c94:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c97:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c9a:	73 50                	jae    802cec <memmove+0x6a>
  802c9c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c9f:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca2:	01 d0                	add    %edx,%eax
  802ca4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ca7:	76 43                	jbe    802cec <memmove+0x6a>
		s += n;
  802ca9:	8b 45 10             	mov    0x10(%ebp),%eax
  802cac:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802caf:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cb5:	eb 10                	jmp    802cc7 <memmove+0x45>
			*--d = *--s;
  802cb7:	ff 4d f8             	decl   -0x8(%ebp)
  802cba:	ff 4d fc             	decl   -0x4(%ebp)
  802cbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cc0:	8a 10                	mov    (%eax),%dl
  802cc2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cc5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cc7:	8b 45 10             	mov    0x10(%ebp),%eax
  802cca:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ccd:	89 55 10             	mov    %edx,0x10(%ebp)
  802cd0:	85 c0                	test   %eax,%eax
  802cd2:	75 e3                	jne    802cb7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802cd4:	eb 23                	jmp    802cf9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cd6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd9:	8d 50 01             	lea    0x1(%eax),%edx
  802cdc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cdf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ce2:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ce5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802ce8:	8a 12                	mov    (%edx),%dl
  802cea:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802cec:	8b 45 10             	mov    0x10(%ebp),%eax
  802cef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cf2:	89 55 10             	mov    %edx,0x10(%ebp)
  802cf5:	85 c0                	test   %eax,%eax
  802cf7:	75 dd                	jne    802cd6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cf9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cfc:	c9                   	leave  
  802cfd:	c3                   	ret    

00802cfe <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802cfe:	55                   	push   %ebp
  802cff:	89 e5                	mov    %esp,%ebp
  802d01:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802d04:	8b 45 08             	mov    0x8(%ebp),%eax
  802d07:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d0d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d10:	eb 2a                	jmp    802d3c <memcmp+0x3e>
		if (*s1 != *s2)
  802d12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d15:	8a 10                	mov    (%eax),%dl
  802d17:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d1a:	8a 00                	mov    (%eax),%al
  802d1c:	38 c2                	cmp    %al,%dl
  802d1e:	74 16                	je     802d36 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d23:	8a 00                	mov    (%eax),%al
  802d25:	0f b6 d0             	movzbl %al,%edx
  802d28:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d2b:	8a 00                	mov    (%eax),%al
  802d2d:	0f b6 c0             	movzbl %al,%eax
  802d30:	29 c2                	sub    %eax,%edx
  802d32:	89 d0                	mov    %edx,%eax
  802d34:	eb 18                	jmp    802d4e <memcmp+0x50>
		s1++, s2++;
  802d36:	ff 45 fc             	incl   -0x4(%ebp)
  802d39:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d3c:	8b 45 10             	mov    0x10(%ebp),%eax
  802d3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d42:	89 55 10             	mov    %edx,0x10(%ebp)
  802d45:	85 c0                	test   %eax,%eax
  802d47:	75 c9                	jne    802d12 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d49:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d4e:	c9                   	leave  
  802d4f:	c3                   	ret    

00802d50 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d50:	55                   	push   %ebp
  802d51:	89 e5                	mov    %esp,%ebp
  802d53:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d56:	8b 55 08             	mov    0x8(%ebp),%edx
  802d59:	8b 45 10             	mov    0x10(%ebp),%eax
  802d5c:	01 d0                	add    %edx,%eax
  802d5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d61:	eb 15                	jmp    802d78 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d63:	8b 45 08             	mov    0x8(%ebp),%eax
  802d66:	8a 00                	mov    (%eax),%al
  802d68:	0f b6 d0             	movzbl %al,%edx
  802d6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d6e:	0f b6 c0             	movzbl %al,%eax
  802d71:	39 c2                	cmp    %eax,%edx
  802d73:	74 0d                	je     802d82 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d75:	ff 45 08             	incl   0x8(%ebp)
  802d78:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d7e:	72 e3                	jb     802d63 <memfind+0x13>
  802d80:	eb 01                	jmp    802d83 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d82:	90                   	nop
	return (void *) s;
  802d83:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d86:	c9                   	leave  
  802d87:	c3                   	ret    

00802d88 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d88:	55                   	push   %ebp
  802d89:	89 e5                	mov    %esp,%ebp
  802d8b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d8e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d95:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d9c:	eb 03                	jmp    802da1 <strtol+0x19>
		s++;
  802d9e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802da1:	8b 45 08             	mov    0x8(%ebp),%eax
  802da4:	8a 00                	mov    (%eax),%al
  802da6:	3c 20                	cmp    $0x20,%al
  802da8:	74 f4                	je     802d9e <strtol+0x16>
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	8a 00                	mov    (%eax),%al
  802daf:	3c 09                	cmp    $0x9,%al
  802db1:	74 eb                	je     802d9e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802db3:	8b 45 08             	mov    0x8(%ebp),%eax
  802db6:	8a 00                	mov    (%eax),%al
  802db8:	3c 2b                	cmp    $0x2b,%al
  802dba:	75 05                	jne    802dc1 <strtol+0x39>
		s++;
  802dbc:	ff 45 08             	incl   0x8(%ebp)
  802dbf:	eb 13                	jmp    802dd4 <strtol+0x4c>
	else if (*s == '-')
  802dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc4:	8a 00                	mov    (%eax),%al
  802dc6:	3c 2d                	cmp    $0x2d,%al
  802dc8:	75 0a                	jne    802dd4 <strtol+0x4c>
		s++, neg = 1;
  802dca:	ff 45 08             	incl   0x8(%ebp)
  802dcd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802dd4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dd8:	74 06                	je     802de0 <strtol+0x58>
  802dda:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802dde:	75 20                	jne    802e00 <strtol+0x78>
  802de0:	8b 45 08             	mov    0x8(%ebp),%eax
  802de3:	8a 00                	mov    (%eax),%al
  802de5:	3c 30                	cmp    $0x30,%al
  802de7:	75 17                	jne    802e00 <strtol+0x78>
  802de9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dec:	40                   	inc    %eax
  802ded:	8a 00                	mov    (%eax),%al
  802def:	3c 78                	cmp    $0x78,%al
  802df1:	75 0d                	jne    802e00 <strtol+0x78>
		s += 2, base = 16;
  802df3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802df7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802dfe:	eb 28                	jmp    802e28 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802e00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e04:	75 15                	jne    802e1b <strtol+0x93>
  802e06:	8b 45 08             	mov    0x8(%ebp),%eax
  802e09:	8a 00                	mov    (%eax),%al
  802e0b:	3c 30                	cmp    $0x30,%al
  802e0d:	75 0c                	jne    802e1b <strtol+0x93>
		s++, base = 8;
  802e0f:	ff 45 08             	incl   0x8(%ebp)
  802e12:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e19:	eb 0d                	jmp    802e28 <strtol+0xa0>
	else if (base == 0)
  802e1b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e1f:	75 07                	jne    802e28 <strtol+0xa0>
		base = 10;
  802e21:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e28:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2b:	8a 00                	mov    (%eax),%al
  802e2d:	3c 2f                	cmp    $0x2f,%al
  802e2f:	7e 19                	jle    802e4a <strtol+0xc2>
  802e31:	8b 45 08             	mov    0x8(%ebp),%eax
  802e34:	8a 00                	mov    (%eax),%al
  802e36:	3c 39                	cmp    $0x39,%al
  802e38:	7f 10                	jg     802e4a <strtol+0xc2>
			dig = *s - '0';
  802e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3d:	8a 00                	mov    (%eax),%al
  802e3f:	0f be c0             	movsbl %al,%eax
  802e42:	83 e8 30             	sub    $0x30,%eax
  802e45:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e48:	eb 42                	jmp    802e8c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4d:	8a 00                	mov    (%eax),%al
  802e4f:	3c 60                	cmp    $0x60,%al
  802e51:	7e 19                	jle    802e6c <strtol+0xe4>
  802e53:	8b 45 08             	mov    0x8(%ebp),%eax
  802e56:	8a 00                	mov    (%eax),%al
  802e58:	3c 7a                	cmp    $0x7a,%al
  802e5a:	7f 10                	jg     802e6c <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5f:	8a 00                	mov    (%eax),%al
  802e61:	0f be c0             	movsbl %al,%eax
  802e64:	83 e8 57             	sub    $0x57,%eax
  802e67:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e6a:	eb 20                	jmp    802e8c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6f:	8a 00                	mov    (%eax),%al
  802e71:	3c 40                	cmp    $0x40,%al
  802e73:	7e 39                	jle    802eae <strtol+0x126>
  802e75:	8b 45 08             	mov    0x8(%ebp),%eax
  802e78:	8a 00                	mov    (%eax),%al
  802e7a:	3c 5a                	cmp    $0x5a,%al
  802e7c:	7f 30                	jg     802eae <strtol+0x126>
			dig = *s - 'A' + 10;
  802e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e81:	8a 00                	mov    (%eax),%al
  802e83:	0f be c0             	movsbl %al,%eax
  802e86:	83 e8 37             	sub    $0x37,%eax
  802e89:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8f:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e92:	7d 19                	jge    802ead <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e94:	ff 45 08             	incl   0x8(%ebp)
  802e97:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e9a:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e9e:	89 c2                	mov    %eax,%edx
  802ea0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea3:	01 d0                	add    %edx,%eax
  802ea5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802ea8:	e9 7b ff ff ff       	jmp    802e28 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802ead:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802eae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802eb2:	74 08                	je     802ebc <strtol+0x134>
		*endptr = (char *) s;
  802eb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb7:	8b 55 08             	mov    0x8(%ebp),%edx
  802eba:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ebc:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ec0:	74 07                	je     802ec9 <strtol+0x141>
  802ec2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ec5:	f7 d8                	neg    %eax
  802ec7:	eb 03                	jmp    802ecc <strtol+0x144>
  802ec9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ecc:	c9                   	leave  
  802ecd:	c3                   	ret    

00802ece <ltostr>:

void
ltostr(long value, char *str)
{
  802ece:	55                   	push   %ebp
  802ecf:	89 e5                	mov    %esp,%ebp
  802ed1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ed4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802edb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ee2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ee6:	79 13                	jns    802efb <ltostr+0x2d>
	{
		neg = 1;
  802ee8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802eef:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ef2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ef5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802ef8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802efb:	8b 45 08             	mov    0x8(%ebp),%eax
  802efe:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802f03:	99                   	cltd   
  802f04:	f7 f9                	idiv   %ecx
  802f06:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f09:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f0c:	8d 50 01             	lea    0x1(%eax),%edx
  802f0f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f12:	89 c2                	mov    %eax,%edx
  802f14:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f17:	01 d0                	add    %edx,%eax
  802f19:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f1c:	83 c2 30             	add    $0x30,%edx
  802f1f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f21:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f24:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f29:	f7 e9                	imul   %ecx
  802f2b:	c1 fa 02             	sar    $0x2,%edx
  802f2e:	89 c8                	mov    %ecx,%eax
  802f30:	c1 f8 1f             	sar    $0x1f,%eax
  802f33:	29 c2                	sub    %eax,%edx
  802f35:	89 d0                	mov    %edx,%eax
  802f37:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f3a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f3e:	75 bb                	jne    802efb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f40:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f4a:	48                   	dec    %eax
  802f4b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f4e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f52:	74 3d                	je     802f91 <ltostr+0xc3>
		start = 1 ;
  802f54:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f5b:	eb 34                	jmp    802f91 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f5d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f60:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f63:	01 d0                	add    %edx,%eax
  802f65:	8a 00                	mov    (%eax),%al
  802f67:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f70:	01 c2                	add    %eax,%edx
  802f72:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f75:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f78:	01 c8                	add    %ecx,%eax
  802f7a:	8a 00                	mov    (%eax),%al
  802f7c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f7e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f81:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f84:	01 c2                	add    %eax,%edx
  802f86:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f89:	88 02                	mov    %al,(%edx)
		start++ ;
  802f8b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f8e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f91:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f94:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f97:	7c c4                	jl     802f5d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f99:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9f:	01 d0                	add    %edx,%eax
  802fa1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802fa4:	90                   	nop
  802fa5:	c9                   	leave  
  802fa6:	c3                   	ret    

00802fa7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802fa7:	55                   	push   %ebp
  802fa8:	89 e5                	mov    %esp,%ebp
  802faa:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fad:	ff 75 08             	pushl  0x8(%ebp)
  802fb0:	e8 c4 f9 ff ff       	call   802979 <strlen>
  802fb5:	83 c4 04             	add    $0x4,%esp
  802fb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fbb:	ff 75 0c             	pushl  0xc(%ebp)
  802fbe:	e8 b6 f9 ff ff       	call   802979 <strlen>
  802fc3:	83 c4 04             	add    $0x4,%esp
  802fc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fc9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fd0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fd7:	eb 17                	jmp    802ff0 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fd9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fdc:	8b 45 10             	mov    0x10(%ebp),%eax
  802fdf:	01 c2                	add    %eax,%edx
  802fe1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe7:	01 c8                	add    %ecx,%eax
  802fe9:	8a 00                	mov    (%eax),%al
  802feb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fed:	ff 45 fc             	incl   -0x4(%ebp)
  802ff0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ff3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ff6:	7c e1                	jl     802fd9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802ff8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802fff:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  803006:	eb 1f                	jmp    803027 <strcconcat+0x80>
		final[s++] = str2[i] ;
  803008:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80300b:	8d 50 01             	lea    0x1(%eax),%edx
  80300e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803011:	89 c2                	mov    %eax,%edx
  803013:	8b 45 10             	mov    0x10(%ebp),%eax
  803016:	01 c2                	add    %eax,%edx
  803018:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80301b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80301e:	01 c8                	add    %ecx,%eax
  803020:	8a 00                	mov    (%eax),%al
  803022:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803024:	ff 45 f8             	incl   -0x8(%ebp)
  803027:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80302a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80302d:	7c d9                	jl     803008 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80302f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803032:	8b 45 10             	mov    0x10(%ebp),%eax
  803035:	01 d0                	add    %edx,%eax
  803037:	c6 00 00             	movb   $0x0,(%eax)
}
  80303a:	90                   	nop
  80303b:	c9                   	leave  
  80303c:	c3                   	ret    

0080303d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80303d:	55                   	push   %ebp
  80303e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803040:	8b 45 14             	mov    0x14(%ebp),%eax
  803043:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803049:	8b 45 14             	mov    0x14(%ebp),%eax
  80304c:	8b 00                	mov    (%eax),%eax
  80304e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803055:	8b 45 10             	mov    0x10(%ebp),%eax
  803058:	01 d0                	add    %edx,%eax
  80305a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803060:	eb 0c                	jmp    80306e <strsplit+0x31>
			*string++ = 0;
  803062:	8b 45 08             	mov    0x8(%ebp),%eax
  803065:	8d 50 01             	lea    0x1(%eax),%edx
  803068:	89 55 08             	mov    %edx,0x8(%ebp)
  80306b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80306e:	8b 45 08             	mov    0x8(%ebp),%eax
  803071:	8a 00                	mov    (%eax),%al
  803073:	84 c0                	test   %al,%al
  803075:	74 18                	je     80308f <strsplit+0x52>
  803077:	8b 45 08             	mov    0x8(%ebp),%eax
  80307a:	8a 00                	mov    (%eax),%al
  80307c:	0f be c0             	movsbl %al,%eax
  80307f:	50                   	push   %eax
  803080:	ff 75 0c             	pushl  0xc(%ebp)
  803083:	e8 83 fa ff ff       	call   802b0b <strchr>
  803088:	83 c4 08             	add    $0x8,%esp
  80308b:	85 c0                	test   %eax,%eax
  80308d:	75 d3                	jne    803062 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80308f:	8b 45 08             	mov    0x8(%ebp),%eax
  803092:	8a 00                	mov    (%eax),%al
  803094:	84 c0                	test   %al,%al
  803096:	74 5a                	je     8030f2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803098:	8b 45 14             	mov    0x14(%ebp),%eax
  80309b:	8b 00                	mov    (%eax),%eax
  80309d:	83 f8 0f             	cmp    $0xf,%eax
  8030a0:	75 07                	jne    8030a9 <strsplit+0x6c>
		{
			return 0;
  8030a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8030a7:	eb 66                	jmp    80310f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8030ac:	8b 00                	mov    (%eax),%eax
  8030ae:	8d 48 01             	lea    0x1(%eax),%ecx
  8030b1:	8b 55 14             	mov    0x14(%ebp),%edx
  8030b4:	89 0a                	mov    %ecx,(%edx)
  8030b6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8030c0:	01 c2                	add    %eax,%edx
  8030c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030c7:	eb 03                	jmp    8030cc <strsplit+0x8f>
			string++;
  8030c9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8030cf:	8a 00                	mov    (%eax),%al
  8030d1:	84 c0                	test   %al,%al
  8030d3:	74 8b                	je     803060 <strsplit+0x23>
  8030d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d8:	8a 00                	mov    (%eax),%al
  8030da:	0f be c0             	movsbl %al,%eax
  8030dd:	50                   	push   %eax
  8030de:	ff 75 0c             	pushl  0xc(%ebp)
  8030e1:	e8 25 fa ff ff       	call   802b0b <strchr>
  8030e6:	83 c4 08             	add    $0x8,%esp
  8030e9:	85 c0                	test   %eax,%eax
  8030eb:	74 dc                	je     8030c9 <strsplit+0x8c>
			string++;
	}
  8030ed:	e9 6e ff ff ff       	jmp    803060 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030f2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8030f6:	8b 00                	mov    (%eax),%eax
  8030f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030ff:	8b 45 10             	mov    0x10(%ebp),%eax
  803102:	01 d0                	add    %edx,%eax
  803104:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80310a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80310f:	c9                   	leave  
  803110:	c3                   	ret    

00803111 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803111:	55                   	push   %ebp
  803112:	89 e5                	mov    %esp,%ebp
  803114:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  803117:	8b 45 08             	mov    0x8(%ebp),%eax
  80311a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80311d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803124:	eb 4a                	jmp    803170 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803126:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803129:	8b 45 08             	mov    0x8(%ebp),%eax
  80312c:	01 c2                	add    %eax,%edx
  80312e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803131:	8b 45 0c             	mov    0xc(%ebp),%eax
  803134:	01 c8                	add    %ecx,%eax
  803136:	8a 00                	mov    (%eax),%al
  803138:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80313a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803140:	01 d0                	add    %edx,%eax
  803142:	8a 00                	mov    (%eax),%al
  803144:	3c 40                	cmp    $0x40,%al
  803146:	7e 25                	jle    80316d <str2lower+0x5c>
  803148:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80314b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80314e:	01 d0                	add    %edx,%eax
  803150:	8a 00                	mov    (%eax),%al
  803152:	3c 5a                	cmp    $0x5a,%al
  803154:	7f 17                	jg     80316d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803156:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803159:	8b 45 08             	mov    0x8(%ebp),%eax
  80315c:	01 d0                	add    %edx,%eax
  80315e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803161:	8b 55 08             	mov    0x8(%ebp),%edx
  803164:	01 ca                	add    %ecx,%edx
  803166:	8a 12                	mov    (%edx),%dl
  803168:	83 c2 20             	add    $0x20,%edx
  80316b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80316d:	ff 45 fc             	incl   -0x4(%ebp)
  803170:	ff 75 0c             	pushl  0xc(%ebp)
  803173:	e8 01 f8 ff ff       	call   802979 <strlen>
  803178:	83 c4 04             	add    $0x4,%esp
  80317b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80317e:	7f a6                	jg     803126 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803180:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803183:	c9                   	leave  
  803184:	c3                   	ret    

00803185 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803185:	55                   	push   %ebp
  803186:	89 e5                	mov    %esp,%ebp
  803188:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80318b:	a1 10 70 80 00       	mov    0x807010,%eax
  803190:	85 c0                	test   %eax,%eax
  803192:	74 2d                	je     8031c1 <uheap_init+0x3c>
	{
		buddy_init();
  803194:	e8 e9 0d 00 00       	call   803f82 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803199:	e8 93 0c 00 00       	call   803e31 <sys_get_uheap_strategy>
  80319e:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  8031a3:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  8031aa:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031ad:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  8031b4:	00 00 80 
		__firstTimeFlag = 0;
  8031b7:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  8031be:	00 00 00 
	}
}
  8031c1:	90                   	nop
  8031c2:	c9                   	leave  
  8031c3:	c3                   	ret    

008031c4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8031c4:	55                   	push   %ebp
  8031c5:	89 e5                	mov    %esp,%ebp
  8031c7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8031ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8031cd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8031d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8031d3:	05 00 00 00 80       	add    $0x80000000,%eax
  8031d8:	c1 e8 0c             	shr    $0xc,%eax
  8031db:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8031de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031e1:	c9                   	leave  
  8031e2:	c3                   	ret    

008031e3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8031e3:	55                   	push   %ebp
  8031e4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8031e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8031e9:	05 00 00 08 00       	add    $0x80000,%eax
  8031ee:	c1 e0 0c             	shl    $0xc,%eax
}
  8031f1:	5d                   	pop    %ebp
  8031f2:	c3                   	ret    

008031f3 <uremgap>:

void uremgap(uint32 curgap)
{
  8031f3:	55                   	push   %ebp
  8031f4:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8031f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8031f9:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803200:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803205:	74 1d                	je     803224 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  803207:	8b 45 08             	mov    0x8(%ebp),%eax
  80320a:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803211:	8b 55 08             	mov    0x8(%ebp),%edx
  803214:	8b 14 95 a0 73 ac 00 	mov    0xac73a0(,%edx,4),%edx
  80321b:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
  803222:	eb 0f                	jmp    803233 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803224:	8b 45 08             	mov    0x8(%ebp),%eax
  803227:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80322e:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  803233:	8b 45 08             	mov    0x8(%ebp),%eax
  803236:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80323d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803242:	74 1d                	je     803261 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803244:	8b 45 08             	mov    0x8(%ebp),%eax
  803247:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80324e:	8b 55 08             	mov    0x8(%ebp),%edx
  803251:	8b 14 95 80 73 a4 00 	mov    0xa47380(,%edx,4),%edx
  803258:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
  80325f:	eb 0f                	jmp    803270 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803261:	8b 45 08             	mov    0x8(%ebp),%eax
  803264:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80326b:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  803270:	8b 45 08             	mov    0x8(%ebp),%eax
  803273:	c7 04 85 80 73 a4 00 	movl   $0xa0000000,0xa47380(,%eax,4)
  80327a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80327e:	8b 45 08             	mov    0x8(%ebp),%eax
  803281:	c7 04 85 a0 73 ac 00 	movl   $0xa0000000,0xac73a0(,%eax,4)
  803288:	00 00 00 a0 
}
  80328c:	90                   	nop
  80328d:	5d                   	pop    %ebp
  80328e:	c3                   	ret    

0080328f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  80328f:	55                   	push   %ebp
  803290:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  803292:	8b 45 0c             	mov    0xc(%ebp),%eax
  803295:	8b 55 08             	mov    0x8(%ebp),%edx
  803298:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)

    if (idxafter == UMAXXING)
  80329f:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8032a6:	75 1a                	jne    8032c2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8032a8:	8b 15 08 70 80 00    	mov    0x807008,%edx
  8032ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032b1:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        UFirstGap = curgap;
  8032b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032bb:	a3 08 70 80 00       	mov    %eax,0x807008
  8032c0:	eb 21                	jmp    8032e3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8032c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c5:	8b 14 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%edx
  8032cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032cf:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        unext[idxafter] = curgap;
  8032d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8032d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032dc:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8032e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032e6:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8032ed:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032f2:	74 16                	je     80330a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8032f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032f7:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8032fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  803301:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803308:	eb 08                	jmp    803312 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80330a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80330d:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  803312:	90                   	nop
  803313:	5d                   	pop    %ebp
  803314:	c3                   	ret    

00803315 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803315:	55                   	push   %ebp
  803316:	89 e5                	mov    %esp,%ebp
  803318:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80331b:	83 ec 0c             	sub    $0xc,%esp
  80331e:	68 00 10 00 00       	push   $0x1000
  803323:	e8 7b 00 00 00       	call   8033a3 <malloc>
  803328:	83 c4 10             	add    $0x10,%esp
  80332b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80332e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803332:	75 07                	jne    80333b <create_buddy_space+0x26>
  803334:	b8 00 00 00 00       	mov    $0x0,%eax
  803339:	eb 22                	jmp    80335d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80333b:	83 ec 0c             	sub    $0xc,%esp
  80333e:	ff 75 f4             	pushl  -0xc(%ebp)
  803341:	e8 7e fe ff ff       	call   8031c4 <ugetindex>
  803346:	83 c4 10             	add    $0x10,%esp
  803349:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80334c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80334f:	c7 04 85 c0 73 b4 00 	movl   $0x1,0xb473c0(,%eax,4)
  803356:	01 00 00 00 
	return va;
  80335a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80335d:	c9                   	leave  
  80335e:	c3                   	ret    

0080335f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80335f:	55                   	push   %ebp
  803360:	89 e5                	mov    %esp,%ebp
  803362:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  803365:	8b 45 08             	mov    0x8(%ebp),%eax
  803368:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80336b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803373:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  803376:	ff 75 08             	pushl  0x8(%ebp)
  803379:	e8 46 fe ff ff       	call   8031c4 <ugetindex>
  80337e:	83 c4 04             	add    $0x4,%esp
  803381:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  803384:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803387:	c7 04 85 c0 73 b4 00 	movl   $0x0,0xb473c0(,%eax,4)
  80338e:	00 00 00 00 
	free(va);
  803392:	83 ec 0c             	sub    $0xc,%esp
  803395:	ff 75 08             	pushl  0x8(%ebp)
  803398:	e8 50 02 00 00       	call   8035ed <free>
  80339d:	83 c4 10             	add    $0x10,%esp
}
  8033a0:	90                   	nop
  8033a1:	c9                   	leave  
  8033a2:	c3                   	ret    

008033a3 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8033a3:	55                   	push   %ebp
  8033a4:	89 e5                	mov    %esp,%ebp
  8033a6:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033a9:	e8 d7 fd ff ff       	call   803185 <uheap_init>
	if (size == 0) return NULL ;
  8033ae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033b2:	75 0a                	jne    8033be <malloc+0x1b>
  8033b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8033b9:	e9 2d 02 00 00       	jmp    8035eb <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8033be:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c1:	83 c0 0a             	add    $0xa,%eax
  8033c4:	3d 00 08 00 00       	cmp    $0x800,%eax
  8033c9:	77 13                	ja     8033de <malloc+0x3b>
  8033cb:	83 ec 0c             	sub    $0xc,%esp
  8033ce:	ff 75 08             	pushl  0x8(%ebp)
  8033d1:	e8 66 0c 00 00       	call   80403c <alloc_block>
  8033d6:	83 c4 10             	add    $0x10,%esp
  8033d9:	e9 0d 02 00 00       	jmp    8035eb <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8033de:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8033e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8033e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033eb:	01 d0                	add    %edx,%eax
  8033ed:	48                   	dec    %eax
  8033ee:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8033f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8033f9:	f7 75 ec             	divl   -0x14(%ebp)
  8033fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ff:	29 d0                	sub    %edx,%eax
  803401:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803404:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80340b:	76 0a                	jbe    803417 <malloc+0x74>
  80340d:	b8 00 00 00 00       	mov    $0x0,%eax
  803412:	e9 d4 01 00 00       	jmp    8035eb <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  803417:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80341e:	a1 08 70 80 00       	mov    0x807008,%eax
  803423:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803426:	eb 4b                	jmp    803473 <malloc+0xd0>
	{
		if(usz[cur] == size){
  803428:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80342b:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803432:	3b 45 08             	cmp    0x8(%ebp),%eax
  803435:	75 08                	jne    80343f <malloc+0x9c>
			mx = cur;
  803437:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80343a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80343d:	eb 3d                	jmp    80347c <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80343f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803446:	74 18                	je     803460 <malloc+0xbd>
  803448:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80344b:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803452:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803455:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80345c:	39 c2                	cmp    %eax,%edx
  80345e:	73 06                	jae    803466 <malloc+0xc3>
  803460:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803463:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803466:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803469:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803470:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803473:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80347a:	75 ac                	jne    803428 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80347c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803483:	0f 84 a3 00 00 00    	je     80352c <malloc+0x189>
  803489:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80348c:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803493:	3b 45 08             	cmp    0x8(%ebp),%eax
  803496:	0f 86 90 00 00 00    	jbe    80352c <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  80349c:	83 ec 0c             	sub    $0xc,%esp
  80349f:	ff 75 f0             	pushl  -0x10(%ebp)
  8034a2:	e8 3c fd ff ff       	call   8031e3 <ugetaddr>
  8034a7:	83 c4 10             	add    $0x10,%esp
  8034aa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8034ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b0:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034b7:	2b 45 08             	sub    0x8(%ebp),%eax
  8034ba:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8034bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8034c0:	c1 e8 0c             	shr    $0xc,%eax
  8034c3:	89 c2                	mov    %eax,%edx
  8034c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c8:	01 d0                	add    %edx,%eax
  8034ca:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8034cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034d0:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8034d7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8034da:	83 ec 0c             	sub    $0xc,%esp
  8034dd:	ff 75 f0             	pushl  -0x10(%ebp)
  8034e0:	e8 0e fd ff ff       	call   8031f3 <uremgap>
  8034e5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8034ee:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		usz[newadd] = newsz;
  8034f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034f8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034fb:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uaddgap(prv, newadd);
  803502:	83 ec 08             	sub    $0x8,%esp
  803505:	ff 75 dc             	pushl  -0x24(%ebp)
  803508:	ff 75 d8             	pushl  -0x28(%ebp)
  80350b:	e8 7f fd ff ff       	call   80328f <uaddgap>
  803510:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803513:	83 ec 08             	sub    $0x8,%esp
  803516:	ff 75 08             	pushl  0x8(%ebp)
  803519:	ff 75 e4             	pushl  -0x1c(%ebp)
  80351c:	e8 45 0a 00 00       	call   803f66 <sys_allocate_user_mem>
  803521:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803524:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803527:	e9 bf 00 00 00       	jmp    8035eb <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80352c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803533:	74 51                	je     803586 <malloc+0x1e3>
  803535:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803538:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80353f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803542:	75 42                	jne    803586 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  803544:	83 ec 0c             	sub    $0xc,%esp
  803547:	ff 75 f0             	pushl  -0x10(%ebp)
  80354a:	e8 94 fc ff ff       	call   8031e3 <ugetaddr>
  80354f:	83 c4 10             	add    $0x10,%esp
  803552:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803555:	83 ec 0c             	sub    $0xc,%esp
  803558:	ff 75 f0             	pushl  -0x10(%ebp)
  80355b:	e8 93 fc ff ff       	call   8031f3 <uremgap>
  803560:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803563:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803566:	8b 55 08             	mov    0x8(%ebp),%edx
  803569:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803570:	83 ec 08             	sub    $0x8,%esp
  803573:	ff 75 08             	pushl  0x8(%ebp)
  803576:	ff 75 d4             	pushl  -0x2c(%ebp)
  803579:	e8 e8 09 00 00       	call   803f66 <sys_allocate_user_mem>
  80357e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803581:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803584:	eb 65                	jmp    8035eb <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803586:	a1 54 72 94 00       	mov    0x947254,%eax
  80358b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803590:	29 c2                	sub    %eax,%edx
  803592:	89 d0                	mov    %edx,%eax
  803594:	3b 45 08             	cmp    0x8(%ebp),%eax
  803597:	73 07                	jae    8035a0 <malloc+0x1fd>
  803599:	b8 00 00 00 00       	mov    $0x0,%eax
  80359e:	eb 4b                	jmp    8035eb <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8035a0:	a1 54 72 94 00       	mov    0x947254,%eax
  8035a5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8035a8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035ab:	83 ec 0c             	sub    $0xc,%esp
  8035ae:	50                   	push   %eax
  8035af:	e8 10 fc ff ff       	call   8031c4 <ugetindex>
  8035b4:	83 c4 10             	add    $0x10,%esp
  8035b7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8035ba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8035c0:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uheapPageAllocBreak += size;
  8035c7:	8b 15 54 72 94 00    	mov    0x947254,%edx
  8035cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8035d0:	01 d0                	add    %edx,%eax
  8035d2:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  8035d7:	83 ec 08             	sub    $0x8,%esp
  8035da:	ff 75 08             	pushl  0x8(%ebp)
  8035dd:	ff 75 d0             	pushl  -0x30(%ebp)
  8035e0:	e8 81 09 00 00       	call   803f66 <sys_allocate_user_mem>
  8035e5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8035e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8035eb:	c9                   	leave  
  8035ec:	c3                   	ret    

008035ed <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8035ed:	55                   	push   %ebp
  8035ee:	89 e5                	mov    %esp,%ebp
  8035f0:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8035f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8035f6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8035f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035fc:	85 c0                	test   %eax,%eax
  8035fe:	0f 89 fd 01 00 00    	jns    803801 <free+0x214>
  803604:	a1 54 72 94 00       	mov    0x947254,%eax
  803609:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80360c:	0f 83 ef 01 00 00    	jae    803801 <free+0x214>
  803612:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803616:	0f 84 e5 01 00 00    	je     803801 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80361c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80361f:	50                   	push   %eax
  803620:	e8 9f fb ff ff       	call   8031c4 <ugetindex>
  803625:	83 c4 04             	add    $0x4,%esp
  803628:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80362b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80362e:	8b 04 85 c0 73 b4 00 	mov    0xb473c0(,%eax,4),%eax
  803635:	85 c0                	test   %eax,%eax
  803637:	74 13                	je     80364c <free+0x5f>
		free_block(virtual_address);
  803639:	83 ec 0c             	sub    $0xc,%esp
  80363c:	ff 75 08             	pushl  0x8(%ebp)
  80363f:	e8 ae 0e 00 00       	call   8044f2 <free_block>
  803644:	83 c4 10             	add    $0x10,%esp
		return;
  803647:	e9 b9 01 00 00       	jmp    803805 <free+0x218>
	}
	uint32 size = usz[index];
  80364c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80364f:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803656:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803659:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80365c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80365f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803666:	a1 08 70 80 00       	mov    0x807008,%eax
  80366b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80366e:	eb 1b                	jmp    80368b <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803670:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803673:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803676:	73 1e                	jae    803696 <free+0xa9>
  803678:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80367b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80367e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803681:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803688:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80368b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803692:	75 dc                	jne    803670 <free+0x83>
  803694:	eb 01                	jmp    803697 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803696:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803697:	83 ec 08             	sub    $0x8,%esp
  80369a:	ff 75 e0             	pushl  -0x20(%ebp)
  80369d:	ff 75 f0             	pushl  -0x10(%ebp)
  8036a0:	e8 ea fb ff ff       	call   80328f <uaddgap>
  8036a5:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8036a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ab:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8036b2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8036b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036b8:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8036bf:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8036c2:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8036c9:	74 55                	je     803720 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8036cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ce:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8036d5:	c1 e8 0c             	shr    $0xc,%eax
  8036d8:	89 c2                	mov    %eax,%edx
  8036da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036dd:	01 d0                	add    %edx,%eax
  8036df:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036e2:	75 3c                	jne    803720 <free+0x133>
			usz[cur] += usz[nxt];
  8036e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036e7:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  8036ee:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036f1:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8036f8:	01 c2                	add    %eax,%edx
  8036fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036fd:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[nxt] = 0;
  803704:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803707:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  80370e:	00 00 00 00 
			uremgap(nxt);
  803712:	83 ec 0c             	sub    $0xc,%esp
  803715:	ff 75 dc             	pushl  -0x24(%ebp)
  803718:	e8 d6 fa ff ff       	call   8031f3 <uremgap>
  80371d:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803720:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803727:	74 5b                	je     803784 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803729:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80372c:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803733:	c1 e8 0c             	shr    $0xc,%eax
  803736:	89 c2                	mov    %eax,%edx
  803738:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80373b:	01 d0                	add    %edx,%eax
  80373d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803740:	75 42                	jne    803784 <free+0x197>
			usz[prv] += usz[cur];
  803742:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803745:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  80374c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80374f:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803756:	01 c2                	add    %eax,%edx
  803758:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80375b:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[cur] = 0;
  803762:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803765:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  80376c:	00 00 00 00 
			uremgap(cur);
  803770:	83 ec 0c             	sub    $0xc,%esp
  803773:	ff 75 e0             	pushl  -0x20(%ebp)
  803776:	e8 78 fa ff ff       	call   8031f3 <uremgap>
  80377b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80377e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803781:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803784:	83 ec 08             	sub    $0x8,%esp
  803787:	ff 75 e4             	pushl  -0x1c(%ebp)
  80378a:	ff 75 ec             	pushl  -0x14(%ebp)
  80378d:	e8 b8 07 00 00       	call   803f4a <sys_free_user_mem>
  803792:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803795:	eb 5c                	jmp    8037f3 <free+0x206>
		uint32 tmp = ULastGap;
  803797:	a1 0c 70 80 00       	mov    0x80700c,%eax
  80379c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80379f:	83 ec 0c             	sub    $0xc,%esp
  8037a2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037a5:	e8 39 fa ff ff       	call   8031e3 <ugetaddr>
  8037aa:	83 c4 10             	add    $0x10,%esp
  8037ad:	89 c2                	mov    %eax,%edx
  8037af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037b2:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8037b9:	01 c2                	add    %eax,%edx
  8037bb:	a1 54 72 94 00       	mov    0x947254,%eax
  8037c0:	39 c2                	cmp    %eax,%edx
  8037c2:	75 40                	jne    803804 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8037c4:	83 ec 0c             	sub    $0xc,%esp
  8037c7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037ca:	e8 14 fa ff ff       	call   8031e3 <ugetaddr>
  8037cf:	83 c4 10             	add    $0x10,%esp
  8037d2:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  8037d7:	83 ec 0c             	sub    $0xc,%esp
  8037da:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037dd:	e8 11 fa ff ff       	call   8031f3 <uremgap>
  8037e2:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8037e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037e8:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  8037ef:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8037f3:	a1 0c 70 80 00       	mov    0x80700c,%eax
  8037f8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8037fd:	75 98                	jne    803797 <free+0x1aa>
  8037ff:	eb 04                	jmp    803805 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803801:	90                   	nop
  803802:	eb 01                	jmp    803805 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803804:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803805:	c9                   	leave  
  803806:	c3                   	ret    

00803807 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803807:	55                   	push   %ebp
  803808:	89 e5                	mov    %esp,%ebp
  80380a:	83 ec 38             	sub    $0x38,%esp
  80380d:	8b 45 10             	mov    0x10(%ebp),%eax
  803810:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803813:	e8 6d f9 ff ff       	call   803185 <uheap_init>
	if (size == 0) return NULL ;
  803818:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80381c:	75 0a                	jne    803828 <smalloc+0x21>
  80381e:	b8 00 00 00 00       	mov    $0x0,%eax
  803823:	e9 93 00 00 00       	jmp    8038bb <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803828:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80382f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803832:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803835:	01 d0                	add    %edx,%eax
  803837:	48                   	dec    %eax
  803838:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80383b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80383e:	ba 00 00 00 00       	mov    $0x0,%edx
  803843:	f7 75 f4             	divl   -0xc(%ebp)
  803846:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803849:	29 d0                	sub    %edx,%eax
  80384b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80384e:	83 ec 0c             	sub    $0xc,%esp
  803851:	ff 75 ec             	pushl  -0x14(%ebp)
  803854:	e8 4a fb ff ff       	call   8033a3 <malloc>
  803859:	83 c4 10             	add    $0x10,%esp
  80385c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80385f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803863:	75 07                	jne    80386c <smalloc+0x65>
  803865:	b8 00 00 00 00       	mov    $0x0,%eax
  80386a:	eb 4f                	jmp    8038bb <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80386c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803870:	ff 75 e8             	pushl  -0x18(%ebp)
  803873:	50                   	push   %eax
  803874:	ff 75 0c             	pushl  0xc(%ebp)
  803877:	ff 75 08             	pushl  0x8(%ebp)
  80387a:	e8 87 03 00 00       	call   803c06 <sys_create_shared_object>
  80387f:	83 c4 10             	add    $0x10,%esp
  803882:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  803885:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803889:	7f 15                	jg     8038a0 <smalloc+0x99>
		free(va);
  80388b:	83 ec 0c             	sub    $0xc,%esp
  80388e:	ff 75 e8             	pushl  -0x18(%ebp)
  803891:	e8 57 fd ff ff       	call   8035ed <free>
  803896:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803899:	b8 00 00 00 00       	mov    $0x0,%eax
  80389e:	eb 1b                	jmp    8038bb <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8038a0:	83 ec 0c             	sub    $0xc,%esp
  8038a3:	ff 75 e8             	pushl  -0x18(%ebp)
  8038a6:	e8 19 f9 ff ff       	call   8031c4 <ugetindex>
  8038ab:	83 c4 10             	add    $0x10,%esp
  8038ae:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8038b1:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  8038b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8038bb:	c9                   	leave  
  8038bc:	c3                   	ret    

008038bd <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8038bd:	55                   	push   %ebp
  8038be:	89 e5                	mov    %esp,%ebp
  8038c0:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8038c3:	e8 bd f8 ff ff       	call   803185 <uheap_init>
	//==============================================================
	int size = 0;
  8038c8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8038cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8038d2:	83 ec 04             	sub    $0x4,%esp
  8038d5:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8038d8:	52                   	push   %edx
  8038d9:	ff 75 0c             	pushl  0xc(%ebp)
  8038dc:	50                   	push   %eax
  8038dd:	e8 4e 03 00 00       	call   803c30 <sys_get_share_info>
  8038e2:	83 c4 10             	add    $0x10,%esp
  8038e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8038e8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8038ec:	7f 0a                	jg     8038f8 <sget+0x3b>
  8038ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8038f3:	e9 91 00 00 00       	jmp    803989 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8038f8:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8038ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803902:	89 c2                	mov    %eax,%edx
  803904:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803907:	01 d0                	add    %edx,%eax
  803909:	48                   	dec    %eax
  80390a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80390d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803910:	ba 00 00 00 00       	mov    $0x0,%edx
  803915:	f7 75 f0             	divl   -0x10(%ebp)
  803918:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80391b:	29 d0                	sub    %edx,%eax
  80391d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803920:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803923:	83 ec 0c             	sub    $0xc,%esp
  803926:	50                   	push   %eax
  803927:	e8 77 fa ff ff       	call   8033a3 <malloc>
  80392c:	83 c4 10             	add    $0x10,%esp
  80392f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803932:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803936:	75 07                	jne    80393f <sget+0x82>
  803938:	b8 00 00 00 00       	mov    $0x0,%eax
  80393d:	eb 4a                	jmp    803989 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80393f:	83 ec 08             	sub    $0x8,%esp
  803942:	ff 75 e8             	pushl  -0x18(%ebp)
  803945:	ff 75 f4             	pushl  -0xc(%ebp)
  803948:	e8 01 03 00 00       	call   803c4e <sys_get_shared_object>
  80394d:	83 c4 10             	add    $0x10,%esp
  803950:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  803953:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803957:	74 15                	je     80396e <sget+0xb1>
		free(va);
  803959:	83 ec 0c             	sub    $0xc,%esp
  80395c:	ff 75 e8             	pushl  -0x18(%ebp)
  80395f:	e8 89 fc ff ff       	call   8035ed <free>
  803964:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803967:	b8 00 00 00 00       	mov    $0x0,%eax
  80396c:	eb 1b                	jmp    803989 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80396e:	83 ec 0c             	sub    $0xc,%esp
  803971:	ff 75 e8             	pushl  -0x18(%ebp)
  803974:	e8 4b f8 ff ff       	call   8031c4 <ugetindex>
  803979:	83 c4 10             	add    $0x10,%esp
  80397c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80397f:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  803986:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803989:	c9                   	leave  
  80398a:	c3                   	ret    

0080398b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80398b:	55                   	push   %ebp
  80398c:	89 e5                	mov    %esp,%ebp
  80398e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  803991:	8b 45 08             	mov    0x8(%ebp),%eax
  803994:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803997:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80399a:	85 c0                	test   %eax,%eax
  80399c:	79 6b                	jns    803a09 <sfree+0x7e>
  80399e:	a1 54 72 94 00       	mov    0x947254,%eax
  8039a3:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8039a6:	73 61                	jae    803a09 <sfree+0x7e>
  8039a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039ab:	25 ff 0f 00 00       	and    $0xfff,%eax
  8039b0:	85 c0                	test   %eax,%eax
  8039b2:	75 55                	jne    803a09 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8039b4:	ff 75 08             	pushl  0x8(%ebp)
  8039b7:	e8 08 f8 ff ff       	call   8031c4 <ugetindex>
  8039bc:	83 c4 04             	add    $0x4,%esp
  8039bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8039c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039c5:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039cc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8039cf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8039d3:	74 37                	je     803a0c <sfree+0x81>
  8039d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8039d8:	83 ec 08             	sub    $0x8,%esp
  8039db:	ff 75 08             	pushl  0x8(%ebp)
  8039de:	50                   	push   %eax
  8039df:	e8 87 02 00 00       	call   803c6b <sys_delete_shared_object>
  8039e4:	83 c4 10             	add    $0x10,%esp
  8039e7:	85 c0                	test   %eax,%eax
  8039e9:	75 21                	jne    803a0c <sfree+0x81>
	Shared_ID[i]=0;
  8039eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039ee:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  8039f5:	00 00 00 00 
	free(virtual_address);
  8039f9:	83 ec 0c             	sub    $0xc,%esp
  8039fc:	ff 75 08             	pushl  0x8(%ebp)
  8039ff:	e8 e9 fb ff ff       	call   8035ed <free>
  803a04:	83 c4 10             	add    $0x10,%esp
  803a07:	eb 04                	jmp    803a0d <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803a09:	90                   	nop
  803a0a:	eb 01                	jmp    803a0d <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803a0c:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  803a0d:	c9                   	leave  
  803a0e:	c3                   	ret    

00803a0f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803a0f:	55                   	push   %ebp
  803a10:	89 e5                	mov    %esp,%ebp
  803a12:	57                   	push   %edi
  803a13:	56                   	push   %esi
  803a14:	53                   	push   %ebx
  803a15:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803a18:	8b 45 08             	mov    0x8(%ebp),%eax
  803a1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a1e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a21:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a24:	8b 7d 18             	mov    0x18(%ebp),%edi
  803a27:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803a2a:	cd 30                	int    $0x30
  803a2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803a2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803a32:	83 c4 10             	add    $0x10,%esp
  803a35:	5b                   	pop    %ebx
  803a36:	5e                   	pop    %esi
  803a37:	5f                   	pop    %edi
  803a38:	5d                   	pop    %ebp
  803a39:	c3                   	ret    

00803a3a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803a3a:	55                   	push   %ebp
  803a3b:	89 e5                	mov    %esp,%ebp
  803a3d:	83 ec 04             	sub    $0x4,%esp
  803a40:	8b 45 10             	mov    0x10(%ebp),%eax
  803a43:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803a46:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a49:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  803a50:	6a 00                	push   $0x0
  803a52:	51                   	push   %ecx
  803a53:	52                   	push   %edx
  803a54:	ff 75 0c             	pushl  0xc(%ebp)
  803a57:	50                   	push   %eax
  803a58:	6a 00                	push   $0x0
  803a5a:	e8 b0 ff ff ff       	call   803a0f <syscall>
  803a5f:	83 c4 18             	add    $0x18,%esp
}
  803a62:	90                   	nop
  803a63:	c9                   	leave  
  803a64:	c3                   	ret    

00803a65 <sys_cgetc>:

int
sys_cgetc(void)
{
  803a65:	55                   	push   %ebp
  803a66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803a68:	6a 00                	push   $0x0
  803a6a:	6a 00                	push   $0x0
  803a6c:	6a 00                	push   $0x0
  803a6e:	6a 00                	push   $0x0
  803a70:	6a 00                	push   $0x0
  803a72:	6a 02                	push   $0x2
  803a74:	e8 96 ff ff ff       	call   803a0f <syscall>
  803a79:	83 c4 18             	add    $0x18,%esp
}
  803a7c:	c9                   	leave  
  803a7d:	c3                   	ret    

00803a7e <sys_lock_cons>:

void sys_lock_cons(void)
{
  803a7e:	55                   	push   %ebp
  803a7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803a81:	6a 00                	push   $0x0
  803a83:	6a 00                	push   $0x0
  803a85:	6a 00                	push   $0x0
  803a87:	6a 00                	push   $0x0
  803a89:	6a 00                	push   $0x0
  803a8b:	6a 03                	push   $0x3
  803a8d:	e8 7d ff ff ff       	call   803a0f <syscall>
  803a92:	83 c4 18             	add    $0x18,%esp
}
  803a95:	90                   	nop
  803a96:	c9                   	leave  
  803a97:	c3                   	ret    

00803a98 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803a98:	55                   	push   %ebp
  803a99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803a9b:	6a 00                	push   $0x0
  803a9d:	6a 00                	push   $0x0
  803a9f:	6a 00                	push   $0x0
  803aa1:	6a 00                	push   $0x0
  803aa3:	6a 00                	push   $0x0
  803aa5:	6a 04                	push   $0x4
  803aa7:	e8 63 ff ff ff       	call   803a0f <syscall>
  803aac:	83 c4 18             	add    $0x18,%esp
}
  803aaf:	90                   	nop
  803ab0:	c9                   	leave  
  803ab1:	c3                   	ret    

00803ab2 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803ab2:	55                   	push   %ebp
  803ab3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803ab5:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ab8:	8b 45 08             	mov    0x8(%ebp),%eax
  803abb:	6a 00                	push   $0x0
  803abd:	6a 00                	push   $0x0
  803abf:	6a 00                	push   $0x0
  803ac1:	52                   	push   %edx
  803ac2:	50                   	push   %eax
  803ac3:	6a 08                	push   $0x8
  803ac5:	e8 45 ff ff ff       	call   803a0f <syscall>
  803aca:	83 c4 18             	add    $0x18,%esp
}
  803acd:	c9                   	leave  
  803ace:	c3                   	ret    

00803acf <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803acf:	55                   	push   %ebp
  803ad0:	89 e5                	mov    %esp,%ebp
  803ad2:	56                   	push   %esi
  803ad3:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803ad4:	8b 75 18             	mov    0x18(%ebp),%esi
  803ad7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803ada:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803add:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae3:	56                   	push   %esi
  803ae4:	53                   	push   %ebx
  803ae5:	51                   	push   %ecx
  803ae6:	52                   	push   %edx
  803ae7:	50                   	push   %eax
  803ae8:	6a 09                	push   $0x9
  803aea:	e8 20 ff ff ff       	call   803a0f <syscall>
  803aef:	83 c4 18             	add    $0x18,%esp
}
  803af2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803af5:	5b                   	pop    %ebx
  803af6:	5e                   	pop    %esi
  803af7:	5d                   	pop    %ebp
  803af8:	c3                   	ret    

00803af9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803af9:	55                   	push   %ebp
  803afa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803afc:	6a 00                	push   $0x0
  803afe:	6a 00                	push   $0x0
  803b00:	6a 00                	push   $0x0
  803b02:	6a 00                	push   $0x0
  803b04:	ff 75 08             	pushl  0x8(%ebp)
  803b07:	6a 0a                	push   $0xa
  803b09:	e8 01 ff ff ff       	call   803a0f <syscall>
  803b0e:	83 c4 18             	add    $0x18,%esp
}
  803b11:	c9                   	leave  
  803b12:	c3                   	ret    

00803b13 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803b13:	55                   	push   %ebp
  803b14:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803b16:	6a 00                	push   $0x0
  803b18:	6a 00                	push   $0x0
  803b1a:	6a 00                	push   $0x0
  803b1c:	ff 75 0c             	pushl  0xc(%ebp)
  803b1f:	ff 75 08             	pushl  0x8(%ebp)
  803b22:	6a 0b                	push   $0xb
  803b24:	e8 e6 fe ff ff       	call   803a0f <syscall>
  803b29:	83 c4 18             	add    $0x18,%esp
}
  803b2c:	c9                   	leave  
  803b2d:	c3                   	ret    

00803b2e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803b2e:	55                   	push   %ebp
  803b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803b31:	6a 00                	push   $0x0
  803b33:	6a 00                	push   $0x0
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	6a 00                	push   $0x0
  803b3b:	6a 0c                	push   $0xc
  803b3d:	e8 cd fe ff ff       	call   803a0f <syscall>
  803b42:	83 c4 18             	add    $0x18,%esp
}
  803b45:	c9                   	leave  
  803b46:	c3                   	ret    

00803b47 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803b47:	55                   	push   %ebp
  803b48:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803b4a:	6a 00                	push   $0x0
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 00                	push   $0x0
  803b52:	6a 00                	push   $0x0
  803b54:	6a 0d                	push   $0xd
  803b56:	e8 b4 fe ff ff       	call   803a0f <syscall>
  803b5b:	83 c4 18             	add    $0x18,%esp
}
  803b5e:	c9                   	leave  
  803b5f:	c3                   	ret    

00803b60 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803b60:	55                   	push   %ebp
  803b61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803b63:	6a 00                	push   $0x0
  803b65:	6a 00                	push   $0x0
  803b67:	6a 00                	push   $0x0
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 00                	push   $0x0
  803b6d:	6a 0e                	push   $0xe
  803b6f:	e8 9b fe ff ff       	call   803a0f <syscall>
  803b74:	83 c4 18             	add    $0x18,%esp
}
  803b77:	c9                   	leave  
  803b78:	c3                   	ret    

00803b79 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803b79:	55                   	push   %ebp
  803b7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803b7c:	6a 00                	push   $0x0
  803b7e:	6a 00                	push   $0x0
  803b80:	6a 00                	push   $0x0
  803b82:	6a 00                	push   $0x0
  803b84:	6a 00                	push   $0x0
  803b86:	6a 0f                	push   $0xf
  803b88:	e8 82 fe ff ff       	call   803a0f <syscall>
  803b8d:	83 c4 18             	add    $0x18,%esp
}
  803b90:	c9                   	leave  
  803b91:	c3                   	ret    

00803b92 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803b92:	55                   	push   %ebp
  803b93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803b95:	6a 00                	push   $0x0
  803b97:	6a 00                	push   $0x0
  803b99:	6a 00                	push   $0x0
  803b9b:	6a 00                	push   $0x0
  803b9d:	ff 75 08             	pushl  0x8(%ebp)
  803ba0:	6a 10                	push   $0x10
  803ba2:	e8 68 fe ff ff       	call   803a0f <syscall>
  803ba7:	83 c4 18             	add    $0x18,%esp
}
  803baa:	c9                   	leave  
  803bab:	c3                   	ret    

00803bac <sys_scarce_memory>:

void sys_scarce_memory()
{
  803bac:	55                   	push   %ebp
  803bad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803baf:	6a 00                	push   $0x0
  803bb1:	6a 00                	push   $0x0
  803bb3:	6a 00                	push   $0x0
  803bb5:	6a 00                	push   $0x0
  803bb7:	6a 00                	push   $0x0
  803bb9:	6a 11                	push   $0x11
  803bbb:	e8 4f fe ff ff       	call   803a0f <syscall>
  803bc0:	83 c4 18             	add    $0x18,%esp
}
  803bc3:	90                   	nop
  803bc4:	c9                   	leave  
  803bc5:	c3                   	ret    

00803bc6 <sys_cputc>:

void
sys_cputc(const char c)
{
  803bc6:	55                   	push   %ebp
  803bc7:	89 e5                	mov    %esp,%ebp
  803bc9:	83 ec 04             	sub    $0x4,%esp
  803bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  803bcf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803bd2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803bd6:	6a 00                	push   $0x0
  803bd8:	6a 00                	push   $0x0
  803bda:	6a 00                	push   $0x0
  803bdc:	6a 00                	push   $0x0
  803bde:	50                   	push   %eax
  803bdf:	6a 01                	push   $0x1
  803be1:	e8 29 fe ff ff       	call   803a0f <syscall>
  803be6:	83 c4 18             	add    $0x18,%esp
}
  803be9:	90                   	nop
  803bea:	c9                   	leave  
  803beb:	c3                   	ret    

00803bec <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803bec:	55                   	push   %ebp
  803bed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803bef:	6a 00                	push   $0x0
  803bf1:	6a 00                	push   $0x0
  803bf3:	6a 00                	push   $0x0
  803bf5:	6a 00                	push   $0x0
  803bf7:	6a 00                	push   $0x0
  803bf9:	6a 14                	push   $0x14
  803bfb:	e8 0f fe ff ff       	call   803a0f <syscall>
  803c00:	83 c4 18             	add    $0x18,%esp
}
  803c03:	90                   	nop
  803c04:	c9                   	leave  
  803c05:	c3                   	ret    

00803c06 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803c06:	55                   	push   %ebp
  803c07:	89 e5                	mov    %esp,%ebp
  803c09:	83 ec 04             	sub    $0x4,%esp
  803c0c:	8b 45 10             	mov    0x10(%ebp),%eax
  803c0f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803c12:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c15:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c19:	8b 45 08             	mov    0x8(%ebp),%eax
  803c1c:	6a 00                	push   $0x0
  803c1e:	51                   	push   %ecx
  803c1f:	52                   	push   %edx
  803c20:	ff 75 0c             	pushl  0xc(%ebp)
  803c23:	50                   	push   %eax
  803c24:	6a 15                	push   $0x15
  803c26:	e8 e4 fd ff ff       	call   803a0f <syscall>
  803c2b:	83 c4 18             	add    $0x18,%esp
}
  803c2e:	c9                   	leave  
  803c2f:	c3                   	ret    

00803c30 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803c30:	55                   	push   %ebp
  803c31:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803c33:	8b 55 10             	mov    0x10(%ebp),%edx
  803c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  803c39:	6a 00                	push   $0x0
  803c3b:	6a 00                	push   $0x0
  803c3d:	52                   	push   %edx
  803c3e:	50                   	push   %eax
  803c3f:	ff 75 08             	pushl  0x8(%ebp)
  803c42:	6a 16                	push   $0x16
  803c44:	e8 c6 fd ff ff       	call   803a0f <syscall>
  803c49:	83 c4 18             	add    $0x18,%esp
}
  803c4c:	c9                   	leave  
  803c4d:	c3                   	ret    

00803c4e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803c4e:	55                   	push   %ebp
  803c4f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803c51:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c54:	8b 45 08             	mov    0x8(%ebp),%eax
  803c57:	6a 00                	push   $0x0
  803c59:	6a 00                	push   $0x0
  803c5b:	6a 00                	push   $0x0
  803c5d:	52                   	push   %edx
  803c5e:	50                   	push   %eax
  803c5f:	6a 17                	push   $0x17
  803c61:	e8 a9 fd ff ff       	call   803a0f <syscall>
  803c66:	83 c4 18             	add    $0x18,%esp
}
  803c69:	c9                   	leave  
  803c6a:	c3                   	ret    

00803c6b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803c6b:	55                   	push   %ebp
  803c6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803c6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c71:	8b 45 08             	mov    0x8(%ebp),%eax
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	6a 00                	push   $0x0
  803c7a:	52                   	push   %edx
  803c7b:	50                   	push   %eax
  803c7c:	6a 18                	push   $0x18
  803c7e:	e8 8c fd ff ff       	call   803a0f <syscall>
  803c83:	83 c4 18             	add    $0x18,%esp
}
  803c86:	c9                   	leave  
  803c87:	c3                   	ret    

00803c88 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803c88:	55                   	push   %ebp
  803c89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  803c8e:	6a 00                	push   $0x0
  803c90:	ff 75 14             	pushl  0x14(%ebp)
  803c93:	ff 75 10             	pushl  0x10(%ebp)
  803c96:	ff 75 0c             	pushl  0xc(%ebp)
  803c99:	50                   	push   %eax
  803c9a:	6a 19                	push   $0x19
  803c9c:	e8 6e fd ff ff       	call   803a0f <syscall>
  803ca1:	83 c4 18             	add    $0x18,%esp
}
  803ca4:	c9                   	leave  
  803ca5:	c3                   	ret    

00803ca6 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803ca6:	55                   	push   %ebp
  803ca7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  803cac:	6a 00                	push   $0x0
  803cae:	6a 00                	push   $0x0
  803cb0:	6a 00                	push   $0x0
  803cb2:	6a 00                	push   $0x0
  803cb4:	50                   	push   %eax
  803cb5:	6a 1a                	push   $0x1a
  803cb7:	e8 53 fd ff ff       	call   803a0f <syscall>
  803cbc:	83 c4 18             	add    $0x18,%esp
}
  803cbf:	90                   	nop
  803cc0:	c9                   	leave  
  803cc1:	c3                   	ret    

00803cc2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803cc2:	55                   	push   %ebp
  803cc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc8:	6a 00                	push   $0x0
  803cca:	6a 00                	push   $0x0
  803ccc:	6a 00                	push   $0x0
  803cce:	6a 00                	push   $0x0
  803cd0:	50                   	push   %eax
  803cd1:	6a 1b                	push   $0x1b
  803cd3:	e8 37 fd ff ff       	call   803a0f <syscall>
  803cd8:	83 c4 18             	add    $0x18,%esp
}
  803cdb:	c9                   	leave  
  803cdc:	c3                   	ret    

00803cdd <sys_getenvid>:

int32 sys_getenvid(void)
{
  803cdd:	55                   	push   %ebp
  803cde:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803ce0:	6a 00                	push   $0x0
  803ce2:	6a 00                	push   $0x0
  803ce4:	6a 00                	push   $0x0
  803ce6:	6a 00                	push   $0x0
  803ce8:	6a 00                	push   $0x0
  803cea:	6a 05                	push   $0x5
  803cec:	e8 1e fd ff ff       	call   803a0f <syscall>
  803cf1:	83 c4 18             	add    $0x18,%esp
}
  803cf4:	c9                   	leave  
  803cf5:	c3                   	ret    

00803cf6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803cf6:	55                   	push   %ebp
  803cf7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803cf9:	6a 00                	push   $0x0
  803cfb:	6a 00                	push   $0x0
  803cfd:	6a 00                	push   $0x0
  803cff:	6a 00                	push   $0x0
  803d01:	6a 00                	push   $0x0
  803d03:	6a 06                	push   $0x6
  803d05:	e8 05 fd ff ff       	call   803a0f <syscall>
  803d0a:	83 c4 18             	add    $0x18,%esp
}
  803d0d:	c9                   	leave  
  803d0e:	c3                   	ret    

00803d0f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803d0f:	55                   	push   %ebp
  803d10:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803d12:	6a 00                	push   $0x0
  803d14:	6a 00                	push   $0x0
  803d16:	6a 00                	push   $0x0
  803d18:	6a 00                	push   $0x0
  803d1a:	6a 00                	push   $0x0
  803d1c:	6a 07                	push   $0x7
  803d1e:	e8 ec fc ff ff       	call   803a0f <syscall>
  803d23:	83 c4 18             	add    $0x18,%esp
}
  803d26:	c9                   	leave  
  803d27:	c3                   	ret    

00803d28 <sys_exit_env>:


void sys_exit_env(void)
{
  803d28:	55                   	push   %ebp
  803d29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803d2b:	6a 00                	push   $0x0
  803d2d:	6a 00                	push   $0x0
  803d2f:	6a 00                	push   $0x0
  803d31:	6a 00                	push   $0x0
  803d33:	6a 00                	push   $0x0
  803d35:	6a 1c                	push   $0x1c
  803d37:	e8 d3 fc ff ff       	call   803a0f <syscall>
  803d3c:	83 c4 18             	add    $0x18,%esp
}
  803d3f:	90                   	nop
  803d40:	c9                   	leave  
  803d41:	c3                   	ret    

00803d42 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803d42:	55                   	push   %ebp
  803d43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803d45:	6a 00                	push   $0x0
  803d47:	6a 00                	push   $0x0
  803d49:	ff 75 10             	pushl  0x10(%ebp)
  803d4c:	ff 75 0c             	pushl  0xc(%ebp)
  803d4f:	ff 75 08             	pushl  0x8(%ebp)
  803d52:	6a 13                	push   $0x13
  803d54:	e8 b6 fc ff ff       	call   803a0f <syscall>
  803d59:	83 c4 18             	add    $0x18,%esp
	return ;
  803d5c:	90                   	nop
}
  803d5d:	c9                   	leave  
  803d5e:	c3                   	ret    

00803d5f <sys_rcr2>:
uint32 sys_rcr2()
{
  803d5f:	55                   	push   %ebp
  803d60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803d62:	6a 00                	push   $0x0
  803d64:	6a 00                	push   $0x0
  803d66:	6a 00                	push   $0x0
  803d68:	6a 00                	push   $0x0
  803d6a:	6a 00                	push   $0x0
  803d6c:	6a 1e                	push   $0x1e
  803d6e:	e8 9c fc ff ff       	call   803a0f <syscall>
  803d73:	83 c4 18             	add    $0x18,%esp
}
  803d76:	c9                   	leave  
  803d77:	c3                   	ret    

00803d78 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803d78:	55                   	push   %ebp
  803d79:	89 e5                	mov    %esp,%ebp
  803d7b:	83 ec 04             	sub    $0x4,%esp
  803d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  803d81:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803d84:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803d88:	6a 00                	push   $0x0
  803d8a:	6a 00                	push   $0x0
  803d8c:	6a 00                	push   $0x0
  803d8e:	6a 00                	push   $0x0
  803d90:	50                   	push   %eax
  803d91:	6a 1f                	push   $0x1f
  803d93:	e8 77 fc ff ff       	call   803a0f <syscall>
  803d98:	83 c4 18             	add    $0x18,%esp
	return ;
  803d9b:	90                   	nop
}
  803d9c:	c9                   	leave  
  803d9d:	c3                   	ret    

00803d9e <rsttst>:
void rsttst()
{
  803d9e:	55                   	push   %ebp
  803d9f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803da1:	6a 00                	push   $0x0
  803da3:	6a 00                	push   $0x0
  803da5:	6a 00                	push   $0x0
  803da7:	6a 00                	push   $0x0
  803da9:	6a 00                	push   $0x0
  803dab:	6a 21                	push   $0x21
  803dad:	e8 5d fc ff ff       	call   803a0f <syscall>
  803db2:	83 c4 18             	add    $0x18,%esp
	return ;
  803db5:	90                   	nop
}
  803db6:	c9                   	leave  
  803db7:	c3                   	ret    

00803db8 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803db8:	55                   	push   %ebp
  803db9:	89 e5                	mov    %esp,%ebp
  803dbb:	83 ec 04             	sub    $0x4,%esp
  803dbe:	8b 45 14             	mov    0x14(%ebp),%eax
  803dc1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803dc4:	8b 55 18             	mov    0x18(%ebp),%edx
  803dc7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803dcb:	52                   	push   %edx
  803dcc:	50                   	push   %eax
  803dcd:	ff 75 10             	pushl  0x10(%ebp)
  803dd0:	ff 75 0c             	pushl  0xc(%ebp)
  803dd3:	ff 75 08             	pushl  0x8(%ebp)
  803dd6:	6a 20                	push   $0x20
  803dd8:	e8 32 fc ff ff       	call   803a0f <syscall>
  803ddd:	83 c4 18             	add    $0x18,%esp
	return ;
  803de0:	90                   	nop
}
  803de1:	c9                   	leave  
  803de2:	c3                   	ret    

00803de3 <chktst>:
void chktst(uint32 n)
{
  803de3:	55                   	push   %ebp
  803de4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803de6:	6a 00                	push   $0x0
  803de8:	6a 00                	push   $0x0
  803dea:	6a 00                	push   $0x0
  803dec:	6a 00                	push   $0x0
  803dee:	ff 75 08             	pushl  0x8(%ebp)
  803df1:	6a 22                	push   $0x22
  803df3:	e8 17 fc ff ff       	call   803a0f <syscall>
  803df8:	83 c4 18             	add    $0x18,%esp
	return ;
  803dfb:	90                   	nop
}
  803dfc:	c9                   	leave  
  803dfd:	c3                   	ret    

00803dfe <inctst>:

void inctst()
{
  803dfe:	55                   	push   %ebp
  803dff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803e01:	6a 00                	push   $0x0
  803e03:	6a 00                	push   $0x0
  803e05:	6a 00                	push   $0x0
  803e07:	6a 00                	push   $0x0
  803e09:	6a 00                	push   $0x0
  803e0b:	6a 23                	push   $0x23
  803e0d:	e8 fd fb ff ff       	call   803a0f <syscall>
  803e12:	83 c4 18             	add    $0x18,%esp
	return ;
  803e15:	90                   	nop
}
  803e16:	c9                   	leave  
  803e17:	c3                   	ret    

00803e18 <gettst>:
uint32 gettst()
{
  803e18:	55                   	push   %ebp
  803e19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803e1b:	6a 00                	push   $0x0
  803e1d:	6a 00                	push   $0x0
  803e1f:	6a 00                	push   $0x0
  803e21:	6a 00                	push   $0x0
  803e23:	6a 00                	push   $0x0
  803e25:	6a 24                	push   $0x24
  803e27:	e8 e3 fb ff ff       	call   803a0f <syscall>
  803e2c:	83 c4 18             	add    $0x18,%esp
}
  803e2f:	c9                   	leave  
  803e30:	c3                   	ret    

00803e31 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803e31:	55                   	push   %ebp
  803e32:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803e34:	6a 00                	push   $0x0
  803e36:	6a 00                	push   $0x0
  803e38:	6a 00                	push   $0x0
  803e3a:	6a 00                	push   $0x0
  803e3c:	6a 00                	push   $0x0
  803e3e:	6a 25                	push   $0x25
  803e40:	e8 ca fb ff ff       	call   803a0f <syscall>
  803e45:	83 c4 18             	add    $0x18,%esp
  803e48:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  803e4d:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  803e52:	c9                   	leave  
  803e53:	c3                   	ret    

00803e54 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803e54:	55                   	push   %ebp
  803e55:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803e57:	8b 45 08             	mov    0x8(%ebp),%eax
  803e5a:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803e5f:	6a 00                	push   $0x0
  803e61:	6a 00                	push   $0x0
  803e63:	6a 00                	push   $0x0
  803e65:	6a 00                	push   $0x0
  803e67:	ff 75 08             	pushl  0x8(%ebp)
  803e6a:	6a 26                	push   $0x26
  803e6c:	e8 9e fb ff ff       	call   803a0f <syscall>
  803e71:	83 c4 18             	add    $0x18,%esp
	return ;
  803e74:	90                   	nop
}
  803e75:	c9                   	leave  
  803e76:	c3                   	ret    

00803e77 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803e77:	55                   	push   %ebp
  803e78:	89 e5                	mov    %esp,%ebp
  803e7a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803e7b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803e7e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803e81:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e84:	8b 45 08             	mov    0x8(%ebp),%eax
  803e87:	6a 00                	push   $0x0
  803e89:	53                   	push   %ebx
  803e8a:	51                   	push   %ecx
  803e8b:	52                   	push   %edx
  803e8c:	50                   	push   %eax
  803e8d:	6a 27                	push   $0x27
  803e8f:	e8 7b fb ff ff       	call   803a0f <syscall>
  803e94:	83 c4 18             	add    $0x18,%esp
}
  803e97:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803e9a:	c9                   	leave  
  803e9b:	c3                   	ret    

00803e9c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803e9c:	55                   	push   %ebp
  803e9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803e9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  803ea5:	6a 00                	push   $0x0
  803ea7:	6a 00                	push   $0x0
  803ea9:	6a 00                	push   $0x0
  803eab:	52                   	push   %edx
  803eac:	50                   	push   %eax
  803ead:	6a 28                	push   $0x28
  803eaf:	e8 5b fb ff ff       	call   803a0f <syscall>
  803eb4:	83 c4 18             	add    $0x18,%esp
}
  803eb7:	c9                   	leave  
  803eb8:	c3                   	ret    

00803eb9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803eb9:	55                   	push   %ebp
  803eba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803ebc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803ebf:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  803ec5:	6a 00                	push   $0x0
  803ec7:	51                   	push   %ecx
  803ec8:	ff 75 10             	pushl  0x10(%ebp)
  803ecb:	52                   	push   %edx
  803ecc:	50                   	push   %eax
  803ecd:	6a 29                	push   $0x29
  803ecf:	e8 3b fb ff ff       	call   803a0f <syscall>
  803ed4:	83 c4 18             	add    $0x18,%esp
}
  803ed7:	c9                   	leave  
  803ed8:	c3                   	ret    

00803ed9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803ed9:	55                   	push   %ebp
  803eda:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803edc:	6a 00                	push   $0x0
  803ede:	6a 00                	push   $0x0
  803ee0:	ff 75 10             	pushl  0x10(%ebp)
  803ee3:	ff 75 0c             	pushl  0xc(%ebp)
  803ee6:	ff 75 08             	pushl  0x8(%ebp)
  803ee9:	6a 12                	push   $0x12
  803eeb:	e8 1f fb ff ff       	call   803a0f <syscall>
  803ef0:	83 c4 18             	add    $0x18,%esp
	return ;
  803ef3:	90                   	nop
}
  803ef4:	c9                   	leave  
  803ef5:	c3                   	ret    

00803ef6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803ef6:	55                   	push   %ebp
  803ef7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803ef9:	8b 55 0c             	mov    0xc(%ebp),%edx
  803efc:	8b 45 08             	mov    0x8(%ebp),%eax
  803eff:	6a 00                	push   $0x0
  803f01:	6a 00                	push   $0x0
  803f03:	6a 00                	push   $0x0
  803f05:	52                   	push   %edx
  803f06:	50                   	push   %eax
  803f07:	6a 2a                	push   $0x2a
  803f09:	e8 01 fb ff ff       	call   803a0f <syscall>
  803f0e:	83 c4 18             	add    $0x18,%esp
	return;
  803f11:	90                   	nop
}
  803f12:	c9                   	leave  
  803f13:	c3                   	ret    

00803f14 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803f14:	55                   	push   %ebp
  803f15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803f17:	6a 00                	push   $0x0
  803f19:	6a 00                	push   $0x0
  803f1b:	6a 00                	push   $0x0
  803f1d:	6a 00                	push   $0x0
  803f1f:	6a 00                	push   $0x0
  803f21:	6a 2b                	push   $0x2b
  803f23:	e8 e7 fa ff ff       	call   803a0f <syscall>
  803f28:	83 c4 18             	add    $0x18,%esp
}
  803f2b:	c9                   	leave  
  803f2c:	c3                   	ret    

00803f2d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803f2d:	55                   	push   %ebp
  803f2e:	89 e5                	mov    %esp,%ebp
  803f30:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803f33:	83 ec 04             	sub    $0x4,%esp
  803f36:	68 e8 62 80 00       	push   $0x8062e8
  803f3b:	68 0a 01 00 00       	push   $0x10a
  803f40:	68 f8 62 80 00       	push   $0x8062f8
  803f45:	e8 88 e0 ff ff       	call   801fd2 <_panic>

00803f4a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803f4a:	55                   	push   %ebp
  803f4b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803f4d:	6a 00                	push   $0x0
  803f4f:	6a 00                	push   $0x0
  803f51:	6a 00                	push   $0x0
  803f53:	ff 75 0c             	pushl  0xc(%ebp)
  803f56:	ff 75 08             	pushl  0x8(%ebp)
  803f59:	6a 33                	push   $0x33
  803f5b:	e8 af fa ff ff       	call   803a0f <syscall>
  803f60:	83 c4 18             	add    $0x18,%esp
	return;
  803f63:	90                   	nop
}
  803f64:	c9                   	leave  
  803f65:	c3                   	ret    

00803f66 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803f66:	55                   	push   %ebp
  803f67:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803f69:	6a 00                	push   $0x0
  803f6b:	6a 00                	push   $0x0
  803f6d:	6a 00                	push   $0x0
  803f6f:	ff 75 0c             	pushl  0xc(%ebp)
  803f72:	ff 75 08             	pushl  0x8(%ebp)
  803f75:	6a 34                	push   $0x34
  803f77:	e8 93 fa ff ff       	call   803a0f <syscall>
  803f7c:	83 c4 18             	add    $0x18,%esp
	return ;
  803f7f:	90                   	nop
}
  803f80:	c9                   	leave  
  803f81:	c3                   	ret    

00803f82 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803f82:	55                   	push   %ebp
  803f83:	89 e5                	mov    %esp,%ebp
  803f85:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803f88:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803f8f:	eb 36                	jmp    803fc7 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803f91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f94:	c1 e0 04             	shl    $0x4,%eax
  803f97:	05 60 72 94 00       	add    $0x947260,%eax
  803f9c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803fa2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803fa5:	c1 e0 04             	shl    $0x4,%eax
  803fa8:	05 64 72 94 00       	add    $0x947264,%eax
  803fad:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803fb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803fb6:	c1 e0 04             	shl    $0x4,%eax
  803fb9:	05 6c 72 94 00       	add    $0x94726c,%eax
  803fbe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803fc4:	ff 45 fc             	incl   -0x4(%ebp)
  803fc7:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803fcb:	7e c4                	jle    803f91 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803fcd:	90                   	nop
  803fce:	c9                   	leave  
  803fcf:	c3                   	ret    

00803fd0 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803fd0:	55                   	push   %ebp
  803fd1:	89 e5                	mov    %esp,%ebp
  803fd3:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803fd6:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803fdd:	eb 24                	jmp    804003 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803fdf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fe2:	c1 e0 04             	shl    $0x4,%eax
  803fe5:	05 6c 72 94 00       	add    $0x94726c,%eax
  803fea:	8b 00                	mov    (%eax),%eax
  803fec:	83 ec 04             	sub    $0x4,%esp
  803fef:	50                   	push   %eax
  803ff0:	ff 75 f4             	pushl  -0xc(%ebp)
  803ff3:	68 08 63 80 00       	push   $0x806308
  803ff8:	e8 a3 e2 ff ff       	call   8022a0 <cprintf>
  803ffd:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  804000:	ff 45 f4             	incl   -0xc(%ebp)
  804003:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804007:	7e d6                	jle    803fdf <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804009:	90                   	nop
  80400a:	c9                   	leave  
  80400b:	c3                   	ret    

0080400c <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80400c:	55                   	push   %ebp
  80400d:	89 e5                	mov    %esp,%ebp
  80400f:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  804012:	8b 45 08             	mov    0x8(%ebp),%eax
  804015:	83 e8 0a             	sub    $0xa,%eax
  804018:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80401b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80401e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  804021:	8b 45 f8             	mov    -0x8(%ebp),%eax
  804024:	8a 00                	mov    (%eax),%al
  804026:	0f b6 c0             	movzbl %al,%eax
  804029:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80402c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80402f:	ba 01 00 00 00       	mov    $0x1,%edx
  804034:	88 c1                	mov    %al,%cl
  804036:	d3 e2                	shl    %cl,%edx
  804038:	89 d0                	mov    %edx,%eax

}
  80403a:	c9                   	leave  
  80403b:	c3                   	ret    

0080403c <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80403c:	55                   	push   %ebp
  80403d:	89 e5                	mov    %esp,%ebp
  80403f:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  804042:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804046:	75 0a                	jne    804052 <alloc_block+0x16>
  804048:	b8 00 00 00 00       	mov    $0x0,%eax
  80404d:	e9 9e 04 00 00       	jmp    8044f0 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  804052:	8b 45 08             	mov    0x8(%ebp),%eax
  804055:	83 c0 0a             	add    $0xa,%eax
  804058:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80405b:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  804062:	eb 1e                	jmp    804082 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  804064:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804067:	ba 01 00 00 00       	mov    $0x1,%edx
  80406c:	88 c1                	mov    %al,%cl
  80406e:	d3 e2                	shl    %cl,%edx
  804070:	89 d0                	mov    %edx,%eax
  804072:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  804075:	72 08                	jb     80407f <alloc_block+0x43>
			level=i;
  804077:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80407a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80407d:	eb 09                	jmp    804088 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80407f:	ff 45 f0             	incl   -0x10(%ebp)
  804082:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804086:	7e dc                	jle    804064 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  804088:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80408f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804092:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  804095:	eb 23                	jmp    8040ba <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  804097:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80409a:	c1 e0 04             	shl    $0x4,%eax
  80409d:	05 6c 72 94 00       	add    $0x94726c,%eax
  8040a2:	8b 00                	mov    (%eax),%eax
  8040a4:	85 c0                	test   %eax,%eax
  8040a6:	74 0f                	je     8040b7 <alloc_block+0x7b>
			found = 1;
  8040a8:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8040af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040b2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8040b5:	eb 09                	jmp    8040c0 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8040b7:	ff 45 e4             	incl   -0x1c(%ebp)
  8040ba:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8040be:	7e d7                	jle    804097 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8040c0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8040c4:	0f 85 4e 03 00 00    	jne    804418 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8040ca:	e8 46 f2 ff ff       	call   803315 <create_buddy_space>
  8040cf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8040d2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8040d6:	75 0a                	jne    8040e2 <alloc_block+0xa6>
  8040d8:	b8 00 00 00 00       	mov    $0x0,%eax
  8040dd:	e9 0e 04 00 00       	jmp    8044f0 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8040e2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8040e5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8040e8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8040eb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8040ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8040f1:	05 00 08 00 00       	add    $0x800,%eax
  8040f6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8040f9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8040fc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8040ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804102:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  804106:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804109:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80410c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80410f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  804113:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804116:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  804119:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80411d:	75 14                	jne    804133 <alloc_block+0xf7>
  80411f:	83 ec 04             	sub    $0x4,%esp
  804122:	68 18 63 80 00       	push   $0x806318
  804127:	6a 5a                	push   $0x5a
  804129:	68 3b 63 80 00       	push   $0x80633b
  80412e:	e8 9f de ff ff       	call   801fd2 <_panic>
  804133:	8b 15 10 73 94 00    	mov    0x947310,%edx
  804139:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80413c:	89 50 02             	mov    %edx,0x2(%eax)
  80413f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804142:	8b 40 02             	mov    0x2(%eax),%eax
  804145:	85 c0                	test   %eax,%eax
  804147:	74 0d                	je     804156 <alloc_block+0x11a>
  804149:	a1 10 73 94 00       	mov    0x947310,%eax
  80414e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  804151:	89 50 06             	mov    %edx,0x6(%eax)
  804154:	eb 08                	jmp    80415e <alloc_block+0x122>
  804156:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804159:	a3 14 73 94 00       	mov    %eax,0x947314
  80415e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804161:	a3 10 73 94 00       	mov    %eax,0x947310
  804166:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804169:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804170:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804175:	40                   	inc    %eax
  804176:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80417b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80417f:	75 14                	jne    804195 <alloc_block+0x159>
  804181:	83 ec 04             	sub    $0x4,%esp
  804184:	68 18 63 80 00       	push   $0x806318
  804189:	6a 5b                	push   $0x5b
  80418b:	68 3b 63 80 00       	push   $0x80633b
  804190:	e8 3d de ff ff       	call   801fd2 <_panic>
  804195:	8b 15 10 73 94 00    	mov    0x947310,%edx
  80419b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80419e:	89 50 02             	mov    %edx,0x2(%eax)
  8041a1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041a4:	8b 40 02             	mov    0x2(%eax),%eax
  8041a7:	85 c0                	test   %eax,%eax
  8041a9:	74 0d                	je     8041b8 <alloc_block+0x17c>
  8041ab:	a1 10 73 94 00       	mov    0x947310,%eax
  8041b0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8041b3:	89 50 06             	mov    %edx,0x6(%eax)
  8041b6:	eb 08                	jmp    8041c0 <alloc_block+0x184>
  8041b8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041bb:	a3 14 73 94 00       	mov    %eax,0x947314
  8041c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041c3:	a3 10 73 94 00       	mov    %eax,0x947310
  8041c8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041cb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041d2:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8041d7:	40                   	inc    %eax
  8041d8:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  8041dd:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8041e4:	e9 2f 02 00 00       	jmp    804418 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8041e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ec:	c1 e0 04             	shl    $0x4,%eax
  8041ef:	05 60 72 94 00       	add    $0x947260,%eax
  8041f4:	8b 00                	mov    (%eax),%eax
  8041f6:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8041f9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8041fd:	75 14                	jne    804213 <alloc_block+0x1d7>
  8041ff:	83 ec 04             	sub    $0x4,%esp
  804202:	68 53 63 80 00       	push   $0x806353
  804207:	6a 62                	push   $0x62
  804209:	68 3b 63 80 00       	push   $0x80633b
  80420e:	e8 bf dd ff ff       	call   801fd2 <_panic>
  804213:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804216:	8b 40 02             	mov    0x2(%eax),%eax
  804219:	85 c0                	test   %eax,%eax
  80421b:	74 11                	je     80422e <alloc_block+0x1f2>
  80421d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804220:	8b 40 02             	mov    0x2(%eax),%eax
  804223:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804226:	8b 52 06             	mov    0x6(%edx),%edx
  804229:	89 50 06             	mov    %edx,0x6(%eax)
  80422c:	eb 14                	jmp    804242 <alloc_block+0x206>
  80422e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804231:	8b 40 06             	mov    0x6(%eax),%eax
  804234:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804237:	c1 e2 04             	shl    $0x4,%edx
  80423a:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804240:	89 02                	mov    %eax,(%edx)
  804242:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804245:	8b 40 06             	mov    0x6(%eax),%eax
  804248:	85 c0                	test   %eax,%eax
  80424a:	74 11                	je     80425d <alloc_block+0x221>
  80424c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80424f:	8b 40 06             	mov    0x6(%eax),%eax
  804252:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804255:	8b 52 02             	mov    0x2(%edx),%edx
  804258:	89 50 02             	mov    %edx,0x2(%eax)
  80425b:	eb 14                	jmp    804271 <alloc_block+0x235>
  80425d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804260:	8b 40 02             	mov    0x2(%eax),%eax
  804263:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804266:	c1 e2 04             	shl    $0x4,%edx
  804269:	81 c2 60 72 94 00    	add    $0x947260,%edx
  80426f:	89 02                	mov    %eax,(%edx)
  804271:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804274:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80427b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80427e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804285:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804288:	c1 e0 04             	shl    $0x4,%eax
  80428b:	05 6c 72 94 00       	add    $0x94726c,%eax
  804290:	8b 00                	mov    (%eax),%eax
  804292:	8d 50 ff             	lea    -0x1(%eax),%edx
  804295:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804298:	c1 e0 04             	shl    $0x4,%eax
  80429b:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042a0:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8042a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042a5:	48                   	dec    %eax
  8042a6:	ba 01 00 00 00       	mov    $0x1,%edx
  8042ab:	88 c1                	mov    %al,%cl
  8042ad:	d3 e2                	shl    %cl,%edx
  8042af:	89 d0                	mov    %edx,%eax
  8042b1:	89 c2                	mov    %eax,%edx
  8042b3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042b6:	31 d0                	xor    %edx,%eax
  8042b8:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8042bb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8042be:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8042c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8042c7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042ca:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8042cc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042cf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8042d3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042d6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8042da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042dd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8042e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042e3:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8042e5:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8042e9:	75 14                	jne    8042ff <alloc_block+0x2c3>
  8042eb:	83 ec 04             	sub    $0x4,%esp
  8042ee:	68 18 63 80 00       	push   $0x806318
  8042f3:	6a 69                	push   $0x69
  8042f5:	68 3b 63 80 00       	push   $0x80633b
  8042fa:	e8 d3 dc ff ff       	call   801fd2 <_panic>
  8042ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804302:	48                   	dec    %eax
  804303:	c1 e0 04             	shl    $0x4,%eax
  804306:	05 60 72 94 00       	add    $0x947260,%eax
  80430b:	8b 10                	mov    (%eax),%edx
  80430d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804310:	89 50 02             	mov    %edx,0x2(%eax)
  804313:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804316:	8b 40 02             	mov    0x2(%eax),%eax
  804319:	85 c0                	test   %eax,%eax
  80431b:	74 16                	je     804333 <alloc_block+0x2f7>
  80431d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804320:	48                   	dec    %eax
  804321:	c1 e0 04             	shl    $0x4,%eax
  804324:	05 60 72 94 00       	add    $0x947260,%eax
  804329:	8b 00                	mov    (%eax),%eax
  80432b:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80432e:	89 50 06             	mov    %edx,0x6(%eax)
  804331:	eb 12                	jmp    804345 <alloc_block+0x309>
  804333:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804336:	48                   	dec    %eax
  804337:	c1 e0 04             	shl    $0x4,%eax
  80433a:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804340:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804343:	89 02                	mov    %eax,(%edx)
  804345:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804348:	48                   	dec    %eax
  804349:	c1 e0 04             	shl    $0x4,%eax
  80434c:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804352:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804355:	89 02                	mov    %eax,(%edx)
  804357:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80435a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804361:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804364:	48                   	dec    %eax
  804365:	89 c2                	mov    %eax,%edx
  804367:	c1 e2 04             	shl    $0x4,%edx
  80436a:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804370:	8b 12                	mov    (%edx),%edx
  804372:	42                   	inc    %edx
  804373:	c1 e0 04             	shl    $0x4,%eax
  804376:	05 6c 72 94 00       	add    $0x94726c,%eax
  80437b:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80437d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804381:	75 14                	jne    804397 <alloc_block+0x35b>
  804383:	83 ec 04             	sub    $0x4,%esp
  804386:	68 18 63 80 00       	push   $0x806318
  80438b:	6a 6a                	push   $0x6a
  80438d:	68 3b 63 80 00       	push   $0x80633b
  804392:	e8 3b dc ff ff       	call   801fd2 <_panic>
  804397:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80439a:	48                   	dec    %eax
  80439b:	c1 e0 04             	shl    $0x4,%eax
  80439e:	05 60 72 94 00       	add    $0x947260,%eax
  8043a3:	8b 10                	mov    (%eax),%edx
  8043a5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043a8:	89 50 02             	mov    %edx,0x2(%eax)
  8043ab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043ae:	8b 40 02             	mov    0x2(%eax),%eax
  8043b1:	85 c0                	test   %eax,%eax
  8043b3:	74 16                	je     8043cb <alloc_block+0x38f>
  8043b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043b8:	48                   	dec    %eax
  8043b9:	c1 e0 04             	shl    $0x4,%eax
  8043bc:	05 60 72 94 00       	add    $0x947260,%eax
  8043c1:	8b 00                	mov    (%eax),%eax
  8043c3:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8043c6:	89 50 06             	mov    %edx,0x6(%eax)
  8043c9:	eb 12                	jmp    8043dd <alloc_block+0x3a1>
  8043cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043ce:	48                   	dec    %eax
  8043cf:	c1 e0 04             	shl    $0x4,%eax
  8043d2:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8043d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043db:	89 02                	mov    %eax,(%edx)
  8043dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043e0:	48                   	dec    %eax
  8043e1:	c1 e0 04             	shl    $0x4,%eax
  8043e4:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8043ea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043ed:	89 02                	mov    %eax,(%edx)
  8043ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043f2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043fc:	48                   	dec    %eax
  8043fd:	89 c2                	mov    %eax,%edx
  8043ff:	c1 e2 04             	shl    $0x4,%edx
  804402:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804408:	8b 12                	mov    (%edx),%edx
  80440a:	42                   	inc    %edx
  80440b:	c1 e0 04             	shl    $0x4,%eax
  80440e:	05 6c 72 94 00       	add    $0x94726c,%eax
  804413:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804415:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804418:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80441b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80441e:	0f 87 c5 fd ff ff    	ja     8041e9 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804424:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804427:	c1 e0 04             	shl    $0x4,%eax
  80442a:	05 60 72 94 00       	add    $0x947260,%eax
  80442f:	8b 00                	mov    (%eax),%eax
  804431:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804434:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804438:	75 14                	jne    80444e <alloc_block+0x412>
  80443a:	83 ec 04             	sub    $0x4,%esp
  80443d:	68 53 63 80 00       	push   $0x806353
  804442:	6a 6e                	push   $0x6e
  804444:	68 3b 63 80 00       	push   $0x80633b
  804449:	e8 84 db ff ff       	call   801fd2 <_panic>
  80444e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804451:	8b 40 02             	mov    0x2(%eax),%eax
  804454:	85 c0                	test   %eax,%eax
  804456:	74 11                	je     804469 <alloc_block+0x42d>
  804458:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80445b:	8b 40 02             	mov    0x2(%eax),%eax
  80445e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804461:	8b 52 06             	mov    0x6(%edx),%edx
  804464:	89 50 06             	mov    %edx,0x6(%eax)
  804467:	eb 14                	jmp    80447d <alloc_block+0x441>
  804469:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80446c:	8b 40 06             	mov    0x6(%eax),%eax
  80446f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804472:	c1 e2 04             	shl    $0x4,%edx
  804475:	81 c2 64 72 94 00    	add    $0x947264,%edx
  80447b:	89 02                	mov    %eax,(%edx)
  80447d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804480:	8b 40 06             	mov    0x6(%eax),%eax
  804483:	85 c0                	test   %eax,%eax
  804485:	74 11                	je     804498 <alloc_block+0x45c>
  804487:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80448a:	8b 40 06             	mov    0x6(%eax),%eax
  80448d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804490:	8b 52 02             	mov    0x2(%edx),%edx
  804493:	89 50 02             	mov    %edx,0x2(%eax)
  804496:	eb 14                	jmp    8044ac <alloc_block+0x470>
  804498:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80449b:	8b 40 02             	mov    0x2(%eax),%eax
  80449e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8044a1:	c1 e2 04             	shl    $0x4,%edx
  8044a4:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8044aa:	89 02                	mov    %eax,(%edx)
  8044ac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044af:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8044b6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044b9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8044c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044c3:	c1 e0 04             	shl    $0x4,%eax
  8044c6:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044cb:	8b 00                	mov    (%eax),%eax
  8044cd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044d3:	c1 e0 04             	shl    $0x4,%eax
  8044d6:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044db:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8044dd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044e0:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8044e4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044e7:	83 c0 0a             	add    $0xa,%eax
  8044ea:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8044ed:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8044f0:	c9                   	leave  
  8044f1:	c3                   	ret    

008044f2 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8044f2:	55                   	push   %ebp
  8044f3:	89 e5                	mov    %esp,%ebp
  8044f5:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8044f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8044fb:	83 e8 0a             	sub    $0xa,%eax
  8044fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804501:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804504:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804507:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80450a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80450e:	e9 1a 01 00 00       	jmp    80462d <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804513:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804516:	83 c0 0a             	add    $0xa,%eax
  804519:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80451c:	ff 75 ec             	pushl  -0x14(%ebp)
  80451f:	e8 e8 fa ff ff       	call   80400c <get_block_size>
  804524:	83 c4 04             	add    $0x4,%esp
  804527:	33 45 f4             	xor    -0xc(%ebp),%eax
  80452a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80452d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804530:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804533:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804536:	8a 40 01             	mov    0x1(%eax),%al
  804539:	3c 01                	cmp    $0x1,%al
  80453b:	0f 85 f9 00 00 00    	jne    80463a <free_block+0x148>
  804541:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804544:	8a 10                	mov    (%eax),%dl
  804546:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804549:	8a 00                	mov    (%eax),%al
  80454b:	38 c2                	cmp    %al,%dl
  80454d:	0f 85 e7 00 00 00    	jne    80463a <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804553:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804556:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804559:	73 06                	jae    804561 <free_block+0x6f>
  80455b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80455e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804561:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804565:	75 17                	jne    80457e <free_block+0x8c>
  804567:	83 ec 04             	sub    $0x4,%esp
  80456a:	68 53 63 80 00       	push   $0x806353
  80456f:	68 83 00 00 00       	push   $0x83
  804574:	68 3b 63 80 00       	push   $0x80633b
  804579:	e8 54 da ff ff       	call   801fd2 <_panic>
  80457e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804581:	8b 40 02             	mov    0x2(%eax),%eax
  804584:	85 c0                	test   %eax,%eax
  804586:	74 11                	je     804599 <free_block+0xa7>
  804588:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80458b:	8b 40 02             	mov    0x2(%eax),%eax
  80458e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804591:	8b 52 06             	mov    0x6(%edx),%edx
  804594:	89 50 06             	mov    %edx,0x6(%eax)
  804597:	eb 19                	jmp    8045b2 <free_block+0xc0>
  804599:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80459c:	8a 00                	mov    (%eax),%al
  80459e:	0f b6 d0             	movzbl %al,%edx
  8045a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045a4:	8b 40 06             	mov    0x6(%eax),%eax
  8045a7:	c1 e2 04             	shl    $0x4,%edx
  8045aa:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8045b0:	89 02                	mov    %eax,(%edx)
  8045b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045b5:	8b 40 06             	mov    0x6(%eax),%eax
  8045b8:	85 c0                	test   %eax,%eax
  8045ba:	74 11                	je     8045cd <free_block+0xdb>
  8045bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045bf:	8b 40 06             	mov    0x6(%eax),%eax
  8045c2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8045c5:	8b 52 02             	mov    0x2(%edx),%edx
  8045c8:	89 50 02             	mov    %edx,0x2(%eax)
  8045cb:	eb 19                	jmp    8045e6 <free_block+0xf4>
  8045cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045d0:	8a 00                	mov    (%eax),%al
  8045d2:	0f b6 d0             	movzbl %al,%edx
  8045d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045d8:	8b 40 02             	mov    0x2(%eax),%eax
  8045db:	c1 e2 04             	shl    $0x4,%edx
  8045de:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8045e4:	89 02                	mov    %eax,(%edx)
  8045e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045e9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8045f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045f3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045fa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045fd:	8a 00                	mov    (%eax),%al
  8045ff:	0f b6 c0             	movzbl %al,%eax
  804602:	89 c2                	mov    %eax,%edx
  804604:	c1 e2 04             	shl    $0x4,%edx
  804607:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80460d:	8b 12                	mov    (%edx),%edx
  80460f:	4a                   	dec    %edx
  804610:	c1 e0 04             	shl    $0x4,%eax
  804613:	05 6c 72 94 00       	add    $0x94726c,%eax
  804618:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80461a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80461d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804620:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804623:	8a 00                	mov    (%eax),%al
  804625:	8d 50 01             	lea    0x1(%eax),%edx
  804628:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80462b:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80462d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804630:	8a 00                	mov    (%eax),%al
  804632:	3c 0b                	cmp    $0xb,%al
  804634:	0f 86 d9 fe ff ff    	jbe    804513 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80463a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80463d:	8a 00                	mov    (%eax),%al
  80463f:	3c 0b                	cmp    $0xb,%al
  804641:	76 1c                	jbe    80465f <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804643:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804646:	83 c0 0a             	add    $0xa,%eax
  804649:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80464c:	83 ec 0c             	sub    $0xc,%esp
  80464f:	ff 75 e0             	pushl  -0x20(%ebp)
  804652:	e8 08 ed ff ff       	call   80335f <delete_buddy_space>
  804657:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80465a:	e9 af 00 00 00       	jmp    80470e <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80465f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804663:	75 17                	jne    80467c <free_block+0x18a>
  804665:	83 ec 04             	sub    $0x4,%esp
  804668:	68 18 63 80 00       	push   $0x806318
  80466d:	68 8d 00 00 00       	push   $0x8d
  804672:	68 3b 63 80 00       	push   $0x80633b
  804677:	e8 56 d9 ff ff       	call   801fd2 <_panic>
  80467c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80467f:	8a 00                	mov    (%eax),%al
  804681:	0f b6 c0             	movzbl %al,%eax
  804684:	c1 e0 04             	shl    $0x4,%eax
  804687:	05 60 72 94 00       	add    $0x947260,%eax
  80468c:	8b 10                	mov    (%eax),%edx
  80468e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804691:	89 50 02             	mov    %edx,0x2(%eax)
  804694:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804697:	8b 40 02             	mov    0x2(%eax),%eax
  80469a:	85 c0                	test   %eax,%eax
  80469c:	74 1a                	je     8046b8 <free_block+0x1c6>
  80469e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046a1:	8a 00                	mov    (%eax),%al
  8046a3:	0f b6 c0             	movzbl %al,%eax
  8046a6:	c1 e0 04             	shl    $0x4,%eax
  8046a9:	05 60 72 94 00       	add    $0x947260,%eax
  8046ae:	8b 00                	mov    (%eax),%eax
  8046b0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8046b3:	89 50 06             	mov    %edx,0x6(%eax)
  8046b6:	eb 16                	jmp    8046ce <free_block+0x1dc>
  8046b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046bb:	8a 00                	mov    (%eax),%al
  8046bd:	0f b6 c0             	movzbl %al,%eax
  8046c0:	c1 e0 04             	shl    $0x4,%eax
  8046c3:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8046c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046cc:	89 02                	mov    %eax,(%edx)
  8046ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046d1:	8a 00                	mov    (%eax),%al
  8046d3:	0f b6 c0             	movzbl %al,%eax
  8046d6:	c1 e0 04             	shl    $0x4,%eax
  8046d9:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8046df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046e2:	89 02                	mov    %eax,(%edx)
  8046e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046e7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8046ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046f1:	8a 00                	mov    (%eax),%al
  8046f3:	0f b6 c0             	movzbl %al,%eax
  8046f6:	89 c2                	mov    %eax,%edx
  8046f8:	c1 e2 04             	shl    $0x4,%edx
  8046fb:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804701:	8b 12                	mov    (%edx),%edx
  804703:	42                   	inc    %edx
  804704:	c1 e0 04             	shl    $0x4,%eax
  804707:	05 6c 72 94 00       	add    $0x94726c,%eax
  80470c:	89 10                	mov    %edx,(%eax)
}
  80470e:	90                   	nop
  80470f:	c9                   	leave  
  804710:	c3                   	ret    

00804711 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804711:	55                   	push   %ebp
  804712:	89 e5                	mov    %esp,%ebp
  804714:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  804717:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80471b:	75 13                	jne    804730 <realloc_block+0x1f>
  80471d:	83 ec 0c             	sub    $0xc,%esp
  804720:	ff 75 0c             	pushl  0xc(%ebp)
  804723:	e8 14 f9 ff ff       	call   80403c <alloc_block>
  804728:	83 c4 10             	add    $0x10,%esp
  80472b:	e9 a7 03 00 00       	jmp    804ad7 <realloc_block+0x3c6>
	if(newSize==0){
  804730:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804734:	75 18                	jne    80474e <realloc_block+0x3d>
		free_block(va);
  804736:	83 ec 0c             	sub    $0xc,%esp
  804739:	ff 75 08             	pushl  0x8(%ebp)
  80473c:	e8 b1 fd ff ff       	call   8044f2 <free_block>
  804741:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804744:	b8 00 00 00 00       	mov    $0x0,%eax
  804749:	e9 89 03 00 00       	jmp    804ad7 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80474e:	8b 45 08             	mov    0x8(%ebp),%eax
  804751:	83 e8 0a             	sub    $0xa,%eax
  804754:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  804757:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80475a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80475d:	8b 45 0c             	mov    0xc(%ebp),%eax
  804760:	83 c0 0a             	add    $0xa,%eax
  804763:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  804766:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80476d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  804774:	eb 1e                	jmp    804794 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  804776:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804779:	ba 01 00 00 00       	mov    $0x1,%edx
  80477e:	88 c1                	mov    %al,%cl
  804780:	d3 e2                	shl    %cl,%edx
  804782:	89 d0                	mov    %edx,%eax
  804784:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  804787:	72 08                	jb     804791 <realloc_block+0x80>
			needed_level=i;
  804789:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80478c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80478f:	eb 09                	jmp    80479a <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  804791:	ff 45 f0             	incl   -0x10(%ebp)
  804794:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804798:	7e dc                	jle    804776 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80479a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80479e:	75 0a                	jne    8047aa <realloc_block+0x99>
  8047a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8047a5:	e9 2d 03 00 00       	jmp    804ad7 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8047aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047ad:	8a 00                	mov    (%eax),%al
  8047af:	0f b6 c0             	movzbl %al,%eax
  8047b2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8047b5:	0f 8c 0b 01 00 00    	jl     8048c6 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8047bb:	e9 ed 00 00 00       	jmp    8048ad <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8047c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047c3:	8a 00                	mov    (%eax),%al
  8047c5:	0f b6 c0             	movzbl %al,%eax
  8047c8:	48                   	dec    %eax
  8047c9:	ba 01 00 00 00       	mov    $0x1,%edx
  8047ce:	88 c1                	mov    %al,%cl
  8047d0:	d3 e2                	shl    %cl,%edx
  8047d2:	89 d0                	mov    %edx,%eax
  8047d4:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8047d7:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8047da:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8047dd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8047e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047e3:	8a 00                	mov    (%eax),%al
  8047e5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8047e8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047eb:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8047ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047f0:	8a 10                	mov    (%eax),%dl
  8047f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047f5:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8047f7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047fa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8047fe:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804802:	75 17                	jne    80481b <realloc_block+0x10a>
  804804:	83 ec 04             	sub    $0x4,%esp
  804807:	68 18 63 80 00       	push   $0x806318
  80480c:	68 b4 00 00 00       	push   $0xb4
  804811:	68 3b 63 80 00       	push   $0x80633b
  804816:	e8 b7 d7 ff ff       	call   801fd2 <_panic>
  80481b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80481e:	8a 00                	mov    (%eax),%al
  804820:	0f b6 c0             	movzbl %al,%eax
  804823:	c1 e0 04             	shl    $0x4,%eax
  804826:	05 60 72 94 00       	add    $0x947260,%eax
  80482b:	8b 10                	mov    (%eax),%edx
  80482d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804830:	89 50 02             	mov    %edx,0x2(%eax)
  804833:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804836:	8b 40 02             	mov    0x2(%eax),%eax
  804839:	85 c0                	test   %eax,%eax
  80483b:	74 1a                	je     804857 <realloc_block+0x146>
  80483d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804840:	8a 00                	mov    (%eax),%al
  804842:	0f b6 c0             	movzbl %al,%eax
  804845:	c1 e0 04             	shl    $0x4,%eax
  804848:	05 60 72 94 00       	add    $0x947260,%eax
  80484d:	8b 00                	mov    (%eax),%eax
  80484f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804852:	89 50 06             	mov    %edx,0x6(%eax)
  804855:	eb 16                	jmp    80486d <realloc_block+0x15c>
  804857:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80485a:	8a 00                	mov    (%eax),%al
  80485c:	0f b6 c0             	movzbl %al,%eax
  80485f:	c1 e0 04             	shl    $0x4,%eax
  804862:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804868:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80486b:	89 02                	mov    %eax,(%edx)
  80486d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804870:	8a 00                	mov    (%eax),%al
  804872:	0f b6 c0             	movzbl %al,%eax
  804875:	c1 e0 04             	shl    $0x4,%eax
  804878:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  80487e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804881:	89 02                	mov    %eax,(%edx)
  804883:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804886:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80488d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804890:	8a 00                	mov    (%eax),%al
  804892:	0f b6 c0             	movzbl %al,%eax
  804895:	89 c2                	mov    %eax,%edx
  804897:	c1 e2 04             	shl    $0x4,%edx
  80489a:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8048a0:	8b 12                	mov    (%edx),%edx
  8048a2:	42                   	inc    %edx
  8048a3:	c1 e0 04             	shl    $0x4,%eax
  8048a6:	05 6c 72 94 00       	add    $0x94726c,%eax
  8048ab:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8048ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8048b0:	8a 00                	mov    (%eax),%al
  8048b2:	0f b6 c0             	movzbl %al,%eax
  8048b5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8048b8:	0f 8f 02 ff ff ff    	jg     8047c0 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8048be:	8b 45 08             	mov    0x8(%ebp),%eax
  8048c1:	e9 11 02 00 00       	jmp    804ad7 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8048c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8048c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8048cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8048cf:	8a 00                	mov    (%eax),%al
  8048d1:	0f b6 c0             	movzbl %al,%eax
  8048d4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8048d7:	eb 42                	jmp    80491b <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8048d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8048dc:	ba 01 00 00 00       	mov    $0x1,%edx
  8048e1:	88 c1                	mov    %al,%cl
  8048e3:	d3 e2                	shl    %cl,%edx
  8048e5:	89 d0                	mov    %edx,%eax
  8048e7:	33 45 ec             	xor    -0x14(%ebp),%eax
  8048ea:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8048ed:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8048f0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8048f3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8048f6:	8a 40 01             	mov    0x1(%eax),%al
  8048f9:	3c 01                	cmp    $0x1,%al
  8048fb:	75 26                	jne    804923 <realloc_block+0x212>
  8048fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804900:	8a 00                	mov    (%eax),%al
  804902:	0f b6 c0             	movzbl %al,%eax
  804905:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  804908:	75 19                	jne    804923 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80490a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80490d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804910:	73 06                	jae    804918 <realloc_block+0x207>
  804912:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804915:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804918:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80491b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80491e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804921:	7c b6                	jl     8048d9 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804923:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804926:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804929:	0f 85 56 01 00 00    	jne    804a85 <realloc_block+0x374>
		check_address=address;
  80492f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804932:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804935:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804938:	8a 00                	mov    (%eax),%al
  80493a:	0f b6 c0             	movzbl %al,%eax
  80493d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  804940:	e9 e4 00 00 00       	jmp    804a29 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804945:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804948:	ba 01 00 00 00       	mov    $0x1,%edx
  80494d:	88 c1                	mov    %al,%cl
  80494f:	d3 e2                	shl    %cl,%edx
  804951:	89 d0                	mov    %edx,%eax
  804953:	33 45 ec             	xor    -0x14(%ebp),%eax
  804956:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804959:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80495c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80495f:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804963:	75 17                	jne    80497c <realloc_block+0x26b>
  804965:	83 ec 04             	sub    $0x4,%esp
  804968:	68 53 63 80 00       	push   $0x806353
  80496d:	68 ca 00 00 00       	push   $0xca
  804972:	68 3b 63 80 00       	push   $0x80633b
  804977:	e8 56 d6 ff ff       	call   801fd2 <_panic>
  80497c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80497f:	8b 40 02             	mov    0x2(%eax),%eax
  804982:	85 c0                	test   %eax,%eax
  804984:	74 11                	je     804997 <realloc_block+0x286>
  804986:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804989:	8b 40 02             	mov    0x2(%eax),%eax
  80498c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80498f:	8b 52 06             	mov    0x6(%edx),%edx
  804992:	89 50 06             	mov    %edx,0x6(%eax)
  804995:	eb 19                	jmp    8049b0 <realloc_block+0x29f>
  804997:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80499a:	8a 00                	mov    (%eax),%al
  80499c:	0f b6 d0             	movzbl %al,%edx
  80499f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049a2:	8b 40 06             	mov    0x6(%eax),%eax
  8049a5:	c1 e2 04             	shl    $0x4,%edx
  8049a8:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8049ae:	89 02                	mov    %eax,(%edx)
  8049b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049b3:	8b 40 06             	mov    0x6(%eax),%eax
  8049b6:	85 c0                	test   %eax,%eax
  8049b8:	74 11                	je     8049cb <realloc_block+0x2ba>
  8049ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049bd:	8b 40 06             	mov    0x6(%eax),%eax
  8049c0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8049c3:	8b 52 02             	mov    0x2(%edx),%edx
  8049c6:	89 50 02             	mov    %edx,0x2(%eax)
  8049c9:	eb 19                	jmp    8049e4 <realloc_block+0x2d3>
  8049cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049ce:	8a 00                	mov    (%eax),%al
  8049d0:	0f b6 d0             	movzbl %al,%edx
  8049d3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049d6:	8b 40 02             	mov    0x2(%eax),%eax
  8049d9:	c1 e2 04             	shl    $0x4,%edx
  8049dc:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8049e2:	89 02                	mov    %eax,(%edx)
  8049e4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049e7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8049ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049f1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8049f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8049fb:	8a 00                	mov    (%eax),%al
  8049fd:	0f b6 c0             	movzbl %al,%eax
  804a00:	89 c2                	mov    %eax,%edx
  804a02:	c1 e2 04             	shl    $0x4,%edx
  804a05:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804a0b:	8b 12                	mov    (%edx),%edx
  804a0d:	4a                   	dec    %edx
  804a0e:	c1 e0 04             	shl    $0x4,%eax
  804a11:	05 6c 72 94 00       	add    $0x94726c,%eax
  804a16:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804a18:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804a1b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804a1e:	73 06                	jae    804a26 <realloc_block+0x315>
  804a20:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804a23:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804a26:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804a29:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804a2c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804a2f:	0f 8c 10 ff ff ff    	jl     804945 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804a35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804a38:	83 c0 0a             	add    $0xa,%eax
  804a3b:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  804a41:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804a44:	74 23                	je     804a69 <realloc_block+0x358>
  804a46:	83 ec 0c             	sub    $0xc,%esp
  804a49:	ff 75 08             	pushl  0x8(%ebp)
  804a4c:	e8 bb f5 ff ff       	call   80400c <get_block_size>
  804a51:	83 c4 10             	add    $0x10,%esp
  804a54:	83 e8 0a             	sub    $0xa,%eax
  804a57:	83 ec 04             	sub    $0x4,%esp
  804a5a:	50                   	push   %eax
  804a5b:	ff 75 08             	pushl  0x8(%ebp)
  804a5e:	ff 75 c0             	pushl  -0x40(%ebp)
  804a61:	e8 1c e2 ff ff       	call   802c82 <memmove>
  804a66:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  804a69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804a6c:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  804a6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804a72:	88 c2                	mov    %al,%dl
  804a74:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804a77:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  804a79:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804a7c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  804a80:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804a83:	eb 52                	jmp    804ad7 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  804a85:	83 ec 0c             	sub    $0xc,%esp
  804a88:	ff 75 0c             	pushl  0xc(%ebp)
  804a8b:	e8 ac f5 ff ff       	call   80403c <alloc_block>
  804a90:	83 c4 10             	add    $0x10,%esp
  804a93:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  804a96:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  804a9a:	74 36                	je     804ad2 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804a9c:	83 ec 0c             	sub    $0xc,%esp
  804a9f:	ff 75 08             	pushl  0x8(%ebp)
  804aa2:	e8 65 f5 ff ff       	call   80400c <get_block_size>
  804aa7:	83 c4 10             	add    $0x10,%esp
  804aaa:	83 e8 0a             	sub    $0xa,%eax
  804aad:	83 ec 04             	sub    $0x4,%esp
  804ab0:	50                   	push   %eax
  804ab1:	ff 75 08             	pushl  0x8(%ebp)
  804ab4:	ff 75 b8             	pushl  -0x48(%ebp)
  804ab7:	e8 4e e1 ff ff       	call   802c0a <memcpy>
  804abc:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804abf:	83 ec 0c             	sub    $0xc,%esp
  804ac2:	ff 75 08             	pushl  0x8(%ebp)
  804ac5:	e8 28 fa ff ff       	call   8044f2 <free_block>
  804aca:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804acd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804ad0:	eb 05                	jmp    804ad7 <realloc_block+0x3c6>
	}
	return NULL;
  804ad2:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804ad7:	c9                   	leave  
  804ad8:	c3                   	ret    
  804ad9:	66 90                	xchg   %ax,%ax
  804adb:	90                   	nop

00804adc <__udivdi3>:
  804adc:	55                   	push   %ebp
  804add:	57                   	push   %edi
  804ade:	56                   	push   %esi
  804adf:	53                   	push   %ebx
  804ae0:	83 ec 1c             	sub    $0x1c,%esp
  804ae3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804ae7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804aeb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804aef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804af3:	89 ca                	mov    %ecx,%edx
  804af5:	89 f8                	mov    %edi,%eax
  804af7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804afb:	85 f6                	test   %esi,%esi
  804afd:	75 2d                	jne    804b2c <__udivdi3+0x50>
  804aff:	39 cf                	cmp    %ecx,%edi
  804b01:	77 65                	ja     804b68 <__udivdi3+0x8c>
  804b03:	89 fd                	mov    %edi,%ebp
  804b05:	85 ff                	test   %edi,%edi
  804b07:	75 0b                	jne    804b14 <__udivdi3+0x38>
  804b09:	b8 01 00 00 00       	mov    $0x1,%eax
  804b0e:	31 d2                	xor    %edx,%edx
  804b10:	f7 f7                	div    %edi
  804b12:	89 c5                	mov    %eax,%ebp
  804b14:	31 d2                	xor    %edx,%edx
  804b16:	89 c8                	mov    %ecx,%eax
  804b18:	f7 f5                	div    %ebp
  804b1a:	89 c1                	mov    %eax,%ecx
  804b1c:	89 d8                	mov    %ebx,%eax
  804b1e:	f7 f5                	div    %ebp
  804b20:	89 cf                	mov    %ecx,%edi
  804b22:	89 fa                	mov    %edi,%edx
  804b24:	83 c4 1c             	add    $0x1c,%esp
  804b27:	5b                   	pop    %ebx
  804b28:	5e                   	pop    %esi
  804b29:	5f                   	pop    %edi
  804b2a:	5d                   	pop    %ebp
  804b2b:	c3                   	ret    
  804b2c:	39 ce                	cmp    %ecx,%esi
  804b2e:	77 28                	ja     804b58 <__udivdi3+0x7c>
  804b30:	0f bd fe             	bsr    %esi,%edi
  804b33:	83 f7 1f             	xor    $0x1f,%edi
  804b36:	75 40                	jne    804b78 <__udivdi3+0x9c>
  804b38:	39 ce                	cmp    %ecx,%esi
  804b3a:	72 0a                	jb     804b46 <__udivdi3+0x6a>
  804b3c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804b40:	0f 87 9e 00 00 00    	ja     804be4 <__udivdi3+0x108>
  804b46:	b8 01 00 00 00       	mov    $0x1,%eax
  804b4b:	89 fa                	mov    %edi,%edx
  804b4d:	83 c4 1c             	add    $0x1c,%esp
  804b50:	5b                   	pop    %ebx
  804b51:	5e                   	pop    %esi
  804b52:	5f                   	pop    %edi
  804b53:	5d                   	pop    %ebp
  804b54:	c3                   	ret    
  804b55:	8d 76 00             	lea    0x0(%esi),%esi
  804b58:	31 ff                	xor    %edi,%edi
  804b5a:	31 c0                	xor    %eax,%eax
  804b5c:	89 fa                	mov    %edi,%edx
  804b5e:	83 c4 1c             	add    $0x1c,%esp
  804b61:	5b                   	pop    %ebx
  804b62:	5e                   	pop    %esi
  804b63:	5f                   	pop    %edi
  804b64:	5d                   	pop    %ebp
  804b65:	c3                   	ret    
  804b66:	66 90                	xchg   %ax,%ax
  804b68:	89 d8                	mov    %ebx,%eax
  804b6a:	f7 f7                	div    %edi
  804b6c:	31 ff                	xor    %edi,%edi
  804b6e:	89 fa                	mov    %edi,%edx
  804b70:	83 c4 1c             	add    $0x1c,%esp
  804b73:	5b                   	pop    %ebx
  804b74:	5e                   	pop    %esi
  804b75:	5f                   	pop    %edi
  804b76:	5d                   	pop    %ebp
  804b77:	c3                   	ret    
  804b78:	bd 20 00 00 00       	mov    $0x20,%ebp
  804b7d:	89 eb                	mov    %ebp,%ebx
  804b7f:	29 fb                	sub    %edi,%ebx
  804b81:	89 f9                	mov    %edi,%ecx
  804b83:	d3 e6                	shl    %cl,%esi
  804b85:	89 c5                	mov    %eax,%ebp
  804b87:	88 d9                	mov    %bl,%cl
  804b89:	d3 ed                	shr    %cl,%ebp
  804b8b:	89 e9                	mov    %ebp,%ecx
  804b8d:	09 f1                	or     %esi,%ecx
  804b8f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804b93:	89 f9                	mov    %edi,%ecx
  804b95:	d3 e0                	shl    %cl,%eax
  804b97:	89 c5                	mov    %eax,%ebp
  804b99:	89 d6                	mov    %edx,%esi
  804b9b:	88 d9                	mov    %bl,%cl
  804b9d:	d3 ee                	shr    %cl,%esi
  804b9f:	89 f9                	mov    %edi,%ecx
  804ba1:	d3 e2                	shl    %cl,%edx
  804ba3:	8b 44 24 08          	mov    0x8(%esp),%eax
  804ba7:	88 d9                	mov    %bl,%cl
  804ba9:	d3 e8                	shr    %cl,%eax
  804bab:	09 c2                	or     %eax,%edx
  804bad:	89 d0                	mov    %edx,%eax
  804baf:	89 f2                	mov    %esi,%edx
  804bb1:	f7 74 24 0c          	divl   0xc(%esp)
  804bb5:	89 d6                	mov    %edx,%esi
  804bb7:	89 c3                	mov    %eax,%ebx
  804bb9:	f7 e5                	mul    %ebp
  804bbb:	39 d6                	cmp    %edx,%esi
  804bbd:	72 19                	jb     804bd8 <__udivdi3+0xfc>
  804bbf:	74 0b                	je     804bcc <__udivdi3+0xf0>
  804bc1:	89 d8                	mov    %ebx,%eax
  804bc3:	31 ff                	xor    %edi,%edi
  804bc5:	e9 58 ff ff ff       	jmp    804b22 <__udivdi3+0x46>
  804bca:	66 90                	xchg   %ax,%ax
  804bcc:	8b 54 24 08          	mov    0x8(%esp),%edx
  804bd0:	89 f9                	mov    %edi,%ecx
  804bd2:	d3 e2                	shl    %cl,%edx
  804bd4:	39 c2                	cmp    %eax,%edx
  804bd6:	73 e9                	jae    804bc1 <__udivdi3+0xe5>
  804bd8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804bdb:	31 ff                	xor    %edi,%edi
  804bdd:	e9 40 ff ff ff       	jmp    804b22 <__udivdi3+0x46>
  804be2:	66 90                	xchg   %ax,%ax
  804be4:	31 c0                	xor    %eax,%eax
  804be6:	e9 37 ff ff ff       	jmp    804b22 <__udivdi3+0x46>
  804beb:	90                   	nop

00804bec <__umoddi3>:
  804bec:	55                   	push   %ebp
  804bed:	57                   	push   %edi
  804bee:	56                   	push   %esi
  804bef:	53                   	push   %ebx
  804bf0:	83 ec 1c             	sub    $0x1c,%esp
  804bf3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804bf7:	8b 74 24 34          	mov    0x34(%esp),%esi
  804bfb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804bff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804c03:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804c07:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804c0b:	89 f3                	mov    %esi,%ebx
  804c0d:	89 fa                	mov    %edi,%edx
  804c0f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804c13:	89 34 24             	mov    %esi,(%esp)
  804c16:	85 c0                	test   %eax,%eax
  804c18:	75 1a                	jne    804c34 <__umoddi3+0x48>
  804c1a:	39 f7                	cmp    %esi,%edi
  804c1c:	0f 86 a2 00 00 00    	jbe    804cc4 <__umoddi3+0xd8>
  804c22:	89 c8                	mov    %ecx,%eax
  804c24:	89 f2                	mov    %esi,%edx
  804c26:	f7 f7                	div    %edi
  804c28:	89 d0                	mov    %edx,%eax
  804c2a:	31 d2                	xor    %edx,%edx
  804c2c:	83 c4 1c             	add    $0x1c,%esp
  804c2f:	5b                   	pop    %ebx
  804c30:	5e                   	pop    %esi
  804c31:	5f                   	pop    %edi
  804c32:	5d                   	pop    %ebp
  804c33:	c3                   	ret    
  804c34:	39 f0                	cmp    %esi,%eax
  804c36:	0f 87 ac 00 00 00    	ja     804ce8 <__umoddi3+0xfc>
  804c3c:	0f bd e8             	bsr    %eax,%ebp
  804c3f:	83 f5 1f             	xor    $0x1f,%ebp
  804c42:	0f 84 ac 00 00 00    	je     804cf4 <__umoddi3+0x108>
  804c48:	bf 20 00 00 00       	mov    $0x20,%edi
  804c4d:	29 ef                	sub    %ebp,%edi
  804c4f:	89 fe                	mov    %edi,%esi
  804c51:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804c55:	89 e9                	mov    %ebp,%ecx
  804c57:	d3 e0                	shl    %cl,%eax
  804c59:	89 d7                	mov    %edx,%edi
  804c5b:	89 f1                	mov    %esi,%ecx
  804c5d:	d3 ef                	shr    %cl,%edi
  804c5f:	09 c7                	or     %eax,%edi
  804c61:	89 e9                	mov    %ebp,%ecx
  804c63:	d3 e2                	shl    %cl,%edx
  804c65:	89 14 24             	mov    %edx,(%esp)
  804c68:	89 d8                	mov    %ebx,%eax
  804c6a:	d3 e0                	shl    %cl,%eax
  804c6c:	89 c2                	mov    %eax,%edx
  804c6e:	8b 44 24 08          	mov    0x8(%esp),%eax
  804c72:	d3 e0                	shl    %cl,%eax
  804c74:	89 44 24 04          	mov    %eax,0x4(%esp)
  804c78:	8b 44 24 08          	mov    0x8(%esp),%eax
  804c7c:	89 f1                	mov    %esi,%ecx
  804c7e:	d3 e8                	shr    %cl,%eax
  804c80:	09 d0                	or     %edx,%eax
  804c82:	d3 eb                	shr    %cl,%ebx
  804c84:	89 da                	mov    %ebx,%edx
  804c86:	f7 f7                	div    %edi
  804c88:	89 d3                	mov    %edx,%ebx
  804c8a:	f7 24 24             	mull   (%esp)
  804c8d:	89 c6                	mov    %eax,%esi
  804c8f:	89 d1                	mov    %edx,%ecx
  804c91:	39 d3                	cmp    %edx,%ebx
  804c93:	0f 82 87 00 00 00    	jb     804d20 <__umoddi3+0x134>
  804c99:	0f 84 91 00 00 00    	je     804d30 <__umoddi3+0x144>
  804c9f:	8b 54 24 04          	mov    0x4(%esp),%edx
  804ca3:	29 f2                	sub    %esi,%edx
  804ca5:	19 cb                	sbb    %ecx,%ebx
  804ca7:	89 d8                	mov    %ebx,%eax
  804ca9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804cad:	d3 e0                	shl    %cl,%eax
  804caf:	89 e9                	mov    %ebp,%ecx
  804cb1:	d3 ea                	shr    %cl,%edx
  804cb3:	09 d0                	or     %edx,%eax
  804cb5:	89 e9                	mov    %ebp,%ecx
  804cb7:	d3 eb                	shr    %cl,%ebx
  804cb9:	89 da                	mov    %ebx,%edx
  804cbb:	83 c4 1c             	add    $0x1c,%esp
  804cbe:	5b                   	pop    %ebx
  804cbf:	5e                   	pop    %esi
  804cc0:	5f                   	pop    %edi
  804cc1:	5d                   	pop    %ebp
  804cc2:	c3                   	ret    
  804cc3:	90                   	nop
  804cc4:	89 fd                	mov    %edi,%ebp
  804cc6:	85 ff                	test   %edi,%edi
  804cc8:	75 0b                	jne    804cd5 <__umoddi3+0xe9>
  804cca:	b8 01 00 00 00       	mov    $0x1,%eax
  804ccf:	31 d2                	xor    %edx,%edx
  804cd1:	f7 f7                	div    %edi
  804cd3:	89 c5                	mov    %eax,%ebp
  804cd5:	89 f0                	mov    %esi,%eax
  804cd7:	31 d2                	xor    %edx,%edx
  804cd9:	f7 f5                	div    %ebp
  804cdb:	89 c8                	mov    %ecx,%eax
  804cdd:	f7 f5                	div    %ebp
  804cdf:	89 d0                	mov    %edx,%eax
  804ce1:	e9 44 ff ff ff       	jmp    804c2a <__umoddi3+0x3e>
  804ce6:	66 90                	xchg   %ax,%ax
  804ce8:	89 c8                	mov    %ecx,%eax
  804cea:	89 f2                	mov    %esi,%edx
  804cec:	83 c4 1c             	add    $0x1c,%esp
  804cef:	5b                   	pop    %ebx
  804cf0:	5e                   	pop    %esi
  804cf1:	5f                   	pop    %edi
  804cf2:	5d                   	pop    %ebp
  804cf3:	c3                   	ret    
  804cf4:	3b 04 24             	cmp    (%esp),%eax
  804cf7:	72 06                	jb     804cff <__umoddi3+0x113>
  804cf9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804cfd:	77 0f                	ja     804d0e <__umoddi3+0x122>
  804cff:	89 f2                	mov    %esi,%edx
  804d01:	29 f9                	sub    %edi,%ecx
  804d03:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804d07:	89 14 24             	mov    %edx,(%esp)
  804d0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804d0e:	8b 44 24 04          	mov    0x4(%esp),%eax
  804d12:	8b 14 24             	mov    (%esp),%edx
  804d15:	83 c4 1c             	add    $0x1c,%esp
  804d18:	5b                   	pop    %ebx
  804d19:	5e                   	pop    %esi
  804d1a:	5f                   	pop    %edi
  804d1b:	5d                   	pop    %ebp
  804d1c:	c3                   	ret    
  804d1d:	8d 76 00             	lea    0x0(%esi),%esi
  804d20:	2b 04 24             	sub    (%esp),%eax
  804d23:	19 fa                	sbb    %edi,%edx
  804d25:	89 d1                	mov    %edx,%ecx
  804d27:	89 c6                	mov    %eax,%esi
  804d29:	e9 71 ff ff ff       	jmp    804c9f <__umoddi3+0xb3>
  804d2e:	66 90                	xchg   %ax,%ax
  804d30:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804d34:	72 ea                	jb     804d20 <__umoddi3+0x134>
  804d36:	89 d9                	mov    %ebx,%ecx
  804d38:	e9 62 ff ff ff       	jmp    804c9f <__umoddi3+0xb3>
