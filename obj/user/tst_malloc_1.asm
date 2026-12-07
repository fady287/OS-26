
obj/user/tst_malloc_1:     file format elf32-i386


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
  800031:	e8 1c 19 00 00       	call   801952 <libmain>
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
  800067:	e8 bf 36 00 00       	call   80372b <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 02 37 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 d9 2e 00 00       	call   802fa0 <malloc>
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
  8000df:	e8 47 36 00 00       	call   80372b <sys_calculate_free_frames>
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
  800125:	68 40 49 80 00       	push   $0x804940
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 99 1d 00 00       	call   801eca <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 3d 36 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 bc 49 80 00       	push   $0x8049bc
  800150:	6a 0c                	push   $0xc
  800152:	e8 73 1d 00 00       	call   801eca <cprintf_colored>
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
  800174:	e8 b2 35 00 00       	call   80372b <sys_calculate_free_frames>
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
  8001b9:	e8 6d 35 00 00       	call   80372b <sys_calculate_free_frames>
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
  8001f8:	68 34 4a 80 00       	push   $0x804a34
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c6 1c 00 00       	call   801eca <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 6a 35 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 c0 4a 80 00       	push   $0x804ac0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 99 1c 00 00       	call   801eca <cprintf_colored>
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
  800270:	e8 41 38 00 00       	call   803ab6 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 38 4b 80 00       	push   $0x804b38
  80028f:	6a 0c                	push   $0xc
  800291:	e8 34 1c 00 00       	call   801eca <cprintf_colored>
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
  8002ae:	e8 78 34 00 00       	call   80372b <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 bb 34 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 19 2f 00 00       	call   8031ea <free>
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
  8002fc:	e8 75 34 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 70 4b 80 00       	push   $0x804b70
  800318:	6a 0c                	push   $0xc
  80031a:	e8 ab 1b 00 00       	call   801eca <cprintf_colored>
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
  8003b4:	68 bc 4b 80 00       	push   $0x804bbc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 0a 1b 00 00       	call   801eca <cprintf_colored>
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
  8003d8:	e8 d9 36 00 00       	call   803ab6 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 f8 4b 80 00       	push   $0x804bf8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 cc 1a 00 00       	call   801eca <cprintf_colored>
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
  800414:	68 30 4c 80 00       	push   $0x804c30
  800419:	6a 03                	push   $0x3
  80041b:	e8 aa 1a 00 00       	call   801eca <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 73 2b 00 00       	call   802fa0 <malloc>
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
  800479:	68 7c 4c 80 00       	push   $0x804c7c
  80047e:	6a 03                	push   $0x3
  800480:	e8 45 1a 00 00       	call   801eca <cprintf_colored>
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
  800542:	68 ac 4c 80 00       	push   $0x804cac
  800547:	6a 0c                	push   $0xc
  800549:	e8 7c 19 00 00       	call   801eca <cprintf_colored>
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
  80061c:	68 ac 4c 80 00       	push   $0x804cac
  800621:	6a 0c                	push   $0xc
  800623:	e8 a2 18 00 00       	call   801eca <cprintf_colored>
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
  8006f6:	68 ac 4c 80 00       	push   $0x804cac
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 c8 17 00 00       	call   801eca <cprintf_colored>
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
  8007d0:	68 ac 4c 80 00       	push   $0x804cac
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 ee 16 00 00       	call   801eca <cprintf_colored>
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
  8008aa:	68 ac 4c 80 00       	push   $0x804cac
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 14 16 00 00       	call   801eca <cprintf_colored>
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
  800984:	68 ac 4c 80 00       	push   $0x804cac
  800989:	6a 0c                	push   $0xc
  80098b:	e8 3a 15 00 00       	call   801eca <cprintf_colored>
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
  800a82:	68 ac 4c 80 00       	push   $0x804cac
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 3c 14 00 00       	call   801eca <cprintf_colored>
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
  800b80:	68 ac 4c 80 00       	push   $0x804cac
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 3e 13 00 00       	call   801eca <cprintf_colored>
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
  800c7e:	68 ac 4c 80 00       	push   $0x804cac
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 40 12 00 00       	call   801eca <cprintf_colored>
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
  800d7c:	68 ac 4c 80 00       	push   $0x804cac
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 42 11 00 00       	call   801eca <cprintf_colored>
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
  800e69:	68 ac 4c 80 00       	push   $0x804cac
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 55 10 00 00       	call   801eca <cprintf_colored>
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
  800f56:	68 ac 4c 80 00       	push   $0x804cac
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 68 0f 00 00       	call   801eca <cprintf_colored>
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
  801043:	68 ac 4c 80 00       	push   $0x804cac
  801048:	6a 0c                	push   $0xc
  80104a:	e8 7b 0e 00 00       	call   801eca <cprintf_colored>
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
  801066:	68 fe 4c 80 00       	push   $0x804cfe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 58 0e 00 00       	call   801eca <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 a0 26 00 00       	call   80372b <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 e0 26 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 da 1e 00 00       	call   802fa0 <malloc>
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
  8010f0:	68 1c 4d 80 00       	push   $0x804d1c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 ce 0d 00 00       	call   801eca <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 72 26 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 58 4d 80 00       	push   $0x804d58
  801121:	6a 0c                	push   $0xc
  801123:	e8 a2 0d 00 00       	call   801eca <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 fb 25 00 00       	call   80372b <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 c8 4d 80 00       	push   $0x804dc8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 76 0d 00 00       	call   801eca <cprintf_colored>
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
  80117e:	e8 1d 1e 00 00       	call   802fa0 <malloc>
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
  801225:	68 10 4e 80 00       	push   $0x804e10
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 99 0c 00 00       	call   801eca <cprintf_colored>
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
  801256:	e8 5b 28 00 00       	call   803ab6 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 70 4e 80 00       	push   $0x804e70
  801275:	6a 0c                	push   $0xc
  801277:	e8 4e 0c 00 00       	call   801eca <cprintf_colored>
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
  801297:	e8 c8 14 00 00       	call   802764 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 6f 24 00 00       	call   80372b <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 b2 24 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 b4 4e 80 00       	push   $0x804eb4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 d8 0b 00 00       	call   801eca <cprintf_colored>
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
  801339:	68 ec 4e 80 00       	push   $0x804eec
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 0b 4f 80 00       	push   $0x804f0b
  801348:	e8 82 08 00 00       	call   801bcf <_panic>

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
  801391:	68 28 4f 80 00       	push   $0x804f28
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 0b 4f 80 00       	push   $0x804f0b
  8013a0:	e8 2a 08 00 00       	call   801bcf <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 48 4f 80 00       	push   $0x804f48
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 16 0b 00 00       	call   801eca <cprintf_colored>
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
  8013e3:	68 a0 4f 80 00       	push   $0x804fa0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 db 0a 00 00       	call   801eca <cprintf_colored>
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
  801420:	68 ec 4f 80 00       	push   $0x804fec
  801425:	6a 03                	push   $0x3
  801427:	e8 9e 0a 00 00       	call   801eca <cprintf_colored>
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
  80149f:	68 2c 50 80 00       	push   $0x80502c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 1f 0a 00 00       	call   801eca <cprintf_colored>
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
  80155a:	68 84 50 80 00       	push   $0x805084
  80155f:	6a 03                	push   $0x3
  801561:	e8 64 09 00 00       	call   801eca <cprintf_colored>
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
  8015fe:	68 ab 50 80 00       	push   $0x8050ab
  801603:	6a 0c                	push   $0xc
  801605:	e8 c0 08 00 00       	call   801eca <cprintf_colored>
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
  80162b:	68 c0 50 80 00       	push   $0x8050c0
  801630:	6a 03                	push   $0x3
  801632:	e8 93 08 00 00       	call   801eca <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 29 21 00 00       	call   803776 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ec 50 80 00       	push   $0x8050ec
  801667:	6a 0c                	push   $0xc
  801669:	e8 5c 08 00 00       	call   801eca <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 b2 20 00 00       	call   80372b <sys_calculate_free_frames>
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
  8016cd:	68 58 51 80 00       	push   $0x805158
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 f1 07 00 00       	call   801eca <cprintf_colored>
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
  8016f2:	81 ec d4 00 00 00    	sub    $0xd4,%esp
	printStats = 0;
  8016f8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016ff:	00 00 00 

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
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
  80171f:	68 b0 51 80 00       	push   $0x8051b0
  801724:	6a 1a                	push   $0x1a
  801726:	68 dd 51 80 00       	push   $0x8051dd
  80172b:	e8 9f 04 00 00       	call   801bcf <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/
	int eval = 0;
  801730:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool correct ;

	correct = 1;
  801737:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	//Create some areas in PAGE allocators
	cprintf_colored(TEXT_cyan,"%~\n1 Create some allocations\n");
  80173e:	83 ec 08             	sub    $0x8,%esp
  801741:	68 f1 51 80 00       	push   $0x8051f1
  801746:	6a 03                	push   $0x3
  801748:	e8 7d 07 00 00       	call   801eca <cprintf_colored>
  80174d:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801750:	e8 b1 ec ff ff       	call   800406 <initial_page_allocations>
  801755:	89 45 f4             	mov    %eax,-0xc(%ebp)
		eval = ROUNDUP(eval * 70 / 100, 5); //rescale
  801758:	c7 45 e0 05 00 00 00 	movl   $0x5,-0x20(%ebp)
  80175f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801762:	89 d0                	mov    %edx,%eax
  801764:	c1 e0 02             	shl    $0x2,%eax
  801767:	01 d0                	add    %edx,%eax
  801769:	01 c0                	add    %eax,%eax
  80176b:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  801772:	89 d1                	mov    %edx,%ecx
  801774:	29 c1                	sub    %eax,%ecx
  801776:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
  80177b:	f7 e9                	imul   %ecx
  80177d:	c1 fa 05             	sar    $0x5,%edx
  801780:	89 c8                	mov    %ecx,%eax
  801782:	c1 f8 1f             	sar    $0x1f,%eax
  801785:	29 c2                	sub    %eax,%edx
  801787:	89 d0                	mov    %edx,%eax
  801789:	89 c2                	mov    %eax,%edx
  80178b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80178e:	01 d0                	add    %edx,%eax
  801790:	48                   	dec    %eax
  801791:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801794:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801797:	ba 00 00 00 00       	mov    $0x0,%edx
  80179c:	f7 75 e0             	divl   -0x20(%ebp)
  80179f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a2:	29 d0                	sub    %edx,%eax
  8017a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}

	//2. Check BREAK
	correct = 1;
  8017a7:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n2. Check Page Allocator BREAK [10%]\n");
  8017ae:	83 ec 08             	sub    $0x8,%esp
  8017b1:	68 10 52 80 00       	push   $0x805210
  8017b6:	6a 03                	push   $0x3
  8017b8:	e8 0d 07 00 00       	call   801eca <cprintf_colored>
  8017bd:	83 c4 10             	add    $0x10,%esp
	{
		uint32 allocSizes = PAGE_SIZE; /*since 1 page is preallocated for initial Buddy*/
  8017c0:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
		for (int i = 0; i < allocIndex; ++i)
  8017c7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017ce:	eb 30                	jmp    801800 <_main+0x112>
		{
			allocSizes += ROUNDUP(requestedSizes[i], PAGE_SIZE);
  8017d0:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8017d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017da:	8b 14 85 60 61 80 00 	mov    0x806160(,%eax,4),%edx
  8017e1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017e4:	01 d0                	add    %edx,%eax
  8017e6:	48                   	dec    %eax
  8017e7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8017ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8017f2:	f7 75 d8             	divl   -0x28(%ebp)
  8017f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017f8:	29 d0                	sub    %edx,%eax
  8017fa:	01 45 ec             	add    %eax,-0x14(%ebp)
	//2. Check BREAK
	correct = 1;
	cprintf_colored(TEXT_cyan,"%~\n2. Check Page Allocator BREAK [10%]\n");
	{
		uint32 allocSizes = PAGE_SIZE; /*since 1 page is preallocated for initial Buddy*/
		for (int i = 0; i < allocIndex; ++i)
  8017fd:	ff 45 e8             	incl   -0x18(%ebp)
  801800:	a1 50 62 94 00       	mov    0x946250,%eax
  801805:	39 45 e8             	cmp    %eax,-0x18(%ebp)
  801808:	7c c6                	jl     8017d0 <_main+0xe2>
		{
			allocSizes += ROUNDUP(requestedSizes[i], PAGE_SIZE);
		}
		uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + allocSizes;
  80180a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80180d:	05 00 00 00 80       	add    $0x80000000,%eax
  801812:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if(uheapPageAllocBreak != expectedVA) {correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedVA, uheapPageAllocBreak);}
  801815:	a1 54 62 94 00       	mov    0x946254,%eax
  80181a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80181d:	74 1f                	je     80183e <_main+0x150>
  80181f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801826:	a1 54 62 94 00       	mov    0x946254,%eax
  80182b:	50                   	push   %eax
  80182c:	ff 75 d0             	pushl  -0x30(%ebp)
  80182f:	68 38 52 80 00       	push   $0x805238
  801834:	6a 0c                	push   $0xc
  801836:	e8 8f 06 00 00       	call   801eca <cprintf_colored>
  80183b:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 10;
  80183e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801842:	74 04                	je     801848 <_main+0x15a>
  801844:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	correct = 1;
  801848:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
  80184f:	8d 95 2c ff ff ff    	lea    -0xd4(%ebp),%edx
  801855:	b9 28 00 00 00       	mov    $0x28,%ecx
  80185a:	b8 00 00 00 00       	mov    $0x0,%eax
  80185f:	89 d7                	mov    %edx,%edi
  801861:	f3 ab                	rep stos %eax,%es:(%edi)
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	68 70 52 80 00       	push   $0x805270
  80186b:	6a 03                	push   $0x3
  80186d:	e8 58 06 00 00       	call   801eca <cprintf_colored>
  801872:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 0; i < allocIndex; ++i)
  801875:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80187c:	e9 97 00 00 00       	jmp    801918 <_main+0x22a>
		{
			char* ptr = (char*)ptr_allocations[i];
  801881:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801884:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80188b:	89 45 cc             	mov    %eax,-0x34(%ebp)
			sums[i] += ptr[0] ;
  80188e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801891:	8b 94 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%edx
  801898:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80189b:	8a 00                	mov    (%eax),%al
  80189d:	0f be c0             	movsbl %al,%eax
  8018a0:	01 c2                	add    %eax,%edx
  8018a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018a5:	89 94 85 2c ff ff ff 	mov    %edx,-0xd4(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  8018ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018af:	8b 94 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%edx
  8018b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018b9:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
  8018c0:	89 c1                	mov    %eax,%ecx
  8018c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018c5:	01 c8                	add    %ecx,%eax
  8018c7:	8a 00                	mov    (%eax),%al
  8018c9:	0f be c0             	movsbl %al,%eax
  8018cc:	01 c2                	add    %eax,%edx
  8018ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018d1:	89 94 85 2c ff ff ff 	mov    %edx,-0xd4(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  8018d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018db:	8b 84 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%eax
  8018e2:	3d fe 00 00 00       	cmp    $0xfe,%eax
  8018e7:	74 2c                	je     801915 <_main+0x227>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in allocation#%d. Expected = %d, Actual = %d\n", i, maxByte + maxByte, sums[i]); }
  8018e9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018f3:	8b 84 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%eax
  8018fa:	83 ec 0c             	sub    $0xc,%esp
  8018fd:	50                   	push   %eax
  8018fe:	68 fe 00 00 00       	push   $0xfe
  801903:	ff 75 e4             	pushl  -0x1c(%ebp)
  801906:	68 8c 52 80 00       	push   $0x80528c
  80190b:	6a 0c                	push   $0xc
  80190d:	e8 b8 05 00 00       	call   801eca <cprintf_colored>
  801912:	83 c4 20             	add    $0x20,%esp

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
	{
		for (int i = 0; i < allocIndex; ++i)
  801915:	ff 45 e4             	incl   -0x1c(%ebp)
  801918:	a1 50 62 94 00       	mov    0x946250,%eax
  80191d:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801920:	0f 8c 5b ff ff ff    	jl     801881 <_main+0x193>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in allocation#%d. Expected = %d, Actual = %d\n", i, maxByte + maxByte, sums[i]); }
		}
	}
	if (correct) eval += 20;
  801926:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80192a:	74 04                	je     801930 <_main+0x242>
  80192c:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	correct = 1;
  801930:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest malloc (1) [PAGE ALLOCATOR] completed. Eval = %d\n", eval);
  801937:	83 ec 04             	sub    $0x4,%esp
  80193a:	ff 75 f4             	pushl  -0xc(%ebp)
  80193d:	68 cc 52 80 00       	push   $0x8052cc
  801942:	6a 0a                	push   $0xa
  801944:	e8 81 05 00 00       	call   801eca <cprintf_colored>
  801949:	83 c4 10             	add    $0x10,%esp

	return;
  80194c:	90                   	nop
}
  80194d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801950:	c9                   	leave  
  801951:	c3                   	ret    

00801952 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801952:	55                   	push   %ebp
  801953:	89 e5                	mov    %esp,%ebp
  801955:	57                   	push   %edi
  801956:	56                   	push   %esi
  801957:	53                   	push   %ebx
  801958:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80195e:	e8 90 1f 00 00       	call   8038f3 <sys_getenvindex>
  801963:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801966:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801969:	89 d0                	mov    %edx,%eax
  80196b:	c1 e0 03             	shl    $0x3,%eax
  80196e:	01 d0                	add    %edx,%eax
  801970:	c1 e0 07             	shl    $0x7,%eax
  801973:	01 d0                	add    %edx,%eax
  801975:	c1 e0 02             	shl    $0x2,%eax
  801978:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80197d:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801982:	a1 38 62 94 00       	mov    0x946238,%eax
  801987:	8a 40 18             	mov    0x18(%eax),%al
  80198a:	84 c0                	test   %al,%al
  80198c:	74 0d                	je     80199b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80198e:	a1 38 62 94 00       	mov    0x946238,%eax
  801993:	83 c0 18             	add    $0x18,%eax
  801996:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80199b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80199f:	7e 0a                	jle    8019ab <libmain+0x59>
		binaryname = argv[0];
  8019a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a4:	8b 00                	mov    (%eax),%eax
  8019a6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8019ab:	83 ec 08             	sub    $0x8,%esp
  8019ae:	ff 75 0c             	pushl  0xc(%ebp)
  8019b1:	ff 75 08             	pushl  0x8(%ebp)
  8019b4:	e8 35 fd ff ff       	call   8016ee <_main>
  8019b9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8019bc:	a1 00 60 80 00       	mov    0x806000,%eax
  8019c1:	85 c0                	test   %eax,%eax
  8019c3:	0f 84 d4 01 00 00    	je     801b9d <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8019c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8019cf:	bb 83 54 80 00       	mov    $0x805483,%ebx
  8019d4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8019d9:	89 c7                	mov    %eax,%edi
  8019db:	89 de                	mov    %ebx,%esi
  8019dd:	89 d1                	mov    %edx,%ecx
  8019df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8019e1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8019e7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8019ec:	b0 00                	mov    $0x0,%al
  8019ee:	89 d7                	mov    %edx,%edi
  8019f0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8019f2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8019f9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8019fc:	83 ec 08             	sub    $0x8,%esp
  8019ff:	50                   	push   %eax
  801a00:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801a06:	50                   	push   %eax
  801a07:	e8 e7 20 00 00       	call   803af3 <sys_utilities>
  801a0c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801a0f:	e8 67 1c 00 00       	call   80367b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801a14:	83 ec 0c             	sub    $0xc,%esp
  801a17:	68 20 53 80 00       	push   $0x805320
  801a1c:	e8 7c 04 00 00       	call   801e9d <cprintf>
  801a21:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801a24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a27:	85 c0                	test   %eax,%eax
  801a29:	74 58                	je     801a83 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801a2b:	e8 e1 20 00 00       	call   803b11 <sys_get_optimal_num_faults>
  801a30:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801a33:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a39:	bb e7 54 80 00       	mov    $0x8054e7,%ebx
  801a3e:	ba 11 00 00 00       	mov    $0x11,%edx
  801a43:	89 c7                	mov    %eax,%edi
  801a45:	89 de                	mov    %ebx,%esi
  801a47:	89 d1                	mov    %edx,%ecx
  801a49:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801a4b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801a4e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801a53:	b0 00                	mov    $0x0,%al
  801a55:	89 d7                	mov    %edx,%edi
  801a57:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801a59:	83 ec 08             	sub    $0x8,%esp
  801a5c:	ff 75 dc             	pushl  -0x24(%ebp)
  801a5f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a65:	50                   	push   %eax
  801a66:	e8 88 20 00 00       	call   803af3 <sys_utilities>
  801a6b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801a6e:	83 ec 08             	sub    $0x8,%esp
  801a71:	ff 75 dc             	pushl  -0x24(%ebp)
  801a74:	68 48 53 80 00       	push   $0x805348
  801a79:	e8 1f 04 00 00       	call   801e9d <cprintf>
  801a7e:	83 c4 10             	add    $0x10,%esp
  801a81:	eb 59                	jmp    801adc <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801a83:	a1 38 62 94 00       	mov    0x946238,%eax
  801a88:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801a8e:	a1 38 62 94 00       	mov    0x946238,%eax
  801a93:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801a99:	83 ec 04             	sub    $0x4,%esp
  801a9c:	52                   	push   %edx
  801a9d:	50                   	push   %eax
  801a9e:	68 6c 53 80 00       	push   $0x80536c
  801aa3:	e8 f5 03 00 00       	call   801e9d <cprintf>
  801aa8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801aab:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801ab6:	a1 38 62 94 00       	mov    0x946238,%eax
  801abb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801ac1:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801acc:	51                   	push   %ecx
  801acd:	52                   	push   %edx
  801ace:	50                   	push   %eax
  801acf:	68 98 53 80 00       	push   $0x805398
  801ad4:	e8 c4 03 00 00       	call   801e9d <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801adc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801ae7:	83 ec 08             	sub    $0x8,%esp
  801aea:	50                   	push   %eax
  801aeb:	68 f5 53 80 00       	push   $0x8053f5
  801af0:	e8 a8 03 00 00       	call   801e9d <cprintf>
  801af5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801af8:	83 ec 0c             	sub    $0xc,%esp
  801afb:	68 0e 54 80 00       	push   $0x80540e
  801b00:	e8 98 03 00 00       	call   801e9d <cprintf>
  801b05:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b08:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b0f:	eb 29                	jmp    801b3a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801b11:	a1 38 62 94 00       	mov    0x946238,%eax
  801b16:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b19:	81 c2 74 04 00 00    	add    $0x474,%edx
  801b1f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801b23:	83 ec 04             	sub    $0x4,%esp
  801b26:	50                   	push   %eax
  801b27:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b2a:	68 2a 54 80 00       	push   $0x80542a
  801b2f:	e8 69 03 00 00       	call   801e9d <cprintf>
  801b34:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b37:	ff 45 e4             	incl   -0x1c(%ebp)
  801b3a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b3e:	7e d1                	jle    801b11 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801b40:	83 ec 0c             	sub    $0xc,%esp
  801b43:	68 39 54 80 00       	push   $0x805439
  801b48:	e8 50 03 00 00       	call   801e9d <cprintf>
  801b4d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801b50:	a1 38 62 94 00       	mov    0x946238,%eax
  801b55:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801b5b:	83 ec 08             	sub    $0x8,%esp
  801b5e:	50                   	push   %eax
  801b5f:	68 40 54 80 00       	push   $0x805440
  801b64:	e8 34 03 00 00       	call   801e9d <cprintf>
  801b69:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801b6c:	a1 38 62 94 00       	mov    0x946238,%eax
  801b71:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801b77:	83 ec 08             	sub    $0x8,%esp
  801b7a:	50                   	push   %eax
  801b7b:	68 60 54 80 00       	push   $0x805460
  801b80:	e8 18 03 00 00       	call   801e9d <cprintf>
  801b85:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801b88:	83 ec 0c             	sub    $0xc,%esp
  801b8b:	68 20 53 80 00       	push   $0x805320
  801b90:	e8 08 03 00 00       	call   801e9d <cprintf>
  801b95:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801b98:	e8 f8 1a 00 00       	call   803695 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801b9d:	e8 1f 00 00 00       	call   801bc1 <exit>
}
  801ba2:	90                   	nop
  801ba3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ba6:	5b                   	pop    %ebx
  801ba7:	5e                   	pop    %esi
  801ba8:	5f                   	pop    %edi
  801ba9:	5d                   	pop    %ebp
  801baa:	c3                   	ret    

00801bab <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801bab:	55                   	push   %ebp
  801bac:	89 e5                	mov    %esp,%ebp
  801bae:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801bb1:	83 ec 0c             	sub    $0xc,%esp
  801bb4:	6a 00                	push   $0x0
  801bb6:	e8 04 1d 00 00       	call   8038bf <sys_destroy_env>
  801bbb:	83 c4 10             	add    $0x10,%esp
}
  801bbe:	90                   	nop
  801bbf:	c9                   	leave  
  801bc0:	c3                   	ret    

00801bc1 <exit>:

void
exit(void)
{
  801bc1:	55                   	push   %ebp
  801bc2:	89 e5                	mov    %esp,%ebp
  801bc4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801bc7:	e8 59 1d 00 00       	call   803925 <sys_exit_env>
}
  801bcc:	90                   	nop
  801bcd:	c9                   	leave  
  801bce:	c3                   	ret    

00801bcf <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801bcf:	55                   	push   %ebp
  801bd0:	89 e5                	mov    %esp,%ebp
  801bd2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801bd5:	8d 45 10             	lea    0x10(%ebp),%eax
  801bd8:	83 c0 04             	add    $0x4,%eax
  801bdb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801bde:	a1 28 63 94 00       	mov    0x946328,%eax
  801be3:	85 c0                	test   %eax,%eax
  801be5:	74 16                	je     801bfd <_panic+0x2e>
		cprintf("%s: ", argv0);
  801be7:	a1 28 63 94 00       	mov    0x946328,%eax
  801bec:	83 ec 08             	sub    $0x8,%esp
  801bef:	50                   	push   %eax
  801bf0:	68 4c 55 80 00       	push   $0x80554c
  801bf5:	e8 a3 02 00 00       	call   801e9d <cprintf>
  801bfa:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801bfd:	a1 04 60 80 00       	mov    0x806004,%eax
  801c02:	83 ec 0c             	sub    $0xc,%esp
  801c05:	ff 75 0c             	pushl  0xc(%ebp)
  801c08:	ff 75 08             	pushl  0x8(%ebp)
  801c0b:	50                   	push   %eax
  801c0c:	68 54 55 80 00       	push   $0x805554
  801c11:	6a 74                	push   $0x74
  801c13:	e8 b2 02 00 00       	call   801eca <cprintf_colored>
  801c18:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801c1b:	8b 45 10             	mov    0x10(%ebp),%eax
  801c1e:	83 ec 08             	sub    $0x8,%esp
  801c21:	ff 75 f4             	pushl  -0xc(%ebp)
  801c24:	50                   	push   %eax
  801c25:	e8 04 02 00 00       	call   801e2e <vcprintf>
  801c2a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801c2d:	83 ec 08             	sub    $0x8,%esp
  801c30:	6a 00                	push   $0x0
  801c32:	68 7c 55 80 00       	push   $0x80557c
  801c37:	e8 f2 01 00 00       	call   801e2e <vcprintf>
  801c3c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801c3f:	e8 7d ff ff ff       	call   801bc1 <exit>

	// should not return here
	while (1) ;
  801c44:	eb fe                	jmp    801c44 <_panic+0x75>

00801c46 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801c46:	55                   	push   %ebp
  801c47:	89 e5                	mov    %esp,%ebp
  801c49:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801c4c:	a1 38 62 94 00       	mov    0x946238,%eax
  801c51:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c57:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c5a:	39 c2                	cmp    %eax,%edx
  801c5c:	74 14                	je     801c72 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c5e:	83 ec 04             	sub    $0x4,%esp
  801c61:	68 80 55 80 00       	push   $0x805580
  801c66:	6a 26                	push   $0x26
  801c68:	68 cc 55 80 00       	push   $0x8055cc
  801c6d:	e8 5d ff ff ff       	call   801bcf <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c72:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c79:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c80:	e9 c5 00 00 00       	jmp    801d4a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c88:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c92:	01 d0                	add    %edx,%eax
  801c94:	8b 00                	mov    (%eax),%eax
  801c96:	85 c0                	test   %eax,%eax
  801c98:	75 08                	jne    801ca2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c9a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c9d:	e9 a5 00 00 00       	jmp    801d47 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ca2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ca9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801cb0:	eb 69                	jmp    801d1b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801cb2:	a1 38 62 94 00       	mov    0x946238,%eax
  801cb7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801cbd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801cc0:	89 d0                	mov    %edx,%eax
  801cc2:	01 c0                	add    %eax,%eax
  801cc4:	01 d0                	add    %edx,%eax
  801cc6:	c1 e0 03             	shl    $0x3,%eax
  801cc9:	01 c8                	add    %ecx,%eax
  801ccb:	8a 40 04             	mov    0x4(%eax),%al
  801cce:	84 c0                	test   %al,%al
  801cd0:	75 46                	jne    801d18 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cd2:	a1 38 62 94 00       	mov    0x946238,%eax
  801cd7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801cdd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ce0:	89 d0                	mov    %edx,%eax
  801ce2:	01 c0                	add    %eax,%eax
  801ce4:	01 d0                	add    %edx,%eax
  801ce6:	c1 e0 03             	shl    $0x3,%eax
  801ce9:	01 c8                	add    %ecx,%eax
  801ceb:	8b 00                	mov    (%eax),%eax
  801ced:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801cf0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cf3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cf8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801cfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cfd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801d04:	8b 45 08             	mov    0x8(%ebp),%eax
  801d07:	01 c8                	add    %ecx,%eax
  801d09:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801d0b:	39 c2                	cmp    %eax,%edx
  801d0d:	75 09                	jne    801d18 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801d0f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801d16:	eb 15                	jmp    801d2d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d18:	ff 45 e8             	incl   -0x18(%ebp)
  801d1b:	a1 38 62 94 00       	mov    0x946238,%eax
  801d20:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d26:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d29:	39 c2                	cmp    %eax,%edx
  801d2b:	77 85                	ja     801cb2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801d2d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d31:	75 14                	jne    801d47 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801d33:	83 ec 04             	sub    $0x4,%esp
  801d36:	68 d8 55 80 00       	push   $0x8055d8
  801d3b:	6a 3a                	push   $0x3a
  801d3d:	68 cc 55 80 00       	push   $0x8055cc
  801d42:	e8 88 fe ff ff       	call   801bcf <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801d47:	ff 45 f0             	incl   -0x10(%ebp)
  801d4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801d50:	0f 8c 2f ff ff ff    	jl     801c85 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d56:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d5d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d64:	eb 26                	jmp    801d8c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d66:	a1 38 62 94 00       	mov    0x946238,%eax
  801d6b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d71:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d74:	89 d0                	mov    %edx,%eax
  801d76:	01 c0                	add    %eax,%eax
  801d78:	01 d0                	add    %edx,%eax
  801d7a:	c1 e0 03             	shl    $0x3,%eax
  801d7d:	01 c8                	add    %ecx,%eax
  801d7f:	8a 40 04             	mov    0x4(%eax),%al
  801d82:	3c 01                	cmp    $0x1,%al
  801d84:	75 03                	jne    801d89 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d86:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d89:	ff 45 e0             	incl   -0x20(%ebp)
  801d8c:	a1 38 62 94 00       	mov    0x946238,%eax
  801d91:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d97:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d9a:	39 c2                	cmp    %eax,%edx
  801d9c:	77 c8                	ja     801d66 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801da1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801da4:	74 14                	je     801dba <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801da6:	83 ec 04             	sub    $0x4,%esp
  801da9:	68 2c 56 80 00       	push   $0x80562c
  801dae:	6a 44                	push   $0x44
  801db0:	68 cc 55 80 00       	push   $0x8055cc
  801db5:	e8 15 fe ff ff       	call   801bcf <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801dba:	90                   	nop
  801dbb:	c9                   	leave  
  801dbc:	c3                   	ret    

00801dbd <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801dbd:	55                   	push   %ebp
  801dbe:	89 e5                	mov    %esp,%ebp
  801dc0:	53                   	push   %ebx
  801dc1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc7:	8b 00                	mov    (%eax),%eax
  801dc9:	8d 48 01             	lea    0x1(%eax),%ecx
  801dcc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dcf:	89 0a                	mov    %ecx,(%edx)
  801dd1:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd4:	88 d1                	mov    %dl,%cl
  801dd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dd9:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801ddd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de0:	8b 00                	mov    (%eax),%eax
  801de2:	3d ff 00 00 00       	cmp    $0xff,%eax
  801de7:	75 30                	jne    801e19 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801de9:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801def:	a0 40 62 94 00       	mov    0x946240,%al
  801df4:	0f b6 c0             	movzbl %al,%eax
  801df7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801dfa:	8b 09                	mov    (%ecx),%ecx
  801dfc:	89 cb                	mov    %ecx,%ebx
  801dfe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801e01:	83 c1 08             	add    $0x8,%ecx
  801e04:	52                   	push   %edx
  801e05:	50                   	push   %eax
  801e06:	53                   	push   %ebx
  801e07:	51                   	push   %ecx
  801e08:	e8 2a 18 00 00       	call   803637 <sys_cputs>
  801e0d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e13:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1c:	8b 40 04             	mov    0x4(%eax),%eax
  801e1f:	8d 50 01             	lea    0x1(%eax),%edx
  801e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e25:	89 50 04             	mov    %edx,0x4(%eax)
}
  801e28:	90                   	nop
  801e29:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e2c:	c9                   	leave  
  801e2d:	c3                   	ret    

00801e2e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801e2e:	55                   	push   %ebp
  801e2f:	89 e5                	mov    %esp,%ebp
  801e31:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801e37:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801e3e:	00 00 00 
	b.cnt = 0;
  801e41:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801e48:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801e4b:	ff 75 0c             	pushl  0xc(%ebp)
  801e4e:	ff 75 08             	pushl  0x8(%ebp)
  801e51:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e57:	50                   	push   %eax
  801e58:	68 bd 1d 80 00       	push   $0x801dbd
  801e5d:	e8 5a 02 00 00       	call   8020bc <vprintfmt>
  801e62:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801e65:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801e6b:	a0 40 62 94 00       	mov    0x946240,%al
  801e70:	0f b6 c0             	movzbl %al,%eax
  801e73:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801e79:	52                   	push   %edx
  801e7a:	50                   	push   %eax
  801e7b:	51                   	push   %ecx
  801e7c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e82:	83 c0 08             	add    $0x8,%eax
  801e85:	50                   	push   %eax
  801e86:	e8 ac 17 00 00       	call   803637 <sys_cputs>
  801e8b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801e8e:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801e95:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
  801ea0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801ea3:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801eaa:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ead:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb3:	83 ec 08             	sub    $0x8,%esp
  801eb6:	ff 75 f4             	pushl  -0xc(%ebp)
  801eb9:	50                   	push   %eax
  801eba:	e8 6f ff ff ff       	call   801e2e <vcprintf>
  801ebf:	83 c4 10             	add    $0x10,%esp
  801ec2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ec5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ec8:	c9                   	leave  
  801ec9:	c3                   	ret    

00801eca <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801eca:	55                   	push   %ebp
  801ecb:	89 e5                	mov    %esp,%ebp
  801ecd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801ed0:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eda:	c1 e0 08             	shl    $0x8,%eax
  801edd:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801ee2:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ee5:	83 c0 04             	add    $0x4,%eax
  801ee8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801eeb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eee:	83 ec 08             	sub    $0x8,%esp
  801ef1:	ff 75 f4             	pushl  -0xc(%ebp)
  801ef4:	50                   	push   %eax
  801ef5:	e8 34 ff ff ff       	call   801e2e <vcprintf>
  801efa:	83 c4 10             	add    $0x10,%esp
  801efd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801f00:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801f07:	07 00 00 

	return cnt;
  801f0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f0d:	c9                   	leave  
  801f0e:	c3                   	ret    

00801f0f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801f0f:	55                   	push   %ebp
  801f10:	89 e5                	mov    %esp,%ebp
  801f12:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801f15:	e8 61 17 00 00       	call   80367b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801f1a:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f1d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801f20:	8b 45 08             	mov    0x8(%ebp),%eax
  801f23:	83 ec 08             	sub    $0x8,%esp
  801f26:	ff 75 f4             	pushl  -0xc(%ebp)
  801f29:	50                   	push   %eax
  801f2a:	e8 ff fe ff ff       	call   801e2e <vcprintf>
  801f2f:	83 c4 10             	add    $0x10,%esp
  801f32:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801f35:	e8 5b 17 00 00       	call   803695 <sys_unlock_cons>
	return cnt;
  801f3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f3d:	c9                   	leave  
  801f3e:	c3                   	ret    

00801f3f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801f3f:	55                   	push   %ebp
  801f40:	89 e5                	mov    %esp,%ebp
  801f42:	53                   	push   %ebx
  801f43:	83 ec 14             	sub    $0x14,%esp
  801f46:	8b 45 10             	mov    0x10(%ebp),%eax
  801f49:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801f4c:	8b 45 14             	mov    0x14(%ebp),%eax
  801f4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801f52:	8b 45 18             	mov    0x18(%ebp),%eax
  801f55:	ba 00 00 00 00       	mov    $0x0,%edx
  801f5a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f5d:	77 55                	ja     801fb4 <printnum+0x75>
  801f5f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f62:	72 05                	jb     801f69 <printnum+0x2a>
  801f64:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801f67:	77 4b                	ja     801fb4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801f69:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801f6c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801f6f:	8b 45 18             	mov    0x18(%ebp),%eax
  801f72:	ba 00 00 00 00       	mov    $0x0,%edx
  801f77:	52                   	push   %edx
  801f78:	50                   	push   %eax
  801f79:	ff 75 f4             	pushl  -0xc(%ebp)
  801f7c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f7f:	e8 54 27 00 00       	call   8046d8 <__udivdi3>
  801f84:	83 c4 10             	add    $0x10,%esp
  801f87:	83 ec 04             	sub    $0x4,%esp
  801f8a:	ff 75 20             	pushl  0x20(%ebp)
  801f8d:	53                   	push   %ebx
  801f8e:	ff 75 18             	pushl  0x18(%ebp)
  801f91:	52                   	push   %edx
  801f92:	50                   	push   %eax
  801f93:	ff 75 0c             	pushl  0xc(%ebp)
  801f96:	ff 75 08             	pushl  0x8(%ebp)
  801f99:	e8 a1 ff ff ff       	call   801f3f <printnum>
  801f9e:	83 c4 20             	add    $0x20,%esp
  801fa1:	eb 1a                	jmp    801fbd <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801fa3:	83 ec 08             	sub    $0x8,%esp
  801fa6:	ff 75 0c             	pushl  0xc(%ebp)
  801fa9:	ff 75 20             	pushl  0x20(%ebp)
  801fac:	8b 45 08             	mov    0x8(%ebp),%eax
  801faf:	ff d0                	call   *%eax
  801fb1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801fb4:	ff 4d 1c             	decl   0x1c(%ebp)
  801fb7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801fbb:	7f e6                	jg     801fa3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801fbd:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801fc0:	bb 00 00 00 00       	mov    $0x0,%ebx
  801fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fcb:	53                   	push   %ebx
  801fcc:	51                   	push   %ecx
  801fcd:	52                   	push   %edx
  801fce:	50                   	push   %eax
  801fcf:	e8 14 28 00 00       	call   8047e8 <__umoddi3>
  801fd4:	83 c4 10             	add    $0x10,%esp
  801fd7:	05 94 58 80 00       	add    $0x805894,%eax
  801fdc:	8a 00                	mov    (%eax),%al
  801fde:	0f be c0             	movsbl %al,%eax
  801fe1:	83 ec 08             	sub    $0x8,%esp
  801fe4:	ff 75 0c             	pushl  0xc(%ebp)
  801fe7:	50                   	push   %eax
  801fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  801feb:	ff d0                	call   *%eax
  801fed:	83 c4 10             	add    $0x10,%esp
}
  801ff0:	90                   	nop
  801ff1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ff4:	c9                   	leave  
  801ff5:	c3                   	ret    

00801ff6 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801ff6:	55                   	push   %ebp
  801ff7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801ff9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801ffd:	7e 1c                	jle    80201b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801fff:	8b 45 08             	mov    0x8(%ebp),%eax
  802002:	8b 00                	mov    (%eax),%eax
  802004:	8d 50 08             	lea    0x8(%eax),%edx
  802007:	8b 45 08             	mov    0x8(%ebp),%eax
  80200a:	89 10                	mov    %edx,(%eax)
  80200c:	8b 45 08             	mov    0x8(%ebp),%eax
  80200f:	8b 00                	mov    (%eax),%eax
  802011:	83 e8 08             	sub    $0x8,%eax
  802014:	8b 50 04             	mov    0x4(%eax),%edx
  802017:	8b 00                	mov    (%eax),%eax
  802019:	eb 40                	jmp    80205b <getuint+0x65>
	else if (lflag)
  80201b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80201f:	74 1e                	je     80203f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802021:	8b 45 08             	mov    0x8(%ebp),%eax
  802024:	8b 00                	mov    (%eax),%eax
  802026:	8d 50 04             	lea    0x4(%eax),%edx
  802029:	8b 45 08             	mov    0x8(%ebp),%eax
  80202c:	89 10                	mov    %edx,(%eax)
  80202e:	8b 45 08             	mov    0x8(%ebp),%eax
  802031:	8b 00                	mov    (%eax),%eax
  802033:	83 e8 04             	sub    $0x4,%eax
  802036:	8b 00                	mov    (%eax),%eax
  802038:	ba 00 00 00 00       	mov    $0x0,%edx
  80203d:	eb 1c                	jmp    80205b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80203f:	8b 45 08             	mov    0x8(%ebp),%eax
  802042:	8b 00                	mov    (%eax),%eax
  802044:	8d 50 04             	lea    0x4(%eax),%edx
  802047:	8b 45 08             	mov    0x8(%ebp),%eax
  80204a:	89 10                	mov    %edx,(%eax)
  80204c:	8b 45 08             	mov    0x8(%ebp),%eax
  80204f:	8b 00                	mov    (%eax),%eax
  802051:	83 e8 04             	sub    $0x4,%eax
  802054:	8b 00                	mov    (%eax),%eax
  802056:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80205b:	5d                   	pop    %ebp
  80205c:	c3                   	ret    

0080205d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80205d:	55                   	push   %ebp
  80205e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802060:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802064:	7e 1c                	jle    802082 <getint+0x25>
		return va_arg(*ap, long long);
  802066:	8b 45 08             	mov    0x8(%ebp),%eax
  802069:	8b 00                	mov    (%eax),%eax
  80206b:	8d 50 08             	lea    0x8(%eax),%edx
  80206e:	8b 45 08             	mov    0x8(%ebp),%eax
  802071:	89 10                	mov    %edx,(%eax)
  802073:	8b 45 08             	mov    0x8(%ebp),%eax
  802076:	8b 00                	mov    (%eax),%eax
  802078:	83 e8 08             	sub    $0x8,%eax
  80207b:	8b 50 04             	mov    0x4(%eax),%edx
  80207e:	8b 00                	mov    (%eax),%eax
  802080:	eb 38                	jmp    8020ba <getint+0x5d>
	else if (lflag)
  802082:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802086:	74 1a                	je     8020a2 <getint+0x45>
		return va_arg(*ap, long);
  802088:	8b 45 08             	mov    0x8(%ebp),%eax
  80208b:	8b 00                	mov    (%eax),%eax
  80208d:	8d 50 04             	lea    0x4(%eax),%edx
  802090:	8b 45 08             	mov    0x8(%ebp),%eax
  802093:	89 10                	mov    %edx,(%eax)
  802095:	8b 45 08             	mov    0x8(%ebp),%eax
  802098:	8b 00                	mov    (%eax),%eax
  80209a:	83 e8 04             	sub    $0x4,%eax
  80209d:	8b 00                	mov    (%eax),%eax
  80209f:	99                   	cltd   
  8020a0:	eb 18                	jmp    8020ba <getint+0x5d>
	else
		return va_arg(*ap, int);
  8020a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a5:	8b 00                	mov    (%eax),%eax
  8020a7:	8d 50 04             	lea    0x4(%eax),%edx
  8020aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ad:	89 10                	mov    %edx,(%eax)
  8020af:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b2:	8b 00                	mov    (%eax),%eax
  8020b4:	83 e8 04             	sub    $0x4,%eax
  8020b7:	8b 00                	mov    (%eax),%eax
  8020b9:	99                   	cltd   
}
  8020ba:	5d                   	pop    %ebp
  8020bb:	c3                   	ret    

008020bc <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8020bc:	55                   	push   %ebp
  8020bd:	89 e5                	mov    %esp,%ebp
  8020bf:	56                   	push   %esi
  8020c0:	53                   	push   %ebx
  8020c1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020c4:	eb 17                	jmp    8020dd <vprintfmt+0x21>
			if (ch == '\0')
  8020c6:	85 db                	test   %ebx,%ebx
  8020c8:	0f 84 c1 03 00 00    	je     80248f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8020ce:	83 ec 08             	sub    $0x8,%esp
  8020d1:	ff 75 0c             	pushl  0xc(%ebp)
  8020d4:	53                   	push   %ebx
  8020d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d8:	ff d0                	call   *%eax
  8020da:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8020e0:	8d 50 01             	lea    0x1(%eax),%edx
  8020e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8020e6:	8a 00                	mov    (%eax),%al
  8020e8:	0f b6 d8             	movzbl %al,%ebx
  8020eb:	83 fb 25             	cmp    $0x25,%ebx
  8020ee:	75 d6                	jne    8020c6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8020f0:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8020f4:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8020fb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802102:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802109:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802110:	8b 45 10             	mov    0x10(%ebp),%eax
  802113:	8d 50 01             	lea    0x1(%eax),%edx
  802116:	89 55 10             	mov    %edx,0x10(%ebp)
  802119:	8a 00                	mov    (%eax),%al
  80211b:	0f b6 d8             	movzbl %al,%ebx
  80211e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802121:	83 f8 5b             	cmp    $0x5b,%eax
  802124:	0f 87 3d 03 00 00    	ja     802467 <vprintfmt+0x3ab>
  80212a:	8b 04 85 b8 58 80 00 	mov    0x8058b8(,%eax,4),%eax
  802131:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802133:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802137:	eb d7                	jmp    802110 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802139:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80213d:	eb d1                	jmp    802110 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80213f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802146:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802149:	89 d0                	mov    %edx,%eax
  80214b:	c1 e0 02             	shl    $0x2,%eax
  80214e:	01 d0                	add    %edx,%eax
  802150:	01 c0                	add    %eax,%eax
  802152:	01 d8                	add    %ebx,%eax
  802154:	83 e8 30             	sub    $0x30,%eax
  802157:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80215a:	8b 45 10             	mov    0x10(%ebp),%eax
  80215d:	8a 00                	mov    (%eax),%al
  80215f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802162:	83 fb 2f             	cmp    $0x2f,%ebx
  802165:	7e 3e                	jle    8021a5 <vprintfmt+0xe9>
  802167:	83 fb 39             	cmp    $0x39,%ebx
  80216a:	7f 39                	jg     8021a5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80216c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80216f:	eb d5                	jmp    802146 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802171:	8b 45 14             	mov    0x14(%ebp),%eax
  802174:	83 c0 04             	add    $0x4,%eax
  802177:	89 45 14             	mov    %eax,0x14(%ebp)
  80217a:	8b 45 14             	mov    0x14(%ebp),%eax
  80217d:	83 e8 04             	sub    $0x4,%eax
  802180:	8b 00                	mov    (%eax),%eax
  802182:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802185:	eb 1f                	jmp    8021a6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802187:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80218b:	79 83                	jns    802110 <vprintfmt+0x54>
				width = 0;
  80218d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802194:	e9 77 ff ff ff       	jmp    802110 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802199:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8021a0:	e9 6b ff ff ff       	jmp    802110 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8021a5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8021a6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021aa:	0f 89 60 ff ff ff    	jns    802110 <vprintfmt+0x54>
				width = precision, precision = -1;
  8021b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8021b6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8021bd:	e9 4e ff ff ff       	jmp    802110 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8021c2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8021c5:	e9 46 ff ff ff       	jmp    802110 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8021ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8021cd:	83 c0 04             	add    $0x4,%eax
  8021d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8021d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8021d6:	83 e8 04             	sub    $0x4,%eax
  8021d9:	8b 00                	mov    (%eax),%eax
  8021db:	83 ec 08             	sub    $0x8,%esp
  8021de:	ff 75 0c             	pushl  0xc(%ebp)
  8021e1:	50                   	push   %eax
  8021e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e5:	ff d0                	call   *%eax
  8021e7:	83 c4 10             	add    $0x10,%esp
			break;
  8021ea:	e9 9b 02 00 00       	jmp    80248a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8021ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8021f2:	83 c0 04             	add    $0x4,%eax
  8021f5:	89 45 14             	mov    %eax,0x14(%ebp)
  8021f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8021fb:	83 e8 04             	sub    $0x4,%eax
  8021fe:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802200:	85 db                	test   %ebx,%ebx
  802202:	79 02                	jns    802206 <vprintfmt+0x14a>
				err = -err;
  802204:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802206:	83 fb 64             	cmp    $0x64,%ebx
  802209:	7f 0b                	jg     802216 <vprintfmt+0x15a>
  80220b:	8b 34 9d 00 57 80 00 	mov    0x805700(,%ebx,4),%esi
  802212:	85 f6                	test   %esi,%esi
  802214:	75 19                	jne    80222f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802216:	53                   	push   %ebx
  802217:	68 a5 58 80 00       	push   $0x8058a5
  80221c:	ff 75 0c             	pushl  0xc(%ebp)
  80221f:	ff 75 08             	pushl  0x8(%ebp)
  802222:	e8 70 02 00 00       	call   802497 <printfmt>
  802227:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80222a:	e9 5b 02 00 00       	jmp    80248a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80222f:	56                   	push   %esi
  802230:	68 ae 58 80 00       	push   $0x8058ae
  802235:	ff 75 0c             	pushl  0xc(%ebp)
  802238:	ff 75 08             	pushl  0x8(%ebp)
  80223b:	e8 57 02 00 00       	call   802497 <printfmt>
  802240:	83 c4 10             	add    $0x10,%esp
			break;
  802243:	e9 42 02 00 00       	jmp    80248a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802248:	8b 45 14             	mov    0x14(%ebp),%eax
  80224b:	83 c0 04             	add    $0x4,%eax
  80224e:	89 45 14             	mov    %eax,0x14(%ebp)
  802251:	8b 45 14             	mov    0x14(%ebp),%eax
  802254:	83 e8 04             	sub    $0x4,%eax
  802257:	8b 30                	mov    (%eax),%esi
  802259:	85 f6                	test   %esi,%esi
  80225b:	75 05                	jne    802262 <vprintfmt+0x1a6>
				p = "(null)";
  80225d:	be b1 58 80 00       	mov    $0x8058b1,%esi
			if (width > 0 && padc != '-')
  802262:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802266:	7e 6d                	jle    8022d5 <vprintfmt+0x219>
  802268:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80226c:	74 67                	je     8022d5 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80226e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802271:	83 ec 08             	sub    $0x8,%esp
  802274:	50                   	push   %eax
  802275:	56                   	push   %esi
  802276:	e8 1e 03 00 00       	call   802599 <strnlen>
  80227b:	83 c4 10             	add    $0x10,%esp
  80227e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802281:	eb 16                	jmp    802299 <vprintfmt+0x1dd>
					putch(padc, putdat);
  802283:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802287:	83 ec 08             	sub    $0x8,%esp
  80228a:	ff 75 0c             	pushl  0xc(%ebp)
  80228d:	50                   	push   %eax
  80228e:	8b 45 08             	mov    0x8(%ebp),%eax
  802291:	ff d0                	call   *%eax
  802293:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802296:	ff 4d e4             	decl   -0x1c(%ebp)
  802299:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80229d:	7f e4                	jg     802283 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80229f:	eb 34                	jmp    8022d5 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8022a1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8022a5:	74 1c                	je     8022c3 <vprintfmt+0x207>
  8022a7:	83 fb 1f             	cmp    $0x1f,%ebx
  8022aa:	7e 05                	jle    8022b1 <vprintfmt+0x1f5>
  8022ac:	83 fb 7e             	cmp    $0x7e,%ebx
  8022af:	7e 12                	jle    8022c3 <vprintfmt+0x207>
					putch('?', putdat);
  8022b1:	83 ec 08             	sub    $0x8,%esp
  8022b4:	ff 75 0c             	pushl  0xc(%ebp)
  8022b7:	6a 3f                	push   $0x3f
  8022b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bc:	ff d0                	call   *%eax
  8022be:	83 c4 10             	add    $0x10,%esp
  8022c1:	eb 0f                	jmp    8022d2 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8022c3:	83 ec 08             	sub    $0x8,%esp
  8022c6:	ff 75 0c             	pushl  0xc(%ebp)
  8022c9:	53                   	push   %ebx
  8022ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cd:	ff d0                	call   *%eax
  8022cf:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8022d2:	ff 4d e4             	decl   -0x1c(%ebp)
  8022d5:	89 f0                	mov    %esi,%eax
  8022d7:	8d 70 01             	lea    0x1(%eax),%esi
  8022da:	8a 00                	mov    (%eax),%al
  8022dc:	0f be d8             	movsbl %al,%ebx
  8022df:	85 db                	test   %ebx,%ebx
  8022e1:	74 24                	je     802307 <vprintfmt+0x24b>
  8022e3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022e7:	78 b8                	js     8022a1 <vprintfmt+0x1e5>
  8022e9:	ff 4d e0             	decl   -0x20(%ebp)
  8022ec:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022f0:	79 af                	jns    8022a1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8022f2:	eb 13                	jmp    802307 <vprintfmt+0x24b>
				putch(' ', putdat);
  8022f4:	83 ec 08             	sub    $0x8,%esp
  8022f7:	ff 75 0c             	pushl  0xc(%ebp)
  8022fa:	6a 20                	push   $0x20
  8022fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ff:	ff d0                	call   *%eax
  802301:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802304:	ff 4d e4             	decl   -0x1c(%ebp)
  802307:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80230b:	7f e7                	jg     8022f4 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80230d:	e9 78 01 00 00       	jmp    80248a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802312:	83 ec 08             	sub    $0x8,%esp
  802315:	ff 75 e8             	pushl  -0x18(%ebp)
  802318:	8d 45 14             	lea    0x14(%ebp),%eax
  80231b:	50                   	push   %eax
  80231c:	e8 3c fd ff ff       	call   80205d <getint>
  802321:	83 c4 10             	add    $0x10,%esp
  802324:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802327:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80232a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80232d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802330:	85 d2                	test   %edx,%edx
  802332:	79 23                	jns    802357 <vprintfmt+0x29b>
				putch('-', putdat);
  802334:	83 ec 08             	sub    $0x8,%esp
  802337:	ff 75 0c             	pushl  0xc(%ebp)
  80233a:	6a 2d                	push   $0x2d
  80233c:	8b 45 08             	mov    0x8(%ebp),%eax
  80233f:	ff d0                	call   *%eax
  802341:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802347:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80234a:	f7 d8                	neg    %eax
  80234c:	83 d2 00             	adc    $0x0,%edx
  80234f:	f7 da                	neg    %edx
  802351:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802354:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802357:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80235e:	e9 bc 00 00 00       	jmp    80241f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802363:	83 ec 08             	sub    $0x8,%esp
  802366:	ff 75 e8             	pushl  -0x18(%ebp)
  802369:	8d 45 14             	lea    0x14(%ebp),%eax
  80236c:	50                   	push   %eax
  80236d:	e8 84 fc ff ff       	call   801ff6 <getuint>
  802372:	83 c4 10             	add    $0x10,%esp
  802375:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802378:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80237b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802382:	e9 98 00 00 00       	jmp    80241f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802387:	83 ec 08             	sub    $0x8,%esp
  80238a:	ff 75 0c             	pushl  0xc(%ebp)
  80238d:	6a 58                	push   $0x58
  80238f:	8b 45 08             	mov    0x8(%ebp),%eax
  802392:	ff d0                	call   *%eax
  802394:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802397:	83 ec 08             	sub    $0x8,%esp
  80239a:	ff 75 0c             	pushl  0xc(%ebp)
  80239d:	6a 58                	push   $0x58
  80239f:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a2:	ff d0                	call   *%eax
  8023a4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8023a7:	83 ec 08             	sub    $0x8,%esp
  8023aa:	ff 75 0c             	pushl  0xc(%ebp)
  8023ad:	6a 58                	push   $0x58
  8023af:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b2:	ff d0                	call   *%eax
  8023b4:	83 c4 10             	add    $0x10,%esp
			break;
  8023b7:	e9 ce 00 00 00       	jmp    80248a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8023bc:	83 ec 08             	sub    $0x8,%esp
  8023bf:	ff 75 0c             	pushl  0xc(%ebp)
  8023c2:	6a 30                	push   $0x30
  8023c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c7:	ff d0                	call   *%eax
  8023c9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8023cc:	83 ec 08             	sub    $0x8,%esp
  8023cf:	ff 75 0c             	pushl  0xc(%ebp)
  8023d2:	6a 78                	push   $0x78
  8023d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d7:	ff d0                	call   *%eax
  8023d9:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8023dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8023df:	83 c0 04             	add    $0x4,%eax
  8023e2:	89 45 14             	mov    %eax,0x14(%ebp)
  8023e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8023e8:	83 e8 04             	sub    $0x4,%eax
  8023eb:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8023ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023f0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8023f7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8023fe:	eb 1f                	jmp    80241f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802400:	83 ec 08             	sub    $0x8,%esp
  802403:	ff 75 e8             	pushl  -0x18(%ebp)
  802406:	8d 45 14             	lea    0x14(%ebp),%eax
  802409:	50                   	push   %eax
  80240a:	e8 e7 fb ff ff       	call   801ff6 <getuint>
  80240f:	83 c4 10             	add    $0x10,%esp
  802412:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802415:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802418:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80241f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802423:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802426:	83 ec 04             	sub    $0x4,%esp
  802429:	52                   	push   %edx
  80242a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80242d:	50                   	push   %eax
  80242e:	ff 75 f4             	pushl  -0xc(%ebp)
  802431:	ff 75 f0             	pushl  -0x10(%ebp)
  802434:	ff 75 0c             	pushl  0xc(%ebp)
  802437:	ff 75 08             	pushl  0x8(%ebp)
  80243a:	e8 00 fb ff ff       	call   801f3f <printnum>
  80243f:	83 c4 20             	add    $0x20,%esp
			break;
  802442:	eb 46                	jmp    80248a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802444:	83 ec 08             	sub    $0x8,%esp
  802447:	ff 75 0c             	pushl  0xc(%ebp)
  80244a:	53                   	push   %ebx
  80244b:	8b 45 08             	mov    0x8(%ebp),%eax
  80244e:	ff d0                	call   *%eax
  802450:	83 c4 10             	add    $0x10,%esp
			break;
  802453:	eb 35                	jmp    80248a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802455:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80245c:	eb 2c                	jmp    80248a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80245e:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802465:	eb 23                	jmp    80248a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802467:	83 ec 08             	sub    $0x8,%esp
  80246a:	ff 75 0c             	pushl  0xc(%ebp)
  80246d:	6a 25                	push   $0x25
  80246f:	8b 45 08             	mov    0x8(%ebp),%eax
  802472:	ff d0                	call   *%eax
  802474:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802477:	ff 4d 10             	decl   0x10(%ebp)
  80247a:	eb 03                	jmp    80247f <vprintfmt+0x3c3>
  80247c:	ff 4d 10             	decl   0x10(%ebp)
  80247f:	8b 45 10             	mov    0x10(%ebp),%eax
  802482:	48                   	dec    %eax
  802483:	8a 00                	mov    (%eax),%al
  802485:	3c 25                	cmp    $0x25,%al
  802487:	75 f3                	jne    80247c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802489:	90                   	nop
		}
	}
  80248a:	e9 35 fc ff ff       	jmp    8020c4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80248f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802490:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802493:	5b                   	pop    %ebx
  802494:	5e                   	pop    %esi
  802495:	5d                   	pop    %ebp
  802496:	c3                   	ret    

00802497 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802497:	55                   	push   %ebp
  802498:	89 e5                	mov    %esp,%ebp
  80249a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80249d:	8d 45 10             	lea    0x10(%ebp),%eax
  8024a0:	83 c0 04             	add    $0x4,%eax
  8024a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8024a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8024a9:	ff 75 f4             	pushl  -0xc(%ebp)
  8024ac:	50                   	push   %eax
  8024ad:	ff 75 0c             	pushl  0xc(%ebp)
  8024b0:	ff 75 08             	pushl  0x8(%ebp)
  8024b3:	e8 04 fc ff ff       	call   8020bc <vprintfmt>
  8024b8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8024bb:	90                   	nop
  8024bc:	c9                   	leave  
  8024bd:	c3                   	ret    

008024be <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8024be:	55                   	push   %ebp
  8024bf:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8024c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024c4:	8b 40 08             	mov    0x8(%eax),%eax
  8024c7:	8d 50 01             	lea    0x1(%eax),%edx
  8024ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024cd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8024d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d3:	8b 10                	mov    (%eax),%edx
  8024d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d8:	8b 40 04             	mov    0x4(%eax),%eax
  8024db:	39 c2                	cmp    %eax,%edx
  8024dd:	73 12                	jae    8024f1 <sprintputch+0x33>
		*b->buf++ = ch;
  8024df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e2:	8b 00                	mov    (%eax),%eax
  8024e4:	8d 48 01             	lea    0x1(%eax),%ecx
  8024e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ea:	89 0a                	mov    %ecx,(%edx)
  8024ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8024ef:	88 10                	mov    %dl,(%eax)
}
  8024f1:	90                   	nop
  8024f2:	5d                   	pop    %ebp
  8024f3:	c3                   	ret    

008024f4 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8024f4:	55                   	push   %ebp
  8024f5:	89 e5                	mov    %esp,%ebp
  8024f7:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8024fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802500:	8b 45 0c             	mov    0xc(%ebp),%eax
  802503:	8d 50 ff             	lea    -0x1(%eax),%edx
  802506:	8b 45 08             	mov    0x8(%ebp),%eax
  802509:	01 d0                	add    %edx,%eax
  80250b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80250e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802515:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802519:	74 06                	je     802521 <vsnprintf+0x2d>
  80251b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80251f:	7f 07                	jg     802528 <vsnprintf+0x34>
		return -E_INVAL;
  802521:	b8 03 00 00 00       	mov    $0x3,%eax
  802526:	eb 20                	jmp    802548 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802528:	ff 75 14             	pushl  0x14(%ebp)
  80252b:	ff 75 10             	pushl  0x10(%ebp)
  80252e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802531:	50                   	push   %eax
  802532:	68 be 24 80 00       	push   $0x8024be
  802537:	e8 80 fb ff ff       	call   8020bc <vprintfmt>
  80253c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80253f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802542:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802545:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802548:	c9                   	leave  
  802549:	c3                   	ret    

0080254a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80254a:	55                   	push   %ebp
  80254b:	89 e5                	mov    %esp,%ebp
  80254d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802550:	8d 45 10             	lea    0x10(%ebp),%eax
  802553:	83 c0 04             	add    $0x4,%eax
  802556:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802559:	8b 45 10             	mov    0x10(%ebp),%eax
  80255c:	ff 75 f4             	pushl  -0xc(%ebp)
  80255f:	50                   	push   %eax
  802560:	ff 75 0c             	pushl  0xc(%ebp)
  802563:	ff 75 08             	pushl  0x8(%ebp)
  802566:	e8 89 ff ff ff       	call   8024f4 <vsnprintf>
  80256b:	83 c4 10             	add    $0x10,%esp
  80256e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802571:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802574:	c9                   	leave  
  802575:	c3                   	ret    

00802576 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802576:	55                   	push   %ebp
  802577:	89 e5                	mov    %esp,%ebp
  802579:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80257c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802583:	eb 06                	jmp    80258b <strlen+0x15>
		n++;
  802585:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802588:	ff 45 08             	incl   0x8(%ebp)
  80258b:	8b 45 08             	mov    0x8(%ebp),%eax
  80258e:	8a 00                	mov    (%eax),%al
  802590:	84 c0                	test   %al,%al
  802592:	75 f1                	jne    802585 <strlen+0xf>
		n++;
	return n;
  802594:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802597:	c9                   	leave  
  802598:	c3                   	ret    

00802599 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802599:	55                   	push   %ebp
  80259a:	89 e5                	mov    %esp,%ebp
  80259c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80259f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8025a6:	eb 09                	jmp    8025b1 <strnlen+0x18>
		n++;
  8025a8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8025ab:	ff 45 08             	incl   0x8(%ebp)
  8025ae:	ff 4d 0c             	decl   0xc(%ebp)
  8025b1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025b5:	74 09                	je     8025c0 <strnlen+0x27>
  8025b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ba:	8a 00                	mov    (%eax),%al
  8025bc:	84 c0                	test   %al,%al
  8025be:	75 e8                	jne    8025a8 <strnlen+0xf>
		n++;
	return n;
  8025c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025c3:	c9                   	leave  
  8025c4:	c3                   	ret    

008025c5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8025c5:	55                   	push   %ebp
  8025c6:	89 e5                	mov    %esp,%ebp
  8025c8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8025cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8025d1:	90                   	nop
  8025d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d5:	8d 50 01             	lea    0x1(%eax),%edx
  8025d8:	89 55 08             	mov    %edx,0x8(%ebp)
  8025db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025de:	8d 4a 01             	lea    0x1(%edx),%ecx
  8025e1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8025e4:	8a 12                	mov    (%edx),%dl
  8025e6:	88 10                	mov    %dl,(%eax)
  8025e8:	8a 00                	mov    (%eax),%al
  8025ea:	84 c0                	test   %al,%al
  8025ec:	75 e4                	jne    8025d2 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8025ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025f1:	c9                   	leave  
  8025f2:	c3                   	ret    

008025f3 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8025f3:	55                   	push   %ebp
  8025f4:	89 e5                	mov    %esp,%ebp
  8025f6:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8025f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8025ff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802606:	eb 1f                	jmp    802627 <strncpy+0x34>
		*dst++ = *src;
  802608:	8b 45 08             	mov    0x8(%ebp),%eax
  80260b:	8d 50 01             	lea    0x1(%eax),%edx
  80260e:	89 55 08             	mov    %edx,0x8(%ebp)
  802611:	8b 55 0c             	mov    0xc(%ebp),%edx
  802614:	8a 12                	mov    (%edx),%dl
  802616:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802618:	8b 45 0c             	mov    0xc(%ebp),%eax
  80261b:	8a 00                	mov    (%eax),%al
  80261d:	84 c0                	test   %al,%al
  80261f:	74 03                	je     802624 <strncpy+0x31>
			src++;
  802621:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802624:	ff 45 fc             	incl   -0x4(%ebp)
  802627:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80262a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80262d:	72 d9                	jb     802608 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80262f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802632:	c9                   	leave  
  802633:	c3                   	ret    

00802634 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802634:	55                   	push   %ebp
  802635:	89 e5                	mov    %esp,%ebp
  802637:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80263a:	8b 45 08             	mov    0x8(%ebp),%eax
  80263d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802640:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802644:	74 30                	je     802676 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802646:	eb 16                	jmp    80265e <strlcpy+0x2a>
			*dst++ = *src++;
  802648:	8b 45 08             	mov    0x8(%ebp),%eax
  80264b:	8d 50 01             	lea    0x1(%eax),%edx
  80264e:	89 55 08             	mov    %edx,0x8(%ebp)
  802651:	8b 55 0c             	mov    0xc(%ebp),%edx
  802654:	8d 4a 01             	lea    0x1(%edx),%ecx
  802657:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80265a:	8a 12                	mov    (%edx),%dl
  80265c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80265e:	ff 4d 10             	decl   0x10(%ebp)
  802661:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802665:	74 09                	je     802670 <strlcpy+0x3c>
  802667:	8b 45 0c             	mov    0xc(%ebp),%eax
  80266a:	8a 00                	mov    (%eax),%al
  80266c:	84 c0                	test   %al,%al
  80266e:	75 d8                	jne    802648 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802670:	8b 45 08             	mov    0x8(%ebp),%eax
  802673:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802676:	8b 55 08             	mov    0x8(%ebp),%edx
  802679:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80267c:	29 c2                	sub    %eax,%edx
  80267e:	89 d0                	mov    %edx,%eax
}
  802680:	c9                   	leave  
  802681:	c3                   	ret    

00802682 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802682:	55                   	push   %ebp
  802683:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802685:	eb 06                	jmp    80268d <strcmp+0xb>
		p++, q++;
  802687:	ff 45 08             	incl   0x8(%ebp)
  80268a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80268d:	8b 45 08             	mov    0x8(%ebp),%eax
  802690:	8a 00                	mov    (%eax),%al
  802692:	84 c0                	test   %al,%al
  802694:	74 0e                	je     8026a4 <strcmp+0x22>
  802696:	8b 45 08             	mov    0x8(%ebp),%eax
  802699:	8a 10                	mov    (%eax),%dl
  80269b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80269e:	8a 00                	mov    (%eax),%al
  8026a0:	38 c2                	cmp    %al,%dl
  8026a2:	74 e3                	je     802687 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8026a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a7:	8a 00                	mov    (%eax),%al
  8026a9:	0f b6 d0             	movzbl %al,%edx
  8026ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026af:	8a 00                	mov    (%eax),%al
  8026b1:	0f b6 c0             	movzbl %al,%eax
  8026b4:	29 c2                	sub    %eax,%edx
  8026b6:	89 d0                	mov    %edx,%eax
}
  8026b8:	5d                   	pop    %ebp
  8026b9:	c3                   	ret    

008026ba <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8026ba:	55                   	push   %ebp
  8026bb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8026bd:	eb 09                	jmp    8026c8 <strncmp+0xe>
		n--, p++, q++;
  8026bf:	ff 4d 10             	decl   0x10(%ebp)
  8026c2:	ff 45 08             	incl   0x8(%ebp)
  8026c5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8026c8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026cc:	74 17                	je     8026e5 <strncmp+0x2b>
  8026ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d1:	8a 00                	mov    (%eax),%al
  8026d3:	84 c0                	test   %al,%al
  8026d5:	74 0e                	je     8026e5 <strncmp+0x2b>
  8026d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026da:	8a 10                	mov    (%eax),%dl
  8026dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026df:	8a 00                	mov    (%eax),%al
  8026e1:	38 c2                	cmp    %al,%dl
  8026e3:	74 da                	je     8026bf <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8026e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026e9:	75 07                	jne    8026f2 <strncmp+0x38>
		return 0;
  8026eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8026f0:	eb 14                	jmp    802706 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8026f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f5:	8a 00                	mov    (%eax),%al
  8026f7:	0f b6 d0             	movzbl %al,%edx
  8026fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026fd:	8a 00                	mov    (%eax),%al
  8026ff:	0f b6 c0             	movzbl %al,%eax
  802702:	29 c2                	sub    %eax,%edx
  802704:	89 d0                	mov    %edx,%eax
}
  802706:	5d                   	pop    %ebp
  802707:	c3                   	ret    

00802708 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802708:	55                   	push   %ebp
  802709:	89 e5                	mov    %esp,%ebp
  80270b:	83 ec 04             	sub    $0x4,%esp
  80270e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802711:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802714:	eb 12                	jmp    802728 <strchr+0x20>
		if (*s == c)
  802716:	8b 45 08             	mov    0x8(%ebp),%eax
  802719:	8a 00                	mov    (%eax),%al
  80271b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80271e:	75 05                	jne    802725 <strchr+0x1d>
			return (char *) s;
  802720:	8b 45 08             	mov    0x8(%ebp),%eax
  802723:	eb 11                	jmp    802736 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802725:	ff 45 08             	incl   0x8(%ebp)
  802728:	8b 45 08             	mov    0x8(%ebp),%eax
  80272b:	8a 00                	mov    (%eax),%al
  80272d:	84 c0                	test   %al,%al
  80272f:	75 e5                	jne    802716 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802731:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802736:	c9                   	leave  
  802737:	c3                   	ret    

00802738 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802738:	55                   	push   %ebp
  802739:	89 e5                	mov    %esp,%ebp
  80273b:	83 ec 04             	sub    $0x4,%esp
  80273e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802741:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802744:	eb 0d                	jmp    802753 <strfind+0x1b>
		if (*s == c)
  802746:	8b 45 08             	mov    0x8(%ebp),%eax
  802749:	8a 00                	mov    (%eax),%al
  80274b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80274e:	74 0e                	je     80275e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802750:	ff 45 08             	incl   0x8(%ebp)
  802753:	8b 45 08             	mov    0x8(%ebp),%eax
  802756:	8a 00                	mov    (%eax),%al
  802758:	84 c0                	test   %al,%al
  80275a:	75 ea                	jne    802746 <strfind+0xe>
  80275c:	eb 01                	jmp    80275f <strfind+0x27>
		if (*s == c)
			break;
  80275e:	90                   	nop
	return (char *) s;
  80275f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802762:	c9                   	leave  
  802763:	c3                   	ret    

00802764 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802764:	55                   	push   %ebp
  802765:	89 e5                	mov    %esp,%ebp
  802767:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80276a:	8b 45 08             	mov    0x8(%ebp),%eax
  80276d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802770:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802774:	76 63                	jbe    8027d9 <memset+0x75>
		uint64 data_block = c;
  802776:	8b 45 0c             	mov    0xc(%ebp),%eax
  802779:	99                   	cltd   
  80277a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80277d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802780:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802783:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802786:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80278a:	c1 e0 08             	shl    $0x8,%eax
  80278d:	09 45 f0             	or     %eax,-0x10(%ebp)
  802790:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802793:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802796:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802799:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80279d:	c1 e0 10             	shl    $0x10,%eax
  8027a0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8027a3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8027a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ac:	89 c2                	mov    %eax,%edx
  8027ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8027b3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8027b6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8027b9:	eb 18                	jmp    8027d3 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8027bb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8027be:	8d 41 08             	lea    0x8(%ecx),%eax
  8027c1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8027c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ca:	89 01                	mov    %eax,(%ecx)
  8027cc:	89 51 04             	mov    %edx,0x4(%ecx)
  8027cf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8027d3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8027d7:	77 e2                	ja     8027bb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8027d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027dd:	74 23                	je     802802 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8027df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027e2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027e5:	eb 0e                	jmp    8027f5 <memset+0x91>
			*p8++ = (uint8)c;
  8027e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027ea:	8d 50 01             	lea    0x1(%eax),%edx
  8027ed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027f3:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8027f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8027f8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027fb:	89 55 10             	mov    %edx,0x10(%ebp)
  8027fe:	85 c0                	test   %eax,%eax
  802800:	75 e5                	jne    8027e7 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802802:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802805:	c9                   	leave  
  802806:	c3                   	ret    

00802807 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802807:	55                   	push   %ebp
  802808:	89 e5                	mov    %esp,%ebp
  80280a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80280d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802810:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802813:	8b 45 08             	mov    0x8(%ebp),%eax
  802816:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802819:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80281d:	76 24                	jbe    802843 <memcpy+0x3c>
		while(n >= 8){
  80281f:	eb 1c                	jmp    80283d <memcpy+0x36>
			*d64 = *s64;
  802821:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802824:	8b 50 04             	mov    0x4(%eax),%edx
  802827:	8b 00                	mov    (%eax),%eax
  802829:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80282c:	89 01                	mov    %eax,(%ecx)
  80282e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802831:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802835:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802839:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80283d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802841:	77 de                	ja     802821 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802843:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802847:	74 31                	je     80287a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802849:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80284c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80284f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802852:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802855:	eb 16                	jmp    80286d <memcpy+0x66>
			*d8++ = *s8++;
  802857:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80285a:	8d 50 01             	lea    0x1(%eax),%edx
  80285d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802860:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802863:	8d 4a 01             	lea    0x1(%edx),%ecx
  802866:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802869:	8a 12                	mov    (%edx),%dl
  80286b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80286d:	8b 45 10             	mov    0x10(%ebp),%eax
  802870:	8d 50 ff             	lea    -0x1(%eax),%edx
  802873:	89 55 10             	mov    %edx,0x10(%ebp)
  802876:	85 c0                	test   %eax,%eax
  802878:	75 dd                	jne    802857 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80287a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80287d:	c9                   	leave  
  80287e:	c3                   	ret    

0080287f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80287f:	55                   	push   %ebp
  802880:	89 e5                	mov    %esp,%ebp
  802882:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802885:	8b 45 0c             	mov    0xc(%ebp),%eax
  802888:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80288b:	8b 45 08             	mov    0x8(%ebp),%eax
  80288e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802891:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802894:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802897:	73 50                	jae    8028e9 <memmove+0x6a>
  802899:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80289c:	8b 45 10             	mov    0x10(%ebp),%eax
  80289f:	01 d0                	add    %edx,%eax
  8028a1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8028a4:	76 43                	jbe    8028e9 <memmove+0x6a>
		s += n;
  8028a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8028ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8028af:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8028b2:	eb 10                	jmp    8028c4 <memmove+0x45>
			*--d = *--s;
  8028b4:	ff 4d f8             	decl   -0x8(%ebp)
  8028b7:	ff 4d fc             	decl   -0x4(%ebp)
  8028ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028bd:	8a 10                	mov    (%eax),%dl
  8028bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028c2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8028c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8028c7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ca:	89 55 10             	mov    %edx,0x10(%ebp)
  8028cd:	85 c0                	test   %eax,%eax
  8028cf:	75 e3                	jne    8028b4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8028d1:	eb 23                	jmp    8028f6 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8028d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028d6:	8d 50 01             	lea    0x1(%eax),%edx
  8028d9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8028dc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8028df:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028e2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8028e5:	8a 12                	mov    (%edx),%dl
  8028e7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8028e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8028ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8028f2:	85 c0                	test   %eax,%eax
  8028f4:	75 dd                	jne    8028d3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8028f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028f9:	c9                   	leave  
  8028fa:	c3                   	ret    

008028fb <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8028fb:	55                   	push   %ebp
  8028fc:	89 e5                	mov    %esp,%ebp
  8028fe:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802901:	8b 45 08             	mov    0x8(%ebp),%eax
  802904:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802907:	8b 45 0c             	mov    0xc(%ebp),%eax
  80290a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80290d:	eb 2a                	jmp    802939 <memcmp+0x3e>
		if (*s1 != *s2)
  80290f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802912:	8a 10                	mov    (%eax),%dl
  802914:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802917:	8a 00                	mov    (%eax),%al
  802919:	38 c2                	cmp    %al,%dl
  80291b:	74 16                	je     802933 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80291d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802920:	8a 00                	mov    (%eax),%al
  802922:	0f b6 d0             	movzbl %al,%edx
  802925:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802928:	8a 00                	mov    (%eax),%al
  80292a:	0f b6 c0             	movzbl %al,%eax
  80292d:	29 c2                	sub    %eax,%edx
  80292f:	89 d0                	mov    %edx,%eax
  802931:	eb 18                	jmp    80294b <memcmp+0x50>
		s1++, s2++;
  802933:	ff 45 fc             	incl   -0x4(%ebp)
  802936:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802939:	8b 45 10             	mov    0x10(%ebp),%eax
  80293c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80293f:	89 55 10             	mov    %edx,0x10(%ebp)
  802942:	85 c0                	test   %eax,%eax
  802944:	75 c9                	jne    80290f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802946:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80294b:	c9                   	leave  
  80294c:	c3                   	ret    

0080294d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80294d:	55                   	push   %ebp
  80294e:	89 e5                	mov    %esp,%ebp
  802950:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802953:	8b 55 08             	mov    0x8(%ebp),%edx
  802956:	8b 45 10             	mov    0x10(%ebp),%eax
  802959:	01 d0                	add    %edx,%eax
  80295b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80295e:	eb 15                	jmp    802975 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802960:	8b 45 08             	mov    0x8(%ebp),%eax
  802963:	8a 00                	mov    (%eax),%al
  802965:	0f b6 d0             	movzbl %al,%edx
  802968:	8b 45 0c             	mov    0xc(%ebp),%eax
  80296b:	0f b6 c0             	movzbl %al,%eax
  80296e:	39 c2                	cmp    %eax,%edx
  802970:	74 0d                	je     80297f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802972:	ff 45 08             	incl   0x8(%ebp)
  802975:	8b 45 08             	mov    0x8(%ebp),%eax
  802978:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80297b:	72 e3                	jb     802960 <memfind+0x13>
  80297d:	eb 01                	jmp    802980 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80297f:	90                   	nop
	return (void *) s;
  802980:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802983:	c9                   	leave  
  802984:	c3                   	ret    

00802985 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802985:	55                   	push   %ebp
  802986:	89 e5                	mov    %esp,%ebp
  802988:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80298b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802992:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802999:	eb 03                	jmp    80299e <strtol+0x19>
		s++;
  80299b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80299e:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a1:	8a 00                	mov    (%eax),%al
  8029a3:	3c 20                	cmp    $0x20,%al
  8029a5:	74 f4                	je     80299b <strtol+0x16>
  8029a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029aa:	8a 00                	mov    (%eax),%al
  8029ac:	3c 09                	cmp    $0x9,%al
  8029ae:	74 eb                	je     80299b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8029b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b3:	8a 00                	mov    (%eax),%al
  8029b5:	3c 2b                	cmp    $0x2b,%al
  8029b7:	75 05                	jne    8029be <strtol+0x39>
		s++;
  8029b9:	ff 45 08             	incl   0x8(%ebp)
  8029bc:	eb 13                	jmp    8029d1 <strtol+0x4c>
	else if (*s == '-')
  8029be:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c1:	8a 00                	mov    (%eax),%al
  8029c3:	3c 2d                	cmp    $0x2d,%al
  8029c5:	75 0a                	jne    8029d1 <strtol+0x4c>
		s++, neg = 1;
  8029c7:	ff 45 08             	incl   0x8(%ebp)
  8029ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8029d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029d5:	74 06                	je     8029dd <strtol+0x58>
  8029d7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8029db:	75 20                	jne    8029fd <strtol+0x78>
  8029dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e0:	8a 00                	mov    (%eax),%al
  8029e2:	3c 30                	cmp    $0x30,%al
  8029e4:	75 17                	jne    8029fd <strtol+0x78>
  8029e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e9:	40                   	inc    %eax
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	3c 78                	cmp    $0x78,%al
  8029ee:	75 0d                	jne    8029fd <strtol+0x78>
		s += 2, base = 16;
  8029f0:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8029f4:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8029fb:	eb 28                	jmp    802a25 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8029fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a01:	75 15                	jne    802a18 <strtol+0x93>
  802a03:	8b 45 08             	mov    0x8(%ebp),%eax
  802a06:	8a 00                	mov    (%eax),%al
  802a08:	3c 30                	cmp    $0x30,%al
  802a0a:	75 0c                	jne    802a18 <strtol+0x93>
		s++, base = 8;
  802a0c:	ff 45 08             	incl   0x8(%ebp)
  802a0f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802a16:	eb 0d                	jmp    802a25 <strtol+0xa0>
	else if (base == 0)
  802a18:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a1c:	75 07                	jne    802a25 <strtol+0xa0>
		base = 10;
  802a1e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802a25:	8b 45 08             	mov    0x8(%ebp),%eax
  802a28:	8a 00                	mov    (%eax),%al
  802a2a:	3c 2f                	cmp    $0x2f,%al
  802a2c:	7e 19                	jle    802a47 <strtol+0xc2>
  802a2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a31:	8a 00                	mov    (%eax),%al
  802a33:	3c 39                	cmp    $0x39,%al
  802a35:	7f 10                	jg     802a47 <strtol+0xc2>
			dig = *s - '0';
  802a37:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3a:	8a 00                	mov    (%eax),%al
  802a3c:	0f be c0             	movsbl %al,%eax
  802a3f:	83 e8 30             	sub    $0x30,%eax
  802a42:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a45:	eb 42                	jmp    802a89 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802a47:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4a:	8a 00                	mov    (%eax),%al
  802a4c:	3c 60                	cmp    $0x60,%al
  802a4e:	7e 19                	jle    802a69 <strtol+0xe4>
  802a50:	8b 45 08             	mov    0x8(%ebp),%eax
  802a53:	8a 00                	mov    (%eax),%al
  802a55:	3c 7a                	cmp    $0x7a,%al
  802a57:	7f 10                	jg     802a69 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802a59:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5c:	8a 00                	mov    (%eax),%al
  802a5e:	0f be c0             	movsbl %al,%eax
  802a61:	83 e8 57             	sub    $0x57,%eax
  802a64:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a67:	eb 20                	jmp    802a89 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802a69:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6c:	8a 00                	mov    (%eax),%al
  802a6e:	3c 40                	cmp    $0x40,%al
  802a70:	7e 39                	jle    802aab <strtol+0x126>
  802a72:	8b 45 08             	mov    0x8(%ebp),%eax
  802a75:	8a 00                	mov    (%eax),%al
  802a77:	3c 5a                	cmp    $0x5a,%al
  802a79:	7f 30                	jg     802aab <strtol+0x126>
			dig = *s - 'A' + 10;
  802a7b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7e:	8a 00                	mov    (%eax),%al
  802a80:	0f be c0             	movsbl %al,%eax
  802a83:	83 e8 37             	sub    $0x37,%eax
  802a86:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802a89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a8c:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a8f:	7d 19                	jge    802aaa <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802a91:	ff 45 08             	incl   0x8(%ebp)
  802a94:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a97:	0f af 45 10          	imul   0x10(%ebp),%eax
  802a9b:	89 c2                	mov    %eax,%edx
  802a9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa0:	01 d0                	add    %edx,%eax
  802aa2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802aa5:	e9 7b ff ff ff       	jmp    802a25 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802aaa:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802aab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802aaf:	74 08                	je     802ab9 <strtol+0x134>
		*endptr = (char *) s;
  802ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab4:	8b 55 08             	mov    0x8(%ebp),%edx
  802ab7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ab9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802abd:	74 07                	je     802ac6 <strtol+0x141>
  802abf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ac2:	f7 d8                	neg    %eax
  802ac4:	eb 03                	jmp    802ac9 <strtol+0x144>
  802ac6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ac9:	c9                   	leave  
  802aca:	c3                   	ret    

00802acb <ltostr>:

void
ltostr(long value, char *str)
{
  802acb:	55                   	push   %ebp
  802acc:	89 e5                	mov    %esp,%ebp
  802ace:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ad1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802ad8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802adf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ae3:	79 13                	jns    802af8 <ltostr+0x2d>
	{
		neg = 1;
  802ae5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802aec:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aef:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802af2:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802af5:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802af8:	8b 45 08             	mov    0x8(%ebp),%eax
  802afb:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802b00:	99                   	cltd   
  802b01:	f7 f9                	idiv   %ecx
  802b03:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802b06:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b09:	8d 50 01             	lea    0x1(%eax),%edx
  802b0c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b0f:	89 c2                	mov    %eax,%edx
  802b11:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b14:	01 d0                	add    %edx,%eax
  802b16:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b19:	83 c2 30             	add    $0x30,%edx
  802b1c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802b1e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802b21:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802b26:	f7 e9                	imul   %ecx
  802b28:	c1 fa 02             	sar    $0x2,%edx
  802b2b:	89 c8                	mov    %ecx,%eax
  802b2d:	c1 f8 1f             	sar    $0x1f,%eax
  802b30:	29 c2                	sub    %eax,%edx
  802b32:	89 d0                	mov    %edx,%eax
  802b34:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802b37:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b3b:	75 bb                	jne    802af8 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802b3d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802b44:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b47:	48                   	dec    %eax
  802b48:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802b4b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b4f:	74 3d                	je     802b8e <ltostr+0xc3>
		start = 1 ;
  802b51:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802b58:	eb 34                	jmp    802b8e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802b5a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b60:	01 d0                	add    %edx,%eax
  802b62:	8a 00                	mov    (%eax),%al
  802b64:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802b67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b6d:	01 c2                	add    %eax,%edx
  802b6f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802b72:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b75:	01 c8                	add    %ecx,%eax
  802b77:	8a 00                	mov    (%eax),%al
  802b79:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802b7b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b81:	01 c2                	add    %eax,%edx
  802b83:	8a 45 eb             	mov    -0x15(%ebp),%al
  802b86:	88 02                	mov    %al,(%edx)
		start++ ;
  802b88:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802b8b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802b8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b91:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b94:	7c c4                	jl     802b5a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802b96:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802b99:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b9c:	01 d0                	add    %edx,%eax
  802b9e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ba1:	90                   	nop
  802ba2:	c9                   	leave  
  802ba3:	c3                   	ret    

00802ba4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ba4:	55                   	push   %ebp
  802ba5:	89 e5                	mov    %esp,%ebp
  802ba7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802baa:	ff 75 08             	pushl  0x8(%ebp)
  802bad:	e8 c4 f9 ff ff       	call   802576 <strlen>
  802bb2:	83 c4 04             	add    $0x4,%esp
  802bb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802bb8:	ff 75 0c             	pushl  0xc(%ebp)
  802bbb:	e8 b6 f9 ff ff       	call   802576 <strlen>
  802bc0:	83 c4 04             	add    $0x4,%esp
  802bc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802bc6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802bcd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802bd4:	eb 17                	jmp    802bed <strcconcat+0x49>
		final[s] = str1[s] ;
  802bd6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bd9:	8b 45 10             	mov    0x10(%ebp),%eax
  802bdc:	01 c2                	add    %eax,%edx
  802bde:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802be1:	8b 45 08             	mov    0x8(%ebp),%eax
  802be4:	01 c8                	add    %ecx,%eax
  802be6:	8a 00                	mov    (%eax),%al
  802be8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802bea:	ff 45 fc             	incl   -0x4(%ebp)
  802bed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bf0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf3:	7c e1                	jl     802bd6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802bf5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802bfc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802c03:	eb 1f                	jmp    802c24 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802c05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c08:	8d 50 01             	lea    0x1(%eax),%edx
  802c0b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802c0e:	89 c2                	mov    %eax,%edx
  802c10:	8b 45 10             	mov    0x10(%ebp),%eax
  802c13:	01 c2                	add    %eax,%edx
  802c15:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1b:	01 c8                	add    %ecx,%eax
  802c1d:	8a 00                	mov    (%eax),%al
  802c1f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802c21:	ff 45 f8             	incl   -0x8(%ebp)
  802c24:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c27:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c2a:	7c d9                	jl     802c05 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802c2c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c2f:	8b 45 10             	mov    0x10(%ebp),%eax
  802c32:	01 d0                	add    %edx,%eax
  802c34:	c6 00 00             	movb   $0x0,(%eax)
}
  802c37:	90                   	nop
  802c38:	c9                   	leave  
  802c39:	c3                   	ret    

00802c3a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802c3a:	55                   	push   %ebp
  802c3b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802c3d:	8b 45 14             	mov    0x14(%ebp),%eax
  802c40:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802c46:	8b 45 14             	mov    0x14(%ebp),%eax
  802c49:	8b 00                	mov    (%eax),%eax
  802c4b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c52:	8b 45 10             	mov    0x10(%ebp),%eax
  802c55:	01 d0                	add    %edx,%eax
  802c57:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c5d:	eb 0c                	jmp    802c6b <strsplit+0x31>
			*string++ = 0;
  802c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c62:	8d 50 01             	lea    0x1(%eax),%edx
  802c65:	89 55 08             	mov    %edx,0x8(%ebp)
  802c68:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6e:	8a 00                	mov    (%eax),%al
  802c70:	84 c0                	test   %al,%al
  802c72:	74 18                	je     802c8c <strsplit+0x52>
  802c74:	8b 45 08             	mov    0x8(%ebp),%eax
  802c77:	8a 00                	mov    (%eax),%al
  802c79:	0f be c0             	movsbl %al,%eax
  802c7c:	50                   	push   %eax
  802c7d:	ff 75 0c             	pushl  0xc(%ebp)
  802c80:	e8 83 fa ff ff       	call   802708 <strchr>
  802c85:	83 c4 08             	add    $0x8,%esp
  802c88:	85 c0                	test   %eax,%eax
  802c8a:	75 d3                	jne    802c5f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8f:	8a 00                	mov    (%eax),%al
  802c91:	84 c0                	test   %al,%al
  802c93:	74 5a                	je     802cef <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802c95:	8b 45 14             	mov    0x14(%ebp),%eax
  802c98:	8b 00                	mov    (%eax),%eax
  802c9a:	83 f8 0f             	cmp    $0xf,%eax
  802c9d:	75 07                	jne    802ca6 <strsplit+0x6c>
		{
			return 0;
  802c9f:	b8 00 00 00 00       	mov    $0x0,%eax
  802ca4:	eb 66                	jmp    802d0c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802ca6:	8b 45 14             	mov    0x14(%ebp),%eax
  802ca9:	8b 00                	mov    (%eax),%eax
  802cab:	8d 48 01             	lea    0x1(%eax),%ecx
  802cae:	8b 55 14             	mov    0x14(%ebp),%edx
  802cb1:	89 0a                	mov    %ecx,(%edx)
  802cb3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802cba:	8b 45 10             	mov    0x10(%ebp),%eax
  802cbd:	01 c2                	add    %eax,%edx
  802cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802cc4:	eb 03                	jmp    802cc9 <strsplit+0x8f>
			string++;
  802cc6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  802ccc:	8a 00                	mov    (%eax),%al
  802cce:	84 c0                	test   %al,%al
  802cd0:	74 8b                	je     802c5d <strsplit+0x23>
  802cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd5:	8a 00                	mov    (%eax),%al
  802cd7:	0f be c0             	movsbl %al,%eax
  802cda:	50                   	push   %eax
  802cdb:	ff 75 0c             	pushl  0xc(%ebp)
  802cde:	e8 25 fa ff ff       	call   802708 <strchr>
  802ce3:	83 c4 08             	add    $0x8,%esp
  802ce6:	85 c0                	test   %eax,%eax
  802ce8:	74 dc                	je     802cc6 <strsplit+0x8c>
			string++;
	}
  802cea:	e9 6e ff ff ff       	jmp    802c5d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802cef:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802cf0:	8b 45 14             	mov    0x14(%ebp),%eax
  802cf3:	8b 00                	mov    (%eax),%eax
  802cf5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802cfc:	8b 45 10             	mov    0x10(%ebp),%eax
  802cff:	01 d0                	add    %edx,%eax
  802d01:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802d07:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802d0c:	c9                   	leave  
  802d0d:	c3                   	ret    

00802d0e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802d0e:	55                   	push   %ebp
  802d0f:	89 e5                	mov    %esp,%ebp
  802d11:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802d14:	8b 45 08             	mov    0x8(%ebp),%eax
  802d17:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802d1a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d21:	eb 4a                	jmp    802d6d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802d23:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d26:	8b 45 08             	mov    0x8(%ebp),%eax
  802d29:	01 c2                	add    %eax,%edx
  802d2b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d31:	01 c8                	add    %ecx,%eax
  802d33:	8a 00                	mov    (%eax),%al
  802d35:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802d37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d3d:	01 d0                	add    %edx,%eax
  802d3f:	8a 00                	mov    (%eax),%al
  802d41:	3c 40                	cmp    $0x40,%al
  802d43:	7e 25                	jle    802d6a <str2lower+0x5c>
  802d45:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d48:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d4b:	01 d0                	add    %edx,%eax
  802d4d:	8a 00                	mov    (%eax),%al
  802d4f:	3c 5a                	cmp    $0x5a,%al
  802d51:	7f 17                	jg     802d6a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802d53:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d56:	8b 45 08             	mov    0x8(%ebp),%eax
  802d59:	01 d0                	add    %edx,%eax
  802d5b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d5e:	8b 55 08             	mov    0x8(%ebp),%edx
  802d61:	01 ca                	add    %ecx,%edx
  802d63:	8a 12                	mov    (%edx),%dl
  802d65:	83 c2 20             	add    $0x20,%edx
  802d68:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802d6a:	ff 45 fc             	incl   -0x4(%ebp)
  802d6d:	ff 75 0c             	pushl  0xc(%ebp)
  802d70:	e8 01 f8 ff ff       	call   802576 <strlen>
  802d75:	83 c4 04             	add    $0x4,%esp
  802d78:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d7b:	7f a6                	jg     802d23 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802d7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d80:	c9                   	leave  
  802d81:	c3                   	ret    

00802d82 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802d82:	55                   	push   %ebp
  802d83:	89 e5                	mov    %esp,%ebp
  802d85:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802d88:	a1 10 60 80 00       	mov    0x806010,%eax
  802d8d:	85 c0                	test   %eax,%eax
  802d8f:	74 2d                	je     802dbe <uheap_init+0x3c>
	{
		buddy_init();
  802d91:	e8 e9 0d 00 00       	call   803b7f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802d96:	e8 93 0c 00 00       	call   803a2e <sys_get_uheap_strategy>
  802d9b:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802da0:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802da7:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802daa:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802db1:	00 00 80 
		__firstTimeFlag = 0;
  802db4:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802dbb:	00 00 00 
	}
}
  802dbe:	90                   	nop
  802dbf:	c9                   	leave  
  802dc0:	c3                   	ret    

00802dc1 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802dc1:	55                   	push   %ebp
  802dc2:	89 e5                	mov    %esp,%ebp
  802dc4:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dca:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802dcd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802dd0:	05 00 00 00 80       	add    $0x80000000,%eax
  802dd5:	c1 e8 0c             	shr    $0xc,%eax
  802dd8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802ddb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802dde:	c9                   	leave  
  802ddf:	c3                   	ret    

00802de0 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802de0:	55                   	push   %ebp
  802de1:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802de3:	8b 45 08             	mov    0x8(%ebp),%eax
  802de6:	05 00 00 08 00       	add    $0x80000,%eax
  802deb:	c1 e0 0c             	shl    $0xc,%eax
}
  802dee:	5d                   	pop    %ebp
  802def:	c3                   	ret    

00802df0 <uremgap>:

void uremgap(uint32 curgap)
{
  802df0:	55                   	push   %ebp
  802df1:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802df3:	8b 45 08             	mov    0x8(%ebp),%eax
  802df6:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802dfd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e02:	74 1d                	je     802e21 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802e04:	8b 45 08             	mov    0x8(%ebp),%eax
  802e07:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e0e:	8b 55 08             	mov    0x8(%ebp),%edx
  802e11:	8b 14 95 a0 63 ac 00 	mov    0xac63a0(,%edx,4),%edx
  802e18:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
  802e1f:	eb 0f                	jmp    802e30 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802e21:	8b 45 08             	mov    0x8(%ebp),%eax
  802e24:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802e2b:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802e30:	8b 45 08             	mov    0x8(%ebp),%eax
  802e33:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802e3a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e3f:	74 1d                	je     802e5e <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802e41:	8b 45 08             	mov    0x8(%ebp),%eax
  802e44:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802e4b:	8b 55 08             	mov    0x8(%ebp),%edx
  802e4e:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802e55:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802e5c:	eb 0f                	jmp    802e6d <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e61:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e68:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e70:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802e77:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e7e:	c7 04 85 a0 63 ac 00 	movl   $0xa0000000,0xac63a0(,%eax,4)
  802e85:	00 00 00 a0 
}
  802e89:	90                   	nop
  802e8a:	5d                   	pop    %ebp
  802e8b:	c3                   	ret    

00802e8c <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802e8c:	55                   	push   %ebp
  802e8d:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802e8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e92:	8b 55 08             	mov    0x8(%ebp),%edx
  802e95:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)

    if (idxafter == UMAXXING)
  802e9c:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802ea3:	75 1a                	jne    802ebf <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802ea5:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802eab:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eae:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        UFirstGap = curgap;
  802eb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb8:	a3 08 60 80 00       	mov    %eax,0x806008
  802ebd:	eb 21                	jmp    802ee0 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec2:	8b 14 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%edx
  802ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ecc:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        unext[idxafter] = curgap;
  802ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed6:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ed9:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802ee0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ee3:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802eea:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802eef:	74 16                	je     802f07 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802ef1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ef4:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802efb:	8b 55 0c             	mov    0xc(%ebp),%edx
  802efe:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802f05:	eb 08                	jmp    802f0f <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802f07:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f0a:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802f0f:	90                   	nop
  802f10:	5d                   	pop    %ebp
  802f11:	c3                   	ret    

00802f12 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802f12:	55                   	push   %ebp
  802f13:	89 e5                	mov    %esp,%ebp
  802f15:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802f18:	83 ec 0c             	sub    $0xc,%esp
  802f1b:	68 00 10 00 00       	push   $0x1000
  802f20:	e8 7b 00 00 00       	call   802fa0 <malloc>
  802f25:	83 c4 10             	add    $0x10,%esp
  802f28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802f2b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f2f:	75 07                	jne    802f38 <create_buddy_space+0x26>
  802f31:	b8 00 00 00 00       	mov    $0x0,%eax
  802f36:	eb 22                	jmp    802f5a <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802f38:	83 ec 0c             	sub    $0xc,%esp
  802f3b:	ff 75 f4             	pushl  -0xc(%ebp)
  802f3e:	e8 7e fe ff ff       	call   802dc1 <ugetindex>
  802f43:	83 c4 10             	add    $0x10,%esp
  802f46:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4c:	c7 04 85 c0 63 b4 00 	movl   $0x1,0xb463c0(,%eax,4)
  802f53:	01 00 00 00 
	return va;
  802f57:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f5a:	c9                   	leave  
  802f5b:	c3                   	ret    

00802f5c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802f5c:	55                   	push   %ebp
  802f5d:	89 e5                	mov    %esp,%ebp
  802f5f:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  802f62:	8b 45 08             	mov    0x8(%ebp),%eax
  802f65:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f6b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802f70:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  802f73:	ff 75 08             	pushl  0x8(%ebp)
  802f76:	e8 46 fe ff ff       	call   802dc1 <ugetindex>
  802f7b:	83 c4 04             	add    $0x4,%esp
  802f7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  802f81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f84:	c7 04 85 c0 63 b4 00 	movl   $0x0,0xb463c0(,%eax,4)
  802f8b:	00 00 00 00 
	free(va);
  802f8f:	83 ec 0c             	sub    $0xc,%esp
  802f92:	ff 75 08             	pushl  0x8(%ebp)
  802f95:	e8 50 02 00 00       	call   8031ea <free>
  802f9a:	83 c4 10             	add    $0x10,%esp
}
  802f9d:	90                   	nop
  802f9e:	c9                   	leave  
  802f9f:	c3                   	ret    

00802fa0 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802fa0:	55                   	push   %ebp
  802fa1:	89 e5                	mov    %esp,%ebp
  802fa3:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802fa6:	e8 d7 fd ff ff       	call   802d82 <uheap_init>
	if (size == 0) return NULL ;
  802fab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802faf:	75 0a                	jne    802fbb <malloc+0x1b>
  802fb1:	b8 00 00 00 00       	mov    $0x0,%eax
  802fb6:	e9 2d 02 00 00       	jmp    8031e8 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbe:	83 c0 0a             	add    $0xa,%eax
  802fc1:	3d 00 08 00 00       	cmp    $0x800,%eax
  802fc6:	77 13                	ja     802fdb <malloc+0x3b>
  802fc8:	83 ec 0c             	sub    $0xc,%esp
  802fcb:	ff 75 08             	pushl  0x8(%ebp)
  802fce:	e8 66 0c 00 00       	call   803c39 <alloc_block>
  802fd3:	83 c4 10             	add    $0x10,%esp
  802fd6:	e9 0d 02 00 00       	jmp    8031e8 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  802fdb:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802fe2:	8b 55 08             	mov    0x8(%ebp),%edx
  802fe5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fe8:	01 d0                	add    %edx,%eax
  802fea:	48                   	dec    %eax
  802feb:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802fee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ff1:	ba 00 00 00 00       	mov    $0x0,%edx
  802ff6:	f7 75 ec             	divl   -0x14(%ebp)
  802ff9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ffc:	29 d0                	sub    %edx,%eax
  802ffe:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803001:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803008:	76 0a                	jbe    803014 <malloc+0x74>
  80300a:	b8 00 00 00 00       	mov    $0x0,%eax
  80300f:	e9 d4 01 00 00       	jmp    8031e8 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  803014:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80301b:	a1 08 60 80 00       	mov    0x806008,%eax
  803020:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803023:	eb 4b                	jmp    803070 <malloc+0xd0>
	{
		if(usz[cur] == size){
  803025:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803028:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80302f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803032:	75 08                	jne    80303c <malloc+0x9c>
			mx = cur;
  803034:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803037:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80303a:	eb 3d                	jmp    803079 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80303c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803043:	74 18                	je     80305d <malloc+0xbd>
  803045:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803048:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  80304f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803052:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803059:	39 c2                	cmp    %eax,%edx
  80305b:	73 06                	jae    803063 <malloc+0xc3>
  80305d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803060:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803063:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803066:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  80306d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803070:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803077:	75 ac                	jne    803025 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803079:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803080:	0f 84 a3 00 00 00    	je     803129 <malloc+0x189>
  803086:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803089:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803090:	3b 45 08             	cmp    0x8(%ebp),%eax
  803093:	0f 86 90 00 00 00    	jbe    803129 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  803099:	83 ec 0c             	sub    $0xc,%esp
  80309c:	ff 75 f0             	pushl  -0x10(%ebp)
  80309f:	e8 3c fd ff ff       	call   802de0 <ugetaddr>
  8030a4:	83 c4 10             	add    $0x10,%esp
  8030a7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8030aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ad:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8030b4:	2b 45 08             	sub    0x8(%ebp),%eax
  8030b7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8030ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bd:	c1 e8 0c             	shr    $0xc,%eax
  8030c0:	89 c2                	mov    %eax,%edx
  8030c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c5:	01 d0                	add    %edx,%eax
  8030c7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8030ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cd:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  8030d4:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8030d7:	83 ec 0c             	sub    $0xc,%esp
  8030da:	ff 75 f0             	pushl  -0x10(%ebp)
  8030dd:	e8 0e fd ff ff       	call   802df0 <uremgap>
  8030e2:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8030e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8030eb:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		usz[newadd] = newsz;
  8030f2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030f5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030f8:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uaddgap(prv, newadd);
  8030ff:	83 ec 08             	sub    $0x8,%esp
  803102:	ff 75 dc             	pushl  -0x24(%ebp)
  803105:	ff 75 d8             	pushl  -0x28(%ebp)
  803108:	e8 7f fd ff ff       	call   802e8c <uaddgap>
  80310d:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803110:	83 ec 08             	sub    $0x8,%esp
  803113:	ff 75 08             	pushl  0x8(%ebp)
  803116:	ff 75 e4             	pushl  -0x1c(%ebp)
  803119:	e8 45 0a 00 00       	call   803b63 <sys_allocate_user_mem>
  80311e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803121:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803124:	e9 bf 00 00 00       	jmp    8031e8 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803129:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803130:	74 51                	je     803183 <malloc+0x1e3>
  803132:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803135:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80313c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80313f:	75 42                	jne    803183 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  803141:	83 ec 0c             	sub    $0xc,%esp
  803144:	ff 75 f0             	pushl  -0x10(%ebp)
  803147:	e8 94 fc ff ff       	call   802de0 <ugetaddr>
  80314c:	83 c4 10             	add    $0x10,%esp
  80314f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803152:	83 ec 0c             	sub    $0xc,%esp
  803155:	ff 75 f0             	pushl  -0x10(%ebp)
  803158:	e8 93 fc ff ff       	call   802df0 <uremgap>
  80315d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803160:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803163:	8b 55 08             	mov    0x8(%ebp),%edx
  803166:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80316d:	83 ec 08             	sub    $0x8,%esp
  803170:	ff 75 08             	pushl  0x8(%ebp)
  803173:	ff 75 d4             	pushl  -0x2c(%ebp)
  803176:	e8 e8 09 00 00       	call   803b63 <sys_allocate_user_mem>
  80317b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80317e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803181:	eb 65                	jmp    8031e8 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803183:	a1 54 62 94 00       	mov    0x946254,%eax
  803188:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80318d:	29 c2                	sub    %eax,%edx
  80318f:	89 d0                	mov    %edx,%eax
  803191:	3b 45 08             	cmp    0x8(%ebp),%eax
  803194:	73 07                	jae    80319d <malloc+0x1fd>
  803196:	b8 00 00 00 00       	mov    $0x0,%eax
  80319b:	eb 4b                	jmp    8031e8 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  80319d:	a1 54 62 94 00       	mov    0x946254,%eax
  8031a2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8031a5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031a8:	83 ec 0c             	sub    $0xc,%esp
  8031ab:	50                   	push   %eax
  8031ac:	e8 10 fc ff ff       	call   802dc1 <ugetindex>
  8031b1:	83 c4 10             	add    $0x10,%esp
  8031b4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8031b7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031ba:	8b 55 08             	mov    0x8(%ebp),%edx
  8031bd:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uheapPageAllocBreak += size;
  8031c4:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8031ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8031cd:	01 d0                	add    %edx,%eax
  8031cf:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  8031d4:	83 ec 08             	sub    $0x8,%esp
  8031d7:	ff 75 08             	pushl  0x8(%ebp)
  8031da:	ff 75 d0             	pushl  -0x30(%ebp)
  8031dd:	e8 81 09 00 00       	call   803b63 <sys_allocate_user_mem>
  8031e2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8031e5:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8031e8:	c9                   	leave  
  8031e9:	c3                   	ret    

008031ea <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8031ea:	55                   	push   %ebp
  8031eb:	89 e5                	mov    %esp,%ebp
  8031ed:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8031f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8031f3:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8031f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031f9:	85 c0                	test   %eax,%eax
  8031fb:	0f 89 fd 01 00 00    	jns    8033fe <free+0x214>
  803201:	a1 54 62 94 00       	mov    0x946254,%eax
  803206:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803209:	0f 83 ef 01 00 00    	jae    8033fe <free+0x214>
  80320f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803213:	0f 84 e5 01 00 00    	je     8033fe <free+0x214>
	uint32 index = ugetindex((void*)va);
  803219:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80321c:	50                   	push   %eax
  80321d:	e8 9f fb ff ff       	call   802dc1 <ugetindex>
  803222:	83 c4 04             	add    $0x4,%esp
  803225:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803228:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80322b:	8b 04 85 c0 63 b4 00 	mov    0xb463c0(,%eax,4),%eax
  803232:	85 c0                	test   %eax,%eax
  803234:	74 13                	je     803249 <free+0x5f>
		free_block(virtual_address);
  803236:	83 ec 0c             	sub    $0xc,%esp
  803239:	ff 75 08             	pushl  0x8(%ebp)
  80323c:	e8 ae 0e 00 00       	call   8040ef <free_block>
  803241:	83 c4 10             	add    $0x10,%esp
		return;
  803244:	e9 b9 01 00 00       	jmp    803402 <free+0x218>
	}
	uint32 size = usz[index];
  803249:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80324c:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803253:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803256:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803259:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80325c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803263:	a1 08 60 80 00       	mov    0x806008,%eax
  803268:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80326b:	eb 1b                	jmp    803288 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80326d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803270:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803273:	73 1e                	jae    803293 <free+0xa9>
  803275:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803278:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80327b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80327e:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803285:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803288:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80328f:	75 dc                	jne    80326d <free+0x83>
  803291:	eb 01                	jmp    803294 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803293:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803294:	83 ec 08             	sub    $0x8,%esp
  803297:	ff 75 e0             	pushl  -0x20(%ebp)
  80329a:	ff 75 f0             	pushl  -0x10(%ebp)
  80329d:	e8 ea fb ff ff       	call   802e8c <uaddgap>
  8032a2:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8032a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a8:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8032af:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8032b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b5:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  8032bc:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8032bf:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8032c6:	74 55                	je     80331d <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8032c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032cb:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8032d2:	c1 e8 0c             	shr    $0xc,%eax
  8032d5:	89 c2                	mov    %eax,%edx
  8032d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032da:	01 d0                	add    %edx,%eax
  8032dc:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032df:	75 3c                	jne    80331d <free+0x133>
			usz[cur] += usz[nxt];
  8032e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032e4:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  8032eb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8032ee:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8032f5:	01 c2                	add    %eax,%edx
  8032f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032fa:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[nxt] = 0;
  803301:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803304:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  80330b:	00 00 00 00 
			uremgap(nxt);
  80330f:	83 ec 0c             	sub    $0xc,%esp
  803312:	ff 75 dc             	pushl  -0x24(%ebp)
  803315:	e8 d6 fa ff ff       	call   802df0 <uremgap>
  80331a:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80331d:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803324:	74 5b                	je     803381 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803326:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803329:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803330:	c1 e8 0c             	shr    $0xc,%eax
  803333:	89 c2                	mov    %eax,%edx
  803335:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803338:	01 d0                	add    %edx,%eax
  80333a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80333d:	75 42                	jne    803381 <free+0x197>
			usz[prv] += usz[cur];
  80333f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803342:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  803349:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80334c:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803353:	01 c2                	add    %eax,%edx
  803355:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803358:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[cur] = 0;
  80335f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803362:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803369:	00 00 00 00 
			uremgap(cur);
  80336d:	83 ec 0c             	sub    $0xc,%esp
  803370:	ff 75 e0             	pushl  -0x20(%ebp)
  803373:	e8 78 fa ff ff       	call   802df0 <uremgap>
  803378:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80337b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80337e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803381:	83 ec 08             	sub    $0x8,%esp
  803384:	ff 75 e4             	pushl  -0x1c(%ebp)
  803387:	ff 75 ec             	pushl  -0x14(%ebp)
  80338a:	e8 b8 07 00 00       	call   803b47 <sys_free_user_mem>
  80338f:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803392:	eb 5c                	jmp    8033f0 <free+0x206>
		uint32 tmp = ULastGap;
  803394:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803399:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80339c:	83 ec 0c             	sub    $0xc,%esp
  80339f:	ff 75 d4             	pushl  -0x2c(%ebp)
  8033a2:	e8 39 fa ff ff       	call   802de0 <ugetaddr>
  8033a7:	83 c4 10             	add    $0x10,%esp
  8033aa:	89 c2                	mov    %eax,%edx
  8033ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033af:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8033b6:	01 c2                	add    %eax,%edx
  8033b8:	a1 54 62 94 00       	mov    0x946254,%eax
  8033bd:	39 c2                	cmp    %eax,%edx
  8033bf:	75 40                	jne    803401 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8033c1:	83 ec 0c             	sub    $0xc,%esp
  8033c4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8033c7:	e8 14 fa ff ff       	call   802de0 <ugetaddr>
  8033cc:	83 c4 10             	add    $0x10,%esp
  8033cf:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  8033d4:	83 ec 0c             	sub    $0xc,%esp
  8033d7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8033da:	e8 11 fa ff ff       	call   802df0 <uremgap>
  8033df:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8033e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033e5:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  8033ec:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8033f0:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8033f5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8033fa:	75 98                	jne    803394 <free+0x1aa>
  8033fc:	eb 04                	jmp    803402 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8033fe:	90                   	nop
  8033ff:	eb 01                	jmp    803402 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803401:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803402:	c9                   	leave  
  803403:	c3                   	ret    

00803404 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803404:	55                   	push   %ebp
  803405:	89 e5                	mov    %esp,%ebp
  803407:	83 ec 38             	sub    $0x38,%esp
  80340a:	8b 45 10             	mov    0x10(%ebp),%eax
  80340d:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803410:	e8 6d f9 ff ff       	call   802d82 <uheap_init>
	if (size == 0) return NULL ;
  803415:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803419:	75 0a                	jne    803425 <smalloc+0x21>
  80341b:	b8 00 00 00 00       	mov    $0x0,%eax
  803420:	e9 93 00 00 00       	jmp    8034b8 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803425:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80342c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80342f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803432:	01 d0                	add    %edx,%eax
  803434:	48                   	dec    %eax
  803435:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803438:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80343b:	ba 00 00 00 00       	mov    $0x0,%edx
  803440:	f7 75 f4             	divl   -0xc(%ebp)
  803443:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803446:	29 d0                	sub    %edx,%eax
  803448:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80344b:	83 ec 0c             	sub    $0xc,%esp
  80344e:	ff 75 ec             	pushl  -0x14(%ebp)
  803451:	e8 4a fb ff ff       	call   802fa0 <malloc>
  803456:	83 c4 10             	add    $0x10,%esp
  803459:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80345c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803460:	75 07                	jne    803469 <smalloc+0x65>
  803462:	b8 00 00 00 00       	mov    $0x0,%eax
  803467:	eb 4f                	jmp    8034b8 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803469:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80346d:	ff 75 e8             	pushl  -0x18(%ebp)
  803470:	50                   	push   %eax
  803471:	ff 75 0c             	pushl  0xc(%ebp)
  803474:	ff 75 08             	pushl  0x8(%ebp)
  803477:	e8 87 03 00 00       	call   803803 <sys_create_shared_object>
  80347c:	83 c4 10             	add    $0x10,%esp
  80347f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  803482:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803486:	7f 15                	jg     80349d <smalloc+0x99>
		free(va);
  803488:	83 ec 0c             	sub    $0xc,%esp
  80348b:	ff 75 e8             	pushl  -0x18(%ebp)
  80348e:	e8 57 fd ff ff       	call   8031ea <free>
  803493:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803496:	b8 00 00 00 00       	mov    $0x0,%eax
  80349b:	eb 1b                	jmp    8034b8 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  80349d:	83 ec 0c             	sub    $0xc,%esp
  8034a0:	ff 75 e8             	pushl  -0x18(%ebp)
  8034a3:	e8 19 f9 ff ff       	call   802dc1 <ugetindex>
  8034a8:	83 c4 10             	add    $0x10,%esp
  8034ab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8034ae:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  8034b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8034b8:	c9                   	leave  
  8034b9:	c3                   	ret    

008034ba <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8034ba:	55                   	push   %ebp
  8034bb:	89 e5                	mov    %esp,%ebp
  8034bd:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8034c0:	e8 bd f8 ff ff       	call   802d82 <uheap_init>
	//==============================================================
	int size = 0;
  8034c5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8034cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8034cf:	83 ec 04             	sub    $0x4,%esp
  8034d2:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8034d5:	52                   	push   %edx
  8034d6:	ff 75 0c             	pushl  0xc(%ebp)
  8034d9:	50                   	push   %eax
  8034da:	e8 4e 03 00 00       	call   80382d <sys_get_share_info>
  8034df:	83 c4 10             	add    $0x10,%esp
  8034e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8034e5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8034e9:	7f 0a                	jg     8034f5 <sget+0x3b>
  8034eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8034f0:	e9 91 00 00 00       	jmp    803586 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8034f5:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8034fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034ff:	89 c2                	mov    %eax,%edx
  803501:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803504:	01 d0                	add    %edx,%eax
  803506:	48                   	dec    %eax
  803507:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80350a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80350d:	ba 00 00 00 00       	mov    $0x0,%edx
  803512:	f7 75 f0             	divl   -0x10(%ebp)
  803515:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803518:	29 d0                	sub    %edx,%eax
  80351a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80351d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803520:	83 ec 0c             	sub    $0xc,%esp
  803523:	50                   	push   %eax
  803524:	e8 77 fa ff ff       	call   802fa0 <malloc>
  803529:	83 c4 10             	add    $0x10,%esp
  80352c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80352f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803533:	75 07                	jne    80353c <sget+0x82>
  803535:	b8 00 00 00 00       	mov    $0x0,%eax
  80353a:	eb 4a                	jmp    803586 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80353c:	83 ec 08             	sub    $0x8,%esp
  80353f:	ff 75 e8             	pushl  -0x18(%ebp)
  803542:	ff 75 f4             	pushl  -0xc(%ebp)
  803545:	e8 01 03 00 00       	call   80384b <sys_get_shared_object>
  80354a:	83 c4 10             	add    $0x10,%esp
  80354d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  803550:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803554:	74 15                	je     80356b <sget+0xb1>
		free(va);
  803556:	83 ec 0c             	sub    $0xc,%esp
  803559:	ff 75 e8             	pushl  -0x18(%ebp)
  80355c:	e8 89 fc ff ff       	call   8031ea <free>
  803561:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803564:	b8 00 00 00 00       	mov    $0x0,%eax
  803569:	eb 1b                	jmp    803586 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80356b:	83 ec 0c             	sub    $0xc,%esp
  80356e:	ff 75 e8             	pushl  -0x18(%ebp)
  803571:	e8 4b f8 ff ff       	call   802dc1 <ugetindex>
  803576:	83 c4 10             	add    $0x10,%esp
  803579:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80357c:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  803583:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803586:	c9                   	leave  
  803587:	c3                   	ret    

00803588 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803588:	55                   	push   %ebp
  803589:	89 e5                	mov    %esp,%ebp
  80358b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  80358e:	8b 45 08             	mov    0x8(%ebp),%eax
  803591:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803594:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803597:	85 c0                	test   %eax,%eax
  803599:	79 6b                	jns    803606 <sfree+0x7e>
  80359b:	a1 54 62 94 00       	mov    0x946254,%eax
  8035a0:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8035a3:	73 61                	jae    803606 <sfree+0x7e>
  8035a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a8:	25 ff 0f 00 00       	and    $0xfff,%eax
  8035ad:	85 c0                	test   %eax,%eax
  8035af:	75 55                	jne    803606 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8035b1:	ff 75 08             	pushl  0x8(%ebp)
  8035b4:	e8 08 f8 ff ff       	call   802dc1 <ugetindex>
  8035b9:	83 c4 04             	add    $0x4,%esp
  8035bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8035bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035c2:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8035c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8035cc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8035d0:	74 37                	je     803609 <sfree+0x81>
  8035d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035d5:	83 ec 08             	sub    $0x8,%esp
  8035d8:	ff 75 08             	pushl  0x8(%ebp)
  8035db:	50                   	push   %eax
  8035dc:	e8 87 02 00 00       	call   803868 <sys_delete_shared_object>
  8035e1:	83 c4 10             	add    $0x10,%esp
  8035e4:	85 c0                	test   %eax,%eax
  8035e6:	75 21                	jne    803609 <sfree+0x81>
	Shared_ID[i]=0;
  8035e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035eb:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8035f2:	00 00 00 00 
	free(virtual_address);
  8035f6:	83 ec 0c             	sub    $0xc,%esp
  8035f9:	ff 75 08             	pushl  0x8(%ebp)
  8035fc:	e8 e9 fb ff ff       	call   8031ea <free>
  803601:	83 c4 10             	add    $0x10,%esp
  803604:	eb 04                	jmp    80360a <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803606:	90                   	nop
  803607:	eb 01                	jmp    80360a <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803609:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  80360a:	c9                   	leave  
  80360b:	c3                   	ret    

0080360c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80360c:	55                   	push   %ebp
  80360d:	89 e5                	mov    %esp,%ebp
  80360f:	57                   	push   %edi
  803610:	56                   	push   %esi
  803611:	53                   	push   %ebx
  803612:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803615:	8b 45 08             	mov    0x8(%ebp),%eax
  803618:	8b 55 0c             	mov    0xc(%ebp),%edx
  80361b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80361e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803621:	8b 7d 18             	mov    0x18(%ebp),%edi
  803624:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803627:	cd 30                	int    $0x30
  803629:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80362c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80362f:	83 c4 10             	add    $0x10,%esp
  803632:	5b                   	pop    %ebx
  803633:	5e                   	pop    %esi
  803634:	5f                   	pop    %edi
  803635:	5d                   	pop    %ebp
  803636:	c3                   	ret    

00803637 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803637:	55                   	push   %ebp
  803638:	89 e5                	mov    %esp,%ebp
  80363a:	83 ec 04             	sub    $0x4,%esp
  80363d:	8b 45 10             	mov    0x10(%ebp),%eax
  803640:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803643:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803646:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80364a:	8b 45 08             	mov    0x8(%ebp),%eax
  80364d:	6a 00                	push   $0x0
  80364f:	51                   	push   %ecx
  803650:	52                   	push   %edx
  803651:	ff 75 0c             	pushl  0xc(%ebp)
  803654:	50                   	push   %eax
  803655:	6a 00                	push   $0x0
  803657:	e8 b0 ff ff ff       	call   80360c <syscall>
  80365c:	83 c4 18             	add    $0x18,%esp
}
  80365f:	90                   	nop
  803660:	c9                   	leave  
  803661:	c3                   	ret    

00803662 <sys_cgetc>:

int
sys_cgetc(void)
{
  803662:	55                   	push   %ebp
  803663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803665:	6a 00                	push   $0x0
  803667:	6a 00                	push   $0x0
  803669:	6a 00                	push   $0x0
  80366b:	6a 00                	push   $0x0
  80366d:	6a 00                	push   $0x0
  80366f:	6a 02                	push   $0x2
  803671:	e8 96 ff ff ff       	call   80360c <syscall>
  803676:	83 c4 18             	add    $0x18,%esp
}
  803679:	c9                   	leave  
  80367a:	c3                   	ret    

0080367b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80367b:	55                   	push   %ebp
  80367c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80367e:	6a 00                	push   $0x0
  803680:	6a 00                	push   $0x0
  803682:	6a 00                	push   $0x0
  803684:	6a 00                	push   $0x0
  803686:	6a 00                	push   $0x0
  803688:	6a 03                	push   $0x3
  80368a:	e8 7d ff ff ff       	call   80360c <syscall>
  80368f:	83 c4 18             	add    $0x18,%esp
}
  803692:	90                   	nop
  803693:	c9                   	leave  
  803694:	c3                   	ret    

00803695 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803695:	55                   	push   %ebp
  803696:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803698:	6a 00                	push   $0x0
  80369a:	6a 00                	push   $0x0
  80369c:	6a 00                	push   $0x0
  80369e:	6a 00                	push   $0x0
  8036a0:	6a 00                	push   $0x0
  8036a2:	6a 04                	push   $0x4
  8036a4:	e8 63 ff ff ff       	call   80360c <syscall>
  8036a9:	83 c4 18             	add    $0x18,%esp
}
  8036ac:	90                   	nop
  8036ad:	c9                   	leave  
  8036ae:	c3                   	ret    

008036af <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8036af:	55                   	push   %ebp
  8036b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8036b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8036b8:	6a 00                	push   $0x0
  8036ba:	6a 00                	push   $0x0
  8036bc:	6a 00                	push   $0x0
  8036be:	52                   	push   %edx
  8036bf:	50                   	push   %eax
  8036c0:	6a 08                	push   $0x8
  8036c2:	e8 45 ff ff ff       	call   80360c <syscall>
  8036c7:	83 c4 18             	add    $0x18,%esp
}
  8036ca:	c9                   	leave  
  8036cb:	c3                   	ret    

008036cc <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8036cc:	55                   	push   %ebp
  8036cd:	89 e5                	mov    %esp,%ebp
  8036cf:	56                   	push   %esi
  8036d0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8036d1:	8b 75 18             	mov    0x18(%ebp),%esi
  8036d4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8036d7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8036da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8036e0:	56                   	push   %esi
  8036e1:	53                   	push   %ebx
  8036e2:	51                   	push   %ecx
  8036e3:	52                   	push   %edx
  8036e4:	50                   	push   %eax
  8036e5:	6a 09                	push   $0x9
  8036e7:	e8 20 ff ff ff       	call   80360c <syscall>
  8036ec:	83 c4 18             	add    $0x18,%esp
}
  8036ef:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8036f2:	5b                   	pop    %ebx
  8036f3:	5e                   	pop    %esi
  8036f4:	5d                   	pop    %ebp
  8036f5:	c3                   	ret    

008036f6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8036f6:	55                   	push   %ebp
  8036f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8036f9:	6a 00                	push   $0x0
  8036fb:	6a 00                	push   $0x0
  8036fd:	6a 00                	push   $0x0
  8036ff:	6a 00                	push   $0x0
  803701:	ff 75 08             	pushl  0x8(%ebp)
  803704:	6a 0a                	push   $0xa
  803706:	e8 01 ff ff ff       	call   80360c <syscall>
  80370b:	83 c4 18             	add    $0x18,%esp
}
  80370e:	c9                   	leave  
  80370f:	c3                   	ret    

00803710 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803710:	55                   	push   %ebp
  803711:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803713:	6a 00                	push   $0x0
  803715:	6a 00                	push   $0x0
  803717:	6a 00                	push   $0x0
  803719:	ff 75 0c             	pushl  0xc(%ebp)
  80371c:	ff 75 08             	pushl  0x8(%ebp)
  80371f:	6a 0b                	push   $0xb
  803721:	e8 e6 fe ff ff       	call   80360c <syscall>
  803726:	83 c4 18             	add    $0x18,%esp
}
  803729:	c9                   	leave  
  80372a:	c3                   	ret    

0080372b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80372b:	55                   	push   %ebp
  80372c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80372e:	6a 00                	push   $0x0
  803730:	6a 00                	push   $0x0
  803732:	6a 00                	push   $0x0
  803734:	6a 00                	push   $0x0
  803736:	6a 00                	push   $0x0
  803738:	6a 0c                	push   $0xc
  80373a:	e8 cd fe ff ff       	call   80360c <syscall>
  80373f:	83 c4 18             	add    $0x18,%esp
}
  803742:	c9                   	leave  
  803743:	c3                   	ret    

00803744 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803744:	55                   	push   %ebp
  803745:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803747:	6a 00                	push   $0x0
  803749:	6a 00                	push   $0x0
  80374b:	6a 00                	push   $0x0
  80374d:	6a 00                	push   $0x0
  80374f:	6a 00                	push   $0x0
  803751:	6a 0d                	push   $0xd
  803753:	e8 b4 fe ff ff       	call   80360c <syscall>
  803758:	83 c4 18             	add    $0x18,%esp
}
  80375b:	c9                   	leave  
  80375c:	c3                   	ret    

0080375d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80375d:	55                   	push   %ebp
  80375e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803760:	6a 00                	push   $0x0
  803762:	6a 00                	push   $0x0
  803764:	6a 00                	push   $0x0
  803766:	6a 00                	push   $0x0
  803768:	6a 00                	push   $0x0
  80376a:	6a 0e                	push   $0xe
  80376c:	e8 9b fe ff ff       	call   80360c <syscall>
  803771:	83 c4 18             	add    $0x18,%esp
}
  803774:	c9                   	leave  
  803775:	c3                   	ret    

00803776 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803776:	55                   	push   %ebp
  803777:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803779:	6a 00                	push   $0x0
  80377b:	6a 00                	push   $0x0
  80377d:	6a 00                	push   $0x0
  80377f:	6a 00                	push   $0x0
  803781:	6a 00                	push   $0x0
  803783:	6a 0f                	push   $0xf
  803785:	e8 82 fe ff ff       	call   80360c <syscall>
  80378a:	83 c4 18             	add    $0x18,%esp
}
  80378d:	c9                   	leave  
  80378e:	c3                   	ret    

0080378f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80378f:	55                   	push   %ebp
  803790:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803792:	6a 00                	push   $0x0
  803794:	6a 00                	push   $0x0
  803796:	6a 00                	push   $0x0
  803798:	6a 00                	push   $0x0
  80379a:	ff 75 08             	pushl  0x8(%ebp)
  80379d:	6a 10                	push   $0x10
  80379f:	e8 68 fe ff ff       	call   80360c <syscall>
  8037a4:	83 c4 18             	add    $0x18,%esp
}
  8037a7:	c9                   	leave  
  8037a8:	c3                   	ret    

008037a9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8037a9:	55                   	push   %ebp
  8037aa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8037ac:	6a 00                	push   $0x0
  8037ae:	6a 00                	push   $0x0
  8037b0:	6a 00                	push   $0x0
  8037b2:	6a 00                	push   $0x0
  8037b4:	6a 00                	push   $0x0
  8037b6:	6a 11                	push   $0x11
  8037b8:	e8 4f fe ff ff       	call   80360c <syscall>
  8037bd:	83 c4 18             	add    $0x18,%esp
}
  8037c0:	90                   	nop
  8037c1:	c9                   	leave  
  8037c2:	c3                   	ret    

008037c3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8037c3:	55                   	push   %ebp
  8037c4:	89 e5                	mov    %esp,%ebp
  8037c6:	83 ec 04             	sub    $0x4,%esp
  8037c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8037cc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8037cf:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8037d3:	6a 00                	push   $0x0
  8037d5:	6a 00                	push   $0x0
  8037d7:	6a 00                	push   $0x0
  8037d9:	6a 00                	push   $0x0
  8037db:	50                   	push   %eax
  8037dc:	6a 01                	push   $0x1
  8037de:	e8 29 fe ff ff       	call   80360c <syscall>
  8037e3:	83 c4 18             	add    $0x18,%esp
}
  8037e6:	90                   	nop
  8037e7:	c9                   	leave  
  8037e8:	c3                   	ret    

008037e9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8037e9:	55                   	push   %ebp
  8037ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	6a 00                	push   $0x0
  8037f2:	6a 00                	push   $0x0
  8037f4:	6a 00                	push   $0x0
  8037f6:	6a 14                	push   $0x14
  8037f8:	e8 0f fe ff ff       	call   80360c <syscall>
  8037fd:	83 c4 18             	add    $0x18,%esp
}
  803800:	90                   	nop
  803801:	c9                   	leave  
  803802:	c3                   	ret    

00803803 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803803:	55                   	push   %ebp
  803804:	89 e5                	mov    %esp,%ebp
  803806:	83 ec 04             	sub    $0x4,%esp
  803809:	8b 45 10             	mov    0x10(%ebp),%eax
  80380c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80380f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803812:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803816:	8b 45 08             	mov    0x8(%ebp),%eax
  803819:	6a 00                	push   $0x0
  80381b:	51                   	push   %ecx
  80381c:	52                   	push   %edx
  80381d:	ff 75 0c             	pushl  0xc(%ebp)
  803820:	50                   	push   %eax
  803821:	6a 15                	push   $0x15
  803823:	e8 e4 fd ff ff       	call   80360c <syscall>
  803828:	83 c4 18             	add    $0x18,%esp
}
  80382b:	c9                   	leave  
  80382c:	c3                   	ret    

0080382d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80382d:	55                   	push   %ebp
  80382e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803830:	8b 55 10             	mov    0x10(%ebp),%edx
  803833:	8b 45 0c             	mov    0xc(%ebp),%eax
  803836:	6a 00                	push   $0x0
  803838:	6a 00                	push   $0x0
  80383a:	52                   	push   %edx
  80383b:	50                   	push   %eax
  80383c:	ff 75 08             	pushl  0x8(%ebp)
  80383f:	6a 16                	push   $0x16
  803841:	e8 c6 fd ff ff       	call   80360c <syscall>
  803846:	83 c4 18             	add    $0x18,%esp
}
  803849:	c9                   	leave  
  80384a:	c3                   	ret    

0080384b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80384b:	55                   	push   %ebp
  80384c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80384e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803851:	8b 45 08             	mov    0x8(%ebp),%eax
  803854:	6a 00                	push   $0x0
  803856:	6a 00                	push   $0x0
  803858:	6a 00                	push   $0x0
  80385a:	52                   	push   %edx
  80385b:	50                   	push   %eax
  80385c:	6a 17                	push   $0x17
  80385e:	e8 a9 fd ff ff       	call   80360c <syscall>
  803863:	83 c4 18             	add    $0x18,%esp
}
  803866:	c9                   	leave  
  803867:	c3                   	ret    

00803868 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803868:	55                   	push   %ebp
  803869:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80386b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80386e:	8b 45 08             	mov    0x8(%ebp),%eax
  803871:	6a 00                	push   $0x0
  803873:	6a 00                	push   $0x0
  803875:	6a 00                	push   $0x0
  803877:	52                   	push   %edx
  803878:	50                   	push   %eax
  803879:	6a 18                	push   $0x18
  80387b:	e8 8c fd ff ff       	call   80360c <syscall>
  803880:	83 c4 18             	add    $0x18,%esp
}
  803883:	c9                   	leave  
  803884:	c3                   	ret    

00803885 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803885:	55                   	push   %ebp
  803886:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803888:	8b 45 08             	mov    0x8(%ebp),%eax
  80388b:	6a 00                	push   $0x0
  80388d:	ff 75 14             	pushl  0x14(%ebp)
  803890:	ff 75 10             	pushl  0x10(%ebp)
  803893:	ff 75 0c             	pushl  0xc(%ebp)
  803896:	50                   	push   %eax
  803897:	6a 19                	push   $0x19
  803899:	e8 6e fd ff ff       	call   80360c <syscall>
  80389e:	83 c4 18             	add    $0x18,%esp
}
  8038a1:	c9                   	leave  
  8038a2:	c3                   	ret    

008038a3 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8038a3:	55                   	push   %ebp
  8038a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8038a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8038a9:	6a 00                	push   $0x0
  8038ab:	6a 00                	push   $0x0
  8038ad:	6a 00                	push   $0x0
  8038af:	6a 00                	push   $0x0
  8038b1:	50                   	push   %eax
  8038b2:	6a 1a                	push   $0x1a
  8038b4:	e8 53 fd ff ff       	call   80360c <syscall>
  8038b9:	83 c4 18             	add    $0x18,%esp
}
  8038bc:	90                   	nop
  8038bd:	c9                   	leave  
  8038be:	c3                   	ret    

008038bf <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8038bf:	55                   	push   %ebp
  8038c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8038c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8038c5:	6a 00                	push   $0x0
  8038c7:	6a 00                	push   $0x0
  8038c9:	6a 00                	push   $0x0
  8038cb:	6a 00                	push   $0x0
  8038cd:	50                   	push   %eax
  8038ce:	6a 1b                	push   $0x1b
  8038d0:	e8 37 fd ff ff       	call   80360c <syscall>
  8038d5:	83 c4 18             	add    $0x18,%esp
}
  8038d8:	c9                   	leave  
  8038d9:	c3                   	ret    

008038da <sys_getenvid>:

int32 sys_getenvid(void)
{
  8038da:	55                   	push   %ebp
  8038db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8038dd:	6a 00                	push   $0x0
  8038df:	6a 00                	push   $0x0
  8038e1:	6a 00                	push   $0x0
  8038e3:	6a 00                	push   $0x0
  8038e5:	6a 00                	push   $0x0
  8038e7:	6a 05                	push   $0x5
  8038e9:	e8 1e fd ff ff       	call   80360c <syscall>
  8038ee:	83 c4 18             	add    $0x18,%esp
}
  8038f1:	c9                   	leave  
  8038f2:	c3                   	ret    

008038f3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8038f3:	55                   	push   %ebp
  8038f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8038f6:	6a 00                	push   $0x0
  8038f8:	6a 00                	push   $0x0
  8038fa:	6a 00                	push   $0x0
  8038fc:	6a 00                	push   $0x0
  8038fe:	6a 00                	push   $0x0
  803900:	6a 06                	push   $0x6
  803902:	e8 05 fd ff ff       	call   80360c <syscall>
  803907:	83 c4 18             	add    $0x18,%esp
}
  80390a:	c9                   	leave  
  80390b:	c3                   	ret    

0080390c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80390c:	55                   	push   %ebp
  80390d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80390f:	6a 00                	push   $0x0
  803911:	6a 00                	push   $0x0
  803913:	6a 00                	push   $0x0
  803915:	6a 00                	push   $0x0
  803917:	6a 00                	push   $0x0
  803919:	6a 07                	push   $0x7
  80391b:	e8 ec fc ff ff       	call   80360c <syscall>
  803920:	83 c4 18             	add    $0x18,%esp
}
  803923:	c9                   	leave  
  803924:	c3                   	ret    

00803925 <sys_exit_env>:


void sys_exit_env(void)
{
  803925:	55                   	push   %ebp
  803926:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803928:	6a 00                	push   $0x0
  80392a:	6a 00                	push   $0x0
  80392c:	6a 00                	push   $0x0
  80392e:	6a 00                	push   $0x0
  803930:	6a 00                	push   $0x0
  803932:	6a 1c                	push   $0x1c
  803934:	e8 d3 fc ff ff       	call   80360c <syscall>
  803939:	83 c4 18             	add    $0x18,%esp
}
  80393c:	90                   	nop
  80393d:	c9                   	leave  
  80393e:	c3                   	ret    

0080393f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80393f:	55                   	push   %ebp
  803940:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803942:	6a 00                	push   $0x0
  803944:	6a 00                	push   $0x0
  803946:	ff 75 10             	pushl  0x10(%ebp)
  803949:	ff 75 0c             	pushl  0xc(%ebp)
  80394c:	ff 75 08             	pushl  0x8(%ebp)
  80394f:	6a 13                	push   $0x13
  803951:	e8 b6 fc ff ff       	call   80360c <syscall>
  803956:	83 c4 18             	add    $0x18,%esp
	return ;
  803959:	90                   	nop
}
  80395a:	c9                   	leave  
  80395b:	c3                   	ret    

0080395c <sys_rcr2>:
uint32 sys_rcr2()
{
  80395c:	55                   	push   %ebp
  80395d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80395f:	6a 00                	push   $0x0
  803961:	6a 00                	push   $0x0
  803963:	6a 00                	push   $0x0
  803965:	6a 00                	push   $0x0
  803967:	6a 00                	push   $0x0
  803969:	6a 1e                	push   $0x1e
  80396b:	e8 9c fc ff ff       	call   80360c <syscall>
  803970:	83 c4 18             	add    $0x18,%esp
}
  803973:	c9                   	leave  
  803974:	c3                   	ret    

00803975 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803975:	55                   	push   %ebp
  803976:	89 e5                	mov    %esp,%ebp
  803978:	83 ec 04             	sub    $0x4,%esp
  80397b:	8b 45 08             	mov    0x8(%ebp),%eax
  80397e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803981:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803985:	6a 00                	push   $0x0
  803987:	6a 00                	push   $0x0
  803989:	6a 00                	push   $0x0
  80398b:	6a 00                	push   $0x0
  80398d:	50                   	push   %eax
  80398e:	6a 1f                	push   $0x1f
  803990:	e8 77 fc ff ff       	call   80360c <syscall>
  803995:	83 c4 18             	add    $0x18,%esp
	return ;
  803998:	90                   	nop
}
  803999:	c9                   	leave  
  80399a:	c3                   	ret    

0080399b <rsttst>:
void rsttst()
{
  80399b:	55                   	push   %ebp
  80399c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80399e:	6a 00                	push   $0x0
  8039a0:	6a 00                	push   $0x0
  8039a2:	6a 00                	push   $0x0
  8039a4:	6a 00                	push   $0x0
  8039a6:	6a 00                	push   $0x0
  8039a8:	6a 21                	push   $0x21
  8039aa:	e8 5d fc ff ff       	call   80360c <syscall>
  8039af:	83 c4 18             	add    $0x18,%esp
	return ;
  8039b2:	90                   	nop
}
  8039b3:	c9                   	leave  
  8039b4:	c3                   	ret    

008039b5 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8039b5:	55                   	push   %ebp
  8039b6:	89 e5                	mov    %esp,%ebp
  8039b8:	83 ec 04             	sub    $0x4,%esp
  8039bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8039be:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8039c1:	8b 55 18             	mov    0x18(%ebp),%edx
  8039c4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8039c8:	52                   	push   %edx
  8039c9:	50                   	push   %eax
  8039ca:	ff 75 10             	pushl  0x10(%ebp)
  8039cd:	ff 75 0c             	pushl  0xc(%ebp)
  8039d0:	ff 75 08             	pushl  0x8(%ebp)
  8039d3:	6a 20                	push   $0x20
  8039d5:	e8 32 fc ff ff       	call   80360c <syscall>
  8039da:	83 c4 18             	add    $0x18,%esp
	return ;
  8039dd:	90                   	nop
}
  8039de:	c9                   	leave  
  8039df:	c3                   	ret    

008039e0 <chktst>:
void chktst(uint32 n)
{
  8039e0:	55                   	push   %ebp
  8039e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8039e3:	6a 00                	push   $0x0
  8039e5:	6a 00                	push   $0x0
  8039e7:	6a 00                	push   $0x0
  8039e9:	6a 00                	push   $0x0
  8039eb:	ff 75 08             	pushl  0x8(%ebp)
  8039ee:	6a 22                	push   $0x22
  8039f0:	e8 17 fc ff ff       	call   80360c <syscall>
  8039f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8039f8:	90                   	nop
}
  8039f9:	c9                   	leave  
  8039fa:	c3                   	ret    

008039fb <inctst>:

void inctst()
{
  8039fb:	55                   	push   %ebp
  8039fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8039fe:	6a 00                	push   $0x0
  803a00:	6a 00                	push   $0x0
  803a02:	6a 00                	push   $0x0
  803a04:	6a 00                	push   $0x0
  803a06:	6a 00                	push   $0x0
  803a08:	6a 23                	push   $0x23
  803a0a:	e8 fd fb ff ff       	call   80360c <syscall>
  803a0f:	83 c4 18             	add    $0x18,%esp
	return ;
  803a12:	90                   	nop
}
  803a13:	c9                   	leave  
  803a14:	c3                   	ret    

00803a15 <gettst>:
uint32 gettst()
{
  803a15:	55                   	push   %ebp
  803a16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803a18:	6a 00                	push   $0x0
  803a1a:	6a 00                	push   $0x0
  803a1c:	6a 00                	push   $0x0
  803a1e:	6a 00                	push   $0x0
  803a20:	6a 00                	push   $0x0
  803a22:	6a 24                	push   $0x24
  803a24:	e8 e3 fb ff ff       	call   80360c <syscall>
  803a29:	83 c4 18             	add    $0x18,%esp
}
  803a2c:	c9                   	leave  
  803a2d:	c3                   	ret    

00803a2e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803a2e:	55                   	push   %ebp
  803a2f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 00                	push   $0x0
  803a37:	6a 00                	push   $0x0
  803a39:	6a 00                	push   $0x0
  803a3b:	6a 25                	push   $0x25
  803a3d:	e8 ca fb ff ff       	call   80360c <syscall>
  803a42:	83 c4 18             	add    $0x18,%esp
  803a45:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803a4a:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803a4f:	c9                   	leave  
  803a50:	c3                   	ret    

00803a51 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803a51:	55                   	push   %ebp
  803a52:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803a54:	8b 45 08             	mov    0x8(%ebp),%eax
  803a57:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803a5c:	6a 00                	push   $0x0
  803a5e:	6a 00                	push   $0x0
  803a60:	6a 00                	push   $0x0
  803a62:	6a 00                	push   $0x0
  803a64:	ff 75 08             	pushl  0x8(%ebp)
  803a67:	6a 26                	push   $0x26
  803a69:	e8 9e fb ff ff       	call   80360c <syscall>
  803a6e:	83 c4 18             	add    $0x18,%esp
	return ;
  803a71:	90                   	nop
}
  803a72:	c9                   	leave  
  803a73:	c3                   	ret    

00803a74 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803a74:	55                   	push   %ebp
  803a75:	89 e5                	mov    %esp,%ebp
  803a77:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803a78:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a7b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a81:	8b 45 08             	mov    0x8(%ebp),%eax
  803a84:	6a 00                	push   $0x0
  803a86:	53                   	push   %ebx
  803a87:	51                   	push   %ecx
  803a88:	52                   	push   %edx
  803a89:	50                   	push   %eax
  803a8a:	6a 27                	push   $0x27
  803a8c:	e8 7b fb ff ff       	call   80360c <syscall>
  803a91:	83 c4 18             	add    $0x18,%esp
}
  803a94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803a97:	c9                   	leave  
  803a98:	c3                   	ret    

00803a99 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803a99:	55                   	push   %ebp
  803a9a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803a9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  803aa2:	6a 00                	push   $0x0
  803aa4:	6a 00                	push   $0x0
  803aa6:	6a 00                	push   $0x0
  803aa8:	52                   	push   %edx
  803aa9:	50                   	push   %eax
  803aaa:	6a 28                	push   $0x28
  803aac:	e8 5b fb ff ff       	call   80360c <syscall>
  803ab1:	83 c4 18             	add    $0x18,%esp
}
  803ab4:	c9                   	leave  
  803ab5:	c3                   	ret    

00803ab6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803ab6:	55                   	push   %ebp
  803ab7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803ab9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803abc:	8b 55 0c             	mov    0xc(%ebp),%edx
  803abf:	8b 45 08             	mov    0x8(%ebp),%eax
  803ac2:	6a 00                	push   $0x0
  803ac4:	51                   	push   %ecx
  803ac5:	ff 75 10             	pushl  0x10(%ebp)
  803ac8:	52                   	push   %edx
  803ac9:	50                   	push   %eax
  803aca:	6a 29                	push   $0x29
  803acc:	e8 3b fb ff ff       	call   80360c <syscall>
  803ad1:	83 c4 18             	add    $0x18,%esp
}
  803ad4:	c9                   	leave  
  803ad5:	c3                   	ret    

00803ad6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803ad6:	55                   	push   %ebp
  803ad7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803ad9:	6a 00                	push   $0x0
  803adb:	6a 00                	push   $0x0
  803add:	ff 75 10             	pushl  0x10(%ebp)
  803ae0:	ff 75 0c             	pushl  0xc(%ebp)
  803ae3:	ff 75 08             	pushl  0x8(%ebp)
  803ae6:	6a 12                	push   $0x12
  803ae8:	e8 1f fb ff ff       	call   80360c <syscall>
  803aed:	83 c4 18             	add    $0x18,%esp
	return ;
  803af0:	90                   	nop
}
  803af1:	c9                   	leave  
  803af2:	c3                   	ret    

00803af3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803af3:	55                   	push   %ebp
  803af4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803af6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803af9:	8b 45 08             	mov    0x8(%ebp),%eax
  803afc:	6a 00                	push   $0x0
  803afe:	6a 00                	push   $0x0
  803b00:	6a 00                	push   $0x0
  803b02:	52                   	push   %edx
  803b03:	50                   	push   %eax
  803b04:	6a 2a                	push   $0x2a
  803b06:	e8 01 fb ff ff       	call   80360c <syscall>
  803b0b:	83 c4 18             	add    $0x18,%esp
	return;
  803b0e:	90                   	nop
}
  803b0f:	c9                   	leave  
  803b10:	c3                   	ret    

00803b11 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803b11:	55                   	push   %ebp
  803b12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803b14:	6a 00                	push   $0x0
  803b16:	6a 00                	push   $0x0
  803b18:	6a 00                	push   $0x0
  803b1a:	6a 00                	push   $0x0
  803b1c:	6a 00                	push   $0x0
  803b1e:	6a 2b                	push   $0x2b
  803b20:	e8 e7 fa ff ff       	call   80360c <syscall>
  803b25:	83 c4 18             	add    $0x18,%esp
}
  803b28:	c9                   	leave  
  803b29:	c3                   	ret    

00803b2a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803b2a:	55                   	push   %ebp
  803b2b:	89 e5                	mov    %esp,%ebp
  803b2d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803b30:	83 ec 04             	sub    $0x4,%esp
  803b33:	68 28 5a 80 00       	push   $0x805a28
  803b38:	68 0a 01 00 00       	push   $0x10a
  803b3d:	68 38 5a 80 00       	push   $0x805a38
  803b42:	e8 88 e0 ff ff       	call   801bcf <_panic>

00803b47 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803b47:	55                   	push   %ebp
  803b48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803b4a:	6a 00                	push   $0x0
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	ff 75 0c             	pushl  0xc(%ebp)
  803b53:	ff 75 08             	pushl  0x8(%ebp)
  803b56:	6a 33                	push   $0x33
  803b58:	e8 af fa ff ff       	call   80360c <syscall>
  803b5d:	83 c4 18             	add    $0x18,%esp
	return;
  803b60:	90                   	nop
}
  803b61:	c9                   	leave  
  803b62:	c3                   	ret    

00803b63 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803b63:	55                   	push   %ebp
  803b64:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803b66:	6a 00                	push   $0x0
  803b68:	6a 00                	push   $0x0
  803b6a:	6a 00                	push   $0x0
  803b6c:	ff 75 0c             	pushl  0xc(%ebp)
  803b6f:	ff 75 08             	pushl  0x8(%ebp)
  803b72:	6a 34                	push   $0x34
  803b74:	e8 93 fa ff ff       	call   80360c <syscall>
  803b79:	83 c4 18             	add    $0x18,%esp
	return ;
  803b7c:	90                   	nop
}
  803b7d:	c9                   	leave  
  803b7e:	c3                   	ret    

00803b7f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803b7f:	55                   	push   %ebp
  803b80:	89 e5                	mov    %esp,%ebp
  803b82:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803b85:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803b8c:	eb 36                	jmp    803bc4 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803b8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b91:	c1 e0 04             	shl    $0x4,%eax
  803b94:	05 60 62 94 00       	add    $0x946260,%eax
  803b99:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b9f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ba2:	c1 e0 04             	shl    $0x4,%eax
  803ba5:	05 64 62 94 00       	add    $0x946264,%eax
  803baa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803bb0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803bb3:	c1 e0 04             	shl    $0x4,%eax
  803bb6:	05 6c 62 94 00       	add    $0x94626c,%eax
  803bbb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803bc1:	ff 45 fc             	incl   -0x4(%ebp)
  803bc4:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803bc8:	7e c4                	jle    803b8e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803bca:	90                   	nop
  803bcb:	c9                   	leave  
  803bcc:	c3                   	ret    

00803bcd <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803bcd:	55                   	push   %ebp
  803bce:	89 e5                	mov    %esp,%ebp
  803bd0:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803bd3:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803bda:	eb 24                	jmp    803c00 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803bdc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bdf:	c1 e0 04             	shl    $0x4,%eax
  803be2:	05 6c 62 94 00       	add    $0x94626c,%eax
  803be7:	8b 00                	mov    (%eax),%eax
  803be9:	83 ec 04             	sub    $0x4,%esp
  803bec:	50                   	push   %eax
  803bed:	ff 75 f4             	pushl  -0xc(%ebp)
  803bf0:	68 48 5a 80 00       	push   $0x805a48
  803bf5:	e8 a3 e2 ff ff       	call   801e9d <cprintf>
  803bfa:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803bfd:	ff 45 f4             	incl   -0xc(%ebp)
  803c00:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803c04:	7e d6                	jle    803bdc <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803c06:	90                   	nop
  803c07:	c9                   	leave  
  803c08:	c3                   	ret    

00803c09 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803c09:	55                   	push   %ebp
  803c0a:	89 e5                	mov    %esp,%ebp
  803c0c:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  803c12:	83 e8 0a             	sub    $0xa,%eax
  803c15:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803c18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c1b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803c1e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803c21:	8a 00                	mov    (%eax),%al
  803c23:	0f b6 c0             	movzbl %al,%eax
  803c26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803c29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c2c:	ba 01 00 00 00       	mov    $0x1,%edx
  803c31:	88 c1                	mov    %al,%cl
  803c33:	d3 e2                	shl    %cl,%edx
  803c35:	89 d0                	mov    %edx,%eax

}
  803c37:	c9                   	leave  
  803c38:	c3                   	ret    

00803c39 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803c39:	55                   	push   %ebp
  803c3a:	89 e5                	mov    %esp,%ebp
  803c3c:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803c3f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803c43:	75 0a                	jne    803c4f <alloc_block+0x16>
  803c45:	b8 00 00 00 00       	mov    $0x0,%eax
  803c4a:	e9 9e 04 00 00       	jmp    8040ed <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  803c52:	83 c0 0a             	add    $0xa,%eax
  803c55:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803c58:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803c5f:	eb 1e                	jmp    803c7f <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803c61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c64:	ba 01 00 00 00       	mov    $0x1,%edx
  803c69:	88 c1                	mov    %al,%cl
  803c6b:	d3 e2                	shl    %cl,%edx
  803c6d:	89 d0                	mov    %edx,%eax
  803c6f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803c72:	72 08                	jb     803c7c <alloc_block+0x43>
			level=i;
  803c74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c77:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803c7a:	eb 09                	jmp    803c85 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803c7c:	ff 45 f0             	incl   -0x10(%ebp)
  803c7f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803c83:	7e dc                	jle    803c61 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803c85:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803c8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c8f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803c92:	eb 23                	jmp    803cb7 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803c94:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c97:	c1 e0 04             	shl    $0x4,%eax
  803c9a:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c9f:	8b 00                	mov    (%eax),%eax
  803ca1:	85 c0                	test   %eax,%eax
  803ca3:	74 0f                	je     803cb4 <alloc_block+0x7b>
			found = 1;
  803ca5:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803cac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803caf:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803cb2:	eb 09                	jmp    803cbd <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803cb4:	ff 45 e4             	incl   -0x1c(%ebp)
  803cb7:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803cbb:	7e d7                	jle    803c94 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803cbd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803cc1:	0f 85 4e 03 00 00    	jne    804015 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803cc7:	e8 46 f2 ff ff       	call   802f12 <create_buddy_space>
  803ccc:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803ccf:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803cd3:	75 0a                	jne    803cdf <alloc_block+0xa6>
  803cd5:	b8 00 00 00 00       	mov    $0x0,%eax
  803cda:	e9 0e 04 00 00       	jmp    8040ed <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803cdf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803ce2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803ce5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803ce8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803ceb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803cee:	05 00 08 00 00       	add    $0x800,%eax
  803cf3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803cf6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803cf9:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803cfc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cff:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803d03:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d06:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803d09:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d0c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803d10:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d13:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803d16:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803d1a:	75 14                	jne    803d30 <alloc_block+0xf7>
  803d1c:	83 ec 04             	sub    $0x4,%esp
  803d1f:	68 58 5a 80 00       	push   $0x805a58
  803d24:	6a 5a                	push   $0x5a
  803d26:	68 7b 5a 80 00       	push   $0x805a7b
  803d2b:	e8 9f de ff ff       	call   801bcf <_panic>
  803d30:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803d36:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d39:	89 50 02             	mov    %edx,0x2(%eax)
  803d3c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d3f:	8b 40 02             	mov    0x2(%eax),%eax
  803d42:	85 c0                	test   %eax,%eax
  803d44:	74 0d                	je     803d53 <alloc_block+0x11a>
  803d46:	a1 10 63 94 00       	mov    0x946310,%eax
  803d4b:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803d4e:	89 50 06             	mov    %edx,0x6(%eax)
  803d51:	eb 08                	jmp    803d5b <alloc_block+0x122>
  803d53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d56:	a3 14 63 94 00       	mov    %eax,0x946314
  803d5b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d5e:	a3 10 63 94 00       	mov    %eax,0x946310
  803d63:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d66:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d6d:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803d72:	40                   	inc    %eax
  803d73:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803d78:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803d7c:	75 14                	jne    803d92 <alloc_block+0x159>
  803d7e:	83 ec 04             	sub    $0x4,%esp
  803d81:	68 58 5a 80 00       	push   $0x805a58
  803d86:	6a 5b                	push   $0x5b
  803d88:	68 7b 5a 80 00       	push   $0x805a7b
  803d8d:	e8 3d de ff ff       	call   801bcf <_panic>
  803d92:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803d98:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d9b:	89 50 02             	mov    %edx,0x2(%eax)
  803d9e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803da1:	8b 40 02             	mov    0x2(%eax),%eax
  803da4:	85 c0                	test   %eax,%eax
  803da6:	74 0d                	je     803db5 <alloc_block+0x17c>
  803da8:	a1 10 63 94 00       	mov    0x946310,%eax
  803dad:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803db0:	89 50 06             	mov    %edx,0x6(%eax)
  803db3:	eb 08                	jmp    803dbd <alloc_block+0x184>
  803db5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803db8:	a3 14 63 94 00       	mov    %eax,0x946314
  803dbd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dc0:	a3 10 63 94 00       	mov    %eax,0x946310
  803dc5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dc8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dcf:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803dd4:	40                   	inc    %eax
  803dd5:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803dda:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803de1:	e9 2f 02 00 00       	jmp    804015 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803de6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803de9:	c1 e0 04             	shl    $0x4,%eax
  803dec:	05 60 62 94 00       	add    $0x946260,%eax
  803df1:	8b 00                	mov    (%eax),%eax
  803df3:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803df6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803dfa:	75 14                	jne    803e10 <alloc_block+0x1d7>
  803dfc:	83 ec 04             	sub    $0x4,%esp
  803dff:	68 93 5a 80 00       	push   $0x805a93
  803e04:	6a 62                	push   $0x62
  803e06:	68 7b 5a 80 00       	push   $0x805a7b
  803e0b:	e8 bf dd ff ff       	call   801bcf <_panic>
  803e10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e13:	8b 40 02             	mov    0x2(%eax),%eax
  803e16:	85 c0                	test   %eax,%eax
  803e18:	74 11                	je     803e2b <alloc_block+0x1f2>
  803e1a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e1d:	8b 40 02             	mov    0x2(%eax),%eax
  803e20:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e23:	8b 52 06             	mov    0x6(%edx),%edx
  803e26:	89 50 06             	mov    %edx,0x6(%eax)
  803e29:	eb 14                	jmp    803e3f <alloc_block+0x206>
  803e2b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e2e:	8b 40 06             	mov    0x6(%eax),%eax
  803e31:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e34:	c1 e2 04             	shl    $0x4,%edx
  803e37:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803e3d:	89 02                	mov    %eax,(%edx)
  803e3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e42:	8b 40 06             	mov    0x6(%eax),%eax
  803e45:	85 c0                	test   %eax,%eax
  803e47:	74 11                	je     803e5a <alloc_block+0x221>
  803e49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e4c:	8b 40 06             	mov    0x6(%eax),%eax
  803e4f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e52:	8b 52 02             	mov    0x2(%edx),%edx
  803e55:	89 50 02             	mov    %edx,0x2(%eax)
  803e58:	eb 14                	jmp    803e6e <alloc_block+0x235>
  803e5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e5d:	8b 40 02             	mov    0x2(%eax),%eax
  803e60:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e63:	c1 e2 04             	shl    $0x4,%edx
  803e66:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803e6c:	89 02                	mov    %eax,(%edx)
  803e6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e71:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e7b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e85:	c1 e0 04             	shl    $0x4,%eax
  803e88:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e8d:	8b 00                	mov    (%eax),%eax
  803e8f:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e95:	c1 e0 04             	shl    $0x4,%eax
  803e98:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e9d:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803e9f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ea2:	48                   	dec    %eax
  803ea3:	ba 01 00 00 00       	mov    $0x1,%edx
  803ea8:	88 c1                	mov    %al,%cl
  803eaa:	d3 e2                	shl    %cl,%edx
  803eac:	89 d0                	mov    %edx,%eax
  803eae:	89 c2                	mov    %eax,%edx
  803eb0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eb3:	31 d0                	xor    %edx,%eax
  803eb5:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803eb8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803ebb:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803ebe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ec1:	8d 50 ff             	lea    -0x1(%eax),%edx
  803ec4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ec7:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803ec9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ecc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803ed0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803ed7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eda:	8d 50 ff             	lea    -0x1(%eax),%edx
  803edd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ee0:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803ee2:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803ee6:	75 14                	jne    803efc <alloc_block+0x2c3>
  803ee8:	83 ec 04             	sub    $0x4,%esp
  803eeb:	68 58 5a 80 00       	push   $0x805a58
  803ef0:	6a 69                	push   $0x69
  803ef2:	68 7b 5a 80 00       	push   $0x805a7b
  803ef7:	e8 d3 dc ff ff       	call   801bcf <_panic>
  803efc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eff:	48                   	dec    %eax
  803f00:	c1 e0 04             	shl    $0x4,%eax
  803f03:	05 60 62 94 00       	add    $0x946260,%eax
  803f08:	8b 10                	mov    (%eax),%edx
  803f0a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f0d:	89 50 02             	mov    %edx,0x2(%eax)
  803f10:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f13:	8b 40 02             	mov    0x2(%eax),%eax
  803f16:	85 c0                	test   %eax,%eax
  803f18:	74 16                	je     803f30 <alloc_block+0x2f7>
  803f1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f1d:	48                   	dec    %eax
  803f1e:	c1 e0 04             	shl    $0x4,%eax
  803f21:	05 60 62 94 00       	add    $0x946260,%eax
  803f26:	8b 00                	mov    (%eax),%eax
  803f28:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803f2b:	89 50 06             	mov    %edx,0x6(%eax)
  803f2e:	eb 12                	jmp    803f42 <alloc_block+0x309>
  803f30:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f33:	48                   	dec    %eax
  803f34:	c1 e0 04             	shl    $0x4,%eax
  803f37:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803f3d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f40:	89 02                	mov    %eax,(%edx)
  803f42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f45:	48                   	dec    %eax
  803f46:	c1 e0 04             	shl    $0x4,%eax
  803f49:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803f4f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f52:	89 02                	mov    %eax,(%edx)
  803f54:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f57:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f61:	48                   	dec    %eax
  803f62:	89 c2                	mov    %eax,%edx
  803f64:	c1 e2 04             	shl    $0x4,%edx
  803f67:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803f6d:	8b 12                	mov    (%edx),%edx
  803f6f:	42                   	inc    %edx
  803f70:	c1 e0 04             	shl    $0x4,%eax
  803f73:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f78:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803f7a:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f7e:	75 14                	jne    803f94 <alloc_block+0x35b>
  803f80:	83 ec 04             	sub    $0x4,%esp
  803f83:	68 58 5a 80 00       	push   $0x805a58
  803f88:	6a 6a                	push   $0x6a
  803f8a:	68 7b 5a 80 00       	push   $0x805a7b
  803f8f:	e8 3b dc ff ff       	call   801bcf <_panic>
  803f94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f97:	48                   	dec    %eax
  803f98:	c1 e0 04             	shl    $0x4,%eax
  803f9b:	05 60 62 94 00       	add    $0x946260,%eax
  803fa0:	8b 10                	mov    (%eax),%edx
  803fa2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fa5:	89 50 02             	mov    %edx,0x2(%eax)
  803fa8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fab:	8b 40 02             	mov    0x2(%eax),%eax
  803fae:	85 c0                	test   %eax,%eax
  803fb0:	74 16                	je     803fc8 <alloc_block+0x38f>
  803fb2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fb5:	48                   	dec    %eax
  803fb6:	c1 e0 04             	shl    $0x4,%eax
  803fb9:	05 60 62 94 00       	add    $0x946260,%eax
  803fbe:	8b 00                	mov    (%eax),%eax
  803fc0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fc3:	89 50 06             	mov    %edx,0x6(%eax)
  803fc6:	eb 12                	jmp    803fda <alloc_block+0x3a1>
  803fc8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fcb:	48                   	dec    %eax
  803fcc:	c1 e0 04             	shl    $0x4,%eax
  803fcf:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803fd5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fd8:	89 02                	mov    %eax,(%edx)
  803fda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fdd:	48                   	dec    %eax
  803fde:	c1 e0 04             	shl    $0x4,%eax
  803fe1:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803fe7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fea:	89 02                	mov    %eax,(%edx)
  803fec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fef:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ff6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ff9:	48                   	dec    %eax
  803ffa:	89 c2                	mov    %eax,%edx
  803ffc:	c1 e2 04             	shl    $0x4,%edx
  803fff:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804005:	8b 12                	mov    (%edx),%edx
  804007:	42                   	inc    %edx
  804008:	c1 e0 04             	shl    $0x4,%eax
  80400b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804010:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804012:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804015:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804018:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80401b:	0f 87 c5 fd ff ff    	ja     803de6 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804021:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804024:	c1 e0 04             	shl    $0x4,%eax
  804027:	05 60 62 94 00       	add    $0x946260,%eax
  80402c:	8b 00                	mov    (%eax),%eax
  80402e:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804031:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804035:	75 14                	jne    80404b <alloc_block+0x412>
  804037:	83 ec 04             	sub    $0x4,%esp
  80403a:	68 93 5a 80 00       	push   $0x805a93
  80403f:	6a 6e                	push   $0x6e
  804041:	68 7b 5a 80 00       	push   $0x805a7b
  804046:	e8 84 db ff ff       	call   801bcf <_panic>
  80404b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80404e:	8b 40 02             	mov    0x2(%eax),%eax
  804051:	85 c0                	test   %eax,%eax
  804053:	74 11                	je     804066 <alloc_block+0x42d>
  804055:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804058:	8b 40 02             	mov    0x2(%eax),%eax
  80405b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80405e:	8b 52 06             	mov    0x6(%edx),%edx
  804061:	89 50 06             	mov    %edx,0x6(%eax)
  804064:	eb 14                	jmp    80407a <alloc_block+0x441>
  804066:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804069:	8b 40 06             	mov    0x6(%eax),%eax
  80406c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80406f:	c1 e2 04             	shl    $0x4,%edx
  804072:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804078:	89 02                	mov    %eax,(%edx)
  80407a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80407d:	8b 40 06             	mov    0x6(%eax),%eax
  804080:	85 c0                	test   %eax,%eax
  804082:	74 11                	je     804095 <alloc_block+0x45c>
  804084:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804087:	8b 40 06             	mov    0x6(%eax),%eax
  80408a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80408d:	8b 52 02             	mov    0x2(%edx),%edx
  804090:	89 50 02             	mov    %edx,0x2(%eax)
  804093:	eb 14                	jmp    8040a9 <alloc_block+0x470>
  804095:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804098:	8b 40 02             	mov    0x2(%eax),%eax
  80409b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80409e:	c1 e2 04             	shl    $0x4,%edx
  8040a1:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8040a7:	89 02                	mov    %eax,(%edx)
  8040a9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040ac:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8040b3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040b6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040c0:	c1 e0 04             	shl    $0x4,%eax
  8040c3:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040c8:	8b 00                	mov    (%eax),%eax
  8040ca:	8d 50 ff             	lea    -0x1(%eax),%edx
  8040cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040d0:	c1 e0 04             	shl    $0x4,%eax
  8040d3:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040d8:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8040da:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040dd:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8040e1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040e4:	83 c0 0a             	add    $0xa,%eax
  8040e7:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8040ea:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8040ed:	c9                   	leave  
  8040ee:	c3                   	ret    

008040ef <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8040ef:	55                   	push   %ebp
  8040f0:	89 e5                	mov    %esp,%ebp
  8040f2:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8040f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8040f8:	83 e8 0a             	sub    $0xa,%eax
  8040fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8040fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804101:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804104:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804107:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80410b:	e9 1a 01 00 00       	jmp    80422a <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804110:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804113:	83 c0 0a             	add    $0xa,%eax
  804116:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804119:	ff 75 ec             	pushl  -0x14(%ebp)
  80411c:	e8 e8 fa ff ff       	call   803c09 <get_block_size>
  804121:	83 c4 04             	add    $0x4,%esp
  804124:	33 45 f4             	xor    -0xc(%ebp),%eax
  804127:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80412a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80412d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804130:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804133:	8a 40 01             	mov    0x1(%eax),%al
  804136:	3c 01                	cmp    $0x1,%al
  804138:	0f 85 f9 00 00 00    	jne    804237 <free_block+0x148>
  80413e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804141:	8a 10                	mov    (%eax),%dl
  804143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804146:	8a 00                	mov    (%eax),%al
  804148:	38 c2                	cmp    %al,%dl
  80414a:	0f 85 e7 00 00 00    	jne    804237 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804150:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804153:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804156:	73 06                	jae    80415e <free_block+0x6f>
  804158:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80415b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80415e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804162:	75 17                	jne    80417b <free_block+0x8c>
  804164:	83 ec 04             	sub    $0x4,%esp
  804167:	68 93 5a 80 00       	push   $0x805a93
  80416c:	68 83 00 00 00       	push   $0x83
  804171:	68 7b 5a 80 00       	push   $0x805a7b
  804176:	e8 54 da ff ff       	call   801bcf <_panic>
  80417b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80417e:	8b 40 02             	mov    0x2(%eax),%eax
  804181:	85 c0                	test   %eax,%eax
  804183:	74 11                	je     804196 <free_block+0xa7>
  804185:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804188:	8b 40 02             	mov    0x2(%eax),%eax
  80418b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80418e:	8b 52 06             	mov    0x6(%edx),%edx
  804191:	89 50 06             	mov    %edx,0x6(%eax)
  804194:	eb 19                	jmp    8041af <free_block+0xc0>
  804196:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804199:	8a 00                	mov    (%eax),%al
  80419b:	0f b6 d0             	movzbl %al,%edx
  80419e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041a1:	8b 40 06             	mov    0x6(%eax),%eax
  8041a4:	c1 e2 04             	shl    $0x4,%edx
  8041a7:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8041ad:	89 02                	mov    %eax,(%edx)
  8041af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041b2:	8b 40 06             	mov    0x6(%eax),%eax
  8041b5:	85 c0                	test   %eax,%eax
  8041b7:	74 11                	je     8041ca <free_block+0xdb>
  8041b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041bc:	8b 40 06             	mov    0x6(%eax),%eax
  8041bf:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8041c2:	8b 52 02             	mov    0x2(%edx),%edx
  8041c5:	89 50 02             	mov    %edx,0x2(%eax)
  8041c8:	eb 19                	jmp    8041e3 <free_block+0xf4>
  8041ca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041cd:	8a 00                	mov    (%eax),%al
  8041cf:	0f b6 d0             	movzbl %al,%edx
  8041d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041d5:	8b 40 02             	mov    0x2(%eax),%eax
  8041d8:	c1 e2 04             	shl    $0x4,%edx
  8041db:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8041e1:	89 02                	mov    %eax,(%edx)
  8041e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041e6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041f0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041f7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041fa:	8a 00                	mov    (%eax),%al
  8041fc:	0f b6 c0             	movzbl %al,%eax
  8041ff:	89 c2                	mov    %eax,%edx
  804201:	c1 e2 04             	shl    $0x4,%edx
  804204:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80420a:	8b 12                	mov    (%edx),%edx
  80420c:	4a                   	dec    %edx
  80420d:	c1 e0 04             	shl    $0x4,%eax
  804210:	05 6c 62 94 00       	add    $0x94626c,%eax
  804215:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804217:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80421a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80421d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804220:	8a 00                	mov    (%eax),%al
  804222:	8d 50 01             	lea    0x1(%eax),%edx
  804225:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804228:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80422a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80422d:	8a 00                	mov    (%eax),%al
  80422f:	3c 0b                	cmp    $0xb,%al
  804231:	0f 86 d9 fe ff ff    	jbe    804110 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804237:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80423a:	8a 00                	mov    (%eax),%al
  80423c:	3c 0b                	cmp    $0xb,%al
  80423e:	76 1c                	jbe    80425c <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804240:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804243:	83 c0 0a             	add    $0xa,%eax
  804246:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804249:	83 ec 0c             	sub    $0xc,%esp
  80424c:	ff 75 e0             	pushl  -0x20(%ebp)
  80424f:	e8 08 ed ff ff       	call   802f5c <delete_buddy_space>
  804254:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804257:	e9 af 00 00 00       	jmp    80430b <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80425c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804260:	75 17                	jne    804279 <free_block+0x18a>
  804262:	83 ec 04             	sub    $0x4,%esp
  804265:	68 58 5a 80 00       	push   $0x805a58
  80426a:	68 8d 00 00 00       	push   $0x8d
  80426f:	68 7b 5a 80 00       	push   $0x805a7b
  804274:	e8 56 d9 ff ff       	call   801bcf <_panic>
  804279:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80427c:	8a 00                	mov    (%eax),%al
  80427e:	0f b6 c0             	movzbl %al,%eax
  804281:	c1 e0 04             	shl    $0x4,%eax
  804284:	05 60 62 94 00       	add    $0x946260,%eax
  804289:	8b 10                	mov    (%eax),%edx
  80428b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80428e:	89 50 02             	mov    %edx,0x2(%eax)
  804291:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804294:	8b 40 02             	mov    0x2(%eax),%eax
  804297:	85 c0                	test   %eax,%eax
  804299:	74 1a                	je     8042b5 <free_block+0x1c6>
  80429b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80429e:	8a 00                	mov    (%eax),%al
  8042a0:	0f b6 c0             	movzbl %al,%eax
  8042a3:	c1 e0 04             	shl    $0x4,%eax
  8042a6:	05 60 62 94 00       	add    $0x946260,%eax
  8042ab:	8b 00                	mov    (%eax),%eax
  8042ad:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8042b0:	89 50 06             	mov    %edx,0x6(%eax)
  8042b3:	eb 16                	jmp    8042cb <free_block+0x1dc>
  8042b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042b8:	8a 00                	mov    (%eax),%al
  8042ba:	0f b6 c0             	movzbl %al,%eax
  8042bd:	c1 e0 04             	shl    $0x4,%eax
  8042c0:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8042c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042c9:	89 02                	mov    %eax,(%edx)
  8042cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042ce:	8a 00                	mov    (%eax),%al
  8042d0:	0f b6 c0             	movzbl %al,%eax
  8042d3:	c1 e0 04             	shl    $0x4,%eax
  8042d6:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8042dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042df:	89 02                	mov    %eax,(%edx)
  8042e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042e4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042ee:	8a 00                	mov    (%eax),%al
  8042f0:	0f b6 c0             	movzbl %al,%eax
  8042f3:	89 c2                	mov    %eax,%edx
  8042f5:	c1 e2 04             	shl    $0x4,%edx
  8042f8:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8042fe:	8b 12                	mov    (%edx),%edx
  804300:	42                   	inc    %edx
  804301:	c1 e0 04             	shl    $0x4,%eax
  804304:	05 6c 62 94 00       	add    $0x94626c,%eax
  804309:	89 10                	mov    %edx,(%eax)
}
  80430b:	90                   	nop
  80430c:	c9                   	leave  
  80430d:	c3                   	ret    

0080430e <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80430e:	55                   	push   %ebp
  80430f:	89 e5                	mov    %esp,%ebp
  804311:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  804314:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804318:	75 13                	jne    80432d <realloc_block+0x1f>
  80431a:	83 ec 0c             	sub    $0xc,%esp
  80431d:	ff 75 0c             	pushl  0xc(%ebp)
  804320:	e8 14 f9 ff ff       	call   803c39 <alloc_block>
  804325:	83 c4 10             	add    $0x10,%esp
  804328:	e9 a7 03 00 00       	jmp    8046d4 <realloc_block+0x3c6>
	if(newSize==0){
  80432d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804331:	75 18                	jne    80434b <realloc_block+0x3d>
		free_block(va);
  804333:	83 ec 0c             	sub    $0xc,%esp
  804336:	ff 75 08             	pushl  0x8(%ebp)
  804339:	e8 b1 fd ff ff       	call   8040ef <free_block>
  80433e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804341:	b8 00 00 00 00       	mov    $0x0,%eax
  804346:	e9 89 03 00 00       	jmp    8046d4 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80434b:	8b 45 08             	mov    0x8(%ebp),%eax
  80434e:	83 e8 0a             	sub    $0xa,%eax
  804351:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  804354:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804357:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80435a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80435d:	83 c0 0a             	add    $0xa,%eax
  804360:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  804363:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80436a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  804371:	eb 1e                	jmp    804391 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  804373:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804376:	ba 01 00 00 00       	mov    $0x1,%edx
  80437b:	88 c1                	mov    %al,%cl
  80437d:	d3 e2                	shl    %cl,%edx
  80437f:	89 d0                	mov    %edx,%eax
  804381:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  804384:	72 08                	jb     80438e <realloc_block+0x80>
			needed_level=i;
  804386:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804389:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80438c:	eb 09                	jmp    804397 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80438e:	ff 45 f0             	incl   -0x10(%ebp)
  804391:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804395:	7e dc                	jle    804373 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  804397:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80439b:	75 0a                	jne    8043a7 <realloc_block+0x99>
  80439d:	b8 00 00 00 00       	mov    $0x0,%eax
  8043a2:	e9 2d 03 00 00       	jmp    8046d4 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8043a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043aa:	8a 00                	mov    (%eax),%al
  8043ac:	0f b6 c0             	movzbl %al,%eax
  8043af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8043b2:	0f 8c 0b 01 00 00    	jl     8044c3 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8043b8:	e9 ed 00 00 00       	jmp    8044aa <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8043bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043c0:	8a 00                	mov    (%eax),%al
  8043c2:	0f b6 c0             	movzbl %al,%eax
  8043c5:	48                   	dec    %eax
  8043c6:	ba 01 00 00 00       	mov    $0x1,%edx
  8043cb:	88 c1                	mov    %al,%cl
  8043cd:	d3 e2                	shl    %cl,%edx
  8043cf:	89 d0                	mov    %edx,%eax
  8043d1:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8043d4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8043d7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8043da:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8043dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043e0:	8a 00                	mov    (%eax),%al
  8043e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8043e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043e8:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8043ea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043ed:	8a 10                	mov    (%eax),%dl
  8043ef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043f2:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8043f4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043f7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8043fb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8043ff:	75 17                	jne    804418 <realloc_block+0x10a>
  804401:	83 ec 04             	sub    $0x4,%esp
  804404:	68 58 5a 80 00       	push   $0x805a58
  804409:	68 b4 00 00 00       	push   $0xb4
  80440e:	68 7b 5a 80 00       	push   $0x805a7b
  804413:	e8 b7 d7 ff ff       	call   801bcf <_panic>
  804418:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80441b:	8a 00                	mov    (%eax),%al
  80441d:	0f b6 c0             	movzbl %al,%eax
  804420:	c1 e0 04             	shl    $0x4,%eax
  804423:	05 60 62 94 00       	add    $0x946260,%eax
  804428:	8b 10                	mov    (%eax),%edx
  80442a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80442d:	89 50 02             	mov    %edx,0x2(%eax)
  804430:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804433:	8b 40 02             	mov    0x2(%eax),%eax
  804436:	85 c0                	test   %eax,%eax
  804438:	74 1a                	je     804454 <realloc_block+0x146>
  80443a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80443d:	8a 00                	mov    (%eax),%al
  80443f:	0f b6 c0             	movzbl %al,%eax
  804442:	c1 e0 04             	shl    $0x4,%eax
  804445:	05 60 62 94 00       	add    $0x946260,%eax
  80444a:	8b 00                	mov    (%eax),%eax
  80444c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80444f:	89 50 06             	mov    %edx,0x6(%eax)
  804452:	eb 16                	jmp    80446a <realloc_block+0x15c>
  804454:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804457:	8a 00                	mov    (%eax),%al
  804459:	0f b6 c0             	movzbl %al,%eax
  80445c:	c1 e0 04             	shl    $0x4,%eax
  80445f:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804465:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804468:	89 02                	mov    %eax,(%edx)
  80446a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80446d:	8a 00                	mov    (%eax),%al
  80446f:	0f b6 c0             	movzbl %al,%eax
  804472:	c1 e0 04             	shl    $0x4,%eax
  804475:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80447b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80447e:	89 02                	mov    %eax,(%edx)
  804480:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804483:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80448a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80448d:	8a 00                	mov    (%eax),%al
  80448f:	0f b6 c0             	movzbl %al,%eax
  804492:	89 c2                	mov    %eax,%edx
  804494:	c1 e2 04             	shl    $0x4,%edx
  804497:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80449d:	8b 12                	mov    (%edx),%edx
  80449f:	42                   	inc    %edx
  8044a0:	c1 e0 04             	shl    $0x4,%eax
  8044a3:	05 6c 62 94 00       	add    $0x94626c,%eax
  8044a8:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8044aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044ad:	8a 00                	mov    (%eax),%al
  8044af:	0f b6 c0             	movzbl %al,%eax
  8044b2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8044b5:	0f 8f 02 ff ff ff    	jg     8043bd <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8044bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8044be:	e9 11 02 00 00       	jmp    8046d4 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8044c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8044c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044cc:	8a 00                	mov    (%eax),%al
  8044ce:	0f b6 c0             	movzbl %al,%eax
  8044d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8044d4:	eb 42                	jmp    804518 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8044d6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044d9:	ba 01 00 00 00       	mov    $0x1,%edx
  8044de:	88 c1                	mov    %al,%cl
  8044e0:	d3 e2                	shl    %cl,%edx
  8044e2:	89 d0                	mov    %edx,%eax
  8044e4:	33 45 ec             	xor    -0x14(%ebp),%eax
  8044e7:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8044ea:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8044ed:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8044f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8044f3:	8a 40 01             	mov    0x1(%eax),%al
  8044f6:	3c 01                	cmp    $0x1,%al
  8044f8:	75 26                	jne    804520 <realloc_block+0x212>
  8044fa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8044fd:	8a 00                	mov    (%eax),%al
  8044ff:	0f b6 c0             	movzbl %al,%eax
  804502:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  804505:	75 19                	jne    804520 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  804507:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80450a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80450d:	73 06                	jae    804515 <realloc_block+0x207>
  80450f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804512:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804515:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804518:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80451b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80451e:	7c b6                	jl     8044d6 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804520:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804523:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804526:	0f 85 56 01 00 00    	jne    804682 <realloc_block+0x374>
		check_address=address;
  80452c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80452f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804532:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804535:	8a 00                	mov    (%eax),%al
  804537:	0f b6 c0             	movzbl %al,%eax
  80453a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80453d:	e9 e4 00 00 00       	jmp    804626 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804542:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804545:	ba 01 00 00 00       	mov    $0x1,%edx
  80454a:	88 c1                	mov    %al,%cl
  80454c:	d3 e2                	shl    %cl,%edx
  80454e:	89 d0                	mov    %edx,%eax
  804550:	33 45 ec             	xor    -0x14(%ebp),%eax
  804553:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804556:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804559:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80455c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804560:	75 17                	jne    804579 <realloc_block+0x26b>
  804562:	83 ec 04             	sub    $0x4,%esp
  804565:	68 93 5a 80 00       	push   $0x805a93
  80456a:	68 ca 00 00 00       	push   $0xca
  80456f:	68 7b 5a 80 00       	push   $0x805a7b
  804574:	e8 56 d6 ff ff       	call   801bcf <_panic>
  804579:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80457c:	8b 40 02             	mov    0x2(%eax),%eax
  80457f:	85 c0                	test   %eax,%eax
  804581:	74 11                	je     804594 <realloc_block+0x286>
  804583:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804586:	8b 40 02             	mov    0x2(%eax),%eax
  804589:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80458c:	8b 52 06             	mov    0x6(%edx),%edx
  80458f:	89 50 06             	mov    %edx,0x6(%eax)
  804592:	eb 19                	jmp    8045ad <realloc_block+0x29f>
  804594:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804597:	8a 00                	mov    (%eax),%al
  804599:	0f b6 d0             	movzbl %al,%edx
  80459c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80459f:	8b 40 06             	mov    0x6(%eax),%eax
  8045a2:	c1 e2 04             	shl    $0x4,%edx
  8045a5:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8045ab:	89 02                	mov    %eax,(%edx)
  8045ad:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045b0:	8b 40 06             	mov    0x6(%eax),%eax
  8045b3:	85 c0                	test   %eax,%eax
  8045b5:	74 11                	je     8045c8 <realloc_block+0x2ba>
  8045b7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045ba:	8b 40 06             	mov    0x6(%eax),%eax
  8045bd:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8045c0:	8b 52 02             	mov    0x2(%edx),%edx
  8045c3:	89 50 02             	mov    %edx,0x2(%eax)
  8045c6:	eb 19                	jmp    8045e1 <realloc_block+0x2d3>
  8045c8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045cb:	8a 00                	mov    (%eax),%al
  8045cd:	0f b6 d0             	movzbl %al,%edx
  8045d0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045d3:	8b 40 02             	mov    0x2(%eax),%eax
  8045d6:	c1 e2 04             	shl    $0x4,%edx
  8045d9:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8045df:	89 02                	mov    %eax,(%edx)
  8045e1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045e4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8045eb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045ee:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045f5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8045f8:	8a 00                	mov    (%eax),%al
  8045fa:	0f b6 c0             	movzbl %al,%eax
  8045fd:	89 c2                	mov    %eax,%edx
  8045ff:	c1 e2 04             	shl    $0x4,%edx
  804602:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804608:	8b 12                	mov    (%edx),%edx
  80460a:	4a                   	dec    %edx
  80460b:	c1 e0 04             	shl    $0x4,%eax
  80460e:	05 6c 62 94 00       	add    $0x94626c,%eax
  804613:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804615:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804618:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80461b:	73 06                	jae    804623 <realloc_block+0x315>
  80461d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804620:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804623:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804626:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804629:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80462c:	0f 8c 10 ff ff ff    	jl     804542 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804632:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804635:	83 c0 0a             	add    $0xa,%eax
  804638:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80463b:	8b 45 08             	mov    0x8(%ebp),%eax
  80463e:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804641:	74 23                	je     804666 <realloc_block+0x358>
  804643:	83 ec 0c             	sub    $0xc,%esp
  804646:	ff 75 08             	pushl  0x8(%ebp)
  804649:	e8 bb f5 ff ff       	call   803c09 <get_block_size>
  80464e:	83 c4 10             	add    $0x10,%esp
  804651:	83 e8 0a             	sub    $0xa,%eax
  804654:	83 ec 04             	sub    $0x4,%esp
  804657:	50                   	push   %eax
  804658:	ff 75 08             	pushl  0x8(%ebp)
  80465b:	ff 75 c0             	pushl  -0x40(%ebp)
  80465e:	e8 1c e2 ff ff       	call   80287f <memmove>
  804663:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  804666:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804669:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80466c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80466f:	88 c2                	mov    %al,%dl
  804671:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804674:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  804676:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804679:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80467d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804680:	eb 52                	jmp    8046d4 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  804682:	83 ec 0c             	sub    $0xc,%esp
  804685:	ff 75 0c             	pushl  0xc(%ebp)
  804688:	e8 ac f5 ff ff       	call   803c39 <alloc_block>
  80468d:	83 c4 10             	add    $0x10,%esp
  804690:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  804693:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  804697:	74 36                	je     8046cf <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804699:	83 ec 0c             	sub    $0xc,%esp
  80469c:	ff 75 08             	pushl  0x8(%ebp)
  80469f:	e8 65 f5 ff ff       	call   803c09 <get_block_size>
  8046a4:	83 c4 10             	add    $0x10,%esp
  8046a7:	83 e8 0a             	sub    $0xa,%eax
  8046aa:	83 ec 04             	sub    $0x4,%esp
  8046ad:	50                   	push   %eax
  8046ae:	ff 75 08             	pushl  0x8(%ebp)
  8046b1:	ff 75 b8             	pushl  -0x48(%ebp)
  8046b4:	e8 4e e1 ff ff       	call   802807 <memcpy>
  8046b9:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8046bc:	83 ec 0c             	sub    $0xc,%esp
  8046bf:	ff 75 08             	pushl  0x8(%ebp)
  8046c2:	e8 28 fa ff ff       	call   8040ef <free_block>
  8046c7:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8046ca:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8046cd:	eb 05                	jmp    8046d4 <realloc_block+0x3c6>
	}
	return NULL;
  8046cf:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8046d4:	c9                   	leave  
  8046d5:	c3                   	ret    
  8046d6:	66 90                	xchg   %ax,%ax

008046d8 <__udivdi3>:
  8046d8:	55                   	push   %ebp
  8046d9:	57                   	push   %edi
  8046da:	56                   	push   %esi
  8046db:	53                   	push   %ebx
  8046dc:	83 ec 1c             	sub    $0x1c,%esp
  8046df:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8046e3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8046e7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8046eb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8046ef:	89 ca                	mov    %ecx,%edx
  8046f1:	89 f8                	mov    %edi,%eax
  8046f3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8046f7:	85 f6                	test   %esi,%esi
  8046f9:	75 2d                	jne    804728 <__udivdi3+0x50>
  8046fb:	39 cf                	cmp    %ecx,%edi
  8046fd:	77 65                	ja     804764 <__udivdi3+0x8c>
  8046ff:	89 fd                	mov    %edi,%ebp
  804701:	85 ff                	test   %edi,%edi
  804703:	75 0b                	jne    804710 <__udivdi3+0x38>
  804705:	b8 01 00 00 00       	mov    $0x1,%eax
  80470a:	31 d2                	xor    %edx,%edx
  80470c:	f7 f7                	div    %edi
  80470e:	89 c5                	mov    %eax,%ebp
  804710:	31 d2                	xor    %edx,%edx
  804712:	89 c8                	mov    %ecx,%eax
  804714:	f7 f5                	div    %ebp
  804716:	89 c1                	mov    %eax,%ecx
  804718:	89 d8                	mov    %ebx,%eax
  80471a:	f7 f5                	div    %ebp
  80471c:	89 cf                	mov    %ecx,%edi
  80471e:	89 fa                	mov    %edi,%edx
  804720:	83 c4 1c             	add    $0x1c,%esp
  804723:	5b                   	pop    %ebx
  804724:	5e                   	pop    %esi
  804725:	5f                   	pop    %edi
  804726:	5d                   	pop    %ebp
  804727:	c3                   	ret    
  804728:	39 ce                	cmp    %ecx,%esi
  80472a:	77 28                	ja     804754 <__udivdi3+0x7c>
  80472c:	0f bd fe             	bsr    %esi,%edi
  80472f:	83 f7 1f             	xor    $0x1f,%edi
  804732:	75 40                	jne    804774 <__udivdi3+0x9c>
  804734:	39 ce                	cmp    %ecx,%esi
  804736:	72 0a                	jb     804742 <__udivdi3+0x6a>
  804738:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80473c:	0f 87 9e 00 00 00    	ja     8047e0 <__udivdi3+0x108>
  804742:	b8 01 00 00 00       	mov    $0x1,%eax
  804747:	89 fa                	mov    %edi,%edx
  804749:	83 c4 1c             	add    $0x1c,%esp
  80474c:	5b                   	pop    %ebx
  80474d:	5e                   	pop    %esi
  80474e:	5f                   	pop    %edi
  80474f:	5d                   	pop    %ebp
  804750:	c3                   	ret    
  804751:	8d 76 00             	lea    0x0(%esi),%esi
  804754:	31 ff                	xor    %edi,%edi
  804756:	31 c0                	xor    %eax,%eax
  804758:	89 fa                	mov    %edi,%edx
  80475a:	83 c4 1c             	add    $0x1c,%esp
  80475d:	5b                   	pop    %ebx
  80475e:	5e                   	pop    %esi
  80475f:	5f                   	pop    %edi
  804760:	5d                   	pop    %ebp
  804761:	c3                   	ret    
  804762:	66 90                	xchg   %ax,%ax
  804764:	89 d8                	mov    %ebx,%eax
  804766:	f7 f7                	div    %edi
  804768:	31 ff                	xor    %edi,%edi
  80476a:	89 fa                	mov    %edi,%edx
  80476c:	83 c4 1c             	add    $0x1c,%esp
  80476f:	5b                   	pop    %ebx
  804770:	5e                   	pop    %esi
  804771:	5f                   	pop    %edi
  804772:	5d                   	pop    %ebp
  804773:	c3                   	ret    
  804774:	bd 20 00 00 00       	mov    $0x20,%ebp
  804779:	89 eb                	mov    %ebp,%ebx
  80477b:	29 fb                	sub    %edi,%ebx
  80477d:	89 f9                	mov    %edi,%ecx
  80477f:	d3 e6                	shl    %cl,%esi
  804781:	89 c5                	mov    %eax,%ebp
  804783:	88 d9                	mov    %bl,%cl
  804785:	d3 ed                	shr    %cl,%ebp
  804787:	89 e9                	mov    %ebp,%ecx
  804789:	09 f1                	or     %esi,%ecx
  80478b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80478f:	89 f9                	mov    %edi,%ecx
  804791:	d3 e0                	shl    %cl,%eax
  804793:	89 c5                	mov    %eax,%ebp
  804795:	89 d6                	mov    %edx,%esi
  804797:	88 d9                	mov    %bl,%cl
  804799:	d3 ee                	shr    %cl,%esi
  80479b:	89 f9                	mov    %edi,%ecx
  80479d:	d3 e2                	shl    %cl,%edx
  80479f:	8b 44 24 08          	mov    0x8(%esp),%eax
  8047a3:	88 d9                	mov    %bl,%cl
  8047a5:	d3 e8                	shr    %cl,%eax
  8047a7:	09 c2                	or     %eax,%edx
  8047a9:	89 d0                	mov    %edx,%eax
  8047ab:	89 f2                	mov    %esi,%edx
  8047ad:	f7 74 24 0c          	divl   0xc(%esp)
  8047b1:	89 d6                	mov    %edx,%esi
  8047b3:	89 c3                	mov    %eax,%ebx
  8047b5:	f7 e5                	mul    %ebp
  8047b7:	39 d6                	cmp    %edx,%esi
  8047b9:	72 19                	jb     8047d4 <__udivdi3+0xfc>
  8047bb:	74 0b                	je     8047c8 <__udivdi3+0xf0>
  8047bd:	89 d8                	mov    %ebx,%eax
  8047bf:	31 ff                	xor    %edi,%edi
  8047c1:	e9 58 ff ff ff       	jmp    80471e <__udivdi3+0x46>
  8047c6:	66 90                	xchg   %ax,%ax
  8047c8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8047cc:	89 f9                	mov    %edi,%ecx
  8047ce:	d3 e2                	shl    %cl,%edx
  8047d0:	39 c2                	cmp    %eax,%edx
  8047d2:	73 e9                	jae    8047bd <__udivdi3+0xe5>
  8047d4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8047d7:	31 ff                	xor    %edi,%edi
  8047d9:	e9 40 ff ff ff       	jmp    80471e <__udivdi3+0x46>
  8047de:	66 90                	xchg   %ax,%ax
  8047e0:	31 c0                	xor    %eax,%eax
  8047e2:	e9 37 ff ff ff       	jmp    80471e <__udivdi3+0x46>
  8047e7:	90                   	nop

008047e8 <__umoddi3>:
  8047e8:	55                   	push   %ebp
  8047e9:	57                   	push   %edi
  8047ea:	56                   	push   %esi
  8047eb:	53                   	push   %ebx
  8047ec:	83 ec 1c             	sub    $0x1c,%esp
  8047ef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8047f3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8047f7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8047fb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8047ff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804803:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804807:	89 f3                	mov    %esi,%ebx
  804809:	89 fa                	mov    %edi,%edx
  80480b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80480f:	89 34 24             	mov    %esi,(%esp)
  804812:	85 c0                	test   %eax,%eax
  804814:	75 1a                	jne    804830 <__umoddi3+0x48>
  804816:	39 f7                	cmp    %esi,%edi
  804818:	0f 86 a2 00 00 00    	jbe    8048c0 <__umoddi3+0xd8>
  80481e:	89 c8                	mov    %ecx,%eax
  804820:	89 f2                	mov    %esi,%edx
  804822:	f7 f7                	div    %edi
  804824:	89 d0                	mov    %edx,%eax
  804826:	31 d2                	xor    %edx,%edx
  804828:	83 c4 1c             	add    $0x1c,%esp
  80482b:	5b                   	pop    %ebx
  80482c:	5e                   	pop    %esi
  80482d:	5f                   	pop    %edi
  80482e:	5d                   	pop    %ebp
  80482f:	c3                   	ret    
  804830:	39 f0                	cmp    %esi,%eax
  804832:	0f 87 ac 00 00 00    	ja     8048e4 <__umoddi3+0xfc>
  804838:	0f bd e8             	bsr    %eax,%ebp
  80483b:	83 f5 1f             	xor    $0x1f,%ebp
  80483e:	0f 84 ac 00 00 00    	je     8048f0 <__umoddi3+0x108>
  804844:	bf 20 00 00 00       	mov    $0x20,%edi
  804849:	29 ef                	sub    %ebp,%edi
  80484b:	89 fe                	mov    %edi,%esi
  80484d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804851:	89 e9                	mov    %ebp,%ecx
  804853:	d3 e0                	shl    %cl,%eax
  804855:	89 d7                	mov    %edx,%edi
  804857:	89 f1                	mov    %esi,%ecx
  804859:	d3 ef                	shr    %cl,%edi
  80485b:	09 c7                	or     %eax,%edi
  80485d:	89 e9                	mov    %ebp,%ecx
  80485f:	d3 e2                	shl    %cl,%edx
  804861:	89 14 24             	mov    %edx,(%esp)
  804864:	89 d8                	mov    %ebx,%eax
  804866:	d3 e0                	shl    %cl,%eax
  804868:	89 c2                	mov    %eax,%edx
  80486a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80486e:	d3 e0                	shl    %cl,%eax
  804870:	89 44 24 04          	mov    %eax,0x4(%esp)
  804874:	8b 44 24 08          	mov    0x8(%esp),%eax
  804878:	89 f1                	mov    %esi,%ecx
  80487a:	d3 e8                	shr    %cl,%eax
  80487c:	09 d0                	or     %edx,%eax
  80487e:	d3 eb                	shr    %cl,%ebx
  804880:	89 da                	mov    %ebx,%edx
  804882:	f7 f7                	div    %edi
  804884:	89 d3                	mov    %edx,%ebx
  804886:	f7 24 24             	mull   (%esp)
  804889:	89 c6                	mov    %eax,%esi
  80488b:	89 d1                	mov    %edx,%ecx
  80488d:	39 d3                	cmp    %edx,%ebx
  80488f:	0f 82 87 00 00 00    	jb     80491c <__umoddi3+0x134>
  804895:	0f 84 91 00 00 00    	je     80492c <__umoddi3+0x144>
  80489b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80489f:	29 f2                	sub    %esi,%edx
  8048a1:	19 cb                	sbb    %ecx,%ebx
  8048a3:	89 d8                	mov    %ebx,%eax
  8048a5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8048a9:	d3 e0                	shl    %cl,%eax
  8048ab:	89 e9                	mov    %ebp,%ecx
  8048ad:	d3 ea                	shr    %cl,%edx
  8048af:	09 d0                	or     %edx,%eax
  8048b1:	89 e9                	mov    %ebp,%ecx
  8048b3:	d3 eb                	shr    %cl,%ebx
  8048b5:	89 da                	mov    %ebx,%edx
  8048b7:	83 c4 1c             	add    $0x1c,%esp
  8048ba:	5b                   	pop    %ebx
  8048bb:	5e                   	pop    %esi
  8048bc:	5f                   	pop    %edi
  8048bd:	5d                   	pop    %ebp
  8048be:	c3                   	ret    
  8048bf:	90                   	nop
  8048c0:	89 fd                	mov    %edi,%ebp
  8048c2:	85 ff                	test   %edi,%edi
  8048c4:	75 0b                	jne    8048d1 <__umoddi3+0xe9>
  8048c6:	b8 01 00 00 00       	mov    $0x1,%eax
  8048cb:	31 d2                	xor    %edx,%edx
  8048cd:	f7 f7                	div    %edi
  8048cf:	89 c5                	mov    %eax,%ebp
  8048d1:	89 f0                	mov    %esi,%eax
  8048d3:	31 d2                	xor    %edx,%edx
  8048d5:	f7 f5                	div    %ebp
  8048d7:	89 c8                	mov    %ecx,%eax
  8048d9:	f7 f5                	div    %ebp
  8048db:	89 d0                	mov    %edx,%eax
  8048dd:	e9 44 ff ff ff       	jmp    804826 <__umoddi3+0x3e>
  8048e2:	66 90                	xchg   %ax,%ax
  8048e4:	89 c8                	mov    %ecx,%eax
  8048e6:	89 f2                	mov    %esi,%edx
  8048e8:	83 c4 1c             	add    $0x1c,%esp
  8048eb:	5b                   	pop    %ebx
  8048ec:	5e                   	pop    %esi
  8048ed:	5f                   	pop    %edi
  8048ee:	5d                   	pop    %ebp
  8048ef:	c3                   	ret    
  8048f0:	3b 04 24             	cmp    (%esp),%eax
  8048f3:	72 06                	jb     8048fb <__umoddi3+0x113>
  8048f5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8048f9:	77 0f                	ja     80490a <__umoddi3+0x122>
  8048fb:	89 f2                	mov    %esi,%edx
  8048fd:	29 f9                	sub    %edi,%ecx
  8048ff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804903:	89 14 24             	mov    %edx,(%esp)
  804906:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80490a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80490e:	8b 14 24             	mov    (%esp),%edx
  804911:	83 c4 1c             	add    $0x1c,%esp
  804914:	5b                   	pop    %ebx
  804915:	5e                   	pop    %esi
  804916:	5f                   	pop    %edi
  804917:	5d                   	pop    %ebp
  804918:	c3                   	ret    
  804919:	8d 76 00             	lea    0x0(%esi),%esi
  80491c:	2b 04 24             	sub    (%esp),%eax
  80491f:	19 fa                	sbb    %edi,%edx
  804921:	89 d1                	mov    %edx,%ecx
  804923:	89 c6                	mov    %eax,%esi
  804925:	e9 71 ff ff ff       	jmp    80489b <__umoddi3+0xb3>
  80492a:	66 90                	xchg   %ax,%ax
  80492c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804930:	72 ea                	jb     80491c <__umoddi3+0x134>
  804932:	89 d9                	mov    %ebx,%ecx
  804934:	e9 62 ff ff ff       	jmp    80489b <__umoddi3+0xb3>
