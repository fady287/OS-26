
obj/user/tst_sharing_3:     file format elf32-i386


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
  800031:	e8 6e 1b 00 00       	call   801ba4 <libmain>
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
  800067:	e8 11 39 00 00       	call   80397d <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 54 39 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 2b 31 00 00       	call   8031f2 <malloc>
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
  8000df:	e8 99 38 00 00       	call   80397d <sys_calculate_free_frames>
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
  800125:	68 a0 4b 80 00       	push   $0x804ba0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 eb 1f 00 00       	call   80211c <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 8f 38 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 1c 4c 80 00       	push   $0x804c1c
  800150:	6a 0c                	push   $0xc
  800152:	e8 c5 1f 00 00       	call   80211c <cprintf_colored>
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
  800174:	e8 04 38 00 00       	call   80397d <sys_calculate_free_frames>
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
  8001b9:	e8 bf 37 00 00       	call   80397d <sys_calculate_free_frames>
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
  8001f8:	68 94 4c 80 00       	push   $0x804c94
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 18 1f 00 00       	call   80211c <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 bc 37 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 20 4d 80 00       	push   $0x804d20
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 eb 1e 00 00       	call   80211c <cprintf_colored>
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
  800270:	e8 93 3a 00 00       	call   803d08 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 98 4d 80 00       	push   $0x804d98
  80028f:	6a 0c                	push   $0xc
  800291:	e8 86 1e 00 00       	call   80211c <cprintf_colored>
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
  8002ae:	e8 ca 36 00 00       	call   80397d <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 0d 37 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 6b 31 00 00       	call   80343c <free>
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
  8002fc:	e8 c7 36 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 d0 4d 80 00       	push   $0x804dd0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 fd 1d 00 00       	call   80211c <cprintf_colored>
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
  8003b4:	68 1c 4e 80 00       	push   $0x804e1c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 5c 1d 00 00       	call   80211c <cprintf_colored>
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
  8003d8:	e8 2b 39 00 00       	call   803d08 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 58 4e 80 00       	push   $0x804e58
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 1e 1d 00 00       	call   80211c <cprintf_colored>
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
  800414:	68 90 4e 80 00       	push   $0x804e90
  800419:	6a 03                	push   $0x3
  80041b:	e8 fc 1c 00 00       	call   80211c <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 c5 2d 00 00       	call   8031f2 <malloc>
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
  800479:	68 dc 4e 80 00       	push   $0x804edc
  80047e:	6a 03                	push   $0x3
  800480:	e8 97 1c 00 00       	call   80211c <cprintf_colored>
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
  800542:	68 0c 4f 80 00       	push   $0x804f0c
  800547:	6a 0c                	push   $0xc
  800549:	e8 ce 1b 00 00       	call   80211c <cprintf_colored>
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
  80061c:	68 0c 4f 80 00       	push   $0x804f0c
  800621:	6a 0c                	push   $0xc
  800623:	e8 f4 1a 00 00       	call   80211c <cprintf_colored>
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
  8006f6:	68 0c 4f 80 00       	push   $0x804f0c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 1a 1a 00 00       	call   80211c <cprintf_colored>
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
  8007d0:	68 0c 4f 80 00       	push   $0x804f0c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 40 19 00 00       	call   80211c <cprintf_colored>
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
  8008aa:	68 0c 4f 80 00       	push   $0x804f0c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 66 18 00 00       	call   80211c <cprintf_colored>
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
  800984:	68 0c 4f 80 00       	push   $0x804f0c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 8c 17 00 00       	call   80211c <cprintf_colored>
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
  800a82:	68 0c 4f 80 00       	push   $0x804f0c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 8e 16 00 00       	call   80211c <cprintf_colored>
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
  800b80:	68 0c 4f 80 00       	push   $0x804f0c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 90 15 00 00       	call   80211c <cprintf_colored>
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
  800c7e:	68 0c 4f 80 00       	push   $0x804f0c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 92 14 00 00       	call   80211c <cprintf_colored>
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
  800d7c:	68 0c 4f 80 00       	push   $0x804f0c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 94 13 00 00       	call   80211c <cprintf_colored>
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
  800e69:	68 0c 4f 80 00       	push   $0x804f0c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 a7 12 00 00       	call   80211c <cprintf_colored>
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
  800f56:	68 0c 4f 80 00       	push   $0x804f0c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 ba 11 00 00       	call   80211c <cprintf_colored>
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
  801043:	68 0c 4f 80 00       	push   $0x804f0c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 cd 10 00 00       	call   80211c <cprintf_colored>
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
  801066:	68 5e 4f 80 00       	push   $0x804f5e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 aa 10 00 00       	call   80211c <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 f2 28 00 00       	call   80397d <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 32 29 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 2c 21 00 00       	call   8031f2 <malloc>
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
  8010f0:	68 7c 4f 80 00       	push   $0x804f7c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 20 10 00 00       	call   80211c <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 c4 28 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 b8 4f 80 00       	push   $0x804fb8
  801121:	6a 0c                	push   $0xc
  801123:	e8 f4 0f 00 00       	call   80211c <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 4d 28 00 00       	call   80397d <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 28 50 80 00       	push   $0x805028
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 c8 0f 00 00       	call   80211c <cprintf_colored>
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
  80117e:	e8 6f 20 00 00       	call   8031f2 <malloc>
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
  801225:	68 70 50 80 00       	push   $0x805070
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 eb 0e 00 00       	call   80211c <cprintf_colored>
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
  801256:	e8 ad 2a 00 00       	call   803d08 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 d0 50 80 00       	push   $0x8050d0
  801275:	6a 0c                	push   $0xc
  801277:	e8 a0 0e 00 00       	call   80211c <cprintf_colored>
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
  801297:	e8 1a 17 00 00       	call   8029b6 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 c1 26 00 00       	call   80397d <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 04 27 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 14 51 80 00       	push   $0x805114
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 2a 0e 00 00       	call   80211c <cprintf_colored>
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
  801339:	68 4c 51 80 00       	push   $0x80514c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 6b 51 80 00       	push   $0x80516b
  801348:	e8 d4 0a 00 00       	call   801e21 <_panic>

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
  801391:	68 88 51 80 00       	push   $0x805188
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 6b 51 80 00       	push   $0x80516b
  8013a0:	e8 7c 0a 00 00       	call   801e21 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 a8 51 80 00       	push   $0x8051a8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 68 0d 00 00       	call   80211c <cprintf_colored>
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
  8013e3:	68 00 52 80 00       	push   $0x805200
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 2d 0d 00 00       	call   80211c <cprintf_colored>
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
  801420:	68 4c 52 80 00       	push   $0x80524c
  801425:	6a 03                	push   $0x3
  801427:	e8 f0 0c 00 00       	call   80211c <cprintf_colored>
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
  80149f:	68 8c 52 80 00       	push   $0x80528c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 71 0c 00 00       	call   80211c <cprintf_colored>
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
  80155a:	68 e4 52 80 00       	push   $0x8052e4
  80155f:	6a 03                	push   $0x3
  801561:	e8 b6 0b 00 00       	call   80211c <cprintf_colored>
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
  8015fe:	68 0b 53 80 00       	push   $0x80530b
  801603:	6a 0c                	push   $0xc
  801605:	e8 12 0b 00 00       	call   80211c <cprintf_colored>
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
  80162b:	68 20 53 80 00       	push   $0x805320
  801630:	6a 03                	push   $0x3
  801632:	e8 e5 0a 00 00       	call   80211c <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 7b 23 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 4c 53 80 00       	push   $0x80534c
  801667:	6a 0c                	push   $0xc
  801669:	e8 ae 0a 00 00       	call   80211c <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 04 23 00 00       	call   80397d <sys_calculate_free_frames>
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
  8016cd:	68 b8 53 80 00       	push   $0x8053b8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 43 0a 00 00       	call   80211c <cprintf_colored>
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

extern volatile bool printStats;

void
_main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	81 ec 88 00 00 00    	sub    $0x88,%esp
	printStats = 0;
  8016f7:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016fe:	00 00 00 

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801701:	a1 38 72 94 00       	mov    0x947238,%eax
  801706:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80170c:	a1 38 72 94 00       	mov    0x947238,%eax
  801711:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801717:	39 c2                	cmp    %eax,%edx
  801719:	72 14                	jb     80172f <_main+0x41>
			panic("InitialWSError1: Please increase the WS size");
  80171b:	83 ec 04             	sub    $0x4,%esp
  80171e:	68 10 54 80 00       	push   $0x805410
  801723:	6a 11                	push   $0x11
  801725:	68 3d 54 80 00       	push   $0x80543d
  80172a:	e8 f2 06 00 00       	call   801e21 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  80172f:	83 ec 08             	sub    $0x8,%esp
  801732:	68 54 54 80 00       	push   $0x805454
  801737:	6a 0e                	push   $0xe
  801739:	e8 de 09 00 00       	call   80211c <cprintf_colored>
  80173e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801741:	83 ec 08             	sub    $0x8,%esp
  801744:	68 88 54 80 00       	push   $0x805488
  801749:	6a 0e                	push   $0xe
  80174b:	e8 cc 09 00 00       	call   80211c <cprintf_colored>
  801750:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 e4 54 80 00       	push   $0x8054e4
  80175b:	6a 0e                	push   $0xe
  80175d:	e8 ba 09 00 00       	call   80211c <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp

	int eval = 0;
  801765:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS + 32MB + 4KB
  80176c:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	int freeFrames, usedDiskPages ;

	uint32 *x, *y, *z ;
	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking creation of shared object that is already exists... [20%] \n\n");
  801773:	83 ec 08             	sub    $0x8,%esp
  801776:	68 1c 55 80 00       	push   $0x80551c
  80177b:	6a 03                	push   $0x3
  80177d:	e8 9a 09 00 00       	call   80211c <cprintf_colored>
  801782:	83 c4 10             	add    $0x10,%esp
	bool is_correct = 1;
  801785:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		//int ret = sys_createSharedObject("x", PAGE_SIZE, 1, (void*)&x);
		x = smalloc("x", PAGE_SIZE, 1);
  80178c:	83 ec 04             	sub    $0x4,%esp
  80178f:	6a 01                	push   $0x1
  801791:	68 00 10 00 00       	push   $0x1000
  801796:	68 6d 55 80 00       	push   $0x80556d
  80179b:	e8 b6 1e 00 00       	call   803656 <smalloc>
  8017a0:	83 c4 10             	add    $0x10,%esp
  8017a3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8017a6:	e8 d2 21 00 00       	call   80397d <sys_calculate_free_frames>
  8017ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017ae:	e8 15 22 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  8017b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017b6:	83 ec 04             	sub    $0x4,%esp
  8017b9:	6a 01                	push   $0x1
  8017bb:	68 00 10 00 00       	push   $0x1000
  8017c0:	68 6d 55 80 00       	push   $0x80556d
  8017c5:	e8 8c 1e 00 00       	call   803656 <smalloc>
  8017ca:	83 c4 10             	add    $0x10,%esp
  8017cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (x != NULL) {is_correct = 0;
  8017d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8017d4:	74 19                	je     8017ef <_main+0x101>
  8017d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create an already exists object and corresponding error is not returned!!");}
  8017dd:	83 ec 08             	sub    $0x8,%esp
  8017e0:	68 70 55 80 00       	push   $0x805570
  8017e5:	6a 0c                	push   $0xc
  8017e7:	e8 30 09 00 00       	call   80211c <cprintf_colored>
  8017ec:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8017ef:	e8 89 21 00 00       	call   80397d <sys_calculate_free_frames>
  8017f4:	89 c2                	mov    %eax,%edx
  8017f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017f9:	39 c2                	cmp    %eax,%edx
  8017fb:	74 19                	je     801816 <_main+0x128>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exists");}
  8017fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801804:	83 ec 08             	sub    $0x8,%esp
  801807:	68 c8 55 80 00       	push   $0x8055c8
  80180c:	6a 0c                	push   $0xc
  80180e:	e8 09 09 00 00       	call   80211c <cprintf_colored>
  801813:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801816:	e8 ad 21 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  80181b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80181e:	74 19                	je     801839 <_main+0x14b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801820:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801827:	83 ec 08             	sub    $0x8,%esp
  80182a:	68 28 56 80 00       	push   $0x805628
  80182f:	6a 0c                	push   $0xc
  801831:	e8 e6 08 00 00       	call   80211c <cprintf_colored>
  801836:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801839:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80183d:	74 04                	je     801843 <_main+0x155>
  80183f:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking getting shared object that is NOT exists... [40%]\n\n");
  801843:	83 ec 08             	sub    $0x8,%esp
  801846:	68 48 56 80 00       	push   $0x805648
  80184b:	6a 03                	push   $0x3
  80184d:	e8 ca 08 00 00       	call   80211c <cprintf_colored>
  801852:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801855:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		x = sget(myEnv->env_id, "xx");
  80185c:	a1 38 72 94 00       	mov    0x947238,%eax
  801861:	8b 40 08             	mov    0x8(%eax),%eax
  801864:	83 ec 08             	sub    $0x8,%esp
  801867:	68 90 56 80 00       	push   $0x805690
  80186c:	50                   	push   %eax
  80186d:	e8 9a 1e 00 00       	call   80370c <sget>
  801872:	83 c4 10             	add    $0x10,%esp
  801875:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801878:	e8 00 21 00 00       	call   80397d <sys_calculate_free_frames>
  80187d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801880:	e8 43 21 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  801885:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != NULL)
  801888:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80188c:	74 19                	je     8018a7 <_main+0x1b9>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  80188e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801895:	83 ec 08             	sub    $0x8,%esp
  801898:	68 94 56 80 00       	push   $0x805694
  80189d:	6a 0c                	push   $0xc
  80189f:	e8 78 08 00 00       	call   80211c <cprintf_colored>
  8018a4:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8018a7:	e8 d1 20 00 00       	call   80397d <sys_calculate_free_frames>
  8018ac:	89 c2                	mov    %eax,%edx
  8018ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b1:	39 c2                	cmp    %eax,%edx
  8018b3:	74 19                	je     8018ce <_main+0x1e0>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  8018b5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bc:	83 ec 08             	sub    $0x8,%esp
  8018bf:	68 e8 56 80 00       	push   $0x8056e8
  8018c4:	6a 0c                	push   $0xc
  8018c6:	e8 51 08 00 00       	call   80211c <cprintf_colored>
  8018cb:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  8018ce:	e8 f5 20 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  8018d3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018d6:	74 19                	je     8018f1 <_main+0x203>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8018d8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018df:	83 ec 08             	sub    $0x8,%esp
  8018e2:	68 28 56 80 00       	push   $0x805628
  8018e7:	6a 0c                	push   $0xc
  8018e9:	e8 2e 08 00 00       	call   80211c <cprintf_colored>
  8018ee:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8018f1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018f5:	74 04                	je     8018fb <_main+0x20d>
  8018f7:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		is_correct = 1;
  8018fb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		int size;
		int xID = sys_get_share_info(myEnv->env_id, "x", &size);
  801902:	a1 38 72 94 00       	mov    0x947238,%eax
  801907:	8b 40 08             	mov    0x8(%eax),%eax
  80190a:	89 c2                	mov    %eax,%edx
  80190c:	83 ec 04             	sub    $0x4,%esp
  80190f:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  801912:	50                   	push   %eax
  801913:	68 6d 55 80 00       	push   $0x80556d
  801918:	52                   	push   %edx
  801919:	e8 61 21 00 00       	call   803a7f <sys_get_share_info>
  80191e:	83 c4 10             	add    $0x10,%esp
  801921:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int wrongID = xID & 0xfffffff1 ;
  801924:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801927:	83 e0 f1             	and    $0xfffffff1,%eax
  80192a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		ret = sys_get_shared_object(wrongID, (void*)x);
  80192d:	83 ec 08             	sub    $0x8,%esp
  801930:	ff 75 e4             	pushl  -0x1c(%ebp)
  801933:	ff 75 d4             	pushl  -0x2c(%ebp)
  801936:	e8 62 21 00 00       	call   803a9d <sys_get_shared_object>
  80193b:	83 c4 10             	add    $0x10,%esp
  80193e:	89 45 d0             	mov    %eax,-0x30(%ebp)

		freeFrames = sys_calculate_free_frames() ;
  801941:	e8 37 20 00 00       	call   80397d <sys_calculate_free_frames>
  801946:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801949:	e8 7a 20 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  80194e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_SHARED_MEM_NOT_EXISTS)
  801951:	83 7d d0 ef          	cmpl   $0xffffffef,-0x30(%ebp)
  801955:	74 19                	je     801970 <_main+0x282>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  801957:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80195e:	83 ec 08             	sub    $0x8,%esp
  801961:	68 94 56 80 00       	push   $0x805694
  801966:	6a 0c                	push   $0xc
  801968:	e8 af 07 00 00       	call   80211c <cprintf_colored>
  80196d:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801970:	e8 08 20 00 00       	call   80397d <sys_calculate_free_frames>
  801975:	89 c2                	mov    %eax,%edx
  801977:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80197a:	39 c2                	cmp    %eax,%edx
  80197c:	74 19                	je     801997 <_main+0x2a9>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  80197e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801985:	83 ec 08             	sub    $0x8,%esp
  801988:	68 e8 56 80 00       	push   $0x8056e8
  80198d:	6a 0c                	push   $0xc
  80198f:	e8 88 07 00 00       	call   80211c <cprintf_colored>
  801994:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801997:	e8 2c 20 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  80199c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80199f:	74 19                	je     8019ba <_main+0x2cc>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8019a1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019a8:	83 ec 08             	sub    $0x8,%esp
  8019ab:	68 28 56 80 00       	push   $0x805628
  8019b0:	6a 0c                	push   $0xc
  8019b2:	e8 65 07 00 00       	call   80211c <cprintf_colored>
  8019b7:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8019ba:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019be:	74 04                	je     8019c4 <_main+0x2d6>
  8019c0:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking the creation of shared object that exceeds the SHARED area limit... [20%]\n\n");
  8019c4:	83 ec 08             	sub    $0x8,%esp
  8019c7:	68 44 57 80 00       	push   $0x805744
  8019cc:	6a 03                	push   $0x3
  8019ce:	e8 49 07 00 00       	call   80211c <cprintf_colored>
  8019d3:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  8019d6:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		freeFrames = sys_calculate_free_frames() ;
  8019dd:	e8 9b 1f 00 00       	call   80397d <sys_calculate_free_frames>
  8019e2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019e5:	e8 de 1f 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  8019ea:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 size = USER_HEAP_MAX - pagealloc_start - PAGE_SIZE + 1;
  8019ed:	b8 01 f0 ff 9f       	mov    $0x9ffff001,%eax
  8019f2:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8019f5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		y = smalloc("y", size, 1);
  8019f8:	83 ec 04             	sub    $0x4,%esp
  8019fb:	6a 01                	push   $0x1
  8019fd:	ff 75 cc             	pushl  -0x34(%ebp)
  801a00:	68 a4 57 80 00       	push   $0x8057a4
  801a05:	e8 4c 1c 00 00       	call   803656 <smalloc>
  801a0a:	83 c4 10             	add    $0x10,%esp
  801a0d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801a10:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801a14:	74 19                	je     801a2f <_main+0x341>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the SHARED area limit and the corresponding error is not returned!!");}
  801a16:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1d:	83 ec 08             	sub    $0x8,%esp
  801a20:	68 a8 57 80 00       	push   $0x8057a8
  801a25:	6a 0c                	push   $0xc
  801a27:	e8 f0 06 00 00       	call   80211c <cprintf_colored>
  801a2c:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801a2f:	e8 49 1f 00 00       	call   80397d <sys_calculate_free_frames>
  801a34:	89 c2                	mov    %eax,%edx
  801a36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a39:	39 c2                	cmp    %eax,%edx
  801a3b:	74 19                	je     801a56 <_main+0x368>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the SHARED area limit");}
  801a3d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a44:	83 ec 08             	sub    $0x8,%esp
  801a47:	68 1c 58 80 00       	push   $0x80581c
  801a4c:	6a 0c                	push   $0xc
  801a4e:	e8 c9 06 00 00       	call   80211c <cprintf_colored>
  801a53:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a56:	e8 6d 1f 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  801a5b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a5e:	74 19                	je     801a79 <_main+0x38b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801a60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a67:	83 ec 08             	sub    $0x8,%esp
  801a6a:	68 28 56 80 00       	push   $0x805628
  801a6f:	6a 0c                	push   $0xc
  801a71:	e8 a6 06 00 00       	call   80211c <cprintf_colored>
  801a76:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801a79:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a7d:	74 04                	je     801a83 <_main+0x395>
  801a7f:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
  801a83:	83 ec 08             	sub    $0x8,%esp
  801a86:	68 90 58 80 00       	push   $0x805890
  801a8b:	6a 03                	push   $0x3
  801a8d:	e8 8a 06 00 00       	call   80211c <cprintf_colored>
  801a92:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801a95:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801a9c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa3:	eb 2b                	jmp    801ad0 <_main+0x3e2>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
  801aa5:	83 ec 08             	sub    $0x8,%esp
  801aa8:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801aab:	50                   	push   %eax
  801aac:	ff 75 ec             	pushl  -0x14(%ebp)
  801aaf:	e8 69 12 00 00       	call   802d1d <ltostr>
  801ab4:	83 c4 10             	add    $0x10,%esp
			y = smalloc(name, 4, 1);
  801ab7:	83 ec 04             	sub    $0x4,%esp
  801aba:	6a 01                	push   $0x1
  801abc:	6a 04                	push   $0x4
  801abe:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801ac1:	50                   	push   %eax
  801ac2:	e8 8f 1b 00 00       	call   803656 <smalloc>
  801ac7:	83 c4 10             	add    $0x10,%esp
  801aca:	89 45 c8             	mov    %eax,-0x38(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
	is_correct = 1;
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801acd:	ff 45 ec             	incl   -0x14(%ebp)
  801ad0:	83 7d ec 1e          	cmpl   $0x1e,-0x14(%ebp)
  801ad4:	7e cf                	jle    801aa5 <_main+0x3b7>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
			y = smalloc(name, 4, 1);
		}
		cprintf("free share handles = %d\n", LIST_SIZE(&(myEnv->shareHandles.share_handles_list)));
  801ad6:	a1 38 72 94 00       	mov    0x947238,%eax
  801adb:	8b 80 2c 0f 00 00    	mov    0xf2c(%eax),%eax
  801ae1:	83 ec 08             	sub    $0x8,%esp
  801ae4:	50                   	push   %eax
  801ae5:	68 da 58 80 00       	push   $0x8058da
  801aea:	e8 00 06 00 00       	call   8020ef <cprintf>
  801aef:	83 c4 10             	add    $0x10,%esp
		freeFrames = sys_calculate_free_frames() ;
  801af2:	e8 86 1e 00 00       	call   80397d <sys_calculate_free_frames>
  801af7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801afa:	e8 c9 1e 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  801aff:	89 45 dc             	mov    %eax,-0x24(%ebp)
		y = smalloc("ExtraVar", 5, 1);
  801b02:	83 ec 04             	sub    $0x4,%esp
  801b05:	6a 01                	push   $0x1
  801b07:	6a 05                	push   $0x5
  801b09:	68 f3 58 80 00       	push   $0x8058f3
  801b0e:	e8 43 1b 00 00       	call   803656 <smalloc>
  801b13:	83 c4 10             	add    $0x10,%esp
  801b16:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801b19:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801b1d:	74 19                	je     801b38 <_main+0x44a>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the number of allowed share handles!!");}
  801b1f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b26:	83 ec 08             	sub    $0x8,%esp
  801b29:	68 fc 58 80 00       	push   $0x8058fc
  801b2e:	6a 0c                	push   $0xc
  801b30:	e8 e7 05 00 00       	call   80211c <cprintf_colored>
  801b35:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801b38:	e8 40 1e 00 00       	call   80397d <sys_calculate_free_frames>
  801b3d:	89 c2                	mov    %eax,%edx
  801b3f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b42:	39 c2                	cmp    %eax,%edx
  801b44:	74 19                	je     801b5f <_main+0x471>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the # share handles");}
  801b46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b4d:	83 ec 08             	sub    $0x8,%esp
  801b50:	68 54 59 80 00       	push   $0x805954
  801b55:	6a 0c                	push   $0xc
  801b57:	e8 c0 05 00 00       	call   80211c <cprintf_colored>
  801b5c:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801b5f:	e8 64 1e 00 00       	call   8039c8 <sys_pf_calculate_allocated_pages>
  801b64:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b67:	74 19                	je     801b82 <_main+0x494>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801b69:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b70:	83 ec 08             	sub    $0x8,%esp
  801b73:	68 28 56 80 00       	push   $0x805628
  801b78:	6a 0c                	push   $0xc
  801b7a:	e8 9d 05 00 00       	call   80211c <cprintf_colored>
  801b7f:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801b82:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b86:	74 04                	je     801b8c <_main+0x49e>
  801b88:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest of Shared Variables [Create & Get: Special Cases] completed. Eval = %d%%\n\n", eval);
  801b8c:	83 ec 04             	sub    $0x4,%esp
  801b8f:	ff 75 f4             	pushl  -0xc(%ebp)
  801b92:	68 c8 59 80 00       	push   $0x8059c8
  801b97:	6a 0a                	push   $0xa
  801b99:	e8 7e 05 00 00       	call   80211c <cprintf_colored>
  801b9e:	83 c4 10             	add    $0x10,%esp

}
  801ba1:	90                   	nop
  801ba2:	c9                   	leave  
  801ba3:	c3                   	ret    

00801ba4 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801ba4:	55                   	push   %ebp
  801ba5:	89 e5                	mov    %esp,%ebp
  801ba7:	57                   	push   %edi
  801ba8:	56                   	push   %esi
  801ba9:	53                   	push   %ebx
  801baa:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801bb0:	e8 90 1f 00 00       	call   803b45 <sys_getenvindex>
  801bb5:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801bb8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bbb:	89 d0                	mov    %edx,%eax
  801bbd:	c1 e0 03             	shl    $0x3,%eax
  801bc0:	01 d0                	add    %edx,%eax
  801bc2:	c1 e0 07             	shl    $0x7,%eax
  801bc5:	01 d0                	add    %edx,%eax
  801bc7:	c1 e0 02             	shl    $0x2,%eax
  801bca:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801bcf:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801bd4:	a1 38 72 94 00       	mov    0x947238,%eax
  801bd9:	8a 40 18             	mov    0x18(%eax),%al
  801bdc:	84 c0                	test   %al,%al
  801bde:	74 0d                	je     801bed <libmain+0x49>
		binaryname = myEnv->prog_name;
  801be0:	a1 38 72 94 00       	mov    0x947238,%eax
  801be5:	83 c0 18             	add    $0x18,%eax
  801be8:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801bed:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bf1:	7e 0a                	jle    801bfd <libmain+0x59>
		binaryname = argv[0];
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	8b 00                	mov    (%eax),%eax
  801bf8:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801bfd:	83 ec 08             	sub    $0x8,%esp
  801c00:	ff 75 0c             	pushl  0xc(%ebp)
  801c03:	ff 75 08             	pushl  0x8(%ebp)
  801c06:	e8 e3 fa ff ff       	call   8016ee <_main>
  801c0b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801c0e:	a1 00 70 80 00       	mov    0x807000,%eax
  801c13:	85 c0                	test   %eax,%eax
  801c15:	0f 84 d4 01 00 00    	je     801def <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801c1b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c21:	bb 97 5b 80 00       	mov    $0x805b97,%ebx
  801c26:	ba 0e 00 00 00       	mov    $0xe,%edx
  801c2b:	89 c7                	mov    %eax,%edi
  801c2d:	89 de                	mov    %ebx,%esi
  801c2f:	89 d1                	mov    %edx,%ecx
  801c31:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c33:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801c39:	b9 56 00 00 00       	mov    $0x56,%ecx
  801c3e:	b0 00                	mov    $0x0,%al
  801c40:	89 d7                	mov    %edx,%edi
  801c42:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801c44:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801c4b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801c4e:	83 ec 08             	sub    $0x8,%esp
  801c51:	50                   	push   %eax
  801c52:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c58:	50                   	push   %eax
  801c59:	e8 e7 20 00 00       	call   803d45 <sys_utilities>
  801c5e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801c61:	e8 67 1c 00 00       	call   8038cd <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801c66:	83 ec 0c             	sub    $0xc,%esp
  801c69:	68 34 5a 80 00       	push   $0x805a34
  801c6e:	e8 7c 04 00 00       	call   8020ef <cprintf>
  801c73:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801c76:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c79:	85 c0                	test   %eax,%eax
  801c7b:	74 58                	je     801cd5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801c7d:	e8 e1 20 00 00       	call   803d63 <sys_get_optimal_num_faults>
  801c82:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801c85:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801c8b:	bb fb 5b 80 00       	mov    $0x805bfb,%ebx
  801c90:	ba 11 00 00 00       	mov    $0x11,%edx
  801c95:	89 c7                	mov    %eax,%edi
  801c97:	89 de                	mov    %ebx,%esi
  801c99:	89 d1                	mov    %edx,%ecx
  801c9b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c9d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801ca0:	b9 53 00 00 00       	mov    $0x53,%ecx
  801ca5:	b0 00                	mov    $0x0,%al
  801ca7:	89 d7                	mov    %edx,%edi
  801ca9:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801cab:	83 ec 08             	sub    $0x8,%esp
  801cae:	ff 75 dc             	pushl  -0x24(%ebp)
  801cb1:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801cb7:	50                   	push   %eax
  801cb8:	e8 88 20 00 00       	call   803d45 <sys_utilities>
  801cbd:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801cc0:	83 ec 08             	sub    $0x8,%esp
  801cc3:	ff 75 dc             	pushl  -0x24(%ebp)
  801cc6:	68 5c 5a 80 00       	push   $0x805a5c
  801ccb:	e8 1f 04 00 00       	call   8020ef <cprintf>
  801cd0:	83 c4 10             	add    $0x10,%esp
  801cd3:	eb 59                	jmp    801d2e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801cd5:	a1 38 72 94 00       	mov    0x947238,%eax
  801cda:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801ce0:	a1 38 72 94 00       	mov    0x947238,%eax
  801ce5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801ceb:	83 ec 04             	sub    $0x4,%esp
  801cee:	52                   	push   %edx
  801cef:	50                   	push   %eax
  801cf0:	68 80 5a 80 00       	push   $0x805a80
  801cf5:	e8 f5 03 00 00       	call   8020ef <cprintf>
  801cfa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801cfd:	a1 38 72 94 00       	mov    0x947238,%eax
  801d02:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801d08:	a1 38 72 94 00       	mov    0x947238,%eax
  801d0d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801d13:	a1 38 72 94 00       	mov    0x947238,%eax
  801d18:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801d1e:	51                   	push   %ecx
  801d1f:	52                   	push   %edx
  801d20:	50                   	push   %eax
  801d21:	68 ac 5a 80 00       	push   $0x805aac
  801d26:	e8 c4 03 00 00       	call   8020ef <cprintf>
  801d2b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801d2e:	a1 38 72 94 00       	mov    0x947238,%eax
  801d33:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801d39:	83 ec 08             	sub    $0x8,%esp
  801d3c:	50                   	push   %eax
  801d3d:	68 09 5b 80 00       	push   $0x805b09
  801d42:	e8 a8 03 00 00       	call   8020ef <cprintf>
  801d47:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801d4a:	83 ec 0c             	sub    $0xc,%esp
  801d4d:	68 22 5b 80 00       	push   $0x805b22
  801d52:	e8 98 03 00 00       	call   8020ef <cprintf>
  801d57:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d5a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801d61:	eb 29                	jmp    801d8c <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801d63:	a1 38 72 94 00       	mov    0x947238,%eax
  801d68:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d6b:	81 c2 74 04 00 00    	add    $0x474,%edx
  801d71:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801d75:	83 ec 04             	sub    $0x4,%esp
  801d78:	50                   	push   %eax
  801d79:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d7c:	68 3e 5b 80 00       	push   $0x805b3e
  801d81:	e8 69 03 00 00       	call   8020ef <cprintf>
  801d86:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d89:	ff 45 e4             	incl   -0x1c(%ebp)
  801d8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d90:	7e d1                	jle    801d63 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801d92:	83 ec 0c             	sub    $0xc,%esp
  801d95:	68 4d 5b 80 00       	push   $0x805b4d
  801d9a:	e8 50 03 00 00       	call   8020ef <cprintf>
  801d9f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801da2:	a1 38 72 94 00       	mov    0x947238,%eax
  801da7:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801dad:	83 ec 08             	sub    $0x8,%esp
  801db0:	50                   	push   %eax
  801db1:	68 54 5b 80 00       	push   $0x805b54
  801db6:	e8 34 03 00 00       	call   8020ef <cprintf>
  801dbb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801dbe:	a1 38 72 94 00       	mov    0x947238,%eax
  801dc3:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801dc9:	83 ec 08             	sub    $0x8,%esp
  801dcc:	50                   	push   %eax
  801dcd:	68 74 5b 80 00       	push   $0x805b74
  801dd2:	e8 18 03 00 00       	call   8020ef <cprintf>
  801dd7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801dda:	83 ec 0c             	sub    $0xc,%esp
  801ddd:	68 34 5a 80 00       	push   $0x805a34
  801de2:	e8 08 03 00 00       	call   8020ef <cprintf>
  801de7:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801dea:	e8 f8 1a 00 00       	call   8038e7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801def:	e8 1f 00 00 00       	call   801e13 <exit>
}
  801df4:	90                   	nop
  801df5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801df8:	5b                   	pop    %ebx
  801df9:	5e                   	pop    %esi
  801dfa:	5f                   	pop    %edi
  801dfb:	5d                   	pop    %ebp
  801dfc:	c3                   	ret    

00801dfd <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801dfd:	55                   	push   %ebp
  801dfe:	89 e5                	mov    %esp,%ebp
  801e00:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801e03:	83 ec 0c             	sub    $0xc,%esp
  801e06:	6a 00                	push   $0x0
  801e08:	e8 04 1d 00 00       	call   803b11 <sys_destroy_env>
  801e0d:	83 c4 10             	add    $0x10,%esp
}
  801e10:	90                   	nop
  801e11:	c9                   	leave  
  801e12:	c3                   	ret    

00801e13 <exit>:

void
exit(void)
{
  801e13:	55                   	push   %ebp
  801e14:	89 e5                	mov    %esp,%ebp
  801e16:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801e19:	e8 59 1d 00 00       	call   803b77 <sys_exit_env>
}
  801e1e:	90                   	nop
  801e1f:	c9                   	leave  
  801e20:	c3                   	ret    

00801e21 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801e21:	55                   	push   %ebp
  801e22:	89 e5                	mov    %esp,%ebp
  801e24:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801e27:	8d 45 10             	lea    0x10(%ebp),%eax
  801e2a:	83 c0 04             	add    $0x4,%eax
  801e2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801e30:	a1 28 73 94 00       	mov    0x947328,%eax
  801e35:	85 c0                	test   %eax,%eax
  801e37:	74 16                	je     801e4f <_panic+0x2e>
		cprintf("%s: ", argv0);
  801e39:	a1 28 73 94 00       	mov    0x947328,%eax
  801e3e:	83 ec 08             	sub    $0x8,%esp
  801e41:	50                   	push   %eax
  801e42:	68 60 5c 80 00       	push   $0x805c60
  801e47:	e8 a3 02 00 00       	call   8020ef <cprintf>
  801e4c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801e4f:	a1 04 70 80 00       	mov    0x807004,%eax
  801e54:	83 ec 0c             	sub    $0xc,%esp
  801e57:	ff 75 0c             	pushl  0xc(%ebp)
  801e5a:	ff 75 08             	pushl  0x8(%ebp)
  801e5d:	50                   	push   %eax
  801e5e:	68 68 5c 80 00       	push   $0x805c68
  801e63:	6a 74                	push   $0x74
  801e65:	e8 b2 02 00 00       	call   80211c <cprintf_colored>
  801e6a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801e6d:	8b 45 10             	mov    0x10(%ebp),%eax
  801e70:	83 ec 08             	sub    $0x8,%esp
  801e73:	ff 75 f4             	pushl  -0xc(%ebp)
  801e76:	50                   	push   %eax
  801e77:	e8 04 02 00 00       	call   802080 <vcprintf>
  801e7c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801e7f:	83 ec 08             	sub    $0x8,%esp
  801e82:	6a 00                	push   $0x0
  801e84:	68 90 5c 80 00       	push   $0x805c90
  801e89:	e8 f2 01 00 00       	call   802080 <vcprintf>
  801e8e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801e91:	e8 7d ff ff ff       	call   801e13 <exit>

	// should not return here
	while (1) ;
  801e96:	eb fe                	jmp    801e96 <_panic+0x75>

00801e98 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801e98:	55                   	push   %ebp
  801e99:	89 e5                	mov    %esp,%ebp
  801e9b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801e9e:	a1 38 72 94 00       	mov    0x947238,%eax
  801ea3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801ea9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eac:	39 c2                	cmp    %eax,%edx
  801eae:	74 14                	je     801ec4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801eb0:	83 ec 04             	sub    $0x4,%esp
  801eb3:	68 94 5c 80 00       	push   $0x805c94
  801eb8:	6a 26                	push   $0x26
  801eba:	68 e0 5c 80 00       	push   $0x805ce0
  801ebf:	e8 5d ff ff ff       	call   801e21 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ec4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801ecb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ed2:	e9 c5 00 00 00       	jmp    801f9c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ed7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eda:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee4:	01 d0                	add    %edx,%eax
  801ee6:	8b 00                	mov    (%eax),%eax
  801ee8:	85 c0                	test   %eax,%eax
  801eea:	75 08                	jne    801ef4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801eec:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801eef:	e9 a5 00 00 00       	jmp    801f99 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ef4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801efb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801f02:	eb 69                	jmp    801f6d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801f04:	a1 38 72 94 00       	mov    0x947238,%eax
  801f09:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801f0f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f12:	89 d0                	mov    %edx,%eax
  801f14:	01 c0                	add    %eax,%eax
  801f16:	01 d0                	add    %edx,%eax
  801f18:	c1 e0 03             	shl    $0x3,%eax
  801f1b:	01 c8                	add    %ecx,%eax
  801f1d:	8a 40 04             	mov    0x4(%eax),%al
  801f20:	84 c0                	test   %al,%al
  801f22:	75 46                	jne    801f6a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f24:	a1 38 72 94 00       	mov    0x947238,%eax
  801f29:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801f2f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f32:	89 d0                	mov    %edx,%eax
  801f34:	01 c0                	add    %eax,%eax
  801f36:	01 d0                	add    %edx,%eax
  801f38:	c1 e0 03             	shl    $0x3,%eax
  801f3b:	01 c8                	add    %ecx,%eax
  801f3d:	8b 00                	mov    (%eax),%eax
  801f3f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801f42:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f45:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f4a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801f4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801f56:	8b 45 08             	mov    0x8(%ebp),%eax
  801f59:	01 c8                	add    %ecx,%eax
  801f5b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f5d:	39 c2                	cmp    %eax,%edx
  801f5f:	75 09                	jne    801f6a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801f61:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801f68:	eb 15                	jmp    801f7f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f6a:	ff 45 e8             	incl   -0x18(%ebp)
  801f6d:	a1 38 72 94 00       	mov    0x947238,%eax
  801f72:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801f78:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f7b:	39 c2                	cmp    %eax,%edx
  801f7d:	77 85                	ja     801f04 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801f7f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f83:	75 14                	jne    801f99 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801f85:	83 ec 04             	sub    $0x4,%esp
  801f88:	68 ec 5c 80 00       	push   $0x805cec
  801f8d:	6a 3a                	push   $0x3a
  801f8f:	68 e0 5c 80 00       	push   $0x805ce0
  801f94:	e8 88 fe ff ff       	call   801e21 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801f99:	ff 45 f0             	incl   -0x10(%ebp)
  801f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801fa2:	0f 8c 2f ff ff ff    	jl     801ed7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801fa8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801faf:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801fb6:	eb 26                	jmp    801fde <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801fb8:	a1 38 72 94 00       	mov    0x947238,%eax
  801fbd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801fc3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fc6:	89 d0                	mov    %edx,%eax
  801fc8:	01 c0                	add    %eax,%eax
  801fca:	01 d0                	add    %edx,%eax
  801fcc:	c1 e0 03             	shl    $0x3,%eax
  801fcf:	01 c8                	add    %ecx,%eax
  801fd1:	8a 40 04             	mov    0x4(%eax),%al
  801fd4:	3c 01                	cmp    $0x1,%al
  801fd6:	75 03                	jne    801fdb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801fd8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fdb:	ff 45 e0             	incl   -0x20(%ebp)
  801fde:	a1 38 72 94 00       	mov    0x947238,%eax
  801fe3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801fe9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fec:	39 c2                	cmp    %eax,%edx
  801fee:	77 c8                	ja     801fb8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801ff0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801ff6:	74 14                	je     80200c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801ff8:	83 ec 04             	sub    $0x4,%esp
  801ffb:	68 40 5d 80 00       	push   $0x805d40
  802000:	6a 44                	push   $0x44
  802002:	68 e0 5c 80 00       	push   $0x805ce0
  802007:	e8 15 fe ff ff       	call   801e21 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80200c:	90                   	nop
  80200d:	c9                   	leave  
  80200e:	c3                   	ret    

0080200f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80200f:	55                   	push   %ebp
  802010:	89 e5                	mov    %esp,%ebp
  802012:	53                   	push   %ebx
  802013:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802016:	8b 45 0c             	mov    0xc(%ebp),%eax
  802019:	8b 00                	mov    (%eax),%eax
  80201b:	8d 48 01             	lea    0x1(%eax),%ecx
  80201e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802021:	89 0a                	mov    %ecx,(%edx)
  802023:	8b 55 08             	mov    0x8(%ebp),%edx
  802026:	88 d1                	mov    %dl,%cl
  802028:	8b 55 0c             	mov    0xc(%ebp),%edx
  80202b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80202f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802032:	8b 00                	mov    (%eax),%eax
  802034:	3d ff 00 00 00       	cmp    $0xff,%eax
  802039:	75 30                	jne    80206b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80203b:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  802041:	a0 40 72 94 00       	mov    0x947240,%al
  802046:	0f b6 c0             	movzbl %al,%eax
  802049:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80204c:	8b 09                	mov    (%ecx),%ecx
  80204e:	89 cb                	mov    %ecx,%ebx
  802050:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802053:	83 c1 08             	add    $0x8,%ecx
  802056:	52                   	push   %edx
  802057:	50                   	push   %eax
  802058:	53                   	push   %ebx
  802059:	51                   	push   %ecx
  80205a:	e8 2a 18 00 00       	call   803889 <sys_cputs>
  80205f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802062:	8b 45 0c             	mov    0xc(%ebp),%eax
  802065:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80206b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80206e:	8b 40 04             	mov    0x4(%eax),%eax
  802071:	8d 50 01             	lea    0x1(%eax),%edx
  802074:	8b 45 0c             	mov    0xc(%ebp),%eax
  802077:	89 50 04             	mov    %edx,0x4(%eax)
}
  80207a:	90                   	nop
  80207b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80207e:	c9                   	leave  
  80207f:	c3                   	ret    

00802080 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802080:	55                   	push   %ebp
  802081:	89 e5                	mov    %esp,%ebp
  802083:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802089:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802090:	00 00 00 
	b.cnt = 0;
  802093:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80209a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80209d:	ff 75 0c             	pushl  0xc(%ebp)
  8020a0:	ff 75 08             	pushl  0x8(%ebp)
  8020a3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020a9:	50                   	push   %eax
  8020aa:	68 0f 20 80 00       	push   $0x80200f
  8020af:	e8 5a 02 00 00       	call   80230e <vprintfmt>
  8020b4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8020b7:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  8020bd:	a0 40 72 94 00       	mov    0x947240,%al
  8020c2:	0f b6 c0             	movzbl %al,%eax
  8020c5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8020cb:	52                   	push   %edx
  8020cc:	50                   	push   %eax
  8020cd:	51                   	push   %ecx
  8020ce:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020d4:	83 c0 08             	add    $0x8,%eax
  8020d7:	50                   	push   %eax
  8020d8:	e8 ac 17 00 00       	call   803889 <sys_cputs>
  8020dd:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8020e0:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  8020e7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8020ed:	c9                   	leave  
  8020ee:	c3                   	ret    

008020ef <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8020ef:	55                   	push   %ebp
  8020f0:	89 e5                	mov    %esp,%ebp
  8020f2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8020f5:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  8020fc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8020ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802102:	8b 45 08             	mov    0x8(%ebp),%eax
  802105:	83 ec 08             	sub    $0x8,%esp
  802108:	ff 75 f4             	pushl  -0xc(%ebp)
  80210b:	50                   	push   %eax
  80210c:	e8 6f ff ff ff       	call   802080 <vcprintf>
  802111:	83 c4 10             	add    $0x10,%esp
  802114:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802117:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80211a:	c9                   	leave  
  80211b:	c3                   	ret    

0080211c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80211c:	55                   	push   %ebp
  80211d:	89 e5                	mov    %esp,%ebp
  80211f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802122:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802129:	8b 45 08             	mov    0x8(%ebp),%eax
  80212c:	c1 e0 08             	shl    $0x8,%eax
  80212f:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  802134:	8d 45 0c             	lea    0xc(%ebp),%eax
  802137:	83 c0 04             	add    $0x4,%eax
  80213a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80213d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802140:	83 ec 08             	sub    $0x8,%esp
  802143:	ff 75 f4             	pushl  -0xc(%ebp)
  802146:	50                   	push   %eax
  802147:	e8 34 ff ff ff       	call   802080 <vcprintf>
  80214c:	83 c4 10             	add    $0x10,%esp
  80214f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802152:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  802159:	07 00 00 

	return cnt;
  80215c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80215f:	c9                   	leave  
  802160:	c3                   	ret    

00802161 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802161:	55                   	push   %ebp
  802162:	89 e5                	mov    %esp,%ebp
  802164:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802167:	e8 61 17 00 00       	call   8038cd <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80216c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80216f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802172:	8b 45 08             	mov    0x8(%ebp),%eax
  802175:	83 ec 08             	sub    $0x8,%esp
  802178:	ff 75 f4             	pushl  -0xc(%ebp)
  80217b:	50                   	push   %eax
  80217c:	e8 ff fe ff ff       	call   802080 <vcprintf>
  802181:	83 c4 10             	add    $0x10,%esp
  802184:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802187:	e8 5b 17 00 00       	call   8038e7 <sys_unlock_cons>
	return cnt;
  80218c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80218f:	c9                   	leave  
  802190:	c3                   	ret    

00802191 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802191:	55                   	push   %ebp
  802192:	89 e5                	mov    %esp,%ebp
  802194:	53                   	push   %ebx
  802195:	83 ec 14             	sub    $0x14,%esp
  802198:	8b 45 10             	mov    0x10(%ebp),%eax
  80219b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80219e:	8b 45 14             	mov    0x14(%ebp),%eax
  8021a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8021a4:	8b 45 18             	mov    0x18(%ebp),%eax
  8021a7:	ba 00 00 00 00       	mov    $0x0,%edx
  8021ac:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8021af:	77 55                	ja     802206 <printnum+0x75>
  8021b1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8021b4:	72 05                	jb     8021bb <printnum+0x2a>
  8021b6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8021b9:	77 4b                	ja     802206 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8021bb:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8021be:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8021c1:	8b 45 18             	mov    0x18(%ebp),%eax
  8021c4:	ba 00 00 00 00       	mov    $0x0,%edx
  8021c9:	52                   	push   %edx
  8021ca:	50                   	push   %eax
  8021cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8021ce:	ff 75 f0             	pushl  -0x10(%ebp)
  8021d1:	e8 52 27 00 00       	call   804928 <__udivdi3>
  8021d6:	83 c4 10             	add    $0x10,%esp
  8021d9:	83 ec 04             	sub    $0x4,%esp
  8021dc:	ff 75 20             	pushl  0x20(%ebp)
  8021df:	53                   	push   %ebx
  8021e0:	ff 75 18             	pushl  0x18(%ebp)
  8021e3:	52                   	push   %edx
  8021e4:	50                   	push   %eax
  8021e5:	ff 75 0c             	pushl  0xc(%ebp)
  8021e8:	ff 75 08             	pushl  0x8(%ebp)
  8021eb:	e8 a1 ff ff ff       	call   802191 <printnum>
  8021f0:	83 c4 20             	add    $0x20,%esp
  8021f3:	eb 1a                	jmp    80220f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8021f5:	83 ec 08             	sub    $0x8,%esp
  8021f8:	ff 75 0c             	pushl  0xc(%ebp)
  8021fb:	ff 75 20             	pushl  0x20(%ebp)
  8021fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802201:	ff d0                	call   *%eax
  802203:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802206:	ff 4d 1c             	decl   0x1c(%ebp)
  802209:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80220d:	7f e6                	jg     8021f5 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80220f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802212:	bb 00 00 00 00       	mov    $0x0,%ebx
  802217:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80221d:	53                   	push   %ebx
  80221e:	51                   	push   %ecx
  80221f:	52                   	push   %edx
  802220:	50                   	push   %eax
  802221:	e8 12 28 00 00       	call   804a38 <__umoddi3>
  802226:	83 c4 10             	add    $0x10,%esp
  802229:	05 b4 5f 80 00       	add    $0x805fb4,%eax
  80222e:	8a 00                	mov    (%eax),%al
  802230:	0f be c0             	movsbl %al,%eax
  802233:	83 ec 08             	sub    $0x8,%esp
  802236:	ff 75 0c             	pushl  0xc(%ebp)
  802239:	50                   	push   %eax
  80223a:	8b 45 08             	mov    0x8(%ebp),%eax
  80223d:	ff d0                	call   *%eax
  80223f:	83 c4 10             	add    $0x10,%esp
}
  802242:	90                   	nop
  802243:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802246:	c9                   	leave  
  802247:	c3                   	ret    

00802248 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802248:	55                   	push   %ebp
  802249:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80224b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80224f:	7e 1c                	jle    80226d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802251:	8b 45 08             	mov    0x8(%ebp),%eax
  802254:	8b 00                	mov    (%eax),%eax
  802256:	8d 50 08             	lea    0x8(%eax),%edx
  802259:	8b 45 08             	mov    0x8(%ebp),%eax
  80225c:	89 10                	mov    %edx,(%eax)
  80225e:	8b 45 08             	mov    0x8(%ebp),%eax
  802261:	8b 00                	mov    (%eax),%eax
  802263:	83 e8 08             	sub    $0x8,%eax
  802266:	8b 50 04             	mov    0x4(%eax),%edx
  802269:	8b 00                	mov    (%eax),%eax
  80226b:	eb 40                	jmp    8022ad <getuint+0x65>
	else if (lflag)
  80226d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802271:	74 1e                	je     802291 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802273:	8b 45 08             	mov    0x8(%ebp),%eax
  802276:	8b 00                	mov    (%eax),%eax
  802278:	8d 50 04             	lea    0x4(%eax),%edx
  80227b:	8b 45 08             	mov    0x8(%ebp),%eax
  80227e:	89 10                	mov    %edx,(%eax)
  802280:	8b 45 08             	mov    0x8(%ebp),%eax
  802283:	8b 00                	mov    (%eax),%eax
  802285:	83 e8 04             	sub    $0x4,%eax
  802288:	8b 00                	mov    (%eax),%eax
  80228a:	ba 00 00 00 00       	mov    $0x0,%edx
  80228f:	eb 1c                	jmp    8022ad <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802291:	8b 45 08             	mov    0x8(%ebp),%eax
  802294:	8b 00                	mov    (%eax),%eax
  802296:	8d 50 04             	lea    0x4(%eax),%edx
  802299:	8b 45 08             	mov    0x8(%ebp),%eax
  80229c:	89 10                	mov    %edx,(%eax)
  80229e:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a1:	8b 00                	mov    (%eax),%eax
  8022a3:	83 e8 04             	sub    $0x4,%eax
  8022a6:	8b 00                	mov    (%eax),%eax
  8022a8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8022ad:	5d                   	pop    %ebp
  8022ae:	c3                   	ret    

008022af <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8022af:	55                   	push   %ebp
  8022b0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8022b2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8022b6:	7e 1c                	jle    8022d4 <getint+0x25>
		return va_arg(*ap, long long);
  8022b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bb:	8b 00                	mov    (%eax),%eax
  8022bd:	8d 50 08             	lea    0x8(%eax),%edx
  8022c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c3:	89 10                	mov    %edx,(%eax)
  8022c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c8:	8b 00                	mov    (%eax),%eax
  8022ca:	83 e8 08             	sub    $0x8,%eax
  8022cd:	8b 50 04             	mov    0x4(%eax),%edx
  8022d0:	8b 00                	mov    (%eax),%eax
  8022d2:	eb 38                	jmp    80230c <getint+0x5d>
	else if (lflag)
  8022d4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022d8:	74 1a                	je     8022f4 <getint+0x45>
		return va_arg(*ap, long);
  8022da:	8b 45 08             	mov    0x8(%ebp),%eax
  8022dd:	8b 00                	mov    (%eax),%eax
  8022df:	8d 50 04             	lea    0x4(%eax),%edx
  8022e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e5:	89 10                	mov    %edx,(%eax)
  8022e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ea:	8b 00                	mov    (%eax),%eax
  8022ec:	83 e8 04             	sub    $0x4,%eax
  8022ef:	8b 00                	mov    (%eax),%eax
  8022f1:	99                   	cltd   
  8022f2:	eb 18                	jmp    80230c <getint+0x5d>
	else
		return va_arg(*ap, int);
  8022f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f7:	8b 00                	mov    (%eax),%eax
  8022f9:	8d 50 04             	lea    0x4(%eax),%edx
  8022fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ff:	89 10                	mov    %edx,(%eax)
  802301:	8b 45 08             	mov    0x8(%ebp),%eax
  802304:	8b 00                	mov    (%eax),%eax
  802306:	83 e8 04             	sub    $0x4,%eax
  802309:	8b 00                	mov    (%eax),%eax
  80230b:	99                   	cltd   
}
  80230c:	5d                   	pop    %ebp
  80230d:	c3                   	ret    

0080230e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80230e:	55                   	push   %ebp
  80230f:	89 e5                	mov    %esp,%ebp
  802311:	56                   	push   %esi
  802312:	53                   	push   %ebx
  802313:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802316:	eb 17                	jmp    80232f <vprintfmt+0x21>
			if (ch == '\0')
  802318:	85 db                	test   %ebx,%ebx
  80231a:	0f 84 c1 03 00 00    	je     8026e1 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802320:	83 ec 08             	sub    $0x8,%esp
  802323:	ff 75 0c             	pushl  0xc(%ebp)
  802326:	53                   	push   %ebx
  802327:	8b 45 08             	mov    0x8(%ebp),%eax
  80232a:	ff d0                	call   *%eax
  80232c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80232f:	8b 45 10             	mov    0x10(%ebp),%eax
  802332:	8d 50 01             	lea    0x1(%eax),%edx
  802335:	89 55 10             	mov    %edx,0x10(%ebp)
  802338:	8a 00                	mov    (%eax),%al
  80233a:	0f b6 d8             	movzbl %al,%ebx
  80233d:	83 fb 25             	cmp    $0x25,%ebx
  802340:	75 d6                	jne    802318 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802342:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802346:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80234d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802354:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80235b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802362:	8b 45 10             	mov    0x10(%ebp),%eax
  802365:	8d 50 01             	lea    0x1(%eax),%edx
  802368:	89 55 10             	mov    %edx,0x10(%ebp)
  80236b:	8a 00                	mov    (%eax),%al
  80236d:	0f b6 d8             	movzbl %al,%ebx
  802370:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802373:	83 f8 5b             	cmp    $0x5b,%eax
  802376:	0f 87 3d 03 00 00    	ja     8026b9 <vprintfmt+0x3ab>
  80237c:	8b 04 85 d8 5f 80 00 	mov    0x805fd8(,%eax,4),%eax
  802383:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802385:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802389:	eb d7                	jmp    802362 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80238b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80238f:	eb d1                	jmp    802362 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802391:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802398:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80239b:	89 d0                	mov    %edx,%eax
  80239d:	c1 e0 02             	shl    $0x2,%eax
  8023a0:	01 d0                	add    %edx,%eax
  8023a2:	01 c0                	add    %eax,%eax
  8023a4:	01 d8                	add    %ebx,%eax
  8023a6:	83 e8 30             	sub    $0x30,%eax
  8023a9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8023ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8023af:	8a 00                	mov    (%eax),%al
  8023b1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8023b4:	83 fb 2f             	cmp    $0x2f,%ebx
  8023b7:	7e 3e                	jle    8023f7 <vprintfmt+0xe9>
  8023b9:	83 fb 39             	cmp    $0x39,%ebx
  8023bc:	7f 39                	jg     8023f7 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8023be:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8023c1:	eb d5                	jmp    802398 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8023c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c6:	83 c0 04             	add    $0x4,%eax
  8023c9:	89 45 14             	mov    %eax,0x14(%ebp)
  8023cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cf:	83 e8 04             	sub    $0x4,%eax
  8023d2:	8b 00                	mov    (%eax),%eax
  8023d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8023d7:	eb 1f                	jmp    8023f8 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8023d9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023dd:	79 83                	jns    802362 <vprintfmt+0x54>
				width = 0;
  8023df:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8023e6:	e9 77 ff ff ff       	jmp    802362 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8023eb:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8023f2:	e9 6b ff ff ff       	jmp    802362 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8023f7:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8023f8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023fc:	0f 89 60 ff ff ff    	jns    802362 <vprintfmt+0x54>
				width = precision, precision = -1;
  802402:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802405:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802408:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80240f:	e9 4e ff ff ff       	jmp    802362 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802414:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802417:	e9 46 ff ff ff       	jmp    802362 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80241c:	8b 45 14             	mov    0x14(%ebp),%eax
  80241f:	83 c0 04             	add    $0x4,%eax
  802422:	89 45 14             	mov    %eax,0x14(%ebp)
  802425:	8b 45 14             	mov    0x14(%ebp),%eax
  802428:	83 e8 04             	sub    $0x4,%eax
  80242b:	8b 00                	mov    (%eax),%eax
  80242d:	83 ec 08             	sub    $0x8,%esp
  802430:	ff 75 0c             	pushl  0xc(%ebp)
  802433:	50                   	push   %eax
  802434:	8b 45 08             	mov    0x8(%ebp),%eax
  802437:	ff d0                	call   *%eax
  802439:	83 c4 10             	add    $0x10,%esp
			break;
  80243c:	e9 9b 02 00 00       	jmp    8026dc <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802441:	8b 45 14             	mov    0x14(%ebp),%eax
  802444:	83 c0 04             	add    $0x4,%eax
  802447:	89 45 14             	mov    %eax,0x14(%ebp)
  80244a:	8b 45 14             	mov    0x14(%ebp),%eax
  80244d:	83 e8 04             	sub    $0x4,%eax
  802450:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802452:	85 db                	test   %ebx,%ebx
  802454:	79 02                	jns    802458 <vprintfmt+0x14a>
				err = -err;
  802456:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802458:	83 fb 64             	cmp    $0x64,%ebx
  80245b:	7f 0b                	jg     802468 <vprintfmt+0x15a>
  80245d:	8b 34 9d 20 5e 80 00 	mov    0x805e20(,%ebx,4),%esi
  802464:	85 f6                	test   %esi,%esi
  802466:	75 19                	jne    802481 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802468:	53                   	push   %ebx
  802469:	68 c5 5f 80 00       	push   $0x805fc5
  80246e:	ff 75 0c             	pushl  0xc(%ebp)
  802471:	ff 75 08             	pushl  0x8(%ebp)
  802474:	e8 70 02 00 00       	call   8026e9 <printfmt>
  802479:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80247c:	e9 5b 02 00 00       	jmp    8026dc <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802481:	56                   	push   %esi
  802482:	68 ce 5f 80 00       	push   $0x805fce
  802487:	ff 75 0c             	pushl  0xc(%ebp)
  80248a:	ff 75 08             	pushl  0x8(%ebp)
  80248d:	e8 57 02 00 00       	call   8026e9 <printfmt>
  802492:	83 c4 10             	add    $0x10,%esp
			break;
  802495:	e9 42 02 00 00       	jmp    8026dc <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80249a:	8b 45 14             	mov    0x14(%ebp),%eax
  80249d:	83 c0 04             	add    $0x4,%eax
  8024a0:	89 45 14             	mov    %eax,0x14(%ebp)
  8024a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8024a6:	83 e8 04             	sub    $0x4,%eax
  8024a9:	8b 30                	mov    (%eax),%esi
  8024ab:	85 f6                	test   %esi,%esi
  8024ad:	75 05                	jne    8024b4 <vprintfmt+0x1a6>
				p = "(null)";
  8024af:	be d1 5f 80 00       	mov    $0x805fd1,%esi
			if (width > 0 && padc != '-')
  8024b4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024b8:	7e 6d                	jle    802527 <vprintfmt+0x219>
  8024ba:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8024be:	74 67                	je     802527 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8024c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024c3:	83 ec 08             	sub    $0x8,%esp
  8024c6:	50                   	push   %eax
  8024c7:	56                   	push   %esi
  8024c8:	e8 1e 03 00 00       	call   8027eb <strnlen>
  8024cd:	83 c4 10             	add    $0x10,%esp
  8024d0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8024d3:	eb 16                	jmp    8024eb <vprintfmt+0x1dd>
					putch(padc, putdat);
  8024d5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8024d9:	83 ec 08             	sub    $0x8,%esp
  8024dc:	ff 75 0c             	pushl  0xc(%ebp)
  8024df:	50                   	push   %eax
  8024e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e3:	ff d0                	call   *%eax
  8024e5:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8024e8:	ff 4d e4             	decl   -0x1c(%ebp)
  8024eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024ef:	7f e4                	jg     8024d5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8024f1:	eb 34                	jmp    802527 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8024f3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024f7:	74 1c                	je     802515 <vprintfmt+0x207>
  8024f9:	83 fb 1f             	cmp    $0x1f,%ebx
  8024fc:	7e 05                	jle    802503 <vprintfmt+0x1f5>
  8024fe:	83 fb 7e             	cmp    $0x7e,%ebx
  802501:	7e 12                	jle    802515 <vprintfmt+0x207>
					putch('?', putdat);
  802503:	83 ec 08             	sub    $0x8,%esp
  802506:	ff 75 0c             	pushl  0xc(%ebp)
  802509:	6a 3f                	push   $0x3f
  80250b:	8b 45 08             	mov    0x8(%ebp),%eax
  80250e:	ff d0                	call   *%eax
  802510:	83 c4 10             	add    $0x10,%esp
  802513:	eb 0f                	jmp    802524 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802515:	83 ec 08             	sub    $0x8,%esp
  802518:	ff 75 0c             	pushl  0xc(%ebp)
  80251b:	53                   	push   %ebx
  80251c:	8b 45 08             	mov    0x8(%ebp),%eax
  80251f:	ff d0                	call   *%eax
  802521:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802524:	ff 4d e4             	decl   -0x1c(%ebp)
  802527:	89 f0                	mov    %esi,%eax
  802529:	8d 70 01             	lea    0x1(%eax),%esi
  80252c:	8a 00                	mov    (%eax),%al
  80252e:	0f be d8             	movsbl %al,%ebx
  802531:	85 db                	test   %ebx,%ebx
  802533:	74 24                	je     802559 <vprintfmt+0x24b>
  802535:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802539:	78 b8                	js     8024f3 <vprintfmt+0x1e5>
  80253b:	ff 4d e0             	decl   -0x20(%ebp)
  80253e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802542:	79 af                	jns    8024f3 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802544:	eb 13                	jmp    802559 <vprintfmt+0x24b>
				putch(' ', putdat);
  802546:	83 ec 08             	sub    $0x8,%esp
  802549:	ff 75 0c             	pushl  0xc(%ebp)
  80254c:	6a 20                	push   $0x20
  80254e:	8b 45 08             	mov    0x8(%ebp),%eax
  802551:	ff d0                	call   *%eax
  802553:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802556:	ff 4d e4             	decl   -0x1c(%ebp)
  802559:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80255d:	7f e7                	jg     802546 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80255f:	e9 78 01 00 00       	jmp    8026dc <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802564:	83 ec 08             	sub    $0x8,%esp
  802567:	ff 75 e8             	pushl  -0x18(%ebp)
  80256a:	8d 45 14             	lea    0x14(%ebp),%eax
  80256d:	50                   	push   %eax
  80256e:	e8 3c fd ff ff       	call   8022af <getint>
  802573:	83 c4 10             	add    $0x10,%esp
  802576:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802579:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80257c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802582:	85 d2                	test   %edx,%edx
  802584:	79 23                	jns    8025a9 <vprintfmt+0x29b>
				putch('-', putdat);
  802586:	83 ec 08             	sub    $0x8,%esp
  802589:	ff 75 0c             	pushl  0xc(%ebp)
  80258c:	6a 2d                	push   $0x2d
  80258e:	8b 45 08             	mov    0x8(%ebp),%eax
  802591:	ff d0                	call   *%eax
  802593:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802596:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802599:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80259c:	f7 d8                	neg    %eax
  80259e:	83 d2 00             	adc    $0x0,%edx
  8025a1:	f7 da                	neg    %edx
  8025a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8025a9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025b0:	e9 bc 00 00 00       	jmp    802671 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8025b5:	83 ec 08             	sub    $0x8,%esp
  8025b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8025bb:	8d 45 14             	lea    0x14(%ebp),%eax
  8025be:	50                   	push   %eax
  8025bf:	e8 84 fc ff ff       	call   802248 <getuint>
  8025c4:	83 c4 10             	add    $0x10,%esp
  8025c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025ca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8025cd:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025d4:	e9 98 00 00 00       	jmp    802671 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8025d9:	83 ec 08             	sub    $0x8,%esp
  8025dc:	ff 75 0c             	pushl  0xc(%ebp)
  8025df:	6a 58                	push   $0x58
  8025e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e4:	ff d0                	call   *%eax
  8025e6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025e9:	83 ec 08             	sub    $0x8,%esp
  8025ec:	ff 75 0c             	pushl  0xc(%ebp)
  8025ef:	6a 58                	push   $0x58
  8025f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f4:	ff d0                	call   *%eax
  8025f6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025f9:	83 ec 08             	sub    $0x8,%esp
  8025fc:	ff 75 0c             	pushl  0xc(%ebp)
  8025ff:	6a 58                	push   $0x58
  802601:	8b 45 08             	mov    0x8(%ebp),%eax
  802604:	ff d0                	call   *%eax
  802606:	83 c4 10             	add    $0x10,%esp
			break;
  802609:	e9 ce 00 00 00       	jmp    8026dc <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80260e:	83 ec 08             	sub    $0x8,%esp
  802611:	ff 75 0c             	pushl  0xc(%ebp)
  802614:	6a 30                	push   $0x30
  802616:	8b 45 08             	mov    0x8(%ebp),%eax
  802619:	ff d0                	call   *%eax
  80261b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80261e:	83 ec 08             	sub    $0x8,%esp
  802621:	ff 75 0c             	pushl  0xc(%ebp)
  802624:	6a 78                	push   $0x78
  802626:	8b 45 08             	mov    0x8(%ebp),%eax
  802629:	ff d0                	call   *%eax
  80262b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80262e:	8b 45 14             	mov    0x14(%ebp),%eax
  802631:	83 c0 04             	add    $0x4,%eax
  802634:	89 45 14             	mov    %eax,0x14(%ebp)
  802637:	8b 45 14             	mov    0x14(%ebp),%eax
  80263a:	83 e8 04             	sub    $0x4,%eax
  80263d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80263f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802642:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802649:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802650:	eb 1f                	jmp    802671 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802652:	83 ec 08             	sub    $0x8,%esp
  802655:	ff 75 e8             	pushl  -0x18(%ebp)
  802658:	8d 45 14             	lea    0x14(%ebp),%eax
  80265b:	50                   	push   %eax
  80265c:	e8 e7 fb ff ff       	call   802248 <getuint>
  802661:	83 c4 10             	add    $0x10,%esp
  802664:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802667:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80266a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802671:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802675:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802678:	83 ec 04             	sub    $0x4,%esp
  80267b:	52                   	push   %edx
  80267c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80267f:	50                   	push   %eax
  802680:	ff 75 f4             	pushl  -0xc(%ebp)
  802683:	ff 75 f0             	pushl  -0x10(%ebp)
  802686:	ff 75 0c             	pushl  0xc(%ebp)
  802689:	ff 75 08             	pushl  0x8(%ebp)
  80268c:	e8 00 fb ff ff       	call   802191 <printnum>
  802691:	83 c4 20             	add    $0x20,%esp
			break;
  802694:	eb 46                	jmp    8026dc <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802696:	83 ec 08             	sub    $0x8,%esp
  802699:	ff 75 0c             	pushl  0xc(%ebp)
  80269c:	53                   	push   %ebx
  80269d:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a0:	ff d0                	call   *%eax
  8026a2:	83 c4 10             	add    $0x10,%esp
			break;
  8026a5:	eb 35                	jmp    8026dc <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8026a7:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  8026ae:	eb 2c                	jmp    8026dc <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8026b0:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  8026b7:	eb 23                	jmp    8026dc <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8026b9:	83 ec 08             	sub    $0x8,%esp
  8026bc:	ff 75 0c             	pushl  0xc(%ebp)
  8026bf:	6a 25                	push   $0x25
  8026c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c4:	ff d0                	call   *%eax
  8026c6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8026c9:	ff 4d 10             	decl   0x10(%ebp)
  8026cc:	eb 03                	jmp    8026d1 <vprintfmt+0x3c3>
  8026ce:	ff 4d 10             	decl   0x10(%ebp)
  8026d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8026d4:	48                   	dec    %eax
  8026d5:	8a 00                	mov    (%eax),%al
  8026d7:	3c 25                	cmp    $0x25,%al
  8026d9:	75 f3                	jne    8026ce <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8026db:	90                   	nop
		}
	}
  8026dc:	e9 35 fc ff ff       	jmp    802316 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8026e1:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8026e2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026e5:	5b                   	pop    %ebx
  8026e6:	5e                   	pop    %esi
  8026e7:	5d                   	pop    %ebp
  8026e8:	c3                   	ret    

008026e9 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8026e9:	55                   	push   %ebp
  8026ea:	89 e5                	mov    %esp,%ebp
  8026ec:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8026ef:	8d 45 10             	lea    0x10(%ebp),%eax
  8026f2:	83 c0 04             	add    $0x4,%eax
  8026f5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8026f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8026fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8026fe:	50                   	push   %eax
  8026ff:	ff 75 0c             	pushl  0xc(%ebp)
  802702:	ff 75 08             	pushl  0x8(%ebp)
  802705:	e8 04 fc ff ff       	call   80230e <vprintfmt>
  80270a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80270d:	90                   	nop
  80270e:	c9                   	leave  
  80270f:	c3                   	ret    

00802710 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802710:	55                   	push   %ebp
  802711:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802713:	8b 45 0c             	mov    0xc(%ebp),%eax
  802716:	8b 40 08             	mov    0x8(%eax),%eax
  802719:	8d 50 01             	lea    0x1(%eax),%edx
  80271c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80271f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802722:	8b 45 0c             	mov    0xc(%ebp),%eax
  802725:	8b 10                	mov    (%eax),%edx
  802727:	8b 45 0c             	mov    0xc(%ebp),%eax
  80272a:	8b 40 04             	mov    0x4(%eax),%eax
  80272d:	39 c2                	cmp    %eax,%edx
  80272f:	73 12                	jae    802743 <sprintputch+0x33>
		*b->buf++ = ch;
  802731:	8b 45 0c             	mov    0xc(%ebp),%eax
  802734:	8b 00                	mov    (%eax),%eax
  802736:	8d 48 01             	lea    0x1(%eax),%ecx
  802739:	8b 55 0c             	mov    0xc(%ebp),%edx
  80273c:	89 0a                	mov    %ecx,(%edx)
  80273e:	8b 55 08             	mov    0x8(%ebp),%edx
  802741:	88 10                	mov    %dl,(%eax)
}
  802743:	90                   	nop
  802744:	5d                   	pop    %ebp
  802745:	c3                   	ret    

00802746 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802746:	55                   	push   %ebp
  802747:	89 e5                	mov    %esp,%ebp
  802749:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80274c:	8b 45 08             	mov    0x8(%ebp),%eax
  80274f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802752:	8b 45 0c             	mov    0xc(%ebp),%eax
  802755:	8d 50 ff             	lea    -0x1(%eax),%edx
  802758:	8b 45 08             	mov    0x8(%ebp),%eax
  80275b:	01 d0                	add    %edx,%eax
  80275d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802760:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802767:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80276b:	74 06                	je     802773 <vsnprintf+0x2d>
  80276d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802771:	7f 07                	jg     80277a <vsnprintf+0x34>
		return -E_INVAL;
  802773:	b8 03 00 00 00       	mov    $0x3,%eax
  802778:	eb 20                	jmp    80279a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80277a:	ff 75 14             	pushl  0x14(%ebp)
  80277d:	ff 75 10             	pushl  0x10(%ebp)
  802780:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802783:	50                   	push   %eax
  802784:	68 10 27 80 00       	push   $0x802710
  802789:	e8 80 fb ff ff       	call   80230e <vprintfmt>
  80278e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802791:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802794:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802797:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80279a:	c9                   	leave  
  80279b:	c3                   	ret    

0080279c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80279c:	55                   	push   %ebp
  80279d:	89 e5                	mov    %esp,%ebp
  80279f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8027a2:	8d 45 10             	lea    0x10(%ebp),%eax
  8027a5:	83 c0 04             	add    $0x4,%eax
  8027a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8027ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ae:	ff 75 f4             	pushl  -0xc(%ebp)
  8027b1:	50                   	push   %eax
  8027b2:	ff 75 0c             	pushl  0xc(%ebp)
  8027b5:	ff 75 08             	pushl  0x8(%ebp)
  8027b8:	e8 89 ff ff ff       	call   802746 <vsnprintf>
  8027bd:	83 c4 10             	add    $0x10,%esp
  8027c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8027c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027c6:	c9                   	leave  
  8027c7:	c3                   	ret    

008027c8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8027c8:	55                   	push   %ebp
  8027c9:	89 e5                	mov    %esp,%ebp
  8027cb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8027ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027d5:	eb 06                	jmp    8027dd <strlen+0x15>
		n++;
  8027d7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8027da:	ff 45 08             	incl   0x8(%ebp)
  8027dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e0:	8a 00                	mov    (%eax),%al
  8027e2:	84 c0                	test   %al,%al
  8027e4:	75 f1                	jne    8027d7 <strlen+0xf>
		n++;
	return n;
  8027e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027e9:	c9                   	leave  
  8027ea:	c3                   	ret    

008027eb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8027eb:	55                   	push   %ebp
  8027ec:	89 e5                	mov    %esp,%ebp
  8027ee:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027f1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027f8:	eb 09                	jmp    802803 <strnlen+0x18>
		n++;
  8027fa:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027fd:	ff 45 08             	incl   0x8(%ebp)
  802800:	ff 4d 0c             	decl   0xc(%ebp)
  802803:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802807:	74 09                	je     802812 <strnlen+0x27>
  802809:	8b 45 08             	mov    0x8(%ebp),%eax
  80280c:	8a 00                	mov    (%eax),%al
  80280e:	84 c0                	test   %al,%al
  802810:	75 e8                	jne    8027fa <strnlen+0xf>
		n++;
	return n;
  802812:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802815:	c9                   	leave  
  802816:	c3                   	ret    

00802817 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802817:	55                   	push   %ebp
  802818:	89 e5                	mov    %esp,%ebp
  80281a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80281d:	8b 45 08             	mov    0x8(%ebp),%eax
  802820:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802823:	90                   	nop
  802824:	8b 45 08             	mov    0x8(%ebp),%eax
  802827:	8d 50 01             	lea    0x1(%eax),%edx
  80282a:	89 55 08             	mov    %edx,0x8(%ebp)
  80282d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802830:	8d 4a 01             	lea    0x1(%edx),%ecx
  802833:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802836:	8a 12                	mov    (%edx),%dl
  802838:	88 10                	mov    %dl,(%eax)
  80283a:	8a 00                	mov    (%eax),%al
  80283c:	84 c0                	test   %al,%al
  80283e:	75 e4                	jne    802824 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802840:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802843:	c9                   	leave  
  802844:	c3                   	ret    

00802845 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802845:	55                   	push   %ebp
  802846:	89 e5                	mov    %esp,%ebp
  802848:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80284b:	8b 45 08             	mov    0x8(%ebp),%eax
  80284e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802851:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802858:	eb 1f                	jmp    802879 <strncpy+0x34>
		*dst++ = *src;
  80285a:	8b 45 08             	mov    0x8(%ebp),%eax
  80285d:	8d 50 01             	lea    0x1(%eax),%edx
  802860:	89 55 08             	mov    %edx,0x8(%ebp)
  802863:	8b 55 0c             	mov    0xc(%ebp),%edx
  802866:	8a 12                	mov    (%edx),%dl
  802868:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80286a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286d:	8a 00                	mov    (%eax),%al
  80286f:	84 c0                	test   %al,%al
  802871:	74 03                	je     802876 <strncpy+0x31>
			src++;
  802873:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802876:	ff 45 fc             	incl   -0x4(%ebp)
  802879:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80287c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80287f:	72 d9                	jb     80285a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802881:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802884:	c9                   	leave  
  802885:	c3                   	ret    

00802886 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802886:	55                   	push   %ebp
  802887:	89 e5                	mov    %esp,%ebp
  802889:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80288c:	8b 45 08             	mov    0x8(%ebp),%eax
  80288f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802892:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802896:	74 30                	je     8028c8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802898:	eb 16                	jmp    8028b0 <strlcpy+0x2a>
			*dst++ = *src++;
  80289a:	8b 45 08             	mov    0x8(%ebp),%eax
  80289d:	8d 50 01             	lea    0x1(%eax),%edx
  8028a0:	89 55 08             	mov    %edx,0x8(%ebp)
  8028a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028a9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8028ac:	8a 12                	mov    (%edx),%dl
  8028ae:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8028b0:	ff 4d 10             	decl   0x10(%ebp)
  8028b3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028b7:	74 09                	je     8028c2 <strlcpy+0x3c>
  8028b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028bc:	8a 00                	mov    (%eax),%al
  8028be:	84 c0                	test   %al,%al
  8028c0:	75 d8                	jne    80289a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8028c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8028c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8028cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ce:	29 c2                	sub    %eax,%edx
  8028d0:	89 d0                	mov    %edx,%eax
}
  8028d2:	c9                   	leave  
  8028d3:	c3                   	ret    

008028d4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8028d4:	55                   	push   %ebp
  8028d5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8028d7:	eb 06                	jmp    8028df <strcmp+0xb>
		p++, q++;
  8028d9:	ff 45 08             	incl   0x8(%ebp)
  8028dc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8028df:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e2:	8a 00                	mov    (%eax),%al
  8028e4:	84 c0                	test   %al,%al
  8028e6:	74 0e                	je     8028f6 <strcmp+0x22>
  8028e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028eb:	8a 10                	mov    (%eax),%dl
  8028ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028f0:	8a 00                	mov    (%eax),%al
  8028f2:	38 c2                	cmp    %al,%dl
  8028f4:	74 e3                	je     8028d9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8028f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f9:	8a 00                	mov    (%eax),%al
  8028fb:	0f b6 d0             	movzbl %al,%edx
  8028fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802901:	8a 00                	mov    (%eax),%al
  802903:	0f b6 c0             	movzbl %al,%eax
  802906:	29 c2                	sub    %eax,%edx
  802908:	89 d0                	mov    %edx,%eax
}
  80290a:	5d                   	pop    %ebp
  80290b:	c3                   	ret    

0080290c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80290c:	55                   	push   %ebp
  80290d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80290f:	eb 09                	jmp    80291a <strncmp+0xe>
		n--, p++, q++;
  802911:	ff 4d 10             	decl   0x10(%ebp)
  802914:	ff 45 08             	incl   0x8(%ebp)
  802917:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80291a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80291e:	74 17                	je     802937 <strncmp+0x2b>
  802920:	8b 45 08             	mov    0x8(%ebp),%eax
  802923:	8a 00                	mov    (%eax),%al
  802925:	84 c0                	test   %al,%al
  802927:	74 0e                	je     802937 <strncmp+0x2b>
  802929:	8b 45 08             	mov    0x8(%ebp),%eax
  80292c:	8a 10                	mov    (%eax),%dl
  80292e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802931:	8a 00                	mov    (%eax),%al
  802933:	38 c2                	cmp    %al,%dl
  802935:	74 da                	je     802911 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802937:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80293b:	75 07                	jne    802944 <strncmp+0x38>
		return 0;
  80293d:	b8 00 00 00 00       	mov    $0x0,%eax
  802942:	eb 14                	jmp    802958 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802944:	8b 45 08             	mov    0x8(%ebp),%eax
  802947:	8a 00                	mov    (%eax),%al
  802949:	0f b6 d0             	movzbl %al,%edx
  80294c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80294f:	8a 00                	mov    (%eax),%al
  802951:	0f b6 c0             	movzbl %al,%eax
  802954:	29 c2                	sub    %eax,%edx
  802956:	89 d0                	mov    %edx,%eax
}
  802958:	5d                   	pop    %ebp
  802959:	c3                   	ret    

0080295a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80295a:	55                   	push   %ebp
  80295b:	89 e5                	mov    %esp,%ebp
  80295d:	83 ec 04             	sub    $0x4,%esp
  802960:	8b 45 0c             	mov    0xc(%ebp),%eax
  802963:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802966:	eb 12                	jmp    80297a <strchr+0x20>
		if (*s == c)
  802968:	8b 45 08             	mov    0x8(%ebp),%eax
  80296b:	8a 00                	mov    (%eax),%al
  80296d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802970:	75 05                	jne    802977 <strchr+0x1d>
			return (char *) s;
  802972:	8b 45 08             	mov    0x8(%ebp),%eax
  802975:	eb 11                	jmp    802988 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802977:	ff 45 08             	incl   0x8(%ebp)
  80297a:	8b 45 08             	mov    0x8(%ebp),%eax
  80297d:	8a 00                	mov    (%eax),%al
  80297f:	84 c0                	test   %al,%al
  802981:	75 e5                	jne    802968 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802983:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802988:	c9                   	leave  
  802989:	c3                   	ret    

0080298a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80298a:	55                   	push   %ebp
  80298b:	89 e5                	mov    %esp,%ebp
  80298d:	83 ec 04             	sub    $0x4,%esp
  802990:	8b 45 0c             	mov    0xc(%ebp),%eax
  802993:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802996:	eb 0d                	jmp    8029a5 <strfind+0x1b>
		if (*s == c)
  802998:	8b 45 08             	mov    0x8(%ebp),%eax
  80299b:	8a 00                	mov    (%eax),%al
  80299d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8029a0:	74 0e                	je     8029b0 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8029a2:	ff 45 08             	incl   0x8(%ebp)
  8029a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a8:	8a 00                	mov    (%eax),%al
  8029aa:	84 c0                	test   %al,%al
  8029ac:	75 ea                	jne    802998 <strfind+0xe>
  8029ae:	eb 01                	jmp    8029b1 <strfind+0x27>
		if (*s == c)
			break;
  8029b0:	90                   	nop
	return (char *) s;
  8029b1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029b4:	c9                   	leave  
  8029b5:	c3                   	ret    

008029b6 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8029b6:	55                   	push   %ebp
  8029b7:	89 e5                	mov    %esp,%ebp
  8029b9:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8029bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8029c2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029c6:	76 63                	jbe    802a2b <memset+0x75>
		uint64 data_block = c;
  8029c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029cb:	99                   	cltd   
  8029cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029cf:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8029d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029d8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8029dc:	c1 e0 08             	shl    $0x8,%eax
  8029df:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029e2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8029e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029eb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8029ef:	c1 e0 10             	shl    $0x10,%eax
  8029f2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029f5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8029f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029fe:	89 c2                	mov    %eax,%edx
  802a00:	b8 00 00 00 00       	mov    $0x0,%eax
  802a05:	09 45 f0             	or     %eax,-0x10(%ebp)
  802a08:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802a0b:	eb 18                	jmp    802a25 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802a0d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802a10:	8d 41 08             	lea    0x8(%ecx),%eax
  802a13:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a19:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a1c:	89 01                	mov    %eax,(%ecx)
  802a1e:	89 51 04             	mov    %edx,0x4(%ecx)
  802a21:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802a25:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a29:	77 e2                	ja     802a0d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802a2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a2f:	74 23                	je     802a54 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802a31:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a34:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a37:	eb 0e                	jmp    802a47 <memset+0x91>
			*p8++ = (uint8)c;
  802a39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a3c:	8d 50 01             	lea    0x1(%eax),%edx
  802a3f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a42:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a45:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802a47:	8b 45 10             	mov    0x10(%ebp),%eax
  802a4a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a4d:	89 55 10             	mov    %edx,0x10(%ebp)
  802a50:	85 c0                	test   %eax,%eax
  802a52:	75 e5                	jne    802a39 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802a54:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a57:	c9                   	leave  
  802a58:	c3                   	ret    

00802a59 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802a59:	55                   	push   %ebp
  802a5a:	89 e5                	mov    %esp,%ebp
  802a5c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802a5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a62:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802a65:	8b 45 08             	mov    0x8(%ebp),%eax
  802a68:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802a6b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a6f:	76 24                	jbe    802a95 <memcpy+0x3c>
		while(n >= 8){
  802a71:	eb 1c                	jmp    802a8f <memcpy+0x36>
			*d64 = *s64;
  802a73:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a76:	8b 50 04             	mov    0x4(%eax),%edx
  802a79:	8b 00                	mov    (%eax),%eax
  802a7b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802a7e:	89 01                	mov    %eax,(%ecx)
  802a80:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802a83:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802a87:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802a8b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802a8f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a93:	77 de                	ja     802a73 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802a95:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a99:	74 31                	je     802acc <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802a9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802aa1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802aa7:	eb 16                	jmp    802abf <memcpy+0x66>
			*d8++ = *s8++;
  802aa9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aac:	8d 50 01             	lea    0x1(%eax),%edx
  802aaf:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802ab2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ab5:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ab8:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802abb:	8a 12                	mov    (%edx),%dl
  802abd:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802abf:	8b 45 10             	mov    0x10(%ebp),%eax
  802ac2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ac5:	89 55 10             	mov    %edx,0x10(%ebp)
  802ac8:	85 c0                	test   %eax,%eax
  802aca:	75 dd                	jne    802aa9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802acc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802acf:	c9                   	leave  
  802ad0:	c3                   	ret    

00802ad1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802ad1:	55                   	push   %ebp
  802ad2:	89 e5                	mov    %esp,%ebp
  802ad4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802ad7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ada:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802add:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ae3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ae9:	73 50                	jae    802b3b <memmove+0x6a>
  802aeb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aee:	8b 45 10             	mov    0x10(%ebp),%eax
  802af1:	01 d0                	add    %edx,%eax
  802af3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802af6:	76 43                	jbe    802b3b <memmove+0x6a>
		s += n;
  802af8:	8b 45 10             	mov    0x10(%ebp),%eax
  802afb:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802afe:	8b 45 10             	mov    0x10(%ebp),%eax
  802b01:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b04:	eb 10                	jmp    802b16 <memmove+0x45>
			*--d = *--s;
  802b06:	ff 4d f8             	decl   -0x8(%ebp)
  802b09:	ff 4d fc             	decl   -0x4(%ebp)
  802b0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b0f:	8a 10                	mov    (%eax),%dl
  802b11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b14:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802b16:	8b 45 10             	mov    0x10(%ebp),%eax
  802b19:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b1c:	89 55 10             	mov    %edx,0x10(%ebp)
  802b1f:	85 c0                	test   %eax,%eax
  802b21:	75 e3                	jne    802b06 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802b23:	eb 23                	jmp    802b48 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802b25:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b28:	8d 50 01             	lea    0x1(%eax),%edx
  802b2b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b2e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b31:	8d 4a 01             	lea    0x1(%edx),%ecx
  802b34:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802b37:	8a 12                	mov    (%edx),%dl
  802b39:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802b3b:	8b 45 10             	mov    0x10(%ebp),%eax
  802b3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b41:	89 55 10             	mov    %edx,0x10(%ebp)
  802b44:	85 c0                	test   %eax,%eax
  802b46:	75 dd                	jne    802b25 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802b48:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b4b:	c9                   	leave  
  802b4c:	c3                   	ret    

00802b4d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802b4d:	55                   	push   %ebp
  802b4e:	89 e5                	mov    %esp,%ebp
  802b50:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802b53:	8b 45 08             	mov    0x8(%ebp),%eax
  802b56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802b59:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b5c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802b5f:	eb 2a                	jmp    802b8b <memcmp+0x3e>
		if (*s1 != *s2)
  802b61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b64:	8a 10                	mov    (%eax),%dl
  802b66:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b69:	8a 00                	mov    (%eax),%al
  802b6b:	38 c2                	cmp    %al,%dl
  802b6d:	74 16                	je     802b85 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802b6f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b72:	8a 00                	mov    (%eax),%al
  802b74:	0f b6 d0             	movzbl %al,%edx
  802b77:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b7a:	8a 00                	mov    (%eax),%al
  802b7c:	0f b6 c0             	movzbl %al,%eax
  802b7f:	29 c2                	sub    %eax,%edx
  802b81:	89 d0                	mov    %edx,%eax
  802b83:	eb 18                	jmp    802b9d <memcmp+0x50>
		s1++, s2++;
  802b85:	ff 45 fc             	incl   -0x4(%ebp)
  802b88:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802b8b:	8b 45 10             	mov    0x10(%ebp),%eax
  802b8e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b91:	89 55 10             	mov    %edx,0x10(%ebp)
  802b94:	85 c0                	test   %eax,%eax
  802b96:	75 c9                	jne    802b61 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802b98:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b9d:	c9                   	leave  
  802b9e:	c3                   	ret    

00802b9f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802b9f:	55                   	push   %ebp
  802ba0:	89 e5                	mov    %esp,%ebp
  802ba2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802ba5:	8b 55 08             	mov    0x8(%ebp),%edx
  802ba8:	8b 45 10             	mov    0x10(%ebp),%eax
  802bab:	01 d0                	add    %edx,%eax
  802bad:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802bb0:	eb 15                	jmp    802bc7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802bb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb5:	8a 00                	mov    (%eax),%al
  802bb7:	0f b6 d0             	movzbl %al,%edx
  802bba:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bbd:	0f b6 c0             	movzbl %al,%eax
  802bc0:	39 c2                	cmp    %eax,%edx
  802bc2:	74 0d                	je     802bd1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802bc4:	ff 45 08             	incl   0x8(%ebp)
  802bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802bca:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802bcd:	72 e3                	jb     802bb2 <memfind+0x13>
  802bcf:	eb 01                	jmp    802bd2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802bd1:	90                   	nop
	return (void *) s;
  802bd2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bd5:	c9                   	leave  
  802bd6:	c3                   	ret    

00802bd7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802bd7:	55                   	push   %ebp
  802bd8:	89 e5                	mov    %esp,%ebp
  802bda:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802bdd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802be4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802beb:	eb 03                	jmp    802bf0 <strtol+0x19>
		s++;
  802bed:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf3:	8a 00                	mov    (%eax),%al
  802bf5:	3c 20                	cmp    $0x20,%al
  802bf7:	74 f4                	je     802bed <strtol+0x16>
  802bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bfc:	8a 00                	mov    (%eax),%al
  802bfe:	3c 09                	cmp    $0x9,%al
  802c00:	74 eb                	je     802bed <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802c02:	8b 45 08             	mov    0x8(%ebp),%eax
  802c05:	8a 00                	mov    (%eax),%al
  802c07:	3c 2b                	cmp    $0x2b,%al
  802c09:	75 05                	jne    802c10 <strtol+0x39>
		s++;
  802c0b:	ff 45 08             	incl   0x8(%ebp)
  802c0e:	eb 13                	jmp    802c23 <strtol+0x4c>
	else if (*s == '-')
  802c10:	8b 45 08             	mov    0x8(%ebp),%eax
  802c13:	8a 00                	mov    (%eax),%al
  802c15:	3c 2d                	cmp    $0x2d,%al
  802c17:	75 0a                	jne    802c23 <strtol+0x4c>
		s++, neg = 1;
  802c19:	ff 45 08             	incl   0x8(%ebp)
  802c1c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802c23:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c27:	74 06                	je     802c2f <strtol+0x58>
  802c29:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802c2d:	75 20                	jne    802c4f <strtol+0x78>
  802c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c32:	8a 00                	mov    (%eax),%al
  802c34:	3c 30                	cmp    $0x30,%al
  802c36:	75 17                	jne    802c4f <strtol+0x78>
  802c38:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3b:	40                   	inc    %eax
  802c3c:	8a 00                	mov    (%eax),%al
  802c3e:	3c 78                	cmp    $0x78,%al
  802c40:	75 0d                	jne    802c4f <strtol+0x78>
		s += 2, base = 16;
  802c42:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802c46:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802c4d:	eb 28                	jmp    802c77 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802c4f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c53:	75 15                	jne    802c6a <strtol+0x93>
  802c55:	8b 45 08             	mov    0x8(%ebp),%eax
  802c58:	8a 00                	mov    (%eax),%al
  802c5a:	3c 30                	cmp    $0x30,%al
  802c5c:	75 0c                	jne    802c6a <strtol+0x93>
		s++, base = 8;
  802c5e:	ff 45 08             	incl   0x8(%ebp)
  802c61:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802c68:	eb 0d                	jmp    802c77 <strtol+0xa0>
	else if (base == 0)
  802c6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c6e:	75 07                	jne    802c77 <strtol+0xa0>
		base = 10;
  802c70:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802c77:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7a:	8a 00                	mov    (%eax),%al
  802c7c:	3c 2f                	cmp    $0x2f,%al
  802c7e:	7e 19                	jle    802c99 <strtol+0xc2>
  802c80:	8b 45 08             	mov    0x8(%ebp),%eax
  802c83:	8a 00                	mov    (%eax),%al
  802c85:	3c 39                	cmp    $0x39,%al
  802c87:	7f 10                	jg     802c99 <strtol+0xc2>
			dig = *s - '0';
  802c89:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8c:	8a 00                	mov    (%eax),%al
  802c8e:	0f be c0             	movsbl %al,%eax
  802c91:	83 e8 30             	sub    $0x30,%eax
  802c94:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c97:	eb 42                	jmp    802cdb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802c99:	8b 45 08             	mov    0x8(%ebp),%eax
  802c9c:	8a 00                	mov    (%eax),%al
  802c9e:	3c 60                	cmp    $0x60,%al
  802ca0:	7e 19                	jle    802cbb <strtol+0xe4>
  802ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca5:	8a 00                	mov    (%eax),%al
  802ca7:	3c 7a                	cmp    $0x7a,%al
  802ca9:	7f 10                	jg     802cbb <strtol+0xe4>
			dig = *s - 'a' + 10;
  802cab:	8b 45 08             	mov    0x8(%ebp),%eax
  802cae:	8a 00                	mov    (%eax),%al
  802cb0:	0f be c0             	movsbl %al,%eax
  802cb3:	83 e8 57             	sub    $0x57,%eax
  802cb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802cb9:	eb 20                	jmp    802cdb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbe:	8a 00                	mov    (%eax),%al
  802cc0:	3c 40                	cmp    $0x40,%al
  802cc2:	7e 39                	jle    802cfd <strtol+0x126>
  802cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc7:	8a 00                	mov    (%eax),%al
  802cc9:	3c 5a                	cmp    $0x5a,%al
  802ccb:	7f 30                	jg     802cfd <strtol+0x126>
			dig = *s - 'A' + 10;
  802ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd0:	8a 00                	mov    (%eax),%al
  802cd2:	0f be c0             	movsbl %al,%eax
  802cd5:	83 e8 37             	sub    $0x37,%eax
  802cd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802cdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cde:	3b 45 10             	cmp    0x10(%ebp),%eax
  802ce1:	7d 19                	jge    802cfc <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ce3:	ff 45 08             	incl   0x8(%ebp)
  802ce6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ce9:	0f af 45 10          	imul   0x10(%ebp),%eax
  802ced:	89 c2                	mov    %eax,%edx
  802cef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf2:	01 d0                	add    %edx,%eax
  802cf4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802cf7:	e9 7b ff ff ff       	jmp    802c77 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802cfc:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802cfd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802d01:	74 08                	je     802d0b <strtol+0x134>
		*endptr = (char *) s;
  802d03:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d06:	8b 55 08             	mov    0x8(%ebp),%edx
  802d09:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802d0b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d0f:	74 07                	je     802d18 <strtol+0x141>
  802d11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d14:	f7 d8                	neg    %eax
  802d16:	eb 03                	jmp    802d1b <strtol+0x144>
  802d18:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d1b:	c9                   	leave  
  802d1c:	c3                   	ret    

00802d1d <ltostr>:

void
ltostr(long value, char *str)
{
  802d1d:	55                   	push   %ebp
  802d1e:	89 e5                	mov    %esp,%ebp
  802d20:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802d23:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802d2a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802d31:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d35:	79 13                	jns    802d4a <ltostr+0x2d>
	{
		neg = 1;
  802d37:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802d3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d41:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802d44:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802d47:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802d52:	99                   	cltd   
  802d53:	f7 f9                	idiv   %ecx
  802d55:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802d58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d5b:	8d 50 01             	lea    0x1(%eax),%edx
  802d5e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802d61:	89 c2                	mov    %eax,%edx
  802d63:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d66:	01 d0                	add    %edx,%eax
  802d68:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d6b:	83 c2 30             	add    $0x30,%edx
  802d6e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802d70:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802d73:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802d78:	f7 e9                	imul   %ecx
  802d7a:	c1 fa 02             	sar    $0x2,%edx
  802d7d:	89 c8                	mov    %ecx,%eax
  802d7f:	c1 f8 1f             	sar    $0x1f,%eax
  802d82:	29 c2                	sub    %eax,%edx
  802d84:	89 d0                	mov    %edx,%eax
  802d86:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802d89:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d8d:	75 bb                	jne    802d4a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802d8f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802d96:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d99:	48                   	dec    %eax
  802d9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802d9d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802da1:	74 3d                	je     802de0 <ltostr+0xc3>
		start = 1 ;
  802da3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802daa:	eb 34                	jmp    802de0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802dac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802daf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802db2:	01 d0                	add    %edx,%eax
  802db4:	8a 00                	mov    (%eax),%al
  802db6:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802db9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dbf:	01 c2                	add    %eax,%edx
  802dc1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc7:	01 c8                	add    %ecx,%eax
  802dc9:	8a 00                	mov    (%eax),%al
  802dcb:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802dcd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802dd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd3:	01 c2                	add    %eax,%edx
  802dd5:	8a 45 eb             	mov    -0x15(%ebp),%al
  802dd8:	88 02                	mov    %al,(%edx)
		start++ ;
  802dda:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ddd:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802de0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802de6:	7c c4                	jl     802dac <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802de8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802deb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dee:	01 d0                	add    %edx,%eax
  802df0:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802df3:	90                   	nop
  802df4:	c9                   	leave  
  802df5:	c3                   	ret    

00802df6 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802df6:	55                   	push   %ebp
  802df7:	89 e5                	mov    %esp,%ebp
  802df9:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802dfc:	ff 75 08             	pushl  0x8(%ebp)
  802dff:	e8 c4 f9 ff ff       	call   8027c8 <strlen>
  802e04:	83 c4 04             	add    $0x4,%esp
  802e07:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802e0a:	ff 75 0c             	pushl  0xc(%ebp)
  802e0d:	e8 b6 f9 ff ff       	call   8027c8 <strlen>
  802e12:	83 c4 04             	add    $0x4,%esp
  802e15:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802e18:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802e1f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e26:	eb 17                	jmp    802e3f <strcconcat+0x49>
		final[s] = str1[s] ;
  802e28:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e2b:	8b 45 10             	mov    0x10(%ebp),%eax
  802e2e:	01 c2                	add    %eax,%edx
  802e30:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e33:	8b 45 08             	mov    0x8(%ebp),%eax
  802e36:	01 c8                	add    %ecx,%eax
  802e38:	8a 00                	mov    (%eax),%al
  802e3a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802e3c:	ff 45 fc             	incl   -0x4(%ebp)
  802e3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e42:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e45:	7c e1                	jl     802e28 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802e47:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802e4e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802e55:	eb 1f                	jmp    802e76 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802e57:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e5a:	8d 50 01             	lea    0x1(%eax),%edx
  802e5d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802e60:	89 c2                	mov    %eax,%edx
  802e62:	8b 45 10             	mov    0x10(%ebp),%eax
  802e65:	01 c2                	add    %eax,%edx
  802e67:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802e6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6d:	01 c8                	add    %ecx,%eax
  802e6f:	8a 00                	mov    (%eax),%al
  802e71:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802e73:	ff 45 f8             	incl   -0x8(%ebp)
  802e76:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e79:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802e7c:	7c d9                	jl     802e57 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802e7e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e81:	8b 45 10             	mov    0x10(%ebp),%eax
  802e84:	01 d0                	add    %edx,%eax
  802e86:	c6 00 00             	movb   $0x0,(%eax)
}
  802e89:	90                   	nop
  802e8a:	c9                   	leave  
  802e8b:	c3                   	ret    

00802e8c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802e8c:	55                   	push   %ebp
  802e8d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802e8f:	8b 45 14             	mov    0x14(%ebp),%eax
  802e92:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802e98:	8b 45 14             	mov    0x14(%ebp),%eax
  802e9b:	8b 00                	mov    (%eax),%eax
  802e9d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ea4:	8b 45 10             	mov    0x10(%ebp),%eax
  802ea7:	01 d0                	add    %edx,%eax
  802ea9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802eaf:	eb 0c                	jmp    802ebd <strsplit+0x31>
			*string++ = 0;
  802eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb4:	8d 50 01             	lea    0x1(%eax),%edx
  802eb7:	89 55 08             	mov    %edx,0x8(%ebp)
  802eba:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec0:	8a 00                	mov    (%eax),%al
  802ec2:	84 c0                	test   %al,%al
  802ec4:	74 18                	je     802ede <strsplit+0x52>
  802ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec9:	8a 00                	mov    (%eax),%al
  802ecb:	0f be c0             	movsbl %al,%eax
  802ece:	50                   	push   %eax
  802ecf:	ff 75 0c             	pushl  0xc(%ebp)
  802ed2:	e8 83 fa ff ff       	call   80295a <strchr>
  802ed7:	83 c4 08             	add    $0x8,%esp
  802eda:	85 c0                	test   %eax,%eax
  802edc:	75 d3                	jne    802eb1 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802ede:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee1:	8a 00                	mov    (%eax),%al
  802ee3:	84 c0                	test   %al,%al
  802ee5:	74 5a                	je     802f41 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ee7:	8b 45 14             	mov    0x14(%ebp),%eax
  802eea:	8b 00                	mov    (%eax),%eax
  802eec:	83 f8 0f             	cmp    $0xf,%eax
  802eef:	75 07                	jne    802ef8 <strsplit+0x6c>
		{
			return 0;
  802ef1:	b8 00 00 00 00       	mov    $0x0,%eax
  802ef6:	eb 66                	jmp    802f5e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802ef8:	8b 45 14             	mov    0x14(%ebp),%eax
  802efb:	8b 00                	mov    (%eax),%eax
  802efd:	8d 48 01             	lea    0x1(%eax),%ecx
  802f00:	8b 55 14             	mov    0x14(%ebp),%edx
  802f03:	89 0a                	mov    %ecx,(%edx)
  802f05:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f0c:	8b 45 10             	mov    0x10(%ebp),%eax
  802f0f:	01 c2                	add    %eax,%edx
  802f11:	8b 45 08             	mov    0x8(%ebp),%eax
  802f14:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802f16:	eb 03                	jmp    802f1b <strsplit+0x8f>
			string++;
  802f18:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802f1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1e:	8a 00                	mov    (%eax),%al
  802f20:	84 c0                	test   %al,%al
  802f22:	74 8b                	je     802eaf <strsplit+0x23>
  802f24:	8b 45 08             	mov    0x8(%ebp),%eax
  802f27:	8a 00                	mov    (%eax),%al
  802f29:	0f be c0             	movsbl %al,%eax
  802f2c:	50                   	push   %eax
  802f2d:	ff 75 0c             	pushl  0xc(%ebp)
  802f30:	e8 25 fa ff ff       	call   80295a <strchr>
  802f35:	83 c4 08             	add    $0x8,%esp
  802f38:	85 c0                	test   %eax,%eax
  802f3a:	74 dc                	je     802f18 <strsplit+0x8c>
			string++;
	}
  802f3c:	e9 6e ff ff ff       	jmp    802eaf <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802f41:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802f42:	8b 45 14             	mov    0x14(%ebp),%eax
  802f45:	8b 00                	mov    (%eax),%eax
  802f47:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f4e:	8b 45 10             	mov    0x10(%ebp),%eax
  802f51:	01 d0                	add    %edx,%eax
  802f53:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802f59:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f5e:	c9                   	leave  
  802f5f:	c3                   	ret    

00802f60 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802f60:	55                   	push   %ebp
  802f61:	89 e5                	mov    %esp,%ebp
  802f63:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802f66:	8b 45 08             	mov    0x8(%ebp),%eax
  802f69:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802f6c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f73:	eb 4a                	jmp    802fbf <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802f75:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f78:	8b 45 08             	mov    0x8(%ebp),%eax
  802f7b:	01 c2                	add    %eax,%edx
  802f7d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f83:	01 c8                	add    %ecx,%eax
  802f85:	8a 00                	mov    (%eax),%al
  802f87:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802f89:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8f:	01 d0                	add    %edx,%eax
  802f91:	8a 00                	mov    (%eax),%al
  802f93:	3c 40                	cmp    $0x40,%al
  802f95:	7e 25                	jle    802fbc <str2lower+0x5c>
  802f97:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9d:	01 d0                	add    %edx,%eax
  802f9f:	8a 00                	mov    (%eax),%al
  802fa1:	3c 5a                	cmp    $0x5a,%al
  802fa3:	7f 17                	jg     802fbc <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802fa5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fab:	01 d0                	add    %edx,%eax
  802fad:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fb0:	8b 55 08             	mov    0x8(%ebp),%edx
  802fb3:	01 ca                	add    %ecx,%edx
  802fb5:	8a 12                	mov    (%edx),%dl
  802fb7:	83 c2 20             	add    $0x20,%edx
  802fba:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802fbc:	ff 45 fc             	incl   -0x4(%ebp)
  802fbf:	ff 75 0c             	pushl  0xc(%ebp)
  802fc2:	e8 01 f8 ff ff       	call   8027c8 <strlen>
  802fc7:	83 c4 04             	add    $0x4,%esp
  802fca:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802fcd:	7f a6                	jg     802f75 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802fcf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802fd2:	c9                   	leave  
  802fd3:	c3                   	ret    

00802fd4 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802fd4:	55                   	push   %ebp
  802fd5:	89 e5                	mov    %esp,%ebp
  802fd7:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802fda:	a1 10 70 80 00       	mov    0x807010,%eax
  802fdf:	85 c0                	test   %eax,%eax
  802fe1:	74 2d                	je     803010 <uheap_init+0x3c>
	{
		buddy_init();
  802fe3:	e8 e9 0d 00 00       	call   803dd1 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802fe8:	e8 93 0c 00 00       	call   803c80 <sys_get_uheap_strategy>
  802fed:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  802ff2:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  802ff9:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802ffc:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  803003:	00 00 80 
		__firstTimeFlag = 0;
  803006:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  80300d:	00 00 00 
	}
}
  803010:	90                   	nop
  803011:	c9                   	leave  
  803012:	c3                   	ret    

00803013 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  803013:	55                   	push   %ebp
  803014:	89 e5                	mov    %esp,%ebp
  803016:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  803019:	8b 45 08             	mov    0x8(%ebp),%eax
  80301c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80301f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803022:	05 00 00 00 80       	add    $0x80000000,%eax
  803027:	c1 e8 0c             	shr    $0xc,%eax
  80302a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80302d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803030:	c9                   	leave  
  803031:	c3                   	ret    

00803032 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  803032:	55                   	push   %ebp
  803033:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  803035:	8b 45 08             	mov    0x8(%ebp),%eax
  803038:	05 00 00 08 00       	add    $0x80000,%eax
  80303d:	c1 e0 0c             	shl    $0xc,%eax
}
  803040:	5d                   	pop    %ebp
  803041:	c3                   	ret    

00803042 <uremgap>:

void uremgap(uint32 curgap)
{
  803042:	55                   	push   %ebp
  803043:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  803045:	8b 45 08             	mov    0x8(%ebp),%eax
  803048:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80304f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803054:	74 1d                	je     803073 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  803056:	8b 45 08             	mov    0x8(%ebp),%eax
  803059:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803060:	8b 55 08             	mov    0x8(%ebp),%edx
  803063:	8b 14 95 a0 73 ac 00 	mov    0xac73a0(,%edx,4),%edx
  80306a:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
  803071:	eb 0f                	jmp    803082 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803073:	8b 45 08             	mov    0x8(%ebp),%eax
  803076:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80307d:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  803082:	8b 45 08             	mov    0x8(%ebp),%eax
  803085:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80308c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803091:	74 1d                	je     8030b0 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803093:	8b 45 08             	mov    0x8(%ebp),%eax
  803096:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80309d:	8b 55 08             	mov    0x8(%ebp),%edx
  8030a0:	8b 14 95 80 73 a4 00 	mov    0xa47380(,%edx,4),%edx
  8030a7:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
  8030ae:	eb 0f                	jmp    8030bf <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8030b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b3:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8030ba:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  8030bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c2:	c7 04 85 80 73 a4 00 	movl   $0xa0000000,0xa47380(,%eax,4)
  8030c9:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8030cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d0:	c7 04 85 a0 73 ac 00 	movl   $0xa0000000,0xac73a0(,%eax,4)
  8030d7:	00 00 00 a0 
}
  8030db:	90                   	nop
  8030dc:	5d                   	pop    %ebp
  8030dd:	c3                   	ret    

008030de <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8030de:	55                   	push   %ebp
  8030df:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8030e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8030e7:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)

    if (idxafter == UMAXXING)
  8030ee:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8030f5:	75 1a                	jne    803111 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8030f7:	8b 15 08 70 80 00    	mov    0x807008,%edx
  8030fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  803100:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        UFirstGap = curgap;
  803107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80310a:	a3 08 70 80 00       	mov    %eax,0x807008
  80310f:	eb 21                	jmp    803132 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  803111:	8b 45 08             	mov    0x8(%ebp),%eax
  803114:	8b 14 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%edx
  80311b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80311e:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        unext[idxafter] = curgap;
  803125:	8b 45 08             	mov    0x8(%ebp),%eax
  803128:	8b 55 0c             	mov    0xc(%ebp),%edx
  80312b:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  803132:	8b 45 0c             	mov    0xc(%ebp),%eax
  803135:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80313c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803141:	74 16                	je     803159 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803143:	8b 45 0c             	mov    0xc(%ebp),%eax
  803146:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80314d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803150:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803157:	eb 08                	jmp    803161 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803159:	8b 45 0c             	mov    0xc(%ebp),%eax
  80315c:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  803161:	90                   	nop
  803162:	5d                   	pop    %ebp
  803163:	c3                   	ret    

00803164 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803164:	55                   	push   %ebp
  803165:	89 e5                	mov    %esp,%ebp
  803167:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80316a:	83 ec 0c             	sub    $0xc,%esp
  80316d:	68 00 10 00 00       	push   $0x1000
  803172:	e8 7b 00 00 00       	call   8031f2 <malloc>
  803177:	83 c4 10             	add    $0x10,%esp
  80317a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80317d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803181:	75 07                	jne    80318a <create_buddy_space+0x26>
  803183:	b8 00 00 00 00       	mov    $0x0,%eax
  803188:	eb 22                	jmp    8031ac <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80318a:	83 ec 0c             	sub    $0xc,%esp
  80318d:	ff 75 f4             	pushl  -0xc(%ebp)
  803190:	e8 7e fe ff ff       	call   803013 <ugetindex>
  803195:	83 c4 10             	add    $0x10,%esp
  803198:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80319b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319e:	c7 04 85 c0 73 b4 00 	movl   $0x1,0xb473c0(,%eax,4)
  8031a5:	01 00 00 00 
	return va;
  8031a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8031ac:	c9                   	leave  
  8031ad:	c3                   	ret    

008031ae <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8031ae:	55                   	push   %ebp
  8031af:	89 e5                	mov    %esp,%ebp
  8031b1:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  8031b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8031b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031bd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8031c2:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8031c5:	ff 75 08             	pushl  0x8(%ebp)
  8031c8:	e8 46 fe ff ff       	call   803013 <ugetindex>
  8031cd:	83 c4 04             	add    $0x4,%esp
  8031d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8031d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d6:	c7 04 85 c0 73 b4 00 	movl   $0x0,0xb473c0(,%eax,4)
  8031dd:	00 00 00 00 
	free(va);
  8031e1:	83 ec 0c             	sub    $0xc,%esp
  8031e4:	ff 75 08             	pushl  0x8(%ebp)
  8031e7:	e8 50 02 00 00       	call   80343c <free>
  8031ec:	83 c4 10             	add    $0x10,%esp
}
  8031ef:	90                   	nop
  8031f0:	c9                   	leave  
  8031f1:	c3                   	ret    

008031f2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8031f2:	55                   	push   %ebp
  8031f3:	89 e5                	mov    %esp,%ebp
  8031f5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8031f8:	e8 d7 fd ff ff       	call   802fd4 <uheap_init>
	if (size == 0) return NULL ;
  8031fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803201:	75 0a                	jne    80320d <malloc+0x1b>
  803203:	b8 00 00 00 00       	mov    $0x0,%eax
  803208:	e9 2d 02 00 00       	jmp    80343a <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80320d:	8b 45 08             	mov    0x8(%ebp),%eax
  803210:	83 c0 0a             	add    $0xa,%eax
  803213:	3d 00 08 00 00       	cmp    $0x800,%eax
  803218:	77 13                	ja     80322d <malloc+0x3b>
  80321a:	83 ec 0c             	sub    $0xc,%esp
  80321d:	ff 75 08             	pushl  0x8(%ebp)
  803220:	e8 66 0c 00 00       	call   803e8b <alloc_block>
  803225:	83 c4 10             	add    $0x10,%esp
  803228:	e9 0d 02 00 00       	jmp    80343a <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80322d:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  803234:	8b 55 08             	mov    0x8(%ebp),%edx
  803237:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80323a:	01 d0                	add    %edx,%eax
  80323c:	48                   	dec    %eax
  80323d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803240:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803243:	ba 00 00 00 00       	mov    $0x0,%edx
  803248:	f7 75 ec             	divl   -0x14(%ebp)
  80324b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80324e:	29 d0                	sub    %edx,%eax
  803250:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803253:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80325a:	76 0a                	jbe    803266 <malloc+0x74>
  80325c:	b8 00 00 00 00       	mov    $0x0,%eax
  803261:	e9 d4 01 00 00       	jmp    80343a <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  803266:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80326d:	a1 08 70 80 00       	mov    0x807008,%eax
  803272:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803275:	eb 4b                	jmp    8032c2 <malloc+0xd0>
	{
		if(usz[cur] == size){
  803277:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80327a:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803281:	3b 45 08             	cmp    0x8(%ebp),%eax
  803284:	75 08                	jne    80328e <malloc+0x9c>
			mx = cur;
  803286:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803289:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80328c:	eb 3d                	jmp    8032cb <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80328e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803295:	74 18                	je     8032af <malloc+0xbd>
  803297:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80329a:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  8032a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032a4:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8032ab:	39 c2                	cmp    %eax,%edx
  8032ad:	73 06                	jae    8032b5 <malloc+0xc3>
  8032af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8032b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b8:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8032bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032c2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8032c9:	75 ac                	jne    803277 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8032cb:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8032d2:	0f 84 a3 00 00 00    	je     80337b <malloc+0x189>
  8032d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032db:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8032e2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032e5:	0f 86 90 00 00 00    	jbe    80337b <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8032eb:	83 ec 0c             	sub    $0xc,%esp
  8032ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8032f1:	e8 3c fd ff ff       	call   803032 <ugetaddr>
  8032f6:	83 c4 10             	add    $0x10,%esp
  8032f9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8032fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ff:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803306:	2b 45 08             	sub    0x8(%ebp),%eax
  803309:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80330c:	8b 45 08             	mov    0x8(%ebp),%eax
  80330f:	c1 e8 0c             	shr    $0xc,%eax
  803312:	89 c2                	mov    %eax,%edx
  803314:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803317:	01 d0                	add    %edx,%eax
  803319:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80331c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80331f:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803326:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803329:	83 ec 0c             	sub    $0xc,%esp
  80332c:	ff 75 f0             	pushl  -0x10(%ebp)
  80332f:	e8 0e fd ff ff       	call   803042 <uremgap>
  803334:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803337:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80333a:	8b 55 08             	mov    0x8(%ebp),%edx
  80333d:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		usz[newadd] = newsz;
  803344:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803347:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80334a:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uaddgap(prv, newadd);
  803351:	83 ec 08             	sub    $0x8,%esp
  803354:	ff 75 dc             	pushl  -0x24(%ebp)
  803357:	ff 75 d8             	pushl  -0x28(%ebp)
  80335a:	e8 7f fd ff ff       	call   8030de <uaddgap>
  80335f:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803362:	83 ec 08             	sub    $0x8,%esp
  803365:	ff 75 08             	pushl  0x8(%ebp)
  803368:	ff 75 e4             	pushl  -0x1c(%ebp)
  80336b:	e8 45 0a 00 00       	call   803db5 <sys_allocate_user_mem>
  803370:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803373:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803376:	e9 bf 00 00 00       	jmp    80343a <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80337b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803382:	74 51                	je     8033d5 <malloc+0x1e3>
  803384:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803387:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80338e:	3b 45 08             	cmp    0x8(%ebp),%eax
  803391:	75 42                	jne    8033d5 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  803393:	83 ec 0c             	sub    $0xc,%esp
  803396:	ff 75 f0             	pushl  -0x10(%ebp)
  803399:	e8 94 fc ff ff       	call   803032 <ugetaddr>
  80339e:	83 c4 10             	add    $0x10,%esp
  8033a1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8033a4:	83 ec 0c             	sub    $0xc,%esp
  8033a7:	ff 75 f0             	pushl  -0x10(%ebp)
  8033aa:	e8 93 fc ff ff       	call   803042 <uremgap>
  8033af:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8033b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8033b8:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8033bf:	83 ec 08             	sub    $0x8,%esp
  8033c2:	ff 75 08             	pushl  0x8(%ebp)
  8033c5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8033c8:	e8 e8 09 00 00       	call   803db5 <sys_allocate_user_mem>
  8033cd:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8033d0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033d3:	eb 65                	jmp    80343a <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8033d5:	a1 54 72 94 00       	mov    0x947254,%eax
  8033da:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8033df:	29 c2                	sub    %eax,%edx
  8033e1:	89 d0                	mov    %edx,%eax
  8033e3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033e6:	73 07                	jae    8033ef <malloc+0x1fd>
  8033e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ed:	eb 4b                	jmp    80343a <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8033ef:	a1 54 72 94 00       	mov    0x947254,%eax
  8033f4:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8033f7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033fa:	83 ec 0c             	sub    $0xc,%esp
  8033fd:	50                   	push   %eax
  8033fe:	e8 10 fc ff ff       	call   803013 <ugetindex>
  803403:	83 c4 10             	add    $0x10,%esp
  803406:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803409:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80340c:	8b 55 08             	mov    0x8(%ebp),%edx
  80340f:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uheapPageAllocBreak += size;
  803416:	8b 15 54 72 94 00    	mov    0x947254,%edx
  80341c:	8b 45 08             	mov    0x8(%ebp),%eax
  80341f:	01 d0                	add    %edx,%eax
  803421:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  803426:	83 ec 08             	sub    $0x8,%esp
  803429:	ff 75 08             	pushl  0x8(%ebp)
  80342c:	ff 75 d0             	pushl  -0x30(%ebp)
  80342f:	e8 81 09 00 00       	call   803db5 <sys_allocate_user_mem>
  803434:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803437:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80343a:	c9                   	leave  
  80343b:	c3                   	ret    

0080343c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80343c:	55                   	push   %ebp
  80343d:	89 e5                	mov    %esp,%ebp
  80343f:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803442:	8b 45 08             	mov    0x8(%ebp),%eax
  803445:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803448:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80344b:	85 c0                	test   %eax,%eax
  80344d:	0f 89 fd 01 00 00    	jns    803650 <free+0x214>
  803453:	a1 54 72 94 00       	mov    0x947254,%eax
  803458:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80345b:	0f 83 ef 01 00 00    	jae    803650 <free+0x214>
  803461:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803465:	0f 84 e5 01 00 00    	je     803650 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80346b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80346e:	50                   	push   %eax
  80346f:	e8 9f fb ff ff       	call   803013 <ugetindex>
  803474:	83 c4 04             	add    $0x4,%esp
  803477:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80347a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80347d:	8b 04 85 c0 73 b4 00 	mov    0xb473c0(,%eax,4),%eax
  803484:	85 c0                	test   %eax,%eax
  803486:	74 13                	je     80349b <free+0x5f>
		free_block(virtual_address);
  803488:	83 ec 0c             	sub    $0xc,%esp
  80348b:	ff 75 08             	pushl  0x8(%ebp)
  80348e:	e8 ae 0e 00 00       	call   804341 <free_block>
  803493:	83 c4 10             	add    $0x10,%esp
		return;
  803496:	e9 b9 01 00 00       	jmp    803654 <free+0x218>
	}
	uint32 size = usz[index];
  80349b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80349e:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034a5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8034a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8034ae:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8034b5:	a1 08 70 80 00       	mov    0x807008,%eax
  8034ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8034bd:	eb 1b                	jmp    8034da <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8034bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034c2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8034c5:	73 1e                	jae    8034e5 <free+0xa9>
  8034c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8034cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034d0:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8034d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8034da:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8034e1:	75 dc                	jne    8034bf <free+0x83>
  8034e3:	eb 01                	jmp    8034e6 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8034e5:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8034e6:	83 ec 08             	sub    $0x8,%esp
  8034e9:	ff 75 e0             	pushl  -0x20(%ebp)
  8034ec:	ff 75 f0             	pushl  -0x10(%ebp)
  8034ef:	e8 ea fb ff ff       	call   8030de <uaddgap>
  8034f4:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8034f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034fa:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803501:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803504:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803507:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80350e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803511:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803518:	74 55                	je     80356f <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80351a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80351d:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803524:	c1 e8 0c             	shr    $0xc,%eax
  803527:	89 c2                	mov    %eax,%edx
  803529:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80352c:	01 d0                	add    %edx,%eax
  80352e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803531:	75 3c                	jne    80356f <free+0x133>
			usz[cur] += usz[nxt];
  803533:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803536:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  80353d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803540:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803547:	01 c2                	add    %eax,%edx
  803549:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80354c:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[nxt] = 0;
  803553:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803556:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  80355d:	00 00 00 00 
			uremgap(nxt);
  803561:	83 ec 0c             	sub    $0xc,%esp
  803564:	ff 75 dc             	pushl  -0x24(%ebp)
  803567:	e8 d6 fa ff ff       	call   803042 <uremgap>
  80356c:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80356f:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803576:	74 5b                	je     8035d3 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803578:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80357b:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803582:	c1 e8 0c             	shr    $0xc,%eax
  803585:	89 c2                	mov    %eax,%edx
  803587:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80358a:	01 d0                	add    %edx,%eax
  80358c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80358f:	75 42                	jne    8035d3 <free+0x197>
			usz[prv] += usz[cur];
  803591:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803594:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  80359b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80359e:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8035a5:	01 c2                	add    %eax,%edx
  8035a7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8035aa:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[cur] = 0;
  8035b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035b4:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  8035bb:	00 00 00 00 
			uremgap(cur);
  8035bf:	83 ec 0c             	sub    $0xc,%esp
  8035c2:	ff 75 e0             	pushl  -0x20(%ebp)
  8035c5:	e8 78 fa ff ff       	call   803042 <uremgap>
  8035ca:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8035cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8035d0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8035d3:	83 ec 08             	sub    $0x8,%esp
  8035d6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8035d9:	ff 75 ec             	pushl  -0x14(%ebp)
  8035dc:	e8 b8 07 00 00       	call   803d99 <sys_free_user_mem>
  8035e1:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8035e4:	eb 5c                	jmp    803642 <free+0x206>
		uint32 tmp = ULastGap;
  8035e6:	a1 0c 70 80 00       	mov    0x80700c,%eax
  8035eb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8035ee:	83 ec 0c             	sub    $0xc,%esp
  8035f1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035f4:	e8 39 fa ff ff       	call   803032 <ugetaddr>
  8035f9:	83 c4 10             	add    $0x10,%esp
  8035fc:	89 c2                	mov    %eax,%edx
  8035fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803601:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803608:	01 c2                	add    %eax,%edx
  80360a:	a1 54 72 94 00       	mov    0x947254,%eax
  80360f:	39 c2                	cmp    %eax,%edx
  803611:	75 40                	jne    803653 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803613:	83 ec 0c             	sub    $0xc,%esp
  803616:	ff 75 d4             	pushl  -0x2c(%ebp)
  803619:	e8 14 fa ff ff       	call   803032 <ugetaddr>
  80361e:	83 c4 10             	add    $0x10,%esp
  803621:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  803626:	83 ec 0c             	sub    $0xc,%esp
  803629:	ff 75 d4             	pushl  -0x2c(%ebp)
  80362c:	e8 11 fa ff ff       	call   803042 <uremgap>
  803631:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803634:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803637:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  80363e:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803642:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803647:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80364c:	75 98                	jne    8035e6 <free+0x1aa>
  80364e:	eb 04                	jmp    803654 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803650:	90                   	nop
  803651:	eb 01                	jmp    803654 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803653:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803654:	c9                   	leave  
  803655:	c3                   	ret    

00803656 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803656:	55                   	push   %ebp
  803657:	89 e5                	mov    %esp,%ebp
  803659:	83 ec 38             	sub    $0x38,%esp
  80365c:	8b 45 10             	mov    0x10(%ebp),%eax
  80365f:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803662:	e8 6d f9 ff ff       	call   802fd4 <uheap_init>
	if (size == 0) return NULL ;
  803667:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80366b:	75 0a                	jne    803677 <smalloc+0x21>
  80366d:	b8 00 00 00 00       	mov    $0x0,%eax
  803672:	e9 93 00 00 00       	jmp    80370a <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803677:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80367e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803681:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803684:	01 d0                	add    %edx,%eax
  803686:	48                   	dec    %eax
  803687:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80368a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80368d:	ba 00 00 00 00       	mov    $0x0,%edx
  803692:	f7 75 f4             	divl   -0xc(%ebp)
  803695:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803698:	29 d0                	sub    %edx,%eax
  80369a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80369d:	83 ec 0c             	sub    $0xc,%esp
  8036a0:	ff 75 ec             	pushl  -0x14(%ebp)
  8036a3:	e8 4a fb ff ff       	call   8031f2 <malloc>
  8036a8:	83 c4 10             	add    $0x10,%esp
  8036ab:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8036ae:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8036b2:	75 07                	jne    8036bb <smalloc+0x65>
  8036b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8036b9:	eb 4f                	jmp    80370a <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8036bb:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8036bf:	ff 75 e8             	pushl  -0x18(%ebp)
  8036c2:	50                   	push   %eax
  8036c3:	ff 75 0c             	pushl  0xc(%ebp)
  8036c6:	ff 75 08             	pushl  0x8(%ebp)
  8036c9:	e8 87 03 00 00       	call   803a55 <sys_create_shared_object>
  8036ce:	83 c4 10             	add    $0x10,%esp
  8036d1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8036d4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8036d8:	7f 15                	jg     8036ef <smalloc+0x99>
		free(va);
  8036da:	83 ec 0c             	sub    $0xc,%esp
  8036dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8036e0:	e8 57 fd ff ff       	call   80343c <free>
  8036e5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8036e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8036ed:	eb 1b                	jmp    80370a <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8036ef:	83 ec 0c             	sub    $0xc,%esp
  8036f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8036f5:	e8 19 f9 ff ff       	call   803013 <ugetindex>
  8036fa:	83 c4 10             	add    $0x10,%esp
  8036fd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803700:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  803707:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80370a:	c9                   	leave  
  80370b:	c3                   	ret    

0080370c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80370c:	55                   	push   %ebp
  80370d:	89 e5                	mov    %esp,%ebp
  80370f:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803712:	e8 bd f8 ff ff       	call   802fd4 <uheap_init>
	//==============================================================
	int size = 0;
  803717:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80371e:	8b 45 08             	mov    0x8(%ebp),%eax
  803721:	83 ec 04             	sub    $0x4,%esp
  803724:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803727:	52                   	push   %edx
  803728:	ff 75 0c             	pushl  0xc(%ebp)
  80372b:	50                   	push   %eax
  80372c:	e8 4e 03 00 00       	call   803a7f <sys_get_share_info>
  803731:	83 c4 10             	add    $0x10,%esp
  803734:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  803737:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80373b:	7f 0a                	jg     803747 <sget+0x3b>
  80373d:	b8 00 00 00 00       	mov    $0x0,%eax
  803742:	e9 91 00 00 00       	jmp    8037d8 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  803747:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80374e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803751:	89 c2                	mov    %eax,%edx
  803753:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803756:	01 d0                	add    %edx,%eax
  803758:	48                   	dec    %eax
  803759:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80375c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80375f:	ba 00 00 00 00       	mov    $0x0,%edx
  803764:	f7 75 f0             	divl   -0x10(%ebp)
  803767:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80376a:	29 d0                	sub    %edx,%eax
  80376c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80376f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803772:	83 ec 0c             	sub    $0xc,%esp
  803775:	50                   	push   %eax
  803776:	e8 77 fa ff ff       	call   8031f2 <malloc>
  80377b:	83 c4 10             	add    $0x10,%esp
  80377e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803781:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803785:	75 07                	jne    80378e <sget+0x82>
  803787:	b8 00 00 00 00       	mov    $0x0,%eax
  80378c:	eb 4a                	jmp    8037d8 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80378e:	83 ec 08             	sub    $0x8,%esp
  803791:	ff 75 e8             	pushl  -0x18(%ebp)
  803794:	ff 75 f4             	pushl  -0xc(%ebp)
  803797:	e8 01 03 00 00       	call   803a9d <sys_get_shared_object>
  80379c:	83 c4 10             	add    $0x10,%esp
  80379f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8037a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8037a6:	74 15                	je     8037bd <sget+0xb1>
		free(va);
  8037a8:	83 ec 0c             	sub    $0xc,%esp
  8037ab:	ff 75 e8             	pushl  -0x18(%ebp)
  8037ae:	e8 89 fc ff ff       	call   80343c <free>
  8037b3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8037b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8037bb:	eb 1b                	jmp    8037d8 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8037bd:	83 ec 0c             	sub    $0xc,%esp
  8037c0:	ff 75 e8             	pushl  -0x18(%ebp)
  8037c3:	e8 4b f8 ff ff       	call   803013 <ugetindex>
  8037c8:	83 c4 10             	add    $0x10,%esp
  8037cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8037ce:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  8037d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8037d8:	c9                   	leave  
  8037d9:	c3                   	ret    

008037da <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8037da:	55                   	push   %ebp
  8037db:	89 e5                	mov    %esp,%ebp
  8037dd:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8037e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8037e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8037e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037e9:	85 c0                	test   %eax,%eax
  8037eb:	79 6b                	jns    803858 <sfree+0x7e>
  8037ed:	a1 54 72 94 00       	mov    0x947254,%eax
  8037f2:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8037f5:	73 61                	jae    803858 <sfree+0x7e>
  8037f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037fa:	25 ff 0f 00 00       	and    $0xfff,%eax
  8037ff:	85 c0                	test   %eax,%eax
  803801:	75 55                	jne    803858 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  803803:	ff 75 08             	pushl  0x8(%ebp)
  803806:	e8 08 f8 ff ff       	call   803013 <ugetindex>
  80380b:	83 c4 04             	add    $0x4,%esp
  80380e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  803811:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803814:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80381b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  80381e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803822:	74 37                	je     80385b <sfree+0x81>
  803824:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803827:	83 ec 08             	sub    $0x8,%esp
  80382a:	ff 75 08             	pushl  0x8(%ebp)
  80382d:	50                   	push   %eax
  80382e:	e8 87 02 00 00       	call   803aba <sys_delete_shared_object>
  803833:	83 c4 10             	add    $0x10,%esp
  803836:	85 c0                	test   %eax,%eax
  803838:	75 21                	jne    80385b <sfree+0x81>
	Shared_ID[i]=0;
  80383a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80383d:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803844:	00 00 00 00 
	free(virtual_address);
  803848:	83 ec 0c             	sub    $0xc,%esp
  80384b:	ff 75 08             	pushl  0x8(%ebp)
  80384e:	e8 e9 fb ff ff       	call   80343c <free>
  803853:	83 c4 10             	add    $0x10,%esp
  803856:	eb 04                	jmp    80385c <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803858:	90                   	nop
  803859:	eb 01                	jmp    80385c <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  80385b:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  80385c:	c9                   	leave  
  80385d:	c3                   	ret    

0080385e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80385e:	55                   	push   %ebp
  80385f:	89 e5                	mov    %esp,%ebp
  803861:	57                   	push   %edi
  803862:	56                   	push   %esi
  803863:	53                   	push   %ebx
  803864:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803867:	8b 45 08             	mov    0x8(%ebp),%eax
  80386a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80386d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803870:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803873:	8b 7d 18             	mov    0x18(%ebp),%edi
  803876:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803879:	cd 30                	int    $0x30
  80387b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80387e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803881:	83 c4 10             	add    $0x10,%esp
  803884:	5b                   	pop    %ebx
  803885:	5e                   	pop    %esi
  803886:	5f                   	pop    %edi
  803887:	5d                   	pop    %ebp
  803888:	c3                   	ret    

00803889 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803889:	55                   	push   %ebp
  80388a:	89 e5                	mov    %esp,%ebp
  80388c:	83 ec 04             	sub    $0x4,%esp
  80388f:	8b 45 10             	mov    0x10(%ebp),%eax
  803892:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803895:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803898:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80389c:	8b 45 08             	mov    0x8(%ebp),%eax
  80389f:	6a 00                	push   $0x0
  8038a1:	51                   	push   %ecx
  8038a2:	52                   	push   %edx
  8038a3:	ff 75 0c             	pushl  0xc(%ebp)
  8038a6:	50                   	push   %eax
  8038a7:	6a 00                	push   $0x0
  8038a9:	e8 b0 ff ff ff       	call   80385e <syscall>
  8038ae:	83 c4 18             	add    $0x18,%esp
}
  8038b1:	90                   	nop
  8038b2:	c9                   	leave  
  8038b3:	c3                   	ret    

008038b4 <sys_cgetc>:

int
sys_cgetc(void)
{
  8038b4:	55                   	push   %ebp
  8038b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8038b7:	6a 00                	push   $0x0
  8038b9:	6a 00                	push   $0x0
  8038bb:	6a 00                	push   $0x0
  8038bd:	6a 00                	push   $0x0
  8038bf:	6a 00                	push   $0x0
  8038c1:	6a 02                	push   $0x2
  8038c3:	e8 96 ff ff ff       	call   80385e <syscall>
  8038c8:	83 c4 18             	add    $0x18,%esp
}
  8038cb:	c9                   	leave  
  8038cc:	c3                   	ret    

008038cd <sys_lock_cons>:

void sys_lock_cons(void)
{
  8038cd:	55                   	push   %ebp
  8038ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8038d0:	6a 00                	push   $0x0
  8038d2:	6a 00                	push   $0x0
  8038d4:	6a 00                	push   $0x0
  8038d6:	6a 00                	push   $0x0
  8038d8:	6a 00                	push   $0x0
  8038da:	6a 03                	push   $0x3
  8038dc:	e8 7d ff ff ff       	call   80385e <syscall>
  8038e1:	83 c4 18             	add    $0x18,%esp
}
  8038e4:	90                   	nop
  8038e5:	c9                   	leave  
  8038e6:	c3                   	ret    

008038e7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8038e7:	55                   	push   %ebp
  8038e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8038ea:	6a 00                	push   $0x0
  8038ec:	6a 00                	push   $0x0
  8038ee:	6a 00                	push   $0x0
  8038f0:	6a 00                	push   $0x0
  8038f2:	6a 00                	push   $0x0
  8038f4:	6a 04                	push   $0x4
  8038f6:	e8 63 ff ff ff       	call   80385e <syscall>
  8038fb:	83 c4 18             	add    $0x18,%esp
}
  8038fe:	90                   	nop
  8038ff:	c9                   	leave  
  803900:	c3                   	ret    

00803901 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803901:	55                   	push   %ebp
  803902:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803904:	8b 55 0c             	mov    0xc(%ebp),%edx
  803907:	8b 45 08             	mov    0x8(%ebp),%eax
  80390a:	6a 00                	push   $0x0
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	52                   	push   %edx
  803911:	50                   	push   %eax
  803912:	6a 08                	push   $0x8
  803914:	e8 45 ff ff ff       	call   80385e <syscall>
  803919:	83 c4 18             	add    $0x18,%esp
}
  80391c:	c9                   	leave  
  80391d:	c3                   	ret    

0080391e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80391e:	55                   	push   %ebp
  80391f:	89 e5                	mov    %esp,%ebp
  803921:	56                   	push   %esi
  803922:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803923:	8b 75 18             	mov    0x18(%ebp),%esi
  803926:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803929:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80392c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80392f:	8b 45 08             	mov    0x8(%ebp),%eax
  803932:	56                   	push   %esi
  803933:	53                   	push   %ebx
  803934:	51                   	push   %ecx
  803935:	52                   	push   %edx
  803936:	50                   	push   %eax
  803937:	6a 09                	push   $0x9
  803939:	e8 20 ff ff ff       	call   80385e <syscall>
  80393e:	83 c4 18             	add    $0x18,%esp
}
  803941:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803944:	5b                   	pop    %ebx
  803945:	5e                   	pop    %esi
  803946:	5d                   	pop    %ebp
  803947:	c3                   	ret    

00803948 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803948:	55                   	push   %ebp
  803949:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80394b:	6a 00                	push   $0x0
  80394d:	6a 00                	push   $0x0
  80394f:	6a 00                	push   $0x0
  803951:	6a 00                	push   $0x0
  803953:	ff 75 08             	pushl  0x8(%ebp)
  803956:	6a 0a                	push   $0xa
  803958:	e8 01 ff ff ff       	call   80385e <syscall>
  80395d:	83 c4 18             	add    $0x18,%esp
}
  803960:	c9                   	leave  
  803961:	c3                   	ret    

00803962 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803962:	55                   	push   %ebp
  803963:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803965:	6a 00                	push   $0x0
  803967:	6a 00                	push   $0x0
  803969:	6a 00                	push   $0x0
  80396b:	ff 75 0c             	pushl  0xc(%ebp)
  80396e:	ff 75 08             	pushl  0x8(%ebp)
  803971:	6a 0b                	push   $0xb
  803973:	e8 e6 fe ff ff       	call   80385e <syscall>
  803978:	83 c4 18             	add    $0x18,%esp
}
  80397b:	c9                   	leave  
  80397c:	c3                   	ret    

0080397d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80397d:	55                   	push   %ebp
  80397e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803980:	6a 00                	push   $0x0
  803982:	6a 00                	push   $0x0
  803984:	6a 00                	push   $0x0
  803986:	6a 00                	push   $0x0
  803988:	6a 00                	push   $0x0
  80398a:	6a 0c                	push   $0xc
  80398c:	e8 cd fe ff ff       	call   80385e <syscall>
  803991:	83 c4 18             	add    $0x18,%esp
}
  803994:	c9                   	leave  
  803995:	c3                   	ret    

00803996 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803996:	55                   	push   %ebp
  803997:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803999:	6a 00                	push   $0x0
  80399b:	6a 00                	push   $0x0
  80399d:	6a 00                	push   $0x0
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 0d                	push   $0xd
  8039a5:	e8 b4 fe ff ff       	call   80385e <syscall>
  8039aa:	83 c4 18             	add    $0x18,%esp
}
  8039ad:	c9                   	leave  
  8039ae:	c3                   	ret    

008039af <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8039af:	55                   	push   %ebp
  8039b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8039b2:	6a 00                	push   $0x0
  8039b4:	6a 00                	push   $0x0
  8039b6:	6a 00                	push   $0x0
  8039b8:	6a 00                	push   $0x0
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 0e                	push   $0xe
  8039be:	e8 9b fe ff ff       	call   80385e <syscall>
  8039c3:	83 c4 18             	add    $0x18,%esp
}
  8039c6:	c9                   	leave  
  8039c7:	c3                   	ret    

008039c8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8039c8:	55                   	push   %ebp
  8039c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8039cb:	6a 00                	push   $0x0
  8039cd:	6a 00                	push   $0x0
  8039cf:	6a 00                	push   $0x0
  8039d1:	6a 00                	push   $0x0
  8039d3:	6a 00                	push   $0x0
  8039d5:	6a 0f                	push   $0xf
  8039d7:	e8 82 fe ff ff       	call   80385e <syscall>
  8039dc:	83 c4 18             	add    $0x18,%esp
}
  8039df:	c9                   	leave  
  8039e0:	c3                   	ret    

008039e1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8039e1:	55                   	push   %ebp
  8039e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8039e4:	6a 00                	push   $0x0
  8039e6:	6a 00                	push   $0x0
  8039e8:	6a 00                	push   $0x0
  8039ea:	6a 00                	push   $0x0
  8039ec:	ff 75 08             	pushl  0x8(%ebp)
  8039ef:	6a 10                	push   $0x10
  8039f1:	e8 68 fe ff ff       	call   80385e <syscall>
  8039f6:	83 c4 18             	add    $0x18,%esp
}
  8039f9:	c9                   	leave  
  8039fa:	c3                   	ret    

008039fb <sys_scarce_memory>:

void sys_scarce_memory()
{
  8039fb:	55                   	push   %ebp
  8039fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8039fe:	6a 00                	push   $0x0
  803a00:	6a 00                	push   $0x0
  803a02:	6a 00                	push   $0x0
  803a04:	6a 00                	push   $0x0
  803a06:	6a 00                	push   $0x0
  803a08:	6a 11                	push   $0x11
  803a0a:	e8 4f fe ff ff       	call   80385e <syscall>
  803a0f:	83 c4 18             	add    $0x18,%esp
}
  803a12:	90                   	nop
  803a13:	c9                   	leave  
  803a14:	c3                   	ret    

00803a15 <sys_cputc>:

void
sys_cputc(const char c)
{
  803a15:	55                   	push   %ebp
  803a16:	89 e5                	mov    %esp,%ebp
  803a18:	83 ec 04             	sub    $0x4,%esp
  803a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  803a1e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803a21:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a25:	6a 00                	push   $0x0
  803a27:	6a 00                	push   $0x0
  803a29:	6a 00                	push   $0x0
  803a2b:	6a 00                	push   $0x0
  803a2d:	50                   	push   %eax
  803a2e:	6a 01                	push   $0x1
  803a30:	e8 29 fe ff ff       	call   80385e <syscall>
  803a35:	83 c4 18             	add    $0x18,%esp
}
  803a38:	90                   	nop
  803a39:	c9                   	leave  
  803a3a:	c3                   	ret    

00803a3b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803a3b:	55                   	push   %ebp
  803a3c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803a3e:	6a 00                	push   $0x0
  803a40:	6a 00                	push   $0x0
  803a42:	6a 00                	push   $0x0
  803a44:	6a 00                	push   $0x0
  803a46:	6a 00                	push   $0x0
  803a48:	6a 14                	push   $0x14
  803a4a:	e8 0f fe ff ff       	call   80385e <syscall>
  803a4f:	83 c4 18             	add    $0x18,%esp
}
  803a52:	90                   	nop
  803a53:	c9                   	leave  
  803a54:	c3                   	ret    

00803a55 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803a55:	55                   	push   %ebp
  803a56:	89 e5                	mov    %esp,%ebp
  803a58:	83 ec 04             	sub    $0x4,%esp
  803a5b:	8b 45 10             	mov    0x10(%ebp),%eax
  803a5e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803a61:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a64:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803a68:	8b 45 08             	mov    0x8(%ebp),%eax
  803a6b:	6a 00                	push   $0x0
  803a6d:	51                   	push   %ecx
  803a6e:	52                   	push   %edx
  803a6f:	ff 75 0c             	pushl  0xc(%ebp)
  803a72:	50                   	push   %eax
  803a73:	6a 15                	push   $0x15
  803a75:	e8 e4 fd ff ff       	call   80385e <syscall>
  803a7a:	83 c4 18             	add    $0x18,%esp
}
  803a7d:	c9                   	leave  
  803a7e:	c3                   	ret    

00803a7f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803a7f:	55                   	push   %ebp
  803a80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803a82:	8b 55 10             	mov    0x10(%ebp),%edx
  803a85:	8b 45 0c             	mov    0xc(%ebp),%eax
  803a88:	6a 00                	push   $0x0
  803a8a:	6a 00                	push   $0x0
  803a8c:	52                   	push   %edx
  803a8d:	50                   	push   %eax
  803a8e:	ff 75 08             	pushl  0x8(%ebp)
  803a91:	6a 16                	push   $0x16
  803a93:	e8 c6 fd ff ff       	call   80385e <syscall>
  803a98:	83 c4 18             	add    $0x18,%esp
}
  803a9b:	c9                   	leave  
  803a9c:	c3                   	ret    

00803a9d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803a9d:	55                   	push   %ebp
  803a9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803aa0:	8b 55 0c             	mov    0xc(%ebp),%edx
  803aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  803aa6:	6a 00                	push   $0x0
  803aa8:	6a 00                	push   $0x0
  803aaa:	6a 00                	push   $0x0
  803aac:	52                   	push   %edx
  803aad:	50                   	push   %eax
  803aae:	6a 17                	push   $0x17
  803ab0:	e8 a9 fd ff ff       	call   80385e <syscall>
  803ab5:	83 c4 18             	add    $0x18,%esp
}
  803ab8:	c9                   	leave  
  803ab9:	c3                   	ret    

00803aba <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803aba:	55                   	push   %ebp
  803abb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803abd:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	6a 00                	push   $0x0
  803ac9:	52                   	push   %edx
  803aca:	50                   	push   %eax
  803acb:	6a 18                	push   $0x18
  803acd:	e8 8c fd ff ff       	call   80385e <syscall>
  803ad2:	83 c4 18             	add    $0x18,%esp
}
  803ad5:	c9                   	leave  
  803ad6:	c3                   	ret    

00803ad7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803ad7:	55                   	push   %ebp
  803ad8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803ada:	8b 45 08             	mov    0x8(%ebp),%eax
  803add:	6a 00                	push   $0x0
  803adf:	ff 75 14             	pushl  0x14(%ebp)
  803ae2:	ff 75 10             	pushl  0x10(%ebp)
  803ae5:	ff 75 0c             	pushl  0xc(%ebp)
  803ae8:	50                   	push   %eax
  803ae9:	6a 19                	push   $0x19
  803aeb:	e8 6e fd ff ff       	call   80385e <syscall>
  803af0:	83 c4 18             	add    $0x18,%esp
}
  803af3:	c9                   	leave  
  803af4:	c3                   	ret    

00803af5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803af5:	55                   	push   %ebp
  803af6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803af8:	8b 45 08             	mov    0x8(%ebp),%eax
  803afb:	6a 00                	push   $0x0
  803afd:	6a 00                	push   $0x0
  803aff:	6a 00                	push   $0x0
  803b01:	6a 00                	push   $0x0
  803b03:	50                   	push   %eax
  803b04:	6a 1a                	push   $0x1a
  803b06:	e8 53 fd ff ff       	call   80385e <syscall>
  803b0b:	83 c4 18             	add    $0x18,%esp
}
  803b0e:	90                   	nop
  803b0f:	c9                   	leave  
  803b10:	c3                   	ret    

00803b11 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803b11:	55                   	push   %ebp
  803b12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803b14:	8b 45 08             	mov    0x8(%ebp),%eax
  803b17:	6a 00                	push   $0x0
  803b19:	6a 00                	push   $0x0
  803b1b:	6a 00                	push   $0x0
  803b1d:	6a 00                	push   $0x0
  803b1f:	50                   	push   %eax
  803b20:	6a 1b                	push   $0x1b
  803b22:	e8 37 fd ff ff       	call   80385e <syscall>
  803b27:	83 c4 18             	add    $0x18,%esp
}
  803b2a:	c9                   	leave  
  803b2b:	c3                   	ret    

00803b2c <sys_getenvid>:

int32 sys_getenvid(void)
{
  803b2c:	55                   	push   %ebp
  803b2d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803b2f:	6a 00                	push   $0x0
  803b31:	6a 00                	push   $0x0
  803b33:	6a 00                	push   $0x0
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	6a 05                	push   $0x5
  803b3b:	e8 1e fd ff ff       	call   80385e <syscall>
  803b40:	83 c4 18             	add    $0x18,%esp
}
  803b43:	c9                   	leave  
  803b44:	c3                   	ret    

00803b45 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803b45:	55                   	push   %ebp
  803b46:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803b48:	6a 00                	push   $0x0
  803b4a:	6a 00                	push   $0x0
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 00                	push   $0x0
  803b52:	6a 06                	push   $0x6
  803b54:	e8 05 fd ff ff       	call   80385e <syscall>
  803b59:	83 c4 18             	add    $0x18,%esp
}
  803b5c:	c9                   	leave  
  803b5d:	c3                   	ret    

00803b5e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803b5e:	55                   	push   %ebp
  803b5f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803b61:	6a 00                	push   $0x0
  803b63:	6a 00                	push   $0x0
  803b65:	6a 00                	push   $0x0
  803b67:	6a 00                	push   $0x0
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 07                	push   $0x7
  803b6d:	e8 ec fc ff ff       	call   80385e <syscall>
  803b72:	83 c4 18             	add    $0x18,%esp
}
  803b75:	c9                   	leave  
  803b76:	c3                   	ret    

00803b77 <sys_exit_env>:


void sys_exit_env(void)
{
  803b77:	55                   	push   %ebp
  803b78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803b7a:	6a 00                	push   $0x0
  803b7c:	6a 00                	push   $0x0
  803b7e:	6a 00                	push   $0x0
  803b80:	6a 00                	push   $0x0
  803b82:	6a 00                	push   $0x0
  803b84:	6a 1c                	push   $0x1c
  803b86:	e8 d3 fc ff ff       	call   80385e <syscall>
  803b8b:	83 c4 18             	add    $0x18,%esp
}
  803b8e:	90                   	nop
  803b8f:	c9                   	leave  
  803b90:	c3                   	ret    

00803b91 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803b91:	55                   	push   %ebp
  803b92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803b94:	6a 00                	push   $0x0
  803b96:	6a 00                	push   $0x0
  803b98:	ff 75 10             	pushl  0x10(%ebp)
  803b9b:	ff 75 0c             	pushl  0xc(%ebp)
  803b9e:	ff 75 08             	pushl  0x8(%ebp)
  803ba1:	6a 13                	push   $0x13
  803ba3:	e8 b6 fc ff ff       	call   80385e <syscall>
  803ba8:	83 c4 18             	add    $0x18,%esp
	return ;
  803bab:	90                   	nop
}
  803bac:	c9                   	leave  
  803bad:	c3                   	ret    

00803bae <sys_rcr2>:
uint32 sys_rcr2()
{
  803bae:	55                   	push   %ebp
  803baf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803bb1:	6a 00                	push   $0x0
  803bb3:	6a 00                	push   $0x0
  803bb5:	6a 00                	push   $0x0
  803bb7:	6a 00                	push   $0x0
  803bb9:	6a 00                	push   $0x0
  803bbb:	6a 1e                	push   $0x1e
  803bbd:	e8 9c fc ff ff       	call   80385e <syscall>
  803bc2:	83 c4 18             	add    $0x18,%esp
}
  803bc5:	c9                   	leave  
  803bc6:	c3                   	ret    

00803bc7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803bc7:	55                   	push   %ebp
  803bc8:	89 e5                	mov    %esp,%ebp
  803bca:	83 ec 04             	sub    $0x4,%esp
  803bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803bd3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803bd7:	6a 00                	push   $0x0
  803bd9:	6a 00                	push   $0x0
  803bdb:	6a 00                	push   $0x0
  803bdd:	6a 00                	push   $0x0
  803bdf:	50                   	push   %eax
  803be0:	6a 1f                	push   $0x1f
  803be2:	e8 77 fc ff ff       	call   80385e <syscall>
  803be7:	83 c4 18             	add    $0x18,%esp
	return ;
  803bea:	90                   	nop
}
  803beb:	c9                   	leave  
  803bec:	c3                   	ret    

00803bed <rsttst>:
void rsttst()
{
  803bed:	55                   	push   %ebp
  803bee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803bf0:	6a 00                	push   $0x0
  803bf2:	6a 00                	push   $0x0
  803bf4:	6a 00                	push   $0x0
  803bf6:	6a 00                	push   $0x0
  803bf8:	6a 00                	push   $0x0
  803bfa:	6a 21                	push   $0x21
  803bfc:	e8 5d fc ff ff       	call   80385e <syscall>
  803c01:	83 c4 18             	add    $0x18,%esp
	return ;
  803c04:	90                   	nop
}
  803c05:	c9                   	leave  
  803c06:	c3                   	ret    

00803c07 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803c07:	55                   	push   %ebp
  803c08:	89 e5                	mov    %esp,%ebp
  803c0a:	83 ec 04             	sub    $0x4,%esp
  803c0d:	8b 45 14             	mov    0x14(%ebp),%eax
  803c10:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803c13:	8b 55 18             	mov    0x18(%ebp),%edx
  803c16:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803c1a:	52                   	push   %edx
  803c1b:	50                   	push   %eax
  803c1c:	ff 75 10             	pushl  0x10(%ebp)
  803c1f:	ff 75 0c             	pushl  0xc(%ebp)
  803c22:	ff 75 08             	pushl  0x8(%ebp)
  803c25:	6a 20                	push   $0x20
  803c27:	e8 32 fc ff ff       	call   80385e <syscall>
  803c2c:	83 c4 18             	add    $0x18,%esp
	return ;
  803c2f:	90                   	nop
}
  803c30:	c9                   	leave  
  803c31:	c3                   	ret    

00803c32 <chktst>:
void chktst(uint32 n)
{
  803c32:	55                   	push   %ebp
  803c33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803c35:	6a 00                	push   $0x0
  803c37:	6a 00                	push   $0x0
  803c39:	6a 00                	push   $0x0
  803c3b:	6a 00                	push   $0x0
  803c3d:	ff 75 08             	pushl  0x8(%ebp)
  803c40:	6a 22                	push   $0x22
  803c42:	e8 17 fc ff ff       	call   80385e <syscall>
  803c47:	83 c4 18             	add    $0x18,%esp
	return ;
  803c4a:	90                   	nop
}
  803c4b:	c9                   	leave  
  803c4c:	c3                   	ret    

00803c4d <inctst>:

void inctst()
{
  803c4d:	55                   	push   %ebp
  803c4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803c50:	6a 00                	push   $0x0
  803c52:	6a 00                	push   $0x0
  803c54:	6a 00                	push   $0x0
  803c56:	6a 00                	push   $0x0
  803c58:	6a 00                	push   $0x0
  803c5a:	6a 23                	push   $0x23
  803c5c:	e8 fd fb ff ff       	call   80385e <syscall>
  803c61:	83 c4 18             	add    $0x18,%esp
	return ;
  803c64:	90                   	nop
}
  803c65:	c9                   	leave  
  803c66:	c3                   	ret    

00803c67 <gettst>:
uint32 gettst()
{
  803c67:	55                   	push   %ebp
  803c68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803c6a:	6a 00                	push   $0x0
  803c6c:	6a 00                	push   $0x0
  803c6e:	6a 00                	push   $0x0
  803c70:	6a 00                	push   $0x0
  803c72:	6a 00                	push   $0x0
  803c74:	6a 24                	push   $0x24
  803c76:	e8 e3 fb ff ff       	call   80385e <syscall>
  803c7b:	83 c4 18             	add    $0x18,%esp
}
  803c7e:	c9                   	leave  
  803c7f:	c3                   	ret    

00803c80 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803c80:	55                   	push   %ebp
  803c81:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803c83:	6a 00                	push   $0x0
  803c85:	6a 00                	push   $0x0
  803c87:	6a 00                	push   $0x0
  803c89:	6a 00                	push   $0x0
  803c8b:	6a 00                	push   $0x0
  803c8d:	6a 25                	push   $0x25
  803c8f:	e8 ca fb ff ff       	call   80385e <syscall>
  803c94:	83 c4 18             	add    $0x18,%esp
  803c97:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  803c9c:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  803ca1:	c9                   	leave  
  803ca2:	c3                   	ret    

00803ca3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803ca3:	55                   	push   %ebp
  803ca4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  803ca9:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803cae:	6a 00                	push   $0x0
  803cb0:	6a 00                	push   $0x0
  803cb2:	6a 00                	push   $0x0
  803cb4:	6a 00                	push   $0x0
  803cb6:	ff 75 08             	pushl  0x8(%ebp)
  803cb9:	6a 26                	push   $0x26
  803cbb:	e8 9e fb ff ff       	call   80385e <syscall>
  803cc0:	83 c4 18             	add    $0x18,%esp
	return ;
  803cc3:	90                   	nop
}
  803cc4:	c9                   	leave  
  803cc5:	c3                   	ret    

00803cc6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803cc6:	55                   	push   %ebp
  803cc7:	89 e5                	mov    %esp,%ebp
  803cc9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803cca:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803ccd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803cd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  803cd6:	6a 00                	push   $0x0
  803cd8:	53                   	push   %ebx
  803cd9:	51                   	push   %ecx
  803cda:	52                   	push   %edx
  803cdb:	50                   	push   %eax
  803cdc:	6a 27                	push   $0x27
  803cde:	e8 7b fb ff ff       	call   80385e <syscall>
  803ce3:	83 c4 18             	add    $0x18,%esp
}
  803ce6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803ce9:	c9                   	leave  
  803cea:	c3                   	ret    

00803ceb <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803ceb:	55                   	push   %ebp
  803cec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803cee:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  803cf4:	6a 00                	push   $0x0
  803cf6:	6a 00                	push   $0x0
  803cf8:	6a 00                	push   $0x0
  803cfa:	52                   	push   %edx
  803cfb:	50                   	push   %eax
  803cfc:	6a 28                	push   $0x28
  803cfe:	e8 5b fb ff ff       	call   80385e <syscall>
  803d03:	83 c4 18             	add    $0x18,%esp
}
  803d06:	c9                   	leave  
  803d07:	c3                   	ret    

00803d08 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803d08:	55                   	push   %ebp
  803d09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803d0b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803d0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d11:	8b 45 08             	mov    0x8(%ebp),%eax
  803d14:	6a 00                	push   $0x0
  803d16:	51                   	push   %ecx
  803d17:	ff 75 10             	pushl  0x10(%ebp)
  803d1a:	52                   	push   %edx
  803d1b:	50                   	push   %eax
  803d1c:	6a 29                	push   $0x29
  803d1e:	e8 3b fb ff ff       	call   80385e <syscall>
  803d23:	83 c4 18             	add    $0x18,%esp
}
  803d26:	c9                   	leave  
  803d27:	c3                   	ret    

00803d28 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803d28:	55                   	push   %ebp
  803d29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803d2b:	6a 00                	push   $0x0
  803d2d:	6a 00                	push   $0x0
  803d2f:	ff 75 10             	pushl  0x10(%ebp)
  803d32:	ff 75 0c             	pushl  0xc(%ebp)
  803d35:	ff 75 08             	pushl  0x8(%ebp)
  803d38:	6a 12                	push   $0x12
  803d3a:	e8 1f fb ff ff       	call   80385e <syscall>
  803d3f:	83 c4 18             	add    $0x18,%esp
	return ;
  803d42:	90                   	nop
}
  803d43:	c9                   	leave  
  803d44:	c3                   	ret    

00803d45 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803d45:	55                   	push   %ebp
  803d46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803d48:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  803d4e:	6a 00                	push   $0x0
  803d50:	6a 00                	push   $0x0
  803d52:	6a 00                	push   $0x0
  803d54:	52                   	push   %edx
  803d55:	50                   	push   %eax
  803d56:	6a 2a                	push   $0x2a
  803d58:	e8 01 fb ff ff       	call   80385e <syscall>
  803d5d:	83 c4 18             	add    $0x18,%esp
	return;
  803d60:	90                   	nop
}
  803d61:	c9                   	leave  
  803d62:	c3                   	ret    

00803d63 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803d63:	55                   	push   %ebp
  803d64:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803d66:	6a 00                	push   $0x0
  803d68:	6a 00                	push   $0x0
  803d6a:	6a 00                	push   $0x0
  803d6c:	6a 00                	push   $0x0
  803d6e:	6a 00                	push   $0x0
  803d70:	6a 2b                	push   $0x2b
  803d72:	e8 e7 fa ff ff       	call   80385e <syscall>
  803d77:	83 c4 18             	add    $0x18,%esp
}
  803d7a:	c9                   	leave  
  803d7b:	c3                   	ret    

00803d7c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803d7c:	55                   	push   %ebp
  803d7d:	89 e5                	mov    %esp,%ebp
  803d7f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803d82:	83 ec 04             	sub    $0x4,%esp
  803d85:	68 48 61 80 00       	push   $0x806148
  803d8a:	68 0a 01 00 00       	push   $0x10a
  803d8f:	68 58 61 80 00       	push   $0x806158
  803d94:	e8 88 e0 ff ff       	call   801e21 <_panic>

00803d99 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803d99:	55                   	push   %ebp
  803d9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803d9c:	6a 00                	push   $0x0
  803d9e:	6a 00                	push   $0x0
  803da0:	6a 00                	push   $0x0
  803da2:	ff 75 0c             	pushl  0xc(%ebp)
  803da5:	ff 75 08             	pushl  0x8(%ebp)
  803da8:	6a 33                	push   $0x33
  803daa:	e8 af fa ff ff       	call   80385e <syscall>
  803daf:	83 c4 18             	add    $0x18,%esp
	return;
  803db2:	90                   	nop
}
  803db3:	c9                   	leave  
  803db4:	c3                   	ret    

00803db5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803db5:	55                   	push   %ebp
  803db6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803db8:	6a 00                	push   $0x0
  803dba:	6a 00                	push   $0x0
  803dbc:	6a 00                	push   $0x0
  803dbe:	ff 75 0c             	pushl  0xc(%ebp)
  803dc1:	ff 75 08             	pushl  0x8(%ebp)
  803dc4:	6a 34                	push   $0x34
  803dc6:	e8 93 fa ff ff       	call   80385e <syscall>
  803dcb:	83 c4 18             	add    $0x18,%esp
	return ;
  803dce:	90                   	nop
}
  803dcf:	c9                   	leave  
  803dd0:	c3                   	ret    

00803dd1 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803dd1:	55                   	push   %ebp
  803dd2:	89 e5                	mov    %esp,%ebp
  803dd4:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803dd7:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803dde:	eb 36                	jmp    803e16 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803de0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803de3:	c1 e0 04             	shl    $0x4,%eax
  803de6:	05 60 72 94 00       	add    $0x947260,%eax
  803deb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803df1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803df4:	c1 e0 04             	shl    $0x4,%eax
  803df7:	05 64 72 94 00       	add    $0x947264,%eax
  803dfc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803e02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e05:	c1 e0 04             	shl    $0x4,%eax
  803e08:	05 6c 72 94 00       	add    $0x94726c,%eax
  803e0d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e13:	ff 45 fc             	incl   -0x4(%ebp)
  803e16:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803e1a:	7e c4                	jle    803de0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803e1c:	90                   	nop
  803e1d:	c9                   	leave  
  803e1e:	c3                   	ret    

00803e1f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803e1f:	55                   	push   %ebp
  803e20:	89 e5                	mov    %esp,%ebp
  803e22:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e25:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803e2c:	eb 24                	jmp    803e52 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803e2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e31:	c1 e0 04             	shl    $0x4,%eax
  803e34:	05 6c 72 94 00       	add    $0x94726c,%eax
  803e39:	8b 00                	mov    (%eax),%eax
  803e3b:	83 ec 04             	sub    $0x4,%esp
  803e3e:	50                   	push   %eax
  803e3f:	ff 75 f4             	pushl  -0xc(%ebp)
  803e42:	68 68 61 80 00       	push   $0x806168
  803e47:	e8 a3 e2 ff ff       	call   8020ef <cprintf>
  803e4c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e4f:	ff 45 f4             	incl   -0xc(%ebp)
  803e52:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803e56:	7e d6                	jle    803e2e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803e58:	90                   	nop
  803e59:	c9                   	leave  
  803e5a:	c3                   	ret    

00803e5b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803e5b:	55                   	push   %ebp
  803e5c:	89 e5                	mov    %esp,%ebp
  803e5e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803e61:	8b 45 08             	mov    0x8(%ebp),%eax
  803e64:	83 e8 0a             	sub    $0xa,%eax
  803e67:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803e6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e6d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803e70:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803e73:	8a 00                	mov    (%eax),%al
  803e75:	0f b6 c0             	movzbl %al,%eax
  803e78:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803e7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e7e:	ba 01 00 00 00       	mov    $0x1,%edx
  803e83:	88 c1                	mov    %al,%cl
  803e85:	d3 e2                	shl    %cl,%edx
  803e87:	89 d0                	mov    %edx,%eax

}
  803e89:	c9                   	leave  
  803e8a:	c3                   	ret    

00803e8b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803e8b:	55                   	push   %ebp
  803e8c:	89 e5                	mov    %esp,%ebp
  803e8e:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803e91:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803e95:	75 0a                	jne    803ea1 <alloc_block+0x16>
  803e97:	b8 00 00 00 00       	mov    $0x0,%eax
  803e9c:	e9 9e 04 00 00       	jmp    80433f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  803ea4:	83 c0 0a             	add    $0xa,%eax
  803ea7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803eaa:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803eb1:	eb 1e                	jmp    803ed1 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803eb6:	ba 01 00 00 00       	mov    $0x1,%edx
  803ebb:	88 c1                	mov    %al,%cl
  803ebd:	d3 e2                	shl    %cl,%edx
  803ebf:	89 d0                	mov    %edx,%eax
  803ec1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ec4:	72 08                	jb     803ece <alloc_block+0x43>
			level=i;
  803ec6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ec9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803ecc:	eb 09                	jmp    803ed7 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ece:	ff 45 f0             	incl   -0x10(%ebp)
  803ed1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803ed5:	7e dc                	jle    803eb3 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803ed7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803ede:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ee1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803ee4:	eb 23                	jmp    803f09 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803ee6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ee9:	c1 e0 04             	shl    $0x4,%eax
  803eec:	05 6c 72 94 00       	add    $0x94726c,%eax
  803ef1:	8b 00                	mov    (%eax),%eax
  803ef3:	85 c0                	test   %eax,%eax
  803ef5:	74 0f                	je     803f06 <alloc_block+0x7b>
			found = 1;
  803ef7:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803efe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f01:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803f04:	eb 09                	jmp    803f0f <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803f06:	ff 45 e4             	incl   -0x1c(%ebp)
  803f09:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803f0d:	7e d7                	jle    803ee6 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803f0f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803f13:	0f 85 4e 03 00 00    	jne    804267 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803f19:	e8 46 f2 ff ff       	call   803164 <create_buddy_space>
  803f1e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803f21:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803f25:	75 0a                	jne    803f31 <alloc_block+0xa6>
  803f27:	b8 00 00 00 00       	mov    $0x0,%eax
  803f2c:	e9 0e 04 00 00       	jmp    80433f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803f31:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f34:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803f37:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f3a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803f3d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803f40:	05 00 08 00 00       	add    $0x800,%eax
  803f45:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803f48:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803f4b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803f4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f51:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803f55:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f58:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803f5b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f5e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803f62:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f65:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803f68:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803f6c:	75 14                	jne    803f82 <alloc_block+0xf7>
  803f6e:	83 ec 04             	sub    $0x4,%esp
  803f71:	68 78 61 80 00       	push   $0x806178
  803f76:	6a 5a                	push   $0x5a
  803f78:	68 9b 61 80 00       	push   $0x80619b
  803f7d:	e8 9f de ff ff       	call   801e21 <_panic>
  803f82:	8b 15 10 73 94 00    	mov    0x947310,%edx
  803f88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f8b:	89 50 02             	mov    %edx,0x2(%eax)
  803f8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f91:	8b 40 02             	mov    0x2(%eax),%eax
  803f94:	85 c0                	test   %eax,%eax
  803f96:	74 0d                	je     803fa5 <alloc_block+0x11a>
  803f98:	a1 10 73 94 00       	mov    0x947310,%eax
  803f9d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803fa0:	89 50 06             	mov    %edx,0x6(%eax)
  803fa3:	eb 08                	jmp    803fad <alloc_block+0x122>
  803fa5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fa8:	a3 14 73 94 00       	mov    %eax,0x947314
  803fad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fb0:	a3 10 73 94 00       	mov    %eax,0x947310
  803fb5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fb8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fbf:	a1 1c 73 94 00       	mov    0x94731c,%eax
  803fc4:	40                   	inc    %eax
  803fc5:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803fca:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803fce:	75 14                	jne    803fe4 <alloc_block+0x159>
  803fd0:	83 ec 04             	sub    $0x4,%esp
  803fd3:	68 78 61 80 00       	push   $0x806178
  803fd8:	6a 5b                	push   $0x5b
  803fda:	68 9b 61 80 00       	push   $0x80619b
  803fdf:	e8 3d de ff ff       	call   801e21 <_panic>
  803fe4:	8b 15 10 73 94 00    	mov    0x947310,%edx
  803fea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fed:	89 50 02             	mov    %edx,0x2(%eax)
  803ff0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ff3:	8b 40 02             	mov    0x2(%eax),%eax
  803ff6:	85 c0                	test   %eax,%eax
  803ff8:	74 0d                	je     804007 <alloc_block+0x17c>
  803ffa:	a1 10 73 94 00       	mov    0x947310,%eax
  803fff:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804002:	89 50 06             	mov    %edx,0x6(%eax)
  804005:	eb 08                	jmp    80400f <alloc_block+0x184>
  804007:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80400a:	a3 14 73 94 00       	mov    %eax,0x947314
  80400f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804012:	a3 10 73 94 00       	mov    %eax,0x947310
  804017:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80401a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804021:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804026:	40                   	inc    %eax
  804027:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  80402c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  804033:	e9 2f 02 00 00       	jmp    804267 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804038:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80403b:	c1 e0 04             	shl    $0x4,%eax
  80403e:	05 60 72 94 00       	add    $0x947260,%eax
  804043:	8b 00                	mov    (%eax),%eax
  804045:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804048:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80404c:	75 14                	jne    804062 <alloc_block+0x1d7>
  80404e:	83 ec 04             	sub    $0x4,%esp
  804051:	68 b3 61 80 00       	push   $0x8061b3
  804056:	6a 62                	push   $0x62
  804058:	68 9b 61 80 00       	push   $0x80619b
  80405d:	e8 bf dd ff ff       	call   801e21 <_panic>
  804062:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804065:	8b 40 02             	mov    0x2(%eax),%eax
  804068:	85 c0                	test   %eax,%eax
  80406a:	74 11                	je     80407d <alloc_block+0x1f2>
  80406c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80406f:	8b 40 02             	mov    0x2(%eax),%eax
  804072:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804075:	8b 52 06             	mov    0x6(%edx),%edx
  804078:	89 50 06             	mov    %edx,0x6(%eax)
  80407b:	eb 14                	jmp    804091 <alloc_block+0x206>
  80407d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804080:	8b 40 06             	mov    0x6(%eax),%eax
  804083:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804086:	c1 e2 04             	shl    $0x4,%edx
  804089:	81 c2 64 72 94 00    	add    $0x947264,%edx
  80408f:	89 02                	mov    %eax,(%edx)
  804091:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804094:	8b 40 06             	mov    0x6(%eax),%eax
  804097:	85 c0                	test   %eax,%eax
  804099:	74 11                	je     8040ac <alloc_block+0x221>
  80409b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80409e:	8b 40 06             	mov    0x6(%eax),%eax
  8040a1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8040a4:	8b 52 02             	mov    0x2(%edx),%edx
  8040a7:	89 50 02             	mov    %edx,0x2(%eax)
  8040aa:	eb 14                	jmp    8040c0 <alloc_block+0x235>
  8040ac:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040af:	8b 40 02             	mov    0x2(%eax),%eax
  8040b2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8040b5:	c1 e2 04             	shl    $0x4,%edx
  8040b8:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8040be:	89 02                	mov    %eax,(%edx)
  8040c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040c3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8040ca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040d7:	c1 e0 04             	shl    $0x4,%eax
  8040da:	05 6c 72 94 00       	add    $0x94726c,%eax
  8040df:	8b 00                	mov    (%eax),%eax
  8040e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8040e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040e7:	c1 e0 04             	shl    $0x4,%eax
  8040ea:	05 6c 72 94 00       	add    $0x94726c,%eax
  8040ef:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8040f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040f4:	48                   	dec    %eax
  8040f5:	ba 01 00 00 00       	mov    $0x1,%edx
  8040fa:	88 c1                	mov    %al,%cl
  8040fc:	d3 e2                	shl    %cl,%edx
  8040fe:	89 d0                	mov    %edx,%eax
  804100:	89 c2                	mov    %eax,%edx
  804102:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804105:	31 d0                	xor    %edx,%eax
  804107:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80410a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80410d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804110:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804113:	8d 50 ff             	lea    -0x1(%eax),%edx
  804116:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804119:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80411b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80411e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804122:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804125:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804129:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80412c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80412f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804132:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804134:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804138:	75 14                	jne    80414e <alloc_block+0x2c3>
  80413a:	83 ec 04             	sub    $0x4,%esp
  80413d:	68 78 61 80 00       	push   $0x806178
  804142:	6a 69                	push   $0x69
  804144:	68 9b 61 80 00       	push   $0x80619b
  804149:	e8 d3 dc ff ff       	call   801e21 <_panic>
  80414e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804151:	48                   	dec    %eax
  804152:	c1 e0 04             	shl    $0x4,%eax
  804155:	05 60 72 94 00       	add    $0x947260,%eax
  80415a:	8b 10                	mov    (%eax),%edx
  80415c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80415f:	89 50 02             	mov    %edx,0x2(%eax)
  804162:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804165:	8b 40 02             	mov    0x2(%eax),%eax
  804168:	85 c0                	test   %eax,%eax
  80416a:	74 16                	je     804182 <alloc_block+0x2f7>
  80416c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80416f:	48                   	dec    %eax
  804170:	c1 e0 04             	shl    $0x4,%eax
  804173:	05 60 72 94 00       	add    $0x947260,%eax
  804178:	8b 00                	mov    (%eax),%eax
  80417a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80417d:	89 50 06             	mov    %edx,0x6(%eax)
  804180:	eb 12                	jmp    804194 <alloc_block+0x309>
  804182:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804185:	48                   	dec    %eax
  804186:	c1 e0 04             	shl    $0x4,%eax
  804189:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80418f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804192:	89 02                	mov    %eax,(%edx)
  804194:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804197:	48                   	dec    %eax
  804198:	c1 e0 04             	shl    $0x4,%eax
  80419b:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8041a1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041a4:	89 02                	mov    %eax,(%edx)
  8041a6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041a9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041b3:	48                   	dec    %eax
  8041b4:	89 c2                	mov    %eax,%edx
  8041b6:	c1 e2 04             	shl    $0x4,%edx
  8041b9:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8041bf:	8b 12                	mov    (%edx),%edx
  8041c1:	42                   	inc    %edx
  8041c2:	c1 e0 04             	shl    $0x4,%eax
  8041c5:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041ca:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8041cc:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8041d0:	75 14                	jne    8041e6 <alloc_block+0x35b>
  8041d2:	83 ec 04             	sub    $0x4,%esp
  8041d5:	68 78 61 80 00       	push   $0x806178
  8041da:	6a 6a                	push   $0x6a
  8041dc:	68 9b 61 80 00       	push   $0x80619b
  8041e1:	e8 3b dc ff ff       	call   801e21 <_panic>
  8041e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041e9:	48                   	dec    %eax
  8041ea:	c1 e0 04             	shl    $0x4,%eax
  8041ed:	05 60 72 94 00       	add    $0x947260,%eax
  8041f2:	8b 10                	mov    (%eax),%edx
  8041f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041f7:	89 50 02             	mov    %edx,0x2(%eax)
  8041fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041fd:	8b 40 02             	mov    0x2(%eax),%eax
  804200:	85 c0                	test   %eax,%eax
  804202:	74 16                	je     80421a <alloc_block+0x38f>
  804204:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804207:	48                   	dec    %eax
  804208:	c1 e0 04             	shl    $0x4,%eax
  80420b:	05 60 72 94 00       	add    $0x947260,%eax
  804210:	8b 00                	mov    (%eax),%eax
  804212:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804215:	89 50 06             	mov    %edx,0x6(%eax)
  804218:	eb 12                	jmp    80422c <alloc_block+0x3a1>
  80421a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80421d:	48                   	dec    %eax
  80421e:	c1 e0 04             	shl    $0x4,%eax
  804221:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804227:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80422a:	89 02                	mov    %eax,(%edx)
  80422c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80422f:	48                   	dec    %eax
  804230:	c1 e0 04             	shl    $0x4,%eax
  804233:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804239:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80423c:	89 02                	mov    %eax,(%edx)
  80423e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804241:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804248:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80424b:	48                   	dec    %eax
  80424c:	89 c2                	mov    %eax,%edx
  80424e:	c1 e2 04             	shl    $0x4,%edx
  804251:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804257:	8b 12                	mov    (%edx),%edx
  804259:	42                   	inc    %edx
  80425a:	c1 e0 04             	shl    $0x4,%eax
  80425d:	05 6c 72 94 00       	add    $0x94726c,%eax
  804262:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804264:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804267:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80426a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80426d:	0f 87 c5 fd ff ff    	ja     804038 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804273:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804276:	c1 e0 04             	shl    $0x4,%eax
  804279:	05 60 72 94 00       	add    $0x947260,%eax
  80427e:	8b 00                	mov    (%eax),%eax
  804280:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804283:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804287:	75 14                	jne    80429d <alloc_block+0x412>
  804289:	83 ec 04             	sub    $0x4,%esp
  80428c:	68 b3 61 80 00       	push   $0x8061b3
  804291:	6a 6e                	push   $0x6e
  804293:	68 9b 61 80 00       	push   $0x80619b
  804298:	e8 84 db ff ff       	call   801e21 <_panic>
  80429d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042a0:	8b 40 02             	mov    0x2(%eax),%eax
  8042a3:	85 c0                	test   %eax,%eax
  8042a5:	74 11                	je     8042b8 <alloc_block+0x42d>
  8042a7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042aa:	8b 40 02             	mov    0x2(%eax),%eax
  8042ad:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8042b0:	8b 52 06             	mov    0x6(%edx),%edx
  8042b3:	89 50 06             	mov    %edx,0x6(%eax)
  8042b6:	eb 14                	jmp    8042cc <alloc_block+0x441>
  8042b8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042bb:	8b 40 06             	mov    0x6(%eax),%eax
  8042be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8042c1:	c1 e2 04             	shl    $0x4,%edx
  8042c4:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8042ca:	89 02                	mov    %eax,(%edx)
  8042cc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042cf:	8b 40 06             	mov    0x6(%eax),%eax
  8042d2:	85 c0                	test   %eax,%eax
  8042d4:	74 11                	je     8042e7 <alloc_block+0x45c>
  8042d6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042d9:	8b 40 06             	mov    0x6(%eax),%eax
  8042dc:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8042df:	8b 52 02             	mov    0x2(%edx),%edx
  8042e2:	89 50 02             	mov    %edx,0x2(%eax)
  8042e5:	eb 14                	jmp    8042fb <alloc_block+0x470>
  8042e7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042ea:	8b 40 02             	mov    0x2(%eax),%eax
  8042ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8042f0:	c1 e2 04             	shl    $0x4,%edx
  8042f3:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8042f9:	89 02                	mov    %eax,(%edx)
  8042fb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042fe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804305:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804308:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80430f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804312:	c1 e0 04             	shl    $0x4,%eax
  804315:	05 6c 72 94 00       	add    $0x94726c,%eax
  80431a:	8b 00                	mov    (%eax),%eax
  80431c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80431f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804322:	c1 e0 04             	shl    $0x4,%eax
  804325:	05 6c 72 94 00       	add    $0x94726c,%eax
  80432a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80432c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80432f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804333:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804336:	83 c0 0a             	add    $0xa,%eax
  804339:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80433c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80433f:	c9                   	leave  
  804340:	c3                   	ret    

00804341 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804341:	55                   	push   %ebp
  804342:	89 e5                	mov    %esp,%ebp
  804344:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804347:	8b 45 08             	mov    0x8(%ebp),%eax
  80434a:	83 e8 0a             	sub    $0xa,%eax
  80434d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804350:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804353:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804356:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804359:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80435d:	e9 1a 01 00 00       	jmp    80447c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804362:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804365:	83 c0 0a             	add    $0xa,%eax
  804368:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80436b:	ff 75 ec             	pushl  -0x14(%ebp)
  80436e:	e8 e8 fa ff ff       	call   803e5b <get_block_size>
  804373:	83 c4 04             	add    $0x4,%esp
  804376:	33 45 f4             	xor    -0xc(%ebp),%eax
  804379:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80437c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80437f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804382:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804385:	8a 40 01             	mov    0x1(%eax),%al
  804388:	3c 01                	cmp    $0x1,%al
  80438a:	0f 85 f9 00 00 00    	jne    804489 <free_block+0x148>
  804390:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804393:	8a 10                	mov    (%eax),%dl
  804395:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804398:	8a 00                	mov    (%eax),%al
  80439a:	38 c2                	cmp    %al,%dl
  80439c:	0f 85 e7 00 00 00    	jne    804489 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8043a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8043a8:	73 06                	jae    8043b0 <free_block+0x6f>
  8043aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8043b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8043b4:	75 17                	jne    8043cd <free_block+0x8c>
  8043b6:	83 ec 04             	sub    $0x4,%esp
  8043b9:	68 b3 61 80 00       	push   $0x8061b3
  8043be:	68 83 00 00 00       	push   $0x83
  8043c3:	68 9b 61 80 00       	push   $0x80619b
  8043c8:	e8 54 da ff ff       	call   801e21 <_panic>
  8043cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043d0:	8b 40 02             	mov    0x2(%eax),%eax
  8043d3:	85 c0                	test   %eax,%eax
  8043d5:	74 11                	je     8043e8 <free_block+0xa7>
  8043d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043da:	8b 40 02             	mov    0x2(%eax),%eax
  8043dd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8043e0:	8b 52 06             	mov    0x6(%edx),%edx
  8043e3:	89 50 06             	mov    %edx,0x6(%eax)
  8043e6:	eb 19                	jmp    804401 <free_block+0xc0>
  8043e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043eb:	8a 00                	mov    (%eax),%al
  8043ed:	0f b6 d0             	movzbl %al,%edx
  8043f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043f3:	8b 40 06             	mov    0x6(%eax),%eax
  8043f6:	c1 e2 04             	shl    $0x4,%edx
  8043f9:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8043ff:	89 02                	mov    %eax,(%edx)
  804401:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804404:	8b 40 06             	mov    0x6(%eax),%eax
  804407:	85 c0                	test   %eax,%eax
  804409:	74 11                	je     80441c <free_block+0xdb>
  80440b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80440e:	8b 40 06             	mov    0x6(%eax),%eax
  804411:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804414:	8b 52 02             	mov    0x2(%edx),%edx
  804417:	89 50 02             	mov    %edx,0x2(%eax)
  80441a:	eb 19                	jmp    804435 <free_block+0xf4>
  80441c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80441f:	8a 00                	mov    (%eax),%al
  804421:	0f b6 d0             	movzbl %al,%edx
  804424:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804427:	8b 40 02             	mov    0x2(%eax),%eax
  80442a:	c1 e2 04             	shl    $0x4,%edx
  80442d:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804433:	89 02                	mov    %eax,(%edx)
  804435:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804438:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80443f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804442:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804449:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80444c:	8a 00                	mov    (%eax),%al
  80444e:	0f b6 c0             	movzbl %al,%eax
  804451:	89 c2                	mov    %eax,%edx
  804453:	c1 e2 04             	shl    $0x4,%edx
  804456:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80445c:	8b 12                	mov    (%edx),%edx
  80445e:	4a                   	dec    %edx
  80445f:	c1 e0 04             	shl    $0x4,%eax
  804462:	05 6c 72 94 00       	add    $0x94726c,%eax
  804467:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804469:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80446c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80446f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804472:	8a 00                	mov    (%eax),%al
  804474:	8d 50 01             	lea    0x1(%eax),%edx
  804477:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80447a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80447c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80447f:	8a 00                	mov    (%eax),%al
  804481:	3c 0b                	cmp    $0xb,%al
  804483:	0f 86 d9 fe ff ff    	jbe    804362 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804489:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80448c:	8a 00                	mov    (%eax),%al
  80448e:	3c 0b                	cmp    $0xb,%al
  804490:	76 1c                	jbe    8044ae <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804492:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804495:	83 c0 0a             	add    $0xa,%eax
  804498:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80449b:	83 ec 0c             	sub    $0xc,%esp
  80449e:	ff 75 e0             	pushl  -0x20(%ebp)
  8044a1:	e8 08 ed ff ff       	call   8031ae <delete_buddy_space>
  8044a6:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8044a9:	e9 af 00 00 00       	jmp    80455d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8044ae:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8044b2:	75 17                	jne    8044cb <free_block+0x18a>
  8044b4:	83 ec 04             	sub    $0x4,%esp
  8044b7:	68 78 61 80 00       	push   $0x806178
  8044bc:	68 8d 00 00 00       	push   $0x8d
  8044c1:	68 9b 61 80 00       	push   $0x80619b
  8044c6:	e8 56 d9 ff ff       	call   801e21 <_panic>
  8044cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044ce:	8a 00                	mov    (%eax),%al
  8044d0:	0f b6 c0             	movzbl %al,%eax
  8044d3:	c1 e0 04             	shl    $0x4,%eax
  8044d6:	05 60 72 94 00       	add    $0x947260,%eax
  8044db:	8b 10                	mov    (%eax),%edx
  8044dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044e0:	89 50 02             	mov    %edx,0x2(%eax)
  8044e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044e6:	8b 40 02             	mov    0x2(%eax),%eax
  8044e9:	85 c0                	test   %eax,%eax
  8044eb:	74 1a                	je     804507 <free_block+0x1c6>
  8044ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044f0:	8a 00                	mov    (%eax),%al
  8044f2:	0f b6 c0             	movzbl %al,%eax
  8044f5:	c1 e0 04             	shl    $0x4,%eax
  8044f8:	05 60 72 94 00       	add    $0x947260,%eax
  8044fd:	8b 00                	mov    (%eax),%eax
  8044ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804502:	89 50 06             	mov    %edx,0x6(%eax)
  804505:	eb 16                	jmp    80451d <free_block+0x1dc>
  804507:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80450a:	8a 00                	mov    (%eax),%al
  80450c:	0f b6 c0             	movzbl %al,%eax
  80450f:	c1 e0 04             	shl    $0x4,%eax
  804512:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804518:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80451b:	89 02                	mov    %eax,(%edx)
  80451d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804520:	8a 00                	mov    (%eax),%al
  804522:	0f b6 c0             	movzbl %al,%eax
  804525:	c1 e0 04             	shl    $0x4,%eax
  804528:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  80452e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804531:	89 02                	mov    %eax,(%edx)
  804533:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804536:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80453d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804540:	8a 00                	mov    (%eax),%al
  804542:	0f b6 c0             	movzbl %al,%eax
  804545:	89 c2                	mov    %eax,%edx
  804547:	c1 e2 04             	shl    $0x4,%edx
  80454a:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804550:	8b 12                	mov    (%edx),%edx
  804552:	42                   	inc    %edx
  804553:	c1 e0 04             	shl    $0x4,%eax
  804556:	05 6c 72 94 00       	add    $0x94726c,%eax
  80455b:	89 10                	mov    %edx,(%eax)
}
  80455d:	90                   	nop
  80455e:	c9                   	leave  
  80455f:	c3                   	ret    

00804560 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804560:	55                   	push   %ebp
  804561:	89 e5                	mov    %esp,%ebp
  804563:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  804566:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80456a:	75 13                	jne    80457f <realloc_block+0x1f>
  80456c:	83 ec 0c             	sub    $0xc,%esp
  80456f:	ff 75 0c             	pushl  0xc(%ebp)
  804572:	e8 14 f9 ff ff       	call   803e8b <alloc_block>
  804577:	83 c4 10             	add    $0x10,%esp
  80457a:	e9 a7 03 00 00       	jmp    804926 <realloc_block+0x3c6>
	if(newSize==0){
  80457f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804583:	75 18                	jne    80459d <realloc_block+0x3d>
		free_block(va);
  804585:	83 ec 0c             	sub    $0xc,%esp
  804588:	ff 75 08             	pushl  0x8(%ebp)
  80458b:	e8 b1 fd ff ff       	call   804341 <free_block>
  804590:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804593:	b8 00 00 00 00       	mov    $0x0,%eax
  804598:	e9 89 03 00 00       	jmp    804926 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80459d:	8b 45 08             	mov    0x8(%ebp),%eax
  8045a0:	83 e8 0a             	sub    $0xa,%eax
  8045a3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8045a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045a9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8045ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8045af:	83 c0 0a             	add    $0xa,%eax
  8045b2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8045b5:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8045bc:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8045c3:	eb 1e                	jmp    8045e3 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8045c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045c8:	ba 01 00 00 00       	mov    $0x1,%edx
  8045cd:	88 c1                	mov    %al,%cl
  8045cf:	d3 e2                	shl    %cl,%edx
  8045d1:	89 d0                	mov    %edx,%eax
  8045d3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8045d6:	72 08                	jb     8045e0 <realloc_block+0x80>
			needed_level=i;
  8045d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045db:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8045de:	eb 09                	jmp    8045e9 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8045e0:	ff 45 f0             	incl   -0x10(%ebp)
  8045e3:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8045e7:	7e dc                	jle    8045c5 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8045e9:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8045ed:	75 0a                	jne    8045f9 <realloc_block+0x99>
  8045ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8045f4:	e9 2d 03 00 00       	jmp    804926 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8045f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8045fc:	8a 00                	mov    (%eax),%al
  8045fe:	0f b6 c0             	movzbl %al,%eax
  804601:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804604:	0f 8c 0b 01 00 00    	jl     804715 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  80460a:	e9 ed 00 00 00       	jmp    8046fc <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  80460f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804612:	8a 00                	mov    (%eax),%al
  804614:	0f b6 c0             	movzbl %al,%eax
  804617:	48                   	dec    %eax
  804618:	ba 01 00 00 00       	mov    $0x1,%edx
  80461d:	88 c1                	mov    %al,%cl
  80461f:	d3 e2                	shl    %cl,%edx
  804621:	89 d0                	mov    %edx,%eax
  804623:	33 45 e4             	xor    -0x1c(%ebp),%eax
  804626:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  804629:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80462c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  80462f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804632:	8a 00                	mov    (%eax),%al
  804634:	8d 50 ff             	lea    -0x1(%eax),%edx
  804637:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80463a:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  80463c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80463f:	8a 10                	mov    (%eax),%dl
  804641:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804644:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  804646:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804649:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  80464d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804651:	75 17                	jne    80466a <realloc_block+0x10a>
  804653:	83 ec 04             	sub    $0x4,%esp
  804656:	68 78 61 80 00       	push   $0x806178
  80465b:	68 b4 00 00 00       	push   $0xb4
  804660:	68 9b 61 80 00       	push   $0x80619b
  804665:	e8 b7 d7 ff ff       	call   801e21 <_panic>
  80466a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80466d:	8a 00                	mov    (%eax),%al
  80466f:	0f b6 c0             	movzbl %al,%eax
  804672:	c1 e0 04             	shl    $0x4,%eax
  804675:	05 60 72 94 00       	add    $0x947260,%eax
  80467a:	8b 10                	mov    (%eax),%edx
  80467c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80467f:	89 50 02             	mov    %edx,0x2(%eax)
  804682:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804685:	8b 40 02             	mov    0x2(%eax),%eax
  804688:	85 c0                	test   %eax,%eax
  80468a:	74 1a                	je     8046a6 <realloc_block+0x146>
  80468c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80468f:	8a 00                	mov    (%eax),%al
  804691:	0f b6 c0             	movzbl %al,%eax
  804694:	c1 e0 04             	shl    $0x4,%eax
  804697:	05 60 72 94 00       	add    $0x947260,%eax
  80469c:	8b 00                	mov    (%eax),%eax
  80469e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8046a1:	89 50 06             	mov    %edx,0x6(%eax)
  8046a4:	eb 16                	jmp    8046bc <realloc_block+0x15c>
  8046a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8046a9:	8a 00                	mov    (%eax),%al
  8046ab:	0f b6 c0             	movzbl %al,%eax
  8046ae:	c1 e0 04             	shl    $0x4,%eax
  8046b1:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8046b7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8046ba:	89 02                	mov    %eax,(%edx)
  8046bc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8046bf:	8a 00                	mov    (%eax),%al
  8046c1:	0f b6 c0             	movzbl %al,%eax
  8046c4:	c1 e0 04             	shl    $0x4,%eax
  8046c7:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8046cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8046d0:	89 02                	mov    %eax,(%edx)
  8046d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8046d5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8046dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8046df:	8a 00                	mov    (%eax),%al
  8046e1:	0f b6 c0             	movzbl %al,%eax
  8046e4:	89 c2                	mov    %eax,%edx
  8046e6:	c1 e2 04             	shl    $0x4,%edx
  8046e9:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8046ef:	8b 12                	mov    (%edx),%edx
  8046f1:	42                   	inc    %edx
  8046f2:	c1 e0 04             	shl    $0x4,%eax
  8046f5:	05 6c 72 94 00       	add    $0x94726c,%eax
  8046fa:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8046fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8046ff:	8a 00                	mov    (%eax),%al
  804701:	0f b6 c0             	movzbl %al,%eax
  804704:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804707:	0f 8f 02 ff ff ff    	jg     80460f <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80470d:	8b 45 08             	mov    0x8(%ebp),%eax
  804710:	e9 11 02 00 00       	jmp    804926 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  804715:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804718:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  80471b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80471e:	8a 00                	mov    (%eax),%al
  804720:	0f b6 c0             	movzbl %al,%eax
  804723:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  804726:	eb 42                	jmp    80476a <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804728:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80472b:	ba 01 00 00 00       	mov    $0x1,%edx
  804730:	88 c1                	mov    %al,%cl
  804732:	d3 e2                	shl    %cl,%edx
  804734:	89 d0                	mov    %edx,%eax
  804736:	33 45 ec             	xor    -0x14(%ebp),%eax
  804739:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80473c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80473f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804742:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804745:	8a 40 01             	mov    0x1(%eax),%al
  804748:	3c 01                	cmp    $0x1,%al
  80474a:	75 26                	jne    804772 <realloc_block+0x212>
  80474c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80474f:	8a 00                	mov    (%eax),%al
  804751:	0f b6 c0             	movzbl %al,%eax
  804754:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  804757:	75 19                	jne    804772 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  804759:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80475c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80475f:	73 06                	jae    804767 <realloc_block+0x207>
  804761:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804764:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804767:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80476a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80476d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804770:	7c b6                	jl     804728 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804772:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804775:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804778:	0f 85 56 01 00 00    	jne    8048d4 <realloc_block+0x374>
		check_address=address;
  80477e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804781:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804784:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804787:	8a 00                	mov    (%eax),%al
  804789:	0f b6 c0             	movzbl %al,%eax
  80478c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80478f:	e9 e4 00 00 00       	jmp    804878 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804794:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804797:	ba 01 00 00 00       	mov    $0x1,%edx
  80479c:	88 c1                	mov    %al,%cl
  80479e:	d3 e2                	shl    %cl,%edx
  8047a0:	89 d0                	mov    %edx,%eax
  8047a2:	33 45 ec             	xor    -0x14(%ebp),%eax
  8047a5:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8047a8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8047ab:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8047ae:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8047b2:	75 17                	jne    8047cb <realloc_block+0x26b>
  8047b4:	83 ec 04             	sub    $0x4,%esp
  8047b7:	68 b3 61 80 00       	push   $0x8061b3
  8047bc:	68 ca 00 00 00       	push   $0xca
  8047c1:	68 9b 61 80 00       	push   $0x80619b
  8047c6:	e8 56 d6 ff ff       	call   801e21 <_panic>
  8047cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8047ce:	8b 40 02             	mov    0x2(%eax),%eax
  8047d1:	85 c0                	test   %eax,%eax
  8047d3:	74 11                	je     8047e6 <realloc_block+0x286>
  8047d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8047d8:	8b 40 02             	mov    0x2(%eax),%eax
  8047db:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8047de:	8b 52 06             	mov    0x6(%edx),%edx
  8047e1:	89 50 06             	mov    %edx,0x6(%eax)
  8047e4:	eb 19                	jmp    8047ff <realloc_block+0x29f>
  8047e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8047e9:	8a 00                	mov    (%eax),%al
  8047eb:	0f b6 d0             	movzbl %al,%edx
  8047ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8047f1:	8b 40 06             	mov    0x6(%eax),%eax
  8047f4:	c1 e2 04             	shl    $0x4,%edx
  8047f7:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8047fd:	89 02                	mov    %eax,(%edx)
  8047ff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804802:	8b 40 06             	mov    0x6(%eax),%eax
  804805:	85 c0                	test   %eax,%eax
  804807:	74 11                	je     80481a <realloc_block+0x2ba>
  804809:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80480c:	8b 40 06             	mov    0x6(%eax),%eax
  80480f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804812:	8b 52 02             	mov    0x2(%edx),%edx
  804815:	89 50 02             	mov    %edx,0x2(%eax)
  804818:	eb 19                	jmp    804833 <realloc_block+0x2d3>
  80481a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80481d:	8a 00                	mov    (%eax),%al
  80481f:	0f b6 d0             	movzbl %al,%edx
  804822:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804825:	8b 40 02             	mov    0x2(%eax),%eax
  804828:	c1 e2 04             	shl    $0x4,%edx
  80482b:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804831:	89 02                	mov    %eax,(%edx)
  804833:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804836:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80483d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804840:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804847:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80484a:	8a 00                	mov    (%eax),%al
  80484c:	0f b6 c0             	movzbl %al,%eax
  80484f:	89 c2                	mov    %eax,%edx
  804851:	c1 e2 04             	shl    $0x4,%edx
  804854:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80485a:	8b 12                	mov    (%edx),%edx
  80485c:	4a                   	dec    %edx
  80485d:	c1 e0 04             	shl    $0x4,%eax
  804860:	05 6c 72 94 00       	add    $0x94726c,%eax
  804865:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804867:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80486a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80486d:	73 06                	jae    804875 <realloc_block+0x315>
  80486f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804872:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804875:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804878:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80487b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80487e:	0f 8c 10 ff ff ff    	jl     804794 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804884:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804887:	83 c0 0a             	add    $0xa,%eax
  80488a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80488d:	8b 45 08             	mov    0x8(%ebp),%eax
  804890:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804893:	74 23                	je     8048b8 <realloc_block+0x358>
  804895:	83 ec 0c             	sub    $0xc,%esp
  804898:	ff 75 08             	pushl  0x8(%ebp)
  80489b:	e8 bb f5 ff ff       	call   803e5b <get_block_size>
  8048a0:	83 c4 10             	add    $0x10,%esp
  8048a3:	83 e8 0a             	sub    $0xa,%eax
  8048a6:	83 ec 04             	sub    $0x4,%esp
  8048a9:	50                   	push   %eax
  8048aa:	ff 75 08             	pushl  0x8(%ebp)
  8048ad:	ff 75 c0             	pushl  -0x40(%ebp)
  8048b0:	e8 1c e2 ff ff       	call   802ad1 <memmove>
  8048b5:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8048b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048bb:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8048be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048c1:	88 c2                	mov    %al,%dl
  8048c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8048c6:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8048c8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8048cb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8048cf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8048d2:	eb 52                	jmp    804926 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8048d4:	83 ec 0c             	sub    $0xc,%esp
  8048d7:	ff 75 0c             	pushl  0xc(%ebp)
  8048da:	e8 ac f5 ff ff       	call   803e8b <alloc_block>
  8048df:	83 c4 10             	add    $0x10,%esp
  8048e2:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8048e5:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8048e9:	74 36                	je     804921 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8048eb:	83 ec 0c             	sub    $0xc,%esp
  8048ee:	ff 75 08             	pushl  0x8(%ebp)
  8048f1:	e8 65 f5 ff ff       	call   803e5b <get_block_size>
  8048f6:	83 c4 10             	add    $0x10,%esp
  8048f9:	83 e8 0a             	sub    $0xa,%eax
  8048fc:	83 ec 04             	sub    $0x4,%esp
  8048ff:	50                   	push   %eax
  804900:	ff 75 08             	pushl  0x8(%ebp)
  804903:	ff 75 b8             	pushl  -0x48(%ebp)
  804906:	e8 4e e1 ff ff       	call   802a59 <memcpy>
  80490b:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80490e:	83 ec 0c             	sub    $0xc,%esp
  804911:	ff 75 08             	pushl  0x8(%ebp)
  804914:	e8 28 fa ff ff       	call   804341 <free_block>
  804919:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  80491c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80491f:	eb 05                	jmp    804926 <realloc_block+0x3c6>
	}
	return NULL;
  804921:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804926:	c9                   	leave  
  804927:	c3                   	ret    

00804928 <__udivdi3>:
  804928:	55                   	push   %ebp
  804929:	57                   	push   %edi
  80492a:	56                   	push   %esi
  80492b:	53                   	push   %ebx
  80492c:	83 ec 1c             	sub    $0x1c,%esp
  80492f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804933:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804937:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80493b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80493f:	89 ca                	mov    %ecx,%edx
  804941:	89 f8                	mov    %edi,%eax
  804943:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804947:	85 f6                	test   %esi,%esi
  804949:	75 2d                	jne    804978 <__udivdi3+0x50>
  80494b:	39 cf                	cmp    %ecx,%edi
  80494d:	77 65                	ja     8049b4 <__udivdi3+0x8c>
  80494f:	89 fd                	mov    %edi,%ebp
  804951:	85 ff                	test   %edi,%edi
  804953:	75 0b                	jne    804960 <__udivdi3+0x38>
  804955:	b8 01 00 00 00       	mov    $0x1,%eax
  80495a:	31 d2                	xor    %edx,%edx
  80495c:	f7 f7                	div    %edi
  80495e:	89 c5                	mov    %eax,%ebp
  804960:	31 d2                	xor    %edx,%edx
  804962:	89 c8                	mov    %ecx,%eax
  804964:	f7 f5                	div    %ebp
  804966:	89 c1                	mov    %eax,%ecx
  804968:	89 d8                	mov    %ebx,%eax
  80496a:	f7 f5                	div    %ebp
  80496c:	89 cf                	mov    %ecx,%edi
  80496e:	89 fa                	mov    %edi,%edx
  804970:	83 c4 1c             	add    $0x1c,%esp
  804973:	5b                   	pop    %ebx
  804974:	5e                   	pop    %esi
  804975:	5f                   	pop    %edi
  804976:	5d                   	pop    %ebp
  804977:	c3                   	ret    
  804978:	39 ce                	cmp    %ecx,%esi
  80497a:	77 28                	ja     8049a4 <__udivdi3+0x7c>
  80497c:	0f bd fe             	bsr    %esi,%edi
  80497f:	83 f7 1f             	xor    $0x1f,%edi
  804982:	75 40                	jne    8049c4 <__udivdi3+0x9c>
  804984:	39 ce                	cmp    %ecx,%esi
  804986:	72 0a                	jb     804992 <__udivdi3+0x6a>
  804988:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80498c:	0f 87 9e 00 00 00    	ja     804a30 <__udivdi3+0x108>
  804992:	b8 01 00 00 00       	mov    $0x1,%eax
  804997:	89 fa                	mov    %edi,%edx
  804999:	83 c4 1c             	add    $0x1c,%esp
  80499c:	5b                   	pop    %ebx
  80499d:	5e                   	pop    %esi
  80499e:	5f                   	pop    %edi
  80499f:	5d                   	pop    %ebp
  8049a0:	c3                   	ret    
  8049a1:	8d 76 00             	lea    0x0(%esi),%esi
  8049a4:	31 ff                	xor    %edi,%edi
  8049a6:	31 c0                	xor    %eax,%eax
  8049a8:	89 fa                	mov    %edi,%edx
  8049aa:	83 c4 1c             	add    $0x1c,%esp
  8049ad:	5b                   	pop    %ebx
  8049ae:	5e                   	pop    %esi
  8049af:	5f                   	pop    %edi
  8049b0:	5d                   	pop    %ebp
  8049b1:	c3                   	ret    
  8049b2:	66 90                	xchg   %ax,%ax
  8049b4:	89 d8                	mov    %ebx,%eax
  8049b6:	f7 f7                	div    %edi
  8049b8:	31 ff                	xor    %edi,%edi
  8049ba:	89 fa                	mov    %edi,%edx
  8049bc:	83 c4 1c             	add    $0x1c,%esp
  8049bf:	5b                   	pop    %ebx
  8049c0:	5e                   	pop    %esi
  8049c1:	5f                   	pop    %edi
  8049c2:	5d                   	pop    %ebp
  8049c3:	c3                   	ret    
  8049c4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8049c9:	89 eb                	mov    %ebp,%ebx
  8049cb:	29 fb                	sub    %edi,%ebx
  8049cd:	89 f9                	mov    %edi,%ecx
  8049cf:	d3 e6                	shl    %cl,%esi
  8049d1:	89 c5                	mov    %eax,%ebp
  8049d3:	88 d9                	mov    %bl,%cl
  8049d5:	d3 ed                	shr    %cl,%ebp
  8049d7:	89 e9                	mov    %ebp,%ecx
  8049d9:	09 f1                	or     %esi,%ecx
  8049db:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8049df:	89 f9                	mov    %edi,%ecx
  8049e1:	d3 e0                	shl    %cl,%eax
  8049e3:	89 c5                	mov    %eax,%ebp
  8049e5:	89 d6                	mov    %edx,%esi
  8049e7:	88 d9                	mov    %bl,%cl
  8049e9:	d3 ee                	shr    %cl,%esi
  8049eb:	89 f9                	mov    %edi,%ecx
  8049ed:	d3 e2                	shl    %cl,%edx
  8049ef:	8b 44 24 08          	mov    0x8(%esp),%eax
  8049f3:	88 d9                	mov    %bl,%cl
  8049f5:	d3 e8                	shr    %cl,%eax
  8049f7:	09 c2                	or     %eax,%edx
  8049f9:	89 d0                	mov    %edx,%eax
  8049fb:	89 f2                	mov    %esi,%edx
  8049fd:	f7 74 24 0c          	divl   0xc(%esp)
  804a01:	89 d6                	mov    %edx,%esi
  804a03:	89 c3                	mov    %eax,%ebx
  804a05:	f7 e5                	mul    %ebp
  804a07:	39 d6                	cmp    %edx,%esi
  804a09:	72 19                	jb     804a24 <__udivdi3+0xfc>
  804a0b:	74 0b                	je     804a18 <__udivdi3+0xf0>
  804a0d:	89 d8                	mov    %ebx,%eax
  804a0f:	31 ff                	xor    %edi,%edi
  804a11:	e9 58 ff ff ff       	jmp    80496e <__udivdi3+0x46>
  804a16:	66 90                	xchg   %ax,%ax
  804a18:	8b 54 24 08          	mov    0x8(%esp),%edx
  804a1c:	89 f9                	mov    %edi,%ecx
  804a1e:	d3 e2                	shl    %cl,%edx
  804a20:	39 c2                	cmp    %eax,%edx
  804a22:	73 e9                	jae    804a0d <__udivdi3+0xe5>
  804a24:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804a27:	31 ff                	xor    %edi,%edi
  804a29:	e9 40 ff ff ff       	jmp    80496e <__udivdi3+0x46>
  804a2e:	66 90                	xchg   %ax,%ax
  804a30:	31 c0                	xor    %eax,%eax
  804a32:	e9 37 ff ff ff       	jmp    80496e <__udivdi3+0x46>
  804a37:	90                   	nop

00804a38 <__umoddi3>:
  804a38:	55                   	push   %ebp
  804a39:	57                   	push   %edi
  804a3a:	56                   	push   %esi
  804a3b:	53                   	push   %ebx
  804a3c:	83 ec 1c             	sub    $0x1c,%esp
  804a3f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804a43:	8b 74 24 34          	mov    0x34(%esp),%esi
  804a47:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804a4b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804a4f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804a53:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804a57:	89 f3                	mov    %esi,%ebx
  804a59:	89 fa                	mov    %edi,%edx
  804a5b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804a5f:	89 34 24             	mov    %esi,(%esp)
  804a62:	85 c0                	test   %eax,%eax
  804a64:	75 1a                	jne    804a80 <__umoddi3+0x48>
  804a66:	39 f7                	cmp    %esi,%edi
  804a68:	0f 86 a2 00 00 00    	jbe    804b10 <__umoddi3+0xd8>
  804a6e:	89 c8                	mov    %ecx,%eax
  804a70:	89 f2                	mov    %esi,%edx
  804a72:	f7 f7                	div    %edi
  804a74:	89 d0                	mov    %edx,%eax
  804a76:	31 d2                	xor    %edx,%edx
  804a78:	83 c4 1c             	add    $0x1c,%esp
  804a7b:	5b                   	pop    %ebx
  804a7c:	5e                   	pop    %esi
  804a7d:	5f                   	pop    %edi
  804a7e:	5d                   	pop    %ebp
  804a7f:	c3                   	ret    
  804a80:	39 f0                	cmp    %esi,%eax
  804a82:	0f 87 ac 00 00 00    	ja     804b34 <__umoddi3+0xfc>
  804a88:	0f bd e8             	bsr    %eax,%ebp
  804a8b:	83 f5 1f             	xor    $0x1f,%ebp
  804a8e:	0f 84 ac 00 00 00    	je     804b40 <__umoddi3+0x108>
  804a94:	bf 20 00 00 00       	mov    $0x20,%edi
  804a99:	29 ef                	sub    %ebp,%edi
  804a9b:	89 fe                	mov    %edi,%esi
  804a9d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804aa1:	89 e9                	mov    %ebp,%ecx
  804aa3:	d3 e0                	shl    %cl,%eax
  804aa5:	89 d7                	mov    %edx,%edi
  804aa7:	89 f1                	mov    %esi,%ecx
  804aa9:	d3 ef                	shr    %cl,%edi
  804aab:	09 c7                	or     %eax,%edi
  804aad:	89 e9                	mov    %ebp,%ecx
  804aaf:	d3 e2                	shl    %cl,%edx
  804ab1:	89 14 24             	mov    %edx,(%esp)
  804ab4:	89 d8                	mov    %ebx,%eax
  804ab6:	d3 e0                	shl    %cl,%eax
  804ab8:	89 c2                	mov    %eax,%edx
  804aba:	8b 44 24 08          	mov    0x8(%esp),%eax
  804abe:	d3 e0                	shl    %cl,%eax
  804ac0:	89 44 24 04          	mov    %eax,0x4(%esp)
  804ac4:	8b 44 24 08          	mov    0x8(%esp),%eax
  804ac8:	89 f1                	mov    %esi,%ecx
  804aca:	d3 e8                	shr    %cl,%eax
  804acc:	09 d0                	or     %edx,%eax
  804ace:	d3 eb                	shr    %cl,%ebx
  804ad0:	89 da                	mov    %ebx,%edx
  804ad2:	f7 f7                	div    %edi
  804ad4:	89 d3                	mov    %edx,%ebx
  804ad6:	f7 24 24             	mull   (%esp)
  804ad9:	89 c6                	mov    %eax,%esi
  804adb:	89 d1                	mov    %edx,%ecx
  804add:	39 d3                	cmp    %edx,%ebx
  804adf:	0f 82 87 00 00 00    	jb     804b6c <__umoddi3+0x134>
  804ae5:	0f 84 91 00 00 00    	je     804b7c <__umoddi3+0x144>
  804aeb:	8b 54 24 04          	mov    0x4(%esp),%edx
  804aef:	29 f2                	sub    %esi,%edx
  804af1:	19 cb                	sbb    %ecx,%ebx
  804af3:	89 d8                	mov    %ebx,%eax
  804af5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804af9:	d3 e0                	shl    %cl,%eax
  804afb:	89 e9                	mov    %ebp,%ecx
  804afd:	d3 ea                	shr    %cl,%edx
  804aff:	09 d0                	or     %edx,%eax
  804b01:	89 e9                	mov    %ebp,%ecx
  804b03:	d3 eb                	shr    %cl,%ebx
  804b05:	89 da                	mov    %ebx,%edx
  804b07:	83 c4 1c             	add    $0x1c,%esp
  804b0a:	5b                   	pop    %ebx
  804b0b:	5e                   	pop    %esi
  804b0c:	5f                   	pop    %edi
  804b0d:	5d                   	pop    %ebp
  804b0e:	c3                   	ret    
  804b0f:	90                   	nop
  804b10:	89 fd                	mov    %edi,%ebp
  804b12:	85 ff                	test   %edi,%edi
  804b14:	75 0b                	jne    804b21 <__umoddi3+0xe9>
  804b16:	b8 01 00 00 00       	mov    $0x1,%eax
  804b1b:	31 d2                	xor    %edx,%edx
  804b1d:	f7 f7                	div    %edi
  804b1f:	89 c5                	mov    %eax,%ebp
  804b21:	89 f0                	mov    %esi,%eax
  804b23:	31 d2                	xor    %edx,%edx
  804b25:	f7 f5                	div    %ebp
  804b27:	89 c8                	mov    %ecx,%eax
  804b29:	f7 f5                	div    %ebp
  804b2b:	89 d0                	mov    %edx,%eax
  804b2d:	e9 44 ff ff ff       	jmp    804a76 <__umoddi3+0x3e>
  804b32:	66 90                	xchg   %ax,%ax
  804b34:	89 c8                	mov    %ecx,%eax
  804b36:	89 f2                	mov    %esi,%edx
  804b38:	83 c4 1c             	add    $0x1c,%esp
  804b3b:	5b                   	pop    %ebx
  804b3c:	5e                   	pop    %esi
  804b3d:	5f                   	pop    %edi
  804b3e:	5d                   	pop    %ebp
  804b3f:	c3                   	ret    
  804b40:	3b 04 24             	cmp    (%esp),%eax
  804b43:	72 06                	jb     804b4b <__umoddi3+0x113>
  804b45:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804b49:	77 0f                	ja     804b5a <__umoddi3+0x122>
  804b4b:	89 f2                	mov    %esi,%edx
  804b4d:	29 f9                	sub    %edi,%ecx
  804b4f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804b53:	89 14 24             	mov    %edx,(%esp)
  804b56:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804b5a:	8b 44 24 04          	mov    0x4(%esp),%eax
  804b5e:	8b 14 24             	mov    (%esp),%edx
  804b61:	83 c4 1c             	add    $0x1c,%esp
  804b64:	5b                   	pop    %ebx
  804b65:	5e                   	pop    %esi
  804b66:	5f                   	pop    %edi
  804b67:	5d                   	pop    %ebp
  804b68:	c3                   	ret    
  804b69:	8d 76 00             	lea    0x0(%esi),%esi
  804b6c:	2b 04 24             	sub    (%esp),%eax
  804b6f:	19 fa                	sbb    %edi,%edx
  804b71:	89 d1                	mov    %edx,%ecx
  804b73:	89 c6                	mov    %eax,%esi
  804b75:	e9 71 ff ff ff       	jmp    804aeb <__umoddi3+0xb3>
  804b7a:	66 90                	xchg   %ax,%ax
  804b7c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804b80:	72 ea                	jb     804b6c <__umoddi3+0x134>
  804b82:	89 d9                	mov    %ebx,%ecx
  804b84:	e9 62 ff ff ff       	jmp    804aeb <__umoddi3+0xb3>
