
obj/user/tst_free_1_slave2:     file format elf32-i386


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
  800031:	e8 4c 18 00 00       	call   801882 <libmain>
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
  800067:	e8 2b 34 00 00       	call   803497 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 6e 34 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 db 2d 00 00       	call   802ea2 <malloc>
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
  8000df:	e8 b3 33 00 00       	call   803497 <sys_calculate_free_frames>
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
  800125:	68 00 43 80 00       	push   $0x804300
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 ac 1c 00 00       	call   801ddd <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 a9 33 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 7c 43 80 00       	push   $0x80437c
  800150:	6a 0c                	push   $0xc
  800152:	e8 86 1c 00 00       	call   801ddd <cprintf_colored>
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
  800174:	e8 1e 33 00 00       	call   803497 <sys_calculate_free_frames>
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
  8001b9:	e8 d9 32 00 00       	call   803497 <sys_calculate_free_frames>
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
  8001f8:	68 f4 43 80 00       	push   $0x8043f4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 d9 1b 00 00       	call   801ddd <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 d6 32 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 80 44 80 00       	push   $0x804480
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 ac 1b 00 00       	call   801ddd <cprintf_colored>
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
  800270:	e8 ad 35 00 00       	call   803822 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 f8 44 80 00       	push   $0x8044f8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 47 1b 00 00       	call   801ddd <cprintf_colored>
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
  8002ae:	e8 e4 31 00 00       	call   803497 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 27 32 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 17 2e 00 00       	call   8030e8 <free>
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
  8002fc:	e8 e1 31 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 30 45 80 00       	push   $0x804530
  800318:	6a 0c                	push   $0xc
  80031a:	e8 be 1a 00 00       	call   801ddd <cprintf_colored>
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
  8003b4:	68 7c 45 80 00       	push   $0x80457c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 1d 1a 00 00       	call   801ddd <cprintf_colored>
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
  8003d8:	e8 45 34 00 00       	call   803822 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 b8 45 80 00       	push   $0x8045b8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 df 19 00 00       	call   801ddd <cprintf_colored>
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
  800414:	68 f0 45 80 00       	push   $0x8045f0
  800419:	6a 03                	push   $0x3
  80041b:	e8 bd 19 00 00       	call   801ddd <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 75 2a 00 00       	call   802ea2 <malloc>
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
  800479:	68 3c 46 80 00       	push   $0x80463c
  80047e:	6a 03                	push   $0x3
  800480:	e8 58 19 00 00       	call   801ddd <cprintf_colored>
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
  800542:	68 6c 46 80 00       	push   $0x80466c
  800547:	6a 0c                	push   $0xc
  800549:	e8 8f 18 00 00       	call   801ddd <cprintf_colored>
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
  80061c:	68 6c 46 80 00       	push   $0x80466c
  800621:	6a 0c                	push   $0xc
  800623:	e8 b5 17 00 00       	call   801ddd <cprintf_colored>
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
  8006f6:	68 6c 46 80 00       	push   $0x80466c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 db 16 00 00       	call   801ddd <cprintf_colored>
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
  8007d0:	68 6c 46 80 00       	push   $0x80466c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 01 16 00 00       	call   801ddd <cprintf_colored>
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
  8008aa:	68 6c 46 80 00       	push   $0x80466c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 27 15 00 00       	call   801ddd <cprintf_colored>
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
  800984:	68 6c 46 80 00       	push   $0x80466c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 4d 14 00 00       	call   801ddd <cprintf_colored>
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
  800a82:	68 6c 46 80 00       	push   $0x80466c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 4f 13 00 00       	call   801ddd <cprintf_colored>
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
  800b80:	68 6c 46 80 00       	push   $0x80466c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 51 12 00 00       	call   801ddd <cprintf_colored>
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
  800c7e:	68 6c 46 80 00       	push   $0x80466c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 53 11 00 00       	call   801ddd <cprintf_colored>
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
  800d7c:	68 6c 46 80 00       	push   $0x80466c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 55 10 00 00       	call   801ddd <cprintf_colored>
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
  800e69:	68 6c 46 80 00       	push   $0x80466c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 68 0f 00 00       	call   801ddd <cprintf_colored>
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
  800f56:	68 6c 46 80 00       	push   $0x80466c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 7b 0e 00 00       	call   801ddd <cprintf_colored>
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
  801043:	68 6c 46 80 00       	push   $0x80466c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 8e 0d 00 00       	call   801ddd <cprintf_colored>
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
  801066:	68 be 46 80 00       	push   $0x8046be
  80106b:	6a 03                	push   $0x3
  80106d:	e8 6b 0d 00 00       	call   801ddd <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 0c 24 00 00       	call   803497 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 4c 24 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 dc 1d 00 00       	call   802ea2 <malloc>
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
  8010f0:	68 dc 46 80 00       	push   $0x8046dc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 e1 0c 00 00       	call   801ddd <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 de 23 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 18 47 80 00       	push   $0x804718
  801121:	6a 0c                	push   $0xc
  801123:	e8 b5 0c 00 00       	call   801ddd <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 67 23 00 00       	call   803497 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 88 47 80 00       	push   $0x804788
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 89 0c 00 00       	call   801ddd <cprintf_colored>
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
  80117e:	e8 1f 1d 00 00       	call   802ea2 <malloc>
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
  801225:	68 d0 47 80 00       	push   $0x8047d0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 ac 0b 00 00       	call   801ddd <cprintf_colored>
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
  801256:	e8 c7 25 00 00       	call   803822 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 30 48 80 00       	push   $0x804830
  801275:	6a 0c                	push   $0xc
  801277:	e8 61 0b 00 00       	call   801ddd <cprintf_colored>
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
  801297:	e8 db 13 00 00       	call   802677 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 db 21 00 00       	call   803497 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 1e 22 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 74 48 80 00       	push   $0x804874
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 eb 0a 00 00       	call   801ddd <cprintf_colored>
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
  801339:	68 ac 48 80 00       	push   $0x8048ac
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 cb 48 80 00       	push   $0x8048cb
  801348:	e8 95 07 00 00       	call   801ae2 <_panic>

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
  801391:	68 e8 48 80 00       	push   $0x8048e8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 cb 48 80 00       	push   $0x8048cb
  8013a0:	e8 3d 07 00 00       	call   801ae2 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 08 49 80 00       	push   $0x804908
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 29 0a 00 00       	call   801ddd <cprintf_colored>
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
  8013e3:	68 60 49 80 00       	push   $0x804960
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 ee 09 00 00       	call   801ddd <cprintf_colored>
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
  801420:	68 ac 49 80 00       	push   $0x8049ac
  801425:	6a 03                	push   $0x3
  801427:	e8 b1 09 00 00       	call   801ddd <cprintf_colored>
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
  80149f:	68 ec 49 80 00       	push   $0x8049ec
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 32 09 00 00       	call   801ddd <cprintf_colored>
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
  80155a:	68 44 4a 80 00       	push   $0x804a44
  80155f:	6a 03                	push   $0x3
  801561:	e8 77 08 00 00       	call   801ddd <cprintf_colored>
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
  8015fe:	68 6b 4a 80 00       	push   $0x804a6b
  801603:	6a 0c                	push   $0xc
  801605:	e8 d3 07 00 00       	call   801ddd <cprintf_colored>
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
  80162b:	68 80 4a 80 00       	push   $0x804a80
  801630:	6a 03                	push   $0x3
  801632:	e8 a6 07 00 00       	call   801ddd <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 95 1e 00 00       	call   8034e2 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ac 4a 80 00       	push   $0x804aac
  801667:	6a 0c                	push   $0xc
  801669:	e8 6f 07 00 00       	call   801ddd <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 1e 1e 00 00       	call   803497 <sys_calculate_free_frames>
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
  8016cd:	68 18 4b 80 00       	push   $0x804b18
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 04 07 00 00       	call   801ddd <cprintf_colored>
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
#include <inc/lib.h>
#include <user/tst_malloc_helpers.h>


void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	57                   	push   %edi
  8016f2:	81 ec 84 00 00 00    	sub    $0x84,%esp
#if USE_KHEAP

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f8:	a1 38 62 94 00       	mov    0x946238,%eax
  8016fd:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801703:	a1 38 62 94 00       	mov    0x946238,%eax
  801708:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170e:	39 c2                	cmp    %eax,%edx
  801710:	72 14                	jb     801726 <_main+0x38>
			panic("InitialWSError1: Please increase the WS size");
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	68 70 4b 80 00       	push   $0x804b70
  80171a:	6a 13                	push   $0x13
  80171c:	68 9d 4b 80 00       	push   $0x804b9d
  801721:	e8 bc 03 00 00       	call   801ae2 <_panic>
	}
	//	/*Dummy malloc to enforce the UHEAP initializations*/
	//	malloc(0);
	/*=================================================*/
#endif
	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START;
  801726:	c7 45 f4 00 00 00 80 	movl   $0x80000000,-0xc(%ebp)

	//malloc some spaces
	int i, freeFrames, usedDiskPages, expectedNumOfTables ;
	uint32 size = 0;
  80172d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char* ptr;
	int sums[20] = {0};
  801734:	8d 55 80             	lea    -0x80(%ebp),%edx
  801737:	b9 14 00 00 00       	mov    $0x14,%ecx
  80173c:	b8 00 00 00 00       	mov    $0x0,%eax
  801741:	89 d7                	mov    %edx,%edi
  801743:	f3 ab                	rep stos %eax,%es:(%edi)
	totalRequestedSize = 0;
  801745:	c7 05 b8 62 ac 00 00 	movl   $0x0,0xac62b8
  80174c:	00 00 00 

	int eval = 0;
  80174f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	bool correct ;

	correct = 1;
  801756:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)

	//ALLOCATE ONE SPACE
	{
		//2 MB
		{
			allocIndex = 0;
  80175d:	c7 05 d4 62 b4 00 00 	movl   $0x0,0xb462d4
  801764:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  801767:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80176e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801771:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801774:	01 d0                	add    %edx,%eax
  801776:	48                   	dec    %eax
  801777:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80177a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80177d:	ba 00 00 00 00       	mov    $0x0,%edx
  801782:	f7 75 e4             	divl   -0x1c(%ebp)
  801785:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801788:	29 d0                	sub    %edx,%eax
  80178a:	01 45 f4             	add    %eax,-0xc(%ebp)
			size = 2*Mega - kilo;
  80178d:	c7 45 f0 00 fc 1f 00 	movl   $0x1ffc00,-0x10(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  801794:	c7 45 dc 00 10 00 00 	movl   $0x1000,-0x24(%ebp)
  80179b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80179e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a1:	01 d0                	add    %edx,%eax
  8017a3:	48                   	dec    %eax
  8017a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8017a7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017aa:	ba 00 00 00 00       	mov    $0x0,%edx
  8017af:	f7 75 dc             	divl   -0x24(%ebp)
  8017b2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017b5:	29 d0                	sub    %edx,%eax
  8017b7:	89 c2                	mov    %eax,%edx
  8017b9:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  8017be:	01 d0                	add    %edx,%eax
  8017c0:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
			expectedNumOfTables = 1;
  8017c5:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8017cc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8017cf:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8017d4:	52                   	push   %edx
  8017d5:	6a 01                	push   $0x1
  8017d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8017da:	50                   	push   %eax
  8017db:	e8 79 e8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8017e0:	83 c4 10             	add    $0x10,%esp
  8017e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8017e6:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8017eb:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8017f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8017f5:	74 2f                	je     801826 <_main+0x138>
  8017f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017fe:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801803:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80180a:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80180f:	83 ec 0c             	sub    $0xc,%esp
  801812:	52                   	push   %edx
  801813:	ff 75 f4             	pushl  -0xc(%ebp)
  801816:	50                   	push   %eax
  801817:	68 6c 46 80 00       	push   $0x80466c
  80181c:	6a 0c                	push   $0xc
  80181e:	e8 ba 05 00 00       	call   801ddd <cprintf_colored>
  801823:	83 c4 20             	add    $0x20,%esp

	//FREE IT
	{
		//Free 2 MB
		{
			correct = freeSpaceInPageAlloc(0, 1);
  801826:	83 ec 08             	sub    $0x8,%esp
  801829:	6a 01                	push   $0x1
  80182b:	6a 00                	push   $0x0
  80182d:	e8 6f ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801832:	83 c4 10             	add    $0x10,%esp
  801835:	89 45 e8             	mov    %eax,-0x18(%ebp)
		}
	}
	if (!correct)
  801838:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80183c:	74 3e                	je     80187c <_main+0x18e>
	{
		return;
	}

	inctst(); //to ensure that it reached here
  80183e:	e8 24 1f 00 00       	call   803767 <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 38 1f 00 00       	call   803781 <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801853:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[0] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801863:	e8 ff 1e 00 00       	call   803767 <inctst>
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
  801868:	83 ec 04             	sub    $0x4,%esp
  80186b:	68 b8 4b 80 00       	push   $0x804bb8
  801870:	6a 4c                	push   $0x4c
  801872:	68 9d 4b 80 00       	push   $0x804b9d
  801877:	e8 66 02 00 00       	call   801ae2 <_panic>
			correct = freeSpaceInPageAlloc(0, 1);
		}
	}
	if (!correct)
	{
		return;
  80187c:	90                   	nop
		inctst();
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
	}

	return;
}
  80187d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801880:	c9                   	leave  
  801881:	c3                   	ret    

00801882 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801882:	55                   	push   %ebp
  801883:	89 e5                	mov    %esp,%ebp
  801885:	57                   	push   %edi
  801886:	56                   	push   %esi
  801887:	53                   	push   %ebx
  801888:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80188e:	e8 cc 1d 00 00       	call   80365f <sys_getenvindex>
  801893:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801896:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801899:	89 d0                	mov    %edx,%eax
  80189b:	c1 e0 03             	shl    $0x3,%eax
  80189e:	01 d0                	add    %edx,%eax
  8018a0:	c1 e0 07             	shl    $0x7,%eax
  8018a3:	29 d0                	sub    %edx,%eax
  8018a5:	c1 e0 02             	shl    $0x2,%eax
  8018a8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8018ad:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8018b2:	a1 38 62 94 00       	mov    0x946238,%eax
  8018b7:	8a 40 10             	mov    0x10(%eax),%al
  8018ba:	84 c0                	test   %al,%al
  8018bc:	74 0d                	je     8018cb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8018be:	a1 38 62 94 00       	mov    0x946238,%eax
  8018c3:	83 c0 10             	add    $0x10,%eax
  8018c6:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8018cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cf:	7e 0a                	jle    8018db <libmain+0x59>
		binaryname = argv[0];
  8018d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d4:	8b 00                	mov    (%eax),%eax
  8018d6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8018db:	83 ec 08             	sub    $0x8,%esp
  8018de:	ff 75 0c             	pushl  0xc(%ebp)
  8018e1:	ff 75 08             	pushl  0x8(%ebp)
  8018e4:	e8 05 fe ff ff       	call   8016ee <_main>
  8018e9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8018ec:	a1 00 60 80 00       	mov    0x806000,%eax
  8018f1:	85 c0                	test   %eax,%eax
  8018f3:	0f 84 b7 01 00 00    	je     801ab0 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018f9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8018ff:	bb 40 4d 80 00       	mov    $0x804d40,%ebx
  801904:	ba 0e 00 00 00       	mov    $0xe,%edx
  801909:	89 c7                	mov    %eax,%edi
  80190b:	89 de                	mov    %ebx,%esi
  80190d:	89 d1                	mov    %edx,%ecx
  80190f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801911:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801917:	b9 56 00 00 00       	mov    $0x56,%ecx
  80191c:	b0 00                	mov    $0x0,%al
  80191e:	89 d7                	mov    %edx,%edi
  801920:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801922:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801929:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80192c:	83 ec 08             	sub    $0x8,%esp
  80192f:	50                   	push   %eax
  801930:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801936:	50                   	push   %eax
  801937:	e8 23 1f 00 00       	call   80385f <sys_utilities>
  80193c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80193f:	e8 a3 1a 00 00       	call   8033e7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801944:	83 ec 0c             	sub    $0xc,%esp
  801947:	68 1c 4c 80 00       	push   $0x804c1c
  80194c:	e8 5f 04 00 00       	call   801db0 <cprintf>
  801951:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801954:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801957:	85 c0                	test   %eax,%eax
  801959:	74 58                	je     8019b3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80195b:	e8 1d 1f 00 00       	call   80387d <sys_get_optimal_num_faults>
  801960:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801963:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801969:	bb a4 4d 80 00       	mov    $0x804da4,%ebx
  80196e:	ba 11 00 00 00       	mov    $0x11,%edx
  801973:	89 c7                	mov    %eax,%edi
  801975:	89 de                	mov    %ebx,%esi
  801977:	89 d1                	mov    %edx,%ecx
  801979:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80197b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80197e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801983:	b0 00                	mov    $0x0,%al
  801985:	89 d7                	mov    %edx,%edi
  801987:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801989:	83 ec 08             	sub    $0x8,%esp
  80198c:	ff 75 dc             	pushl  -0x24(%ebp)
  80198f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801995:	50                   	push   %eax
  801996:	e8 c4 1e 00 00       	call   80385f <sys_utilities>
  80199b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80199e:	83 ec 08             	sub    $0x8,%esp
  8019a1:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a4:	68 44 4c 80 00       	push   $0x804c44
  8019a9:	e8 02 04 00 00       	call   801db0 <cprintf>
  8019ae:	83 c4 10             	add    $0x10,%esp
  8019b1:	eb 59                	jmp    801a0c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019b8:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8019be:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c3:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8019c9:	83 ec 04             	sub    $0x4,%esp
  8019cc:	52                   	push   %edx
  8019cd:	50                   	push   %eax
  8019ce:	68 68 4c 80 00       	push   $0x804c68
  8019d3:	e8 d8 03 00 00       	call   801db0 <cprintf>
  8019d8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019db:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e0:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8019e6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019eb:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8019f1:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8019fc:	51                   	push   %ecx
  8019fd:	52                   	push   %edx
  8019fe:	50                   	push   %eax
  8019ff:	68 90 4c 80 00       	push   $0x804c90
  801a04:	e8 a7 03 00 00       	call   801db0 <cprintf>
  801a09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801a0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801a11:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801a17:	83 ec 08             	sub    $0x8,%esp
  801a1a:	50                   	push   %eax
  801a1b:	68 e8 4c 80 00       	push   $0x804ce8
  801a20:	e8 8b 03 00 00       	call   801db0 <cprintf>
  801a25:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801a28:	83 ec 0c             	sub    $0xc,%esp
  801a2b:	68 fc 4c 80 00       	push   $0x804cfc
  801a30:	e8 7b 03 00 00       	call   801db0 <cprintf>
  801a35:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a38:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801a3f:	eb 28                	jmp    801a69 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801a41:	a1 38 62 94 00       	mov    0x946238,%eax
  801a46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a49:	81 c2 74 04 00 00    	add    $0x474,%edx
  801a4f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801a52:	83 ec 04             	sub    $0x4,%esp
  801a55:	50                   	push   %eax
  801a56:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a59:	68 13 4d 80 00       	push   $0x804d13
  801a5e:	e8 4d 03 00 00       	call   801db0 <cprintf>
  801a63:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a66:	ff 45 e4             	incl   -0x1c(%ebp)
  801a69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a6d:	7e d2                	jle    801a41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a6f:	83 ec 0c             	sub    $0xc,%esp
  801a72:	68 22 4d 80 00       	push   $0x804d22
  801a77:	e8 34 03 00 00       	call   801db0 <cprintf>
  801a7c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801a7f:	a1 38 62 94 00       	mov    0x946238,%eax
  801a84:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801a8a:	83 ec 08             	sub    $0x8,%esp
  801a8d:	50                   	push   %eax
  801a8e:	68 26 4d 80 00       	push   $0x804d26
  801a93:	e8 18 03 00 00       	call   801db0 <cprintf>
  801a98:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801a9b:	83 ec 0c             	sub    $0xc,%esp
  801a9e:	68 1c 4c 80 00       	push   $0x804c1c
  801aa3:	e8 08 03 00 00       	call   801db0 <cprintf>
  801aa8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801aab:	e8 51 19 00 00       	call   803401 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ab0:	e8 1f 00 00 00       	call   801ad4 <exit>
}
  801ab5:	90                   	nop
  801ab6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ab9:	5b                   	pop    %ebx
  801aba:	5e                   	pop    %esi
  801abb:	5f                   	pop    %edi
  801abc:	5d                   	pop    %ebp
  801abd:	c3                   	ret    

00801abe <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801abe:	55                   	push   %ebp
  801abf:	89 e5                	mov    %esp,%ebp
  801ac1:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ac4:	83 ec 0c             	sub    $0xc,%esp
  801ac7:	6a 00                	push   $0x0
  801ac9:	e8 5d 1b 00 00       	call   80362b <sys_destroy_env>
  801ace:	83 c4 10             	add    $0x10,%esp
}
  801ad1:	90                   	nop
  801ad2:	c9                   	leave  
  801ad3:	c3                   	ret    

00801ad4 <exit>:

void
exit(void)
{
  801ad4:	55                   	push   %ebp
  801ad5:	89 e5                	mov    %esp,%ebp
  801ad7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801ada:	e8 b2 1b 00 00       	call   803691 <sys_exit_env>
}
  801adf:	90                   	nop
  801ae0:	c9                   	leave  
  801ae1:	c3                   	ret    

00801ae2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ae2:	55                   	push   %ebp
  801ae3:	89 e5                	mov    %esp,%ebp
  801ae5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801ae8:	8d 45 10             	lea    0x10(%ebp),%eax
  801aeb:	83 c0 04             	add    $0x4,%eax
  801aee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801af1:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801af6:	85 c0                	test   %eax,%eax
  801af8:	74 16                	je     801b10 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801afa:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801aff:	83 ec 08             	sub    $0x8,%esp
  801b02:	50                   	push   %eax
  801b03:	68 08 4e 80 00       	push   $0x804e08
  801b08:	e8 a3 02 00 00       	call   801db0 <cprintf>
  801b0d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b10:	a1 04 60 80 00       	mov    0x806004,%eax
  801b15:	83 ec 0c             	sub    $0xc,%esp
  801b18:	ff 75 0c             	pushl  0xc(%ebp)
  801b1b:	ff 75 08             	pushl  0x8(%ebp)
  801b1e:	50                   	push   %eax
  801b1f:	68 10 4e 80 00       	push   $0x804e10
  801b24:	6a 74                	push   $0x74
  801b26:	e8 b2 02 00 00       	call   801ddd <cprintf_colored>
  801b2b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b2e:	8b 45 10             	mov    0x10(%ebp),%eax
  801b31:	83 ec 08             	sub    $0x8,%esp
  801b34:	ff 75 f4             	pushl  -0xc(%ebp)
  801b37:	50                   	push   %eax
  801b38:	e8 04 02 00 00       	call   801d41 <vcprintf>
  801b3d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b40:	83 ec 08             	sub    $0x8,%esp
  801b43:	6a 00                	push   $0x0
  801b45:	68 38 4e 80 00       	push   $0x804e38
  801b4a:	e8 f2 01 00 00       	call   801d41 <vcprintf>
  801b4f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b52:	e8 7d ff ff ff       	call   801ad4 <exit>

	// should not return here
	while (1) ;
  801b57:	eb fe                	jmp    801b57 <_panic+0x75>

00801b59 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b59:	55                   	push   %ebp
  801b5a:	89 e5                	mov    %esp,%ebp
  801b5c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b5f:	a1 38 62 94 00       	mov    0x946238,%eax
  801b64:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801b6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6d:	39 c2                	cmp    %eax,%edx
  801b6f:	74 14                	je     801b85 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b71:	83 ec 04             	sub    $0x4,%esp
  801b74:	68 3c 4e 80 00       	push   $0x804e3c
  801b79:	6a 26                	push   $0x26
  801b7b:	68 88 4e 80 00       	push   $0x804e88
  801b80:	e8 5d ff ff ff       	call   801ae2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b85:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b8c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b93:	e9 c5 00 00 00       	jmp    801c5d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801b98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b9b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba5:	01 d0                	add    %edx,%eax
  801ba7:	8b 00                	mov    (%eax),%eax
  801ba9:	85 c0                	test   %eax,%eax
  801bab:	75 08                	jne    801bb5 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bad:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bb0:	e9 a5 00 00 00       	jmp    801c5a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bb5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bbc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bc3:	eb 69                	jmp    801c2e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bc5:	a1 38 62 94 00       	mov    0x946238,%eax
  801bca:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bd0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bd3:	89 d0                	mov    %edx,%eax
  801bd5:	01 c0                	add    %eax,%eax
  801bd7:	01 d0                	add    %edx,%eax
  801bd9:	c1 e0 03             	shl    $0x3,%eax
  801bdc:	01 c8                	add    %ecx,%eax
  801bde:	8a 40 04             	mov    0x4(%eax),%al
  801be1:	84 c0                	test   %al,%al
  801be3:	75 46                	jne    801c2b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801be5:	a1 38 62 94 00       	mov    0x946238,%eax
  801bea:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bf0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf3:	89 d0                	mov    %edx,%eax
  801bf5:	01 c0                	add    %eax,%eax
  801bf7:	01 d0                	add    %edx,%eax
  801bf9:	c1 e0 03             	shl    $0x3,%eax
  801bfc:	01 c8                	add    %ecx,%eax
  801bfe:	8b 00                	mov    (%eax),%eax
  801c00:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c03:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c06:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c0b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c10:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c17:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1a:	01 c8                	add    %ecx,%eax
  801c1c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c1e:	39 c2                	cmp    %eax,%edx
  801c20:	75 09                	jne    801c2b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c22:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c29:	eb 15                	jmp    801c40 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c2b:	ff 45 e8             	incl   -0x18(%ebp)
  801c2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801c33:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c3c:	39 c2                	cmp    %eax,%edx
  801c3e:	77 85                	ja     801bc5 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c40:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c44:	75 14                	jne    801c5a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c46:	83 ec 04             	sub    $0x4,%esp
  801c49:	68 94 4e 80 00       	push   $0x804e94
  801c4e:	6a 3a                	push   $0x3a
  801c50:	68 88 4e 80 00       	push   $0x804e88
  801c55:	e8 88 fe ff ff       	call   801ae2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c5a:	ff 45 f0             	incl   -0x10(%ebp)
  801c5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c60:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c63:	0f 8c 2f ff ff ff    	jl     801b98 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c69:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c70:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c77:	eb 26                	jmp    801c9f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c79:	a1 38 62 94 00       	mov    0x946238,%eax
  801c7e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c84:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c87:	89 d0                	mov    %edx,%eax
  801c89:	01 c0                	add    %eax,%eax
  801c8b:	01 d0                	add    %edx,%eax
  801c8d:	c1 e0 03             	shl    $0x3,%eax
  801c90:	01 c8                	add    %ecx,%eax
  801c92:	8a 40 04             	mov    0x4(%eax),%al
  801c95:	3c 01                	cmp    $0x1,%al
  801c97:	75 03                	jne    801c9c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801c99:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c9c:	ff 45 e0             	incl   -0x20(%ebp)
  801c9f:	a1 38 62 94 00       	mov    0x946238,%eax
  801ca4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801caa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cad:	39 c2                	cmp    %eax,%edx
  801caf:	77 c8                	ja     801c79 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cb1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb4:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cb7:	74 14                	je     801ccd <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cb9:	83 ec 04             	sub    $0x4,%esp
  801cbc:	68 e8 4e 80 00       	push   $0x804ee8
  801cc1:	6a 44                	push   $0x44
  801cc3:	68 88 4e 80 00       	push   $0x804e88
  801cc8:	e8 15 fe ff ff       	call   801ae2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801ccd:	90                   	nop
  801cce:	c9                   	leave  
  801ccf:	c3                   	ret    

00801cd0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cd0:	55                   	push   %ebp
  801cd1:	89 e5                	mov    %esp,%ebp
  801cd3:	53                   	push   %ebx
  801cd4:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cda:	8b 00                	mov    (%eax),%eax
  801cdc:	8d 48 01             	lea    0x1(%eax),%ecx
  801cdf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce2:	89 0a                	mov    %ecx,(%edx)
  801ce4:	8b 55 08             	mov    0x8(%ebp),%edx
  801ce7:	88 d1                	mov    %dl,%cl
  801ce9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cec:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801cf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf3:	8b 00                	mov    (%eax),%eax
  801cf5:	3d ff 00 00 00       	cmp    $0xff,%eax
  801cfa:	75 30                	jne    801d2c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801cfc:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d02:	a0 40 62 94 00       	mov    0x946240,%al
  801d07:	0f b6 c0             	movzbl %al,%eax
  801d0a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d0d:	8b 09                	mov    (%ecx),%ecx
  801d0f:	89 cb                	mov    %ecx,%ebx
  801d11:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d14:	83 c1 08             	add    $0x8,%ecx
  801d17:	52                   	push   %edx
  801d18:	50                   	push   %eax
  801d19:	53                   	push   %ebx
  801d1a:	51                   	push   %ecx
  801d1b:	e8 83 16 00 00       	call   8033a3 <sys_cputs>
  801d20:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d26:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2f:	8b 40 04             	mov    0x4(%eax),%eax
  801d32:	8d 50 01             	lea    0x1(%eax),%edx
  801d35:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d38:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d3b:	90                   	nop
  801d3c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d3f:	c9                   	leave  
  801d40:	c3                   	ret    

00801d41 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d41:	55                   	push   %ebp
  801d42:	89 e5                	mov    %esp,%ebp
  801d44:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d4a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d51:	00 00 00 
	b.cnt = 0;
  801d54:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d5b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d5e:	ff 75 0c             	pushl  0xc(%ebp)
  801d61:	ff 75 08             	pushl  0x8(%ebp)
  801d64:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d6a:	50                   	push   %eax
  801d6b:	68 d0 1c 80 00       	push   $0x801cd0
  801d70:	e8 5a 02 00 00       	call   801fcf <vprintfmt>
  801d75:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d78:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d7e:	a0 40 62 94 00       	mov    0x946240,%al
  801d83:	0f b6 c0             	movzbl %al,%eax
  801d86:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801d8c:	52                   	push   %edx
  801d8d:	50                   	push   %eax
  801d8e:	51                   	push   %ecx
  801d8f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d95:	83 c0 08             	add    $0x8,%eax
  801d98:	50                   	push   %eax
  801d99:	e8 05 16 00 00       	call   8033a3 <sys_cputs>
  801d9e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801da1:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801da8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801dae:	c9                   	leave  
  801daf:	c3                   	ret    

00801db0 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801db0:	55                   	push   %ebp
  801db1:	89 e5                	mov    %esp,%ebp
  801db3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801db6:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801dbd:	8d 45 0c             	lea    0xc(%ebp),%eax
  801dc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801dc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc6:	83 ec 08             	sub    $0x8,%esp
  801dc9:	ff 75 f4             	pushl  -0xc(%ebp)
  801dcc:	50                   	push   %eax
  801dcd:	e8 6f ff ff ff       	call   801d41 <vcprintf>
  801dd2:	83 c4 10             	add    $0x10,%esp
  801dd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801dd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ddb:	c9                   	leave  
  801ddc:	c3                   	ret    

00801ddd <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801ddd:	55                   	push   %ebp
  801dde:	89 e5                	mov    %esp,%ebp
  801de0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801de3:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801dea:	8b 45 08             	mov    0x8(%ebp),%eax
  801ded:	c1 e0 08             	shl    $0x8,%eax
  801df0:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801df5:	8d 45 0c             	lea    0xc(%ebp),%eax
  801df8:	83 c0 04             	add    $0x4,%eax
  801dfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801dfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e01:	83 ec 08             	sub    $0x8,%esp
  801e04:	ff 75 f4             	pushl  -0xc(%ebp)
  801e07:	50                   	push   %eax
  801e08:	e8 34 ff ff ff       	call   801d41 <vcprintf>
  801e0d:	83 c4 10             	add    $0x10,%esp
  801e10:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e13:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801e1a:	07 00 00 

	return cnt;
  801e1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e20:	c9                   	leave  
  801e21:	c3                   	ret    

00801e22 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e22:	55                   	push   %ebp
  801e23:	89 e5                	mov    %esp,%ebp
  801e25:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e28:	e8 ba 15 00 00       	call   8033e7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e2d:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e30:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e33:	8b 45 08             	mov    0x8(%ebp),%eax
  801e36:	83 ec 08             	sub    $0x8,%esp
  801e39:	ff 75 f4             	pushl  -0xc(%ebp)
  801e3c:	50                   	push   %eax
  801e3d:	e8 ff fe ff ff       	call   801d41 <vcprintf>
  801e42:	83 c4 10             	add    $0x10,%esp
  801e45:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e48:	e8 b4 15 00 00       	call   803401 <sys_unlock_cons>
	return cnt;
  801e4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e50:	c9                   	leave  
  801e51:	c3                   	ret    

00801e52 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e52:	55                   	push   %ebp
  801e53:	89 e5                	mov    %esp,%ebp
  801e55:	53                   	push   %ebx
  801e56:	83 ec 14             	sub    $0x14,%esp
  801e59:	8b 45 10             	mov    0x10(%ebp),%eax
  801e5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e5f:	8b 45 14             	mov    0x14(%ebp),%eax
  801e62:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e65:	8b 45 18             	mov    0x18(%ebp),%eax
  801e68:	ba 00 00 00 00       	mov    $0x0,%edx
  801e6d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e70:	77 55                	ja     801ec7 <printnum+0x75>
  801e72:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e75:	72 05                	jb     801e7c <printnum+0x2a>
  801e77:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e7a:	77 4b                	ja     801ec7 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e7c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801e7f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801e82:	8b 45 18             	mov    0x18(%ebp),%eax
  801e85:	ba 00 00 00 00       	mov    $0x0,%edx
  801e8a:	52                   	push   %edx
  801e8b:	50                   	push   %eax
  801e8c:	ff 75 f4             	pushl  -0xc(%ebp)
  801e8f:	ff 75 f0             	pushl  -0x10(%ebp)
  801e92:	e8 01 22 00 00       	call   804098 <__udivdi3>
  801e97:	83 c4 10             	add    $0x10,%esp
  801e9a:	83 ec 04             	sub    $0x4,%esp
  801e9d:	ff 75 20             	pushl  0x20(%ebp)
  801ea0:	53                   	push   %ebx
  801ea1:	ff 75 18             	pushl  0x18(%ebp)
  801ea4:	52                   	push   %edx
  801ea5:	50                   	push   %eax
  801ea6:	ff 75 0c             	pushl  0xc(%ebp)
  801ea9:	ff 75 08             	pushl  0x8(%ebp)
  801eac:	e8 a1 ff ff ff       	call   801e52 <printnum>
  801eb1:	83 c4 20             	add    $0x20,%esp
  801eb4:	eb 1a                	jmp    801ed0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801eb6:	83 ec 08             	sub    $0x8,%esp
  801eb9:	ff 75 0c             	pushl  0xc(%ebp)
  801ebc:	ff 75 20             	pushl  0x20(%ebp)
  801ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec2:	ff d0                	call   *%eax
  801ec4:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ec7:	ff 4d 1c             	decl   0x1c(%ebp)
  801eca:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801ece:	7f e6                	jg     801eb6 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801ed0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ed3:	bb 00 00 00 00       	mov    $0x0,%ebx
  801ed8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801edb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ede:	53                   	push   %ebx
  801edf:	51                   	push   %ecx
  801ee0:	52                   	push   %edx
  801ee1:	50                   	push   %eax
  801ee2:	e8 c1 22 00 00       	call   8041a8 <__umoddi3>
  801ee7:	83 c4 10             	add    $0x10,%esp
  801eea:	05 54 51 80 00       	add    $0x805154,%eax
  801eef:	8a 00                	mov    (%eax),%al
  801ef1:	0f be c0             	movsbl %al,%eax
  801ef4:	83 ec 08             	sub    $0x8,%esp
  801ef7:	ff 75 0c             	pushl  0xc(%ebp)
  801efa:	50                   	push   %eax
  801efb:	8b 45 08             	mov    0x8(%ebp),%eax
  801efe:	ff d0                	call   *%eax
  801f00:	83 c4 10             	add    $0x10,%esp
}
  801f03:	90                   	nop
  801f04:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f07:	c9                   	leave  
  801f08:	c3                   	ret    

00801f09 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f09:	55                   	push   %ebp
  801f0a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f0c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f10:	7e 1c                	jle    801f2e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f12:	8b 45 08             	mov    0x8(%ebp),%eax
  801f15:	8b 00                	mov    (%eax),%eax
  801f17:	8d 50 08             	lea    0x8(%eax),%edx
  801f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1d:	89 10                	mov    %edx,(%eax)
  801f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f22:	8b 00                	mov    (%eax),%eax
  801f24:	83 e8 08             	sub    $0x8,%eax
  801f27:	8b 50 04             	mov    0x4(%eax),%edx
  801f2a:	8b 00                	mov    (%eax),%eax
  801f2c:	eb 40                	jmp    801f6e <getuint+0x65>
	else if (lflag)
  801f2e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f32:	74 1e                	je     801f52 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f34:	8b 45 08             	mov    0x8(%ebp),%eax
  801f37:	8b 00                	mov    (%eax),%eax
  801f39:	8d 50 04             	lea    0x4(%eax),%edx
  801f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3f:	89 10                	mov    %edx,(%eax)
  801f41:	8b 45 08             	mov    0x8(%ebp),%eax
  801f44:	8b 00                	mov    (%eax),%eax
  801f46:	83 e8 04             	sub    $0x4,%eax
  801f49:	8b 00                	mov    (%eax),%eax
  801f4b:	ba 00 00 00 00       	mov    $0x0,%edx
  801f50:	eb 1c                	jmp    801f6e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f52:	8b 45 08             	mov    0x8(%ebp),%eax
  801f55:	8b 00                	mov    (%eax),%eax
  801f57:	8d 50 04             	lea    0x4(%eax),%edx
  801f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5d:	89 10                	mov    %edx,(%eax)
  801f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f62:	8b 00                	mov    (%eax),%eax
  801f64:	83 e8 04             	sub    $0x4,%eax
  801f67:	8b 00                	mov    (%eax),%eax
  801f69:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f6e:	5d                   	pop    %ebp
  801f6f:	c3                   	ret    

00801f70 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f70:	55                   	push   %ebp
  801f71:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f73:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f77:	7e 1c                	jle    801f95 <getint+0x25>
		return va_arg(*ap, long long);
  801f79:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7c:	8b 00                	mov    (%eax),%eax
  801f7e:	8d 50 08             	lea    0x8(%eax),%edx
  801f81:	8b 45 08             	mov    0x8(%ebp),%eax
  801f84:	89 10                	mov    %edx,(%eax)
  801f86:	8b 45 08             	mov    0x8(%ebp),%eax
  801f89:	8b 00                	mov    (%eax),%eax
  801f8b:	83 e8 08             	sub    $0x8,%eax
  801f8e:	8b 50 04             	mov    0x4(%eax),%edx
  801f91:	8b 00                	mov    (%eax),%eax
  801f93:	eb 38                	jmp    801fcd <getint+0x5d>
	else if (lflag)
  801f95:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f99:	74 1a                	je     801fb5 <getint+0x45>
		return va_arg(*ap, long);
  801f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9e:	8b 00                	mov    (%eax),%eax
  801fa0:	8d 50 04             	lea    0x4(%eax),%edx
  801fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa6:	89 10                	mov    %edx,(%eax)
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	8b 00                	mov    (%eax),%eax
  801fad:	83 e8 04             	sub    $0x4,%eax
  801fb0:	8b 00                	mov    (%eax),%eax
  801fb2:	99                   	cltd   
  801fb3:	eb 18                	jmp    801fcd <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb8:	8b 00                	mov    (%eax),%eax
  801fba:	8d 50 04             	lea    0x4(%eax),%edx
  801fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc0:	89 10                	mov    %edx,(%eax)
  801fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc5:	8b 00                	mov    (%eax),%eax
  801fc7:	83 e8 04             	sub    $0x4,%eax
  801fca:	8b 00                	mov    (%eax),%eax
  801fcc:	99                   	cltd   
}
  801fcd:	5d                   	pop    %ebp
  801fce:	c3                   	ret    

00801fcf <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801fcf:	55                   	push   %ebp
  801fd0:	89 e5                	mov    %esp,%ebp
  801fd2:	56                   	push   %esi
  801fd3:	53                   	push   %ebx
  801fd4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801fd7:	eb 17                	jmp    801ff0 <vprintfmt+0x21>
			if (ch == '\0')
  801fd9:	85 db                	test   %ebx,%ebx
  801fdb:	0f 84 c1 03 00 00    	je     8023a2 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801fe1:	83 ec 08             	sub    $0x8,%esp
  801fe4:	ff 75 0c             	pushl  0xc(%ebp)
  801fe7:	53                   	push   %ebx
  801fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  801feb:	ff d0                	call   *%eax
  801fed:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff0:	8b 45 10             	mov    0x10(%ebp),%eax
  801ff3:	8d 50 01             	lea    0x1(%eax),%edx
  801ff6:	89 55 10             	mov    %edx,0x10(%ebp)
  801ff9:	8a 00                	mov    (%eax),%al
  801ffb:	0f b6 d8             	movzbl %al,%ebx
  801ffe:	83 fb 25             	cmp    $0x25,%ebx
  802001:	75 d6                	jne    801fd9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802003:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802007:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80200e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802015:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80201c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802023:	8b 45 10             	mov    0x10(%ebp),%eax
  802026:	8d 50 01             	lea    0x1(%eax),%edx
  802029:	89 55 10             	mov    %edx,0x10(%ebp)
  80202c:	8a 00                	mov    (%eax),%al
  80202e:	0f b6 d8             	movzbl %al,%ebx
  802031:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802034:	83 f8 5b             	cmp    $0x5b,%eax
  802037:	0f 87 3d 03 00 00    	ja     80237a <vprintfmt+0x3ab>
  80203d:	8b 04 85 78 51 80 00 	mov    0x805178(,%eax,4),%eax
  802044:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802046:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80204a:	eb d7                	jmp    802023 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80204c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802050:	eb d1                	jmp    802023 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802052:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802059:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80205c:	89 d0                	mov    %edx,%eax
  80205e:	c1 e0 02             	shl    $0x2,%eax
  802061:	01 d0                	add    %edx,%eax
  802063:	01 c0                	add    %eax,%eax
  802065:	01 d8                	add    %ebx,%eax
  802067:	83 e8 30             	sub    $0x30,%eax
  80206a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80206d:	8b 45 10             	mov    0x10(%ebp),%eax
  802070:	8a 00                	mov    (%eax),%al
  802072:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802075:	83 fb 2f             	cmp    $0x2f,%ebx
  802078:	7e 3e                	jle    8020b8 <vprintfmt+0xe9>
  80207a:	83 fb 39             	cmp    $0x39,%ebx
  80207d:	7f 39                	jg     8020b8 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80207f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802082:	eb d5                	jmp    802059 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802084:	8b 45 14             	mov    0x14(%ebp),%eax
  802087:	83 c0 04             	add    $0x4,%eax
  80208a:	89 45 14             	mov    %eax,0x14(%ebp)
  80208d:	8b 45 14             	mov    0x14(%ebp),%eax
  802090:	83 e8 04             	sub    $0x4,%eax
  802093:	8b 00                	mov    (%eax),%eax
  802095:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802098:	eb 1f                	jmp    8020b9 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80209a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80209e:	79 83                	jns    802023 <vprintfmt+0x54>
				width = 0;
  8020a0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020a7:	e9 77 ff ff ff       	jmp    802023 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020ac:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020b3:	e9 6b ff ff ff       	jmp    802023 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020b8:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020bd:	0f 89 60 ff ff ff    	jns    802023 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020c9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020d0:	e9 4e ff ff ff       	jmp    802023 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020d5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020d8:	e9 46 ff ff ff       	jmp    802023 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8020e0:	83 c0 04             	add    $0x4,%eax
  8020e3:	89 45 14             	mov    %eax,0x14(%ebp)
  8020e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8020e9:	83 e8 04             	sub    $0x4,%eax
  8020ec:	8b 00                	mov    (%eax),%eax
  8020ee:	83 ec 08             	sub    $0x8,%esp
  8020f1:	ff 75 0c             	pushl  0xc(%ebp)
  8020f4:	50                   	push   %eax
  8020f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f8:	ff d0                	call   *%eax
  8020fa:	83 c4 10             	add    $0x10,%esp
			break;
  8020fd:	e9 9b 02 00 00       	jmp    80239d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802102:	8b 45 14             	mov    0x14(%ebp),%eax
  802105:	83 c0 04             	add    $0x4,%eax
  802108:	89 45 14             	mov    %eax,0x14(%ebp)
  80210b:	8b 45 14             	mov    0x14(%ebp),%eax
  80210e:	83 e8 04             	sub    $0x4,%eax
  802111:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802113:	85 db                	test   %ebx,%ebx
  802115:	79 02                	jns    802119 <vprintfmt+0x14a>
				err = -err;
  802117:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802119:	83 fb 64             	cmp    $0x64,%ebx
  80211c:	7f 0b                	jg     802129 <vprintfmt+0x15a>
  80211e:	8b 34 9d c0 4f 80 00 	mov    0x804fc0(,%ebx,4),%esi
  802125:	85 f6                	test   %esi,%esi
  802127:	75 19                	jne    802142 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802129:	53                   	push   %ebx
  80212a:	68 65 51 80 00       	push   $0x805165
  80212f:	ff 75 0c             	pushl  0xc(%ebp)
  802132:	ff 75 08             	pushl  0x8(%ebp)
  802135:	e8 70 02 00 00       	call   8023aa <printfmt>
  80213a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80213d:	e9 5b 02 00 00       	jmp    80239d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802142:	56                   	push   %esi
  802143:	68 6e 51 80 00       	push   $0x80516e
  802148:	ff 75 0c             	pushl  0xc(%ebp)
  80214b:	ff 75 08             	pushl  0x8(%ebp)
  80214e:	e8 57 02 00 00       	call   8023aa <printfmt>
  802153:	83 c4 10             	add    $0x10,%esp
			break;
  802156:	e9 42 02 00 00       	jmp    80239d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80215b:	8b 45 14             	mov    0x14(%ebp),%eax
  80215e:	83 c0 04             	add    $0x4,%eax
  802161:	89 45 14             	mov    %eax,0x14(%ebp)
  802164:	8b 45 14             	mov    0x14(%ebp),%eax
  802167:	83 e8 04             	sub    $0x4,%eax
  80216a:	8b 30                	mov    (%eax),%esi
  80216c:	85 f6                	test   %esi,%esi
  80216e:	75 05                	jne    802175 <vprintfmt+0x1a6>
				p = "(null)";
  802170:	be 71 51 80 00       	mov    $0x805171,%esi
			if (width > 0 && padc != '-')
  802175:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802179:	7e 6d                	jle    8021e8 <vprintfmt+0x219>
  80217b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80217f:	74 67                	je     8021e8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802181:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802184:	83 ec 08             	sub    $0x8,%esp
  802187:	50                   	push   %eax
  802188:	56                   	push   %esi
  802189:	e8 1e 03 00 00       	call   8024ac <strnlen>
  80218e:	83 c4 10             	add    $0x10,%esp
  802191:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802194:	eb 16                	jmp    8021ac <vprintfmt+0x1dd>
					putch(padc, putdat);
  802196:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80219a:	83 ec 08             	sub    $0x8,%esp
  80219d:	ff 75 0c             	pushl  0xc(%ebp)
  8021a0:	50                   	push   %eax
  8021a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a4:	ff d0                	call   *%eax
  8021a6:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021a9:	ff 4d e4             	decl   -0x1c(%ebp)
  8021ac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021b0:	7f e4                	jg     802196 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021b2:	eb 34                	jmp    8021e8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021b4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021b8:	74 1c                	je     8021d6 <vprintfmt+0x207>
  8021ba:	83 fb 1f             	cmp    $0x1f,%ebx
  8021bd:	7e 05                	jle    8021c4 <vprintfmt+0x1f5>
  8021bf:	83 fb 7e             	cmp    $0x7e,%ebx
  8021c2:	7e 12                	jle    8021d6 <vprintfmt+0x207>
					putch('?', putdat);
  8021c4:	83 ec 08             	sub    $0x8,%esp
  8021c7:	ff 75 0c             	pushl  0xc(%ebp)
  8021ca:	6a 3f                	push   $0x3f
  8021cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021cf:	ff d0                	call   *%eax
  8021d1:	83 c4 10             	add    $0x10,%esp
  8021d4:	eb 0f                	jmp    8021e5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021d6:	83 ec 08             	sub    $0x8,%esp
  8021d9:	ff 75 0c             	pushl  0xc(%ebp)
  8021dc:	53                   	push   %ebx
  8021dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e0:	ff d0                	call   *%eax
  8021e2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021e5:	ff 4d e4             	decl   -0x1c(%ebp)
  8021e8:	89 f0                	mov    %esi,%eax
  8021ea:	8d 70 01             	lea    0x1(%eax),%esi
  8021ed:	8a 00                	mov    (%eax),%al
  8021ef:	0f be d8             	movsbl %al,%ebx
  8021f2:	85 db                	test   %ebx,%ebx
  8021f4:	74 24                	je     80221a <vprintfmt+0x24b>
  8021f6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8021fa:	78 b8                	js     8021b4 <vprintfmt+0x1e5>
  8021fc:	ff 4d e0             	decl   -0x20(%ebp)
  8021ff:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802203:	79 af                	jns    8021b4 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802205:	eb 13                	jmp    80221a <vprintfmt+0x24b>
				putch(' ', putdat);
  802207:	83 ec 08             	sub    $0x8,%esp
  80220a:	ff 75 0c             	pushl  0xc(%ebp)
  80220d:	6a 20                	push   $0x20
  80220f:	8b 45 08             	mov    0x8(%ebp),%eax
  802212:	ff d0                	call   *%eax
  802214:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802217:	ff 4d e4             	decl   -0x1c(%ebp)
  80221a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80221e:	7f e7                	jg     802207 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802220:	e9 78 01 00 00       	jmp    80239d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802225:	83 ec 08             	sub    $0x8,%esp
  802228:	ff 75 e8             	pushl  -0x18(%ebp)
  80222b:	8d 45 14             	lea    0x14(%ebp),%eax
  80222e:	50                   	push   %eax
  80222f:	e8 3c fd ff ff       	call   801f70 <getint>
  802234:	83 c4 10             	add    $0x10,%esp
  802237:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80223a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80223d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802240:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802243:	85 d2                	test   %edx,%edx
  802245:	79 23                	jns    80226a <vprintfmt+0x29b>
				putch('-', putdat);
  802247:	83 ec 08             	sub    $0x8,%esp
  80224a:	ff 75 0c             	pushl  0xc(%ebp)
  80224d:	6a 2d                	push   $0x2d
  80224f:	8b 45 08             	mov    0x8(%ebp),%eax
  802252:	ff d0                	call   *%eax
  802254:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802257:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80225d:	f7 d8                	neg    %eax
  80225f:	83 d2 00             	adc    $0x0,%edx
  802262:	f7 da                	neg    %edx
  802264:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802267:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80226a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802271:	e9 bc 00 00 00       	jmp    802332 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802276:	83 ec 08             	sub    $0x8,%esp
  802279:	ff 75 e8             	pushl  -0x18(%ebp)
  80227c:	8d 45 14             	lea    0x14(%ebp),%eax
  80227f:	50                   	push   %eax
  802280:	e8 84 fc ff ff       	call   801f09 <getuint>
  802285:	83 c4 10             	add    $0x10,%esp
  802288:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80228b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80228e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802295:	e9 98 00 00 00       	jmp    802332 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80229a:	83 ec 08             	sub    $0x8,%esp
  80229d:	ff 75 0c             	pushl  0xc(%ebp)
  8022a0:	6a 58                	push   $0x58
  8022a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a5:	ff d0                	call   *%eax
  8022a7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022aa:	83 ec 08             	sub    $0x8,%esp
  8022ad:	ff 75 0c             	pushl  0xc(%ebp)
  8022b0:	6a 58                	push   $0x58
  8022b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b5:	ff d0                	call   *%eax
  8022b7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022ba:	83 ec 08             	sub    $0x8,%esp
  8022bd:	ff 75 0c             	pushl  0xc(%ebp)
  8022c0:	6a 58                	push   $0x58
  8022c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c5:	ff d0                	call   *%eax
  8022c7:	83 c4 10             	add    $0x10,%esp
			break;
  8022ca:	e9 ce 00 00 00       	jmp    80239d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022cf:	83 ec 08             	sub    $0x8,%esp
  8022d2:	ff 75 0c             	pushl  0xc(%ebp)
  8022d5:	6a 30                	push   $0x30
  8022d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022da:	ff d0                	call   *%eax
  8022dc:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8022df:	83 ec 08             	sub    $0x8,%esp
  8022e2:	ff 75 0c             	pushl  0xc(%ebp)
  8022e5:	6a 78                	push   $0x78
  8022e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ea:	ff d0                	call   *%eax
  8022ec:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8022ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f2:	83 c0 04             	add    $0x4,%eax
  8022f5:	89 45 14             	mov    %eax,0x14(%ebp)
  8022f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8022fb:	83 e8 04             	sub    $0x4,%eax
  8022fe:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802300:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802303:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80230a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802311:	eb 1f                	jmp    802332 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802313:	83 ec 08             	sub    $0x8,%esp
  802316:	ff 75 e8             	pushl  -0x18(%ebp)
  802319:	8d 45 14             	lea    0x14(%ebp),%eax
  80231c:	50                   	push   %eax
  80231d:	e8 e7 fb ff ff       	call   801f09 <getuint>
  802322:	83 c4 10             	add    $0x10,%esp
  802325:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802328:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80232b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802332:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802336:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802339:	83 ec 04             	sub    $0x4,%esp
  80233c:	52                   	push   %edx
  80233d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802340:	50                   	push   %eax
  802341:	ff 75 f4             	pushl  -0xc(%ebp)
  802344:	ff 75 f0             	pushl  -0x10(%ebp)
  802347:	ff 75 0c             	pushl  0xc(%ebp)
  80234a:	ff 75 08             	pushl  0x8(%ebp)
  80234d:	e8 00 fb ff ff       	call   801e52 <printnum>
  802352:	83 c4 20             	add    $0x20,%esp
			break;
  802355:	eb 46                	jmp    80239d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802357:	83 ec 08             	sub    $0x8,%esp
  80235a:	ff 75 0c             	pushl  0xc(%ebp)
  80235d:	53                   	push   %ebx
  80235e:	8b 45 08             	mov    0x8(%ebp),%eax
  802361:	ff d0                	call   *%eax
  802363:	83 c4 10             	add    $0x10,%esp
			break;
  802366:	eb 35                	jmp    80239d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802368:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80236f:	eb 2c                	jmp    80239d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802371:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802378:	eb 23                	jmp    80239d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80237a:	83 ec 08             	sub    $0x8,%esp
  80237d:	ff 75 0c             	pushl  0xc(%ebp)
  802380:	6a 25                	push   $0x25
  802382:	8b 45 08             	mov    0x8(%ebp),%eax
  802385:	ff d0                	call   *%eax
  802387:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80238a:	ff 4d 10             	decl   0x10(%ebp)
  80238d:	eb 03                	jmp    802392 <vprintfmt+0x3c3>
  80238f:	ff 4d 10             	decl   0x10(%ebp)
  802392:	8b 45 10             	mov    0x10(%ebp),%eax
  802395:	48                   	dec    %eax
  802396:	8a 00                	mov    (%eax),%al
  802398:	3c 25                	cmp    $0x25,%al
  80239a:	75 f3                	jne    80238f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80239c:	90                   	nop
		}
	}
  80239d:	e9 35 fc ff ff       	jmp    801fd7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023a2:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023a3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023a6:	5b                   	pop    %ebx
  8023a7:	5e                   	pop    %esi
  8023a8:	5d                   	pop    %ebp
  8023a9:	c3                   	ret    

008023aa <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023aa:	55                   	push   %ebp
  8023ab:	89 e5                	mov    %esp,%ebp
  8023ad:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023b0:	8d 45 10             	lea    0x10(%ebp),%eax
  8023b3:	83 c0 04             	add    $0x4,%eax
  8023b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8023bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8023bf:	50                   	push   %eax
  8023c0:	ff 75 0c             	pushl  0xc(%ebp)
  8023c3:	ff 75 08             	pushl  0x8(%ebp)
  8023c6:	e8 04 fc ff ff       	call   801fcf <vprintfmt>
  8023cb:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023ce:	90                   	nop
  8023cf:	c9                   	leave  
  8023d0:	c3                   	ret    

008023d1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023d1:	55                   	push   %ebp
  8023d2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023d7:	8b 40 08             	mov    0x8(%eax),%eax
  8023da:	8d 50 01             	lea    0x1(%eax),%edx
  8023dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023e0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8023e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023e6:	8b 10                	mov    (%eax),%edx
  8023e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023eb:	8b 40 04             	mov    0x4(%eax),%eax
  8023ee:	39 c2                	cmp    %eax,%edx
  8023f0:	73 12                	jae    802404 <sprintputch+0x33>
		*b->buf++ = ch;
  8023f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f5:	8b 00                	mov    (%eax),%eax
  8023f7:	8d 48 01             	lea    0x1(%eax),%ecx
  8023fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023fd:	89 0a                	mov    %ecx,(%edx)
  8023ff:	8b 55 08             	mov    0x8(%ebp),%edx
  802402:	88 10                	mov    %dl,(%eax)
}
  802404:	90                   	nop
  802405:	5d                   	pop    %ebp
  802406:	c3                   	ret    

00802407 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802407:	55                   	push   %ebp
  802408:	89 e5                	mov    %esp,%ebp
  80240a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80240d:	8b 45 08             	mov    0x8(%ebp),%eax
  802410:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802413:	8b 45 0c             	mov    0xc(%ebp),%eax
  802416:	8d 50 ff             	lea    -0x1(%eax),%edx
  802419:	8b 45 08             	mov    0x8(%ebp),%eax
  80241c:	01 d0                	add    %edx,%eax
  80241e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802421:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802428:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80242c:	74 06                	je     802434 <vsnprintf+0x2d>
  80242e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802432:	7f 07                	jg     80243b <vsnprintf+0x34>
		return -E_INVAL;
  802434:	b8 03 00 00 00       	mov    $0x3,%eax
  802439:	eb 20                	jmp    80245b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80243b:	ff 75 14             	pushl  0x14(%ebp)
  80243e:	ff 75 10             	pushl  0x10(%ebp)
  802441:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802444:	50                   	push   %eax
  802445:	68 d1 23 80 00       	push   $0x8023d1
  80244a:	e8 80 fb ff ff       	call   801fcf <vprintfmt>
  80244f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802452:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802455:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802458:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80245b:	c9                   	leave  
  80245c:	c3                   	ret    

0080245d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80245d:	55                   	push   %ebp
  80245e:	89 e5                	mov    %esp,%ebp
  802460:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802463:	8d 45 10             	lea    0x10(%ebp),%eax
  802466:	83 c0 04             	add    $0x4,%eax
  802469:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80246c:	8b 45 10             	mov    0x10(%ebp),%eax
  80246f:	ff 75 f4             	pushl  -0xc(%ebp)
  802472:	50                   	push   %eax
  802473:	ff 75 0c             	pushl  0xc(%ebp)
  802476:	ff 75 08             	pushl  0x8(%ebp)
  802479:	e8 89 ff ff ff       	call   802407 <vsnprintf>
  80247e:	83 c4 10             	add    $0x10,%esp
  802481:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802484:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802487:	c9                   	leave  
  802488:	c3                   	ret    

00802489 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802489:	55                   	push   %ebp
  80248a:	89 e5                	mov    %esp,%ebp
  80248c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80248f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802496:	eb 06                	jmp    80249e <strlen+0x15>
		n++;
  802498:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80249b:	ff 45 08             	incl   0x8(%ebp)
  80249e:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a1:	8a 00                	mov    (%eax),%al
  8024a3:	84 c0                	test   %al,%al
  8024a5:	75 f1                	jne    802498 <strlen+0xf>
		n++;
	return n;
  8024a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024aa:	c9                   	leave  
  8024ab:	c3                   	ret    

008024ac <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024ac:	55                   	push   %ebp
  8024ad:	89 e5                	mov    %esp,%ebp
  8024af:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024b9:	eb 09                	jmp    8024c4 <strnlen+0x18>
		n++;
  8024bb:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024be:	ff 45 08             	incl   0x8(%ebp)
  8024c1:	ff 4d 0c             	decl   0xc(%ebp)
  8024c4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024c8:	74 09                	je     8024d3 <strnlen+0x27>
  8024ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8024cd:	8a 00                	mov    (%eax),%al
  8024cf:	84 c0                	test   %al,%al
  8024d1:	75 e8                	jne    8024bb <strnlen+0xf>
		n++;
	return n;
  8024d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024d6:	c9                   	leave  
  8024d7:	c3                   	ret    

008024d8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024d8:	55                   	push   %ebp
  8024d9:	89 e5                	mov    %esp,%ebp
  8024db:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024de:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8024e4:	90                   	nop
  8024e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e8:	8d 50 01             	lea    0x1(%eax),%edx
  8024eb:	89 55 08             	mov    %edx,0x8(%ebp)
  8024ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8024f4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8024f7:	8a 12                	mov    (%edx),%dl
  8024f9:	88 10                	mov    %dl,(%eax)
  8024fb:	8a 00                	mov    (%eax),%al
  8024fd:	84 c0                	test   %al,%al
  8024ff:	75 e4                	jne    8024e5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802501:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802504:	c9                   	leave  
  802505:	c3                   	ret    

00802506 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802506:	55                   	push   %ebp
  802507:	89 e5                	mov    %esp,%ebp
  802509:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80250c:	8b 45 08             	mov    0x8(%ebp),%eax
  80250f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802512:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802519:	eb 1f                	jmp    80253a <strncpy+0x34>
		*dst++ = *src;
  80251b:	8b 45 08             	mov    0x8(%ebp),%eax
  80251e:	8d 50 01             	lea    0x1(%eax),%edx
  802521:	89 55 08             	mov    %edx,0x8(%ebp)
  802524:	8b 55 0c             	mov    0xc(%ebp),%edx
  802527:	8a 12                	mov    (%edx),%dl
  802529:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80252b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80252e:	8a 00                	mov    (%eax),%al
  802530:	84 c0                	test   %al,%al
  802532:	74 03                	je     802537 <strncpy+0x31>
			src++;
  802534:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802537:	ff 45 fc             	incl   -0x4(%ebp)
  80253a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80253d:	3b 45 10             	cmp    0x10(%ebp),%eax
  802540:	72 d9                	jb     80251b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802542:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802545:	c9                   	leave  
  802546:	c3                   	ret    

00802547 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802547:	55                   	push   %ebp
  802548:	89 e5                	mov    %esp,%ebp
  80254a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80254d:	8b 45 08             	mov    0x8(%ebp),%eax
  802550:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802553:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802557:	74 30                	je     802589 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802559:	eb 16                	jmp    802571 <strlcpy+0x2a>
			*dst++ = *src++;
  80255b:	8b 45 08             	mov    0x8(%ebp),%eax
  80255e:	8d 50 01             	lea    0x1(%eax),%edx
  802561:	89 55 08             	mov    %edx,0x8(%ebp)
  802564:	8b 55 0c             	mov    0xc(%ebp),%edx
  802567:	8d 4a 01             	lea    0x1(%edx),%ecx
  80256a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80256d:	8a 12                	mov    (%edx),%dl
  80256f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802571:	ff 4d 10             	decl   0x10(%ebp)
  802574:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802578:	74 09                	je     802583 <strlcpy+0x3c>
  80257a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80257d:	8a 00                	mov    (%eax),%al
  80257f:	84 c0                	test   %al,%al
  802581:	75 d8                	jne    80255b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802583:	8b 45 08             	mov    0x8(%ebp),%eax
  802586:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802589:	8b 55 08             	mov    0x8(%ebp),%edx
  80258c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80258f:	29 c2                	sub    %eax,%edx
  802591:	89 d0                	mov    %edx,%eax
}
  802593:	c9                   	leave  
  802594:	c3                   	ret    

00802595 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802595:	55                   	push   %ebp
  802596:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802598:	eb 06                	jmp    8025a0 <strcmp+0xb>
		p++, q++;
  80259a:	ff 45 08             	incl   0x8(%ebp)
  80259d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a3:	8a 00                	mov    (%eax),%al
  8025a5:	84 c0                	test   %al,%al
  8025a7:	74 0e                	je     8025b7 <strcmp+0x22>
  8025a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ac:	8a 10                	mov    (%eax),%dl
  8025ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025b1:	8a 00                	mov    (%eax),%al
  8025b3:	38 c2                	cmp    %al,%dl
  8025b5:	74 e3                	je     80259a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ba:	8a 00                	mov    (%eax),%al
  8025bc:	0f b6 d0             	movzbl %al,%edx
  8025bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025c2:	8a 00                	mov    (%eax),%al
  8025c4:	0f b6 c0             	movzbl %al,%eax
  8025c7:	29 c2                	sub    %eax,%edx
  8025c9:	89 d0                	mov    %edx,%eax
}
  8025cb:	5d                   	pop    %ebp
  8025cc:	c3                   	ret    

008025cd <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025cd:	55                   	push   %ebp
  8025ce:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025d0:	eb 09                	jmp    8025db <strncmp+0xe>
		n--, p++, q++;
  8025d2:	ff 4d 10             	decl   0x10(%ebp)
  8025d5:	ff 45 08             	incl   0x8(%ebp)
  8025d8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025df:	74 17                	je     8025f8 <strncmp+0x2b>
  8025e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e4:	8a 00                	mov    (%eax),%al
  8025e6:	84 c0                	test   %al,%al
  8025e8:	74 0e                	je     8025f8 <strncmp+0x2b>
  8025ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ed:	8a 10                	mov    (%eax),%dl
  8025ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f2:	8a 00                	mov    (%eax),%al
  8025f4:	38 c2                	cmp    %al,%dl
  8025f6:	74 da                	je     8025d2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8025f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025fc:	75 07                	jne    802605 <strncmp+0x38>
		return 0;
  8025fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802603:	eb 14                	jmp    802619 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802605:	8b 45 08             	mov    0x8(%ebp),%eax
  802608:	8a 00                	mov    (%eax),%al
  80260a:	0f b6 d0             	movzbl %al,%edx
  80260d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802610:	8a 00                	mov    (%eax),%al
  802612:	0f b6 c0             	movzbl %al,%eax
  802615:	29 c2                	sub    %eax,%edx
  802617:	89 d0                	mov    %edx,%eax
}
  802619:	5d                   	pop    %ebp
  80261a:	c3                   	ret    

0080261b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80261b:	55                   	push   %ebp
  80261c:	89 e5                	mov    %esp,%ebp
  80261e:	83 ec 04             	sub    $0x4,%esp
  802621:	8b 45 0c             	mov    0xc(%ebp),%eax
  802624:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802627:	eb 12                	jmp    80263b <strchr+0x20>
		if (*s == c)
  802629:	8b 45 08             	mov    0x8(%ebp),%eax
  80262c:	8a 00                	mov    (%eax),%al
  80262e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802631:	75 05                	jne    802638 <strchr+0x1d>
			return (char *) s;
  802633:	8b 45 08             	mov    0x8(%ebp),%eax
  802636:	eb 11                	jmp    802649 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802638:	ff 45 08             	incl   0x8(%ebp)
  80263b:	8b 45 08             	mov    0x8(%ebp),%eax
  80263e:	8a 00                	mov    (%eax),%al
  802640:	84 c0                	test   %al,%al
  802642:	75 e5                	jne    802629 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802644:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802649:	c9                   	leave  
  80264a:	c3                   	ret    

0080264b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80264b:	55                   	push   %ebp
  80264c:	89 e5                	mov    %esp,%ebp
  80264e:	83 ec 04             	sub    $0x4,%esp
  802651:	8b 45 0c             	mov    0xc(%ebp),%eax
  802654:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802657:	eb 0d                	jmp    802666 <strfind+0x1b>
		if (*s == c)
  802659:	8b 45 08             	mov    0x8(%ebp),%eax
  80265c:	8a 00                	mov    (%eax),%al
  80265e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802661:	74 0e                	je     802671 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802663:	ff 45 08             	incl   0x8(%ebp)
  802666:	8b 45 08             	mov    0x8(%ebp),%eax
  802669:	8a 00                	mov    (%eax),%al
  80266b:	84 c0                	test   %al,%al
  80266d:	75 ea                	jne    802659 <strfind+0xe>
  80266f:	eb 01                	jmp    802672 <strfind+0x27>
		if (*s == c)
			break;
  802671:	90                   	nop
	return (char *) s;
  802672:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802675:	c9                   	leave  
  802676:	c3                   	ret    

00802677 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802677:	55                   	push   %ebp
  802678:	89 e5                	mov    %esp,%ebp
  80267a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80267d:	8b 45 08             	mov    0x8(%ebp),%eax
  802680:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802683:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802687:	76 63                	jbe    8026ec <memset+0x75>
		uint64 data_block = c;
  802689:	8b 45 0c             	mov    0xc(%ebp),%eax
  80268c:	99                   	cltd   
  80268d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802690:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802693:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802696:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802699:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80269d:	c1 e0 08             	shl    $0x8,%eax
  8026a0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026a3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ac:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026b0:	c1 e0 10             	shl    $0x10,%eax
  8026b3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026b6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026bf:	89 c2                	mov    %eax,%edx
  8026c1:	b8 00 00 00 00       	mov    $0x0,%eax
  8026c6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026c9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026cc:	eb 18                	jmp    8026e6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026ce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026d1:	8d 41 08             	lea    0x8(%ecx),%eax
  8026d4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026dd:	89 01                	mov    %eax,(%ecx)
  8026df:	89 51 04             	mov    %edx,0x4(%ecx)
  8026e2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8026e6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026ea:	77 e2                	ja     8026ce <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8026ec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026f0:	74 23                	je     802715 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8026f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026f5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8026f8:	eb 0e                	jmp    802708 <memset+0x91>
			*p8++ = (uint8)c;
  8026fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8026fd:	8d 50 01             	lea    0x1(%eax),%edx
  802700:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802703:	8b 55 0c             	mov    0xc(%ebp),%edx
  802706:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802708:	8b 45 10             	mov    0x10(%ebp),%eax
  80270b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80270e:	89 55 10             	mov    %edx,0x10(%ebp)
  802711:	85 c0                	test   %eax,%eax
  802713:	75 e5                	jne    8026fa <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802715:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802718:	c9                   	leave  
  802719:	c3                   	ret    

0080271a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80271a:	55                   	push   %ebp
  80271b:	89 e5                	mov    %esp,%ebp
  80271d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802720:	8b 45 0c             	mov    0xc(%ebp),%eax
  802723:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802726:	8b 45 08             	mov    0x8(%ebp),%eax
  802729:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80272c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802730:	76 24                	jbe    802756 <memcpy+0x3c>
		while(n >= 8){
  802732:	eb 1c                	jmp    802750 <memcpy+0x36>
			*d64 = *s64;
  802734:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802737:	8b 50 04             	mov    0x4(%eax),%edx
  80273a:	8b 00                	mov    (%eax),%eax
  80273c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80273f:	89 01                	mov    %eax,(%ecx)
  802741:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802744:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802748:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80274c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802750:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802754:	77 de                	ja     802734 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802756:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80275a:	74 31                	je     80278d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80275c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80275f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802762:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802765:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802768:	eb 16                	jmp    802780 <memcpy+0x66>
			*d8++ = *s8++;
  80276a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80276d:	8d 50 01             	lea    0x1(%eax),%edx
  802770:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802773:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802776:	8d 4a 01             	lea    0x1(%edx),%ecx
  802779:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80277c:	8a 12                	mov    (%edx),%dl
  80277e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802780:	8b 45 10             	mov    0x10(%ebp),%eax
  802783:	8d 50 ff             	lea    -0x1(%eax),%edx
  802786:	89 55 10             	mov    %edx,0x10(%ebp)
  802789:	85 c0                	test   %eax,%eax
  80278b:	75 dd                	jne    80276a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80278d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802790:	c9                   	leave  
  802791:	c3                   	ret    

00802792 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802792:	55                   	push   %ebp
  802793:	89 e5                	mov    %esp,%ebp
  802795:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802798:	8b 45 0c             	mov    0xc(%ebp),%eax
  80279b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80279e:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027a7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027aa:	73 50                	jae    8027fc <memmove+0x6a>
  8027ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027af:	8b 45 10             	mov    0x10(%ebp),%eax
  8027b2:	01 d0                	add    %edx,%eax
  8027b4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027b7:	76 43                	jbe    8027fc <memmove+0x6a>
		s += n;
  8027b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8027bc:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027c5:	eb 10                	jmp    8027d7 <memmove+0x45>
			*--d = *--s;
  8027c7:	ff 4d f8             	decl   -0x8(%ebp)
  8027ca:	ff 4d fc             	decl   -0x4(%ebp)
  8027cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d0:	8a 10                	mov    (%eax),%dl
  8027d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027d5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8027da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8027e0:	85 c0                	test   %eax,%eax
  8027e2:	75 e3                	jne    8027c7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8027e4:	eb 23                	jmp    802809 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8027e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027e9:	8d 50 01             	lea    0x1(%eax),%edx
  8027ec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027f2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027f5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8027f8:	8a 12                	mov    (%edx),%dl
  8027fa:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8027fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ff:	8d 50 ff             	lea    -0x1(%eax),%edx
  802802:	89 55 10             	mov    %edx,0x10(%ebp)
  802805:	85 c0                	test   %eax,%eax
  802807:	75 dd                	jne    8027e6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802809:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80280c:	c9                   	leave  
  80280d:	c3                   	ret    

0080280e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80280e:	55                   	push   %ebp
  80280f:	89 e5                	mov    %esp,%ebp
  802811:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802814:	8b 45 08             	mov    0x8(%ebp),%eax
  802817:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80281a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80281d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802820:	eb 2a                	jmp    80284c <memcmp+0x3e>
		if (*s1 != *s2)
  802822:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802825:	8a 10                	mov    (%eax),%dl
  802827:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80282a:	8a 00                	mov    (%eax),%al
  80282c:	38 c2                	cmp    %al,%dl
  80282e:	74 16                	je     802846 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802830:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802833:	8a 00                	mov    (%eax),%al
  802835:	0f b6 d0             	movzbl %al,%edx
  802838:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80283b:	8a 00                	mov    (%eax),%al
  80283d:	0f b6 c0             	movzbl %al,%eax
  802840:	29 c2                	sub    %eax,%edx
  802842:	89 d0                	mov    %edx,%eax
  802844:	eb 18                	jmp    80285e <memcmp+0x50>
		s1++, s2++;
  802846:	ff 45 fc             	incl   -0x4(%ebp)
  802849:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80284c:	8b 45 10             	mov    0x10(%ebp),%eax
  80284f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802852:	89 55 10             	mov    %edx,0x10(%ebp)
  802855:	85 c0                	test   %eax,%eax
  802857:	75 c9                	jne    802822 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802859:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
  802863:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802866:	8b 55 08             	mov    0x8(%ebp),%edx
  802869:	8b 45 10             	mov    0x10(%ebp),%eax
  80286c:	01 d0                	add    %edx,%eax
  80286e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802871:	eb 15                	jmp    802888 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802873:	8b 45 08             	mov    0x8(%ebp),%eax
  802876:	8a 00                	mov    (%eax),%al
  802878:	0f b6 d0             	movzbl %al,%edx
  80287b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80287e:	0f b6 c0             	movzbl %al,%eax
  802881:	39 c2                	cmp    %eax,%edx
  802883:	74 0d                	je     802892 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802885:	ff 45 08             	incl   0x8(%ebp)
  802888:	8b 45 08             	mov    0x8(%ebp),%eax
  80288b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80288e:	72 e3                	jb     802873 <memfind+0x13>
  802890:	eb 01                	jmp    802893 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802892:	90                   	nop
	return (void *) s;
  802893:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802896:	c9                   	leave  
  802897:	c3                   	ret    

00802898 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802898:	55                   	push   %ebp
  802899:	89 e5                	mov    %esp,%ebp
  80289b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80289e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028a5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028ac:	eb 03                	jmp    8028b1 <strtol+0x19>
		s++;
  8028ae:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b4:	8a 00                	mov    (%eax),%al
  8028b6:	3c 20                	cmp    $0x20,%al
  8028b8:	74 f4                	je     8028ae <strtol+0x16>
  8028ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bd:	8a 00                	mov    (%eax),%al
  8028bf:	3c 09                	cmp    $0x9,%al
  8028c1:	74 eb                	je     8028ae <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c6:	8a 00                	mov    (%eax),%al
  8028c8:	3c 2b                	cmp    $0x2b,%al
  8028ca:	75 05                	jne    8028d1 <strtol+0x39>
		s++;
  8028cc:	ff 45 08             	incl   0x8(%ebp)
  8028cf:	eb 13                	jmp    8028e4 <strtol+0x4c>
	else if (*s == '-')
  8028d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d4:	8a 00                	mov    (%eax),%al
  8028d6:	3c 2d                	cmp    $0x2d,%al
  8028d8:	75 0a                	jne    8028e4 <strtol+0x4c>
		s++, neg = 1;
  8028da:	ff 45 08             	incl   0x8(%ebp)
  8028dd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8028e4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028e8:	74 06                	je     8028f0 <strtol+0x58>
  8028ea:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8028ee:	75 20                	jne    802910 <strtol+0x78>
  8028f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f3:	8a 00                	mov    (%eax),%al
  8028f5:	3c 30                	cmp    $0x30,%al
  8028f7:	75 17                	jne    802910 <strtol+0x78>
  8028f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028fc:	40                   	inc    %eax
  8028fd:	8a 00                	mov    (%eax),%al
  8028ff:	3c 78                	cmp    $0x78,%al
  802901:	75 0d                	jne    802910 <strtol+0x78>
		s += 2, base = 16;
  802903:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802907:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80290e:	eb 28                	jmp    802938 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802910:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802914:	75 15                	jne    80292b <strtol+0x93>
  802916:	8b 45 08             	mov    0x8(%ebp),%eax
  802919:	8a 00                	mov    (%eax),%al
  80291b:	3c 30                	cmp    $0x30,%al
  80291d:	75 0c                	jne    80292b <strtol+0x93>
		s++, base = 8;
  80291f:	ff 45 08             	incl   0x8(%ebp)
  802922:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802929:	eb 0d                	jmp    802938 <strtol+0xa0>
	else if (base == 0)
  80292b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80292f:	75 07                	jne    802938 <strtol+0xa0>
		base = 10;
  802931:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802938:	8b 45 08             	mov    0x8(%ebp),%eax
  80293b:	8a 00                	mov    (%eax),%al
  80293d:	3c 2f                	cmp    $0x2f,%al
  80293f:	7e 19                	jle    80295a <strtol+0xc2>
  802941:	8b 45 08             	mov    0x8(%ebp),%eax
  802944:	8a 00                	mov    (%eax),%al
  802946:	3c 39                	cmp    $0x39,%al
  802948:	7f 10                	jg     80295a <strtol+0xc2>
			dig = *s - '0';
  80294a:	8b 45 08             	mov    0x8(%ebp),%eax
  80294d:	8a 00                	mov    (%eax),%al
  80294f:	0f be c0             	movsbl %al,%eax
  802952:	83 e8 30             	sub    $0x30,%eax
  802955:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802958:	eb 42                	jmp    80299c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80295a:	8b 45 08             	mov    0x8(%ebp),%eax
  80295d:	8a 00                	mov    (%eax),%al
  80295f:	3c 60                	cmp    $0x60,%al
  802961:	7e 19                	jle    80297c <strtol+0xe4>
  802963:	8b 45 08             	mov    0x8(%ebp),%eax
  802966:	8a 00                	mov    (%eax),%al
  802968:	3c 7a                	cmp    $0x7a,%al
  80296a:	7f 10                	jg     80297c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80296c:	8b 45 08             	mov    0x8(%ebp),%eax
  80296f:	8a 00                	mov    (%eax),%al
  802971:	0f be c0             	movsbl %al,%eax
  802974:	83 e8 57             	sub    $0x57,%eax
  802977:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80297a:	eb 20                	jmp    80299c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80297c:	8b 45 08             	mov    0x8(%ebp),%eax
  80297f:	8a 00                	mov    (%eax),%al
  802981:	3c 40                	cmp    $0x40,%al
  802983:	7e 39                	jle    8029be <strtol+0x126>
  802985:	8b 45 08             	mov    0x8(%ebp),%eax
  802988:	8a 00                	mov    (%eax),%al
  80298a:	3c 5a                	cmp    $0x5a,%al
  80298c:	7f 30                	jg     8029be <strtol+0x126>
			dig = *s - 'A' + 10;
  80298e:	8b 45 08             	mov    0x8(%ebp),%eax
  802991:	8a 00                	mov    (%eax),%al
  802993:	0f be c0             	movsbl %al,%eax
  802996:	83 e8 37             	sub    $0x37,%eax
  802999:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80299c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80299f:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029a2:	7d 19                	jge    8029bd <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029a4:	ff 45 08             	incl   0x8(%ebp)
  8029a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029aa:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029ae:	89 c2                	mov    %eax,%edx
  8029b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b3:	01 d0                	add    %edx,%eax
  8029b5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029b8:	e9 7b ff ff ff       	jmp    802938 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029bd:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029c2:	74 08                	je     8029cc <strtol+0x134>
		*endptr = (char *) s;
  8029c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8029ca:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029cc:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029d0:	74 07                	je     8029d9 <strtol+0x141>
  8029d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029d5:	f7 d8                	neg    %eax
  8029d7:	eb 03                	jmp    8029dc <strtol+0x144>
  8029d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029dc:	c9                   	leave  
  8029dd:	c3                   	ret    

008029de <ltostr>:

void
ltostr(long value, char *str)
{
  8029de:	55                   	push   %ebp
  8029df:	89 e5                	mov    %esp,%ebp
  8029e1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8029e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8029eb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8029f2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029f6:	79 13                	jns    802a0b <ltostr+0x2d>
	{
		neg = 1;
  8029f8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8029ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a02:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a05:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a08:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a13:	99                   	cltd   
  802a14:	f7 f9                	idiv   %ecx
  802a16:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a19:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1c:	8d 50 01             	lea    0x1(%eax),%edx
  802a1f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a22:	89 c2                	mov    %eax,%edx
  802a24:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a27:	01 d0                	add    %edx,%eax
  802a29:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a2c:	83 c2 30             	add    $0x30,%edx
  802a2f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a31:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a34:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a39:	f7 e9                	imul   %ecx
  802a3b:	c1 fa 02             	sar    $0x2,%edx
  802a3e:	89 c8                	mov    %ecx,%eax
  802a40:	c1 f8 1f             	sar    $0x1f,%eax
  802a43:	29 c2                	sub    %eax,%edx
  802a45:	89 d0                	mov    %edx,%eax
  802a47:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a4a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a4e:	75 bb                	jne    802a0b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a50:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a57:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a5a:	48                   	dec    %eax
  802a5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a5e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a62:	74 3d                	je     802aa1 <ltostr+0xc3>
		start = 1 ;
  802a64:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a6b:	eb 34                	jmp    802aa1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a6d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a70:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a73:	01 d0                	add    %edx,%eax
  802a75:	8a 00                	mov    (%eax),%al
  802a77:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a80:	01 c2                	add    %eax,%edx
  802a82:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802a85:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a88:	01 c8                	add    %ecx,%eax
  802a8a:	8a 00                	mov    (%eax),%al
  802a8c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802a8e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a91:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a94:	01 c2                	add    %eax,%edx
  802a96:	8a 45 eb             	mov    -0x15(%ebp),%al
  802a99:	88 02                	mov    %al,(%edx)
		start++ ;
  802a9b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802a9e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802aa1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802aa7:	7c c4                	jl     802a6d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802aa9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802aac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aaf:	01 d0                	add    %edx,%eax
  802ab1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ab4:	90                   	nop
  802ab5:	c9                   	leave  
  802ab6:	c3                   	ret    

00802ab7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ab7:	55                   	push   %ebp
  802ab8:	89 e5                	mov    %esp,%ebp
  802aba:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802abd:	ff 75 08             	pushl  0x8(%ebp)
  802ac0:	e8 c4 f9 ff ff       	call   802489 <strlen>
  802ac5:	83 c4 04             	add    $0x4,%esp
  802ac8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802acb:	ff 75 0c             	pushl  0xc(%ebp)
  802ace:	e8 b6 f9 ff ff       	call   802489 <strlen>
  802ad3:	83 c4 04             	add    $0x4,%esp
  802ad6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802ad9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802ae0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802ae7:	eb 17                	jmp    802b00 <strcconcat+0x49>
		final[s] = str1[s] ;
  802ae9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aec:	8b 45 10             	mov    0x10(%ebp),%eax
  802aef:	01 c2                	add    %eax,%edx
  802af1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802af4:	8b 45 08             	mov    0x8(%ebp),%eax
  802af7:	01 c8                	add    %ecx,%eax
  802af9:	8a 00                	mov    (%eax),%al
  802afb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802afd:	ff 45 fc             	incl   -0x4(%ebp)
  802b00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b03:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b06:	7c e1                	jl     802ae9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b08:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b0f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b16:	eb 1f                	jmp    802b37 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b1b:	8d 50 01             	lea    0x1(%eax),%edx
  802b1e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b21:	89 c2                	mov    %eax,%edx
  802b23:	8b 45 10             	mov    0x10(%ebp),%eax
  802b26:	01 c2                	add    %eax,%edx
  802b28:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b2e:	01 c8                	add    %ecx,%eax
  802b30:	8a 00                	mov    (%eax),%al
  802b32:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b34:	ff 45 f8             	incl   -0x8(%ebp)
  802b37:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b3a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b3d:	7c d9                	jl     802b18 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b3f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b42:	8b 45 10             	mov    0x10(%ebp),%eax
  802b45:	01 d0                	add    %edx,%eax
  802b47:	c6 00 00             	movb   $0x0,(%eax)
}
  802b4a:	90                   	nop
  802b4b:	c9                   	leave  
  802b4c:	c3                   	ret    

00802b4d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b4d:	55                   	push   %ebp
  802b4e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b50:	8b 45 14             	mov    0x14(%ebp),%eax
  802b53:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b59:	8b 45 14             	mov    0x14(%ebp),%eax
  802b5c:	8b 00                	mov    (%eax),%eax
  802b5e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b65:	8b 45 10             	mov    0x10(%ebp),%eax
  802b68:	01 d0                	add    %edx,%eax
  802b6a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b70:	eb 0c                	jmp    802b7e <strsplit+0x31>
			*string++ = 0;
  802b72:	8b 45 08             	mov    0x8(%ebp),%eax
  802b75:	8d 50 01             	lea    0x1(%eax),%edx
  802b78:	89 55 08             	mov    %edx,0x8(%ebp)
  802b7b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b81:	8a 00                	mov    (%eax),%al
  802b83:	84 c0                	test   %al,%al
  802b85:	74 18                	je     802b9f <strsplit+0x52>
  802b87:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8a:	8a 00                	mov    (%eax),%al
  802b8c:	0f be c0             	movsbl %al,%eax
  802b8f:	50                   	push   %eax
  802b90:	ff 75 0c             	pushl  0xc(%ebp)
  802b93:	e8 83 fa ff ff       	call   80261b <strchr>
  802b98:	83 c4 08             	add    $0x8,%esp
  802b9b:	85 c0                	test   %eax,%eax
  802b9d:	75 d3                	jne    802b72 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba2:	8a 00                	mov    (%eax),%al
  802ba4:	84 c0                	test   %al,%al
  802ba6:	74 5a                	je     802c02 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ba8:	8b 45 14             	mov    0x14(%ebp),%eax
  802bab:	8b 00                	mov    (%eax),%eax
  802bad:	83 f8 0f             	cmp    $0xf,%eax
  802bb0:	75 07                	jne    802bb9 <strsplit+0x6c>
		{
			return 0;
  802bb2:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb7:	eb 66                	jmp    802c1f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bb9:	8b 45 14             	mov    0x14(%ebp),%eax
  802bbc:	8b 00                	mov    (%eax),%eax
  802bbe:	8d 48 01             	lea    0x1(%eax),%ecx
  802bc1:	8b 55 14             	mov    0x14(%ebp),%edx
  802bc4:	89 0a                	mov    %ecx,(%edx)
  802bc6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bcd:	8b 45 10             	mov    0x10(%ebp),%eax
  802bd0:	01 c2                	add    %eax,%edx
  802bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bd7:	eb 03                	jmp    802bdc <strsplit+0x8f>
			string++;
  802bd9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  802bdf:	8a 00                	mov    (%eax),%al
  802be1:	84 c0                	test   %al,%al
  802be3:	74 8b                	je     802b70 <strsplit+0x23>
  802be5:	8b 45 08             	mov    0x8(%ebp),%eax
  802be8:	8a 00                	mov    (%eax),%al
  802bea:	0f be c0             	movsbl %al,%eax
  802bed:	50                   	push   %eax
  802bee:	ff 75 0c             	pushl  0xc(%ebp)
  802bf1:	e8 25 fa ff ff       	call   80261b <strchr>
  802bf6:	83 c4 08             	add    $0x8,%esp
  802bf9:	85 c0                	test   %eax,%eax
  802bfb:	74 dc                	je     802bd9 <strsplit+0x8c>
			string++;
	}
  802bfd:	e9 6e ff ff ff       	jmp    802b70 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c02:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c03:	8b 45 14             	mov    0x14(%ebp),%eax
  802c06:	8b 00                	mov    (%eax),%eax
  802c08:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c0f:	8b 45 10             	mov    0x10(%ebp),%eax
  802c12:	01 d0                	add    %edx,%eax
  802c14:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c1a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c1f:	c9                   	leave  
  802c20:	c3                   	ret    

00802c21 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c21:	55                   	push   %ebp
  802c22:	89 e5                	mov    %esp,%ebp
  802c24:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c27:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c2d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c34:	eb 4a                	jmp    802c80 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c39:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3c:	01 c2                	add    %eax,%edx
  802c3e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c44:	01 c8                	add    %ecx,%eax
  802c46:	8a 00                	mov    (%eax),%al
  802c48:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c4a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c50:	01 d0                	add    %edx,%eax
  802c52:	8a 00                	mov    (%eax),%al
  802c54:	3c 40                	cmp    $0x40,%al
  802c56:	7e 25                	jle    802c7d <str2lower+0x5c>
  802c58:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c5e:	01 d0                	add    %edx,%eax
  802c60:	8a 00                	mov    (%eax),%al
  802c62:	3c 5a                	cmp    $0x5a,%al
  802c64:	7f 17                	jg     802c7d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c66:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c69:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6c:	01 d0                	add    %edx,%eax
  802c6e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c71:	8b 55 08             	mov    0x8(%ebp),%edx
  802c74:	01 ca                	add    %ecx,%edx
  802c76:	8a 12                	mov    (%edx),%dl
  802c78:	83 c2 20             	add    $0x20,%edx
  802c7b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c7d:	ff 45 fc             	incl   -0x4(%ebp)
  802c80:	ff 75 0c             	pushl  0xc(%ebp)
  802c83:	e8 01 f8 ff ff       	call   802489 <strlen>
  802c88:	83 c4 04             	add    $0x4,%esp
  802c8b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802c8e:	7f a6                	jg     802c36 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802c90:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c93:	c9                   	leave  
  802c94:	c3                   	ret    

00802c95 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802c95:	55                   	push   %ebp
  802c96:	89 e5                	mov    %esp,%ebp
  802c98:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802c9b:	a1 10 60 80 00       	mov    0x806010,%eax
  802ca0:	85 c0                	test   %eax,%eax
  802ca2:	74 2d                	je     802cd1 <uheap_init+0x3c>
	{
		buddy_init();
  802ca4:	e8 42 0c 00 00       	call   8038eb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ca9:	e8 ec 0a 00 00       	call   80379a <sys_get_uheap_strategy>
  802cae:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802cb3:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802cba:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cbd:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802cc4:	00 00 80 
		__firstTimeFlag = 0;
  802cc7:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802cce:	00 00 00 
	}
}
  802cd1:	90                   	nop
  802cd2:	c9                   	leave  
  802cd3:	c3                   	ret    

00802cd4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802cd4:	55                   	push   %ebp
  802cd5:	89 e5                	mov    %esp,%ebp
  802cd7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802cda:	8b 45 08             	mov    0x8(%ebp),%eax
  802cdd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802ce0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ce3:	05 00 00 00 80       	add    $0x80000000,%eax
  802ce8:	c1 e8 0c             	shr    $0xc,%eax
  802ceb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802cee:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cf1:	c9                   	leave  
  802cf2:	c3                   	ret    

00802cf3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802cf3:	55                   	push   %ebp
  802cf4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802cf6:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf9:	05 00 00 08 00       	add    $0x80000,%eax
  802cfe:	c1 e0 0c             	shl    $0xc,%eax
}
  802d01:	5d                   	pop    %ebp
  802d02:	c3                   	ret    

00802d03 <uremgap>:

void uremgap(uint32 curgap)
{
  802d03:	55                   	push   %ebp
  802d04:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802d06:	8b 45 08             	mov    0x8(%ebp),%eax
  802d09:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d10:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d15:	74 1d                	je     802d34 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802d17:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d21:	8b 55 08             	mov    0x8(%ebp),%edx
  802d24:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802d2b:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802d32:	eb 0f                	jmp    802d43 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802d34:	8b 45 08             	mov    0x8(%ebp),%eax
  802d37:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d3e:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802d43:	8b 45 08             	mov    0x8(%ebp),%eax
  802d46:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d4d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d52:	74 1d                	je     802d71 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802d54:	8b 45 08             	mov    0x8(%ebp),%eax
  802d57:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d5e:	8b 55 08             	mov    0x8(%ebp),%edx
  802d61:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802d68:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802d6f:	eb 0f                	jmp    802d80 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802d71:	8b 45 08             	mov    0x8(%ebp),%eax
  802d74:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d7b:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802d80:	8b 45 08             	mov    0x8(%ebp),%eax
  802d83:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802d8a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802d98:	00 00 00 a0 
}
  802d9c:	90                   	nop
  802d9d:	5d                   	pop    %ebp
  802d9e:	c3                   	ret    

00802d9f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802d9f:	55                   	push   %ebp
  802da0:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802da2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802da5:	8b 55 08             	mov    0x8(%ebp),%edx
  802da8:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802daf:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802db6:	75 1a                	jne    802dd2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802db8:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802dbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc1:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802dc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dcb:	a3 08 60 80 00       	mov    %eax,0x806008
  802dd0:	eb 21                	jmp    802df3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd5:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802ddc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ddf:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802de6:	8b 45 08             	mov    0x8(%ebp),%eax
  802de9:	8b 55 0c             	mov    0xc(%ebp),%edx
  802dec:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df6:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802dfd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e02:	74 16                	je     802e1a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e07:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e11:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802e18:	eb 08                	jmp    802e22 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e1d:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802e22:	90                   	nop
  802e23:	5d                   	pop    %ebp
  802e24:	c3                   	ret    

00802e25 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e25:	55                   	push   %ebp
  802e26:	89 e5                	mov    %esp,%ebp
  802e28:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802e2b:	83 ec 0c             	sub    $0xc,%esp
  802e2e:	68 00 10 00 00       	push   $0x1000
  802e33:	e8 6a 00 00 00       	call   802ea2 <malloc>
  802e38:	83 c4 10             	add    $0x10,%esp
  802e3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802e3e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e42:	75 07                	jne    802e4b <create_buddy_space+0x26>
  802e44:	b8 00 00 00 00       	mov    $0x0,%eax
  802e49:	eb 22                	jmp    802e6d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802e4b:	83 ec 0c             	sub    $0xc,%esp
  802e4e:	ff 75 f4             	pushl  -0xc(%ebp)
  802e51:	e8 7e fe ff ff       	call   802cd4 <ugetindex>
  802e56:	83 c4 10             	add    $0x10,%esp
  802e59:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802e5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5f:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802e66:	01 00 00 00 
	return va;
  802e6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e6d:	c9                   	leave  
  802e6e:	c3                   	ret    

00802e6f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e6f:	55                   	push   %ebp
  802e70:	89 e5                	mov    %esp,%ebp
  802e72:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802e75:	ff 75 08             	pushl  0x8(%ebp)
  802e78:	e8 57 fe ff ff       	call   802cd4 <ugetindex>
  802e7d:	83 c4 04             	add    $0x4,%esp
  802e80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802e83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e86:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  802e8d:	00 00 00 00 
	free(va);
  802e91:	83 ec 0c             	sub    $0xc,%esp
  802e94:	ff 75 08             	pushl  0x8(%ebp)
  802e97:	e8 4c 02 00 00       	call   8030e8 <free>
  802e9c:	83 c4 10             	add    $0x10,%esp
}
  802e9f:	90                   	nop
  802ea0:	c9                   	leave  
  802ea1:	c3                   	ret    

00802ea2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802ea2:	55                   	push   %ebp
  802ea3:	89 e5                	mov    %esp,%ebp
  802ea5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802ea8:	e8 e8 fd ff ff       	call   802c95 <uheap_init>
	if (size == 0) return NULL ;
  802ead:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802eb1:	75 0a                	jne    802ebd <malloc+0x1b>
  802eb3:	b8 00 00 00 00       	mov    $0x0,%eax
  802eb8:	e9 29 02 00 00       	jmp    8030e6 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802ebd:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802ec4:	77 13                	ja     802ed9 <malloc+0x37>
  802ec6:	83 ec 0c             	sub    $0xc,%esp
  802ec9:	ff 75 08             	pushl  0x8(%ebp)
  802ecc:	e8 d4 0a 00 00       	call   8039a5 <alloc_block>
  802ed1:	83 c4 10             	add    $0x10,%esp
  802ed4:	e9 0d 02 00 00       	jmp    8030e6 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802ed9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802ee0:	76 0a                	jbe    802eec <malloc+0x4a>
  802ee2:	b8 00 00 00 00       	mov    $0x0,%eax
  802ee7:	e9 fa 01 00 00       	jmp    8030e6 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802eec:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802ef3:	8b 55 08             	mov    0x8(%ebp),%edx
  802ef6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef9:	01 d0                	add    %edx,%eax
  802efb:	48                   	dec    %eax
  802efc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802eff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f02:	ba 00 00 00 00       	mov    $0x0,%edx
  802f07:	f7 75 ec             	divl   -0x14(%ebp)
  802f0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0d:	29 d0                	sub    %edx,%eax
  802f0f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802f12:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f19:	a1 08 60 80 00       	mov    0x806008,%eax
  802f1e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f21:	eb 4b                	jmp    802f6e <malloc+0xcc>
	{
		if(usz[cur] == size){
  802f23:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f26:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f2d:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f30:	75 08                	jne    802f3a <malloc+0x98>
			mx = cur;
  802f32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802f38:	eb 3d                	jmp    802f77 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802f3a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f41:	74 18                	je     802f5b <malloc+0xb9>
  802f43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f46:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  802f4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f50:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f57:	39 c2                	cmp    %eax,%edx
  802f59:	73 06                	jae    802f61 <malloc+0xbf>
  802f5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f64:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f6e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802f75:	75 ac                	jne    802f23 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802f77:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f7e:	0f 84 a3 00 00 00    	je     803027 <malloc+0x185>
  802f84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f87:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f8e:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f91:	0f 86 90 00 00 00    	jbe    803027 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802f97:	83 ec 0c             	sub    $0xc,%esp
  802f9a:	ff 75 f0             	pushl  -0x10(%ebp)
  802f9d:	e8 51 fd ff ff       	call   802cf3 <ugetaddr>
  802fa2:	83 c4 10             	add    $0x10,%esp
  802fa5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802fa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fab:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802fb2:	2b 45 08             	sub    0x8(%ebp),%eax
  802fb5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbb:	c1 e8 0c             	shr    $0xc,%eax
  802fbe:	89 c2                	mov    %eax,%edx
  802fc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc3:	01 d0                	add    %edx,%eax
  802fc5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802fc8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fcb:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802fd2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802fd5:	83 ec 0c             	sub    $0xc,%esp
  802fd8:	ff 75 f0             	pushl  -0x10(%ebp)
  802fdb:	e8 23 fd ff ff       	call   802d03 <uremgap>
  802fe0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802fe3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe6:	8b 55 08             	mov    0x8(%ebp),%edx
  802fe9:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  802ff0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ff3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ff6:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  802ffd:	83 ec 08             	sub    $0x8,%esp
  803000:	ff 75 dc             	pushl  -0x24(%ebp)
  803003:	ff 75 d8             	pushl  -0x28(%ebp)
  803006:	e8 94 fd ff ff       	call   802d9f <uaddgap>
  80300b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80300e:	83 ec 08             	sub    $0x8,%esp
  803011:	ff 75 08             	pushl  0x8(%ebp)
  803014:	ff 75 e4             	pushl  -0x1c(%ebp)
  803017:	e8 b3 08 00 00       	call   8038cf <sys_allocate_user_mem>
  80301c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80301f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803022:	e9 bf 00 00 00       	jmp    8030e6 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803027:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80302e:	74 51                	je     803081 <malloc+0x1df>
  803030:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803033:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80303a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80303d:	75 42                	jne    803081 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80303f:	83 ec 0c             	sub    $0xc,%esp
  803042:	ff 75 f0             	pushl  -0x10(%ebp)
  803045:	e8 a9 fc ff ff       	call   802cf3 <ugetaddr>
  80304a:	83 c4 10             	add    $0x10,%esp
  80304d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803050:	83 ec 0c             	sub    $0xc,%esp
  803053:	ff 75 f0             	pushl  -0x10(%ebp)
  803056:	e8 a8 fc ff ff       	call   802d03 <uremgap>
  80305b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80305e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803061:	8b 55 08             	mov    0x8(%ebp),%edx
  803064:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80306b:	83 ec 08             	sub    $0x8,%esp
  80306e:	ff 75 08             	pushl  0x8(%ebp)
  803071:	ff 75 d4             	pushl  -0x2c(%ebp)
  803074:	e8 56 08 00 00       	call   8038cf <sys_allocate_user_mem>
  803079:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80307c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80307f:	eb 65                	jmp    8030e6 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803081:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803086:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80308b:	29 c2                	sub    %eax,%edx
  80308d:	89 d0                	mov    %edx,%eax
  80308f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803092:	73 07                	jae    80309b <malloc+0x1f9>
  803094:	b8 00 00 00 00       	mov    $0x0,%eax
  803099:	eb 4b                	jmp    8030e6 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80309b:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8030a0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8030a3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030a6:	83 ec 0c             	sub    $0xc,%esp
  8030a9:	50                   	push   %eax
  8030aa:	e8 25 fc ff ff       	call   802cd4 <ugetindex>
  8030af:	83 c4 10             	add    $0x10,%esp
  8030b2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8030b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8030bb:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8030c2:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8030c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030cb:	01 d0                	add    %edx,%eax
  8030cd:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8030d2:	83 ec 08             	sub    $0x8,%esp
  8030d5:	ff 75 08             	pushl  0x8(%ebp)
  8030d8:	ff 75 d0             	pushl  -0x30(%ebp)
  8030db:	e8 ef 07 00 00       	call   8038cf <sys_allocate_user_mem>
  8030e0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030e3:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8030e6:	c9                   	leave  
  8030e7:	c3                   	ret    

008030e8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8030e8:	55                   	push   %ebp
  8030e9:	89 e5                	mov    %esp,%ebp
  8030eb:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8030ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8030f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030f7:	85 c0                	test   %eax,%eax
  8030f9:	0f 89 fd 01 00 00    	jns    8032fc <free+0x214>
  8030ff:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803104:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803107:	0f 83 ef 01 00 00    	jae    8032fc <free+0x214>
  80310d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803111:	0f 84 e5 01 00 00    	je     8032fc <free+0x214>
	uint32 index = ugetindex((void*)va);
  803117:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80311a:	50                   	push   %eax
  80311b:	e8 b4 fb ff ff       	call   802cd4 <ugetindex>
  803120:	83 c4 04             	add    $0x4,%esp
  803123:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803126:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803129:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803130:	85 c0                	test   %eax,%eax
  803132:	74 13                	je     803147 <free+0x5f>
		free_block(virtual_address);
  803134:	83 ec 0c             	sub    $0xc,%esp
  803137:	ff 75 08             	pushl  0x8(%ebp)
  80313a:	e8 1c 0d 00 00       	call   803e5b <free_block>
  80313f:	83 c4 10             	add    $0x10,%esp
		return;
  803142:	e9 b9 01 00 00       	jmp    803300 <free+0x218>
	}
	uint32 size = usz[index];
  803147:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80314a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803151:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803154:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803157:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80315a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803161:	a1 08 60 80 00       	mov    0x806008,%eax
  803166:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803169:	eb 1b                	jmp    803186 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80316b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803171:	73 1e                	jae    803191 <free+0xa9>
  803173:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803176:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803179:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803183:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803186:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80318d:	75 dc                	jne    80316b <free+0x83>
  80318f:	eb 01                	jmp    803192 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803191:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803192:	83 ec 08             	sub    $0x8,%esp
  803195:	ff 75 e0             	pushl  -0x20(%ebp)
  803198:	ff 75 f0             	pushl  -0x10(%ebp)
  80319b:	e8 ff fb ff ff       	call   802d9f <uaddgap>
  8031a0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8031a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a6:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031ad:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8031b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b3:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8031ba:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8031bd:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8031c4:	74 55                	je     80321b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8031c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c9:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031d0:	c1 e8 0c             	shr    $0xc,%eax
  8031d3:	89 c2                	mov    %eax,%edx
  8031d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031d8:	01 d0                	add    %edx,%eax
  8031da:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031dd:	75 3c                	jne    80321b <free+0x133>
			usz[cur] += usz[nxt];
  8031df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e2:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8031e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031ec:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031f3:	01 c2                	add    %eax,%edx
  8031f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f8:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8031ff:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803202:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803209:	00 00 00 00 
			uremgap(nxt);
  80320d:	83 ec 0c             	sub    $0xc,%esp
  803210:	ff 75 dc             	pushl  -0x24(%ebp)
  803213:	e8 eb fa ff ff       	call   802d03 <uremgap>
  803218:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80321b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803222:	74 5b                	je     80327f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803224:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803227:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80322e:	c1 e8 0c             	shr    $0xc,%eax
  803231:	89 c2                	mov    %eax,%edx
  803233:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803236:	01 d0                	add    %edx,%eax
  803238:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80323b:	75 42                	jne    80327f <free+0x197>
			usz[prv] += usz[cur];
  80323d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803240:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803247:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80324a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803251:	01 c2                	add    %eax,%edx
  803253:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803256:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  80325d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803260:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803267:	00 00 00 00 
			uremgap(cur);
  80326b:	83 ec 0c             	sub    $0xc,%esp
  80326e:	ff 75 e0             	pushl  -0x20(%ebp)
  803271:	e8 8d fa ff ff       	call   802d03 <uremgap>
  803276:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803279:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80327c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80327f:	83 ec 08             	sub    $0x8,%esp
  803282:	ff 75 e4             	pushl  -0x1c(%ebp)
  803285:	ff 75 ec             	pushl  -0x14(%ebp)
  803288:	e8 26 06 00 00       	call   8038b3 <sys_free_user_mem>
  80328d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803290:	eb 5c                	jmp    8032ee <free+0x206>
		uint32 tmp = ULastGap;
  803292:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803297:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80329a:	83 ec 0c             	sub    $0xc,%esp
  80329d:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032a0:	e8 4e fa ff ff       	call   802cf3 <ugetaddr>
  8032a5:	83 c4 10             	add    $0x10,%esp
  8032a8:	89 c2                	mov    %eax,%edx
  8032aa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ad:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032b4:	01 c2                	add    %eax,%edx
  8032b6:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032bb:	39 c2                	cmp    %eax,%edx
  8032bd:	75 40                	jne    8032ff <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8032bf:	83 ec 0c             	sub    $0xc,%esp
  8032c2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032c5:	e8 29 fa ff ff       	call   802cf3 <ugetaddr>
  8032ca:	83 c4 10             	add    $0x10,%esp
  8032cd:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8032d2:	83 ec 0c             	sub    $0xc,%esp
  8032d5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032d8:	e8 26 fa ff ff       	call   802d03 <uremgap>
  8032dd:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8032e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e3:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8032ea:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8032ee:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8032f3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032f8:	75 98                	jne    803292 <free+0x1aa>
  8032fa:	eb 04                	jmp    803300 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8032fc:	90                   	nop
  8032fd:	eb 01                	jmp    803300 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8032ff:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803300:	c9                   	leave  
  803301:	c3                   	ret    

00803302 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803302:	55                   	push   %ebp
  803303:	89 e5                	mov    %esp,%ebp
  803305:	83 ec 18             	sub    $0x18,%esp
  803308:	8b 45 10             	mov    0x10(%ebp),%eax
  80330b:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80330e:	e8 82 f9 ff ff       	call   802c95 <uheap_init>
	if (size == 0) return NULL ;
  803313:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803317:	75 07                	jne    803320 <smalloc+0x1e>
  803319:	b8 00 00 00 00       	mov    $0x0,%eax
  80331e:	eb 17                	jmp    803337 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  803320:	83 ec 04             	sub    $0x4,%esp
  803323:	68 e8 52 80 00       	push   $0x8052e8
  803328:	68 e4 00 00 00       	push   $0xe4
  80332d:	68 0e 53 80 00       	push   $0x80530e
  803332:	e8 ab e7 ff ff       	call   801ae2 <_panic>
}
  803337:	c9                   	leave  
  803338:	c3                   	ret    

00803339 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803339:	55                   	push   %ebp
  80333a:	89 e5                	mov    %esp,%ebp
  80333c:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80333f:	e8 51 f9 ff ff       	call   802c95 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  803344:	83 ec 04             	sub    $0x4,%esp
  803347:	68 1c 53 80 00       	push   $0x80531c
  80334c:	68 f4 00 00 00       	push   $0xf4
  803351:	68 0e 53 80 00       	push   $0x80530e
  803356:	e8 87 e7 ff ff       	call   801ae2 <_panic>

0080335b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80335b:	55                   	push   %ebp
  80335c:	89 e5                	mov    %esp,%ebp
  80335e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803361:	83 ec 04             	sub    $0x4,%esp
  803364:	68 40 53 80 00       	push   $0x805340
  803369:	68 03 01 00 00       	push   $0x103
  80336e:	68 0e 53 80 00       	push   $0x80530e
  803373:	e8 6a e7 ff ff       	call   801ae2 <_panic>

00803378 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803378:	55                   	push   %ebp
  803379:	89 e5                	mov    %esp,%ebp
  80337b:	57                   	push   %edi
  80337c:	56                   	push   %esi
  80337d:	53                   	push   %ebx
  80337e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803381:	8b 45 08             	mov    0x8(%ebp),%eax
  803384:	8b 55 0c             	mov    0xc(%ebp),%edx
  803387:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80338a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80338d:	8b 7d 18             	mov    0x18(%ebp),%edi
  803390:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803393:	cd 30                	int    $0x30
  803395:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803398:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80339b:	83 c4 10             	add    $0x10,%esp
  80339e:	5b                   	pop    %ebx
  80339f:	5e                   	pop    %esi
  8033a0:	5f                   	pop    %edi
  8033a1:	5d                   	pop    %ebp
  8033a2:	c3                   	ret    

008033a3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8033a3:	55                   	push   %ebp
  8033a4:	89 e5                	mov    %esp,%ebp
  8033a6:	83 ec 04             	sub    $0x4,%esp
  8033a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8033ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8033af:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8033b2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8033b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8033b9:	6a 00                	push   $0x0
  8033bb:	51                   	push   %ecx
  8033bc:	52                   	push   %edx
  8033bd:	ff 75 0c             	pushl  0xc(%ebp)
  8033c0:	50                   	push   %eax
  8033c1:	6a 00                	push   $0x0
  8033c3:	e8 b0 ff ff ff       	call   803378 <syscall>
  8033c8:	83 c4 18             	add    $0x18,%esp
}
  8033cb:	90                   	nop
  8033cc:	c9                   	leave  
  8033cd:	c3                   	ret    

008033ce <sys_cgetc>:

int
sys_cgetc(void)
{
  8033ce:	55                   	push   %ebp
  8033cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8033d1:	6a 00                	push   $0x0
  8033d3:	6a 00                	push   $0x0
  8033d5:	6a 00                	push   $0x0
  8033d7:	6a 00                	push   $0x0
  8033d9:	6a 00                	push   $0x0
  8033db:	6a 02                	push   $0x2
  8033dd:	e8 96 ff ff ff       	call   803378 <syscall>
  8033e2:	83 c4 18             	add    $0x18,%esp
}
  8033e5:	c9                   	leave  
  8033e6:	c3                   	ret    

008033e7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8033e7:	55                   	push   %ebp
  8033e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8033ea:	6a 00                	push   $0x0
  8033ec:	6a 00                	push   $0x0
  8033ee:	6a 00                	push   $0x0
  8033f0:	6a 00                	push   $0x0
  8033f2:	6a 00                	push   $0x0
  8033f4:	6a 03                	push   $0x3
  8033f6:	e8 7d ff ff ff       	call   803378 <syscall>
  8033fb:	83 c4 18             	add    $0x18,%esp
}
  8033fe:	90                   	nop
  8033ff:	c9                   	leave  
  803400:	c3                   	ret    

00803401 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803401:	55                   	push   %ebp
  803402:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803404:	6a 00                	push   $0x0
  803406:	6a 00                	push   $0x0
  803408:	6a 00                	push   $0x0
  80340a:	6a 00                	push   $0x0
  80340c:	6a 00                	push   $0x0
  80340e:	6a 04                	push   $0x4
  803410:	e8 63 ff ff ff       	call   803378 <syscall>
  803415:	83 c4 18             	add    $0x18,%esp
}
  803418:	90                   	nop
  803419:	c9                   	leave  
  80341a:	c3                   	ret    

0080341b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80341b:	55                   	push   %ebp
  80341c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80341e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803421:	8b 45 08             	mov    0x8(%ebp),%eax
  803424:	6a 00                	push   $0x0
  803426:	6a 00                	push   $0x0
  803428:	6a 00                	push   $0x0
  80342a:	52                   	push   %edx
  80342b:	50                   	push   %eax
  80342c:	6a 08                	push   $0x8
  80342e:	e8 45 ff ff ff       	call   803378 <syscall>
  803433:	83 c4 18             	add    $0x18,%esp
}
  803436:	c9                   	leave  
  803437:	c3                   	ret    

00803438 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803438:	55                   	push   %ebp
  803439:	89 e5                	mov    %esp,%ebp
  80343b:	56                   	push   %esi
  80343c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80343d:	8b 75 18             	mov    0x18(%ebp),%esi
  803440:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803443:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803446:	8b 55 0c             	mov    0xc(%ebp),%edx
  803449:	8b 45 08             	mov    0x8(%ebp),%eax
  80344c:	56                   	push   %esi
  80344d:	53                   	push   %ebx
  80344e:	51                   	push   %ecx
  80344f:	52                   	push   %edx
  803450:	50                   	push   %eax
  803451:	6a 09                	push   $0x9
  803453:	e8 20 ff ff ff       	call   803378 <syscall>
  803458:	83 c4 18             	add    $0x18,%esp
}
  80345b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80345e:	5b                   	pop    %ebx
  80345f:	5e                   	pop    %esi
  803460:	5d                   	pop    %ebp
  803461:	c3                   	ret    

00803462 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803462:	55                   	push   %ebp
  803463:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803465:	6a 00                	push   $0x0
  803467:	6a 00                	push   $0x0
  803469:	6a 00                	push   $0x0
  80346b:	6a 00                	push   $0x0
  80346d:	ff 75 08             	pushl  0x8(%ebp)
  803470:	6a 0a                	push   $0xa
  803472:	e8 01 ff ff ff       	call   803378 <syscall>
  803477:	83 c4 18             	add    $0x18,%esp
}
  80347a:	c9                   	leave  
  80347b:	c3                   	ret    

0080347c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80347c:	55                   	push   %ebp
  80347d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80347f:	6a 00                	push   $0x0
  803481:	6a 00                	push   $0x0
  803483:	6a 00                	push   $0x0
  803485:	ff 75 0c             	pushl  0xc(%ebp)
  803488:	ff 75 08             	pushl  0x8(%ebp)
  80348b:	6a 0b                	push   $0xb
  80348d:	e8 e6 fe ff ff       	call   803378 <syscall>
  803492:	83 c4 18             	add    $0x18,%esp
}
  803495:	c9                   	leave  
  803496:	c3                   	ret    

00803497 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803497:	55                   	push   %ebp
  803498:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80349a:	6a 00                	push   $0x0
  80349c:	6a 00                	push   $0x0
  80349e:	6a 00                	push   $0x0
  8034a0:	6a 00                	push   $0x0
  8034a2:	6a 00                	push   $0x0
  8034a4:	6a 0c                	push   $0xc
  8034a6:	e8 cd fe ff ff       	call   803378 <syscall>
  8034ab:	83 c4 18             	add    $0x18,%esp
}
  8034ae:	c9                   	leave  
  8034af:	c3                   	ret    

008034b0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8034b0:	55                   	push   %ebp
  8034b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8034b3:	6a 00                	push   $0x0
  8034b5:	6a 00                	push   $0x0
  8034b7:	6a 00                	push   $0x0
  8034b9:	6a 00                	push   $0x0
  8034bb:	6a 00                	push   $0x0
  8034bd:	6a 0d                	push   $0xd
  8034bf:	e8 b4 fe ff ff       	call   803378 <syscall>
  8034c4:	83 c4 18             	add    $0x18,%esp
}
  8034c7:	c9                   	leave  
  8034c8:	c3                   	ret    

008034c9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8034c9:	55                   	push   %ebp
  8034ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8034cc:	6a 00                	push   $0x0
  8034ce:	6a 00                	push   $0x0
  8034d0:	6a 00                	push   $0x0
  8034d2:	6a 00                	push   $0x0
  8034d4:	6a 00                	push   $0x0
  8034d6:	6a 0e                	push   $0xe
  8034d8:	e8 9b fe ff ff       	call   803378 <syscall>
  8034dd:	83 c4 18             	add    $0x18,%esp
}
  8034e0:	c9                   	leave  
  8034e1:	c3                   	ret    

008034e2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8034e2:	55                   	push   %ebp
  8034e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8034e5:	6a 00                	push   $0x0
  8034e7:	6a 00                	push   $0x0
  8034e9:	6a 00                	push   $0x0
  8034eb:	6a 00                	push   $0x0
  8034ed:	6a 00                	push   $0x0
  8034ef:	6a 0f                	push   $0xf
  8034f1:	e8 82 fe ff ff       	call   803378 <syscall>
  8034f6:	83 c4 18             	add    $0x18,%esp
}
  8034f9:	c9                   	leave  
  8034fa:	c3                   	ret    

008034fb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8034fb:	55                   	push   %ebp
  8034fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8034fe:	6a 00                	push   $0x0
  803500:	6a 00                	push   $0x0
  803502:	6a 00                	push   $0x0
  803504:	6a 00                	push   $0x0
  803506:	ff 75 08             	pushl  0x8(%ebp)
  803509:	6a 10                	push   $0x10
  80350b:	e8 68 fe ff ff       	call   803378 <syscall>
  803510:	83 c4 18             	add    $0x18,%esp
}
  803513:	c9                   	leave  
  803514:	c3                   	ret    

00803515 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803515:	55                   	push   %ebp
  803516:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803518:	6a 00                	push   $0x0
  80351a:	6a 00                	push   $0x0
  80351c:	6a 00                	push   $0x0
  80351e:	6a 00                	push   $0x0
  803520:	6a 00                	push   $0x0
  803522:	6a 11                	push   $0x11
  803524:	e8 4f fe ff ff       	call   803378 <syscall>
  803529:	83 c4 18             	add    $0x18,%esp
}
  80352c:	90                   	nop
  80352d:	c9                   	leave  
  80352e:	c3                   	ret    

0080352f <sys_cputc>:

void
sys_cputc(const char c)
{
  80352f:	55                   	push   %ebp
  803530:	89 e5                	mov    %esp,%ebp
  803532:	83 ec 04             	sub    $0x4,%esp
  803535:	8b 45 08             	mov    0x8(%ebp),%eax
  803538:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80353b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80353f:	6a 00                	push   $0x0
  803541:	6a 00                	push   $0x0
  803543:	6a 00                	push   $0x0
  803545:	6a 00                	push   $0x0
  803547:	50                   	push   %eax
  803548:	6a 01                	push   $0x1
  80354a:	e8 29 fe ff ff       	call   803378 <syscall>
  80354f:	83 c4 18             	add    $0x18,%esp
}
  803552:	90                   	nop
  803553:	c9                   	leave  
  803554:	c3                   	ret    

00803555 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803555:	55                   	push   %ebp
  803556:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803558:	6a 00                	push   $0x0
  80355a:	6a 00                	push   $0x0
  80355c:	6a 00                	push   $0x0
  80355e:	6a 00                	push   $0x0
  803560:	6a 00                	push   $0x0
  803562:	6a 14                	push   $0x14
  803564:	e8 0f fe ff ff       	call   803378 <syscall>
  803569:	83 c4 18             	add    $0x18,%esp
}
  80356c:	90                   	nop
  80356d:	c9                   	leave  
  80356e:	c3                   	ret    

0080356f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80356f:	55                   	push   %ebp
  803570:	89 e5                	mov    %esp,%ebp
  803572:	83 ec 04             	sub    $0x4,%esp
  803575:	8b 45 10             	mov    0x10(%ebp),%eax
  803578:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80357b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80357e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803582:	8b 45 08             	mov    0x8(%ebp),%eax
  803585:	6a 00                	push   $0x0
  803587:	51                   	push   %ecx
  803588:	52                   	push   %edx
  803589:	ff 75 0c             	pushl  0xc(%ebp)
  80358c:	50                   	push   %eax
  80358d:	6a 15                	push   $0x15
  80358f:	e8 e4 fd ff ff       	call   803378 <syscall>
  803594:	83 c4 18             	add    $0x18,%esp
}
  803597:	c9                   	leave  
  803598:	c3                   	ret    

00803599 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803599:	55                   	push   %ebp
  80359a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80359c:	8b 55 10             	mov    0x10(%ebp),%edx
  80359f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035a2:	6a 00                	push   $0x0
  8035a4:	6a 00                	push   $0x0
  8035a6:	52                   	push   %edx
  8035a7:	50                   	push   %eax
  8035a8:	ff 75 08             	pushl  0x8(%ebp)
  8035ab:	6a 16                	push   $0x16
  8035ad:	e8 c6 fd ff ff       	call   803378 <syscall>
  8035b2:	83 c4 18             	add    $0x18,%esp
}
  8035b5:	c9                   	leave  
  8035b6:	c3                   	ret    

008035b7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8035b7:	55                   	push   %ebp
  8035b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8035ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8035c0:	6a 00                	push   $0x0
  8035c2:	6a 00                	push   $0x0
  8035c4:	6a 00                	push   $0x0
  8035c6:	52                   	push   %edx
  8035c7:	50                   	push   %eax
  8035c8:	6a 17                	push   $0x17
  8035ca:	e8 a9 fd ff ff       	call   803378 <syscall>
  8035cf:	83 c4 18             	add    $0x18,%esp
}
  8035d2:	c9                   	leave  
  8035d3:	c3                   	ret    

008035d4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8035d4:	55                   	push   %ebp
  8035d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8035d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035da:	8b 45 08             	mov    0x8(%ebp),%eax
  8035dd:	6a 00                	push   $0x0
  8035df:	6a 00                	push   $0x0
  8035e1:	6a 00                	push   $0x0
  8035e3:	52                   	push   %edx
  8035e4:	50                   	push   %eax
  8035e5:	6a 18                	push   $0x18
  8035e7:	e8 8c fd ff ff       	call   803378 <syscall>
  8035ec:	83 c4 18             	add    $0x18,%esp
}
  8035ef:	c9                   	leave  
  8035f0:	c3                   	ret    

008035f1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8035f1:	55                   	push   %ebp
  8035f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8035f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8035f7:	6a 00                	push   $0x0
  8035f9:	ff 75 14             	pushl  0x14(%ebp)
  8035fc:	ff 75 10             	pushl  0x10(%ebp)
  8035ff:	ff 75 0c             	pushl  0xc(%ebp)
  803602:	50                   	push   %eax
  803603:	6a 19                	push   $0x19
  803605:	e8 6e fd ff ff       	call   803378 <syscall>
  80360a:	83 c4 18             	add    $0x18,%esp
}
  80360d:	c9                   	leave  
  80360e:	c3                   	ret    

0080360f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80360f:	55                   	push   %ebp
  803610:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803612:	8b 45 08             	mov    0x8(%ebp),%eax
  803615:	6a 00                	push   $0x0
  803617:	6a 00                	push   $0x0
  803619:	6a 00                	push   $0x0
  80361b:	6a 00                	push   $0x0
  80361d:	50                   	push   %eax
  80361e:	6a 1a                	push   $0x1a
  803620:	e8 53 fd ff ff       	call   803378 <syscall>
  803625:	83 c4 18             	add    $0x18,%esp
}
  803628:	90                   	nop
  803629:	c9                   	leave  
  80362a:	c3                   	ret    

0080362b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80362b:	55                   	push   %ebp
  80362c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80362e:	8b 45 08             	mov    0x8(%ebp),%eax
  803631:	6a 00                	push   $0x0
  803633:	6a 00                	push   $0x0
  803635:	6a 00                	push   $0x0
  803637:	6a 00                	push   $0x0
  803639:	50                   	push   %eax
  80363a:	6a 1b                	push   $0x1b
  80363c:	e8 37 fd ff ff       	call   803378 <syscall>
  803641:	83 c4 18             	add    $0x18,%esp
}
  803644:	c9                   	leave  
  803645:	c3                   	ret    

00803646 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803646:	55                   	push   %ebp
  803647:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803649:	6a 00                	push   $0x0
  80364b:	6a 00                	push   $0x0
  80364d:	6a 00                	push   $0x0
  80364f:	6a 00                	push   $0x0
  803651:	6a 00                	push   $0x0
  803653:	6a 05                	push   $0x5
  803655:	e8 1e fd ff ff       	call   803378 <syscall>
  80365a:	83 c4 18             	add    $0x18,%esp
}
  80365d:	c9                   	leave  
  80365e:	c3                   	ret    

0080365f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80365f:	55                   	push   %ebp
  803660:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803662:	6a 00                	push   $0x0
  803664:	6a 00                	push   $0x0
  803666:	6a 00                	push   $0x0
  803668:	6a 00                	push   $0x0
  80366a:	6a 00                	push   $0x0
  80366c:	6a 06                	push   $0x6
  80366e:	e8 05 fd ff ff       	call   803378 <syscall>
  803673:	83 c4 18             	add    $0x18,%esp
}
  803676:	c9                   	leave  
  803677:	c3                   	ret    

00803678 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803678:	55                   	push   %ebp
  803679:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80367b:	6a 00                	push   $0x0
  80367d:	6a 00                	push   $0x0
  80367f:	6a 00                	push   $0x0
  803681:	6a 00                	push   $0x0
  803683:	6a 00                	push   $0x0
  803685:	6a 07                	push   $0x7
  803687:	e8 ec fc ff ff       	call   803378 <syscall>
  80368c:	83 c4 18             	add    $0x18,%esp
}
  80368f:	c9                   	leave  
  803690:	c3                   	ret    

00803691 <sys_exit_env>:


void sys_exit_env(void)
{
  803691:	55                   	push   %ebp
  803692:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803694:	6a 00                	push   $0x0
  803696:	6a 00                	push   $0x0
  803698:	6a 00                	push   $0x0
  80369a:	6a 00                	push   $0x0
  80369c:	6a 00                	push   $0x0
  80369e:	6a 1c                	push   $0x1c
  8036a0:	e8 d3 fc ff ff       	call   803378 <syscall>
  8036a5:	83 c4 18             	add    $0x18,%esp
}
  8036a8:	90                   	nop
  8036a9:	c9                   	leave  
  8036aa:	c3                   	ret    

008036ab <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8036ab:	55                   	push   %ebp
  8036ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8036ae:	6a 00                	push   $0x0
  8036b0:	6a 00                	push   $0x0
  8036b2:	ff 75 10             	pushl  0x10(%ebp)
  8036b5:	ff 75 0c             	pushl  0xc(%ebp)
  8036b8:	ff 75 08             	pushl  0x8(%ebp)
  8036bb:	6a 13                	push   $0x13
  8036bd:	e8 b6 fc ff ff       	call   803378 <syscall>
  8036c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8036c5:	90                   	nop
}
  8036c6:	c9                   	leave  
  8036c7:	c3                   	ret    

008036c8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8036c8:	55                   	push   %ebp
  8036c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8036cb:	6a 00                	push   $0x0
  8036cd:	6a 00                	push   $0x0
  8036cf:	6a 00                	push   $0x0
  8036d1:	6a 00                	push   $0x0
  8036d3:	6a 00                	push   $0x0
  8036d5:	6a 1e                	push   $0x1e
  8036d7:	e8 9c fc ff ff       	call   803378 <syscall>
  8036dc:	83 c4 18             	add    $0x18,%esp
}
  8036df:	c9                   	leave  
  8036e0:	c3                   	ret    

008036e1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8036e1:	55                   	push   %ebp
  8036e2:	89 e5                	mov    %esp,%ebp
  8036e4:	83 ec 04             	sub    $0x4,%esp
  8036e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8036ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8036ed:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8036f1:	6a 00                	push   $0x0
  8036f3:	6a 00                	push   $0x0
  8036f5:	6a 00                	push   $0x0
  8036f7:	6a 00                	push   $0x0
  8036f9:	50                   	push   %eax
  8036fa:	6a 1f                	push   $0x1f
  8036fc:	e8 77 fc ff ff       	call   803378 <syscall>
  803701:	83 c4 18             	add    $0x18,%esp
	return ;
  803704:	90                   	nop
}
  803705:	c9                   	leave  
  803706:	c3                   	ret    

00803707 <rsttst>:
void rsttst()
{
  803707:	55                   	push   %ebp
  803708:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80370a:	6a 00                	push   $0x0
  80370c:	6a 00                	push   $0x0
  80370e:	6a 00                	push   $0x0
  803710:	6a 00                	push   $0x0
  803712:	6a 00                	push   $0x0
  803714:	6a 21                	push   $0x21
  803716:	e8 5d fc ff ff       	call   803378 <syscall>
  80371b:	83 c4 18             	add    $0x18,%esp
	return ;
  80371e:	90                   	nop
}
  80371f:	c9                   	leave  
  803720:	c3                   	ret    

00803721 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803721:	55                   	push   %ebp
  803722:	89 e5                	mov    %esp,%ebp
  803724:	83 ec 04             	sub    $0x4,%esp
  803727:	8b 45 14             	mov    0x14(%ebp),%eax
  80372a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80372d:	8b 55 18             	mov    0x18(%ebp),%edx
  803730:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803734:	52                   	push   %edx
  803735:	50                   	push   %eax
  803736:	ff 75 10             	pushl  0x10(%ebp)
  803739:	ff 75 0c             	pushl  0xc(%ebp)
  80373c:	ff 75 08             	pushl  0x8(%ebp)
  80373f:	6a 20                	push   $0x20
  803741:	e8 32 fc ff ff       	call   803378 <syscall>
  803746:	83 c4 18             	add    $0x18,%esp
	return ;
  803749:	90                   	nop
}
  80374a:	c9                   	leave  
  80374b:	c3                   	ret    

0080374c <chktst>:
void chktst(uint32 n)
{
  80374c:	55                   	push   %ebp
  80374d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80374f:	6a 00                	push   $0x0
  803751:	6a 00                	push   $0x0
  803753:	6a 00                	push   $0x0
  803755:	6a 00                	push   $0x0
  803757:	ff 75 08             	pushl  0x8(%ebp)
  80375a:	6a 22                	push   $0x22
  80375c:	e8 17 fc ff ff       	call   803378 <syscall>
  803761:	83 c4 18             	add    $0x18,%esp
	return ;
  803764:	90                   	nop
}
  803765:	c9                   	leave  
  803766:	c3                   	ret    

00803767 <inctst>:

void inctst()
{
  803767:	55                   	push   %ebp
  803768:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80376a:	6a 00                	push   $0x0
  80376c:	6a 00                	push   $0x0
  80376e:	6a 00                	push   $0x0
  803770:	6a 00                	push   $0x0
  803772:	6a 00                	push   $0x0
  803774:	6a 23                	push   $0x23
  803776:	e8 fd fb ff ff       	call   803378 <syscall>
  80377b:	83 c4 18             	add    $0x18,%esp
	return ;
  80377e:	90                   	nop
}
  80377f:	c9                   	leave  
  803780:	c3                   	ret    

00803781 <gettst>:
uint32 gettst()
{
  803781:	55                   	push   %ebp
  803782:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803784:	6a 00                	push   $0x0
  803786:	6a 00                	push   $0x0
  803788:	6a 00                	push   $0x0
  80378a:	6a 00                	push   $0x0
  80378c:	6a 00                	push   $0x0
  80378e:	6a 24                	push   $0x24
  803790:	e8 e3 fb ff ff       	call   803378 <syscall>
  803795:	83 c4 18             	add    $0x18,%esp
}
  803798:	c9                   	leave  
  803799:	c3                   	ret    

0080379a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80379a:	55                   	push   %ebp
  80379b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80379d:	6a 00                	push   $0x0
  80379f:	6a 00                	push   $0x0
  8037a1:	6a 00                	push   $0x0
  8037a3:	6a 00                	push   $0x0
  8037a5:	6a 00                	push   $0x0
  8037a7:	6a 25                	push   $0x25
  8037a9:	e8 ca fb ff ff       	call   803378 <syscall>
  8037ae:	83 c4 18             	add    $0x18,%esp
  8037b1:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  8037b6:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  8037bb:	c9                   	leave  
  8037bc:	c3                   	ret    

008037bd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8037bd:	55                   	push   %ebp
  8037be:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8037c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8037c3:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8037c8:	6a 00                	push   $0x0
  8037ca:	6a 00                	push   $0x0
  8037cc:	6a 00                	push   $0x0
  8037ce:	6a 00                	push   $0x0
  8037d0:	ff 75 08             	pushl  0x8(%ebp)
  8037d3:	6a 26                	push   $0x26
  8037d5:	e8 9e fb ff ff       	call   803378 <syscall>
  8037da:	83 c4 18             	add    $0x18,%esp
	return ;
  8037dd:	90                   	nop
}
  8037de:	c9                   	leave  
  8037df:	c3                   	ret    

008037e0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8037e0:	55                   	push   %ebp
  8037e1:	89 e5                	mov    %esp,%ebp
  8037e3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8037e4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8037e7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8037ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8037f0:	6a 00                	push   $0x0
  8037f2:	53                   	push   %ebx
  8037f3:	51                   	push   %ecx
  8037f4:	52                   	push   %edx
  8037f5:	50                   	push   %eax
  8037f6:	6a 27                	push   $0x27
  8037f8:	e8 7b fb ff ff       	call   803378 <syscall>
  8037fd:	83 c4 18             	add    $0x18,%esp
}
  803800:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803803:	c9                   	leave  
  803804:	c3                   	ret    

00803805 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803805:	55                   	push   %ebp
  803806:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803808:	8b 55 0c             	mov    0xc(%ebp),%edx
  80380b:	8b 45 08             	mov    0x8(%ebp),%eax
  80380e:	6a 00                	push   $0x0
  803810:	6a 00                	push   $0x0
  803812:	6a 00                	push   $0x0
  803814:	52                   	push   %edx
  803815:	50                   	push   %eax
  803816:	6a 28                	push   $0x28
  803818:	e8 5b fb ff ff       	call   803378 <syscall>
  80381d:	83 c4 18             	add    $0x18,%esp
}
  803820:	c9                   	leave  
  803821:	c3                   	ret    

00803822 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803822:	55                   	push   %ebp
  803823:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803825:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803828:	8b 55 0c             	mov    0xc(%ebp),%edx
  80382b:	8b 45 08             	mov    0x8(%ebp),%eax
  80382e:	6a 00                	push   $0x0
  803830:	51                   	push   %ecx
  803831:	ff 75 10             	pushl  0x10(%ebp)
  803834:	52                   	push   %edx
  803835:	50                   	push   %eax
  803836:	6a 29                	push   $0x29
  803838:	e8 3b fb ff ff       	call   803378 <syscall>
  80383d:	83 c4 18             	add    $0x18,%esp
}
  803840:	c9                   	leave  
  803841:	c3                   	ret    

00803842 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803842:	55                   	push   %ebp
  803843:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803845:	6a 00                	push   $0x0
  803847:	6a 00                	push   $0x0
  803849:	ff 75 10             	pushl  0x10(%ebp)
  80384c:	ff 75 0c             	pushl  0xc(%ebp)
  80384f:	ff 75 08             	pushl  0x8(%ebp)
  803852:	6a 12                	push   $0x12
  803854:	e8 1f fb ff ff       	call   803378 <syscall>
  803859:	83 c4 18             	add    $0x18,%esp
	return ;
  80385c:	90                   	nop
}
  80385d:	c9                   	leave  
  80385e:	c3                   	ret    

0080385f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80385f:	55                   	push   %ebp
  803860:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803862:	8b 55 0c             	mov    0xc(%ebp),%edx
  803865:	8b 45 08             	mov    0x8(%ebp),%eax
  803868:	6a 00                	push   $0x0
  80386a:	6a 00                	push   $0x0
  80386c:	6a 00                	push   $0x0
  80386e:	52                   	push   %edx
  80386f:	50                   	push   %eax
  803870:	6a 2a                	push   $0x2a
  803872:	e8 01 fb ff ff       	call   803378 <syscall>
  803877:	83 c4 18             	add    $0x18,%esp
	return;
  80387a:	90                   	nop
}
  80387b:	c9                   	leave  
  80387c:	c3                   	ret    

0080387d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80387d:	55                   	push   %ebp
  80387e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803880:	6a 00                	push   $0x0
  803882:	6a 00                	push   $0x0
  803884:	6a 00                	push   $0x0
  803886:	6a 00                	push   $0x0
  803888:	6a 00                	push   $0x0
  80388a:	6a 2b                	push   $0x2b
  80388c:	e8 e7 fa ff ff       	call   803378 <syscall>
  803891:	83 c4 18             	add    $0x18,%esp
}
  803894:	c9                   	leave  
  803895:	c3                   	ret    

00803896 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803896:	55                   	push   %ebp
  803897:	89 e5                	mov    %esp,%ebp
  803899:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80389c:	83 ec 04             	sub    $0x4,%esp
  80389f:	68 64 53 80 00       	push   $0x805364
  8038a4:	68 0a 01 00 00       	push   $0x10a
  8038a9:	68 74 53 80 00       	push   $0x805374
  8038ae:	e8 2f e2 ff ff       	call   801ae2 <_panic>

008038b3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8038b3:	55                   	push   %ebp
  8038b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8038b6:	6a 00                	push   $0x0
  8038b8:	6a 00                	push   $0x0
  8038ba:	6a 00                	push   $0x0
  8038bc:	ff 75 0c             	pushl  0xc(%ebp)
  8038bf:	ff 75 08             	pushl  0x8(%ebp)
  8038c2:	6a 33                	push   $0x33
  8038c4:	e8 af fa ff ff       	call   803378 <syscall>
  8038c9:	83 c4 18             	add    $0x18,%esp
	return;
  8038cc:	90                   	nop
}
  8038cd:	c9                   	leave  
  8038ce:	c3                   	ret    

008038cf <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8038cf:	55                   	push   %ebp
  8038d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8038d2:	6a 00                	push   $0x0
  8038d4:	6a 00                	push   $0x0
  8038d6:	6a 00                	push   $0x0
  8038d8:	ff 75 0c             	pushl  0xc(%ebp)
  8038db:	ff 75 08             	pushl  0x8(%ebp)
  8038de:	6a 34                	push   $0x34
  8038e0:	e8 93 fa ff ff       	call   803378 <syscall>
  8038e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8038e8:	90                   	nop
}
  8038e9:	c9                   	leave  
  8038ea:	c3                   	ret    

008038eb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8038eb:	55                   	push   %ebp
  8038ec:	89 e5                	mov    %esp,%ebp
  8038ee:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8038f1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8038f8:	eb 36                	jmp    803930 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8038fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8038fd:	c1 e0 04             	shl    $0x4,%eax
  803900:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803905:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80390b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80390e:	c1 e0 04             	shl    $0x4,%eax
  803911:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803916:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80391c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80391f:	c1 e0 04             	shl    $0x4,%eax
  803922:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803927:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80392d:	ff 45 fc             	incl   -0x4(%ebp)
  803930:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803934:	7e c4                	jle    8038fa <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803936:	90                   	nop
  803937:	c9                   	leave  
  803938:	c3                   	ret    

00803939 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803939:	55                   	push   %ebp
  80393a:	89 e5                	mov    %esp,%ebp
  80393c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80393f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803946:	eb 24                	jmp    80396c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803948:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80394b:	c1 e0 04             	shl    $0x4,%eax
  80394e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803953:	8b 00                	mov    (%eax),%eax
  803955:	83 ec 04             	sub    $0x4,%esp
  803958:	50                   	push   %eax
  803959:	ff 75 f4             	pushl  -0xc(%ebp)
  80395c:	68 84 53 80 00       	push   $0x805384
  803961:	e8 4a e4 ff ff       	call   801db0 <cprintf>
  803966:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803969:	ff 45 f4             	incl   -0xc(%ebp)
  80396c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803970:	7e d6                	jle    803948 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803972:	90                   	nop
  803973:	c9                   	leave  
  803974:	c3                   	ret    

00803975 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803975:	55                   	push   %ebp
  803976:	89 e5                	mov    %esp,%ebp
  803978:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80397b:	8b 45 08             	mov    0x8(%ebp),%eax
  80397e:	83 e8 0a             	sub    $0xa,%eax
  803981:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803984:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803987:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80398a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80398d:	8a 00                	mov    (%eax),%al
  80398f:	0f b6 c0             	movzbl %al,%eax
  803992:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803995:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803998:	ba 01 00 00 00       	mov    $0x1,%edx
  80399d:	88 c1                	mov    %al,%cl
  80399f:	d3 e2                	shl    %cl,%edx
  8039a1:	89 d0                	mov    %edx,%eax

}
  8039a3:	c9                   	leave  
  8039a4:	c3                   	ret    

008039a5 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8039a5:	55                   	push   %ebp
  8039a6:	89 e5                	mov    %esp,%ebp
  8039a8:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8039ab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8039af:	75 0a                	jne    8039bb <alloc_block+0x16>
  8039b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8039b6:	e9 9e 04 00 00       	jmp    803e59 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8039bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8039be:	83 c0 0a             	add    $0xa,%eax
  8039c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8039c4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8039cb:	eb 1e                	jmp    8039eb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8039cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039d0:	ba 01 00 00 00       	mov    $0x1,%edx
  8039d5:	88 c1                	mov    %al,%cl
  8039d7:	d3 e2                	shl    %cl,%edx
  8039d9:	89 d0                	mov    %edx,%eax
  8039db:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8039de:	72 08                	jb     8039e8 <alloc_block+0x43>
			level=i;
  8039e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8039e6:	eb 09                	jmp    8039f1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8039e8:	ff 45 f0             	incl   -0x10(%ebp)
  8039eb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8039ef:	7e dc                	jle    8039cd <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8039f1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8039f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039fb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8039fe:	eb 23                	jmp    803a23 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803a00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803a03:	c1 e0 04             	shl    $0x4,%eax
  803a06:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a0b:	8b 00                	mov    (%eax),%eax
  803a0d:	85 c0                	test   %eax,%eax
  803a0f:	74 0f                	je     803a20 <alloc_block+0x7b>
			found = 1;
  803a11:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803a18:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803a1b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803a1e:	eb 09                	jmp    803a29 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803a20:	ff 45 e4             	incl   -0x1c(%ebp)
  803a23:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803a27:	7e d7                	jle    803a00 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803a29:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803a2d:	0f 85 4e 03 00 00    	jne    803d81 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803a33:	e8 ed f3 ff ff       	call   802e25 <create_buddy_space>
  803a38:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803a3b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803a3f:	75 0a                	jne    803a4b <alloc_block+0xa6>
  803a41:	b8 00 00 00 00       	mov    $0x0,%eax
  803a46:	e9 0e 04 00 00       	jmp    803e59 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803a4b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a4e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803a51:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a54:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803a57:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a5a:	05 00 08 00 00       	add    $0x800,%eax
  803a5f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803a62:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803a65:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803a68:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a6b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803a6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a72:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803a75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a78:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803a7c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a7f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803a82:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803a86:	75 14                	jne    803a9c <alloc_block+0xf7>
  803a88:	83 ec 04             	sub    $0x4,%esp
  803a8b:	68 94 53 80 00       	push   $0x805394
  803a90:	6a 5a                	push   $0x5a
  803a92:	68 b7 53 80 00       	push   $0x8053b7
  803a97:	e8 46 e0 ff ff       	call   801ae2 <_panic>
  803a9c:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803aa2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803aa5:	89 50 02             	mov    %edx,0x2(%eax)
  803aa8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803aab:	8b 40 02             	mov    0x2(%eax),%eax
  803aae:	85 c0                	test   %eax,%eax
  803ab0:	74 0d                	je     803abf <alloc_block+0x11a>
  803ab2:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803ab7:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803aba:	89 50 06             	mov    %edx,0x6(%eax)
  803abd:	eb 08                	jmp    803ac7 <alloc_block+0x122>
  803abf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ac2:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803ac7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803aca:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803acf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ad2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ad9:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803ade:	40                   	inc    %eax
  803adf:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803ae4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803ae8:	75 14                	jne    803afe <alloc_block+0x159>
  803aea:	83 ec 04             	sub    $0x4,%esp
  803aed:	68 94 53 80 00       	push   $0x805394
  803af2:	6a 5b                	push   $0x5b
  803af4:	68 b7 53 80 00       	push   $0x8053b7
  803af9:	e8 e4 df ff ff       	call   801ae2 <_panic>
  803afe:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803b04:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b07:	89 50 02             	mov    %edx,0x2(%eax)
  803b0a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b0d:	8b 40 02             	mov    0x2(%eax),%eax
  803b10:	85 c0                	test   %eax,%eax
  803b12:	74 0d                	je     803b21 <alloc_block+0x17c>
  803b14:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803b19:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803b1c:	89 50 06             	mov    %edx,0x6(%eax)
  803b1f:	eb 08                	jmp    803b29 <alloc_block+0x184>
  803b21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b24:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803b29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b2c:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803b31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b34:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803b3b:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803b40:	40                   	inc    %eax
  803b41:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803b46:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803b4d:	e9 2f 02 00 00       	jmp    803d81 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803b52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803b55:	c1 e0 04             	shl    $0x4,%eax
  803b58:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803b5d:	8b 00                	mov    (%eax),%eax
  803b5f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803b62:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803b66:	75 14                	jne    803b7c <alloc_block+0x1d7>
  803b68:	83 ec 04             	sub    $0x4,%esp
  803b6b:	68 cf 53 80 00       	push   $0x8053cf
  803b70:	6a 62                	push   $0x62
  803b72:	68 b7 53 80 00       	push   $0x8053b7
  803b77:	e8 66 df ff ff       	call   801ae2 <_panic>
  803b7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803b7f:	8b 40 02             	mov    0x2(%eax),%eax
  803b82:	85 c0                	test   %eax,%eax
  803b84:	74 11                	je     803b97 <alloc_block+0x1f2>
  803b86:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803b89:	8b 40 02             	mov    0x2(%eax),%eax
  803b8c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803b8f:	8b 52 06             	mov    0x6(%edx),%edx
  803b92:	89 50 06             	mov    %edx,0x6(%eax)
  803b95:	eb 14                	jmp    803bab <alloc_block+0x206>
  803b97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803b9a:	8b 40 06             	mov    0x6(%eax),%eax
  803b9d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803ba0:	c1 e2 04             	shl    $0x4,%edx
  803ba3:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ba9:	89 02                	mov    %eax,(%edx)
  803bab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803bae:	8b 40 06             	mov    0x6(%eax),%eax
  803bb1:	85 c0                	test   %eax,%eax
  803bb3:	74 11                	je     803bc6 <alloc_block+0x221>
  803bb5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803bb8:	8b 40 06             	mov    0x6(%eax),%eax
  803bbb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803bbe:	8b 52 02             	mov    0x2(%edx),%edx
  803bc1:	89 50 02             	mov    %edx,0x2(%eax)
  803bc4:	eb 14                	jmp    803bda <alloc_block+0x235>
  803bc6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803bc9:	8b 40 02             	mov    0x2(%eax),%eax
  803bcc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803bcf:	c1 e2 04             	shl    $0x4,%edx
  803bd2:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803bd8:	89 02                	mov    %eax,(%edx)
  803bda:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803bdd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803be4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803be7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803bee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bf1:	c1 e0 04             	shl    $0x4,%eax
  803bf4:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803bf9:	8b 00                	mov    (%eax),%eax
  803bfb:	8d 50 ff             	lea    -0x1(%eax),%edx
  803bfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c01:	c1 e0 04             	shl    $0x4,%eax
  803c04:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c09:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803c0b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c0e:	48                   	dec    %eax
  803c0f:	ba 01 00 00 00       	mov    $0x1,%edx
  803c14:	88 c1                	mov    %al,%cl
  803c16:	d3 e2                	shl    %cl,%edx
  803c18:	89 d0                	mov    %edx,%eax
  803c1a:	89 c2                	mov    %eax,%edx
  803c1c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c1f:	31 d0                	xor    %edx,%eax
  803c21:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803c24:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803c27:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803c2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c2d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803c30:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803c33:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803c35:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803c38:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803c3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c3f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803c43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c46:	8d 50 ff             	lea    -0x1(%eax),%edx
  803c49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c4c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803c4e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803c52:	75 14                	jne    803c68 <alloc_block+0x2c3>
  803c54:	83 ec 04             	sub    $0x4,%esp
  803c57:	68 94 53 80 00       	push   $0x805394
  803c5c:	6a 69                	push   $0x69
  803c5e:	68 b7 53 80 00       	push   $0x8053b7
  803c63:	e8 7a de ff ff       	call   801ae2 <_panic>
  803c68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c6b:	48                   	dec    %eax
  803c6c:	c1 e0 04             	shl    $0x4,%eax
  803c6f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c74:	8b 10                	mov    (%eax),%edx
  803c76:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803c79:	89 50 02             	mov    %edx,0x2(%eax)
  803c7c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803c7f:	8b 40 02             	mov    0x2(%eax),%eax
  803c82:	85 c0                	test   %eax,%eax
  803c84:	74 16                	je     803c9c <alloc_block+0x2f7>
  803c86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c89:	48                   	dec    %eax
  803c8a:	c1 e0 04             	shl    $0x4,%eax
  803c8d:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c92:	8b 00                	mov    (%eax),%eax
  803c94:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803c97:	89 50 06             	mov    %edx,0x6(%eax)
  803c9a:	eb 12                	jmp    803cae <alloc_block+0x309>
  803c9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c9f:	48                   	dec    %eax
  803ca0:	c1 e0 04             	shl    $0x4,%eax
  803ca3:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803ca9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803cac:	89 02                	mov    %eax,(%edx)
  803cae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803cb1:	48                   	dec    %eax
  803cb2:	c1 e0 04             	shl    $0x4,%eax
  803cb5:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803cbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803cbe:	89 02                	mov    %eax,(%edx)
  803cc0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803cc3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803cca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ccd:	48                   	dec    %eax
  803cce:	89 c2                	mov    %eax,%edx
  803cd0:	c1 e2 04             	shl    $0x4,%edx
  803cd3:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803cd9:	8b 12                	mov    (%edx),%edx
  803cdb:	42                   	inc    %edx
  803cdc:	c1 e0 04             	shl    $0x4,%eax
  803cdf:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ce4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803ce6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803cea:	75 14                	jne    803d00 <alloc_block+0x35b>
  803cec:	83 ec 04             	sub    $0x4,%esp
  803cef:	68 94 53 80 00       	push   $0x805394
  803cf4:	6a 6a                	push   $0x6a
  803cf6:	68 b7 53 80 00       	push   $0x8053b7
  803cfb:	e8 e2 dd ff ff       	call   801ae2 <_panic>
  803d00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d03:	48                   	dec    %eax
  803d04:	c1 e0 04             	shl    $0x4,%eax
  803d07:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d0c:	8b 10                	mov    (%eax),%edx
  803d0e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d11:	89 50 02             	mov    %edx,0x2(%eax)
  803d14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d17:	8b 40 02             	mov    0x2(%eax),%eax
  803d1a:	85 c0                	test   %eax,%eax
  803d1c:	74 16                	je     803d34 <alloc_block+0x38f>
  803d1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d21:	48                   	dec    %eax
  803d22:	c1 e0 04             	shl    $0x4,%eax
  803d25:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d2a:	8b 00                	mov    (%eax),%eax
  803d2c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d2f:	89 50 06             	mov    %edx,0x6(%eax)
  803d32:	eb 12                	jmp    803d46 <alloc_block+0x3a1>
  803d34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d37:	48                   	dec    %eax
  803d38:	c1 e0 04             	shl    $0x4,%eax
  803d3b:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803d41:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d44:	89 02                	mov    %eax,(%edx)
  803d46:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d49:	48                   	dec    %eax
  803d4a:	c1 e0 04             	shl    $0x4,%eax
  803d4d:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803d53:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d56:	89 02                	mov    %eax,(%edx)
  803d58:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d5b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d65:	48                   	dec    %eax
  803d66:	89 c2                	mov    %eax,%edx
  803d68:	c1 e2 04             	shl    $0x4,%edx
  803d6b:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803d71:	8b 12                	mov    (%edx),%edx
  803d73:	42                   	inc    %edx
  803d74:	c1 e0 04             	shl    $0x4,%eax
  803d77:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d7c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803d7e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803d81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d84:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803d87:	0f 87 c5 fd ff ff    	ja     803b52 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803d8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d90:	c1 e0 04             	shl    $0x4,%eax
  803d93:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d98:	8b 00                	mov    (%eax),%eax
  803d9a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803d9d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803da1:	75 14                	jne    803db7 <alloc_block+0x412>
  803da3:	83 ec 04             	sub    $0x4,%esp
  803da6:	68 cf 53 80 00       	push   $0x8053cf
  803dab:	6a 6e                	push   $0x6e
  803dad:	68 b7 53 80 00       	push   $0x8053b7
  803db2:	e8 2b dd ff ff       	call   801ae2 <_panic>
  803db7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803dba:	8b 40 02             	mov    0x2(%eax),%eax
  803dbd:	85 c0                	test   %eax,%eax
  803dbf:	74 11                	je     803dd2 <alloc_block+0x42d>
  803dc1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803dc4:	8b 40 02             	mov    0x2(%eax),%eax
  803dc7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803dca:	8b 52 06             	mov    0x6(%edx),%edx
  803dcd:	89 50 06             	mov    %edx,0x6(%eax)
  803dd0:	eb 14                	jmp    803de6 <alloc_block+0x441>
  803dd2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803dd5:	8b 40 06             	mov    0x6(%eax),%eax
  803dd8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ddb:	c1 e2 04             	shl    $0x4,%edx
  803dde:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803de4:	89 02                	mov    %eax,(%edx)
  803de6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803de9:	8b 40 06             	mov    0x6(%eax),%eax
  803dec:	85 c0                	test   %eax,%eax
  803dee:	74 11                	je     803e01 <alloc_block+0x45c>
  803df0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803df3:	8b 40 06             	mov    0x6(%eax),%eax
  803df6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803df9:	8b 52 02             	mov    0x2(%edx),%edx
  803dfc:	89 50 02             	mov    %edx,0x2(%eax)
  803dff:	eb 14                	jmp    803e15 <alloc_block+0x470>
  803e01:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803e04:	8b 40 02             	mov    0x2(%eax),%eax
  803e07:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803e0a:	c1 e2 04             	shl    $0x4,%edx
  803e0d:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803e13:	89 02                	mov    %eax,(%edx)
  803e15:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803e18:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e1f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803e22:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e2c:	c1 e0 04             	shl    $0x4,%eax
  803e2f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e34:	8b 00                	mov    (%eax),%eax
  803e36:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e3c:	c1 e0 04             	shl    $0x4,%eax
  803e3f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e44:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803e46:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803e49:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803e4d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803e50:	83 c0 0a             	add    $0xa,%eax
  803e53:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803e56:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803e59:	c9                   	leave  
  803e5a:	c3                   	ret    

00803e5b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803e5b:	55                   	push   %ebp
  803e5c:	89 e5                	mov    %esp,%ebp
  803e5e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803e61:	8b 45 08             	mov    0x8(%ebp),%eax
  803e64:	83 e8 0a             	sub    $0xa,%eax
  803e67:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803e6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803e70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e73:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803e77:	e9 1a 01 00 00       	jmp    803f96 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803e7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e7f:	83 c0 0a             	add    $0xa,%eax
  803e82:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803e85:	ff 75 ec             	pushl  -0x14(%ebp)
  803e88:	e8 e8 fa ff ff       	call   803975 <get_block_size>
  803e8d:	83 c4 04             	add    $0x4,%esp
  803e90:	33 45 f4             	xor    -0xc(%ebp),%eax
  803e93:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803e96:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803e99:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803e9c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e9f:	8a 40 01             	mov    0x1(%eax),%al
  803ea2:	3c 01                	cmp    $0x1,%al
  803ea4:	0f 85 f9 00 00 00    	jne    803fa3 <free_block+0x148>
  803eaa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ead:	8a 10                	mov    (%eax),%dl
  803eaf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803eb2:	8a 00                	mov    (%eax),%al
  803eb4:	38 c2                	cmp    %al,%dl
  803eb6:	0f 85 e7 00 00 00    	jne    803fa3 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803ebc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ebf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803ec2:	73 06                	jae    803eca <free_block+0x6f>
  803ec4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ec7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803eca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803ece:	75 17                	jne    803ee7 <free_block+0x8c>
  803ed0:	83 ec 04             	sub    $0x4,%esp
  803ed3:	68 cf 53 80 00       	push   $0x8053cf
  803ed8:	68 83 00 00 00       	push   $0x83
  803edd:	68 b7 53 80 00       	push   $0x8053b7
  803ee2:	e8 fb db ff ff       	call   801ae2 <_panic>
  803ee7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803eea:	8b 40 02             	mov    0x2(%eax),%eax
  803eed:	85 c0                	test   %eax,%eax
  803eef:	74 11                	je     803f02 <free_block+0xa7>
  803ef1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ef4:	8b 40 02             	mov    0x2(%eax),%eax
  803ef7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803efa:	8b 52 06             	mov    0x6(%edx),%edx
  803efd:	89 50 06             	mov    %edx,0x6(%eax)
  803f00:	eb 19                	jmp    803f1b <free_block+0xc0>
  803f02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f05:	8a 00                	mov    (%eax),%al
  803f07:	0f b6 d0             	movzbl %al,%edx
  803f0a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f0d:	8b 40 06             	mov    0x6(%eax),%eax
  803f10:	c1 e2 04             	shl    $0x4,%edx
  803f13:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803f19:	89 02                	mov    %eax,(%edx)
  803f1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f1e:	8b 40 06             	mov    0x6(%eax),%eax
  803f21:	85 c0                	test   %eax,%eax
  803f23:	74 11                	je     803f36 <free_block+0xdb>
  803f25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f28:	8b 40 06             	mov    0x6(%eax),%eax
  803f2b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803f2e:	8b 52 02             	mov    0x2(%edx),%edx
  803f31:	89 50 02             	mov    %edx,0x2(%eax)
  803f34:	eb 19                	jmp    803f4f <free_block+0xf4>
  803f36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f39:	8a 00                	mov    (%eax),%al
  803f3b:	0f b6 d0             	movzbl %al,%edx
  803f3e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f41:	8b 40 02             	mov    0x2(%eax),%eax
  803f44:	c1 e2 04             	shl    $0x4,%edx
  803f47:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803f4d:	89 02                	mov    %eax,(%edx)
  803f4f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f52:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f59:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f5c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f63:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f66:	8a 00                	mov    (%eax),%al
  803f68:	0f b6 c0             	movzbl %al,%eax
  803f6b:	89 c2                	mov    %eax,%edx
  803f6d:	c1 e2 04             	shl    $0x4,%edx
  803f70:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803f76:	8b 12                	mov    (%edx),%edx
  803f78:	4a                   	dec    %edx
  803f79:	c1 e0 04             	shl    $0x4,%eax
  803f7c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f81:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803f83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f86:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803f89:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f8c:	8a 00                	mov    (%eax),%al
  803f8e:	8d 50 01             	lea    0x1(%eax),%edx
  803f91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f94:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803f96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f99:	8a 00                	mov    (%eax),%al
  803f9b:	3c 0b                	cmp    $0xb,%al
  803f9d:	0f 86 d9 fe ff ff    	jbe    803e7c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fa6:	8a 00                	mov    (%eax),%al
  803fa8:	3c 0b                	cmp    $0xb,%al
  803faa:	76 1c                	jbe    803fc8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803fac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803faf:	83 c0 0a             	add    $0xa,%eax
  803fb2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803fb5:	83 ec 0c             	sub    $0xc,%esp
  803fb8:	ff 75 e0             	pushl  -0x20(%ebp)
  803fbb:	e8 af ee ff ff       	call   802e6f <delete_buddy_space>
  803fc0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803fc3:	e9 af 00 00 00       	jmp    804077 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803fc8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803fcc:	75 17                	jne    803fe5 <free_block+0x18a>
  803fce:	83 ec 04             	sub    $0x4,%esp
  803fd1:	68 94 53 80 00       	push   $0x805394
  803fd6:	68 8d 00 00 00       	push   $0x8d
  803fdb:	68 b7 53 80 00       	push   $0x8053b7
  803fe0:	e8 fd da ff ff       	call   801ae2 <_panic>
  803fe5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fe8:	8a 00                	mov    (%eax),%al
  803fea:	0f b6 c0             	movzbl %al,%eax
  803fed:	c1 e0 04             	shl    $0x4,%eax
  803ff0:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ff5:	8b 10                	mov    (%eax),%edx
  803ff7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ffa:	89 50 02             	mov    %edx,0x2(%eax)
  803ffd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804000:	8b 40 02             	mov    0x2(%eax),%eax
  804003:	85 c0                	test   %eax,%eax
  804005:	74 1a                	je     804021 <free_block+0x1c6>
  804007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80400a:	8a 00                	mov    (%eax),%al
  80400c:	0f b6 c0             	movzbl %al,%eax
  80400f:	c1 e0 04             	shl    $0x4,%eax
  804012:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804017:	8b 00                	mov    (%eax),%eax
  804019:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80401c:	89 50 06             	mov    %edx,0x6(%eax)
  80401f:	eb 16                	jmp    804037 <free_block+0x1dc>
  804021:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804024:	8a 00                	mov    (%eax),%al
  804026:	0f b6 c0             	movzbl %al,%eax
  804029:	c1 e0 04             	shl    $0x4,%eax
  80402c:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804032:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804035:	89 02                	mov    %eax,(%edx)
  804037:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80403a:	8a 00                	mov    (%eax),%al
  80403c:	0f b6 c0             	movzbl %al,%eax
  80403f:	c1 e0 04             	shl    $0x4,%eax
  804042:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804048:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80404b:	89 02                	mov    %eax,(%edx)
  80404d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804050:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804057:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80405a:	8a 00                	mov    (%eax),%al
  80405c:	0f b6 c0             	movzbl %al,%eax
  80405f:	89 c2                	mov    %eax,%edx
  804061:	c1 e2 04             	shl    $0x4,%edx
  804064:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80406a:	8b 12                	mov    (%edx),%edx
  80406c:	42                   	inc    %edx
  80406d:	c1 e0 04             	shl    $0x4,%eax
  804070:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804075:	89 10                	mov    %edx,(%eax)
}
  804077:	90                   	nop
  804078:	c9                   	leave  
  804079:	c3                   	ret    

0080407a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80407a:	55                   	push   %ebp
  80407b:	89 e5                	mov    %esp,%ebp
  80407d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804080:	83 ec 04             	sub    $0x4,%esp
  804083:	68 f0 53 80 00       	push   $0x8053f0
  804088:	68 9c 00 00 00       	push   $0x9c
  80408d:	68 b7 53 80 00       	push   $0x8053b7
  804092:	e8 4b da ff ff       	call   801ae2 <_panic>
  804097:	90                   	nop

00804098 <__udivdi3>:
  804098:	55                   	push   %ebp
  804099:	57                   	push   %edi
  80409a:	56                   	push   %esi
  80409b:	53                   	push   %ebx
  80409c:	83 ec 1c             	sub    $0x1c,%esp
  80409f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8040a3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8040a7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8040ab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8040af:	89 ca                	mov    %ecx,%edx
  8040b1:	89 f8                	mov    %edi,%eax
  8040b3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8040b7:	85 f6                	test   %esi,%esi
  8040b9:	75 2d                	jne    8040e8 <__udivdi3+0x50>
  8040bb:	39 cf                	cmp    %ecx,%edi
  8040bd:	77 65                	ja     804124 <__udivdi3+0x8c>
  8040bf:	89 fd                	mov    %edi,%ebp
  8040c1:	85 ff                	test   %edi,%edi
  8040c3:	75 0b                	jne    8040d0 <__udivdi3+0x38>
  8040c5:	b8 01 00 00 00       	mov    $0x1,%eax
  8040ca:	31 d2                	xor    %edx,%edx
  8040cc:	f7 f7                	div    %edi
  8040ce:	89 c5                	mov    %eax,%ebp
  8040d0:	31 d2                	xor    %edx,%edx
  8040d2:	89 c8                	mov    %ecx,%eax
  8040d4:	f7 f5                	div    %ebp
  8040d6:	89 c1                	mov    %eax,%ecx
  8040d8:	89 d8                	mov    %ebx,%eax
  8040da:	f7 f5                	div    %ebp
  8040dc:	89 cf                	mov    %ecx,%edi
  8040de:	89 fa                	mov    %edi,%edx
  8040e0:	83 c4 1c             	add    $0x1c,%esp
  8040e3:	5b                   	pop    %ebx
  8040e4:	5e                   	pop    %esi
  8040e5:	5f                   	pop    %edi
  8040e6:	5d                   	pop    %ebp
  8040e7:	c3                   	ret    
  8040e8:	39 ce                	cmp    %ecx,%esi
  8040ea:	77 28                	ja     804114 <__udivdi3+0x7c>
  8040ec:	0f bd fe             	bsr    %esi,%edi
  8040ef:	83 f7 1f             	xor    $0x1f,%edi
  8040f2:	75 40                	jne    804134 <__udivdi3+0x9c>
  8040f4:	39 ce                	cmp    %ecx,%esi
  8040f6:	72 0a                	jb     804102 <__udivdi3+0x6a>
  8040f8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8040fc:	0f 87 9e 00 00 00    	ja     8041a0 <__udivdi3+0x108>
  804102:	b8 01 00 00 00       	mov    $0x1,%eax
  804107:	89 fa                	mov    %edi,%edx
  804109:	83 c4 1c             	add    $0x1c,%esp
  80410c:	5b                   	pop    %ebx
  80410d:	5e                   	pop    %esi
  80410e:	5f                   	pop    %edi
  80410f:	5d                   	pop    %ebp
  804110:	c3                   	ret    
  804111:	8d 76 00             	lea    0x0(%esi),%esi
  804114:	31 ff                	xor    %edi,%edi
  804116:	31 c0                	xor    %eax,%eax
  804118:	89 fa                	mov    %edi,%edx
  80411a:	83 c4 1c             	add    $0x1c,%esp
  80411d:	5b                   	pop    %ebx
  80411e:	5e                   	pop    %esi
  80411f:	5f                   	pop    %edi
  804120:	5d                   	pop    %ebp
  804121:	c3                   	ret    
  804122:	66 90                	xchg   %ax,%ax
  804124:	89 d8                	mov    %ebx,%eax
  804126:	f7 f7                	div    %edi
  804128:	31 ff                	xor    %edi,%edi
  80412a:	89 fa                	mov    %edi,%edx
  80412c:	83 c4 1c             	add    $0x1c,%esp
  80412f:	5b                   	pop    %ebx
  804130:	5e                   	pop    %esi
  804131:	5f                   	pop    %edi
  804132:	5d                   	pop    %ebp
  804133:	c3                   	ret    
  804134:	bd 20 00 00 00       	mov    $0x20,%ebp
  804139:	89 eb                	mov    %ebp,%ebx
  80413b:	29 fb                	sub    %edi,%ebx
  80413d:	89 f9                	mov    %edi,%ecx
  80413f:	d3 e6                	shl    %cl,%esi
  804141:	89 c5                	mov    %eax,%ebp
  804143:	88 d9                	mov    %bl,%cl
  804145:	d3 ed                	shr    %cl,%ebp
  804147:	89 e9                	mov    %ebp,%ecx
  804149:	09 f1                	or     %esi,%ecx
  80414b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80414f:	89 f9                	mov    %edi,%ecx
  804151:	d3 e0                	shl    %cl,%eax
  804153:	89 c5                	mov    %eax,%ebp
  804155:	89 d6                	mov    %edx,%esi
  804157:	88 d9                	mov    %bl,%cl
  804159:	d3 ee                	shr    %cl,%esi
  80415b:	89 f9                	mov    %edi,%ecx
  80415d:	d3 e2                	shl    %cl,%edx
  80415f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804163:	88 d9                	mov    %bl,%cl
  804165:	d3 e8                	shr    %cl,%eax
  804167:	09 c2                	or     %eax,%edx
  804169:	89 d0                	mov    %edx,%eax
  80416b:	89 f2                	mov    %esi,%edx
  80416d:	f7 74 24 0c          	divl   0xc(%esp)
  804171:	89 d6                	mov    %edx,%esi
  804173:	89 c3                	mov    %eax,%ebx
  804175:	f7 e5                	mul    %ebp
  804177:	39 d6                	cmp    %edx,%esi
  804179:	72 19                	jb     804194 <__udivdi3+0xfc>
  80417b:	74 0b                	je     804188 <__udivdi3+0xf0>
  80417d:	89 d8                	mov    %ebx,%eax
  80417f:	31 ff                	xor    %edi,%edi
  804181:	e9 58 ff ff ff       	jmp    8040de <__udivdi3+0x46>
  804186:	66 90                	xchg   %ax,%ax
  804188:	8b 54 24 08          	mov    0x8(%esp),%edx
  80418c:	89 f9                	mov    %edi,%ecx
  80418e:	d3 e2                	shl    %cl,%edx
  804190:	39 c2                	cmp    %eax,%edx
  804192:	73 e9                	jae    80417d <__udivdi3+0xe5>
  804194:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804197:	31 ff                	xor    %edi,%edi
  804199:	e9 40 ff ff ff       	jmp    8040de <__udivdi3+0x46>
  80419e:	66 90                	xchg   %ax,%ax
  8041a0:	31 c0                	xor    %eax,%eax
  8041a2:	e9 37 ff ff ff       	jmp    8040de <__udivdi3+0x46>
  8041a7:	90                   	nop

008041a8 <__umoddi3>:
  8041a8:	55                   	push   %ebp
  8041a9:	57                   	push   %edi
  8041aa:	56                   	push   %esi
  8041ab:	53                   	push   %ebx
  8041ac:	83 ec 1c             	sub    $0x1c,%esp
  8041af:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8041b3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8041b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8041bb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8041bf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8041c3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8041c7:	89 f3                	mov    %esi,%ebx
  8041c9:	89 fa                	mov    %edi,%edx
  8041cb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8041cf:	89 34 24             	mov    %esi,(%esp)
  8041d2:	85 c0                	test   %eax,%eax
  8041d4:	75 1a                	jne    8041f0 <__umoddi3+0x48>
  8041d6:	39 f7                	cmp    %esi,%edi
  8041d8:	0f 86 a2 00 00 00    	jbe    804280 <__umoddi3+0xd8>
  8041de:	89 c8                	mov    %ecx,%eax
  8041e0:	89 f2                	mov    %esi,%edx
  8041e2:	f7 f7                	div    %edi
  8041e4:	89 d0                	mov    %edx,%eax
  8041e6:	31 d2                	xor    %edx,%edx
  8041e8:	83 c4 1c             	add    $0x1c,%esp
  8041eb:	5b                   	pop    %ebx
  8041ec:	5e                   	pop    %esi
  8041ed:	5f                   	pop    %edi
  8041ee:	5d                   	pop    %ebp
  8041ef:	c3                   	ret    
  8041f0:	39 f0                	cmp    %esi,%eax
  8041f2:	0f 87 ac 00 00 00    	ja     8042a4 <__umoddi3+0xfc>
  8041f8:	0f bd e8             	bsr    %eax,%ebp
  8041fb:	83 f5 1f             	xor    $0x1f,%ebp
  8041fe:	0f 84 ac 00 00 00    	je     8042b0 <__umoddi3+0x108>
  804204:	bf 20 00 00 00       	mov    $0x20,%edi
  804209:	29 ef                	sub    %ebp,%edi
  80420b:	89 fe                	mov    %edi,%esi
  80420d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804211:	89 e9                	mov    %ebp,%ecx
  804213:	d3 e0                	shl    %cl,%eax
  804215:	89 d7                	mov    %edx,%edi
  804217:	89 f1                	mov    %esi,%ecx
  804219:	d3 ef                	shr    %cl,%edi
  80421b:	09 c7                	or     %eax,%edi
  80421d:	89 e9                	mov    %ebp,%ecx
  80421f:	d3 e2                	shl    %cl,%edx
  804221:	89 14 24             	mov    %edx,(%esp)
  804224:	89 d8                	mov    %ebx,%eax
  804226:	d3 e0                	shl    %cl,%eax
  804228:	89 c2                	mov    %eax,%edx
  80422a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80422e:	d3 e0                	shl    %cl,%eax
  804230:	89 44 24 04          	mov    %eax,0x4(%esp)
  804234:	8b 44 24 08          	mov    0x8(%esp),%eax
  804238:	89 f1                	mov    %esi,%ecx
  80423a:	d3 e8                	shr    %cl,%eax
  80423c:	09 d0                	or     %edx,%eax
  80423e:	d3 eb                	shr    %cl,%ebx
  804240:	89 da                	mov    %ebx,%edx
  804242:	f7 f7                	div    %edi
  804244:	89 d3                	mov    %edx,%ebx
  804246:	f7 24 24             	mull   (%esp)
  804249:	89 c6                	mov    %eax,%esi
  80424b:	89 d1                	mov    %edx,%ecx
  80424d:	39 d3                	cmp    %edx,%ebx
  80424f:	0f 82 87 00 00 00    	jb     8042dc <__umoddi3+0x134>
  804255:	0f 84 91 00 00 00    	je     8042ec <__umoddi3+0x144>
  80425b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80425f:	29 f2                	sub    %esi,%edx
  804261:	19 cb                	sbb    %ecx,%ebx
  804263:	89 d8                	mov    %ebx,%eax
  804265:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804269:	d3 e0                	shl    %cl,%eax
  80426b:	89 e9                	mov    %ebp,%ecx
  80426d:	d3 ea                	shr    %cl,%edx
  80426f:	09 d0                	or     %edx,%eax
  804271:	89 e9                	mov    %ebp,%ecx
  804273:	d3 eb                	shr    %cl,%ebx
  804275:	89 da                	mov    %ebx,%edx
  804277:	83 c4 1c             	add    $0x1c,%esp
  80427a:	5b                   	pop    %ebx
  80427b:	5e                   	pop    %esi
  80427c:	5f                   	pop    %edi
  80427d:	5d                   	pop    %ebp
  80427e:	c3                   	ret    
  80427f:	90                   	nop
  804280:	89 fd                	mov    %edi,%ebp
  804282:	85 ff                	test   %edi,%edi
  804284:	75 0b                	jne    804291 <__umoddi3+0xe9>
  804286:	b8 01 00 00 00       	mov    $0x1,%eax
  80428b:	31 d2                	xor    %edx,%edx
  80428d:	f7 f7                	div    %edi
  80428f:	89 c5                	mov    %eax,%ebp
  804291:	89 f0                	mov    %esi,%eax
  804293:	31 d2                	xor    %edx,%edx
  804295:	f7 f5                	div    %ebp
  804297:	89 c8                	mov    %ecx,%eax
  804299:	f7 f5                	div    %ebp
  80429b:	89 d0                	mov    %edx,%eax
  80429d:	e9 44 ff ff ff       	jmp    8041e6 <__umoddi3+0x3e>
  8042a2:	66 90                	xchg   %ax,%ax
  8042a4:	89 c8                	mov    %ecx,%eax
  8042a6:	89 f2                	mov    %esi,%edx
  8042a8:	83 c4 1c             	add    $0x1c,%esp
  8042ab:	5b                   	pop    %ebx
  8042ac:	5e                   	pop    %esi
  8042ad:	5f                   	pop    %edi
  8042ae:	5d                   	pop    %ebp
  8042af:	c3                   	ret    
  8042b0:	3b 04 24             	cmp    (%esp),%eax
  8042b3:	72 06                	jb     8042bb <__umoddi3+0x113>
  8042b5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8042b9:	77 0f                	ja     8042ca <__umoddi3+0x122>
  8042bb:	89 f2                	mov    %esi,%edx
  8042bd:	29 f9                	sub    %edi,%ecx
  8042bf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8042c3:	89 14 24             	mov    %edx,(%esp)
  8042c6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8042ca:	8b 44 24 04          	mov    0x4(%esp),%eax
  8042ce:	8b 14 24             	mov    (%esp),%edx
  8042d1:	83 c4 1c             	add    $0x1c,%esp
  8042d4:	5b                   	pop    %ebx
  8042d5:	5e                   	pop    %esi
  8042d6:	5f                   	pop    %edi
  8042d7:	5d                   	pop    %ebp
  8042d8:	c3                   	ret    
  8042d9:	8d 76 00             	lea    0x0(%esi),%esi
  8042dc:	2b 04 24             	sub    (%esp),%eax
  8042df:	19 fa                	sbb    %edi,%edx
  8042e1:	89 d1                	mov    %edx,%ecx
  8042e3:	89 c6                	mov    %eax,%esi
  8042e5:	e9 71 ff ff ff       	jmp    80425b <__umoddi3+0xb3>
  8042ea:	66 90                	xchg   %ax,%ax
  8042ec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8042f0:	72 ea                	jb     8042dc <__umoddi3+0x134>
  8042f2:	89 d9                	mov    %ebx,%ecx
  8042f4:	e9 62 ff ff ff       	jmp    80425b <__umoddi3+0xb3>
