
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
  800067:	e8 09 3a 00 00       	call   803a75 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 4c 3a 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 c3 32 00 00       	call   80338a <malloc>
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
  8000df:	e8 91 39 00 00       	call   803a75 <sys_calculate_free_frames>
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
  80012c:	e8 94 21 00 00       	call   8022c5 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 87 39 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 49 80 00       	push   $0x80495c
  800150:	6a 0c                	push   $0xc
  800152:	e8 6e 21 00 00       	call   8022c5 <cprintf_colored>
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
  800174:	e8 fc 38 00 00       	call   803a75 <sys_calculate_free_frames>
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
  8001b9:	e8 b7 38 00 00       	call   803a75 <sys_calculate_free_frames>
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
  8001ff:	e8 c1 20 00 00       	call   8022c5 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 b4 38 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 4a 80 00       	push   $0x804a60
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 94 20 00 00       	call   8022c5 <cprintf_colored>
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
  800270:	e8 8b 3b 00 00       	call   803e00 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 4a 80 00       	push   $0x804ad8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 2f 20 00 00       	call   8022c5 <cprintf_colored>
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
  8002ae:	e8 c2 37 00 00       	call   803a75 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 05 38 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 ff 32 00 00       	call   8035d0 <free>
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
  8002fc:	e8 bf 37 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 4b 80 00       	push   $0x804b10
  800318:	6a 0c                	push   $0xc
  80031a:	e8 a6 1f 00 00       	call   8022c5 <cprintf_colored>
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
  8003bb:	e8 05 1f 00 00       	call   8022c5 <cprintf_colored>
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
  8003d8:	e8 23 3a 00 00       	call   803e00 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 4b 80 00       	push   $0x804b98
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 c7 1e 00 00       	call   8022c5 <cprintf_colored>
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
  80041b:	e8 a5 1e 00 00       	call   8022c5 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 5d 2f 00 00       	call   80338a <malloc>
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
  800480:	e8 40 1e 00 00       	call   8022c5 <cprintf_colored>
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
  800549:	e8 77 1d 00 00       	call   8022c5 <cprintf_colored>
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
  800623:	e8 9d 1c 00 00       	call   8022c5 <cprintf_colored>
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
  8006fd:	e8 c3 1b 00 00       	call   8022c5 <cprintf_colored>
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
  8007d7:	e8 e9 1a 00 00       	call   8022c5 <cprintf_colored>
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
  8008b1:	e8 0f 1a 00 00       	call   8022c5 <cprintf_colored>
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
  80098b:	e8 35 19 00 00       	call   8022c5 <cprintf_colored>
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
  800a89:	e8 37 18 00 00       	call   8022c5 <cprintf_colored>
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
  800b87:	e8 39 17 00 00       	call   8022c5 <cprintf_colored>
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
  800c85:	e8 3b 16 00 00       	call   8022c5 <cprintf_colored>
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
  800d83:	e8 3d 15 00 00       	call   8022c5 <cprintf_colored>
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
  800e70:	e8 50 14 00 00       	call   8022c5 <cprintf_colored>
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
  800f5d:	e8 63 13 00 00       	call   8022c5 <cprintf_colored>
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
  80104a:	e8 76 12 00 00       	call   8022c5 <cprintf_colored>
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
  80106d:	e8 53 12 00 00       	call   8022c5 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 ea 29 00 00       	call   803a75 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 2a 2a 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 c4 22 00 00       	call   80338a <malloc>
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
  8010f7:	e8 c9 11 00 00       	call   8022c5 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 bc 29 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 4c 80 00       	push   $0x804cf8
  801121:	6a 0c                	push   $0xc
  801123:	e8 9d 11 00 00       	call   8022c5 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 45 29 00 00       	call   803a75 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 4d 80 00       	push   $0x804d68
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 71 11 00 00       	call   8022c5 <cprintf_colored>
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
  80117e:	e8 07 22 00 00       	call   80338a <malloc>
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
  80122c:	e8 94 10 00 00       	call   8022c5 <cprintf_colored>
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
  801256:	e8 a5 2b 00 00       	call   803e00 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4e 80 00       	push   $0x804e10
  801275:	6a 0c                	push   $0xc
  801277:	e8 49 10 00 00       	call   8022c5 <cprintf_colored>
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
  801297:	e8 c3 18 00 00       	call   802b5f <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 b9 27 00 00       	call   803a75 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 fc 27 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 d3 0f 00 00       	call   8022c5 <cprintf_colored>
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
  801348:	e8 7d 0c 00 00       	call   801fca <_panic>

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
  8013a0:	e8 25 0c 00 00       	call   801fca <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4e 80 00       	push   $0x804ee8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 11 0f 00 00       	call   8022c5 <cprintf_colored>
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
  8013ea:	e8 d6 0e 00 00       	call   8022c5 <cprintf_colored>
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
  801427:	e8 99 0e 00 00       	call   8022c5 <cprintf_colored>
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
  8014a6:	e8 1a 0e 00 00       	call   8022c5 <cprintf_colored>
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
  801561:	e8 5f 0d 00 00       	call   8022c5 <cprintf_colored>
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
  801605:	e8 bb 0c 00 00       	call   8022c5 <cprintf_colored>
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
  801632:	e8 8e 0c 00 00       	call   8022c5 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 73 24 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 50 80 00       	push   $0x80508c
  801667:	6a 0c                	push   $0xc
  801669:	e8 57 0c 00 00       	call   8022c5 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 fc 23 00 00       	call   803a75 <sys_calculate_free_frames>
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
  8016d4:	e8 ec 0b 00 00       	call   8022c5 <cprintf_colored>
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
  801707:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80170d:	a1 38 62 94 00       	mov    0x946238,%eax
  801712:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801718:	39 c2                	cmp    %eax,%edx
  80171a:	72 14                	jb     801730 <_main+0x42>
			panic("InitialWSError1: Please increase the WS size");
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	68 50 51 80 00       	push   $0x805150
  801724:	6a 16                	push   $0x16
  801726:	68 7d 51 80 00       	push   $0x80517d
  80172b:	e8 9a 08 00 00       	call   801fca <_panic>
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
  801741:	e8 7f 0b 00 00       	call   8022c5 <cprintf_colored>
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
  8017aa:	e8 16 0b 00 00       	call   8022c5 <cprintf_colored>
  8017af:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8017b2:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8017b9:	e8 b7 22 00 00       	call   803a75 <sys_calculate_free_frames>
  8017be:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8017c1:	e8 fa 22 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  8017c6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		int remainPagesInWS = myEnv->page_WS_max_size - LIST_SIZE(&(myEnv->page_WS_active_list)) ;
  8017c9:	a1 38 62 94 00       	mov    0x946238,%eax
  8017ce:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8017d4:	a1 38 62 94 00       	mov    0x946238,%eax
  8017d9:	8b 80 98 00 00 00    	mov    0x98(%eax),%eax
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
  801823:	e8 62 1b 00 00       	call   80338a <malloc>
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
  801879:	e8 1a 0a 00 00       	call   802298 <cprintf>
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
  8018a2:	e8 f1 09 00 00       	call   802298 <cprintf>
  8018a7:	83 c4 10             	add    $0x10,%esp
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  8018aa:	8b 45 a8             	mov    -0x58(%ebp),%eax
  8018ad:	83 ec 0c             	sub    $0xc,%esp
  8018b0:	50                   	push   %eax
  8018b1:	e8 d4 1a 00 00       	call   80338a <malloc>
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
  801918:	e8 a8 09 00 00       	call   8022c5 <cprintf_colored>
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
  801953:	e8 40 09 00 00       	call   802298 <cprintf>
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
  801975:	e8 10 1a 00 00       	call   80338a <malloc>
  80197a:	83 c4 10             	add    $0x10,%esp
		}
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  80197d:	e8 3e 21 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  801982:	89 45 8c             	mov    %eax,-0x74(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801985:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801988:	3b 45 8c             	cmp    -0x74(%ebp),%eax
  80198b:	74 19                	je     8019a6 <_main+0x2b8>
  80198d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801994:	83 ec 08             	sub    $0x8,%esp
  801997:	68 8c 50 80 00       	push   $0x80508c
  80199c:	6a 0c                	push   $0xc
  80199e:	e8 22 09 00 00       	call   8022c5 <cprintf_colored>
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
  8019c1:	e8 ff 08 00 00       	call   8022c5 <cprintf_colored>
  8019c6:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8019c9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8019d0:	e8 a0 20 00 00       	call   803a75 <sys_calculate_free_frames>
  8019d5:	89 45 88             	mov    %eax,-0x78(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8019d8:	e8 e3 20 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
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
  801a0e:	e8 77 19 00 00       	call   80338a <malloc>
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
  801a7c:	e8 44 08 00 00       	call   8022c5 <cprintf_colored>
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
  801a9b:	e8 20 20 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  801aa0:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801aa6:	8b 45 84             	mov    -0x7c(%ebp),%eax
  801aa9:	3b 85 70 ff ff ff    	cmp    -0x90(%ebp),%eax
  801aaf:	74 19                	je     801aca <_main+0x3dc>
  801ab1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ab8:	83 ec 08             	sub    $0x8,%esp
  801abb:	68 00 53 80 00       	push   $0x805300
  801ac0:	6a 0c                	push   $0xc
  801ac2:	e8 fe 07 00 00       	call   8022c5 <cprintf_colored>
  801ac7:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801aca:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801acd:	e8 a3 1f 00 00       	call   803a75 <sys_calculate_free_frames>
  801ad2:	29 c3                	sub    %eax,%ebx
  801ad4:	89 da                	mov    %ebx,%edx
  801ad6:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  801adc:	39 c2                	cmp    %eax,%edx
  801ade:	74 29                	je     801b09 <_main+0x41b>
  801ae0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ae7:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801aea:	e8 86 1f 00 00       	call   803a75 <sys_calculate_free_frames>
  801aef:	29 c3                	sub    %eax,%ebx
  801af1:	89 d8                	mov    %ebx,%eax
  801af3:	50                   	push   %eax
  801af4:	ff b5 74 ff ff ff    	pushl  -0x8c(%ebp)
  801afa:	68 6c 53 80 00       	push   $0x80536c
  801aff:	6a 0c                	push   $0xc
  801b01:	e8 bf 07 00 00       	call   8022c5 <cprintf_colored>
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
  801b1d:	e8 a3 07 00 00       	call   8022c5 <cprintf_colored>
  801b22:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801b25:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801b2c:	e8 44 1f 00 00       	call   803a75 <sys_calculate_free_frames>
  801b31:	89 85 6c ff ff ff    	mov    %eax,-0x94(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  801b37:	e8 84 1f 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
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
  801b6f:	e8 16 18 00 00       	call   80338a <malloc>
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
  801bcf:	e8 f1 06 00 00       	call   8022c5 <cprintf_colored>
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
  801bee:	e8 cd 1e 00 00       	call   803ac0 <sys_pf_calculate_allocated_pages>
  801bf3:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801bf9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  801bff:	3b 85 50 ff ff ff    	cmp    -0xb0(%ebp),%eax
  801c05:	74 19                	je     801c20 <_main+0x532>
  801c07:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c0e:	83 ec 08             	sub    $0x8,%esp
  801c11:	68 8c 50 80 00       	push   $0x80508c
  801c16:	6a 0c                	push   $0xc
  801c18:	e8 a8 06 00 00       	call   8022c5 <cprintf_colored>
  801c1d:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801c20:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c26:	e8 4a 1e 00 00       	call   803a75 <sys_calculate_free_frames>
  801c2b:	29 c3                	sub    %eax,%ebx
  801c2d:	89 da                	mov    %ebx,%edx
  801c2f:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  801c35:	39 c2                	cmp    %eax,%edx
  801c37:	74 2c                	je     801c65 <_main+0x577>
  801c39:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c40:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c46:	e8 2a 1e 00 00       	call   803a75 <sys_calculate_free_frames>
  801c4b:	29 c3                	sub    %eax,%ebx
  801c4d:	89 d8                	mov    %ebx,%eax
  801c4f:	50                   	push   %eax
  801c50:	ff b5 54 ff ff ff    	pushl  -0xac(%ebp)
  801c56:	68 34 54 80 00       	push   $0x805434
  801c5b:	6a 0c                	push   $0xc
  801c5d:	e8 63 06 00 00       	call   8022c5 <cprintf_colored>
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
  801c79:	e8 47 06 00 00       	call   8022c5 <cprintf_colored>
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
  801d13:	e8 ad 05 00 00       	call   8022c5 <cprintf_colored>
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
  801d5b:	e8 65 05 00 00       	call   8022c5 <cprintf_colored>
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
  801d75:	e8 c3 1e 00 00       	call   803c3d <sys_getenvindex>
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
  801d94:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d99:	a1 38 62 94 00       	mov    0x946238,%eax
  801d9e:	8a 40 18             	mov    0x18(%eax),%al
  801da1:	84 c0                	test   %al,%al
  801da3:	74 0d                	je     801db2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801da5:	a1 38 62 94 00       	mov    0x946238,%eax
  801daa:	83 c0 18             	add    $0x18,%eax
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
  801dda:	0f 84 b8 01 00 00    	je     801f98 <libmain+0x22f>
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
  801e1e:	e8 1a 20 00 00       	call   803e3d <sys_utilities>
  801e23:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e26:	e8 9a 1b 00 00       	call   8039c5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e2b:	83 ec 0c             	sub    $0xc,%esp
  801e2e:	68 94 55 80 00       	push   $0x805594
  801e33:	e8 60 04 00 00       	call   802298 <cprintf>
  801e38:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	74 58                	je     801e9a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e42:	e8 14 20 00 00       	call   803e5b <sys_get_optimal_num_faults>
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
  801e7d:	e8 bb 1f 00 00       	call   803e3d <sys_utilities>
  801e82:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e85:	83 ec 08             	sub    $0x8,%esp
  801e88:	ff 75 dc             	pushl  -0x24(%ebp)
  801e8b:	68 bc 55 80 00       	push   $0x8055bc
  801e90:	e8 03 04 00 00       	call   802298 <cprintf>
  801e95:	83 c4 10             	add    $0x10,%esp
  801e98:	eb 59                	jmp    801ef3 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e9a:	a1 38 62 94 00       	mov    0x946238,%eax
  801e9f:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801ea5:	a1 38 62 94 00       	mov    0x946238,%eax
  801eaa:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801eb0:	83 ec 04             	sub    $0x4,%esp
  801eb3:	52                   	push   %edx
  801eb4:	50                   	push   %eax
  801eb5:	68 e0 55 80 00       	push   $0x8055e0
  801eba:	e8 d9 03 00 00       	call   802298 <cprintf>
  801ebf:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801ec2:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec7:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801ecd:	a1 38 62 94 00       	mov    0x946238,%eax
  801ed2:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801ed8:	a1 38 62 94 00       	mov    0x946238,%eax
  801edd:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801ee3:	51                   	push   %ecx
  801ee4:	52                   	push   %edx
  801ee5:	50                   	push   %eax
  801ee6:	68 08 56 80 00       	push   $0x805608
  801eeb:	e8 a8 03 00 00       	call   802298 <cprintf>
  801ef0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801ef3:	a1 38 62 94 00       	mov    0x946238,%eax
  801ef8:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801efe:	83 ec 08             	sub    $0x8,%esp
  801f01:	50                   	push   %eax
  801f02:	68 60 56 80 00       	push   $0x805660
  801f07:	e8 8c 03 00 00       	call   802298 <cprintf>
  801f0c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801f0f:	83 ec 0c             	sub    $0xc,%esp
  801f12:	68 74 56 80 00       	push   $0x805674
  801f17:	e8 7c 03 00 00       	call   802298 <cprintf>
  801f1c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f26:	eb 29                	jmp    801f51 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f28:	a1 38 62 94 00       	mov    0x946238,%eax
  801f2d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f30:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f36:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801f3a:	83 ec 04             	sub    $0x4,%esp
  801f3d:	50                   	push   %eax
  801f3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f41:	68 8b 56 80 00       	push   $0x80568b
  801f46:	e8 4d 03 00 00       	call   802298 <cprintf>
  801f4b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f4e:	ff 45 e4             	incl   -0x1c(%ebp)
  801f51:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801f55:	7e d1                	jle    801f28 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f57:	83 ec 0c             	sub    $0xc,%esp
  801f5a:	68 9a 56 80 00       	push   $0x80569a
  801f5f:	e8 34 03 00 00       	call   802298 <cprintf>
  801f64:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801f67:	a1 38 62 94 00       	mov    0x946238,%eax
  801f6c:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801f72:	83 ec 08             	sub    $0x8,%esp
  801f75:	50                   	push   %eax
  801f76:	68 9e 56 80 00       	push   $0x80569e
  801f7b:	e8 18 03 00 00       	call   802298 <cprintf>
  801f80:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f83:	83 ec 0c             	sub    $0xc,%esp
  801f86:	68 94 55 80 00       	push   $0x805594
  801f8b:	e8 08 03 00 00       	call   802298 <cprintf>
  801f90:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f93:	e8 47 1a 00 00       	call   8039df <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801f98:	e8 1f 00 00 00       	call   801fbc <exit>
}
  801f9d:	90                   	nop
  801f9e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fa1:	5b                   	pop    %ebx
  801fa2:	5e                   	pop    %esi
  801fa3:	5f                   	pop    %edi
  801fa4:	5d                   	pop    %ebp
  801fa5:	c3                   	ret    

00801fa6 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fa6:	55                   	push   %ebp
  801fa7:	89 e5                	mov    %esp,%ebp
  801fa9:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fac:	83 ec 0c             	sub    $0xc,%esp
  801faf:	6a 00                	push   $0x0
  801fb1:	e8 53 1c 00 00       	call   803c09 <sys_destroy_env>
  801fb6:	83 c4 10             	add    $0x10,%esp
}
  801fb9:	90                   	nop
  801fba:	c9                   	leave  
  801fbb:	c3                   	ret    

00801fbc <exit>:

void
exit(void)
{
  801fbc:	55                   	push   %ebp
  801fbd:	89 e5                	mov    %esp,%ebp
  801fbf:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fc2:	e8 a8 1c 00 00       	call   803c6f <sys_exit_env>
}
  801fc7:	90                   	nop
  801fc8:	c9                   	leave  
  801fc9:	c3                   	ret    

00801fca <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fca:	55                   	push   %ebp
  801fcb:	89 e5                	mov    %esp,%ebp
  801fcd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fd0:	8d 45 10             	lea    0x10(%ebp),%eax
  801fd3:	83 c0 04             	add    $0x4,%eax
  801fd6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fd9:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fde:	85 c0                	test   %eax,%eax
  801fe0:	74 16                	je     801ff8 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fe2:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fe7:	83 ec 08             	sub    $0x8,%esp
  801fea:	50                   	push   %eax
  801feb:	68 80 57 80 00       	push   $0x805780
  801ff0:	e8 a3 02 00 00       	call   802298 <cprintf>
  801ff5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801ff8:	a1 04 60 80 00       	mov    0x806004,%eax
  801ffd:	83 ec 0c             	sub    $0xc,%esp
  802000:	ff 75 0c             	pushl  0xc(%ebp)
  802003:	ff 75 08             	pushl  0x8(%ebp)
  802006:	50                   	push   %eax
  802007:	68 88 57 80 00       	push   $0x805788
  80200c:	6a 74                	push   $0x74
  80200e:	e8 b2 02 00 00       	call   8022c5 <cprintf_colored>
  802013:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802016:	8b 45 10             	mov    0x10(%ebp),%eax
  802019:	83 ec 08             	sub    $0x8,%esp
  80201c:	ff 75 f4             	pushl  -0xc(%ebp)
  80201f:	50                   	push   %eax
  802020:	e8 04 02 00 00       	call   802229 <vcprintf>
  802025:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802028:	83 ec 08             	sub    $0x8,%esp
  80202b:	6a 00                	push   $0x0
  80202d:	68 b0 57 80 00       	push   $0x8057b0
  802032:	e8 f2 01 00 00       	call   802229 <vcprintf>
  802037:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80203a:	e8 7d ff ff ff       	call   801fbc <exit>

	// should not return here
	while (1) ;
  80203f:	eb fe                	jmp    80203f <_panic+0x75>

00802041 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802041:	55                   	push   %ebp
  802042:	89 e5                	mov    %esp,%ebp
  802044:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802047:	a1 38 62 94 00       	mov    0x946238,%eax
  80204c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802052:	8b 45 0c             	mov    0xc(%ebp),%eax
  802055:	39 c2                	cmp    %eax,%edx
  802057:	74 14                	je     80206d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802059:	83 ec 04             	sub    $0x4,%esp
  80205c:	68 b4 57 80 00       	push   $0x8057b4
  802061:	6a 26                	push   $0x26
  802063:	68 00 58 80 00       	push   $0x805800
  802068:	e8 5d ff ff ff       	call   801fca <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80206d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802074:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80207b:	e9 c5 00 00 00       	jmp    802145 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802080:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802083:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80208a:	8b 45 08             	mov    0x8(%ebp),%eax
  80208d:	01 d0                	add    %edx,%eax
  80208f:	8b 00                	mov    (%eax),%eax
  802091:	85 c0                	test   %eax,%eax
  802093:	75 08                	jne    80209d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802095:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802098:	e9 a5 00 00 00       	jmp    802142 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80209d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020a4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020ab:	eb 69                	jmp    802116 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020ad:	a1 38 62 94 00       	mov    0x946238,%eax
  8020b2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020b8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020bb:	89 d0                	mov    %edx,%eax
  8020bd:	01 c0                	add    %eax,%eax
  8020bf:	01 d0                	add    %edx,%eax
  8020c1:	c1 e0 03             	shl    $0x3,%eax
  8020c4:	01 c8                	add    %ecx,%eax
  8020c6:	8a 40 04             	mov    0x4(%eax),%al
  8020c9:	84 c0                	test   %al,%al
  8020cb:	75 46                	jne    802113 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020cd:	a1 38 62 94 00       	mov    0x946238,%eax
  8020d2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020d8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020db:	89 d0                	mov    %edx,%eax
  8020dd:	01 c0                	add    %eax,%eax
  8020df:	01 d0                	add    %edx,%eax
  8020e1:	c1 e0 03             	shl    $0x3,%eax
  8020e4:	01 c8                	add    %ecx,%eax
  8020e6:	8b 00                	mov    (%eax),%eax
  8020e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020eb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ee:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020f3:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8020ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802102:	01 c8                	add    %ecx,%eax
  802104:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802106:	39 c2                	cmp    %eax,%edx
  802108:	75 09                	jne    802113 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80210a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802111:	eb 15                	jmp    802128 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802113:	ff 45 e8             	incl   -0x18(%ebp)
  802116:	a1 38 62 94 00       	mov    0x946238,%eax
  80211b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802121:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802124:	39 c2                	cmp    %eax,%edx
  802126:	77 85                	ja     8020ad <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802128:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80212c:	75 14                	jne    802142 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80212e:	83 ec 04             	sub    $0x4,%esp
  802131:	68 0c 58 80 00       	push   $0x80580c
  802136:	6a 3a                	push   $0x3a
  802138:	68 00 58 80 00       	push   $0x805800
  80213d:	e8 88 fe ff ff       	call   801fca <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802142:	ff 45 f0             	incl   -0x10(%ebp)
  802145:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802148:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80214b:	0f 8c 2f ff ff ff    	jl     802080 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802151:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802158:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80215f:	eb 26                	jmp    802187 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802161:	a1 38 62 94 00       	mov    0x946238,%eax
  802166:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80216c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80216f:	89 d0                	mov    %edx,%eax
  802171:	01 c0                	add    %eax,%eax
  802173:	01 d0                	add    %edx,%eax
  802175:	c1 e0 03             	shl    $0x3,%eax
  802178:	01 c8                	add    %ecx,%eax
  80217a:	8a 40 04             	mov    0x4(%eax),%al
  80217d:	3c 01                	cmp    $0x1,%al
  80217f:	75 03                	jne    802184 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802181:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802184:	ff 45 e0             	incl   -0x20(%ebp)
  802187:	a1 38 62 94 00       	mov    0x946238,%eax
  80218c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802192:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802195:	39 c2                	cmp    %eax,%edx
  802197:	77 c8                	ja     802161 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802199:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80219c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80219f:	74 14                	je     8021b5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021a1:	83 ec 04             	sub    $0x4,%esp
  8021a4:	68 60 58 80 00       	push   $0x805860
  8021a9:	6a 44                	push   $0x44
  8021ab:	68 00 58 80 00       	push   $0x805800
  8021b0:	e8 15 fe ff ff       	call   801fca <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021b5:	90                   	nop
  8021b6:	c9                   	leave  
  8021b7:	c3                   	ret    

008021b8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021b8:	55                   	push   %ebp
  8021b9:	89 e5                	mov    %esp,%ebp
  8021bb:	53                   	push   %ebx
  8021bc:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c2:	8b 00                	mov    (%eax),%eax
  8021c4:	8d 48 01             	lea    0x1(%eax),%ecx
  8021c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ca:	89 0a                	mov    %ecx,(%edx)
  8021cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8021cf:	88 d1                	mov    %dl,%cl
  8021d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021db:	8b 00                	mov    (%eax),%eax
  8021dd:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021e2:	75 30                	jne    802214 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021e4:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  8021ea:	a0 40 62 94 00       	mov    0x946240,%al
  8021ef:	0f b6 c0             	movzbl %al,%eax
  8021f2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021f5:	8b 09                	mov    (%ecx),%ecx
  8021f7:	89 cb                	mov    %ecx,%ebx
  8021f9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021fc:	83 c1 08             	add    $0x8,%ecx
  8021ff:	52                   	push   %edx
  802200:	50                   	push   %eax
  802201:	53                   	push   %ebx
  802202:	51                   	push   %ecx
  802203:	e8 79 17 00 00       	call   803981 <sys_cputs>
  802208:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80220b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80220e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802214:	8b 45 0c             	mov    0xc(%ebp),%eax
  802217:	8b 40 04             	mov    0x4(%eax),%eax
  80221a:	8d 50 01             	lea    0x1(%eax),%edx
  80221d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802220:	89 50 04             	mov    %edx,0x4(%eax)
}
  802223:	90                   	nop
  802224:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802227:	c9                   	leave  
  802228:	c3                   	ret    

00802229 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802229:	55                   	push   %ebp
  80222a:	89 e5                	mov    %esp,%ebp
  80222c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802232:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802239:	00 00 00 
	b.cnt = 0;
  80223c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802243:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802246:	ff 75 0c             	pushl  0xc(%ebp)
  802249:	ff 75 08             	pushl  0x8(%ebp)
  80224c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802252:	50                   	push   %eax
  802253:	68 b8 21 80 00       	push   $0x8021b8
  802258:	e8 5a 02 00 00       	call   8024b7 <vprintfmt>
  80225d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802260:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  802266:	a0 40 62 94 00       	mov    0x946240,%al
  80226b:	0f b6 c0             	movzbl %al,%eax
  80226e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802274:	52                   	push   %edx
  802275:	50                   	push   %eax
  802276:	51                   	push   %ecx
  802277:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80227d:	83 c0 08             	add    $0x8,%eax
  802280:	50                   	push   %eax
  802281:	e8 fb 16 00 00       	call   803981 <sys_cputs>
  802286:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802289:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  802290:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802296:	c9                   	leave  
  802297:	c3                   	ret    

00802298 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802298:	55                   	push   %ebp
  802299:	89 e5                	mov    %esp,%ebp
  80229b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80229e:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8022a5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ae:	83 ec 08             	sub    $0x8,%esp
  8022b1:	ff 75 f4             	pushl  -0xc(%ebp)
  8022b4:	50                   	push   %eax
  8022b5:	e8 6f ff ff ff       	call   802229 <vcprintf>
  8022ba:	83 c4 10             	add    $0x10,%esp
  8022bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022c3:	c9                   	leave  
  8022c4:	c3                   	ret    

008022c5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022c5:	55                   	push   %ebp
  8022c6:	89 e5                	mov    %esp,%ebp
  8022c8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022cb:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d5:	c1 e0 08             	shl    $0x8,%eax
  8022d8:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  8022dd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022e0:	83 c0 04             	add    $0x4,%eax
  8022e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022e9:	83 ec 08             	sub    $0x8,%esp
  8022ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8022ef:	50                   	push   %eax
  8022f0:	e8 34 ff ff ff       	call   802229 <vcprintf>
  8022f5:	83 c4 10             	add    $0x10,%esp
  8022f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8022fb:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  802302:	07 00 00 

	return cnt;
  802305:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802308:	c9                   	leave  
  802309:	c3                   	ret    

0080230a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80230a:	55                   	push   %ebp
  80230b:	89 e5                	mov    %esp,%ebp
  80230d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802310:	e8 b0 16 00 00       	call   8039c5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802315:	8d 45 0c             	lea    0xc(%ebp),%eax
  802318:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80231b:	8b 45 08             	mov    0x8(%ebp),%eax
  80231e:	83 ec 08             	sub    $0x8,%esp
  802321:	ff 75 f4             	pushl  -0xc(%ebp)
  802324:	50                   	push   %eax
  802325:	e8 ff fe ff ff       	call   802229 <vcprintf>
  80232a:	83 c4 10             	add    $0x10,%esp
  80232d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802330:	e8 aa 16 00 00       	call   8039df <sys_unlock_cons>
	return cnt;
  802335:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802338:	c9                   	leave  
  802339:	c3                   	ret    

0080233a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80233a:	55                   	push   %ebp
  80233b:	89 e5                	mov    %esp,%ebp
  80233d:	53                   	push   %ebx
  80233e:	83 ec 14             	sub    $0x14,%esp
  802341:	8b 45 10             	mov    0x10(%ebp),%eax
  802344:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802347:	8b 45 14             	mov    0x14(%ebp),%eax
  80234a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80234d:	8b 45 18             	mov    0x18(%ebp),%eax
  802350:	ba 00 00 00 00       	mov    $0x0,%edx
  802355:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802358:	77 55                	ja     8023af <printnum+0x75>
  80235a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80235d:	72 05                	jb     802364 <printnum+0x2a>
  80235f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802362:	77 4b                	ja     8023af <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802364:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802367:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80236a:	8b 45 18             	mov    0x18(%ebp),%eax
  80236d:	ba 00 00 00 00       	mov    $0x0,%edx
  802372:	52                   	push   %edx
  802373:	50                   	push   %eax
  802374:	ff 75 f4             	pushl  -0xc(%ebp)
  802377:	ff 75 f0             	pushl  -0x10(%ebp)
  80237a:	e8 f9 22 00 00       	call   804678 <__udivdi3>
  80237f:	83 c4 10             	add    $0x10,%esp
  802382:	83 ec 04             	sub    $0x4,%esp
  802385:	ff 75 20             	pushl  0x20(%ebp)
  802388:	53                   	push   %ebx
  802389:	ff 75 18             	pushl  0x18(%ebp)
  80238c:	52                   	push   %edx
  80238d:	50                   	push   %eax
  80238e:	ff 75 0c             	pushl  0xc(%ebp)
  802391:	ff 75 08             	pushl  0x8(%ebp)
  802394:	e8 a1 ff ff ff       	call   80233a <printnum>
  802399:	83 c4 20             	add    $0x20,%esp
  80239c:	eb 1a                	jmp    8023b8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80239e:	83 ec 08             	sub    $0x8,%esp
  8023a1:	ff 75 0c             	pushl  0xc(%ebp)
  8023a4:	ff 75 20             	pushl  0x20(%ebp)
  8023a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023aa:	ff d0                	call   *%eax
  8023ac:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023af:	ff 4d 1c             	decl   0x1c(%ebp)
  8023b2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023b6:	7f e6                	jg     80239e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023b8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023bb:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023c6:	53                   	push   %ebx
  8023c7:	51                   	push   %ecx
  8023c8:	52                   	push   %edx
  8023c9:	50                   	push   %eax
  8023ca:	e8 b9 23 00 00       	call   804788 <__umoddi3>
  8023cf:	83 c4 10             	add    $0x10,%esp
  8023d2:	05 d4 5a 80 00       	add    $0x805ad4,%eax
  8023d7:	8a 00                	mov    (%eax),%al
  8023d9:	0f be c0             	movsbl %al,%eax
  8023dc:	83 ec 08             	sub    $0x8,%esp
  8023df:	ff 75 0c             	pushl  0xc(%ebp)
  8023e2:	50                   	push   %eax
  8023e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e6:	ff d0                	call   *%eax
  8023e8:	83 c4 10             	add    $0x10,%esp
}
  8023eb:	90                   	nop
  8023ec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023ef:	c9                   	leave  
  8023f0:	c3                   	ret    

008023f1 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023f1:	55                   	push   %ebp
  8023f2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023f4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023f8:	7e 1c                	jle    802416 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8023fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fd:	8b 00                	mov    (%eax),%eax
  8023ff:	8d 50 08             	lea    0x8(%eax),%edx
  802402:	8b 45 08             	mov    0x8(%ebp),%eax
  802405:	89 10                	mov    %edx,(%eax)
  802407:	8b 45 08             	mov    0x8(%ebp),%eax
  80240a:	8b 00                	mov    (%eax),%eax
  80240c:	83 e8 08             	sub    $0x8,%eax
  80240f:	8b 50 04             	mov    0x4(%eax),%edx
  802412:	8b 00                	mov    (%eax),%eax
  802414:	eb 40                	jmp    802456 <getuint+0x65>
	else if (lflag)
  802416:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80241a:	74 1e                	je     80243a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80241c:	8b 45 08             	mov    0x8(%ebp),%eax
  80241f:	8b 00                	mov    (%eax),%eax
  802421:	8d 50 04             	lea    0x4(%eax),%edx
  802424:	8b 45 08             	mov    0x8(%ebp),%eax
  802427:	89 10                	mov    %edx,(%eax)
  802429:	8b 45 08             	mov    0x8(%ebp),%eax
  80242c:	8b 00                	mov    (%eax),%eax
  80242e:	83 e8 04             	sub    $0x4,%eax
  802431:	8b 00                	mov    (%eax),%eax
  802433:	ba 00 00 00 00       	mov    $0x0,%edx
  802438:	eb 1c                	jmp    802456 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80243a:	8b 45 08             	mov    0x8(%ebp),%eax
  80243d:	8b 00                	mov    (%eax),%eax
  80243f:	8d 50 04             	lea    0x4(%eax),%edx
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	89 10                	mov    %edx,(%eax)
  802447:	8b 45 08             	mov    0x8(%ebp),%eax
  80244a:	8b 00                	mov    (%eax),%eax
  80244c:	83 e8 04             	sub    $0x4,%eax
  80244f:	8b 00                	mov    (%eax),%eax
  802451:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802456:	5d                   	pop    %ebp
  802457:	c3                   	ret    

00802458 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802458:	55                   	push   %ebp
  802459:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80245b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80245f:	7e 1c                	jle    80247d <getint+0x25>
		return va_arg(*ap, long long);
  802461:	8b 45 08             	mov    0x8(%ebp),%eax
  802464:	8b 00                	mov    (%eax),%eax
  802466:	8d 50 08             	lea    0x8(%eax),%edx
  802469:	8b 45 08             	mov    0x8(%ebp),%eax
  80246c:	89 10                	mov    %edx,(%eax)
  80246e:	8b 45 08             	mov    0x8(%ebp),%eax
  802471:	8b 00                	mov    (%eax),%eax
  802473:	83 e8 08             	sub    $0x8,%eax
  802476:	8b 50 04             	mov    0x4(%eax),%edx
  802479:	8b 00                	mov    (%eax),%eax
  80247b:	eb 38                	jmp    8024b5 <getint+0x5d>
	else if (lflag)
  80247d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802481:	74 1a                	je     80249d <getint+0x45>
		return va_arg(*ap, long);
  802483:	8b 45 08             	mov    0x8(%ebp),%eax
  802486:	8b 00                	mov    (%eax),%eax
  802488:	8d 50 04             	lea    0x4(%eax),%edx
  80248b:	8b 45 08             	mov    0x8(%ebp),%eax
  80248e:	89 10                	mov    %edx,(%eax)
  802490:	8b 45 08             	mov    0x8(%ebp),%eax
  802493:	8b 00                	mov    (%eax),%eax
  802495:	83 e8 04             	sub    $0x4,%eax
  802498:	8b 00                	mov    (%eax),%eax
  80249a:	99                   	cltd   
  80249b:	eb 18                	jmp    8024b5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80249d:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a0:	8b 00                	mov    (%eax),%eax
  8024a2:	8d 50 04             	lea    0x4(%eax),%edx
  8024a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a8:	89 10                	mov    %edx,(%eax)
  8024aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ad:	8b 00                	mov    (%eax),%eax
  8024af:	83 e8 04             	sub    $0x4,%eax
  8024b2:	8b 00                	mov    (%eax),%eax
  8024b4:	99                   	cltd   
}
  8024b5:	5d                   	pop    %ebp
  8024b6:	c3                   	ret    

008024b7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024b7:	55                   	push   %ebp
  8024b8:	89 e5                	mov    %esp,%ebp
  8024ba:	56                   	push   %esi
  8024bb:	53                   	push   %ebx
  8024bc:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024bf:	eb 17                	jmp    8024d8 <vprintfmt+0x21>
			if (ch == '\0')
  8024c1:	85 db                	test   %ebx,%ebx
  8024c3:	0f 84 c1 03 00 00    	je     80288a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024c9:	83 ec 08             	sub    $0x8,%esp
  8024cc:	ff 75 0c             	pushl  0xc(%ebp)
  8024cf:	53                   	push   %ebx
  8024d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d3:	ff d0                	call   *%eax
  8024d5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8024db:	8d 50 01             	lea    0x1(%eax),%edx
  8024de:	89 55 10             	mov    %edx,0x10(%ebp)
  8024e1:	8a 00                	mov    (%eax),%al
  8024e3:	0f b6 d8             	movzbl %al,%ebx
  8024e6:	83 fb 25             	cmp    $0x25,%ebx
  8024e9:	75 d6                	jne    8024c1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024eb:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024ef:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024f6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8024fd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802504:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80250b:	8b 45 10             	mov    0x10(%ebp),%eax
  80250e:	8d 50 01             	lea    0x1(%eax),%edx
  802511:	89 55 10             	mov    %edx,0x10(%ebp)
  802514:	8a 00                	mov    (%eax),%al
  802516:	0f b6 d8             	movzbl %al,%ebx
  802519:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80251c:	83 f8 5b             	cmp    $0x5b,%eax
  80251f:	0f 87 3d 03 00 00    	ja     802862 <vprintfmt+0x3ab>
  802525:	8b 04 85 f8 5a 80 00 	mov    0x805af8(,%eax,4),%eax
  80252c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80252e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802532:	eb d7                	jmp    80250b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802534:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802538:	eb d1                	jmp    80250b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80253a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802541:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802544:	89 d0                	mov    %edx,%eax
  802546:	c1 e0 02             	shl    $0x2,%eax
  802549:	01 d0                	add    %edx,%eax
  80254b:	01 c0                	add    %eax,%eax
  80254d:	01 d8                	add    %ebx,%eax
  80254f:	83 e8 30             	sub    $0x30,%eax
  802552:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802555:	8b 45 10             	mov    0x10(%ebp),%eax
  802558:	8a 00                	mov    (%eax),%al
  80255a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80255d:	83 fb 2f             	cmp    $0x2f,%ebx
  802560:	7e 3e                	jle    8025a0 <vprintfmt+0xe9>
  802562:	83 fb 39             	cmp    $0x39,%ebx
  802565:	7f 39                	jg     8025a0 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802567:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80256a:	eb d5                	jmp    802541 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80256c:	8b 45 14             	mov    0x14(%ebp),%eax
  80256f:	83 c0 04             	add    $0x4,%eax
  802572:	89 45 14             	mov    %eax,0x14(%ebp)
  802575:	8b 45 14             	mov    0x14(%ebp),%eax
  802578:	83 e8 04             	sub    $0x4,%eax
  80257b:	8b 00                	mov    (%eax),%eax
  80257d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802580:	eb 1f                	jmp    8025a1 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802582:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802586:	79 83                	jns    80250b <vprintfmt+0x54>
				width = 0;
  802588:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80258f:	e9 77 ff ff ff       	jmp    80250b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802594:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80259b:	e9 6b ff ff ff       	jmp    80250b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8025a0:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025a1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a5:	0f 89 60 ff ff ff    	jns    80250b <vprintfmt+0x54>
				width = precision, precision = -1;
  8025ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ae:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025b1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025b8:	e9 4e ff ff ff       	jmp    80250b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025bd:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025c0:	e9 46 ff ff ff       	jmp    80250b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8025c8:	83 c0 04             	add    $0x4,%eax
  8025cb:	89 45 14             	mov    %eax,0x14(%ebp)
  8025ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d1:	83 e8 04             	sub    $0x4,%eax
  8025d4:	8b 00                	mov    (%eax),%eax
  8025d6:	83 ec 08             	sub    $0x8,%esp
  8025d9:	ff 75 0c             	pushl  0xc(%ebp)
  8025dc:	50                   	push   %eax
  8025dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e0:	ff d0                	call   *%eax
  8025e2:	83 c4 10             	add    $0x10,%esp
			break;
  8025e5:	e9 9b 02 00 00       	jmp    802885 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ed:	83 c0 04             	add    $0x4,%eax
  8025f0:	89 45 14             	mov    %eax,0x14(%ebp)
  8025f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8025f6:	83 e8 04             	sub    $0x4,%eax
  8025f9:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8025fb:	85 db                	test   %ebx,%ebx
  8025fd:	79 02                	jns    802601 <vprintfmt+0x14a>
				err = -err;
  8025ff:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802601:	83 fb 64             	cmp    $0x64,%ebx
  802604:	7f 0b                	jg     802611 <vprintfmt+0x15a>
  802606:	8b 34 9d 40 59 80 00 	mov    0x805940(,%ebx,4),%esi
  80260d:	85 f6                	test   %esi,%esi
  80260f:	75 19                	jne    80262a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802611:	53                   	push   %ebx
  802612:	68 e5 5a 80 00       	push   $0x805ae5
  802617:	ff 75 0c             	pushl  0xc(%ebp)
  80261a:	ff 75 08             	pushl  0x8(%ebp)
  80261d:	e8 70 02 00 00       	call   802892 <printfmt>
  802622:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802625:	e9 5b 02 00 00       	jmp    802885 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80262a:	56                   	push   %esi
  80262b:	68 ee 5a 80 00       	push   $0x805aee
  802630:	ff 75 0c             	pushl  0xc(%ebp)
  802633:	ff 75 08             	pushl  0x8(%ebp)
  802636:	e8 57 02 00 00       	call   802892 <printfmt>
  80263b:	83 c4 10             	add    $0x10,%esp
			break;
  80263e:	e9 42 02 00 00       	jmp    802885 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802643:	8b 45 14             	mov    0x14(%ebp),%eax
  802646:	83 c0 04             	add    $0x4,%eax
  802649:	89 45 14             	mov    %eax,0x14(%ebp)
  80264c:	8b 45 14             	mov    0x14(%ebp),%eax
  80264f:	83 e8 04             	sub    $0x4,%eax
  802652:	8b 30                	mov    (%eax),%esi
  802654:	85 f6                	test   %esi,%esi
  802656:	75 05                	jne    80265d <vprintfmt+0x1a6>
				p = "(null)";
  802658:	be f1 5a 80 00       	mov    $0x805af1,%esi
			if (width > 0 && padc != '-')
  80265d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802661:	7e 6d                	jle    8026d0 <vprintfmt+0x219>
  802663:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802667:	74 67                	je     8026d0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802669:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80266c:	83 ec 08             	sub    $0x8,%esp
  80266f:	50                   	push   %eax
  802670:	56                   	push   %esi
  802671:	e8 1e 03 00 00       	call   802994 <strnlen>
  802676:	83 c4 10             	add    $0x10,%esp
  802679:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80267c:	eb 16                	jmp    802694 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80267e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802682:	83 ec 08             	sub    $0x8,%esp
  802685:	ff 75 0c             	pushl  0xc(%ebp)
  802688:	50                   	push   %eax
  802689:	8b 45 08             	mov    0x8(%ebp),%eax
  80268c:	ff d0                	call   *%eax
  80268e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802691:	ff 4d e4             	decl   -0x1c(%ebp)
  802694:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802698:	7f e4                	jg     80267e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80269a:	eb 34                	jmp    8026d0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80269c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8026a0:	74 1c                	je     8026be <vprintfmt+0x207>
  8026a2:	83 fb 1f             	cmp    $0x1f,%ebx
  8026a5:	7e 05                	jle    8026ac <vprintfmt+0x1f5>
  8026a7:	83 fb 7e             	cmp    $0x7e,%ebx
  8026aa:	7e 12                	jle    8026be <vprintfmt+0x207>
					putch('?', putdat);
  8026ac:	83 ec 08             	sub    $0x8,%esp
  8026af:	ff 75 0c             	pushl  0xc(%ebp)
  8026b2:	6a 3f                	push   $0x3f
  8026b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b7:	ff d0                	call   *%eax
  8026b9:	83 c4 10             	add    $0x10,%esp
  8026bc:	eb 0f                	jmp    8026cd <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026be:	83 ec 08             	sub    $0x8,%esp
  8026c1:	ff 75 0c             	pushl  0xc(%ebp)
  8026c4:	53                   	push   %ebx
  8026c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c8:	ff d0                	call   *%eax
  8026ca:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026cd:	ff 4d e4             	decl   -0x1c(%ebp)
  8026d0:	89 f0                	mov    %esi,%eax
  8026d2:	8d 70 01             	lea    0x1(%eax),%esi
  8026d5:	8a 00                	mov    (%eax),%al
  8026d7:	0f be d8             	movsbl %al,%ebx
  8026da:	85 db                	test   %ebx,%ebx
  8026dc:	74 24                	je     802702 <vprintfmt+0x24b>
  8026de:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026e2:	78 b8                	js     80269c <vprintfmt+0x1e5>
  8026e4:	ff 4d e0             	decl   -0x20(%ebp)
  8026e7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026eb:	79 af                	jns    80269c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026ed:	eb 13                	jmp    802702 <vprintfmt+0x24b>
				putch(' ', putdat);
  8026ef:	83 ec 08             	sub    $0x8,%esp
  8026f2:	ff 75 0c             	pushl  0xc(%ebp)
  8026f5:	6a 20                	push   $0x20
  8026f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fa:	ff d0                	call   *%eax
  8026fc:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026ff:	ff 4d e4             	decl   -0x1c(%ebp)
  802702:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802706:	7f e7                	jg     8026ef <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802708:	e9 78 01 00 00       	jmp    802885 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80270d:	83 ec 08             	sub    $0x8,%esp
  802710:	ff 75 e8             	pushl  -0x18(%ebp)
  802713:	8d 45 14             	lea    0x14(%ebp),%eax
  802716:	50                   	push   %eax
  802717:	e8 3c fd ff ff       	call   802458 <getint>
  80271c:	83 c4 10             	add    $0x10,%esp
  80271f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802722:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802725:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802728:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80272b:	85 d2                	test   %edx,%edx
  80272d:	79 23                	jns    802752 <vprintfmt+0x29b>
				putch('-', putdat);
  80272f:	83 ec 08             	sub    $0x8,%esp
  802732:	ff 75 0c             	pushl  0xc(%ebp)
  802735:	6a 2d                	push   $0x2d
  802737:	8b 45 08             	mov    0x8(%ebp),%eax
  80273a:	ff d0                	call   *%eax
  80273c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80273f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802742:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802745:	f7 d8                	neg    %eax
  802747:	83 d2 00             	adc    $0x0,%edx
  80274a:	f7 da                	neg    %edx
  80274c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80274f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802752:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802759:	e9 bc 00 00 00       	jmp    80281a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80275e:	83 ec 08             	sub    $0x8,%esp
  802761:	ff 75 e8             	pushl  -0x18(%ebp)
  802764:	8d 45 14             	lea    0x14(%ebp),%eax
  802767:	50                   	push   %eax
  802768:	e8 84 fc ff ff       	call   8023f1 <getuint>
  80276d:	83 c4 10             	add    $0x10,%esp
  802770:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802773:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802776:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80277d:	e9 98 00 00 00       	jmp    80281a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802782:	83 ec 08             	sub    $0x8,%esp
  802785:	ff 75 0c             	pushl  0xc(%ebp)
  802788:	6a 58                	push   $0x58
  80278a:	8b 45 08             	mov    0x8(%ebp),%eax
  80278d:	ff d0                	call   *%eax
  80278f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802792:	83 ec 08             	sub    $0x8,%esp
  802795:	ff 75 0c             	pushl  0xc(%ebp)
  802798:	6a 58                	push   $0x58
  80279a:	8b 45 08             	mov    0x8(%ebp),%eax
  80279d:	ff d0                	call   *%eax
  80279f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027a2:	83 ec 08             	sub    $0x8,%esp
  8027a5:	ff 75 0c             	pushl  0xc(%ebp)
  8027a8:	6a 58                	push   $0x58
  8027aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ad:	ff d0                	call   *%eax
  8027af:	83 c4 10             	add    $0x10,%esp
			break;
  8027b2:	e9 ce 00 00 00       	jmp    802885 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027b7:	83 ec 08             	sub    $0x8,%esp
  8027ba:	ff 75 0c             	pushl  0xc(%ebp)
  8027bd:	6a 30                	push   $0x30
  8027bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c2:	ff d0                	call   *%eax
  8027c4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027c7:	83 ec 08             	sub    $0x8,%esp
  8027ca:	ff 75 0c             	pushl  0xc(%ebp)
  8027cd:	6a 78                	push   $0x78
  8027cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d2:	ff d0                	call   *%eax
  8027d4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8027da:	83 c0 04             	add    $0x4,%eax
  8027dd:	89 45 14             	mov    %eax,0x14(%ebp)
  8027e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8027e3:	83 e8 04             	sub    $0x4,%eax
  8027e6:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027eb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027f2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8027f9:	eb 1f                	jmp    80281a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8027fb:	83 ec 08             	sub    $0x8,%esp
  8027fe:	ff 75 e8             	pushl  -0x18(%ebp)
  802801:	8d 45 14             	lea    0x14(%ebp),%eax
  802804:	50                   	push   %eax
  802805:	e8 e7 fb ff ff       	call   8023f1 <getuint>
  80280a:	83 c4 10             	add    $0x10,%esp
  80280d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802810:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802813:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80281a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80281e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802821:	83 ec 04             	sub    $0x4,%esp
  802824:	52                   	push   %edx
  802825:	ff 75 e4             	pushl  -0x1c(%ebp)
  802828:	50                   	push   %eax
  802829:	ff 75 f4             	pushl  -0xc(%ebp)
  80282c:	ff 75 f0             	pushl  -0x10(%ebp)
  80282f:	ff 75 0c             	pushl  0xc(%ebp)
  802832:	ff 75 08             	pushl  0x8(%ebp)
  802835:	e8 00 fb ff ff       	call   80233a <printnum>
  80283a:	83 c4 20             	add    $0x20,%esp
			break;
  80283d:	eb 46                	jmp    802885 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80283f:	83 ec 08             	sub    $0x8,%esp
  802842:	ff 75 0c             	pushl  0xc(%ebp)
  802845:	53                   	push   %ebx
  802846:	8b 45 08             	mov    0x8(%ebp),%eax
  802849:	ff d0                	call   *%eax
  80284b:	83 c4 10             	add    $0x10,%esp
			break;
  80284e:	eb 35                	jmp    802885 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802850:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802857:	eb 2c                	jmp    802885 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802859:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802860:	eb 23                	jmp    802885 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802862:	83 ec 08             	sub    $0x8,%esp
  802865:	ff 75 0c             	pushl  0xc(%ebp)
  802868:	6a 25                	push   $0x25
  80286a:	8b 45 08             	mov    0x8(%ebp),%eax
  80286d:	ff d0                	call   *%eax
  80286f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802872:	ff 4d 10             	decl   0x10(%ebp)
  802875:	eb 03                	jmp    80287a <vprintfmt+0x3c3>
  802877:	ff 4d 10             	decl   0x10(%ebp)
  80287a:	8b 45 10             	mov    0x10(%ebp),%eax
  80287d:	48                   	dec    %eax
  80287e:	8a 00                	mov    (%eax),%al
  802880:	3c 25                	cmp    $0x25,%al
  802882:	75 f3                	jne    802877 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802884:	90                   	nop
		}
	}
  802885:	e9 35 fc ff ff       	jmp    8024bf <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80288a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80288b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80288e:	5b                   	pop    %ebx
  80288f:	5e                   	pop    %esi
  802890:	5d                   	pop    %ebp
  802891:	c3                   	ret    

00802892 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802892:	55                   	push   %ebp
  802893:	89 e5                	mov    %esp,%ebp
  802895:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802898:	8d 45 10             	lea    0x10(%ebp),%eax
  80289b:	83 c0 04             	add    $0x4,%eax
  80289e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a4:	ff 75 f4             	pushl  -0xc(%ebp)
  8028a7:	50                   	push   %eax
  8028a8:	ff 75 0c             	pushl  0xc(%ebp)
  8028ab:	ff 75 08             	pushl  0x8(%ebp)
  8028ae:	e8 04 fc ff ff       	call   8024b7 <vprintfmt>
  8028b3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028b6:	90                   	nop
  8028b7:	c9                   	leave  
  8028b8:	c3                   	ret    

008028b9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028b9:	55                   	push   %ebp
  8028ba:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028bf:	8b 40 08             	mov    0x8(%eax),%eax
  8028c2:	8d 50 01             	lea    0x1(%eax),%edx
  8028c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ce:	8b 10                	mov    (%eax),%edx
  8028d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d3:	8b 40 04             	mov    0x4(%eax),%eax
  8028d6:	39 c2                	cmp    %eax,%edx
  8028d8:	73 12                	jae    8028ec <sprintputch+0x33>
		*b->buf++ = ch;
  8028da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028dd:	8b 00                	mov    (%eax),%eax
  8028df:	8d 48 01             	lea    0x1(%eax),%ecx
  8028e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028e5:	89 0a                	mov    %ecx,(%edx)
  8028e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8028ea:	88 10                	mov    %dl,(%eax)
}
  8028ec:	90                   	nop
  8028ed:	5d                   	pop    %ebp
  8028ee:	c3                   	ret    

008028ef <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028ef:	55                   	push   %ebp
  8028f0:	89 e5                	mov    %esp,%ebp
  8028f2:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8028fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028fe:	8d 50 ff             	lea    -0x1(%eax),%edx
  802901:	8b 45 08             	mov    0x8(%ebp),%eax
  802904:	01 d0                	add    %edx,%eax
  802906:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802909:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802910:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802914:	74 06                	je     80291c <vsnprintf+0x2d>
  802916:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80291a:	7f 07                	jg     802923 <vsnprintf+0x34>
		return -E_INVAL;
  80291c:	b8 03 00 00 00       	mov    $0x3,%eax
  802921:	eb 20                	jmp    802943 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802923:	ff 75 14             	pushl  0x14(%ebp)
  802926:	ff 75 10             	pushl  0x10(%ebp)
  802929:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80292c:	50                   	push   %eax
  80292d:	68 b9 28 80 00       	push   $0x8028b9
  802932:	e8 80 fb ff ff       	call   8024b7 <vprintfmt>
  802937:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80293a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80293d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802940:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802943:	c9                   	leave  
  802944:	c3                   	ret    

00802945 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802945:	55                   	push   %ebp
  802946:	89 e5                	mov    %esp,%ebp
  802948:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80294b:	8d 45 10             	lea    0x10(%ebp),%eax
  80294e:	83 c0 04             	add    $0x4,%eax
  802951:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802954:	8b 45 10             	mov    0x10(%ebp),%eax
  802957:	ff 75 f4             	pushl  -0xc(%ebp)
  80295a:	50                   	push   %eax
  80295b:	ff 75 0c             	pushl  0xc(%ebp)
  80295e:	ff 75 08             	pushl  0x8(%ebp)
  802961:	e8 89 ff ff ff       	call   8028ef <vsnprintf>
  802966:	83 c4 10             	add    $0x10,%esp
  802969:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80296c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80296f:	c9                   	leave  
  802970:	c3                   	ret    

00802971 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802971:	55                   	push   %ebp
  802972:	89 e5                	mov    %esp,%ebp
  802974:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802977:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80297e:	eb 06                	jmp    802986 <strlen+0x15>
		n++;
  802980:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802983:	ff 45 08             	incl   0x8(%ebp)
  802986:	8b 45 08             	mov    0x8(%ebp),%eax
  802989:	8a 00                	mov    (%eax),%al
  80298b:	84 c0                	test   %al,%al
  80298d:	75 f1                	jne    802980 <strlen+0xf>
		n++;
	return n;
  80298f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802992:	c9                   	leave  
  802993:	c3                   	ret    

00802994 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802994:	55                   	push   %ebp
  802995:	89 e5                	mov    %esp,%ebp
  802997:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80299a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029a1:	eb 09                	jmp    8029ac <strnlen+0x18>
		n++;
  8029a3:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029a6:	ff 45 08             	incl   0x8(%ebp)
  8029a9:	ff 4d 0c             	decl   0xc(%ebp)
  8029ac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029b0:	74 09                	je     8029bb <strnlen+0x27>
  8029b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b5:	8a 00                	mov    (%eax),%al
  8029b7:	84 c0                	test   %al,%al
  8029b9:	75 e8                	jne    8029a3 <strnlen+0xf>
		n++;
	return n;
  8029bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029be:	c9                   	leave  
  8029bf:	c3                   	ret    

008029c0 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029c0:	55                   	push   %ebp
  8029c1:	89 e5                	mov    %esp,%ebp
  8029c3:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029cc:	90                   	nop
  8029cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d0:	8d 50 01             	lea    0x1(%eax),%edx
  8029d3:	89 55 08             	mov    %edx,0x8(%ebp)
  8029d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029d9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029dc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029df:	8a 12                	mov    (%edx),%dl
  8029e1:	88 10                	mov    %dl,(%eax)
  8029e3:	8a 00                	mov    (%eax),%al
  8029e5:	84 c0                	test   %al,%al
  8029e7:	75 e4                	jne    8029cd <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029ec:	c9                   	leave  
  8029ed:	c3                   	ret    

008029ee <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029ee:	55                   	push   %ebp
  8029ef:	89 e5                	mov    %esp,%ebp
  8029f1:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8029fa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a01:	eb 1f                	jmp    802a22 <strncpy+0x34>
		*dst++ = *src;
  802a03:	8b 45 08             	mov    0x8(%ebp),%eax
  802a06:	8d 50 01             	lea    0x1(%eax),%edx
  802a09:	89 55 08             	mov    %edx,0x8(%ebp)
  802a0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a0f:	8a 12                	mov    (%edx),%dl
  802a11:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a13:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a16:	8a 00                	mov    (%eax),%al
  802a18:	84 c0                	test   %al,%al
  802a1a:	74 03                	je     802a1f <strncpy+0x31>
			src++;
  802a1c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a1f:	ff 45 fc             	incl   -0x4(%ebp)
  802a22:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a25:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a28:	72 d9                	jb     802a03 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a2a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a2d:	c9                   	leave  
  802a2e:	c3                   	ret    

00802a2f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a2f:	55                   	push   %ebp
  802a30:	89 e5                	mov    %esp,%ebp
  802a32:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a35:	8b 45 08             	mov    0x8(%ebp),%eax
  802a38:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a3f:	74 30                	je     802a71 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a41:	eb 16                	jmp    802a59 <strlcpy+0x2a>
			*dst++ = *src++;
  802a43:	8b 45 08             	mov    0x8(%ebp),%eax
  802a46:	8d 50 01             	lea    0x1(%eax),%edx
  802a49:	89 55 08             	mov    %edx,0x8(%ebp)
  802a4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a4f:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a52:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a55:	8a 12                	mov    (%edx),%dl
  802a57:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a59:	ff 4d 10             	decl   0x10(%ebp)
  802a5c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a60:	74 09                	je     802a6b <strlcpy+0x3c>
  802a62:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a65:	8a 00                	mov    (%eax),%al
  802a67:	84 c0                	test   %al,%al
  802a69:	75 d8                	jne    802a43 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a71:	8b 55 08             	mov    0x8(%ebp),%edx
  802a74:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a77:	29 c2                	sub    %eax,%edx
  802a79:	89 d0                	mov    %edx,%eax
}
  802a7b:	c9                   	leave  
  802a7c:	c3                   	ret    

00802a7d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a7d:	55                   	push   %ebp
  802a7e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a80:	eb 06                	jmp    802a88 <strcmp+0xb>
		p++, q++;
  802a82:	ff 45 08             	incl   0x8(%ebp)
  802a85:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a88:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8b:	8a 00                	mov    (%eax),%al
  802a8d:	84 c0                	test   %al,%al
  802a8f:	74 0e                	je     802a9f <strcmp+0x22>
  802a91:	8b 45 08             	mov    0x8(%ebp),%eax
  802a94:	8a 10                	mov    (%eax),%dl
  802a96:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a99:	8a 00                	mov    (%eax),%al
  802a9b:	38 c2                	cmp    %al,%dl
  802a9d:	74 e3                	je     802a82 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa2:	8a 00                	mov    (%eax),%al
  802aa4:	0f b6 d0             	movzbl %al,%edx
  802aa7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aaa:	8a 00                	mov    (%eax),%al
  802aac:	0f b6 c0             	movzbl %al,%eax
  802aaf:	29 c2                	sub    %eax,%edx
  802ab1:	89 d0                	mov    %edx,%eax
}
  802ab3:	5d                   	pop    %ebp
  802ab4:	c3                   	ret    

00802ab5 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802ab5:	55                   	push   %ebp
  802ab6:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802ab8:	eb 09                	jmp    802ac3 <strncmp+0xe>
		n--, p++, q++;
  802aba:	ff 4d 10             	decl   0x10(%ebp)
  802abd:	ff 45 08             	incl   0x8(%ebp)
  802ac0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802ac3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ac7:	74 17                	je     802ae0 <strncmp+0x2b>
  802ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  802acc:	8a 00                	mov    (%eax),%al
  802ace:	84 c0                	test   %al,%al
  802ad0:	74 0e                	je     802ae0 <strncmp+0x2b>
  802ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad5:	8a 10                	mov    (%eax),%dl
  802ad7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ada:	8a 00                	mov    (%eax),%al
  802adc:	38 c2                	cmp    %al,%dl
  802ade:	74 da                	je     802aba <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802ae0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ae4:	75 07                	jne    802aed <strncmp+0x38>
		return 0;
  802ae6:	b8 00 00 00 00       	mov    $0x0,%eax
  802aeb:	eb 14                	jmp    802b01 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802aed:	8b 45 08             	mov    0x8(%ebp),%eax
  802af0:	8a 00                	mov    (%eax),%al
  802af2:	0f b6 d0             	movzbl %al,%edx
  802af5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af8:	8a 00                	mov    (%eax),%al
  802afa:	0f b6 c0             	movzbl %al,%eax
  802afd:	29 c2                	sub    %eax,%edx
  802aff:	89 d0                	mov    %edx,%eax
}
  802b01:	5d                   	pop    %ebp
  802b02:	c3                   	ret    

00802b03 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b03:	55                   	push   %ebp
  802b04:	89 e5                	mov    %esp,%ebp
  802b06:	83 ec 04             	sub    $0x4,%esp
  802b09:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b0c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b0f:	eb 12                	jmp    802b23 <strchr+0x20>
		if (*s == c)
  802b11:	8b 45 08             	mov    0x8(%ebp),%eax
  802b14:	8a 00                	mov    (%eax),%al
  802b16:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b19:	75 05                	jne    802b20 <strchr+0x1d>
			return (char *) s;
  802b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1e:	eb 11                	jmp    802b31 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b20:	ff 45 08             	incl   0x8(%ebp)
  802b23:	8b 45 08             	mov    0x8(%ebp),%eax
  802b26:	8a 00                	mov    (%eax),%al
  802b28:	84 c0                	test   %al,%al
  802b2a:	75 e5                	jne    802b11 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b2c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b31:	c9                   	leave  
  802b32:	c3                   	ret    

00802b33 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b33:	55                   	push   %ebp
  802b34:	89 e5                	mov    %esp,%ebp
  802b36:	83 ec 04             	sub    $0x4,%esp
  802b39:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b3c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b3f:	eb 0d                	jmp    802b4e <strfind+0x1b>
		if (*s == c)
  802b41:	8b 45 08             	mov    0x8(%ebp),%eax
  802b44:	8a 00                	mov    (%eax),%al
  802b46:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b49:	74 0e                	je     802b59 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b4b:	ff 45 08             	incl   0x8(%ebp)
  802b4e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b51:	8a 00                	mov    (%eax),%al
  802b53:	84 c0                	test   %al,%al
  802b55:	75 ea                	jne    802b41 <strfind+0xe>
  802b57:	eb 01                	jmp    802b5a <strfind+0x27>
		if (*s == c)
			break;
  802b59:	90                   	nop
	return (char *) s;
  802b5a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b5d:	c9                   	leave  
  802b5e:	c3                   	ret    

00802b5f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b5f:	55                   	push   %ebp
  802b60:	89 e5                	mov    %esp,%ebp
  802b62:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b65:	8b 45 08             	mov    0x8(%ebp),%eax
  802b68:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b6b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b6f:	76 63                	jbe    802bd4 <memset+0x75>
		uint64 data_block = c;
  802b71:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b74:	99                   	cltd   
  802b75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b78:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b81:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b85:	c1 e0 08             	shl    $0x8,%eax
  802b88:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b8b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b91:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b94:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802b98:	c1 e0 10             	shl    $0x10,%eax
  802b9b:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b9e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ba1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ba7:	89 c2                	mov    %eax,%edx
  802ba9:	b8 00 00 00 00       	mov    $0x0,%eax
  802bae:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bb1:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bb4:	eb 18                	jmp    802bce <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bb6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bb9:	8d 41 08             	lea    0x8(%ecx),%eax
  802bbc:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bc5:	89 01                	mov    %eax,(%ecx)
  802bc7:	89 51 04             	mov    %edx,0x4(%ecx)
  802bca:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bce:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bd2:	77 e2                	ja     802bb6 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bd4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bd8:	74 23                	je     802bfd <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802bda:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bdd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802be0:	eb 0e                	jmp    802bf0 <memset+0x91>
			*p8++ = (uint8)c;
  802be2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802be5:	8d 50 01             	lea    0x1(%eax),%edx
  802be8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802beb:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bee:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bf0:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bf6:	89 55 10             	mov    %edx,0x10(%ebp)
  802bf9:	85 c0                	test   %eax,%eax
  802bfb:	75 e5                	jne    802be2 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802bfd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c00:	c9                   	leave  
  802c01:	c3                   	ret    

00802c02 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c02:	55                   	push   %ebp
  802c03:	89 e5                	mov    %esp,%ebp
  802c05:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c08:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c0b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c11:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c14:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c18:	76 24                	jbe    802c3e <memcpy+0x3c>
		while(n >= 8){
  802c1a:	eb 1c                	jmp    802c38 <memcpy+0x36>
			*d64 = *s64;
  802c1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c1f:	8b 50 04             	mov    0x4(%eax),%edx
  802c22:	8b 00                	mov    (%eax),%eax
  802c24:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c27:	89 01                	mov    %eax,(%ecx)
  802c29:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c2c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c30:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c34:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c38:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c3c:	77 de                	ja     802c1c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c3e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c42:	74 31                	je     802c75 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c44:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c47:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c50:	eb 16                	jmp    802c68 <memcpy+0x66>
			*d8++ = *s8++;
  802c52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c55:	8d 50 01             	lea    0x1(%eax),%edx
  802c58:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c5b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c5e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c61:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c64:	8a 12                	mov    (%edx),%dl
  802c66:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c68:	8b 45 10             	mov    0x10(%ebp),%eax
  802c6b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c6e:	89 55 10             	mov    %edx,0x10(%ebp)
  802c71:	85 c0                	test   %eax,%eax
  802c73:	75 dd                	jne    802c52 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c75:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c78:	c9                   	leave  
  802c79:	c3                   	ret    

00802c7a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c7a:	55                   	push   %ebp
  802c7b:	89 e5                	mov    %esp,%ebp
  802c7d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c83:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c86:	8b 45 08             	mov    0x8(%ebp),%eax
  802c89:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c8f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c92:	73 50                	jae    802ce4 <memmove+0x6a>
  802c94:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c97:	8b 45 10             	mov    0x10(%ebp),%eax
  802c9a:	01 d0                	add    %edx,%eax
  802c9c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c9f:	76 43                	jbe    802ce4 <memmove+0x6a>
		s += n;
  802ca1:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca4:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802ca7:	8b 45 10             	mov    0x10(%ebp),%eax
  802caa:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cad:	eb 10                	jmp    802cbf <memmove+0x45>
			*--d = *--s;
  802caf:	ff 4d f8             	decl   -0x8(%ebp)
  802cb2:	ff 4d fc             	decl   -0x4(%ebp)
  802cb5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cb8:	8a 10                	mov    (%eax),%dl
  802cba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cbd:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cbf:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cc5:	89 55 10             	mov    %edx,0x10(%ebp)
  802cc8:	85 c0                	test   %eax,%eax
  802cca:	75 e3                	jne    802caf <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802ccc:	eb 23                	jmp    802cf1 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd1:	8d 50 01             	lea    0x1(%eax),%edx
  802cd4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cd7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cda:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cdd:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802ce0:	8a 12                	mov    (%edx),%dl
  802ce2:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802ce4:	8b 45 10             	mov    0x10(%ebp),%eax
  802ce7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cea:	89 55 10             	mov    %edx,0x10(%ebp)
  802ced:	85 c0                	test   %eax,%eax
  802cef:	75 dd                	jne    802cce <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cf1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cf4:	c9                   	leave  
  802cf5:	c3                   	ret    

00802cf6 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802cf6:	55                   	push   %ebp
  802cf7:	89 e5                	mov    %esp,%ebp
  802cf9:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802cff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d02:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d05:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d08:	eb 2a                	jmp    802d34 <memcmp+0x3e>
		if (*s1 != *s2)
  802d0a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d0d:	8a 10                	mov    (%eax),%dl
  802d0f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d12:	8a 00                	mov    (%eax),%al
  802d14:	38 c2                	cmp    %al,%dl
  802d16:	74 16                	je     802d2e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d1b:	8a 00                	mov    (%eax),%al
  802d1d:	0f b6 d0             	movzbl %al,%edx
  802d20:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d23:	8a 00                	mov    (%eax),%al
  802d25:	0f b6 c0             	movzbl %al,%eax
  802d28:	29 c2                	sub    %eax,%edx
  802d2a:	89 d0                	mov    %edx,%eax
  802d2c:	eb 18                	jmp    802d46 <memcmp+0x50>
		s1++, s2++;
  802d2e:	ff 45 fc             	incl   -0x4(%ebp)
  802d31:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d34:	8b 45 10             	mov    0x10(%ebp),%eax
  802d37:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d3a:	89 55 10             	mov    %edx,0x10(%ebp)
  802d3d:	85 c0                	test   %eax,%eax
  802d3f:	75 c9                	jne    802d0a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d41:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d46:	c9                   	leave  
  802d47:	c3                   	ret    

00802d48 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d48:	55                   	push   %ebp
  802d49:	89 e5                	mov    %esp,%ebp
  802d4b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d4e:	8b 55 08             	mov    0x8(%ebp),%edx
  802d51:	8b 45 10             	mov    0x10(%ebp),%eax
  802d54:	01 d0                	add    %edx,%eax
  802d56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d59:	eb 15                	jmp    802d70 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5e:	8a 00                	mov    (%eax),%al
  802d60:	0f b6 d0             	movzbl %al,%edx
  802d63:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d66:	0f b6 c0             	movzbl %al,%eax
  802d69:	39 c2                	cmp    %eax,%edx
  802d6b:	74 0d                	je     802d7a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d6d:	ff 45 08             	incl   0x8(%ebp)
  802d70:	8b 45 08             	mov    0x8(%ebp),%eax
  802d73:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d76:	72 e3                	jb     802d5b <memfind+0x13>
  802d78:	eb 01                	jmp    802d7b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d7a:	90                   	nop
	return (void *) s;
  802d7b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d7e:	c9                   	leave  
  802d7f:	c3                   	ret    

00802d80 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d80:	55                   	push   %ebp
  802d81:	89 e5                	mov    %esp,%ebp
  802d83:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d86:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d8d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d94:	eb 03                	jmp    802d99 <strtol+0x19>
		s++;
  802d96:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d99:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9c:	8a 00                	mov    (%eax),%al
  802d9e:	3c 20                	cmp    $0x20,%al
  802da0:	74 f4                	je     802d96 <strtol+0x16>
  802da2:	8b 45 08             	mov    0x8(%ebp),%eax
  802da5:	8a 00                	mov    (%eax),%al
  802da7:	3c 09                	cmp    $0x9,%al
  802da9:	74 eb                	je     802d96 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802dab:	8b 45 08             	mov    0x8(%ebp),%eax
  802dae:	8a 00                	mov    (%eax),%al
  802db0:	3c 2b                	cmp    $0x2b,%al
  802db2:	75 05                	jne    802db9 <strtol+0x39>
		s++;
  802db4:	ff 45 08             	incl   0x8(%ebp)
  802db7:	eb 13                	jmp    802dcc <strtol+0x4c>
	else if (*s == '-')
  802db9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbc:	8a 00                	mov    (%eax),%al
  802dbe:	3c 2d                	cmp    $0x2d,%al
  802dc0:	75 0a                	jne    802dcc <strtol+0x4c>
		s++, neg = 1;
  802dc2:	ff 45 08             	incl   0x8(%ebp)
  802dc5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802dcc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dd0:	74 06                	je     802dd8 <strtol+0x58>
  802dd2:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802dd6:	75 20                	jne    802df8 <strtol+0x78>
  802dd8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ddb:	8a 00                	mov    (%eax),%al
  802ddd:	3c 30                	cmp    $0x30,%al
  802ddf:	75 17                	jne    802df8 <strtol+0x78>
  802de1:	8b 45 08             	mov    0x8(%ebp),%eax
  802de4:	40                   	inc    %eax
  802de5:	8a 00                	mov    (%eax),%al
  802de7:	3c 78                	cmp    $0x78,%al
  802de9:	75 0d                	jne    802df8 <strtol+0x78>
		s += 2, base = 16;
  802deb:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802def:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802df6:	eb 28                	jmp    802e20 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802df8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dfc:	75 15                	jne    802e13 <strtol+0x93>
  802dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  802e01:	8a 00                	mov    (%eax),%al
  802e03:	3c 30                	cmp    $0x30,%al
  802e05:	75 0c                	jne    802e13 <strtol+0x93>
		s++, base = 8;
  802e07:	ff 45 08             	incl   0x8(%ebp)
  802e0a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e11:	eb 0d                	jmp    802e20 <strtol+0xa0>
	else if (base == 0)
  802e13:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e17:	75 07                	jne    802e20 <strtol+0xa0>
		base = 10;
  802e19:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e20:	8b 45 08             	mov    0x8(%ebp),%eax
  802e23:	8a 00                	mov    (%eax),%al
  802e25:	3c 2f                	cmp    $0x2f,%al
  802e27:	7e 19                	jle    802e42 <strtol+0xc2>
  802e29:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2c:	8a 00                	mov    (%eax),%al
  802e2e:	3c 39                	cmp    $0x39,%al
  802e30:	7f 10                	jg     802e42 <strtol+0xc2>
			dig = *s - '0';
  802e32:	8b 45 08             	mov    0x8(%ebp),%eax
  802e35:	8a 00                	mov    (%eax),%al
  802e37:	0f be c0             	movsbl %al,%eax
  802e3a:	83 e8 30             	sub    $0x30,%eax
  802e3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e40:	eb 42                	jmp    802e84 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e42:	8b 45 08             	mov    0x8(%ebp),%eax
  802e45:	8a 00                	mov    (%eax),%al
  802e47:	3c 60                	cmp    $0x60,%al
  802e49:	7e 19                	jle    802e64 <strtol+0xe4>
  802e4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4e:	8a 00                	mov    (%eax),%al
  802e50:	3c 7a                	cmp    $0x7a,%al
  802e52:	7f 10                	jg     802e64 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e54:	8b 45 08             	mov    0x8(%ebp),%eax
  802e57:	8a 00                	mov    (%eax),%al
  802e59:	0f be c0             	movsbl %al,%eax
  802e5c:	83 e8 57             	sub    $0x57,%eax
  802e5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e62:	eb 20                	jmp    802e84 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e64:	8b 45 08             	mov    0x8(%ebp),%eax
  802e67:	8a 00                	mov    (%eax),%al
  802e69:	3c 40                	cmp    $0x40,%al
  802e6b:	7e 39                	jle    802ea6 <strtol+0x126>
  802e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e70:	8a 00                	mov    (%eax),%al
  802e72:	3c 5a                	cmp    $0x5a,%al
  802e74:	7f 30                	jg     802ea6 <strtol+0x126>
			dig = *s - 'A' + 10;
  802e76:	8b 45 08             	mov    0x8(%ebp),%eax
  802e79:	8a 00                	mov    (%eax),%al
  802e7b:	0f be c0             	movsbl %al,%eax
  802e7e:	83 e8 37             	sub    $0x37,%eax
  802e81:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e87:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e8a:	7d 19                	jge    802ea5 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e8c:	ff 45 08             	incl   0x8(%ebp)
  802e8f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e92:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e96:	89 c2                	mov    %eax,%edx
  802e98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e9b:	01 d0                	add    %edx,%eax
  802e9d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802ea0:	e9 7b ff ff ff       	jmp    802e20 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802ea5:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ea6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802eaa:	74 08                	je     802eb4 <strtol+0x134>
		*endptr = (char *) s;
  802eac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eaf:	8b 55 08             	mov    0x8(%ebp),%edx
  802eb2:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802eb4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802eb8:	74 07                	je     802ec1 <strtol+0x141>
  802eba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ebd:	f7 d8                	neg    %eax
  802ebf:	eb 03                	jmp    802ec4 <strtol+0x144>
  802ec1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ec4:	c9                   	leave  
  802ec5:	c3                   	ret    

00802ec6 <ltostr>:

void
ltostr(long value, char *str)
{
  802ec6:	55                   	push   %ebp
  802ec7:	89 e5                	mov    %esp,%ebp
  802ec9:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ecc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802ed3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802eda:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ede:	79 13                	jns    802ef3 <ltostr+0x2d>
	{
		neg = 1;
  802ee0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ee7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eea:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802eed:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802ef0:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef6:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802efb:	99                   	cltd   
  802efc:	f7 f9                	idiv   %ecx
  802efe:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f01:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f04:	8d 50 01             	lea    0x1(%eax),%edx
  802f07:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f0a:	89 c2                	mov    %eax,%edx
  802f0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f0f:	01 d0                	add    %edx,%eax
  802f11:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f14:	83 c2 30             	add    $0x30,%edx
  802f17:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f19:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f1c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f21:	f7 e9                	imul   %ecx
  802f23:	c1 fa 02             	sar    $0x2,%edx
  802f26:	89 c8                	mov    %ecx,%eax
  802f28:	c1 f8 1f             	sar    $0x1f,%eax
  802f2b:	29 c2                	sub    %eax,%edx
  802f2d:	89 d0                	mov    %edx,%eax
  802f2f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f32:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f36:	75 bb                	jne    802ef3 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f38:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f3f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f42:	48                   	dec    %eax
  802f43:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f46:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f4a:	74 3d                	je     802f89 <ltostr+0xc3>
		start = 1 ;
  802f4c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f53:	eb 34                	jmp    802f89 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f58:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f5b:	01 d0                	add    %edx,%eax
  802f5d:	8a 00                	mov    (%eax),%al
  802f5f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f65:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f68:	01 c2                	add    %eax,%edx
  802f6a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f70:	01 c8                	add    %ecx,%eax
  802f72:	8a 00                	mov    (%eax),%al
  802f74:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f76:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f79:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f7c:	01 c2                	add    %eax,%edx
  802f7e:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f81:	88 02                	mov    %al,(%edx)
		start++ ;
  802f83:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f86:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f8f:	7c c4                	jl     802f55 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f91:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f94:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f97:	01 d0                	add    %edx,%eax
  802f99:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802f9c:	90                   	nop
  802f9d:	c9                   	leave  
  802f9e:	c3                   	ret    

00802f9f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802f9f:	55                   	push   %ebp
  802fa0:	89 e5                	mov    %esp,%ebp
  802fa2:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fa5:	ff 75 08             	pushl  0x8(%ebp)
  802fa8:	e8 c4 f9 ff ff       	call   802971 <strlen>
  802fad:	83 c4 04             	add    $0x4,%esp
  802fb0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fb3:	ff 75 0c             	pushl  0xc(%ebp)
  802fb6:	e8 b6 f9 ff ff       	call   802971 <strlen>
  802fbb:	83 c4 04             	add    $0x4,%esp
  802fbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fc1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fc8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fcf:	eb 17                	jmp    802fe8 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fd1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fd4:	8b 45 10             	mov    0x10(%ebp),%eax
  802fd7:	01 c2                	add    %eax,%edx
  802fd9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  802fdf:	01 c8                	add    %ecx,%eax
  802fe1:	8a 00                	mov    (%eax),%al
  802fe3:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fe5:	ff 45 fc             	incl   -0x4(%ebp)
  802fe8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802feb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fee:	7c e1                	jl     802fd1 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802ff0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802ff7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802ffe:	eb 1f                	jmp    80301f <strcconcat+0x80>
		final[s++] = str2[i] ;
  803000:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803003:	8d 50 01             	lea    0x1(%eax),%edx
  803006:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803009:	89 c2                	mov    %eax,%edx
  80300b:	8b 45 10             	mov    0x10(%ebp),%eax
  80300e:	01 c2                	add    %eax,%edx
  803010:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  803013:	8b 45 0c             	mov    0xc(%ebp),%eax
  803016:	01 c8                	add    %ecx,%eax
  803018:	8a 00                	mov    (%eax),%al
  80301a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80301c:	ff 45 f8             	incl   -0x8(%ebp)
  80301f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803022:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803025:	7c d9                	jl     803000 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803027:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80302a:	8b 45 10             	mov    0x10(%ebp),%eax
  80302d:	01 d0                	add    %edx,%eax
  80302f:	c6 00 00             	movb   $0x0,(%eax)
}
  803032:	90                   	nop
  803033:	c9                   	leave  
  803034:	c3                   	ret    

00803035 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803035:	55                   	push   %ebp
  803036:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803038:	8b 45 14             	mov    0x14(%ebp),%eax
  80303b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803041:	8b 45 14             	mov    0x14(%ebp),%eax
  803044:	8b 00                	mov    (%eax),%eax
  803046:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80304d:	8b 45 10             	mov    0x10(%ebp),%eax
  803050:	01 d0                	add    %edx,%eax
  803052:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803058:	eb 0c                	jmp    803066 <strsplit+0x31>
			*string++ = 0;
  80305a:	8b 45 08             	mov    0x8(%ebp),%eax
  80305d:	8d 50 01             	lea    0x1(%eax),%edx
  803060:	89 55 08             	mov    %edx,0x8(%ebp)
  803063:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803066:	8b 45 08             	mov    0x8(%ebp),%eax
  803069:	8a 00                	mov    (%eax),%al
  80306b:	84 c0                	test   %al,%al
  80306d:	74 18                	je     803087 <strsplit+0x52>
  80306f:	8b 45 08             	mov    0x8(%ebp),%eax
  803072:	8a 00                	mov    (%eax),%al
  803074:	0f be c0             	movsbl %al,%eax
  803077:	50                   	push   %eax
  803078:	ff 75 0c             	pushl  0xc(%ebp)
  80307b:	e8 83 fa ff ff       	call   802b03 <strchr>
  803080:	83 c4 08             	add    $0x8,%esp
  803083:	85 c0                	test   %eax,%eax
  803085:	75 d3                	jne    80305a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  803087:	8b 45 08             	mov    0x8(%ebp),%eax
  80308a:	8a 00                	mov    (%eax),%al
  80308c:	84 c0                	test   %al,%al
  80308e:	74 5a                	je     8030ea <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803090:	8b 45 14             	mov    0x14(%ebp),%eax
  803093:	8b 00                	mov    (%eax),%eax
  803095:	83 f8 0f             	cmp    $0xf,%eax
  803098:	75 07                	jne    8030a1 <strsplit+0x6c>
		{
			return 0;
  80309a:	b8 00 00 00 00       	mov    $0x0,%eax
  80309f:	eb 66                	jmp    803107 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8030a4:	8b 00                	mov    (%eax),%eax
  8030a6:	8d 48 01             	lea    0x1(%eax),%ecx
  8030a9:	8b 55 14             	mov    0x14(%ebp),%edx
  8030ac:	89 0a                	mov    %ecx,(%edx)
  8030ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8030b8:	01 c2                	add    %eax,%edx
  8030ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bd:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030bf:	eb 03                	jmp    8030c4 <strsplit+0x8f>
			string++;
  8030c1:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c7:	8a 00                	mov    (%eax),%al
  8030c9:	84 c0                	test   %al,%al
  8030cb:	74 8b                	je     803058 <strsplit+0x23>
  8030cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d0:	8a 00                	mov    (%eax),%al
  8030d2:	0f be c0             	movsbl %al,%eax
  8030d5:	50                   	push   %eax
  8030d6:	ff 75 0c             	pushl  0xc(%ebp)
  8030d9:	e8 25 fa ff ff       	call   802b03 <strchr>
  8030de:	83 c4 08             	add    $0x8,%esp
  8030e1:	85 c0                	test   %eax,%eax
  8030e3:	74 dc                	je     8030c1 <strsplit+0x8c>
			string++;
	}
  8030e5:	e9 6e ff ff ff       	jmp    803058 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030ea:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8030ee:	8b 00                	mov    (%eax),%eax
  8030f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8030fa:	01 d0                	add    %edx,%eax
  8030fc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803102:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803107:	c9                   	leave  
  803108:	c3                   	ret    

00803109 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803109:	55                   	push   %ebp
  80310a:	89 e5                	mov    %esp,%ebp
  80310c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80310f:	8b 45 08             	mov    0x8(%ebp),%eax
  803112:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803115:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80311c:	eb 4a                	jmp    803168 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80311e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803121:	8b 45 08             	mov    0x8(%ebp),%eax
  803124:	01 c2                	add    %eax,%edx
  803126:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803129:	8b 45 0c             	mov    0xc(%ebp),%eax
  80312c:	01 c8                	add    %ecx,%eax
  80312e:	8a 00                	mov    (%eax),%al
  803130:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803132:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803135:	8b 45 0c             	mov    0xc(%ebp),%eax
  803138:	01 d0                	add    %edx,%eax
  80313a:	8a 00                	mov    (%eax),%al
  80313c:	3c 40                	cmp    $0x40,%al
  80313e:	7e 25                	jle    803165 <str2lower+0x5c>
  803140:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803143:	8b 45 0c             	mov    0xc(%ebp),%eax
  803146:	01 d0                	add    %edx,%eax
  803148:	8a 00                	mov    (%eax),%al
  80314a:	3c 5a                	cmp    $0x5a,%al
  80314c:	7f 17                	jg     803165 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80314e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803151:	8b 45 08             	mov    0x8(%ebp),%eax
  803154:	01 d0                	add    %edx,%eax
  803156:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803159:	8b 55 08             	mov    0x8(%ebp),%edx
  80315c:	01 ca                	add    %ecx,%edx
  80315e:	8a 12                	mov    (%edx),%dl
  803160:	83 c2 20             	add    $0x20,%edx
  803163:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803165:	ff 45 fc             	incl   -0x4(%ebp)
  803168:	ff 75 0c             	pushl  0xc(%ebp)
  80316b:	e8 01 f8 ff ff       	call   802971 <strlen>
  803170:	83 c4 04             	add    $0x4,%esp
  803173:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803176:	7f a6                	jg     80311e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803178:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80317b:	c9                   	leave  
  80317c:	c3                   	ret    

0080317d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80317d:	55                   	push   %ebp
  80317e:	89 e5                	mov    %esp,%ebp
  803180:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  803183:	a1 10 60 80 00       	mov    0x806010,%eax
  803188:	85 c0                	test   %eax,%eax
  80318a:	74 2d                	je     8031b9 <uheap_init+0x3c>
	{
		buddy_init();
  80318c:	e8 38 0d 00 00       	call   803ec9 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803191:	e8 e2 0b 00 00       	call   803d78 <sys_get_uheap_strategy>
  803196:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  80319b:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  8031a2:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031a5:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  8031ac:	00 00 80 
		__firstTimeFlag = 0;
  8031af:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  8031b6:	00 00 00 
	}
}
  8031b9:	90                   	nop
  8031ba:	c9                   	leave  
  8031bb:	c3                   	ret    

008031bc <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8031bc:	55                   	push   %ebp
  8031bd:	89 e5                	mov    %esp,%ebp
  8031bf:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8031c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8031c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8031cb:	05 00 00 00 80       	add    $0x80000000,%eax
  8031d0:	c1 e8 0c             	shr    $0xc,%eax
  8031d3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8031d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031d9:	c9                   	leave  
  8031da:	c3                   	ret    

008031db <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8031db:	55                   	push   %ebp
  8031dc:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8031de:	8b 45 08             	mov    0x8(%ebp),%eax
  8031e1:	05 00 00 08 00       	add    $0x80000,%eax
  8031e6:	c1 e0 0c             	shl    $0xc,%eax
}
  8031e9:	5d                   	pop    %ebp
  8031ea:	c3                   	ret    

008031eb <uremgap>:

void uremgap(uint32 curgap)
{
  8031eb:	55                   	push   %ebp
  8031ec:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8031ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8031f1:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031f8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8031fd:	74 1d                	je     80321c <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8031ff:	8b 45 08             	mov    0x8(%ebp),%eax
  803202:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803209:	8b 55 08             	mov    0x8(%ebp),%edx
  80320c:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  803213:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  80321a:	eb 0f                	jmp    80322b <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80321c:	8b 45 08             	mov    0x8(%ebp),%eax
  80321f:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803226:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  80322b:	8b 45 08             	mov    0x8(%ebp),%eax
  80322e:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803235:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80323a:	74 1d                	je     803259 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80323c:	8b 45 08             	mov    0x8(%ebp),%eax
  80323f:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803246:	8b 55 08             	mov    0x8(%ebp),%edx
  803249:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  803250:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  803257:	eb 0f                	jmp    803268 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803259:	8b 45 08             	mov    0x8(%ebp),%eax
  80325c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803263:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  803268:	8b 45 08             	mov    0x8(%ebp),%eax
  80326b:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  803272:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  803276:	8b 45 08             	mov    0x8(%ebp),%eax
  803279:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  803280:	00 00 00 a0 
}
  803284:	90                   	nop
  803285:	5d                   	pop    %ebp
  803286:	c3                   	ret    

00803287 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  803287:	55                   	push   %ebp
  803288:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80328a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80328d:	8b 55 08             	mov    0x8(%ebp),%edx
  803290:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  803297:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80329e:	75 1a                	jne    8032ba <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8032a0:	8b 15 08 60 80 00    	mov    0x806008,%edx
  8032a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032a9:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  8032b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032b3:	a3 08 60 80 00       	mov    %eax,0x806008
  8032b8:	eb 21                	jmp    8032db <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8032ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8032bd:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  8032c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032c7:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  8032ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8032d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032d4:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8032db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032de:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032e5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032ea:	74 16                	je     803302 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8032ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032ef:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032f9:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803300:	eb 08                	jmp    80330a <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803302:	8b 45 0c             	mov    0xc(%ebp),%eax
  803305:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  80330a:	90                   	nop
  80330b:	5d                   	pop    %ebp
  80330c:	c3                   	ret    

0080330d <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80330d:	55                   	push   %ebp
  80330e:	89 e5                	mov    %esp,%ebp
  803310:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803313:	83 ec 0c             	sub    $0xc,%esp
  803316:	68 00 10 00 00       	push   $0x1000
  80331b:	e8 6a 00 00 00       	call   80338a <malloc>
  803320:	83 c4 10             	add    $0x10,%esp
  803323:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803326:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80332a:	75 07                	jne    803333 <create_buddy_space+0x26>
  80332c:	b8 00 00 00 00       	mov    $0x0,%eax
  803331:	eb 22                	jmp    803355 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803333:	83 ec 0c             	sub    $0xc,%esp
  803336:	ff 75 f4             	pushl  -0xc(%ebp)
  803339:	e8 7e fe ff ff       	call   8031bc <ugetindex>
  80333e:	83 c4 10             	add    $0x10,%esp
  803341:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803347:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  80334e:	01 00 00 00 
	return va;
  803352:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803355:	c9                   	leave  
  803356:	c3                   	ret    

00803357 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803357:	55                   	push   %ebp
  803358:	89 e5                	mov    %esp,%ebp
  80335a:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80335d:	ff 75 08             	pushl  0x8(%ebp)
  803360:	e8 57 fe ff ff       	call   8031bc <ugetindex>
  803365:	83 c4 04             	add    $0x4,%esp
  803368:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80336b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336e:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  803375:	00 00 00 00 
	free(va);
  803379:	83 ec 0c             	sub    $0xc,%esp
  80337c:	ff 75 08             	pushl  0x8(%ebp)
  80337f:	e8 4c 02 00 00       	call   8035d0 <free>
  803384:	83 c4 10             	add    $0x10,%esp
}
  803387:	90                   	nop
  803388:	c9                   	leave  
  803389:	c3                   	ret    

0080338a <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80338a:	55                   	push   %ebp
  80338b:	89 e5                	mov    %esp,%ebp
  80338d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803390:	e8 e8 fd ff ff       	call   80317d <uheap_init>
	if (size == 0) return NULL ;
  803395:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803399:	75 0a                	jne    8033a5 <malloc+0x1b>
  80339b:	b8 00 00 00 00       	mov    $0x0,%eax
  8033a0:	e9 29 02 00 00       	jmp    8035ce <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8033a5:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8033ac:	77 13                	ja     8033c1 <malloc+0x37>
  8033ae:	83 ec 0c             	sub    $0xc,%esp
  8033b1:	ff 75 08             	pushl  0x8(%ebp)
  8033b4:	e8 ca 0b 00 00       	call   803f83 <alloc_block>
  8033b9:	83 c4 10             	add    $0x10,%esp
  8033bc:	e9 0d 02 00 00       	jmp    8035ce <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8033c1:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8033c8:	76 0a                	jbe    8033d4 <malloc+0x4a>
  8033ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8033cf:	e9 fa 01 00 00       	jmp    8035ce <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8033d4:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8033db:	8b 55 08             	mov    0x8(%ebp),%edx
  8033de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033e1:	01 d0                	add    %edx,%eax
  8033e3:	48                   	dec    %eax
  8033e4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8033e7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8033ef:	f7 75 ec             	divl   -0x14(%ebp)
  8033f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f5:	29 d0                	sub    %edx,%eax
  8033f7:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8033fa:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803401:	a1 08 60 80 00       	mov    0x806008,%eax
  803406:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803409:	eb 4b                	jmp    803456 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80340b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80340e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803415:	3b 45 08             	cmp    0x8(%ebp),%eax
  803418:	75 08                	jne    803422 <malloc+0x98>
			mx = cur;
  80341a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80341d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803420:	eb 3d                	jmp    80345f <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803422:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803429:	74 18                	je     803443 <malloc+0xb9>
  80342b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80342e:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803435:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803438:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80343f:	39 c2                	cmp    %eax,%edx
  803441:	73 06                	jae    803449 <malloc+0xbf>
  803443:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803446:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803449:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803453:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803456:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80345d:	75 ac                	jne    80340b <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80345f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803466:	0f 84 a3 00 00 00    	je     80350f <malloc+0x185>
  80346c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80346f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803476:	3b 45 08             	cmp    0x8(%ebp),%eax
  803479:	0f 86 90 00 00 00    	jbe    80350f <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80347f:	83 ec 0c             	sub    $0xc,%esp
  803482:	ff 75 f0             	pushl  -0x10(%ebp)
  803485:	e8 51 fd ff ff       	call   8031db <ugetaddr>
  80348a:	83 c4 10             	add    $0x10,%esp
  80348d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803490:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803493:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80349a:	2b 45 08             	sub    0x8(%ebp),%eax
  80349d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8034a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a3:	c1 e8 0c             	shr    $0xc,%eax
  8034a6:	89 c2                	mov    %eax,%edx
  8034a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ab:	01 d0                	add    %edx,%eax
  8034ad:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8034b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b3:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8034ba:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8034bd:	83 ec 0c             	sub    $0xc,%esp
  8034c0:	ff 75 f0             	pushl  -0x10(%ebp)
  8034c3:	e8 23 fd ff ff       	call   8031eb <uremgap>
  8034c8:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ce:	8b 55 08             	mov    0x8(%ebp),%edx
  8034d1:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8034d8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034db:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034de:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8034e5:	83 ec 08             	sub    $0x8,%esp
  8034e8:	ff 75 dc             	pushl  -0x24(%ebp)
  8034eb:	ff 75 d8             	pushl  -0x28(%ebp)
  8034ee:	e8 94 fd ff ff       	call   803287 <uaddgap>
  8034f3:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8034f6:	83 ec 08             	sub    $0x8,%esp
  8034f9:	ff 75 08             	pushl  0x8(%ebp)
  8034fc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034ff:	e8 a9 09 00 00       	call   803ead <sys_allocate_user_mem>
  803504:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803507:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80350a:	e9 bf 00 00 00       	jmp    8035ce <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80350f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803516:	74 51                	je     803569 <malloc+0x1df>
  803518:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80351b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803522:	3b 45 08             	cmp    0x8(%ebp),%eax
  803525:	75 42                	jne    803569 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803527:	83 ec 0c             	sub    $0xc,%esp
  80352a:	ff 75 f0             	pushl  -0x10(%ebp)
  80352d:	e8 a9 fc ff ff       	call   8031db <ugetaddr>
  803532:	83 c4 10             	add    $0x10,%esp
  803535:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803538:	83 ec 0c             	sub    $0xc,%esp
  80353b:	ff 75 f0             	pushl  -0x10(%ebp)
  80353e:	e8 a8 fc ff ff       	call   8031eb <uremgap>
  803543:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803546:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803549:	8b 55 08             	mov    0x8(%ebp),%edx
  80354c:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803553:	83 ec 08             	sub    $0x8,%esp
  803556:	ff 75 08             	pushl  0x8(%ebp)
  803559:	ff 75 d4             	pushl  -0x2c(%ebp)
  80355c:	e8 4c 09 00 00       	call   803ead <sys_allocate_user_mem>
  803561:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803564:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803567:	eb 65                	jmp    8035ce <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803569:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80356e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803573:	29 c2                	sub    %eax,%edx
  803575:	89 d0                	mov    %edx,%eax
  803577:	3b 45 08             	cmp    0x8(%ebp),%eax
  80357a:	73 07                	jae    803583 <malloc+0x1f9>
  80357c:	b8 00 00 00 00       	mov    $0x0,%eax
  803581:	eb 4b                	jmp    8035ce <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  803583:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803588:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80358b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80358e:	83 ec 0c             	sub    $0xc,%esp
  803591:	50                   	push   %eax
  803592:	e8 25 fc ff ff       	call   8031bc <ugetindex>
  803597:	83 c4 10             	add    $0x10,%esp
  80359a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80359d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035a0:	8b 55 08             	mov    0x8(%ebp),%edx
  8035a3:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8035aa:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8035b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8035b3:	01 d0                	add    %edx,%eax
  8035b5:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8035ba:	83 ec 08             	sub    $0x8,%esp
  8035bd:	ff 75 08             	pushl  0x8(%ebp)
  8035c0:	ff 75 d0             	pushl  -0x30(%ebp)
  8035c3:	e8 e5 08 00 00       	call   803ead <sys_allocate_user_mem>
  8035c8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8035cb:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8035ce:	c9                   	leave  
  8035cf:	c3                   	ret    

008035d0 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8035d0:	55                   	push   %ebp
  8035d1:	89 e5                	mov    %esp,%ebp
  8035d3:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8035d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8035d9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8035dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035df:	85 c0                	test   %eax,%eax
  8035e1:	0f 89 fd 01 00 00    	jns    8037e4 <free+0x214>
  8035e7:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8035ec:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8035ef:	0f 83 ef 01 00 00    	jae    8037e4 <free+0x214>
  8035f5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8035f9:	0f 84 e5 01 00 00    	je     8037e4 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8035ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803602:	50                   	push   %eax
  803603:	e8 b4 fb ff ff       	call   8031bc <ugetindex>
  803608:	83 c4 04             	add    $0x4,%esp
  80360b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80360e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803611:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803618:	85 c0                	test   %eax,%eax
  80361a:	74 13                	je     80362f <free+0x5f>
		free_block(virtual_address);
  80361c:	83 ec 0c             	sub    $0xc,%esp
  80361f:	ff 75 08             	pushl  0x8(%ebp)
  803622:	e8 12 0e 00 00       	call   804439 <free_block>
  803627:	83 c4 10             	add    $0x10,%esp
		return;
  80362a:	e9 b9 01 00 00       	jmp    8037e8 <free+0x218>
	}
	uint32 size = usz[index];
  80362f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803632:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803639:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80363c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80363f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803642:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803649:	a1 08 60 80 00       	mov    0x806008,%eax
  80364e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803651:	eb 1b                	jmp    80366e <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803653:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803656:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803659:	73 1e                	jae    803679 <free+0xa9>
  80365b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80365e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803661:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803664:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80366b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80366e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803675:	75 dc                	jne    803653 <free+0x83>
  803677:	eb 01                	jmp    80367a <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803679:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80367a:	83 ec 08             	sub    $0x8,%esp
  80367d:	ff 75 e0             	pushl  -0x20(%ebp)
  803680:	ff 75 f0             	pushl  -0x10(%ebp)
  803683:	e8 ff fb ff ff       	call   803287 <uaddgap>
  803688:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80368b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80368e:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803695:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803698:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80369b:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8036a2:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8036a5:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8036ac:	74 55                	je     803703 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8036ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036b1:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036b8:	c1 e8 0c             	shr    $0xc,%eax
  8036bb:	89 c2                	mov    %eax,%edx
  8036bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036c0:	01 d0                	add    %edx,%eax
  8036c2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036c5:	75 3c                	jne    803703 <free+0x133>
			usz[cur] += usz[nxt];
  8036c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ca:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8036d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036d4:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036db:	01 c2                	add    %eax,%edx
  8036dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036e0:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8036e7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036ea:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8036f1:	00 00 00 00 
			uremgap(nxt);
  8036f5:	83 ec 0c             	sub    $0xc,%esp
  8036f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8036fb:	e8 eb fa ff ff       	call   8031eb <uremgap>
  803700:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803703:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80370a:	74 5b                	je     803767 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80370c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80370f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803716:	c1 e8 0c             	shr    $0xc,%eax
  803719:	89 c2                	mov    %eax,%edx
  80371b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80371e:	01 d0                	add    %edx,%eax
  803720:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803723:	75 42                	jne    803767 <free+0x197>
			usz[prv] += usz[cur];
  803725:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803728:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80372f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803732:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803739:	01 c2                	add    %eax,%edx
  80373b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80373e:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803745:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803748:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80374f:	00 00 00 00 
			uremgap(cur);
  803753:	83 ec 0c             	sub    $0xc,%esp
  803756:	ff 75 e0             	pushl  -0x20(%ebp)
  803759:	e8 8d fa ff ff       	call   8031eb <uremgap>
  80375e:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803761:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803764:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803767:	83 ec 08             	sub    $0x8,%esp
  80376a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80376d:	ff 75 ec             	pushl  -0x14(%ebp)
  803770:	e8 1c 07 00 00       	call   803e91 <sys_free_user_mem>
  803775:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803778:	eb 5c                	jmp    8037d6 <free+0x206>
		uint32 tmp = ULastGap;
  80377a:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80377f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803782:	83 ec 0c             	sub    $0xc,%esp
  803785:	ff 75 d4             	pushl  -0x2c(%ebp)
  803788:	e8 4e fa ff ff       	call   8031db <ugetaddr>
  80378d:	83 c4 10             	add    $0x10,%esp
  803790:	89 c2                	mov    %eax,%edx
  803792:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803795:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80379c:	01 c2                	add    %eax,%edx
  80379e:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8037a3:	39 c2                	cmp    %eax,%edx
  8037a5:	75 40                	jne    8037e7 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8037a7:	83 ec 0c             	sub    $0xc,%esp
  8037aa:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037ad:	e8 29 fa ff ff       	call   8031db <ugetaddr>
  8037b2:	83 c4 10             	add    $0x10,%esp
  8037b5:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8037ba:	83 ec 0c             	sub    $0xc,%esp
  8037bd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037c0:	e8 26 fa ff ff       	call   8031eb <uremgap>
  8037c5:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8037c8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037cb:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8037d2:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8037d6:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8037db:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8037e0:	75 98                	jne    80377a <free+0x1aa>
  8037e2:	eb 04                	jmp    8037e8 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8037e4:	90                   	nop
  8037e5:	eb 01                	jmp    8037e8 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8037e7:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8037e8:	c9                   	leave  
  8037e9:	c3                   	ret    

008037ea <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8037ea:	55                   	push   %ebp
  8037eb:	89 e5                	mov    %esp,%ebp
  8037ed:	83 ec 38             	sub    $0x38,%esp
  8037f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8037f3:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8037f6:	e8 82 f9 ff ff       	call   80317d <uheap_init>
	if (size == 0) return NULL ;
  8037fb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8037ff:	75 0a                	jne    80380b <smalloc+0x21>
  803801:	b8 00 00 00 00       	mov    $0x0,%eax
  803806:	e9 87 00 00 00       	jmp    803892 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80380b:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803812:	8b 55 0c             	mov    0xc(%ebp),%edx
  803815:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803818:	01 d0                	add    %edx,%eax
  80381a:	48                   	dec    %eax
  80381b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80381e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803821:	ba 00 00 00 00       	mov    $0x0,%edx
  803826:	f7 75 f4             	divl   -0xc(%ebp)
  803829:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80382c:	29 d0                	sub    %edx,%eax
  80382e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803831:	83 ec 0c             	sub    $0xc,%esp
  803834:	ff 75 ec             	pushl  -0x14(%ebp)
  803837:	e8 4e fb ff ff       	call   80338a <malloc>
  80383c:	83 c4 10             	add    $0x10,%esp
  80383f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803842:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803846:	75 07                	jne    80384f <smalloc+0x65>
  803848:	b8 00 00 00 00       	mov    $0x0,%eax
  80384d:	eb 43                	jmp    803892 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80384f:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803853:	ff 75 e8             	pushl  -0x18(%ebp)
  803856:	50                   	push   %eax
  803857:	ff 75 0c             	pushl  0xc(%ebp)
  80385a:	ff 75 08             	pushl  0x8(%ebp)
  80385d:	e8 eb 02 00 00       	call   803b4d <sys_create_shared_object>
  803862:	83 c4 10             	add    $0x10,%esp
  803865:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803868:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80386c:	74 0c                	je     80387a <smalloc+0x90>
  80386e:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803872:	74 06                	je     80387a <smalloc+0x90>
  803874:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803878:	75 15                	jne    80388f <smalloc+0xa5>
		free(va);
  80387a:	83 ec 0c             	sub    $0xc,%esp
  80387d:	ff 75 e8             	pushl  -0x18(%ebp)
  803880:	e8 4b fd ff ff       	call   8035d0 <free>
  803885:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803888:	b8 00 00 00 00       	mov    $0x0,%eax
  80388d:	eb 03                	jmp    803892 <smalloc+0xa8>
	}
	return va;
  80388f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803892:	c9                   	leave  
  803893:	c3                   	ret    

00803894 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803894:	55                   	push   %ebp
  803895:	89 e5                	mov    %esp,%ebp
  803897:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80389a:	e8 de f8 ff ff       	call   80317d <uheap_init>
	//==============================================================
	int size = 0;
  80389f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8038a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8038a9:	83 ec 04             	sub    $0x4,%esp
  8038ac:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8038af:	52                   	push   %edx
  8038b0:	ff 75 0c             	pushl  0xc(%ebp)
  8038b3:	50                   	push   %eax
  8038b4:	e8 be 02 00 00       	call   803b77 <sys_get_share_info>
  8038b9:	83 c4 10             	add    $0x10,%esp
  8038bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8038bf:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8038c3:	75 07                	jne    8038cc <sget+0x38>
  8038c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8038ca:	eb 6b                	jmp    803937 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8038cc:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8038d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038d6:	89 c2                	mov    %eax,%edx
  8038d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8038db:	01 d0                	add    %edx,%eax
  8038dd:	48                   	dec    %eax
  8038de:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8038e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038e4:	ba 00 00 00 00       	mov    $0x0,%edx
  8038e9:	f7 75 f0             	divl   -0x10(%ebp)
  8038ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038ef:	29 d0                	sub    %edx,%eax
  8038f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8038f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038f7:	83 ec 0c             	sub    $0xc,%esp
  8038fa:	50                   	push   %eax
  8038fb:	e8 8a fa ff ff       	call   80338a <malloc>
  803900:	83 c4 10             	add    $0x10,%esp
  803903:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803906:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80390a:	75 07                	jne    803913 <sget+0x7f>
  80390c:	b8 00 00 00 00       	mov    $0x0,%eax
  803911:	eb 24                	jmp    803937 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803913:	83 ec 08             	sub    $0x8,%esp
  803916:	ff 75 e8             	pushl  -0x18(%ebp)
  803919:	ff 75 f4             	pushl  -0xc(%ebp)
  80391c:	e8 74 02 00 00       	call   803b95 <sys_get_shared_object>
  803921:	83 c4 10             	add    $0x10,%esp
  803924:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803927:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80392b:	75 05                	jne    803932 <sget+0x9e>
  80392d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803930:	eb 05                	jmp    803937 <sget+0xa3>
	else return NULL;
  803932:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803937:	c9                   	leave  
  803938:	c3                   	ret    

00803939 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803939:	55                   	push   %ebp
  80393a:	89 e5                	mov    %esp,%ebp
  80393c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80393f:	83 ec 04             	sub    $0x4,%esp
  803942:	68 68 5c 80 00       	push   $0x805c68
  803947:	68 0b 01 00 00       	push   $0x10b
  80394c:	68 8c 5c 80 00       	push   $0x805c8c
  803951:	e8 74 e6 ff ff       	call   801fca <_panic>

00803956 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803956:	55                   	push   %ebp
  803957:	89 e5                	mov    %esp,%ebp
  803959:	57                   	push   %edi
  80395a:	56                   	push   %esi
  80395b:	53                   	push   %ebx
  80395c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80395f:	8b 45 08             	mov    0x8(%ebp),%eax
  803962:	8b 55 0c             	mov    0xc(%ebp),%edx
  803965:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803968:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80396b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80396e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803971:	cd 30                	int    $0x30
  803973:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803976:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803979:	83 c4 10             	add    $0x10,%esp
  80397c:	5b                   	pop    %ebx
  80397d:	5e                   	pop    %esi
  80397e:	5f                   	pop    %edi
  80397f:	5d                   	pop    %ebp
  803980:	c3                   	ret    

00803981 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803981:	55                   	push   %ebp
  803982:	89 e5                	mov    %esp,%ebp
  803984:	83 ec 04             	sub    $0x4,%esp
  803987:	8b 45 10             	mov    0x10(%ebp),%eax
  80398a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80398d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803990:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803994:	8b 45 08             	mov    0x8(%ebp),%eax
  803997:	6a 00                	push   $0x0
  803999:	51                   	push   %ecx
  80399a:	52                   	push   %edx
  80399b:	ff 75 0c             	pushl  0xc(%ebp)
  80399e:	50                   	push   %eax
  80399f:	6a 00                	push   $0x0
  8039a1:	e8 b0 ff ff ff       	call   803956 <syscall>
  8039a6:	83 c4 18             	add    $0x18,%esp
}
  8039a9:	90                   	nop
  8039aa:	c9                   	leave  
  8039ab:	c3                   	ret    

008039ac <sys_cgetc>:

int
sys_cgetc(void)
{
  8039ac:	55                   	push   %ebp
  8039ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8039af:	6a 00                	push   $0x0
  8039b1:	6a 00                	push   $0x0
  8039b3:	6a 00                	push   $0x0
  8039b5:	6a 00                	push   $0x0
  8039b7:	6a 00                	push   $0x0
  8039b9:	6a 02                	push   $0x2
  8039bb:	e8 96 ff ff ff       	call   803956 <syscall>
  8039c0:	83 c4 18             	add    $0x18,%esp
}
  8039c3:	c9                   	leave  
  8039c4:	c3                   	ret    

008039c5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8039c5:	55                   	push   %ebp
  8039c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8039c8:	6a 00                	push   $0x0
  8039ca:	6a 00                	push   $0x0
  8039cc:	6a 00                	push   $0x0
  8039ce:	6a 00                	push   $0x0
  8039d0:	6a 00                	push   $0x0
  8039d2:	6a 03                	push   $0x3
  8039d4:	e8 7d ff ff ff       	call   803956 <syscall>
  8039d9:	83 c4 18             	add    $0x18,%esp
}
  8039dc:	90                   	nop
  8039dd:	c9                   	leave  
  8039de:	c3                   	ret    

008039df <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8039df:	55                   	push   %ebp
  8039e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8039e2:	6a 00                	push   $0x0
  8039e4:	6a 00                	push   $0x0
  8039e6:	6a 00                	push   $0x0
  8039e8:	6a 00                	push   $0x0
  8039ea:	6a 00                	push   $0x0
  8039ec:	6a 04                	push   $0x4
  8039ee:	e8 63 ff ff ff       	call   803956 <syscall>
  8039f3:	83 c4 18             	add    $0x18,%esp
}
  8039f6:	90                   	nop
  8039f7:	c9                   	leave  
  8039f8:	c3                   	ret    

008039f9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8039f9:	55                   	push   %ebp
  8039fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8039fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039ff:	8b 45 08             	mov    0x8(%ebp),%eax
  803a02:	6a 00                	push   $0x0
  803a04:	6a 00                	push   $0x0
  803a06:	6a 00                	push   $0x0
  803a08:	52                   	push   %edx
  803a09:	50                   	push   %eax
  803a0a:	6a 08                	push   $0x8
  803a0c:	e8 45 ff ff ff       	call   803956 <syscall>
  803a11:	83 c4 18             	add    $0x18,%esp
}
  803a14:	c9                   	leave  
  803a15:	c3                   	ret    

00803a16 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803a16:	55                   	push   %ebp
  803a17:	89 e5                	mov    %esp,%ebp
  803a19:	56                   	push   %esi
  803a1a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803a1b:	8b 75 18             	mov    0x18(%ebp),%esi
  803a1e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a21:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a24:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a27:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2a:	56                   	push   %esi
  803a2b:	53                   	push   %ebx
  803a2c:	51                   	push   %ecx
  803a2d:	52                   	push   %edx
  803a2e:	50                   	push   %eax
  803a2f:	6a 09                	push   $0x9
  803a31:	e8 20 ff ff ff       	call   803956 <syscall>
  803a36:	83 c4 18             	add    $0x18,%esp
}
  803a39:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803a3c:	5b                   	pop    %ebx
  803a3d:	5e                   	pop    %esi
  803a3e:	5d                   	pop    %ebp
  803a3f:	c3                   	ret    

00803a40 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803a40:	55                   	push   %ebp
  803a41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803a43:	6a 00                	push   $0x0
  803a45:	6a 00                	push   $0x0
  803a47:	6a 00                	push   $0x0
  803a49:	6a 00                	push   $0x0
  803a4b:	ff 75 08             	pushl  0x8(%ebp)
  803a4e:	6a 0a                	push   $0xa
  803a50:	e8 01 ff ff ff       	call   803956 <syscall>
  803a55:	83 c4 18             	add    $0x18,%esp
}
  803a58:	c9                   	leave  
  803a59:	c3                   	ret    

00803a5a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803a5a:	55                   	push   %ebp
  803a5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803a5d:	6a 00                	push   $0x0
  803a5f:	6a 00                	push   $0x0
  803a61:	6a 00                	push   $0x0
  803a63:	ff 75 0c             	pushl  0xc(%ebp)
  803a66:	ff 75 08             	pushl  0x8(%ebp)
  803a69:	6a 0b                	push   $0xb
  803a6b:	e8 e6 fe ff ff       	call   803956 <syscall>
  803a70:	83 c4 18             	add    $0x18,%esp
}
  803a73:	c9                   	leave  
  803a74:	c3                   	ret    

00803a75 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803a75:	55                   	push   %ebp
  803a76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803a78:	6a 00                	push   $0x0
  803a7a:	6a 00                	push   $0x0
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 00                	push   $0x0
  803a82:	6a 0c                	push   $0xc
  803a84:	e8 cd fe ff ff       	call   803956 <syscall>
  803a89:	83 c4 18             	add    $0x18,%esp
}
  803a8c:	c9                   	leave  
  803a8d:	c3                   	ret    

00803a8e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803a8e:	55                   	push   %ebp
  803a8f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803a91:	6a 00                	push   $0x0
  803a93:	6a 00                	push   $0x0
  803a95:	6a 00                	push   $0x0
  803a97:	6a 00                	push   $0x0
  803a99:	6a 00                	push   $0x0
  803a9b:	6a 0d                	push   $0xd
  803a9d:	e8 b4 fe ff ff       	call   803956 <syscall>
  803aa2:	83 c4 18             	add    $0x18,%esp
}
  803aa5:	c9                   	leave  
  803aa6:	c3                   	ret    

00803aa7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803aa7:	55                   	push   %ebp
  803aa8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803aaa:	6a 00                	push   $0x0
  803aac:	6a 00                	push   $0x0
  803aae:	6a 00                	push   $0x0
  803ab0:	6a 00                	push   $0x0
  803ab2:	6a 00                	push   $0x0
  803ab4:	6a 0e                	push   $0xe
  803ab6:	e8 9b fe ff ff       	call   803956 <syscall>
  803abb:	83 c4 18             	add    $0x18,%esp
}
  803abe:	c9                   	leave  
  803abf:	c3                   	ret    

00803ac0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803ac0:	55                   	push   %ebp
  803ac1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	6a 00                	push   $0x0
  803ac9:	6a 00                	push   $0x0
  803acb:	6a 00                	push   $0x0
  803acd:	6a 0f                	push   $0xf
  803acf:	e8 82 fe ff ff       	call   803956 <syscall>
  803ad4:	83 c4 18             	add    $0x18,%esp
}
  803ad7:	c9                   	leave  
  803ad8:	c3                   	ret    

00803ad9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803ad9:	55                   	push   %ebp
  803ada:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803adc:	6a 00                	push   $0x0
  803ade:	6a 00                	push   $0x0
  803ae0:	6a 00                	push   $0x0
  803ae2:	6a 00                	push   $0x0
  803ae4:	ff 75 08             	pushl  0x8(%ebp)
  803ae7:	6a 10                	push   $0x10
  803ae9:	e8 68 fe ff ff       	call   803956 <syscall>
  803aee:	83 c4 18             	add    $0x18,%esp
}
  803af1:	c9                   	leave  
  803af2:	c3                   	ret    

00803af3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803af3:	55                   	push   %ebp
  803af4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803af6:	6a 00                	push   $0x0
  803af8:	6a 00                	push   $0x0
  803afa:	6a 00                	push   $0x0
  803afc:	6a 00                	push   $0x0
  803afe:	6a 00                	push   $0x0
  803b00:	6a 11                	push   $0x11
  803b02:	e8 4f fe ff ff       	call   803956 <syscall>
  803b07:	83 c4 18             	add    $0x18,%esp
}
  803b0a:	90                   	nop
  803b0b:	c9                   	leave  
  803b0c:	c3                   	ret    

00803b0d <sys_cputc>:

void
sys_cputc(const char c)
{
  803b0d:	55                   	push   %ebp
  803b0e:	89 e5                	mov    %esp,%ebp
  803b10:	83 ec 04             	sub    $0x4,%esp
  803b13:	8b 45 08             	mov    0x8(%ebp),%eax
  803b16:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803b19:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b1d:	6a 00                	push   $0x0
  803b1f:	6a 00                	push   $0x0
  803b21:	6a 00                	push   $0x0
  803b23:	6a 00                	push   $0x0
  803b25:	50                   	push   %eax
  803b26:	6a 01                	push   $0x1
  803b28:	e8 29 fe ff ff       	call   803956 <syscall>
  803b2d:	83 c4 18             	add    $0x18,%esp
}
  803b30:	90                   	nop
  803b31:	c9                   	leave  
  803b32:	c3                   	ret    

00803b33 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803b33:	55                   	push   %ebp
  803b34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803b36:	6a 00                	push   $0x0
  803b38:	6a 00                	push   $0x0
  803b3a:	6a 00                	push   $0x0
  803b3c:	6a 00                	push   $0x0
  803b3e:	6a 00                	push   $0x0
  803b40:	6a 14                	push   $0x14
  803b42:	e8 0f fe ff ff       	call   803956 <syscall>
  803b47:	83 c4 18             	add    $0x18,%esp
}
  803b4a:	90                   	nop
  803b4b:	c9                   	leave  
  803b4c:	c3                   	ret    

00803b4d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803b4d:	55                   	push   %ebp
  803b4e:	89 e5                	mov    %esp,%ebp
  803b50:	83 ec 04             	sub    $0x4,%esp
  803b53:	8b 45 10             	mov    0x10(%ebp),%eax
  803b56:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803b59:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b5c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b60:	8b 45 08             	mov    0x8(%ebp),%eax
  803b63:	6a 00                	push   $0x0
  803b65:	51                   	push   %ecx
  803b66:	52                   	push   %edx
  803b67:	ff 75 0c             	pushl  0xc(%ebp)
  803b6a:	50                   	push   %eax
  803b6b:	6a 15                	push   $0x15
  803b6d:	e8 e4 fd ff ff       	call   803956 <syscall>
  803b72:	83 c4 18             	add    $0x18,%esp
}
  803b75:	c9                   	leave  
  803b76:	c3                   	ret    

00803b77 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803b77:	55                   	push   %ebp
  803b78:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803b7a:	8b 55 10             	mov    0x10(%ebp),%edx
  803b7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b80:	6a 00                	push   $0x0
  803b82:	6a 00                	push   $0x0
  803b84:	52                   	push   %edx
  803b85:	50                   	push   %eax
  803b86:	ff 75 08             	pushl  0x8(%ebp)
  803b89:	6a 16                	push   $0x16
  803b8b:	e8 c6 fd ff ff       	call   803956 <syscall>
  803b90:	83 c4 18             	add    $0x18,%esp
}
  803b93:	c9                   	leave  
  803b94:	c3                   	ret    

00803b95 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803b95:	55                   	push   %ebp
  803b96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  803b9e:	6a 00                	push   $0x0
  803ba0:	6a 00                	push   $0x0
  803ba2:	6a 00                	push   $0x0
  803ba4:	52                   	push   %edx
  803ba5:	50                   	push   %eax
  803ba6:	6a 17                	push   $0x17
  803ba8:	e8 a9 fd ff ff       	call   803956 <syscall>
  803bad:	83 c4 18             	add    $0x18,%esp
}
  803bb0:	c9                   	leave  
  803bb1:	c3                   	ret    

00803bb2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803bb2:	55                   	push   %ebp
  803bb3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803bb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  803bbb:	6a 00                	push   $0x0
  803bbd:	6a 00                	push   $0x0
  803bbf:	6a 00                	push   $0x0
  803bc1:	52                   	push   %edx
  803bc2:	50                   	push   %eax
  803bc3:	6a 18                	push   $0x18
  803bc5:	e8 8c fd ff ff       	call   803956 <syscall>
  803bca:	83 c4 18             	add    $0x18,%esp
}
  803bcd:	c9                   	leave  
  803bce:	c3                   	ret    

00803bcf <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803bcf:	55                   	push   %ebp
  803bd0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd5:	6a 00                	push   $0x0
  803bd7:	ff 75 14             	pushl  0x14(%ebp)
  803bda:	ff 75 10             	pushl  0x10(%ebp)
  803bdd:	ff 75 0c             	pushl  0xc(%ebp)
  803be0:	50                   	push   %eax
  803be1:	6a 19                	push   $0x19
  803be3:	e8 6e fd ff ff       	call   803956 <syscall>
  803be8:	83 c4 18             	add    $0x18,%esp
}
  803beb:	c9                   	leave  
  803bec:	c3                   	ret    

00803bed <sys_run_env>:

void sys_run_env(int32 envId)
{
  803bed:	55                   	push   %ebp
  803bee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  803bf3:	6a 00                	push   $0x0
  803bf5:	6a 00                	push   $0x0
  803bf7:	6a 00                	push   $0x0
  803bf9:	6a 00                	push   $0x0
  803bfb:	50                   	push   %eax
  803bfc:	6a 1a                	push   $0x1a
  803bfe:	e8 53 fd ff ff       	call   803956 <syscall>
  803c03:	83 c4 18             	add    $0x18,%esp
}
  803c06:	90                   	nop
  803c07:	c9                   	leave  
  803c08:	c3                   	ret    

00803c09 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803c09:	55                   	push   %ebp
  803c0a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803c0c:	8b 45 08             	mov    0x8(%ebp),%eax
  803c0f:	6a 00                	push   $0x0
  803c11:	6a 00                	push   $0x0
  803c13:	6a 00                	push   $0x0
  803c15:	6a 00                	push   $0x0
  803c17:	50                   	push   %eax
  803c18:	6a 1b                	push   $0x1b
  803c1a:	e8 37 fd ff ff       	call   803956 <syscall>
  803c1f:	83 c4 18             	add    $0x18,%esp
}
  803c22:	c9                   	leave  
  803c23:	c3                   	ret    

00803c24 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803c24:	55                   	push   %ebp
  803c25:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803c27:	6a 00                	push   $0x0
  803c29:	6a 00                	push   $0x0
  803c2b:	6a 00                	push   $0x0
  803c2d:	6a 00                	push   $0x0
  803c2f:	6a 00                	push   $0x0
  803c31:	6a 05                	push   $0x5
  803c33:	e8 1e fd ff ff       	call   803956 <syscall>
  803c38:	83 c4 18             	add    $0x18,%esp
}
  803c3b:	c9                   	leave  
  803c3c:	c3                   	ret    

00803c3d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803c3d:	55                   	push   %ebp
  803c3e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803c40:	6a 00                	push   $0x0
  803c42:	6a 00                	push   $0x0
  803c44:	6a 00                	push   $0x0
  803c46:	6a 00                	push   $0x0
  803c48:	6a 00                	push   $0x0
  803c4a:	6a 06                	push   $0x6
  803c4c:	e8 05 fd ff ff       	call   803956 <syscall>
  803c51:	83 c4 18             	add    $0x18,%esp
}
  803c54:	c9                   	leave  
  803c55:	c3                   	ret    

00803c56 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803c56:	55                   	push   %ebp
  803c57:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803c59:	6a 00                	push   $0x0
  803c5b:	6a 00                	push   $0x0
  803c5d:	6a 00                	push   $0x0
  803c5f:	6a 00                	push   $0x0
  803c61:	6a 00                	push   $0x0
  803c63:	6a 07                	push   $0x7
  803c65:	e8 ec fc ff ff       	call   803956 <syscall>
  803c6a:	83 c4 18             	add    $0x18,%esp
}
  803c6d:	c9                   	leave  
  803c6e:	c3                   	ret    

00803c6f <sys_exit_env>:


void sys_exit_env(void)
{
  803c6f:	55                   	push   %ebp
  803c70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803c72:	6a 00                	push   $0x0
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	6a 00                	push   $0x0
  803c7a:	6a 00                	push   $0x0
  803c7c:	6a 1c                	push   $0x1c
  803c7e:	e8 d3 fc ff ff       	call   803956 <syscall>
  803c83:	83 c4 18             	add    $0x18,%esp
}
  803c86:	90                   	nop
  803c87:	c9                   	leave  
  803c88:	c3                   	ret    

00803c89 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803c89:	55                   	push   %ebp
  803c8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803c8c:	6a 00                	push   $0x0
  803c8e:	6a 00                	push   $0x0
  803c90:	ff 75 10             	pushl  0x10(%ebp)
  803c93:	ff 75 0c             	pushl  0xc(%ebp)
  803c96:	ff 75 08             	pushl  0x8(%ebp)
  803c99:	6a 13                	push   $0x13
  803c9b:	e8 b6 fc ff ff       	call   803956 <syscall>
  803ca0:	83 c4 18             	add    $0x18,%esp
	return ;
  803ca3:	90                   	nop
}
  803ca4:	c9                   	leave  
  803ca5:	c3                   	ret    

00803ca6 <sys_rcr2>:
uint32 sys_rcr2()
{
  803ca6:	55                   	push   %ebp
  803ca7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803ca9:	6a 00                	push   $0x0
  803cab:	6a 00                	push   $0x0
  803cad:	6a 00                	push   $0x0
  803caf:	6a 00                	push   $0x0
  803cb1:	6a 00                	push   $0x0
  803cb3:	6a 1e                	push   $0x1e
  803cb5:	e8 9c fc ff ff       	call   803956 <syscall>
  803cba:	83 c4 18             	add    $0x18,%esp
}
  803cbd:	c9                   	leave  
  803cbe:	c3                   	ret    

00803cbf <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803cbf:	55                   	push   %ebp
  803cc0:	89 e5                	mov    %esp,%ebp
  803cc2:	83 ec 04             	sub    $0x4,%esp
  803cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803ccb:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803ccf:	6a 00                	push   $0x0
  803cd1:	6a 00                	push   $0x0
  803cd3:	6a 00                	push   $0x0
  803cd5:	6a 00                	push   $0x0
  803cd7:	50                   	push   %eax
  803cd8:	6a 1f                	push   $0x1f
  803cda:	e8 77 fc ff ff       	call   803956 <syscall>
  803cdf:	83 c4 18             	add    $0x18,%esp
	return ;
  803ce2:	90                   	nop
}
  803ce3:	c9                   	leave  
  803ce4:	c3                   	ret    

00803ce5 <rsttst>:
void rsttst()
{
  803ce5:	55                   	push   %ebp
  803ce6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803ce8:	6a 00                	push   $0x0
  803cea:	6a 00                	push   $0x0
  803cec:	6a 00                	push   $0x0
  803cee:	6a 00                	push   $0x0
  803cf0:	6a 00                	push   $0x0
  803cf2:	6a 21                	push   $0x21
  803cf4:	e8 5d fc ff ff       	call   803956 <syscall>
  803cf9:	83 c4 18             	add    $0x18,%esp
	return ;
  803cfc:	90                   	nop
}
  803cfd:	c9                   	leave  
  803cfe:	c3                   	ret    

00803cff <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803cff:	55                   	push   %ebp
  803d00:	89 e5                	mov    %esp,%ebp
  803d02:	83 ec 04             	sub    $0x4,%esp
  803d05:	8b 45 14             	mov    0x14(%ebp),%eax
  803d08:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803d0b:	8b 55 18             	mov    0x18(%ebp),%edx
  803d0e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803d12:	52                   	push   %edx
  803d13:	50                   	push   %eax
  803d14:	ff 75 10             	pushl  0x10(%ebp)
  803d17:	ff 75 0c             	pushl  0xc(%ebp)
  803d1a:	ff 75 08             	pushl  0x8(%ebp)
  803d1d:	6a 20                	push   $0x20
  803d1f:	e8 32 fc ff ff       	call   803956 <syscall>
  803d24:	83 c4 18             	add    $0x18,%esp
	return ;
  803d27:	90                   	nop
}
  803d28:	c9                   	leave  
  803d29:	c3                   	ret    

00803d2a <chktst>:
void chktst(uint32 n)
{
  803d2a:	55                   	push   %ebp
  803d2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803d2d:	6a 00                	push   $0x0
  803d2f:	6a 00                	push   $0x0
  803d31:	6a 00                	push   $0x0
  803d33:	6a 00                	push   $0x0
  803d35:	ff 75 08             	pushl  0x8(%ebp)
  803d38:	6a 22                	push   $0x22
  803d3a:	e8 17 fc ff ff       	call   803956 <syscall>
  803d3f:	83 c4 18             	add    $0x18,%esp
	return ;
  803d42:	90                   	nop
}
  803d43:	c9                   	leave  
  803d44:	c3                   	ret    

00803d45 <inctst>:

void inctst()
{
  803d45:	55                   	push   %ebp
  803d46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803d48:	6a 00                	push   $0x0
  803d4a:	6a 00                	push   $0x0
  803d4c:	6a 00                	push   $0x0
  803d4e:	6a 00                	push   $0x0
  803d50:	6a 00                	push   $0x0
  803d52:	6a 23                	push   $0x23
  803d54:	e8 fd fb ff ff       	call   803956 <syscall>
  803d59:	83 c4 18             	add    $0x18,%esp
	return ;
  803d5c:	90                   	nop
}
  803d5d:	c9                   	leave  
  803d5e:	c3                   	ret    

00803d5f <gettst>:
uint32 gettst()
{
  803d5f:	55                   	push   %ebp
  803d60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803d62:	6a 00                	push   $0x0
  803d64:	6a 00                	push   $0x0
  803d66:	6a 00                	push   $0x0
  803d68:	6a 00                	push   $0x0
  803d6a:	6a 00                	push   $0x0
  803d6c:	6a 24                	push   $0x24
  803d6e:	e8 e3 fb ff ff       	call   803956 <syscall>
  803d73:	83 c4 18             	add    $0x18,%esp
}
  803d76:	c9                   	leave  
  803d77:	c3                   	ret    

00803d78 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803d78:	55                   	push   %ebp
  803d79:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803d7b:	6a 00                	push   $0x0
  803d7d:	6a 00                	push   $0x0
  803d7f:	6a 00                	push   $0x0
  803d81:	6a 00                	push   $0x0
  803d83:	6a 00                	push   $0x0
  803d85:	6a 25                	push   $0x25
  803d87:	e8 ca fb ff ff       	call   803956 <syscall>
  803d8c:	83 c4 18             	add    $0x18,%esp
  803d8f:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803d94:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803d99:	c9                   	leave  
  803d9a:	c3                   	ret    

00803d9b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803d9b:	55                   	push   %ebp
  803d9c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  803da1:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803da6:	6a 00                	push   $0x0
  803da8:	6a 00                	push   $0x0
  803daa:	6a 00                	push   $0x0
  803dac:	6a 00                	push   $0x0
  803dae:	ff 75 08             	pushl  0x8(%ebp)
  803db1:	6a 26                	push   $0x26
  803db3:	e8 9e fb ff ff       	call   803956 <syscall>
  803db8:	83 c4 18             	add    $0x18,%esp
	return ;
  803dbb:	90                   	nop
}
  803dbc:	c9                   	leave  
  803dbd:	c3                   	ret    

00803dbe <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803dbe:	55                   	push   %ebp
  803dbf:	89 e5                	mov    %esp,%ebp
  803dc1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803dc2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803dc5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803dc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  803dce:	6a 00                	push   $0x0
  803dd0:	53                   	push   %ebx
  803dd1:	51                   	push   %ecx
  803dd2:	52                   	push   %edx
  803dd3:	50                   	push   %eax
  803dd4:	6a 27                	push   $0x27
  803dd6:	e8 7b fb ff ff       	call   803956 <syscall>
  803ddb:	83 c4 18             	add    $0x18,%esp
}
  803dde:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803de1:	c9                   	leave  
  803de2:	c3                   	ret    

00803de3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803de3:	55                   	push   %ebp
  803de4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803de6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803de9:	8b 45 08             	mov    0x8(%ebp),%eax
  803dec:	6a 00                	push   $0x0
  803dee:	6a 00                	push   $0x0
  803df0:	6a 00                	push   $0x0
  803df2:	52                   	push   %edx
  803df3:	50                   	push   %eax
  803df4:	6a 28                	push   $0x28
  803df6:	e8 5b fb ff ff       	call   803956 <syscall>
  803dfb:	83 c4 18             	add    $0x18,%esp
}
  803dfe:	c9                   	leave  
  803dff:	c3                   	ret    

00803e00 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803e00:	55                   	push   %ebp
  803e01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803e03:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e06:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e09:	8b 45 08             	mov    0x8(%ebp),%eax
  803e0c:	6a 00                	push   $0x0
  803e0e:	51                   	push   %ecx
  803e0f:	ff 75 10             	pushl  0x10(%ebp)
  803e12:	52                   	push   %edx
  803e13:	50                   	push   %eax
  803e14:	6a 29                	push   $0x29
  803e16:	e8 3b fb ff ff       	call   803956 <syscall>
  803e1b:	83 c4 18             	add    $0x18,%esp
}
  803e1e:	c9                   	leave  
  803e1f:	c3                   	ret    

00803e20 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803e20:	55                   	push   %ebp
  803e21:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803e23:	6a 00                	push   $0x0
  803e25:	6a 00                	push   $0x0
  803e27:	ff 75 10             	pushl  0x10(%ebp)
  803e2a:	ff 75 0c             	pushl  0xc(%ebp)
  803e2d:	ff 75 08             	pushl  0x8(%ebp)
  803e30:	6a 12                	push   $0x12
  803e32:	e8 1f fb ff ff       	call   803956 <syscall>
  803e37:	83 c4 18             	add    $0x18,%esp
	return ;
  803e3a:	90                   	nop
}
  803e3b:	c9                   	leave  
  803e3c:	c3                   	ret    

00803e3d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803e3d:	55                   	push   %ebp
  803e3e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803e40:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e43:	8b 45 08             	mov    0x8(%ebp),%eax
  803e46:	6a 00                	push   $0x0
  803e48:	6a 00                	push   $0x0
  803e4a:	6a 00                	push   $0x0
  803e4c:	52                   	push   %edx
  803e4d:	50                   	push   %eax
  803e4e:	6a 2a                	push   $0x2a
  803e50:	e8 01 fb ff ff       	call   803956 <syscall>
  803e55:	83 c4 18             	add    $0x18,%esp
	return;
  803e58:	90                   	nop
}
  803e59:	c9                   	leave  
  803e5a:	c3                   	ret    

00803e5b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803e5b:	55                   	push   %ebp
  803e5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803e5e:	6a 00                	push   $0x0
  803e60:	6a 00                	push   $0x0
  803e62:	6a 00                	push   $0x0
  803e64:	6a 00                	push   $0x0
  803e66:	6a 00                	push   $0x0
  803e68:	6a 2b                	push   $0x2b
  803e6a:	e8 e7 fa ff ff       	call   803956 <syscall>
  803e6f:	83 c4 18             	add    $0x18,%esp
}
  803e72:	c9                   	leave  
  803e73:	c3                   	ret    

00803e74 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803e74:	55                   	push   %ebp
  803e75:	89 e5                	mov    %esp,%ebp
  803e77:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803e7a:	83 ec 04             	sub    $0x4,%esp
  803e7d:	68 98 5c 80 00       	push   $0x805c98
  803e82:	68 0a 01 00 00       	push   $0x10a
  803e87:	68 a8 5c 80 00       	push   $0x805ca8
  803e8c:	e8 39 e1 ff ff       	call   801fca <_panic>

00803e91 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803e91:	55                   	push   %ebp
  803e92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803e94:	6a 00                	push   $0x0
  803e96:	6a 00                	push   $0x0
  803e98:	6a 00                	push   $0x0
  803e9a:	ff 75 0c             	pushl  0xc(%ebp)
  803e9d:	ff 75 08             	pushl  0x8(%ebp)
  803ea0:	6a 33                	push   $0x33
  803ea2:	e8 af fa ff ff       	call   803956 <syscall>
  803ea7:	83 c4 18             	add    $0x18,%esp
	return;
  803eaa:	90                   	nop
}
  803eab:	c9                   	leave  
  803eac:	c3                   	ret    

00803ead <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803ead:	55                   	push   %ebp
  803eae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803eb0:	6a 00                	push   $0x0
  803eb2:	6a 00                	push   $0x0
  803eb4:	6a 00                	push   $0x0
  803eb6:	ff 75 0c             	pushl  0xc(%ebp)
  803eb9:	ff 75 08             	pushl  0x8(%ebp)
  803ebc:	6a 34                	push   $0x34
  803ebe:	e8 93 fa ff ff       	call   803956 <syscall>
  803ec3:	83 c4 18             	add    $0x18,%esp
	return ;
  803ec6:	90                   	nop
}
  803ec7:	c9                   	leave  
  803ec8:	c3                   	ret    

00803ec9 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ec9:	55                   	push   %ebp
  803eca:	89 e5                	mov    %esp,%ebp
  803ecc:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ecf:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803ed6:	eb 36                	jmp    803f0e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ed8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803edb:	c1 e0 04             	shl    $0x4,%eax
  803ede:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ee3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ee9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803eec:	c1 e0 04             	shl    $0x4,%eax
  803eef:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803ef4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803efa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803efd:	c1 e0 04             	shl    $0x4,%eax
  803f00:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f05:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803f0b:	ff 45 fc             	incl   -0x4(%ebp)
  803f0e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803f12:	7e c4                	jle    803ed8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803f14:	90                   	nop
  803f15:	c9                   	leave  
  803f16:	c3                   	ret    

00803f17 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803f17:	55                   	push   %ebp
  803f18:	89 e5                	mov    %esp,%ebp
  803f1a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f1d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803f24:	eb 24                	jmp    803f4a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803f26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f29:	c1 e0 04             	shl    $0x4,%eax
  803f2c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f31:	8b 00                	mov    (%eax),%eax
  803f33:	83 ec 04             	sub    $0x4,%esp
  803f36:	50                   	push   %eax
  803f37:	ff 75 f4             	pushl  -0xc(%ebp)
  803f3a:	68 b8 5c 80 00       	push   $0x805cb8
  803f3f:	e8 54 e3 ff ff       	call   802298 <cprintf>
  803f44:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f47:	ff 45 f4             	incl   -0xc(%ebp)
  803f4a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803f4e:	7e d6                	jle    803f26 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803f50:	90                   	nop
  803f51:	c9                   	leave  
  803f52:	c3                   	ret    

00803f53 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803f53:	55                   	push   %ebp
  803f54:	89 e5                	mov    %esp,%ebp
  803f56:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803f59:	8b 45 08             	mov    0x8(%ebp),%eax
  803f5c:	83 e8 0a             	sub    $0xa,%eax
  803f5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803f62:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f65:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803f68:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803f6b:	8a 00                	mov    (%eax),%al
  803f6d:	0f b6 c0             	movzbl %al,%eax
  803f70:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803f73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f76:	ba 01 00 00 00       	mov    $0x1,%edx
  803f7b:	88 c1                	mov    %al,%cl
  803f7d:	d3 e2                	shl    %cl,%edx
  803f7f:	89 d0                	mov    %edx,%eax

}
  803f81:	c9                   	leave  
  803f82:	c3                   	ret    

00803f83 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803f83:	55                   	push   %ebp
  803f84:	89 e5                	mov    %esp,%ebp
  803f86:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803f89:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803f8d:	75 0a                	jne    803f99 <alloc_block+0x16>
  803f8f:	b8 00 00 00 00       	mov    $0x0,%eax
  803f94:	e9 9e 04 00 00       	jmp    804437 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803f99:	8b 45 08             	mov    0x8(%ebp),%eax
  803f9c:	83 c0 0a             	add    $0xa,%eax
  803f9f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fa2:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803fa9:	eb 1e                	jmp    803fc9 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803fab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fae:	ba 01 00 00 00       	mov    $0x1,%edx
  803fb3:	88 c1                	mov    %al,%cl
  803fb5:	d3 e2                	shl    %cl,%edx
  803fb7:	89 d0                	mov    %edx,%eax
  803fb9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803fbc:	72 08                	jb     803fc6 <alloc_block+0x43>
			level=i;
  803fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803fc4:	eb 09                	jmp    803fcf <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fc6:	ff 45 f0             	incl   -0x10(%ebp)
  803fc9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803fcd:	7e dc                	jle    803fab <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803fcf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803fd6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fd9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803fdc:	eb 23                	jmp    804001 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803fde:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fe1:	c1 e0 04             	shl    $0x4,%eax
  803fe4:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803fe9:	8b 00                	mov    (%eax),%eax
  803feb:	85 c0                	test   %eax,%eax
  803fed:	74 0f                	je     803ffe <alloc_block+0x7b>
			found = 1;
  803fef:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803ff6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ff9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803ffc:	eb 09                	jmp    804007 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803ffe:	ff 45 e4             	incl   -0x1c(%ebp)
  804001:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  804005:	7e d7                	jle    803fde <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  804007:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80400b:	0f 85 4e 03 00 00    	jne    80435f <alloc_block+0x3dc>

		void *address = create_buddy_space();
  804011:	e8 f7 f2 ff ff       	call   80330d <create_buddy_space>
  804016:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  804019:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80401d:	75 0a                	jne    804029 <alloc_block+0xa6>
  80401f:	b8 00 00 00 00       	mov    $0x0,%eax
  804024:	e9 0e 04 00 00       	jmp    804437 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  804029:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80402c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80402f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804032:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804035:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804038:	05 00 08 00 00       	add    $0x800,%eax
  80403d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  804040:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804043:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  804046:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804049:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80404d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804050:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804053:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804056:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80405a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80405d:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  804060:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804064:	75 14                	jne    80407a <alloc_block+0xf7>
  804066:	83 ec 04             	sub    $0x4,%esp
  804069:	68 c8 5c 80 00       	push   $0x805cc8
  80406e:	6a 5a                	push   $0x5a
  804070:	68 eb 5c 80 00       	push   $0x805ceb
  804075:	e8 50 df ff ff       	call   801fca <_panic>
  80407a:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  804080:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804083:	89 50 02             	mov    %edx,0x2(%eax)
  804086:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804089:	8b 40 02             	mov    0x2(%eax),%eax
  80408c:	85 c0                	test   %eax,%eax
  80408e:	74 0d                	je     80409d <alloc_block+0x11a>
  804090:	a1 90 63 b4 00       	mov    0xb46390,%eax
  804095:	8b 55 cc             	mov    -0x34(%ebp),%edx
  804098:	89 50 06             	mov    %edx,0x6(%eax)
  80409b:	eb 08                	jmp    8040a5 <alloc_block+0x122>
  80409d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040a0:	a3 94 63 b4 00       	mov    %eax,0xb46394
  8040a5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040a8:	a3 90 63 b4 00       	mov    %eax,0xb46390
  8040ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040b0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040b7:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  8040bc:	40                   	inc    %eax
  8040bd:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8040c2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8040c6:	75 14                	jne    8040dc <alloc_block+0x159>
  8040c8:	83 ec 04             	sub    $0x4,%esp
  8040cb:	68 c8 5c 80 00       	push   $0x805cc8
  8040d0:	6a 5b                	push   $0x5b
  8040d2:	68 eb 5c 80 00       	push   $0x805ceb
  8040d7:	e8 ee de ff ff       	call   801fca <_panic>
  8040dc:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  8040e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040e5:	89 50 02             	mov    %edx,0x2(%eax)
  8040e8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040eb:	8b 40 02             	mov    0x2(%eax),%eax
  8040ee:	85 c0                	test   %eax,%eax
  8040f0:	74 0d                	je     8040ff <alloc_block+0x17c>
  8040f2:	a1 90 63 b4 00       	mov    0xb46390,%eax
  8040f7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8040fa:	89 50 06             	mov    %edx,0x6(%eax)
  8040fd:	eb 08                	jmp    804107 <alloc_block+0x184>
  8040ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804102:	a3 94 63 b4 00       	mov    %eax,0xb46394
  804107:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80410a:	a3 90 63 b4 00       	mov    %eax,0xb46390
  80410f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804112:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804119:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  80411e:	40                   	inc    %eax
  80411f:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  804124:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80412b:	e9 2f 02 00 00       	jmp    80435f <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804130:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804133:	c1 e0 04             	shl    $0x4,%eax
  804136:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80413b:	8b 00                	mov    (%eax),%eax
  80413d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804140:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804144:	75 14                	jne    80415a <alloc_block+0x1d7>
  804146:	83 ec 04             	sub    $0x4,%esp
  804149:	68 03 5d 80 00       	push   $0x805d03
  80414e:	6a 62                	push   $0x62
  804150:	68 eb 5c 80 00       	push   $0x805ceb
  804155:	e8 70 de ff ff       	call   801fca <_panic>
  80415a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80415d:	8b 40 02             	mov    0x2(%eax),%eax
  804160:	85 c0                	test   %eax,%eax
  804162:	74 11                	je     804175 <alloc_block+0x1f2>
  804164:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804167:	8b 40 02             	mov    0x2(%eax),%eax
  80416a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80416d:	8b 52 06             	mov    0x6(%edx),%edx
  804170:	89 50 06             	mov    %edx,0x6(%eax)
  804173:	eb 14                	jmp    804189 <alloc_block+0x206>
  804175:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804178:	8b 40 06             	mov    0x6(%eax),%eax
  80417b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80417e:	c1 e2 04             	shl    $0x4,%edx
  804181:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804187:	89 02                	mov    %eax,(%edx)
  804189:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80418c:	8b 40 06             	mov    0x6(%eax),%eax
  80418f:	85 c0                	test   %eax,%eax
  804191:	74 11                	je     8041a4 <alloc_block+0x221>
  804193:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804196:	8b 40 06             	mov    0x6(%eax),%eax
  804199:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80419c:	8b 52 02             	mov    0x2(%edx),%edx
  80419f:	89 50 02             	mov    %edx,0x2(%eax)
  8041a2:	eb 14                	jmp    8041b8 <alloc_block+0x235>
  8041a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041a7:	8b 40 02             	mov    0x2(%eax),%eax
  8041aa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8041ad:	c1 e2 04             	shl    $0x4,%edx
  8041b0:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8041b6:	89 02                	mov    %eax,(%edx)
  8041b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041bb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041c2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041c5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041cf:	c1 e0 04             	shl    $0x4,%eax
  8041d2:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041d7:	8b 00                	mov    (%eax),%eax
  8041d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041df:	c1 e0 04             	shl    $0x4,%eax
  8041e2:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041e7:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8041e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ec:	48                   	dec    %eax
  8041ed:	ba 01 00 00 00       	mov    $0x1,%edx
  8041f2:	88 c1                	mov    %al,%cl
  8041f4:	d3 e2                	shl    %cl,%edx
  8041f6:	89 d0                	mov    %edx,%eax
  8041f8:	89 c2                	mov    %eax,%edx
  8041fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041fd:	31 d0                	xor    %edx,%eax
  8041ff:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  804202:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804205:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804208:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80420b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80420e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804211:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804213:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804216:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80421a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80421d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804221:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804224:	8d 50 ff             	lea    -0x1(%eax),%edx
  804227:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80422a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80422c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804230:	75 14                	jne    804246 <alloc_block+0x2c3>
  804232:	83 ec 04             	sub    $0x4,%esp
  804235:	68 c8 5c 80 00       	push   $0x805cc8
  80423a:	6a 69                	push   $0x69
  80423c:	68 eb 5c 80 00       	push   $0x805ceb
  804241:	e8 84 dd ff ff       	call   801fca <_panic>
  804246:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804249:	48                   	dec    %eax
  80424a:	c1 e0 04             	shl    $0x4,%eax
  80424d:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804252:	8b 10                	mov    (%eax),%edx
  804254:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804257:	89 50 02             	mov    %edx,0x2(%eax)
  80425a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80425d:	8b 40 02             	mov    0x2(%eax),%eax
  804260:	85 c0                	test   %eax,%eax
  804262:	74 16                	je     80427a <alloc_block+0x2f7>
  804264:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804267:	48                   	dec    %eax
  804268:	c1 e0 04             	shl    $0x4,%eax
  80426b:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804270:	8b 00                	mov    (%eax),%eax
  804272:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804275:	89 50 06             	mov    %edx,0x6(%eax)
  804278:	eb 12                	jmp    80428c <alloc_block+0x309>
  80427a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80427d:	48                   	dec    %eax
  80427e:	c1 e0 04             	shl    $0x4,%eax
  804281:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804287:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80428a:	89 02                	mov    %eax,(%edx)
  80428c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80428f:	48                   	dec    %eax
  804290:	c1 e0 04             	shl    $0x4,%eax
  804293:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804299:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80429c:	89 02                	mov    %eax,(%edx)
  80429e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042a1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042ab:	48                   	dec    %eax
  8042ac:	89 c2                	mov    %eax,%edx
  8042ae:	c1 e2 04             	shl    $0x4,%edx
  8042b1:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042b7:	8b 12                	mov    (%edx),%edx
  8042b9:	42                   	inc    %edx
  8042ba:	c1 e0 04             	shl    $0x4,%eax
  8042bd:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042c2:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8042c4:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8042c8:	75 14                	jne    8042de <alloc_block+0x35b>
  8042ca:	83 ec 04             	sub    $0x4,%esp
  8042cd:	68 c8 5c 80 00       	push   $0x805cc8
  8042d2:	6a 6a                	push   $0x6a
  8042d4:	68 eb 5c 80 00       	push   $0x805ceb
  8042d9:	e8 ec dc ff ff       	call   801fca <_panic>
  8042de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042e1:	48                   	dec    %eax
  8042e2:	c1 e0 04             	shl    $0x4,%eax
  8042e5:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8042ea:	8b 10                	mov    (%eax),%edx
  8042ec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042ef:	89 50 02             	mov    %edx,0x2(%eax)
  8042f2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042f5:	8b 40 02             	mov    0x2(%eax),%eax
  8042f8:	85 c0                	test   %eax,%eax
  8042fa:	74 16                	je     804312 <alloc_block+0x38f>
  8042fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042ff:	48                   	dec    %eax
  804300:	c1 e0 04             	shl    $0x4,%eax
  804303:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804308:	8b 00                	mov    (%eax),%eax
  80430a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80430d:	89 50 06             	mov    %edx,0x6(%eax)
  804310:	eb 12                	jmp    804324 <alloc_block+0x3a1>
  804312:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804315:	48                   	dec    %eax
  804316:	c1 e0 04             	shl    $0x4,%eax
  804319:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80431f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804322:	89 02                	mov    %eax,(%edx)
  804324:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804327:	48                   	dec    %eax
  804328:	c1 e0 04             	shl    $0x4,%eax
  80432b:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804331:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804334:	89 02                	mov    %eax,(%edx)
  804336:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804339:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804340:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804343:	48                   	dec    %eax
  804344:	89 c2                	mov    %eax,%edx
  804346:	c1 e2 04             	shl    $0x4,%edx
  804349:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80434f:	8b 12                	mov    (%edx),%edx
  804351:	42                   	inc    %edx
  804352:	c1 e0 04             	shl    $0x4,%eax
  804355:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80435a:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80435c:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80435f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804362:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804365:	0f 87 c5 fd ff ff    	ja     804130 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80436b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80436e:	c1 e0 04             	shl    $0x4,%eax
  804371:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804376:	8b 00                	mov    (%eax),%eax
  804378:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80437b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80437f:	75 14                	jne    804395 <alloc_block+0x412>
  804381:	83 ec 04             	sub    $0x4,%esp
  804384:	68 03 5d 80 00       	push   $0x805d03
  804389:	6a 6e                	push   $0x6e
  80438b:	68 eb 5c 80 00       	push   $0x805ceb
  804390:	e8 35 dc ff ff       	call   801fca <_panic>
  804395:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804398:	8b 40 02             	mov    0x2(%eax),%eax
  80439b:	85 c0                	test   %eax,%eax
  80439d:	74 11                	je     8043b0 <alloc_block+0x42d>
  80439f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043a2:	8b 40 02             	mov    0x2(%eax),%eax
  8043a5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043a8:	8b 52 06             	mov    0x6(%edx),%edx
  8043ab:	89 50 06             	mov    %edx,0x6(%eax)
  8043ae:	eb 14                	jmp    8043c4 <alloc_block+0x441>
  8043b0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043b3:	8b 40 06             	mov    0x6(%eax),%eax
  8043b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043b9:	c1 e2 04             	shl    $0x4,%edx
  8043bc:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8043c2:	89 02                	mov    %eax,(%edx)
  8043c4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043c7:	8b 40 06             	mov    0x6(%eax),%eax
  8043ca:	85 c0                	test   %eax,%eax
  8043cc:	74 11                	je     8043df <alloc_block+0x45c>
  8043ce:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043d1:	8b 40 06             	mov    0x6(%eax),%eax
  8043d4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043d7:	8b 52 02             	mov    0x2(%edx),%edx
  8043da:	89 50 02             	mov    %edx,0x2(%eax)
  8043dd:	eb 14                	jmp    8043f3 <alloc_block+0x470>
  8043df:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043e2:	8b 40 02             	mov    0x2(%eax),%eax
  8043e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043e8:	c1 e2 04             	shl    $0x4,%edx
  8043eb:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8043f1:	89 02                	mov    %eax,(%edx)
  8043f3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043f6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804400:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804407:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80440a:	c1 e0 04             	shl    $0x4,%eax
  80440d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804412:	8b 00                	mov    (%eax),%eax
  804414:	8d 50 ff             	lea    -0x1(%eax),%edx
  804417:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80441a:	c1 e0 04             	shl    $0x4,%eax
  80441d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804422:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804424:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804427:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80442b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80442e:	83 c0 0a             	add    $0xa,%eax
  804431:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804434:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804437:	c9                   	leave  
  804438:	c3                   	ret    

00804439 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804439:	55                   	push   %ebp
  80443a:	89 e5                	mov    %esp,%ebp
  80443c:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80443f:	8b 45 08             	mov    0x8(%ebp),%eax
  804442:	83 e8 0a             	sub    $0xa,%eax
  804445:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804448:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80444b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80444e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804451:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804455:	e9 1a 01 00 00       	jmp    804574 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80445a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80445d:	83 c0 0a             	add    $0xa,%eax
  804460:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804463:	ff 75 ec             	pushl  -0x14(%ebp)
  804466:	e8 e8 fa ff ff       	call   803f53 <get_block_size>
  80446b:	83 c4 04             	add    $0x4,%esp
  80446e:	33 45 f4             	xor    -0xc(%ebp),%eax
  804471:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804474:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804477:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80447a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80447d:	8a 40 01             	mov    0x1(%eax),%al
  804480:	3c 01                	cmp    $0x1,%al
  804482:	0f 85 f9 00 00 00    	jne    804581 <free_block+0x148>
  804488:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80448b:	8a 10                	mov    (%eax),%dl
  80448d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804490:	8a 00                	mov    (%eax),%al
  804492:	38 c2                	cmp    %al,%dl
  804494:	0f 85 e7 00 00 00    	jne    804581 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80449a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80449d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8044a0:	73 06                	jae    8044a8 <free_block+0x6f>
  8044a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8044a8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8044ac:	75 17                	jne    8044c5 <free_block+0x8c>
  8044ae:	83 ec 04             	sub    $0x4,%esp
  8044b1:	68 03 5d 80 00       	push   $0x805d03
  8044b6:	68 83 00 00 00       	push   $0x83
  8044bb:	68 eb 5c 80 00       	push   $0x805ceb
  8044c0:	e8 05 db ff ff       	call   801fca <_panic>
  8044c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044c8:	8b 40 02             	mov    0x2(%eax),%eax
  8044cb:	85 c0                	test   %eax,%eax
  8044cd:	74 11                	je     8044e0 <free_block+0xa7>
  8044cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044d2:	8b 40 02             	mov    0x2(%eax),%eax
  8044d5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8044d8:	8b 52 06             	mov    0x6(%edx),%edx
  8044db:	89 50 06             	mov    %edx,0x6(%eax)
  8044de:	eb 19                	jmp    8044f9 <free_block+0xc0>
  8044e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044e3:	8a 00                	mov    (%eax),%al
  8044e5:	0f b6 d0             	movzbl %al,%edx
  8044e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044eb:	8b 40 06             	mov    0x6(%eax),%eax
  8044ee:	c1 e2 04             	shl    $0x4,%edx
  8044f1:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8044f7:	89 02                	mov    %eax,(%edx)
  8044f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044fc:	8b 40 06             	mov    0x6(%eax),%eax
  8044ff:	85 c0                	test   %eax,%eax
  804501:	74 11                	je     804514 <free_block+0xdb>
  804503:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804506:	8b 40 06             	mov    0x6(%eax),%eax
  804509:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80450c:	8b 52 02             	mov    0x2(%edx),%edx
  80450f:	89 50 02             	mov    %edx,0x2(%eax)
  804512:	eb 19                	jmp    80452d <free_block+0xf4>
  804514:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804517:	8a 00                	mov    (%eax),%al
  804519:	0f b6 d0             	movzbl %al,%edx
  80451c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80451f:	8b 40 02             	mov    0x2(%eax),%eax
  804522:	c1 e2 04             	shl    $0x4,%edx
  804525:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80452b:	89 02                	mov    %eax,(%edx)
  80452d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804530:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804537:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80453a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804541:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804544:	8a 00                	mov    (%eax),%al
  804546:	0f b6 c0             	movzbl %al,%eax
  804549:	89 c2                	mov    %eax,%edx
  80454b:	c1 e2 04             	shl    $0x4,%edx
  80454e:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804554:	8b 12                	mov    (%edx),%edx
  804556:	4a                   	dec    %edx
  804557:	c1 e0 04             	shl    $0x4,%eax
  80455a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80455f:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804561:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804564:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804567:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80456a:	8a 00                	mov    (%eax),%al
  80456c:	8d 50 01             	lea    0x1(%eax),%edx
  80456f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804572:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804574:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804577:	8a 00                	mov    (%eax),%al
  804579:	3c 0b                	cmp    $0xb,%al
  80457b:	0f 86 d9 fe ff ff    	jbe    80445a <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804581:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804584:	8a 00                	mov    (%eax),%al
  804586:	3c 0b                	cmp    $0xb,%al
  804588:	76 1c                	jbe    8045a6 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80458a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80458d:	83 c0 0a             	add    $0xa,%eax
  804590:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804593:	83 ec 0c             	sub    $0xc,%esp
  804596:	ff 75 e0             	pushl  -0x20(%ebp)
  804599:	e8 b9 ed ff ff       	call   803357 <delete_buddy_space>
  80459e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8045a1:	e9 af 00 00 00       	jmp    804655 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8045a6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8045aa:	75 17                	jne    8045c3 <free_block+0x18a>
  8045ac:	83 ec 04             	sub    $0x4,%esp
  8045af:	68 c8 5c 80 00       	push   $0x805cc8
  8045b4:	68 8d 00 00 00       	push   $0x8d
  8045b9:	68 eb 5c 80 00       	push   $0x805ceb
  8045be:	e8 07 da ff ff       	call   801fca <_panic>
  8045c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045c6:	8a 00                	mov    (%eax),%al
  8045c8:	0f b6 c0             	movzbl %al,%eax
  8045cb:	c1 e0 04             	shl    $0x4,%eax
  8045ce:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8045d3:	8b 10                	mov    (%eax),%edx
  8045d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045d8:	89 50 02             	mov    %edx,0x2(%eax)
  8045db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045de:	8b 40 02             	mov    0x2(%eax),%eax
  8045e1:	85 c0                	test   %eax,%eax
  8045e3:	74 1a                	je     8045ff <free_block+0x1c6>
  8045e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045e8:	8a 00                	mov    (%eax),%al
  8045ea:	0f b6 c0             	movzbl %al,%eax
  8045ed:	c1 e0 04             	shl    $0x4,%eax
  8045f0:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8045f5:	8b 00                	mov    (%eax),%eax
  8045f7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8045fa:	89 50 06             	mov    %edx,0x6(%eax)
  8045fd:	eb 16                	jmp    804615 <free_block+0x1dc>
  8045ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804602:	8a 00                	mov    (%eax),%al
  804604:	0f b6 c0             	movzbl %al,%eax
  804607:	c1 e0 04             	shl    $0x4,%eax
  80460a:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804610:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804613:	89 02                	mov    %eax,(%edx)
  804615:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804618:	8a 00                	mov    (%eax),%al
  80461a:	0f b6 c0             	movzbl %al,%eax
  80461d:	c1 e0 04             	shl    $0x4,%eax
  804620:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804626:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804629:	89 02                	mov    %eax,(%edx)
  80462b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80462e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804638:	8a 00                	mov    (%eax),%al
  80463a:	0f b6 c0             	movzbl %al,%eax
  80463d:	89 c2                	mov    %eax,%edx
  80463f:	c1 e2 04             	shl    $0x4,%edx
  804642:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804648:	8b 12                	mov    (%edx),%edx
  80464a:	42                   	inc    %edx
  80464b:	c1 e0 04             	shl    $0x4,%eax
  80464e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804653:	89 10                	mov    %edx,(%eax)
}
  804655:	90                   	nop
  804656:	c9                   	leave  
  804657:	c3                   	ret    

00804658 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804658:	55                   	push   %ebp
  804659:	89 e5                	mov    %esp,%ebp
  80465b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80465e:	83 ec 04             	sub    $0x4,%esp
  804661:	68 24 5d 80 00       	push   $0x805d24
  804666:	68 9c 00 00 00       	push   $0x9c
  80466b:	68 eb 5c 80 00       	push   $0x805ceb
  804670:	e8 55 d9 ff ff       	call   801fca <_panic>
  804675:	66 90                	xchg   %ax,%ax
  804677:	90                   	nop

00804678 <__udivdi3>:
  804678:	55                   	push   %ebp
  804679:	57                   	push   %edi
  80467a:	56                   	push   %esi
  80467b:	53                   	push   %ebx
  80467c:	83 ec 1c             	sub    $0x1c,%esp
  80467f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804683:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804687:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80468b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80468f:	89 ca                	mov    %ecx,%edx
  804691:	89 f8                	mov    %edi,%eax
  804693:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804697:	85 f6                	test   %esi,%esi
  804699:	75 2d                	jne    8046c8 <__udivdi3+0x50>
  80469b:	39 cf                	cmp    %ecx,%edi
  80469d:	77 65                	ja     804704 <__udivdi3+0x8c>
  80469f:	89 fd                	mov    %edi,%ebp
  8046a1:	85 ff                	test   %edi,%edi
  8046a3:	75 0b                	jne    8046b0 <__udivdi3+0x38>
  8046a5:	b8 01 00 00 00       	mov    $0x1,%eax
  8046aa:	31 d2                	xor    %edx,%edx
  8046ac:	f7 f7                	div    %edi
  8046ae:	89 c5                	mov    %eax,%ebp
  8046b0:	31 d2                	xor    %edx,%edx
  8046b2:	89 c8                	mov    %ecx,%eax
  8046b4:	f7 f5                	div    %ebp
  8046b6:	89 c1                	mov    %eax,%ecx
  8046b8:	89 d8                	mov    %ebx,%eax
  8046ba:	f7 f5                	div    %ebp
  8046bc:	89 cf                	mov    %ecx,%edi
  8046be:	89 fa                	mov    %edi,%edx
  8046c0:	83 c4 1c             	add    $0x1c,%esp
  8046c3:	5b                   	pop    %ebx
  8046c4:	5e                   	pop    %esi
  8046c5:	5f                   	pop    %edi
  8046c6:	5d                   	pop    %ebp
  8046c7:	c3                   	ret    
  8046c8:	39 ce                	cmp    %ecx,%esi
  8046ca:	77 28                	ja     8046f4 <__udivdi3+0x7c>
  8046cc:	0f bd fe             	bsr    %esi,%edi
  8046cf:	83 f7 1f             	xor    $0x1f,%edi
  8046d2:	75 40                	jne    804714 <__udivdi3+0x9c>
  8046d4:	39 ce                	cmp    %ecx,%esi
  8046d6:	72 0a                	jb     8046e2 <__udivdi3+0x6a>
  8046d8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8046dc:	0f 87 9e 00 00 00    	ja     804780 <__udivdi3+0x108>
  8046e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8046e7:	89 fa                	mov    %edi,%edx
  8046e9:	83 c4 1c             	add    $0x1c,%esp
  8046ec:	5b                   	pop    %ebx
  8046ed:	5e                   	pop    %esi
  8046ee:	5f                   	pop    %edi
  8046ef:	5d                   	pop    %ebp
  8046f0:	c3                   	ret    
  8046f1:	8d 76 00             	lea    0x0(%esi),%esi
  8046f4:	31 ff                	xor    %edi,%edi
  8046f6:	31 c0                	xor    %eax,%eax
  8046f8:	89 fa                	mov    %edi,%edx
  8046fa:	83 c4 1c             	add    $0x1c,%esp
  8046fd:	5b                   	pop    %ebx
  8046fe:	5e                   	pop    %esi
  8046ff:	5f                   	pop    %edi
  804700:	5d                   	pop    %ebp
  804701:	c3                   	ret    
  804702:	66 90                	xchg   %ax,%ax
  804704:	89 d8                	mov    %ebx,%eax
  804706:	f7 f7                	div    %edi
  804708:	31 ff                	xor    %edi,%edi
  80470a:	89 fa                	mov    %edi,%edx
  80470c:	83 c4 1c             	add    $0x1c,%esp
  80470f:	5b                   	pop    %ebx
  804710:	5e                   	pop    %esi
  804711:	5f                   	pop    %edi
  804712:	5d                   	pop    %ebp
  804713:	c3                   	ret    
  804714:	bd 20 00 00 00       	mov    $0x20,%ebp
  804719:	89 eb                	mov    %ebp,%ebx
  80471b:	29 fb                	sub    %edi,%ebx
  80471d:	89 f9                	mov    %edi,%ecx
  80471f:	d3 e6                	shl    %cl,%esi
  804721:	89 c5                	mov    %eax,%ebp
  804723:	88 d9                	mov    %bl,%cl
  804725:	d3 ed                	shr    %cl,%ebp
  804727:	89 e9                	mov    %ebp,%ecx
  804729:	09 f1                	or     %esi,%ecx
  80472b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80472f:	89 f9                	mov    %edi,%ecx
  804731:	d3 e0                	shl    %cl,%eax
  804733:	89 c5                	mov    %eax,%ebp
  804735:	89 d6                	mov    %edx,%esi
  804737:	88 d9                	mov    %bl,%cl
  804739:	d3 ee                	shr    %cl,%esi
  80473b:	89 f9                	mov    %edi,%ecx
  80473d:	d3 e2                	shl    %cl,%edx
  80473f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804743:	88 d9                	mov    %bl,%cl
  804745:	d3 e8                	shr    %cl,%eax
  804747:	09 c2                	or     %eax,%edx
  804749:	89 d0                	mov    %edx,%eax
  80474b:	89 f2                	mov    %esi,%edx
  80474d:	f7 74 24 0c          	divl   0xc(%esp)
  804751:	89 d6                	mov    %edx,%esi
  804753:	89 c3                	mov    %eax,%ebx
  804755:	f7 e5                	mul    %ebp
  804757:	39 d6                	cmp    %edx,%esi
  804759:	72 19                	jb     804774 <__udivdi3+0xfc>
  80475b:	74 0b                	je     804768 <__udivdi3+0xf0>
  80475d:	89 d8                	mov    %ebx,%eax
  80475f:	31 ff                	xor    %edi,%edi
  804761:	e9 58 ff ff ff       	jmp    8046be <__udivdi3+0x46>
  804766:	66 90                	xchg   %ax,%ax
  804768:	8b 54 24 08          	mov    0x8(%esp),%edx
  80476c:	89 f9                	mov    %edi,%ecx
  80476e:	d3 e2                	shl    %cl,%edx
  804770:	39 c2                	cmp    %eax,%edx
  804772:	73 e9                	jae    80475d <__udivdi3+0xe5>
  804774:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804777:	31 ff                	xor    %edi,%edi
  804779:	e9 40 ff ff ff       	jmp    8046be <__udivdi3+0x46>
  80477e:	66 90                	xchg   %ax,%ax
  804780:	31 c0                	xor    %eax,%eax
  804782:	e9 37 ff ff ff       	jmp    8046be <__udivdi3+0x46>
  804787:	90                   	nop

00804788 <__umoddi3>:
  804788:	55                   	push   %ebp
  804789:	57                   	push   %edi
  80478a:	56                   	push   %esi
  80478b:	53                   	push   %ebx
  80478c:	83 ec 1c             	sub    $0x1c,%esp
  80478f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804793:	8b 74 24 34          	mov    0x34(%esp),%esi
  804797:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80479b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80479f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8047a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8047a7:	89 f3                	mov    %esi,%ebx
  8047a9:	89 fa                	mov    %edi,%edx
  8047ab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8047af:	89 34 24             	mov    %esi,(%esp)
  8047b2:	85 c0                	test   %eax,%eax
  8047b4:	75 1a                	jne    8047d0 <__umoddi3+0x48>
  8047b6:	39 f7                	cmp    %esi,%edi
  8047b8:	0f 86 a2 00 00 00    	jbe    804860 <__umoddi3+0xd8>
  8047be:	89 c8                	mov    %ecx,%eax
  8047c0:	89 f2                	mov    %esi,%edx
  8047c2:	f7 f7                	div    %edi
  8047c4:	89 d0                	mov    %edx,%eax
  8047c6:	31 d2                	xor    %edx,%edx
  8047c8:	83 c4 1c             	add    $0x1c,%esp
  8047cb:	5b                   	pop    %ebx
  8047cc:	5e                   	pop    %esi
  8047cd:	5f                   	pop    %edi
  8047ce:	5d                   	pop    %ebp
  8047cf:	c3                   	ret    
  8047d0:	39 f0                	cmp    %esi,%eax
  8047d2:	0f 87 ac 00 00 00    	ja     804884 <__umoddi3+0xfc>
  8047d8:	0f bd e8             	bsr    %eax,%ebp
  8047db:	83 f5 1f             	xor    $0x1f,%ebp
  8047de:	0f 84 ac 00 00 00    	je     804890 <__umoddi3+0x108>
  8047e4:	bf 20 00 00 00       	mov    $0x20,%edi
  8047e9:	29 ef                	sub    %ebp,%edi
  8047eb:	89 fe                	mov    %edi,%esi
  8047ed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8047f1:	89 e9                	mov    %ebp,%ecx
  8047f3:	d3 e0                	shl    %cl,%eax
  8047f5:	89 d7                	mov    %edx,%edi
  8047f7:	89 f1                	mov    %esi,%ecx
  8047f9:	d3 ef                	shr    %cl,%edi
  8047fb:	09 c7                	or     %eax,%edi
  8047fd:	89 e9                	mov    %ebp,%ecx
  8047ff:	d3 e2                	shl    %cl,%edx
  804801:	89 14 24             	mov    %edx,(%esp)
  804804:	89 d8                	mov    %ebx,%eax
  804806:	d3 e0                	shl    %cl,%eax
  804808:	89 c2                	mov    %eax,%edx
  80480a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80480e:	d3 e0                	shl    %cl,%eax
  804810:	89 44 24 04          	mov    %eax,0x4(%esp)
  804814:	8b 44 24 08          	mov    0x8(%esp),%eax
  804818:	89 f1                	mov    %esi,%ecx
  80481a:	d3 e8                	shr    %cl,%eax
  80481c:	09 d0                	or     %edx,%eax
  80481e:	d3 eb                	shr    %cl,%ebx
  804820:	89 da                	mov    %ebx,%edx
  804822:	f7 f7                	div    %edi
  804824:	89 d3                	mov    %edx,%ebx
  804826:	f7 24 24             	mull   (%esp)
  804829:	89 c6                	mov    %eax,%esi
  80482b:	89 d1                	mov    %edx,%ecx
  80482d:	39 d3                	cmp    %edx,%ebx
  80482f:	0f 82 87 00 00 00    	jb     8048bc <__umoddi3+0x134>
  804835:	0f 84 91 00 00 00    	je     8048cc <__umoddi3+0x144>
  80483b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80483f:	29 f2                	sub    %esi,%edx
  804841:	19 cb                	sbb    %ecx,%ebx
  804843:	89 d8                	mov    %ebx,%eax
  804845:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804849:	d3 e0                	shl    %cl,%eax
  80484b:	89 e9                	mov    %ebp,%ecx
  80484d:	d3 ea                	shr    %cl,%edx
  80484f:	09 d0                	or     %edx,%eax
  804851:	89 e9                	mov    %ebp,%ecx
  804853:	d3 eb                	shr    %cl,%ebx
  804855:	89 da                	mov    %ebx,%edx
  804857:	83 c4 1c             	add    $0x1c,%esp
  80485a:	5b                   	pop    %ebx
  80485b:	5e                   	pop    %esi
  80485c:	5f                   	pop    %edi
  80485d:	5d                   	pop    %ebp
  80485e:	c3                   	ret    
  80485f:	90                   	nop
  804860:	89 fd                	mov    %edi,%ebp
  804862:	85 ff                	test   %edi,%edi
  804864:	75 0b                	jne    804871 <__umoddi3+0xe9>
  804866:	b8 01 00 00 00       	mov    $0x1,%eax
  80486b:	31 d2                	xor    %edx,%edx
  80486d:	f7 f7                	div    %edi
  80486f:	89 c5                	mov    %eax,%ebp
  804871:	89 f0                	mov    %esi,%eax
  804873:	31 d2                	xor    %edx,%edx
  804875:	f7 f5                	div    %ebp
  804877:	89 c8                	mov    %ecx,%eax
  804879:	f7 f5                	div    %ebp
  80487b:	89 d0                	mov    %edx,%eax
  80487d:	e9 44 ff ff ff       	jmp    8047c6 <__umoddi3+0x3e>
  804882:	66 90                	xchg   %ax,%ax
  804884:	89 c8                	mov    %ecx,%eax
  804886:	89 f2                	mov    %esi,%edx
  804888:	83 c4 1c             	add    $0x1c,%esp
  80488b:	5b                   	pop    %ebx
  80488c:	5e                   	pop    %esi
  80488d:	5f                   	pop    %edi
  80488e:	5d                   	pop    %ebp
  80488f:	c3                   	ret    
  804890:	3b 04 24             	cmp    (%esp),%eax
  804893:	72 06                	jb     80489b <__umoddi3+0x113>
  804895:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804899:	77 0f                	ja     8048aa <__umoddi3+0x122>
  80489b:	89 f2                	mov    %esi,%edx
  80489d:	29 f9                	sub    %edi,%ecx
  80489f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8048a3:	89 14 24             	mov    %edx,(%esp)
  8048a6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8048aa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8048ae:	8b 14 24             	mov    (%esp),%edx
  8048b1:	83 c4 1c             	add    $0x1c,%esp
  8048b4:	5b                   	pop    %ebx
  8048b5:	5e                   	pop    %esi
  8048b6:	5f                   	pop    %edi
  8048b7:	5d                   	pop    %ebp
  8048b8:	c3                   	ret    
  8048b9:	8d 76 00             	lea    0x0(%esi),%esi
  8048bc:	2b 04 24             	sub    (%esp),%eax
  8048bf:	19 fa                	sbb    %edi,%edx
  8048c1:	89 d1                	mov    %edx,%ecx
  8048c3:	89 c6                	mov    %eax,%esi
  8048c5:	e9 71 ff ff ff       	jmp    80483b <__umoddi3+0xb3>
  8048ca:	66 90                	xchg   %ax,%ax
  8048cc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8048d0:	72 ea                	jb     8048bc <__umoddi3+0x134>
  8048d2:	89 d9                	mov    %ebx,%ecx
  8048d4:	e9 62 ff ff ff       	jmp    80483b <__umoddi3+0xb3>
