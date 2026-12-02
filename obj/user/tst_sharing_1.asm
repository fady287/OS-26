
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
  800067:	e8 f5 39 00 00       	call   803a61 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 38 3a 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 af 32 00 00       	call   803376 <malloc>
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
  8000df:	e8 7d 39 00 00       	call   803a61 <sys_calculate_free_frames>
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
  80012c:	e8 80 21 00 00       	call   8022b1 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 73 39 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 49 80 00       	push   $0x80495c
  800150:	6a 0c                	push   $0xc
  800152:	e8 5a 21 00 00       	call   8022b1 <cprintf_colored>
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
  800174:	e8 e8 38 00 00       	call   803a61 <sys_calculate_free_frames>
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
  8001b9:	e8 a3 38 00 00       	call   803a61 <sys_calculate_free_frames>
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
  8001ff:	e8 ad 20 00 00       	call   8022b1 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 a0 38 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 4a 80 00       	push   $0x804a60
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 80 20 00 00       	call   8022b1 <cprintf_colored>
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
  800270:	e8 77 3b 00 00       	call   803dec <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 4a 80 00       	push   $0x804ad8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 1b 20 00 00       	call   8022b1 <cprintf_colored>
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
  8002ae:	e8 ae 37 00 00       	call   803a61 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 f1 37 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 eb 32 00 00       	call   8035bc <free>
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
  8002fc:	e8 ab 37 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 4b 80 00       	push   $0x804b10
  800318:	6a 0c                	push   $0xc
  80031a:	e8 92 1f 00 00       	call   8022b1 <cprintf_colored>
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
  8003bb:	e8 f1 1e 00 00       	call   8022b1 <cprintf_colored>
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
  8003d8:	e8 0f 3a 00 00       	call   803dec <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 4b 80 00       	push   $0x804b98
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 b3 1e 00 00       	call   8022b1 <cprintf_colored>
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
  80041b:	e8 91 1e 00 00       	call   8022b1 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 49 2f 00 00       	call   803376 <malloc>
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
  800480:	e8 2c 1e 00 00       	call   8022b1 <cprintf_colored>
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
  800549:	e8 63 1d 00 00       	call   8022b1 <cprintf_colored>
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
  800623:	e8 89 1c 00 00       	call   8022b1 <cprintf_colored>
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
  8006fd:	e8 af 1b 00 00       	call   8022b1 <cprintf_colored>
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
  8007d7:	e8 d5 1a 00 00       	call   8022b1 <cprintf_colored>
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
  8008b1:	e8 fb 19 00 00       	call   8022b1 <cprintf_colored>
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
  80098b:	e8 21 19 00 00       	call   8022b1 <cprintf_colored>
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
  800a89:	e8 23 18 00 00       	call   8022b1 <cprintf_colored>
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
  800b87:	e8 25 17 00 00       	call   8022b1 <cprintf_colored>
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
  800c85:	e8 27 16 00 00       	call   8022b1 <cprintf_colored>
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
  800d83:	e8 29 15 00 00       	call   8022b1 <cprintf_colored>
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
  800e70:	e8 3c 14 00 00       	call   8022b1 <cprintf_colored>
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
  800f5d:	e8 4f 13 00 00       	call   8022b1 <cprintf_colored>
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
  80104a:	e8 62 12 00 00       	call   8022b1 <cprintf_colored>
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
  80106d:	e8 3f 12 00 00       	call   8022b1 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 d6 29 00 00       	call   803a61 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 16 2a 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 b0 22 00 00       	call   803376 <malloc>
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
  8010f7:	e8 b5 11 00 00       	call   8022b1 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a8 29 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 4c 80 00       	push   $0x804cf8
  801121:	6a 0c                	push   $0xc
  801123:	e8 89 11 00 00       	call   8022b1 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 31 29 00 00       	call   803a61 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 4d 80 00       	push   $0x804d68
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 5d 11 00 00       	call   8022b1 <cprintf_colored>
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
  80117e:	e8 f3 21 00 00       	call   803376 <malloc>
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
  80122c:	e8 80 10 00 00       	call   8022b1 <cprintf_colored>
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
  801256:	e8 91 2b 00 00       	call   803dec <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4e 80 00       	push   $0x804e10
  801275:	6a 0c                	push   $0xc
  801277:	e8 35 10 00 00       	call   8022b1 <cprintf_colored>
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
  801297:	e8 af 18 00 00       	call   802b4b <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 a5 27 00 00       	call   803a61 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e8 27 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 bf 0f 00 00       	call   8022b1 <cprintf_colored>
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
  801348:	e8 69 0c 00 00       	call   801fb6 <_panic>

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
  8013a0:	e8 11 0c 00 00       	call   801fb6 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4e 80 00       	push   $0x804ee8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 fd 0e 00 00       	call   8022b1 <cprintf_colored>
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
  8013ea:	e8 c2 0e 00 00       	call   8022b1 <cprintf_colored>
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
  801427:	e8 85 0e 00 00       	call   8022b1 <cprintf_colored>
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
  8014a6:	e8 06 0e 00 00       	call   8022b1 <cprintf_colored>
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
  801561:	e8 4b 0d 00 00       	call   8022b1 <cprintf_colored>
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
  801605:	e8 a7 0c 00 00       	call   8022b1 <cprintf_colored>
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
  801632:	e8 7a 0c 00 00       	call   8022b1 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 5f 24 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 50 80 00       	push   $0x80508c
  801667:	6a 0c                	push   $0xc
  801669:	e8 43 0c 00 00       	call   8022b1 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e8 23 00 00       	call   803a61 <sys_calculate_free_frames>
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
  8016d4:	e8 d8 0b 00 00       	call   8022b1 <cprintf_colored>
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
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 50 51 80 00       	push   $0x805150
  801708:	6a 0e                	push   $0xe
  80170a:	e8 a2 0b 00 00       	call   8022b1 <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 84 51 80 00       	push   $0x805184
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 90 0b 00 00       	call   8022b1 <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 e0 51 80 00       	push   $0x8051e0
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 7e 0b 00 00       	call   8022b1 <cprintf_colored>
  801733:	83 c4 10             	add    $0x10,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801736:	a1 38 62 94 00       	mov    0x946238,%eax
  80173b:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  801741:	a1 38 62 94 00       	mov    0x946238,%eax
  801746:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	72 14                	jb     801764 <_main+0x76>
			panic("InitialWSError1: Please increase the WS size");
  801750:	83 ec 04             	sub    $0x4,%esp
  801753:	68 18 52 80 00       	push   $0x805218
  801758:	6a 1b                	push   $0x1b
  80175a:	68 45 52 80 00       	push   $0x805245
  80175f:	e8 52 08 00 00       	call   801fb6 <_panic>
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
  801783:	68 5c 52 80 00       	push   $0x80525c
  801788:	6a 03                	push   $0x3
  80178a:	e8 22 0b 00 00       	call   8022b1 <cprintf_colored>
  80178f:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801792:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801799:	e8 c3 22 00 00       	call   803a61 <sys_calculate_free_frames>
  80179e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017a1:	e8 06 23 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  8017a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017a9:	83 ec 04             	sub    $0x4,%esp
  8017ac:	6a 01                	push   $0x1
  8017ae:	68 00 10 00 00       	push   $0x1000
  8017b3:	68 9b 52 80 00       	push   $0x80529b
  8017b8:	e8 19 20 00 00       	call   8037d6 <smalloc>
  8017bd:	83 c4 10             	add    $0x10,%esp
  8017c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (x != (uint32*)pagealloc_start)
  8017c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c6:	39 45 d0             	cmp    %eax,-0x30(%ebp)
  8017c9:	74 19                	je     8017e4 <_main+0xf6>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8017cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017d2:	83 ec 08             	sub    $0x8,%esp
  8017d5:	68 a0 52 80 00       	push   $0x8052a0
  8017da:	6a 0c                	push   $0xc
  8017dc:	e8 d0 0a 00 00       	call   8022b1 <cprintf_colored>
  8017e1:	83 c4 10             	add    $0x10,%esp
		expected = 1+1 ; /*1page +1table*/
  8017e4:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		int diff = (freeFrames - sys_calculate_free_frames());
  8017eb:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  8017ee:	e8 6e 22 00 00       	call   803a61 <sys_calculate_free_frames>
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
  80182b:	e8 31 22 00 00       	call   803a61 <sys_calculate_free_frames>
  801830:	29 c6                	sub    %eax,%esi
  801832:	89 f0                	mov    %esi,%eax
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	53                   	push   %ebx
  801838:	ff 75 cc             	pushl  -0x34(%ebp)
  80183b:	50                   	push   %eax
  80183c:	68 10 53 80 00       	push   $0x805310
  801841:	6a 0c                	push   $0xc
  801843:	e8 69 0a 00 00       	call   8022b1 <cprintf_colored>
  801848:	83 c4 20             	add    $0x20,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80184b:	e8 5c 22 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  801850:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801853:	74 19                	je     80186e <_main+0x180>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong page file allocation: ");}
  801855:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	68 b4 53 80 00       	push   $0x8053b4
  801864:	6a 0c                	push   $0xc
  801866:	e8 46 0a 00 00       	call   8022b1 <cprintf_colored>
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
  8018b0:	e8 ac 21 00 00       	call   803a61 <sys_calculate_free_frames>
  8018b5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8018b8:	e8 ef 21 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  8018bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		z = smalloc("z", PAGE_SIZE + 4, 1);
  8018c0:	83 ec 04             	sub    $0x4,%esp
  8018c3:	6a 01                	push   $0x1
  8018c5:	68 04 10 00 00       	push   $0x1004
  8018ca:	68 d5 53 80 00       	push   $0x8053d5
  8018cf:	e8 02 1f 00 00       	call   8037d6 <smalloc>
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
  8018f1:	68 d8 53 80 00       	push   $0x8053d8
  8018f6:	6a 0c                	push   $0xc
  8018f8:	e8 b4 09 00 00       	call   8022b1 <cprintf_colored>
  8018fd:	83 c4 10             	add    $0x10,%esp
		expected = 2 ; /*2 pages*/
  801900:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801907:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  80190a:	e8 52 21 00 00       	call   803a61 <sys_calculate_free_frames>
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
  801941:	e8 1b 21 00 00       	call   803a61 <sys_calculate_free_frames>
  801946:	29 c3                	sub    %eax,%ebx
  801948:	89 d8                	mov    %ebx,%eax
  80194a:	ff 75 cc             	pushl  -0x34(%ebp)
  80194d:	50                   	push   %eax
  80194e:	68 48 54 80 00       	push   $0x805448
  801953:	6a 0c                	push   $0xc
  801955:	e8 57 09 00 00       	call   8022b1 <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80195d:	e8 4a 21 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  801962:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801965:	74 19                	je     801980 <_main+0x292>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong page file allocation: ");}
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	83 ec 08             	sub    $0x8,%esp
  801971:	68 e4 54 80 00       	push   $0x8054e4
  801976:	6a 0c                	push   $0xc
  801978:	e8 34 09 00 00       	call   8022b1 <cprintf_colored>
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
  8019c2:	e8 9a 20 00 00       	call   803a61 <sys_calculate_free_frames>
  8019c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019ca:	e8 dd 20 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		y = smalloc("y", 4, 1);
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	6a 01                	push   $0x1
  8019d7:	6a 04                	push   $0x4
  8019d9:	68 05 55 80 00       	push   $0x805505
  8019de:	e8 f3 1d 00 00       	call   8037d6 <smalloc>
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
  801a00:	68 08 55 80 00       	push   $0x805508
  801a05:	6a 0c                	push   $0xc
  801a07:	e8 a5 08 00 00       	call   8022b1 <cprintf_colored>
  801a0c:	83 c4 10             	add    $0x10,%esp
		expected = 1 ; /*1 page*/
  801a0f:	c7 45 cc 01 00 00 00 	movl   $0x1,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801a16:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a19:	e8 43 20 00 00       	call   803a61 <sys_calculate_free_frames>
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
  801a50:	e8 0c 20 00 00       	call   803a61 <sys_calculate_free_frames>
  801a55:	29 c3                	sub    %eax,%ebx
  801a57:	89 d8                	mov    %ebx,%eax
  801a59:	ff 75 cc             	pushl  -0x34(%ebp)
  801a5c:	50                   	push   %eax
  801a5d:	68 78 55 80 00       	push   $0x805578
  801a62:	6a 0c                	push   $0xc
  801a64:	e8 48 08 00 00       	call   8022b1 <cprintf_colored>
  801a69:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a6c:	e8 3b 20 00 00       	call   803aac <sys_pf_calculate_allocated_pages>
  801a71:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a74:	74 19                	je     801a8f <_main+0x3a1>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong page file allocation: ");}
  801a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a7d:	83 ec 08             	sub    $0x8,%esp
  801a80:	68 14 56 80 00       	push   $0x805614
  801a85:	6a 0c                	push   $0xc
  801a87:	e8 25 08 00 00       	call   8022b1 <cprintf_colored>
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
  801ad4:	68 38 56 80 00       	push   $0x805638
  801ad9:	6a 03                	push   $0x3
  801adb:	e8 d1 07 00 00       	call   8022b1 <cprintf_colored>
  801ae0:	83 c4 10             	add    $0x10,%esp
	{
		if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801ae3:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae8:	8b 80 2c 0f 00 00    	mov    0xf2c(%eax),%eax
  801aee:	83 f8 03             	cmp    $0x3,%eax
  801af1:	74 19                	je     801b0c <_main+0x41e>
		{
			is_correct = 0;
  801af3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801afa:	83 ec 08             	sub    $0x8,%esp
  801afd:	68 64 56 80 00       	push   $0x805664
  801b02:	6a 0c                	push   $0xc
  801b04:	e8 a8 07 00 00       	call   8022b1 <cprintf_colored>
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
  801b1c:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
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
  801b45:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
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
  801b6e:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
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
  801bb2:	68 90 56 80 00       	push   $0x805690
  801bb7:	6a 0c                	push   $0xc
  801bb9:	e8 f3 06 00 00       	call   8022b1 <cprintf_colored>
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
  801bd5:	68 c0 56 80 00       	push   $0x8056c0
  801bda:	6a 03                	push   $0x3
  801bdc:	e8 d0 06 00 00       	call   8022b1 <cprintf_colored>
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
  801c61:	68 f0 56 80 00       	push   $0x8056f0
  801c66:	6a 0c                	push   $0xc
  801c68:	e8 44 06 00 00       	call   8022b1 <cprintf_colored>
  801c6d:	83 c4 10             	add    $0x10,%esp
		if( x[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c70:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c73:	05 fc 0f 00 00       	add    $0xffc,%eax
  801c78:	8b 00                	mov    (%eax),%eax
  801c7a:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c7d:	74 19                	je     801c98 <_main+0x5aa>
  801c7f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c86:	83 ec 08             	sub    $0x8,%esp
  801c89:	68 f0 56 80 00       	push   $0x8056f0
  801c8e:	6a 0c                	push   $0xc
  801c90:	e8 1c 06 00 00       	call   8022b1 <cprintf_colored>
  801c95:	83 c4 10             	add    $0x10,%esp

		if( y[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c98:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ca0:	74 19                	je     801cbb <_main+0x5cd>
  801ca2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	68 f0 56 80 00       	push   $0x8056f0
  801cb1:	6a 0c                	push   $0xc
  801cb3:	e8 f9 05 00 00       	call   8022b1 <cprintf_colored>
  801cb8:	83 c4 10             	add    $0x10,%esp
		if( y[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801cbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801cbe:	05 fc 0f 00 00       	add    $0xffc,%eax
  801cc3:	8b 00                	mov    (%eax),%eax
  801cc5:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cc8:	74 19                	je     801ce3 <_main+0x5f5>
  801cca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cd1:	83 ec 08             	sub    $0x8,%esp
  801cd4:	68 f0 56 80 00       	push   $0x8056f0
  801cd9:	6a 0c                	push   $0xc
  801cdb:	e8 d1 05 00 00       	call   8022b1 <cprintf_colored>
  801ce0:	83 c4 10             	add    $0x10,%esp

		if( z[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801ce3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ce6:	8b 00                	mov    (%eax),%eax
  801ce8:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ceb:	74 19                	je     801d06 <_main+0x618>
  801ced:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cf4:	83 ec 08             	sub    $0x8,%esp
  801cf7:	68 f0 56 80 00       	push   $0x8056f0
  801cfc:	6a 0c                	push   $0xc
  801cfe:	e8 ae 05 00 00       	call   8022b1 <cprintf_colored>
  801d03:	83 c4 10             	add    $0x10,%esp
		if( z[2*PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801d06:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d09:	05 fc 1f 00 00       	add    $0x1ffc,%eax
  801d0e:	8b 00                	mov    (%eax),%eax
  801d10:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d13:	74 19                	je     801d2e <_main+0x640>
  801d15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1c:	83 ec 08             	sub    $0x8,%esp
  801d1f:	68 f0 56 80 00       	push   $0x8056f0
  801d24:	6a 0c                	push   $0xc
  801d26:	e8 86 05 00 00       	call   8022b1 <cprintf_colored>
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
  801d3e:	68 20 57 80 00       	push   $0x805720
  801d43:	6a 0a                	push   $0xa
  801d45:	e8 67 05 00 00       	call   8022b1 <cprintf_colored>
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
  801d61:	e8 c3 1e 00 00       	call   803c29 <sys_getenvindex>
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
  801d80:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d85:	a1 38 62 94 00       	mov    0x946238,%eax
  801d8a:	8a 40 18             	mov    0x18(%eax),%al
  801d8d:	84 c0                	test   %al,%al
  801d8f:	74 0d                	je     801d9e <libmain+0x49>
		binaryname = myEnv->prog_name;
  801d91:	a1 38 62 94 00       	mov    0x946238,%eax
  801d96:	83 c0 18             	add    $0x18,%eax
  801d99:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801d9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da2:	7e 0a                	jle    801dae <libmain+0x59>
		binaryname = argv[0];
  801da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da7:	8b 00                	mov    (%eax),%eax
  801da9:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801dae:	83 ec 08             	sub    $0x8,%esp
  801db1:	ff 75 0c             	pushl  0xc(%ebp)
  801db4:	ff 75 08             	pushl  0x8(%ebp)
  801db7:	e8 32 f9 ff ff       	call   8016ee <_main>
  801dbc:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dbf:	a1 00 60 80 00       	mov    0x806000,%eax
  801dc4:	85 c0                	test   %eax,%eax
  801dc6:	0f 84 b8 01 00 00    	je     801f84 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801dcc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801dd2:	bb a0 58 80 00       	mov    $0x8058a0,%ebx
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
  801e0a:	e8 1a 20 00 00       	call   803e29 <sys_utilities>
  801e0f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e12:	e8 9a 1b 00 00       	call   8039b1 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	68 7c 57 80 00       	push   $0x80577c
  801e1f:	e8 60 04 00 00       	call   802284 <cprintf>
  801e24:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	74 58                	je     801e86 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e2e:	e8 14 20 00 00       	call   803e47 <sys_get_optimal_num_faults>
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e36:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e3c:	bb 04 59 80 00       	mov    $0x805904,%ebx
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
  801e69:	e8 bb 1f 00 00       	call   803e29 <sys_utilities>
  801e6e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e71:	83 ec 08             	sub    $0x8,%esp
  801e74:	ff 75 dc             	pushl  -0x24(%ebp)
  801e77:	68 a4 57 80 00       	push   $0x8057a4
  801e7c:	e8 03 04 00 00       	call   802284 <cprintf>
  801e81:	83 c4 10             	add    $0x10,%esp
  801e84:	eb 59                	jmp    801edf <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e86:	a1 38 62 94 00       	mov    0x946238,%eax
  801e8b:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801e91:	a1 38 62 94 00       	mov    0x946238,%eax
  801e96:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	52                   	push   %edx
  801ea0:	50                   	push   %eax
  801ea1:	68 c8 57 80 00       	push   $0x8057c8
  801ea6:	e8 d9 03 00 00       	call   802284 <cprintf>
  801eab:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801eae:	a1 38 62 94 00       	mov    0x946238,%eax
  801eb3:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801eb9:	a1 38 62 94 00       	mov    0x946238,%eax
  801ebe:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801ec4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec9:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801ecf:	51                   	push   %ecx
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	68 f0 57 80 00       	push   $0x8057f0
  801ed7:	e8 a8 03 00 00       	call   802284 <cprintf>
  801edc:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801edf:	a1 38 62 94 00       	mov    0x946238,%eax
  801ee4:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	50                   	push   %eax
  801eee:	68 48 58 80 00       	push   $0x805848
  801ef3:	e8 8c 03 00 00       	call   802284 <cprintf>
  801ef8:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801efb:	83 ec 0c             	sub    $0xc,%esp
  801efe:	68 5c 58 80 00       	push   $0x80585c
  801f03:	e8 7c 03 00 00       	call   802284 <cprintf>
  801f08:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f0b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f12:	eb 29                	jmp    801f3d <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f14:	a1 38 62 94 00       	mov    0x946238,%eax
  801f19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f1c:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f22:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801f26:	83 ec 04             	sub    $0x4,%esp
  801f29:	50                   	push   %eax
  801f2a:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f2d:	68 73 58 80 00       	push   $0x805873
  801f32:	e8 4d 03 00 00       	call   802284 <cprintf>
  801f37:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f3a:	ff 45 e4             	incl   -0x1c(%ebp)
  801f3d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801f41:	7e d1                	jle    801f14 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f43:	83 ec 0c             	sub    $0xc,%esp
  801f46:	68 82 58 80 00       	push   $0x805882
  801f4b:	e8 34 03 00 00       	call   802284 <cprintf>
  801f50:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801f53:	a1 38 62 94 00       	mov    0x946238,%eax
  801f58:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801f5e:	83 ec 08             	sub    $0x8,%esp
  801f61:	50                   	push   %eax
  801f62:	68 86 58 80 00       	push   $0x805886
  801f67:	e8 18 03 00 00       	call   802284 <cprintf>
  801f6c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f6f:	83 ec 0c             	sub    $0xc,%esp
  801f72:	68 7c 57 80 00       	push   $0x80577c
  801f77:	e8 08 03 00 00       	call   802284 <cprintf>
  801f7c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f7f:	e8 47 1a 00 00       	call   8039cb <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801f84:	e8 1f 00 00 00       	call   801fa8 <exit>
}
  801f89:	90                   	nop
  801f8a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801f8d:	5b                   	pop    %ebx
  801f8e:	5e                   	pop    %esi
  801f8f:	5f                   	pop    %edi
  801f90:	5d                   	pop    %ebp
  801f91:	c3                   	ret    

00801f92 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
  801f95:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801f98:	83 ec 0c             	sub    $0xc,%esp
  801f9b:	6a 00                	push   $0x0
  801f9d:	e8 53 1c 00 00       	call   803bf5 <sys_destroy_env>
  801fa2:	83 c4 10             	add    $0x10,%esp
}
  801fa5:	90                   	nop
  801fa6:	c9                   	leave  
  801fa7:	c3                   	ret    

00801fa8 <exit>:

void
exit(void)
{
  801fa8:	55                   	push   %ebp
  801fa9:	89 e5                	mov    %esp,%ebp
  801fab:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fae:	e8 a8 1c 00 00       	call   803c5b <sys_exit_env>
}
  801fb3:	90                   	nop
  801fb4:	c9                   	leave  
  801fb5:	c3                   	ret    

00801fb6 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fb6:	55                   	push   %ebp
  801fb7:	89 e5                	mov    %esp,%ebp
  801fb9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fbc:	8d 45 10             	lea    0x10(%ebp),%eax
  801fbf:	83 c0 04             	add    $0x4,%eax
  801fc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fc5:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fca:	85 c0                	test   %eax,%eax
  801fcc:	74 16                	je     801fe4 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fce:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fd3:	83 ec 08             	sub    $0x8,%esp
  801fd6:	50                   	push   %eax
  801fd7:	68 68 59 80 00       	push   $0x805968
  801fdc:	e8 a3 02 00 00       	call   802284 <cprintf>
  801fe1:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801fe4:	a1 04 60 80 00       	mov    0x806004,%eax
  801fe9:	83 ec 0c             	sub    $0xc,%esp
  801fec:	ff 75 0c             	pushl  0xc(%ebp)
  801fef:	ff 75 08             	pushl  0x8(%ebp)
  801ff2:	50                   	push   %eax
  801ff3:	68 70 59 80 00       	push   $0x805970
  801ff8:	6a 74                	push   $0x74
  801ffa:	e8 b2 02 00 00       	call   8022b1 <cprintf_colored>
  801fff:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802002:	8b 45 10             	mov    0x10(%ebp),%eax
  802005:	83 ec 08             	sub    $0x8,%esp
  802008:	ff 75 f4             	pushl  -0xc(%ebp)
  80200b:	50                   	push   %eax
  80200c:	e8 04 02 00 00       	call   802215 <vcprintf>
  802011:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802014:	83 ec 08             	sub    $0x8,%esp
  802017:	6a 00                	push   $0x0
  802019:	68 98 59 80 00       	push   $0x805998
  80201e:	e8 f2 01 00 00       	call   802215 <vcprintf>
  802023:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802026:	e8 7d ff ff ff       	call   801fa8 <exit>

	// should not return here
	while (1) ;
  80202b:	eb fe                	jmp    80202b <_panic+0x75>

0080202d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80202d:	55                   	push   %ebp
  80202e:	89 e5                	mov    %esp,%ebp
  802030:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802033:	a1 38 62 94 00       	mov    0x946238,%eax
  802038:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80203e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802041:	39 c2                	cmp    %eax,%edx
  802043:	74 14                	je     802059 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802045:	83 ec 04             	sub    $0x4,%esp
  802048:	68 9c 59 80 00       	push   $0x80599c
  80204d:	6a 26                	push   $0x26
  80204f:	68 e8 59 80 00       	push   $0x8059e8
  802054:	e8 5d ff ff ff       	call   801fb6 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802059:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802060:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802067:	e9 c5 00 00 00       	jmp    802131 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80206c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80206f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802076:	8b 45 08             	mov    0x8(%ebp),%eax
  802079:	01 d0                	add    %edx,%eax
  80207b:	8b 00                	mov    (%eax),%eax
  80207d:	85 c0                	test   %eax,%eax
  80207f:	75 08                	jne    802089 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802081:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802084:	e9 a5 00 00 00       	jmp    80212e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802089:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802090:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802097:	eb 69                	jmp    802102 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802099:	a1 38 62 94 00       	mov    0x946238,%eax
  80209e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020a4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020a7:	89 d0                	mov    %edx,%eax
  8020a9:	01 c0                	add    %eax,%eax
  8020ab:	01 d0                	add    %edx,%eax
  8020ad:	c1 e0 03             	shl    $0x3,%eax
  8020b0:	01 c8                	add    %ecx,%eax
  8020b2:	8a 40 04             	mov    0x4(%eax),%al
  8020b5:	84 c0                	test   %al,%al
  8020b7:	75 46                	jne    8020ff <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020b9:	a1 38 62 94 00       	mov    0x946238,%eax
  8020be:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020c4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020c7:	89 d0                	mov    %edx,%eax
  8020c9:	01 c0                	add    %eax,%eax
  8020cb:	01 d0                	add    %edx,%eax
  8020cd:	c1 e0 03             	shl    $0x3,%eax
  8020d0:	01 c8                	add    %ecx,%eax
  8020d2:	8b 00                	mov    (%eax),%eax
  8020d4:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020d7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020da:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020df:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020e4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8020eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ee:	01 c8                	add    %ecx,%eax
  8020f0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020f2:	39 c2                	cmp    %eax,%edx
  8020f4:	75 09                	jne    8020ff <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8020f6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8020fd:	eb 15                	jmp    802114 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020ff:	ff 45 e8             	incl   -0x18(%ebp)
  802102:	a1 38 62 94 00       	mov    0x946238,%eax
  802107:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80210d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802110:	39 c2                	cmp    %eax,%edx
  802112:	77 85                	ja     802099 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802114:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802118:	75 14                	jne    80212e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80211a:	83 ec 04             	sub    $0x4,%esp
  80211d:	68 f4 59 80 00       	push   $0x8059f4
  802122:	6a 3a                	push   $0x3a
  802124:	68 e8 59 80 00       	push   $0x8059e8
  802129:	e8 88 fe ff ff       	call   801fb6 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80212e:	ff 45 f0             	incl   -0x10(%ebp)
  802131:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802134:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802137:	0f 8c 2f ff ff ff    	jl     80206c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80213d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802144:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80214b:	eb 26                	jmp    802173 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80214d:	a1 38 62 94 00       	mov    0x946238,%eax
  802152:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802158:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80215b:	89 d0                	mov    %edx,%eax
  80215d:	01 c0                	add    %eax,%eax
  80215f:	01 d0                	add    %edx,%eax
  802161:	c1 e0 03             	shl    $0x3,%eax
  802164:	01 c8                	add    %ecx,%eax
  802166:	8a 40 04             	mov    0x4(%eax),%al
  802169:	3c 01                	cmp    $0x1,%al
  80216b:	75 03                	jne    802170 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80216d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802170:	ff 45 e0             	incl   -0x20(%ebp)
  802173:	a1 38 62 94 00       	mov    0x946238,%eax
  802178:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80217e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802181:	39 c2                	cmp    %eax,%edx
  802183:	77 c8                	ja     80214d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802185:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802188:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80218b:	74 14                	je     8021a1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80218d:	83 ec 04             	sub    $0x4,%esp
  802190:	68 48 5a 80 00       	push   $0x805a48
  802195:	6a 44                	push   $0x44
  802197:	68 e8 59 80 00       	push   $0x8059e8
  80219c:	e8 15 fe ff ff       	call   801fb6 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021a1:	90                   	nop
  8021a2:	c9                   	leave  
  8021a3:	c3                   	ret    

008021a4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021a4:	55                   	push   %ebp
  8021a5:	89 e5                	mov    %esp,%ebp
  8021a7:	53                   	push   %ebx
  8021a8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ae:	8b 00                	mov    (%eax),%eax
  8021b0:	8d 48 01             	lea    0x1(%eax),%ecx
  8021b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021b6:	89 0a                	mov    %ecx,(%edx)
  8021b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8021bb:	88 d1                	mov    %dl,%cl
  8021bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c7:	8b 00                	mov    (%eax),%eax
  8021c9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021ce:	75 30                	jne    802200 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021d0:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  8021d6:	a0 40 62 94 00       	mov    0x946240,%al
  8021db:	0f b6 c0             	movzbl %al,%eax
  8021de:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021e1:	8b 09                	mov    (%ecx),%ecx
  8021e3:	89 cb                	mov    %ecx,%ebx
  8021e5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021e8:	83 c1 08             	add    $0x8,%ecx
  8021eb:	52                   	push   %edx
  8021ec:	50                   	push   %eax
  8021ed:	53                   	push   %ebx
  8021ee:	51                   	push   %ecx
  8021ef:	e8 79 17 00 00       	call   80396d <sys_cputs>
  8021f4:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8021f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802200:	8b 45 0c             	mov    0xc(%ebp),%eax
  802203:	8b 40 04             	mov    0x4(%eax),%eax
  802206:	8d 50 01             	lea    0x1(%eax),%edx
  802209:	8b 45 0c             	mov    0xc(%ebp),%eax
  80220c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80220f:	90                   	nop
  802210:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802213:	c9                   	leave  
  802214:	c3                   	ret    

00802215 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802215:	55                   	push   %ebp
  802216:	89 e5                	mov    %esp,%ebp
  802218:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80221e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802225:	00 00 00 
	b.cnt = 0;
  802228:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80222f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802232:	ff 75 0c             	pushl  0xc(%ebp)
  802235:	ff 75 08             	pushl  0x8(%ebp)
  802238:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80223e:	50                   	push   %eax
  80223f:	68 a4 21 80 00       	push   $0x8021a4
  802244:	e8 5a 02 00 00       	call   8024a3 <vprintfmt>
  802249:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80224c:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  802252:	a0 40 62 94 00       	mov    0x946240,%al
  802257:	0f b6 c0             	movzbl %al,%eax
  80225a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802260:	52                   	push   %edx
  802261:	50                   	push   %eax
  802262:	51                   	push   %ecx
  802263:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802269:	83 c0 08             	add    $0x8,%eax
  80226c:	50                   	push   %eax
  80226d:	e8 fb 16 00 00       	call   80396d <sys_cputs>
  802272:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802275:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  80227c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802282:	c9                   	leave  
  802283:	c3                   	ret    

00802284 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802284:	55                   	push   %ebp
  802285:	89 e5                	mov    %esp,%ebp
  802287:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80228a:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  802291:	8d 45 0c             	lea    0xc(%ebp),%eax
  802294:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802297:	8b 45 08             	mov    0x8(%ebp),%eax
  80229a:	83 ec 08             	sub    $0x8,%esp
  80229d:	ff 75 f4             	pushl  -0xc(%ebp)
  8022a0:	50                   	push   %eax
  8022a1:	e8 6f ff ff ff       	call   802215 <vcprintf>
  8022a6:	83 c4 10             	add    $0x10,%esp
  8022a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022af:	c9                   	leave  
  8022b0:	c3                   	ret    

008022b1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022b1:	55                   	push   %ebp
  8022b2:	89 e5                	mov    %esp,%ebp
  8022b4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022b7:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022be:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c1:	c1 e0 08             	shl    $0x8,%eax
  8022c4:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  8022c9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022cc:	83 c0 04             	add    $0x4,%eax
  8022cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022d5:	83 ec 08             	sub    $0x8,%esp
  8022d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8022db:	50                   	push   %eax
  8022dc:	e8 34 ff ff ff       	call   802215 <vcprintf>
  8022e1:	83 c4 10             	add    $0x10,%esp
  8022e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8022e7:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  8022ee:	07 00 00 

	return cnt;
  8022f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022f4:	c9                   	leave  
  8022f5:	c3                   	ret    

008022f6 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8022f6:	55                   	push   %ebp
  8022f7:	89 e5                	mov    %esp,%ebp
  8022f9:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8022fc:	e8 b0 16 00 00       	call   8039b1 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802301:	8d 45 0c             	lea    0xc(%ebp),%eax
  802304:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802307:	8b 45 08             	mov    0x8(%ebp),%eax
  80230a:	83 ec 08             	sub    $0x8,%esp
  80230d:	ff 75 f4             	pushl  -0xc(%ebp)
  802310:	50                   	push   %eax
  802311:	e8 ff fe ff ff       	call   802215 <vcprintf>
  802316:	83 c4 10             	add    $0x10,%esp
  802319:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80231c:	e8 aa 16 00 00       	call   8039cb <sys_unlock_cons>
	return cnt;
  802321:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802324:	c9                   	leave  
  802325:	c3                   	ret    

00802326 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802326:	55                   	push   %ebp
  802327:	89 e5                	mov    %esp,%ebp
  802329:	53                   	push   %ebx
  80232a:	83 ec 14             	sub    $0x14,%esp
  80232d:	8b 45 10             	mov    0x10(%ebp),%eax
  802330:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802333:	8b 45 14             	mov    0x14(%ebp),%eax
  802336:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802339:	8b 45 18             	mov    0x18(%ebp),%eax
  80233c:	ba 00 00 00 00       	mov    $0x0,%edx
  802341:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802344:	77 55                	ja     80239b <printnum+0x75>
  802346:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802349:	72 05                	jb     802350 <printnum+0x2a>
  80234b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80234e:	77 4b                	ja     80239b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802350:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802353:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802356:	8b 45 18             	mov    0x18(%ebp),%eax
  802359:	ba 00 00 00 00       	mov    $0x0,%edx
  80235e:	52                   	push   %edx
  80235f:	50                   	push   %eax
  802360:	ff 75 f4             	pushl  -0xc(%ebp)
  802363:	ff 75 f0             	pushl  -0x10(%ebp)
  802366:	e8 f9 22 00 00       	call   804664 <__udivdi3>
  80236b:	83 c4 10             	add    $0x10,%esp
  80236e:	83 ec 04             	sub    $0x4,%esp
  802371:	ff 75 20             	pushl  0x20(%ebp)
  802374:	53                   	push   %ebx
  802375:	ff 75 18             	pushl  0x18(%ebp)
  802378:	52                   	push   %edx
  802379:	50                   	push   %eax
  80237a:	ff 75 0c             	pushl  0xc(%ebp)
  80237d:	ff 75 08             	pushl  0x8(%ebp)
  802380:	e8 a1 ff ff ff       	call   802326 <printnum>
  802385:	83 c4 20             	add    $0x20,%esp
  802388:	eb 1a                	jmp    8023a4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80238a:	83 ec 08             	sub    $0x8,%esp
  80238d:	ff 75 0c             	pushl  0xc(%ebp)
  802390:	ff 75 20             	pushl  0x20(%ebp)
  802393:	8b 45 08             	mov    0x8(%ebp),%eax
  802396:	ff d0                	call   *%eax
  802398:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80239b:	ff 4d 1c             	decl   0x1c(%ebp)
  80239e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023a2:	7f e6                	jg     80238a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023a4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023a7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023b2:	53                   	push   %ebx
  8023b3:	51                   	push   %ecx
  8023b4:	52                   	push   %edx
  8023b5:	50                   	push   %eax
  8023b6:	e8 b9 23 00 00       	call   804774 <__umoddi3>
  8023bb:	83 c4 10             	add    $0x10,%esp
  8023be:	05 b4 5c 80 00       	add    $0x805cb4,%eax
  8023c3:	8a 00                	mov    (%eax),%al
  8023c5:	0f be c0             	movsbl %al,%eax
  8023c8:	83 ec 08             	sub    $0x8,%esp
  8023cb:	ff 75 0c             	pushl  0xc(%ebp)
  8023ce:	50                   	push   %eax
  8023cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d2:	ff d0                	call   *%eax
  8023d4:	83 c4 10             	add    $0x10,%esp
}
  8023d7:	90                   	nop
  8023d8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023db:	c9                   	leave  
  8023dc:	c3                   	ret    

008023dd <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023dd:	55                   	push   %ebp
  8023de:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023e0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023e4:	7e 1c                	jle    802402 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8023e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e9:	8b 00                	mov    (%eax),%eax
  8023eb:	8d 50 08             	lea    0x8(%eax),%edx
  8023ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f1:	89 10                	mov    %edx,(%eax)
  8023f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f6:	8b 00                	mov    (%eax),%eax
  8023f8:	83 e8 08             	sub    $0x8,%eax
  8023fb:	8b 50 04             	mov    0x4(%eax),%edx
  8023fe:	8b 00                	mov    (%eax),%eax
  802400:	eb 40                	jmp    802442 <getuint+0x65>
	else if (lflag)
  802402:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802406:	74 1e                	je     802426 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802408:	8b 45 08             	mov    0x8(%ebp),%eax
  80240b:	8b 00                	mov    (%eax),%eax
  80240d:	8d 50 04             	lea    0x4(%eax),%edx
  802410:	8b 45 08             	mov    0x8(%ebp),%eax
  802413:	89 10                	mov    %edx,(%eax)
  802415:	8b 45 08             	mov    0x8(%ebp),%eax
  802418:	8b 00                	mov    (%eax),%eax
  80241a:	83 e8 04             	sub    $0x4,%eax
  80241d:	8b 00                	mov    (%eax),%eax
  80241f:	ba 00 00 00 00       	mov    $0x0,%edx
  802424:	eb 1c                	jmp    802442 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802426:	8b 45 08             	mov    0x8(%ebp),%eax
  802429:	8b 00                	mov    (%eax),%eax
  80242b:	8d 50 04             	lea    0x4(%eax),%edx
  80242e:	8b 45 08             	mov    0x8(%ebp),%eax
  802431:	89 10                	mov    %edx,(%eax)
  802433:	8b 45 08             	mov    0x8(%ebp),%eax
  802436:	8b 00                	mov    (%eax),%eax
  802438:	83 e8 04             	sub    $0x4,%eax
  80243b:	8b 00                	mov    (%eax),%eax
  80243d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802442:	5d                   	pop    %ebp
  802443:	c3                   	ret    

00802444 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802444:	55                   	push   %ebp
  802445:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802447:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80244b:	7e 1c                	jle    802469 <getint+0x25>
		return va_arg(*ap, long long);
  80244d:	8b 45 08             	mov    0x8(%ebp),%eax
  802450:	8b 00                	mov    (%eax),%eax
  802452:	8d 50 08             	lea    0x8(%eax),%edx
  802455:	8b 45 08             	mov    0x8(%ebp),%eax
  802458:	89 10                	mov    %edx,(%eax)
  80245a:	8b 45 08             	mov    0x8(%ebp),%eax
  80245d:	8b 00                	mov    (%eax),%eax
  80245f:	83 e8 08             	sub    $0x8,%eax
  802462:	8b 50 04             	mov    0x4(%eax),%edx
  802465:	8b 00                	mov    (%eax),%eax
  802467:	eb 38                	jmp    8024a1 <getint+0x5d>
	else if (lflag)
  802469:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80246d:	74 1a                	je     802489 <getint+0x45>
		return va_arg(*ap, long);
  80246f:	8b 45 08             	mov    0x8(%ebp),%eax
  802472:	8b 00                	mov    (%eax),%eax
  802474:	8d 50 04             	lea    0x4(%eax),%edx
  802477:	8b 45 08             	mov    0x8(%ebp),%eax
  80247a:	89 10                	mov    %edx,(%eax)
  80247c:	8b 45 08             	mov    0x8(%ebp),%eax
  80247f:	8b 00                	mov    (%eax),%eax
  802481:	83 e8 04             	sub    $0x4,%eax
  802484:	8b 00                	mov    (%eax),%eax
  802486:	99                   	cltd   
  802487:	eb 18                	jmp    8024a1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  802489:	8b 45 08             	mov    0x8(%ebp),%eax
  80248c:	8b 00                	mov    (%eax),%eax
  80248e:	8d 50 04             	lea    0x4(%eax),%edx
  802491:	8b 45 08             	mov    0x8(%ebp),%eax
  802494:	89 10                	mov    %edx,(%eax)
  802496:	8b 45 08             	mov    0x8(%ebp),%eax
  802499:	8b 00                	mov    (%eax),%eax
  80249b:	83 e8 04             	sub    $0x4,%eax
  80249e:	8b 00                	mov    (%eax),%eax
  8024a0:	99                   	cltd   
}
  8024a1:	5d                   	pop    %ebp
  8024a2:	c3                   	ret    

008024a3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024a3:	55                   	push   %ebp
  8024a4:	89 e5                	mov    %esp,%ebp
  8024a6:	56                   	push   %esi
  8024a7:	53                   	push   %ebx
  8024a8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024ab:	eb 17                	jmp    8024c4 <vprintfmt+0x21>
			if (ch == '\0')
  8024ad:	85 db                	test   %ebx,%ebx
  8024af:	0f 84 c1 03 00 00    	je     802876 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024b5:	83 ec 08             	sub    $0x8,%esp
  8024b8:	ff 75 0c             	pushl  0xc(%ebp)
  8024bb:	53                   	push   %ebx
  8024bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bf:	ff d0                	call   *%eax
  8024c1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8024c7:	8d 50 01             	lea    0x1(%eax),%edx
  8024ca:	89 55 10             	mov    %edx,0x10(%ebp)
  8024cd:	8a 00                	mov    (%eax),%al
  8024cf:	0f b6 d8             	movzbl %al,%ebx
  8024d2:	83 fb 25             	cmp    $0x25,%ebx
  8024d5:	75 d6                	jne    8024ad <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024d7:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024db:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024e2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8024e9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8024f0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8024f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8024fa:	8d 50 01             	lea    0x1(%eax),%edx
  8024fd:	89 55 10             	mov    %edx,0x10(%ebp)
  802500:	8a 00                	mov    (%eax),%al
  802502:	0f b6 d8             	movzbl %al,%ebx
  802505:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802508:	83 f8 5b             	cmp    $0x5b,%eax
  80250b:	0f 87 3d 03 00 00    	ja     80284e <vprintfmt+0x3ab>
  802511:	8b 04 85 d8 5c 80 00 	mov    0x805cd8(,%eax,4),%eax
  802518:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80251a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80251e:	eb d7                	jmp    8024f7 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802520:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802524:	eb d1                	jmp    8024f7 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802526:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80252d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802530:	89 d0                	mov    %edx,%eax
  802532:	c1 e0 02             	shl    $0x2,%eax
  802535:	01 d0                	add    %edx,%eax
  802537:	01 c0                	add    %eax,%eax
  802539:	01 d8                	add    %ebx,%eax
  80253b:	83 e8 30             	sub    $0x30,%eax
  80253e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802541:	8b 45 10             	mov    0x10(%ebp),%eax
  802544:	8a 00                	mov    (%eax),%al
  802546:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802549:	83 fb 2f             	cmp    $0x2f,%ebx
  80254c:	7e 3e                	jle    80258c <vprintfmt+0xe9>
  80254e:	83 fb 39             	cmp    $0x39,%ebx
  802551:	7f 39                	jg     80258c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802553:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802556:	eb d5                	jmp    80252d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802558:	8b 45 14             	mov    0x14(%ebp),%eax
  80255b:	83 c0 04             	add    $0x4,%eax
  80255e:	89 45 14             	mov    %eax,0x14(%ebp)
  802561:	8b 45 14             	mov    0x14(%ebp),%eax
  802564:	83 e8 04             	sub    $0x4,%eax
  802567:	8b 00                	mov    (%eax),%eax
  802569:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80256c:	eb 1f                	jmp    80258d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80256e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802572:	79 83                	jns    8024f7 <vprintfmt+0x54>
				width = 0;
  802574:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80257b:	e9 77 ff ff ff       	jmp    8024f7 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802580:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802587:	e9 6b ff ff ff       	jmp    8024f7 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80258c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80258d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802591:	0f 89 60 ff ff ff    	jns    8024f7 <vprintfmt+0x54>
				width = precision, precision = -1;
  802597:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80259a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80259d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025a4:	e9 4e ff ff ff       	jmp    8024f7 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025a9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025ac:	e9 46 ff ff ff       	jmp    8024f7 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8025b4:	83 c0 04             	add    $0x4,%eax
  8025b7:	89 45 14             	mov    %eax,0x14(%ebp)
  8025ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8025bd:	83 e8 04             	sub    $0x4,%eax
  8025c0:	8b 00                	mov    (%eax),%eax
  8025c2:	83 ec 08             	sub    $0x8,%esp
  8025c5:	ff 75 0c             	pushl  0xc(%ebp)
  8025c8:	50                   	push   %eax
  8025c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cc:	ff d0                	call   *%eax
  8025ce:	83 c4 10             	add    $0x10,%esp
			break;
  8025d1:	e9 9b 02 00 00       	jmp    802871 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d9:	83 c0 04             	add    $0x4,%eax
  8025dc:	89 45 14             	mov    %eax,0x14(%ebp)
  8025df:	8b 45 14             	mov    0x14(%ebp),%eax
  8025e2:	83 e8 04             	sub    $0x4,%eax
  8025e5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8025e7:	85 db                	test   %ebx,%ebx
  8025e9:	79 02                	jns    8025ed <vprintfmt+0x14a>
				err = -err;
  8025eb:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8025ed:	83 fb 64             	cmp    $0x64,%ebx
  8025f0:	7f 0b                	jg     8025fd <vprintfmt+0x15a>
  8025f2:	8b 34 9d 20 5b 80 00 	mov    0x805b20(,%ebx,4),%esi
  8025f9:	85 f6                	test   %esi,%esi
  8025fb:	75 19                	jne    802616 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8025fd:	53                   	push   %ebx
  8025fe:	68 c5 5c 80 00       	push   $0x805cc5
  802603:	ff 75 0c             	pushl  0xc(%ebp)
  802606:	ff 75 08             	pushl  0x8(%ebp)
  802609:	e8 70 02 00 00       	call   80287e <printfmt>
  80260e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802611:	e9 5b 02 00 00       	jmp    802871 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802616:	56                   	push   %esi
  802617:	68 ce 5c 80 00       	push   $0x805cce
  80261c:	ff 75 0c             	pushl  0xc(%ebp)
  80261f:	ff 75 08             	pushl  0x8(%ebp)
  802622:	e8 57 02 00 00       	call   80287e <printfmt>
  802627:	83 c4 10             	add    $0x10,%esp
			break;
  80262a:	e9 42 02 00 00       	jmp    802871 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80262f:	8b 45 14             	mov    0x14(%ebp),%eax
  802632:	83 c0 04             	add    $0x4,%eax
  802635:	89 45 14             	mov    %eax,0x14(%ebp)
  802638:	8b 45 14             	mov    0x14(%ebp),%eax
  80263b:	83 e8 04             	sub    $0x4,%eax
  80263e:	8b 30                	mov    (%eax),%esi
  802640:	85 f6                	test   %esi,%esi
  802642:	75 05                	jne    802649 <vprintfmt+0x1a6>
				p = "(null)";
  802644:	be d1 5c 80 00       	mov    $0x805cd1,%esi
			if (width > 0 && padc != '-')
  802649:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80264d:	7e 6d                	jle    8026bc <vprintfmt+0x219>
  80264f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802653:	74 67                	je     8026bc <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802655:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802658:	83 ec 08             	sub    $0x8,%esp
  80265b:	50                   	push   %eax
  80265c:	56                   	push   %esi
  80265d:	e8 1e 03 00 00       	call   802980 <strnlen>
  802662:	83 c4 10             	add    $0x10,%esp
  802665:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802668:	eb 16                	jmp    802680 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80266a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80266e:	83 ec 08             	sub    $0x8,%esp
  802671:	ff 75 0c             	pushl  0xc(%ebp)
  802674:	50                   	push   %eax
  802675:	8b 45 08             	mov    0x8(%ebp),%eax
  802678:	ff d0                	call   *%eax
  80267a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80267d:	ff 4d e4             	decl   -0x1c(%ebp)
  802680:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802684:	7f e4                	jg     80266a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802686:	eb 34                	jmp    8026bc <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802688:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80268c:	74 1c                	je     8026aa <vprintfmt+0x207>
  80268e:	83 fb 1f             	cmp    $0x1f,%ebx
  802691:	7e 05                	jle    802698 <vprintfmt+0x1f5>
  802693:	83 fb 7e             	cmp    $0x7e,%ebx
  802696:	7e 12                	jle    8026aa <vprintfmt+0x207>
					putch('?', putdat);
  802698:	83 ec 08             	sub    $0x8,%esp
  80269b:	ff 75 0c             	pushl  0xc(%ebp)
  80269e:	6a 3f                	push   $0x3f
  8026a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a3:	ff d0                	call   *%eax
  8026a5:	83 c4 10             	add    $0x10,%esp
  8026a8:	eb 0f                	jmp    8026b9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026aa:	83 ec 08             	sub    $0x8,%esp
  8026ad:	ff 75 0c             	pushl  0xc(%ebp)
  8026b0:	53                   	push   %ebx
  8026b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b4:	ff d0                	call   *%eax
  8026b6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026b9:	ff 4d e4             	decl   -0x1c(%ebp)
  8026bc:	89 f0                	mov    %esi,%eax
  8026be:	8d 70 01             	lea    0x1(%eax),%esi
  8026c1:	8a 00                	mov    (%eax),%al
  8026c3:	0f be d8             	movsbl %al,%ebx
  8026c6:	85 db                	test   %ebx,%ebx
  8026c8:	74 24                	je     8026ee <vprintfmt+0x24b>
  8026ca:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026ce:	78 b8                	js     802688 <vprintfmt+0x1e5>
  8026d0:	ff 4d e0             	decl   -0x20(%ebp)
  8026d3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026d7:	79 af                	jns    802688 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026d9:	eb 13                	jmp    8026ee <vprintfmt+0x24b>
				putch(' ', putdat);
  8026db:	83 ec 08             	sub    $0x8,%esp
  8026de:	ff 75 0c             	pushl  0xc(%ebp)
  8026e1:	6a 20                	push   $0x20
  8026e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e6:	ff d0                	call   *%eax
  8026e8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026eb:	ff 4d e4             	decl   -0x1c(%ebp)
  8026ee:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026f2:	7f e7                	jg     8026db <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8026f4:	e9 78 01 00 00       	jmp    802871 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8026f9:	83 ec 08             	sub    $0x8,%esp
  8026fc:	ff 75 e8             	pushl  -0x18(%ebp)
  8026ff:	8d 45 14             	lea    0x14(%ebp),%eax
  802702:	50                   	push   %eax
  802703:	e8 3c fd ff ff       	call   802444 <getint>
  802708:	83 c4 10             	add    $0x10,%esp
  80270b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80270e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802711:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802714:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802717:	85 d2                	test   %edx,%edx
  802719:	79 23                	jns    80273e <vprintfmt+0x29b>
				putch('-', putdat);
  80271b:	83 ec 08             	sub    $0x8,%esp
  80271e:	ff 75 0c             	pushl  0xc(%ebp)
  802721:	6a 2d                	push   $0x2d
  802723:	8b 45 08             	mov    0x8(%ebp),%eax
  802726:	ff d0                	call   *%eax
  802728:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80272b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80272e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802731:	f7 d8                	neg    %eax
  802733:	83 d2 00             	adc    $0x0,%edx
  802736:	f7 da                	neg    %edx
  802738:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80273b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80273e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802745:	e9 bc 00 00 00       	jmp    802806 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80274a:	83 ec 08             	sub    $0x8,%esp
  80274d:	ff 75 e8             	pushl  -0x18(%ebp)
  802750:	8d 45 14             	lea    0x14(%ebp),%eax
  802753:	50                   	push   %eax
  802754:	e8 84 fc ff ff       	call   8023dd <getuint>
  802759:	83 c4 10             	add    $0x10,%esp
  80275c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80275f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802762:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802769:	e9 98 00 00 00       	jmp    802806 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80276e:	83 ec 08             	sub    $0x8,%esp
  802771:	ff 75 0c             	pushl  0xc(%ebp)
  802774:	6a 58                	push   $0x58
  802776:	8b 45 08             	mov    0x8(%ebp),%eax
  802779:	ff d0                	call   *%eax
  80277b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80277e:	83 ec 08             	sub    $0x8,%esp
  802781:	ff 75 0c             	pushl  0xc(%ebp)
  802784:	6a 58                	push   $0x58
  802786:	8b 45 08             	mov    0x8(%ebp),%eax
  802789:	ff d0                	call   *%eax
  80278b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80278e:	83 ec 08             	sub    $0x8,%esp
  802791:	ff 75 0c             	pushl  0xc(%ebp)
  802794:	6a 58                	push   $0x58
  802796:	8b 45 08             	mov    0x8(%ebp),%eax
  802799:	ff d0                	call   *%eax
  80279b:	83 c4 10             	add    $0x10,%esp
			break;
  80279e:	e9 ce 00 00 00       	jmp    802871 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027a3:	83 ec 08             	sub    $0x8,%esp
  8027a6:	ff 75 0c             	pushl  0xc(%ebp)
  8027a9:	6a 30                	push   $0x30
  8027ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ae:	ff d0                	call   *%eax
  8027b0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027b3:	83 ec 08             	sub    $0x8,%esp
  8027b6:	ff 75 0c             	pushl  0xc(%ebp)
  8027b9:	6a 78                	push   $0x78
  8027bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027be:	ff d0                	call   *%eax
  8027c0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8027c6:	83 c0 04             	add    $0x4,%eax
  8027c9:	89 45 14             	mov    %eax,0x14(%ebp)
  8027cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8027cf:	83 e8 04             	sub    $0x4,%eax
  8027d2:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027d7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027de:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8027e5:	eb 1f                	jmp    802806 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8027e7:	83 ec 08             	sub    $0x8,%esp
  8027ea:	ff 75 e8             	pushl  -0x18(%ebp)
  8027ed:	8d 45 14             	lea    0x14(%ebp),%eax
  8027f0:	50                   	push   %eax
  8027f1:	e8 e7 fb ff ff       	call   8023dd <getuint>
  8027f6:	83 c4 10             	add    $0x10,%esp
  8027f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027fc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8027ff:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802806:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80280a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80280d:	83 ec 04             	sub    $0x4,%esp
  802810:	52                   	push   %edx
  802811:	ff 75 e4             	pushl  -0x1c(%ebp)
  802814:	50                   	push   %eax
  802815:	ff 75 f4             	pushl  -0xc(%ebp)
  802818:	ff 75 f0             	pushl  -0x10(%ebp)
  80281b:	ff 75 0c             	pushl  0xc(%ebp)
  80281e:	ff 75 08             	pushl  0x8(%ebp)
  802821:	e8 00 fb ff ff       	call   802326 <printnum>
  802826:	83 c4 20             	add    $0x20,%esp
			break;
  802829:	eb 46                	jmp    802871 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80282b:	83 ec 08             	sub    $0x8,%esp
  80282e:	ff 75 0c             	pushl  0xc(%ebp)
  802831:	53                   	push   %ebx
  802832:	8b 45 08             	mov    0x8(%ebp),%eax
  802835:	ff d0                	call   *%eax
  802837:	83 c4 10             	add    $0x10,%esp
			break;
  80283a:	eb 35                	jmp    802871 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80283c:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802843:	eb 2c                	jmp    802871 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802845:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80284c:	eb 23                	jmp    802871 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80284e:	83 ec 08             	sub    $0x8,%esp
  802851:	ff 75 0c             	pushl  0xc(%ebp)
  802854:	6a 25                	push   $0x25
  802856:	8b 45 08             	mov    0x8(%ebp),%eax
  802859:	ff d0                	call   *%eax
  80285b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80285e:	ff 4d 10             	decl   0x10(%ebp)
  802861:	eb 03                	jmp    802866 <vprintfmt+0x3c3>
  802863:	ff 4d 10             	decl   0x10(%ebp)
  802866:	8b 45 10             	mov    0x10(%ebp),%eax
  802869:	48                   	dec    %eax
  80286a:	8a 00                	mov    (%eax),%al
  80286c:	3c 25                	cmp    $0x25,%al
  80286e:	75 f3                	jne    802863 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802870:	90                   	nop
		}
	}
  802871:	e9 35 fc ff ff       	jmp    8024ab <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802876:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802877:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80287a:	5b                   	pop    %ebx
  80287b:	5e                   	pop    %esi
  80287c:	5d                   	pop    %ebp
  80287d:	c3                   	ret    

0080287e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80287e:	55                   	push   %ebp
  80287f:	89 e5                	mov    %esp,%ebp
  802881:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802884:	8d 45 10             	lea    0x10(%ebp),%eax
  802887:	83 c0 04             	add    $0x4,%eax
  80288a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80288d:	8b 45 10             	mov    0x10(%ebp),%eax
  802890:	ff 75 f4             	pushl  -0xc(%ebp)
  802893:	50                   	push   %eax
  802894:	ff 75 0c             	pushl  0xc(%ebp)
  802897:	ff 75 08             	pushl  0x8(%ebp)
  80289a:	e8 04 fc ff ff       	call   8024a3 <vprintfmt>
  80289f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028a2:	90                   	nop
  8028a3:	c9                   	leave  
  8028a4:	c3                   	ret    

008028a5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028a5:	55                   	push   %ebp
  8028a6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ab:	8b 40 08             	mov    0x8(%eax),%eax
  8028ae:	8d 50 01             	lea    0x1(%eax),%edx
  8028b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ba:	8b 10                	mov    (%eax),%edx
  8028bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028bf:	8b 40 04             	mov    0x4(%eax),%eax
  8028c2:	39 c2                	cmp    %eax,%edx
  8028c4:	73 12                	jae    8028d8 <sprintputch+0x33>
		*b->buf++ = ch;
  8028c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c9:	8b 00                	mov    (%eax),%eax
  8028cb:	8d 48 01             	lea    0x1(%eax),%ecx
  8028ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d1:	89 0a                	mov    %ecx,(%edx)
  8028d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8028d6:	88 10                	mov    %dl,(%eax)
}
  8028d8:	90                   	nop
  8028d9:	5d                   	pop    %ebp
  8028da:	c3                   	ret    

008028db <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028db:	55                   	push   %ebp
  8028dc:	89 e5                	mov    %esp,%ebp
  8028de:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8028e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f0:	01 d0                	add    %edx,%eax
  8028f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028f5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8028fc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802900:	74 06                	je     802908 <vsnprintf+0x2d>
  802902:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802906:	7f 07                	jg     80290f <vsnprintf+0x34>
		return -E_INVAL;
  802908:	b8 03 00 00 00       	mov    $0x3,%eax
  80290d:	eb 20                	jmp    80292f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80290f:	ff 75 14             	pushl  0x14(%ebp)
  802912:	ff 75 10             	pushl  0x10(%ebp)
  802915:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802918:	50                   	push   %eax
  802919:	68 a5 28 80 00       	push   $0x8028a5
  80291e:	e8 80 fb ff ff       	call   8024a3 <vprintfmt>
  802923:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802926:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802929:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80292c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80292f:	c9                   	leave  
  802930:	c3                   	ret    

00802931 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802931:	55                   	push   %ebp
  802932:	89 e5                	mov    %esp,%ebp
  802934:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802937:	8d 45 10             	lea    0x10(%ebp),%eax
  80293a:	83 c0 04             	add    $0x4,%eax
  80293d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802940:	8b 45 10             	mov    0x10(%ebp),%eax
  802943:	ff 75 f4             	pushl  -0xc(%ebp)
  802946:	50                   	push   %eax
  802947:	ff 75 0c             	pushl  0xc(%ebp)
  80294a:	ff 75 08             	pushl  0x8(%ebp)
  80294d:	e8 89 ff ff ff       	call   8028db <vsnprintf>
  802952:	83 c4 10             	add    $0x10,%esp
  802955:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802958:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80295b:	c9                   	leave  
  80295c:	c3                   	ret    

0080295d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80295d:	55                   	push   %ebp
  80295e:	89 e5                	mov    %esp,%ebp
  802960:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802963:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80296a:	eb 06                	jmp    802972 <strlen+0x15>
		n++;
  80296c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80296f:	ff 45 08             	incl   0x8(%ebp)
  802972:	8b 45 08             	mov    0x8(%ebp),%eax
  802975:	8a 00                	mov    (%eax),%al
  802977:	84 c0                	test   %al,%al
  802979:	75 f1                	jne    80296c <strlen+0xf>
		n++;
	return n;
  80297b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80297e:	c9                   	leave  
  80297f:	c3                   	ret    

00802980 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802980:	55                   	push   %ebp
  802981:	89 e5                	mov    %esp,%ebp
  802983:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802986:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80298d:	eb 09                	jmp    802998 <strnlen+0x18>
		n++;
  80298f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802992:	ff 45 08             	incl   0x8(%ebp)
  802995:	ff 4d 0c             	decl   0xc(%ebp)
  802998:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80299c:	74 09                	je     8029a7 <strnlen+0x27>
  80299e:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a1:	8a 00                	mov    (%eax),%al
  8029a3:	84 c0                	test   %al,%al
  8029a5:	75 e8                	jne    80298f <strnlen+0xf>
		n++;
	return n;
  8029a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029aa:	c9                   	leave  
  8029ab:	c3                   	ret    

008029ac <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029ac:	55                   	push   %ebp
  8029ad:	89 e5                	mov    %esp,%ebp
  8029af:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029b8:	90                   	nop
  8029b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bc:	8d 50 01             	lea    0x1(%eax),%edx
  8029bf:	89 55 08             	mov    %edx,0x8(%ebp)
  8029c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029c5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029c8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029cb:	8a 12                	mov    (%edx),%dl
  8029cd:	88 10                	mov    %dl,(%eax)
  8029cf:	8a 00                	mov    (%eax),%al
  8029d1:	84 c0                	test   %al,%al
  8029d3:	75 e4                	jne    8029b9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029d8:	c9                   	leave  
  8029d9:	c3                   	ret    

008029da <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029da:	55                   	push   %ebp
  8029db:	89 e5                	mov    %esp,%ebp
  8029dd:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8029e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029ed:	eb 1f                	jmp    802a0e <strncpy+0x34>
		*dst++ = *src;
  8029ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f2:	8d 50 01             	lea    0x1(%eax),%edx
  8029f5:	89 55 08             	mov    %edx,0x8(%ebp)
  8029f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029fb:	8a 12                	mov    (%edx),%dl
  8029fd:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8029ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a02:	8a 00                	mov    (%eax),%al
  802a04:	84 c0                	test   %al,%al
  802a06:	74 03                	je     802a0b <strncpy+0x31>
			src++;
  802a08:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a0b:	ff 45 fc             	incl   -0x4(%ebp)
  802a0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a11:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a14:	72 d9                	jb     8029ef <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a16:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a19:	c9                   	leave  
  802a1a:	c3                   	ret    

00802a1b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a1b:	55                   	push   %ebp
  802a1c:	89 e5                	mov    %esp,%ebp
  802a1e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a21:	8b 45 08             	mov    0x8(%ebp),%eax
  802a24:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a27:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a2b:	74 30                	je     802a5d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a2d:	eb 16                	jmp    802a45 <strlcpy+0x2a>
			*dst++ = *src++;
  802a2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a32:	8d 50 01             	lea    0x1(%eax),%edx
  802a35:	89 55 08             	mov    %edx,0x8(%ebp)
  802a38:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a3b:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a3e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a41:	8a 12                	mov    (%edx),%dl
  802a43:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a45:	ff 4d 10             	decl   0x10(%ebp)
  802a48:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a4c:	74 09                	je     802a57 <strlcpy+0x3c>
  802a4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a51:	8a 00                	mov    (%eax),%al
  802a53:	84 c0                	test   %al,%al
  802a55:	75 d8                	jne    802a2f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a57:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a5d:	8b 55 08             	mov    0x8(%ebp),%edx
  802a60:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a63:	29 c2                	sub    %eax,%edx
  802a65:	89 d0                	mov    %edx,%eax
}
  802a67:	c9                   	leave  
  802a68:	c3                   	ret    

00802a69 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a69:	55                   	push   %ebp
  802a6a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a6c:	eb 06                	jmp    802a74 <strcmp+0xb>
		p++, q++;
  802a6e:	ff 45 08             	incl   0x8(%ebp)
  802a71:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a74:	8b 45 08             	mov    0x8(%ebp),%eax
  802a77:	8a 00                	mov    (%eax),%al
  802a79:	84 c0                	test   %al,%al
  802a7b:	74 0e                	je     802a8b <strcmp+0x22>
  802a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a80:	8a 10                	mov    (%eax),%dl
  802a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a85:	8a 00                	mov    (%eax),%al
  802a87:	38 c2                	cmp    %al,%dl
  802a89:	74 e3                	je     802a6e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8e:	8a 00                	mov    (%eax),%al
  802a90:	0f b6 d0             	movzbl %al,%edx
  802a93:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a96:	8a 00                	mov    (%eax),%al
  802a98:	0f b6 c0             	movzbl %al,%eax
  802a9b:	29 c2                	sub    %eax,%edx
  802a9d:	89 d0                	mov    %edx,%eax
}
  802a9f:	5d                   	pop    %ebp
  802aa0:	c3                   	ret    

00802aa1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802aa1:	55                   	push   %ebp
  802aa2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802aa4:	eb 09                	jmp    802aaf <strncmp+0xe>
		n--, p++, q++;
  802aa6:	ff 4d 10             	decl   0x10(%ebp)
  802aa9:	ff 45 08             	incl   0x8(%ebp)
  802aac:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802aaf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ab3:	74 17                	je     802acc <strncmp+0x2b>
  802ab5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab8:	8a 00                	mov    (%eax),%al
  802aba:	84 c0                	test   %al,%al
  802abc:	74 0e                	je     802acc <strncmp+0x2b>
  802abe:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac1:	8a 10                	mov    (%eax),%dl
  802ac3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac6:	8a 00                	mov    (%eax),%al
  802ac8:	38 c2                	cmp    %al,%dl
  802aca:	74 da                	je     802aa6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802acc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ad0:	75 07                	jne    802ad9 <strncmp+0x38>
		return 0;
  802ad2:	b8 00 00 00 00       	mov    $0x0,%eax
  802ad7:	eb 14                	jmp    802aed <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  802adc:	8a 00                	mov    (%eax),%al
  802ade:	0f b6 d0             	movzbl %al,%edx
  802ae1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae4:	8a 00                	mov    (%eax),%al
  802ae6:	0f b6 c0             	movzbl %al,%eax
  802ae9:	29 c2                	sub    %eax,%edx
  802aeb:	89 d0                	mov    %edx,%eax
}
  802aed:	5d                   	pop    %ebp
  802aee:	c3                   	ret    

00802aef <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802aef:	55                   	push   %ebp
  802af0:	89 e5                	mov    %esp,%ebp
  802af2:	83 ec 04             	sub    $0x4,%esp
  802af5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802afb:	eb 12                	jmp    802b0f <strchr+0x20>
		if (*s == c)
  802afd:	8b 45 08             	mov    0x8(%ebp),%eax
  802b00:	8a 00                	mov    (%eax),%al
  802b02:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b05:	75 05                	jne    802b0c <strchr+0x1d>
			return (char *) s;
  802b07:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0a:	eb 11                	jmp    802b1d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b0c:	ff 45 08             	incl   0x8(%ebp)
  802b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b12:	8a 00                	mov    (%eax),%al
  802b14:	84 c0                	test   %al,%al
  802b16:	75 e5                	jne    802afd <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b18:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b1d:	c9                   	leave  
  802b1e:	c3                   	ret    

00802b1f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b1f:	55                   	push   %ebp
  802b20:	89 e5                	mov    %esp,%ebp
  802b22:	83 ec 04             	sub    $0x4,%esp
  802b25:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b28:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b2b:	eb 0d                	jmp    802b3a <strfind+0x1b>
		if (*s == c)
  802b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b30:	8a 00                	mov    (%eax),%al
  802b32:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b35:	74 0e                	je     802b45 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b37:	ff 45 08             	incl   0x8(%ebp)
  802b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3d:	8a 00                	mov    (%eax),%al
  802b3f:	84 c0                	test   %al,%al
  802b41:	75 ea                	jne    802b2d <strfind+0xe>
  802b43:	eb 01                	jmp    802b46 <strfind+0x27>
		if (*s == c)
			break;
  802b45:	90                   	nop
	return (char *) s;
  802b46:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b49:	c9                   	leave  
  802b4a:	c3                   	ret    

00802b4b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b4b:	55                   	push   %ebp
  802b4c:	89 e5                	mov    %esp,%ebp
  802b4e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b51:	8b 45 08             	mov    0x8(%ebp),%eax
  802b54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b57:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b5b:	76 63                	jbe    802bc0 <memset+0x75>
		uint64 data_block = c;
  802b5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b60:	99                   	cltd   
  802b61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b64:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b6d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b71:	c1 e0 08             	shl    $0x8,%eax
  802b74:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b77:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b80:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802b84:	c1 e0 10             	shl    $0x10,%eax
  802b87:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b8a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802b8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b90:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b93:	89 c2                	mov    %eax,%edx
  802b95:	b8 00 00 00 00       	mov    $0x0,%eax
  802b9a:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b9d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802ba0:	eb 18                	jmp    802bba <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802ba2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ba5:	8d 41 08             	lea    0x8(%ecx),%eax
  802ba8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bb1:	89 01                	mov    %eax,(%ecx)
  802bb3:	89 51 04             	mov    %edx,0x4(%ecx)
  802bb6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bba:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bbe:	77 e2                	ja     802ba2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bc0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bc4:	74 23                	je     802be9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802bc6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bc9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bcc:	eb 0e                	jmp    802bdc <memset+0x91>
			*p8++ = (uint8)c;
  802bce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bd1:	8d 50 01             	lea    0x1(%eax),%edx
  802bd4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bd7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bda:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bdc:	8b 45 10             	mov    0x10(%ebp),%eax
  802bdf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802be2:	89 55 10             	mov    %edx,0x10(%ebp)
  802be5:	85 c0                	test   %eax,%eax
  802be7:	75 e5                	jne    802bce <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802be9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bec:	c9                   	leave  
  802bed:	c3                   	ret    

00802bee <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802bee:	55                   	push   %ebp
  802bef:	89 e5                	mov    %esp,%ebp
  802bf1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bf7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  802bfd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c00:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c04:	76 24                	jbe    802c2a <memcpy+0x3c>
		while(n >= 8){
  802c06:	eb 1c                	jmp    802c24 <memcpy+0x36>
			*d64 = *s64;
  802c08:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c0b:	8b 50 04             	mov    0x4(%eax),%edx
  802c0e:	8b 00                	mov    (%eax),%eax
  802c10:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c13:	89 01                	mov    %eax,(%ecx)
  802c15:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c18:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c1c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c20:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c24:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c28:	77 de                	ja     802c08 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c2e:	74 31                	je     802c61 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c30:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c33:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c39:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c3c:	eb 16                	jmp    802c54 <memcpy+0x66>
			*d8++ = *s8++;
  802c3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c41:	8d 50 01             	lea    0x1(%eax),%edx
  802c44:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c47:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c4a:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c4d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c50:	8a 12                	mov    (%edx),%dl
  802c52:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c54:	8b 45 10             	mov    0x10(%ebp),%eax
  802c57:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c5a:	89 55 10             	mov    %edx,0x10(%ebp)
  802c5d:	85 c0                	test   %eax,%eax
  802c5f:	75 dd                	jne    802c3e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c61:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c64:	c9                   	leave  
  802c65:	c3                   	ret    

00802c66 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c66:	55                   	push   %ebp
  802c67:	89 e5                	mov    %esp,%ebp
  802c69:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c72:	8b 45 08             	mov    0x8(%ebp),%eax
  802c75:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c7b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c7e:	73 50                	jae    802cd0 <memmove+0x6a>
  802c80:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c83:	8b 45 10             	mov    0x10(%ebp),%eax
  802c86:	01 d0                	add    %edx,%eax
  802c88:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c8b:	76 43                	jbe    802cd0 <memmove+0x6a>
		s += n;
  802c8d:	8b 45 10             	mov    0x10(%ebp),%eax
  802c90:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802c93:	8b 45 10             	mov    0x10(%ebp),%eax
  802c96:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802c99:	eb 10                	jmp    802cab <memmove+0x45>
			*--d = *--s;
  802c9b:	ff 4d f8             	decl   -0x8(%ebp)
  802c9e:	ff 4d fc             	decl   -0x4(%ebp)
  802ca1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ca4:	8a 10                	mov    (%eax),%dl
  802ca6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ca9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cab:	8b 45 10             	mov    0x10(%ebp),%eax
  802cae:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cb1:	89 55 10             	mov    %edx,0x10(%ebp)
  802cb4:	85 c0                	test   %eax,%eax
  802cb6:	75 e3                	jne    802c9b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802cb8:	eb 23                	jmp    802cdd <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cbd:	8d 50 01             	lea    0x1(%eax),%edx
  802cc0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cc3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cc6:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cc9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802ccc:	8a 12                	mov    (%edx),%dl
  802cce:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802cd0:	8b 45 10             	mov    0x10(%ebp),%eax
  802cd3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cd6:	89 55 10             	mov    %edx,0x10(%ebp)
  802cd9:	85 c0                	test   %eax,%eax
  802cdb:	75 dd                	jne    802cba <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cdd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ce0:	c9                   	leave  
  802ce1:	c3                   	ret    

00802ce2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802ce2:	55                   	push   %ebp
  802ce3:	89 e5                	mov    %esp,%ebp
  802ce5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ceb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802cee:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802cf4:	eb 2a                	jmp    802d20 <memcmp+0x3e>
		if (*s1 != *s2)
  802cf6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cf9:	8a 10                	mov    (%eax),%dl
  802cfb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cfe:	8a 00                	mov    (%eax),%al
  802d00:	38 c2                	cmp    %al,%dl
  802d02:	74 16                	je     802d1a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d04:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d07:	8a 00                	mov    (%eax),%al
  802d09:	0f b6 d0             	movzbl %al,%edx
  802d0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d0f:	8a 00                	mov    (%eax),%al
  802d11:	0f b6 c0             	movzbl %al,%eax
  802d14:	29 c2                	sub    %eax,%edx
  802d16:	89 d0                	mov    %edx,%eax
  802d18:	eb 18                	jmp    802d32 <memcmp+0x50>
		s1++, s2++;
  802d1a:	ff 45 fc             	incl   -0x4(%ebp)
  802d1d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d20:	8b 45 10             	mov    0x10(%ebp),%eax
  802d23:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d26:	89 55 10             	mov    %edx,0x10(%ebp)
  802d29:	85 c0                	test   %eax,%eax
  802d2b:	75 c9                	jne    802cf6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d2d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d32:	c9                   	leave  
  802d33:	c3                   	ret    

00802d34 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d34:	55                   	push   %ebp
  802d35:	89 e5                	mov    %esp,%ebp
  802d37:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d3a:	8b 55 08             	mov    0x8(%ebp),%edx
  802d3d:	8b 45 10             	mov    0x10(%ebp),%eax
  802d40:	01 d0                	add    %edx,%eax
  802d42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d45:	eb 15                	jmp    802d5c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d47:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4a:	8a 00                	mov    (%eax),%al
  802d4c:	0f b6 d0             	movzbl %al,%edx
  802d4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d52:	0f b6 c0             	movzbl %al,%eax
  802d55:	39 c2                	cmp    %eax,%edx
  802d57:	74 0d                	je     802d66 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d59:	ff 45 08             	incl   0x8(%ebp)
  802d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d62:	72 e3                	jb     802d47 <memfind+0x13>
  802d64:	eb 01                	jmp    802d67 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d66:	90                   	nop
	return (void *) s;
  802d67:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d6a:	c9                   	leave  
  802d6b:	c3                   	ret    

00802d6c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d6c:	55                   	push   %ebp
  802d6d:	89 e5                	mov    %esp,%ebp
  802d6f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d79:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d80:	eb 03                	jmp    802d85 <strtol+0x19>
		s++;
  802d82:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d85:	8b 45 08             	mov    0x8(%ebp),%eax
  802d88:	8a 00                	mov    (%eax),%al
  802d8a:	3c 20                	cmp    $0x20,%al
  802d8c:	74 f4                	je     802d82 <strtol+0x16>
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	8a 00                	mov    (%eax),%al
  802d93:	3c 09                	cmp    $0x9,%al
  802d95:	74 eb                	je     802d82 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802d97:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9a:	8a 00                	mov    (%eax),%al
  802d9c:	3c 2b                	cmp    $0x2b,%al
  802d9e:	75 05                	jne    802da5 <strtol+0x39>
		s++;
  802da0:	ff 45 08             	incl   0x8(%ebp)
  802da3:	eb 13                	jmp    802db8 <strtol+0x4c>
	else if (*s == '-')
  802da5:	8b 45 08             	mov    0x8(%ebp),%eax
  802da8:	8a 00                	mov    (%eax),%al
  802daa:	3c 2d                	cmp    $0x2d,%al
  802dac:	75 0a                	jne    802db8 <strtol+0x4c>
		s++, neg = 1;
  802dae:	ff 45 08             	incl   0x8(%ebp)
  802db1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802db8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dbc:	74 06                	je     802dc4 <strtol+0x58>
  802dbe:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802dc2:	75 20                	jne    802de4 <strtol+0x78>
  802dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc7:	8a 00                	mov    (%eax),%al
  802dc9:	3c 30                	cmp    $0x30,%al
  802dcb:	75 17                	jne    802de4 <strtol+0x78>
  802dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd0:	40                   	inc    %eax
  802dd1:	8a 00                	mov    (%eax),%al
  802dd3:	3c 78                	cmp    $0x78,%al
  802dd5:	75 0d                	jne    802de4 <strtol+0x78>
		s += 2, base = 16;
  802dd7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802ddb:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802de2:	eb 28                	jmp    802e0c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802de4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802de8:	75 15                	jne    802dff <strtol+0x93>
  802dea:	8b 45 08             	mov    0x8(%ebp),%eax
  802ded:	8a 00                	mov    (%eax),%al
  802def:	3c 30                	cmp    $0x30,%al
  802df1:	75 0c                	jne    802dff <strtol+0x93>
		s++, base = 8;
  802df3:	ff 45 08             	incl   0x8(%ebp)
  802df6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802dfd:	eb 0d                	jmp    802e0c <strtol+0xa0>
	else if (base == 0)
  802dff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e03:	75 07                	jne    802e0c <strtol+0xa0>
		base = 10;
  802e05:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0f:	8a 00                	mov    (%eax),%al
  802e11:	3c 2f                	cmp    $0x2f,%al
  802e13:	7e 19                	jle    802e2e <strtol+0xc2>
  802e15:	8b 45 08             	mov    0x8(%ebp),%eax
  802e18:	8a 00                	mov    (%eax),%al
  802e1a:	3c 39                	cmp    $0x39,%al
  802e1c:	7f 10                	jg     802e2e <strtol+0xc2>
			dig = *s - '0';
  802e1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e21:	8a 00                	mov    (%eax),%al
  802e23:	0f be c0             	movsbl %al,%eax
  802e26:	83 e8 30             	sub    $0x30,%eax
  802e29:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e2c:	eb 42                	jmp    802e70 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e31:	8a 00                	mov    (%eax),%al
  802e33:	3c 60                	cmp    $0x60,%al
  802e35:	7e 19                	jle    802e50 <strtol+0xe4>
  802e37:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3a:	8a 00                	mov    (%eax),%al
  802e3c:	3c 7a                	cmp    $0x7a,%al
  802e3e:	7f 10                	jg     802e50 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e40:	8b 45 08             	mov    0x8(%ebp),%eax
  802e43:	8a 00                	mov    (%eax),%al
  802e45:	0f be c0             	movsbl %al,%eax
  802e48:	83 e8 57             	sub    $0x57,%eax
  802e4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e4e:	eb 20                	jmp    802e70 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e50:	8b 45 08             	mov    0x8(%ebp),%eax
  802e53:	8a 00                	mov    (%eax),%al
  802e55:	3c 40                	cmp    $0x40,%al
  802e57:	7e 39                	jle    802e92 <strtol+0x126>
  802e59:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5c:	8a 00                	mov    (%eax),%al
  802e5e:	3c 5a                	cmp    $0x5a,%al
  802e60:	7f 30                	jg     802e92 <strtol+0x126>
			dig = *s - 'A' + 10;
  802e62:	8b 45 08             	mov    0x8(%ebp),%eax
  802e65:	8a 00                	mov    (%eax),%al
  802e67:	0f be c0             	movsbl %al,%eax
  802e6a:	83 e8 37             	sub    $0x37,%eax
  802e6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e73:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e76:	7d 19                	jge    802e91 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e78:	ff 45 08             	incl   0x8(%ebp)
  802e7b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e7e:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e82:	89 c2                	mov    %eax,%edx
  802e84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e87:	01 d0                	add    %edx,%eax
  802e89:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802e8c:	e9 7b ff ff ff       	jmp    802e0c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802e91:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802e92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e96:	74 08                	je     802ea0 <strtol+0x134>
		*endptr = (char *) s;
  802e98:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9b:	8b 55 08             	mov    0x8(%ebp),%edx
  802e9e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ea0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ea4:	74 07                	je     802ead <strtol+0x141>
  802ea6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ea9:	f7 d8                	neg    %eax
  802eab:	eb 03                	jmp    802eb0 <strtol+0x144>
  802ead:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802eb0:	c9                   	leave  
  802eb1:	c3                   	ret    

00802eb2 <ltostr>:

void
ltostr(long value, char *str)
{
  802eb2:	55                   	push   %ebp
  802eb3:	89 e5                	mov    %esp,%ebp
  802eb5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802eb8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802ebf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ec6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802eca:	79 13                	jns    802edf <ltostr+0x2d>
	{
		neg = 1;
  802ecc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ed3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ed6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ed9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802edc:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802edf:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802ee7:	99                   	cltd   
  802ee8:	f7 f9                	idiv   %ecx
  802eea:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802eed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ef0:	8d 50 01             	lea    0x1(%eax),%edx
  802ef3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802ef6:	89 c2                	mov    %eax,%edx
  802ef8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802efb:	01 d0                	add    %edx,%eax
  802efd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f00:	83 c2 30             	add    $0x30,%edx
  802f03:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f05:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f08:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f0d:	f7 e9                	imul   %ecx
  802f0f:	c1 fa 02             	sar    $0x2,%edx
  802f12:	89 c8                	mov    %ecx,%eax
  802f14:	c1 f8 1f             	sar    $0x1f,%eax
  802f17:	29 c2                	sub    %eax,%edx
  802f19:	89 d0                	mov    %edx,%eax
  802f1b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f1e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f22:	75 bb                	jne    802edf <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f24:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f2b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f2e:	48                   	dec    %eax
  802f2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f32:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f36:	74 3d                	je     802f75 <ltostr+0xc3>
		start = 1 ;
  802f38:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f3f:	eb 34                	jmp    802f75 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f41:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f44:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f47:	01 d0                	add    %edx,%eax
  802f49:	8a 00                	mov    (%eax),%al
  802f4b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f51:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f54:	01 c2                	add    %eax,%edx
  802f56:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f59:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f5c:	01 c8                	add    %ecx,%eax
  802f5e:	8a 00                	mov    (%eax),%al
  802f60:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f62:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f65:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f68:	01 c2                	add    %eax,%edx
  802f6a:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f6d:	88 02                	mov    %al,(%edx)
		start++ ;
  802f6f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f72:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f78:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f7b:	7c c4                	jl     802f41 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f7d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f83:	01 d0                	add    %edx,%eax
  802f85:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802f88:	90                   	nop
  802f89:	c9                   	leave  
  802f8a:	c3                   	ret    

00802f8b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802f8b:	55                   	push   %ebp
  802f8c:	89 e5                	mov    %esp,%ebp
  802f8e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802f91:	ff 75 08             	pushl  0x8(%ebp)
  802f94:	e8 c4 f9 ff ff       	call   80295d <strlen>
  802f99:	83 c4 04             	add    $0x4,%esp
  802f9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802f9f:	ff 75 0c             	pushl  0xc(%ebp)
  802fa2:	e8 b6 f9 ff ff       	call   80295d <strlen>
  802fa7:	83 c4 04             	add    $0x4,%esp
  802faa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fb4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fbb:	eb 17                	jmp    802fd4 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fbd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fc0:	8b 45 10             	mov    0x10(%ebp),%eax
  802fc3:	01 c2                	add    %eax,%edx
  802fc5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fcb:	01 c8                	add    %ecx,%eax
  802fcd:	8a 00                	mov    (%eax),%al
  802fcf:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fd1:	ff 45 fc             	incl   -0x4(%ebp)
  802fd4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fd7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fda:	7c e1                	jl     802fbd <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802fdc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802fe3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802fea:	eb 1f                	jmp    80300b <strcconcat+0x80>
		final[s++] = str2[i] ;
  802fec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fef:	8d 50 01             	lea    0x1(%eax),%edx
  802ff2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802ff5:	89 c2                	mov    %eax,%edx
  802ff7:	8b 45 10             	mov    0x10(%ebp),%eax
  802ffa:	01 c2                	add    %eax,%edx
  802ffc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802fff:	8b 45 0c             	mov    0xc(%ebp),%eax
  803002:	01 c8                	add    %ecx,%eax
  803004:	8a 00                	mov    (%eax),%al
  803006:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803008:	ff 45 f8             	incl   -0x8(%ebp)
  80300b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80300e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803011:	7c d9                	jl     802fec <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803013:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803016:	8b 45 10             	mov    0x10(%ebp),%eax
  803019:	01 d0                	add    %edx,%eax
  80301b:	c6 00 00             	movb   $0x0,(%eax)
}
  80301e:	90                   	nop
  80301f:	c9                   	leave  
  803020:	c3                   	ret    

00803021 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803021:	55                   	push   %ebp
  803022:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803024:	8b 45 14             	mov    0x14(%ebp),%eax
  803027:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80302d:	8b 45 14             	mov    0x14(%ebp),%eax
  803030:	8b 00                	mov    (%eax),%eax
  803032:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803039:	8b 45 10             	mov    0x10(%ebp),%eax
  80303c:	01 d0                	add    %edx,%eax
  80303e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803044:	eb 0c                	jmp    803052 <strsplit+0x31>
			*string++ = 0;
  803046:	8b 45 08             	mov    0x8(%ebp),%eax
  803049:	8d 50 01             	lea    0x1(%eax),%edx
  80304c:	89 55 08             	mov    %edx,0x8(%ebp)
  80304f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803052:	8b 45 08             	mov    0x8(%ebp),%eax
  803055:	8a 00                	mov    (%eax),%al
  803057:	84 c0                	test   %al,%al
  803059:	74 18                	je     803073 <strsplit+0x52>
  80305b:	8b 45 08             	mov    0x8(%ebp),%eax
  80305e:	8a 00                	mov    (%eax),%al
  803060:	0f be c0             	movsbl %al,%eax
  803063:	50                   	push   %eax
  803064:	ff 75 0c             	pushl  0xc(%ebp)
  803067:	e8 83 fa ff ff       	call   802aef <strchr>
  80306c:	83 c4 08             	add    $0x8,%esp
  80306f:	85 c0                	test   %eax,%eax
  803071:	75 d3                	jne    803046 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  803073:	8b 45 08             	mov    0x8(%ebp),%eax
  803076:	8a 00                	mov    (%eax),%al
  803078:	84 c0                	test   %al,%al
  80307a:	74 5a                	je     8030d6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80307c:	8b 45 14             	mov    0x14(%ebp),%eax
  80307f:	8b 00                	mov    (%eax),%eax
  803081:	83 f8 0f             	cmp    $0xf,%eax
  803084:	75 07                	jne    80308d <strsplit+0x6c>
		{
			return 0;
  803086:	b8 00 00 00 00       	mov    $0x0,%eax
  80308b:	eb 66                	jmp    8030f3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80308d:	8b 45 14             	mov    0x14(%ebp),%eax
  803090:	8b 00                	mov    (%eax),%eax
  803092:	8d 48 01             	lea    0x1(%eax),%ecx
  803095:	8b 55 14             	mov    0x14(%ebp),%edx
  803098:	89 0a                	mov    %ecx,(%edx)
  80309a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8030a4:	01 c2                	add    %eax,%edx
  8030a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030ab:	eb 03                	jmp    8030b0 <strsplit+0x8f>
			string++;
  8030ad:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b3:	8a 00                	mov    (%eax),%al
  8030b5:	84 c0                	test   %al,%al
  8030b7:	74 8b                	je     803044 <strsplit+0x23>
  8030b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bc:	8a 00                	mov    (%eax),%al
  8030be:	0f be c0             	movsbl %al,%eax
  8030c1:	50                   	push   %eax
  8030c2:	ff 75 0c             	pushl  0xc(%ebp)
  8030c5:	e8 25 fa ff ff       	call   802aef <strchr>
  8030ca:	83 c4 08             	add    $0x8,%esp
  8030cd:	85 c0                	test   %eax,%eax
  8030cf:	74 dc                	je     8030ad <strsplit+0x8c>
			string++;
	}
  8030d1:	e9 6e ff ff ff       	jmp    803044 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030d6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8030da:	8b 00                	mov    (%eax),%eax
  8030dc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8030e6:	01 d0                	add    %edx,%eax
  8030e8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8030ee:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8030f3:	c9                   	leave  
  8030f4:	c3                   	ret    

008030f5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8030f5:	55                   	push   %ebp
  8030f6:	89 e5                	mov    %esp,%ebp
  8030f8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8030fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8030fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803101:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803108:	eb 4a                	jmp    803154 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80310a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80310d:	8b 45 08             	mov    0x8(%ebp),%eax
  803110:	01 c2                	add    %eax,%edx
  803112:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803115:	8b 45 0c             	mov    0xc(%ebp),%eax
  803118:	01 c8                	add    %ecx,%eax
  80311a:	8a 00                	mov    (%eax),%al
  80311c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80311e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803121:	8b 45 0c             	mov    0xc(%ebp),%eax
  803124:	01 d0                	add    %edx,%eax
  803126:	8a 00                	mov    (%eax),%al
  803128:	3c 40                	cmp    $0x40,%al
  80312a:	7e 25                	jle    803151 <str2lower+0x5c>
  80312c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80312f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803132:	01 d0                	add    %edx,%eax
  803134:	8a 00                	mov    (%eax),%al
  803136:	3c 5a                	cmp    $0x5a,%al
  803138:	7f 17                	jg     803151 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80313a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313d:	8b 45 08             	mov    0x8(%ebp),%eax
  803140:	01 d0                	add    %edx,%eax
  803142:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803145:	8b 55 08             	mov    0x8(%ebp),%edx
  803148:	01 ca                	add    %ecx,%edx
  80314a:	8a 12                	mov    (%edx),%dl
  80314c:	83 c2 20             	add    $0x20,%edx
  80314f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803151:	ff 45 fc             	incl   -0x4(%ebp)
  803154:	ff 75 0c             	pushl  0xc(%ebp)
  803157:	e8 01 f8 ff ff       	call   80295d <strlen>
  80315c:	83 c4 04             	add    $0x4,%esp
  80315f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803162:	7f a6                	jg     80310a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803164:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803167:	c9                   	leave  
  803168:	c3                   	ret    

00803169 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803169:	55                   	push   %ebp
  80316a:	89 e5                	mov    %esp,%ebp
  80316c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80316f:	a1 10 60 80 00       	mov    0x806010,%eax
  803174:	85 c0                	test   %eax,%eax
  803176:	74 2d                	je     8031a5 <uheap_init+0x3c>
	{
		buddy_init();
  803178:	e8 38 0d 00 00       	call   803eb5 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80317d:	e8 e2 0b 00 00       	call   803d64 <sys_get_uheap_strategy>
  803182:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  803187:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  80318e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803191:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  803198:	00 00 80 
		__firstTimeFlag = 0;
  80319b:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  8031a2:	00 00 00 
	}
}
  8031a5:	90                   	nop
  8031a6:	c9                   	leave  
  8031a7:	c3                   	ret    

008031a8 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8031a8:	55                   	push   %ebp
  8031a9:	89 e5                	mov    %esp,%ebp
  8031ab:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8031ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8031b1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8031b4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8031b7:	05 00 00 00 80       	add    $0x80000000,%eax
  8031bc:	c1 e8 0c             	shr    $0xc,%eax
  8031bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8031c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031c5:	c9                   	leave  
  8031c6:	c3                   	ret    

008031c7 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8031c7:	55                   	push   %ebp
  8031c8:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8031ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8031cd:	05 00 00 08 00       	add    $0x80000,%eax
  8031d2:	c1 e0 0c             	shl    $0xc,%eax
}
  8031d5:	5d                   	pop    %ebp
  8031d6:	c3                   	ret    

008031d7 <uremgap>:

void uremgap(uint32 curgap)
{
  8031d7:	55                   	push   %ebp
  8031d8:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8031da:	8b 45 08             	mov    0x8(%ebp),%eax
  8031dd:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031e4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8031e9:	74 1d                	je     803208 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8031eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ee:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8031f8:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  8031ff:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  803206:	eb 0f                	jmp    803217 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803208:	8b 45 08             	mov    0x8(%ebp),%eax
  80320b:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803212:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  803217:	8b 45 08             	mov    0x8(%ebp),%eax
  80321a:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803221:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803226:	74 1d                	je     803245 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803228:	8b 45 08             	mov    0x8(%ebp),%eax
  80322b:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803232:	8b 55 08             	mov    0x8(%ebp),%edx
  803235:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  80323c:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  803243:	eb 0f                	jmp    803254 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803245:	8b 45 08             	mov    0x8(%ebp),%eax
  803248:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80324f:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  803254:	8b 45 08             	mov    0x8(%ebp),%eax
  803257:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  80325e:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  803262:	8b 45 08             	mov    0x8(%ebp),%eax
  803265:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  80326c:	00 00 00 a0 
}
  803270:	90                   	nop
  803271:	5d                   	pop    %ebp
  803272:	c3                   	ret    

00803273 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  803273:	55                   	push   %ebp
  803274:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  803276:	8b 45 0c             	mov    0xc(%ebp),%eax
  803279:	8b 55 08             	mov    0x8(%ebp),%edx
  80327c:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  803283:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80328a:	75 1a                	jne    8032a6 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80328c:	8b 15 08 60 80 00    	mov    0x806008,%edx
  803292:	8b 45 0c             	mov    0xc(%ebp),%eax
  803295:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  80329c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80329f:	a3 08 60 80 00       	mov    %eax,0x806008
  8032a4:	eb 21                	jmp    8032c7 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8032a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8032a9:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  8032b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032b3:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  8032ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8032bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032c0:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8032c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032ca:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032d1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032d6:	74 16                	je     8032ee <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8032d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032db:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032e5:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8032ec:	eb 08                	jmp    8032f6 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8032ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032f1:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  8032f6:	90                   	nop
  8032f7:	5d                   	pop    %ebp
  8032f8:	c3                   	ret    

008032f9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8032f9:	55                   	push   %ebp
  8032fa:	89 e5                	mov    %esp,%ebp
  8032fc:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8032ff:	83 ec 0c             	sub    $0xc,%esp
  803302:	68 00 10 00 00       	push   $0x1000
  803307:	e8 6a 00 00 00       	call   803376 <malloc>
  80330c:	83 c4 10             	add    $0x10,%esp
  80330f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803312:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803316:	75 07                	jne    80331f <create_buddy_space+0x26>
  803318:	b8 00 00 00 00       	mov    $0x0,%eax
  80331d:	eb 22                	jmp    803341 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80331f:	83 ec 0c             	sub    $0xc,%esp
  803322:	ff 75 f4             	pushl  -0xc(%ebp)
  803325:	e8 7e fe ff ff       	call   8031a8 <ugetindex>
  80332a:	83 c4 10             	add    $0x10,%esp
  80332d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803330:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803333:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  80333a:	01 00 00 00 
	return va;
  80333e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803341:	c9                   	leave  
  803342:	c3                   	ret    

00803343 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803343:	55                   	push   %ebp
  803344:	89 e5                	mov    %esp,%ebp
  803346:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803349:	ff 75 08             	pushl  0x8(%ebp)
  80334c:	e8 57 fe ff ff       	call   8031a8 <ugetindex>
  803351:	83 c4 04             	add    $0x4,%esp
  803354:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  803357:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80335a:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  803361:	00 00 00 00 
	free(va);
  803365:	83 ec 0c             	sub    $0xc,%esp
  803368:	ff 75 08             	pushl  0x8(%ebp)
  80336b:	e8 4c 02 00 00       	call   8035bc <free>
  803370:	83 c4 10             	add    $0x10,%esp
}
  803373:	90                   	nop
  803374:	c9                   	leave  
  803375:	c3                   	ret    

00803376 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803376:	55                   	push   %ebp
  803377:	89 e5                	mov    %esp,%ebp
  803379:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80337c:	e8 e8 fd ff ff       	call   803169 <uheap_init>
	if (size == 0) return NULL ;
  803381:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803385:	75 0a                	jne    803391 <malloc+0x1b>
  803387:	b8 00 00 00 00       	mov    $0x0,%eax
  80338c:	e9 29 02 00 00       	jmp    8035ba <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803391:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  803398:	77 13                	ja     8033ad <malloc+0x37>
  80339a:	83 ec 0c             	sub    $0xc,%esp
  80339d:	ff 75 08             	pushl  0x8(%ebp)
  8033a0:	e8 ca 0b 00 00       	call   803f6f <alloc_block>
  8033a5:	83 c4 10             	add    $0x10,%esp
  8033a8:	e9 0d 02 00 00       	jmp    8035ba <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8033ad:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8033b4:	76 0a                	jbe    8033c0 <malloc+0x4a>
  8033b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8033bb:	e9 fa 01 00 00       	jmp    8035ba <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8033c0:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8033c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8033ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033cd:	01 d0                	add    %edx,%eax
  8033cf:	48                   	dec    %eax
  8033d0:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8033d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d6:	ba 00 00 00 00       	mov    $0x0,%edx
  8033db:	f7 75 ec             	divl   -0x14(%ebp)
  8033de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e1:	29 d0                	sub    %edx,%eax
  8033e3:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8033e6:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8033ed:	a1 08 60 80 00       	mov    0x806008,%eax
  8033f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033f5:	eb 4b                	jmp    803442 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8033f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033fa:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803401:	3b 45 08             	cmp    0x8(%ebp),%eax
  803404:	75 08                	jne    80340e <malloc+0x98>
			mx = cur;
  803406:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803409:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80340c:	eb 3d                	jmp    80344b <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80340e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803415:	74 18                	je     80342f <malloc+0xb9>
  803417:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80341a:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803421:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803424:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80342b:	39 c2                	cmp    %eax,%edx
  80342d:	73 06                	jae    803435 <malloc+0xbf>
  80342f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803432:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803435:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803438:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80343f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803442:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803449:	75 ac                	jne    8033f7 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80344b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803452:	0f 84 a3 00 00 00    	je     8034fb <malloc+0x185>
  803458:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803462:	3b 45 08             	cmp    0x8(%ebp),%eax
  803465:	0f 86 90 00 00 00    	jbe    8034fb <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80346b:	83 ec 0c             	sub    $0xc,%esp
  80346e:	ff 75 f0             	pushl  -0x10(%ebp)
  803471:	e8 51 fd ff ff       	call   8031c7 <ugetaddr>
  803476:	83 c4 10             	add    $0x10,%esp
  803479:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80347c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80347f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803486:	2b 45 08             	sub    0x8(%ebp),%eax
  803489:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80348c:	8b 45 08             	mov    0x8(%ebp),%eax
  80348f:	c1 e8 0c             	shr    $0xc,%eax
  803492:	89 c2                	mov    %eax,%edx
  803494:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803497:	01 d0                	add    %edx,%eax
  803499:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80349c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80349f:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8034a6:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8034a9:	83 ec 0c             	sub    $0xc,%esp
  8034ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8034af:	e8 23 fd ff ff       	call   8031d7 <uremgap>
  8034b4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ba:	8b 55 08             	mov    0x8(%ebp),%edx
  8034bd:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8034c4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034c7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034ca:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8034d1:	83 ec 08             	sub    $0x8,%esp
  8034d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8034d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8034da:	e8 94 fd ff ff       	call   803273 <uaddgap>
  8034df:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8034e2:	83 ec 08             	sub    $0x8,%esp
  8034e5:	ff 75 08             	pushl  0x8(%ebp)
  8034e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034eb:	e8 a9 09 00 00       	call   803e99 <sys_allocate_user_mem>
  8034f0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8034f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034f6:	e9 bf 00 00 00       	jmp    8035ba <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8034fb:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803502:	74 51                	je     803555 <malloc+0x1df>
  803504:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803507:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80350e:	3b 45 08             	cmp    0x8(%ebp),%eax
  803511:	75 42                	jne    803555 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803513:	83 ec 0c             	sub    $0xc,%esp
  803516:	ff 75 f0             	pushl  -0x10(%ebp)
  803519:	e8 a9 fc ff ff       	call   8031c7 <ugetaddr>
  80351e:	83 c4 10             	add    $0x10,%esp
  803521:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803524:	83 ec 0c             	sub    $0xc,%esp
  803527:	ff 75 f0             	pushl  -0x10(%ebp)
  80352a:	e8 a8 fc ff ff       	call   8031d7 <uremgap>
  80352f:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803532:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803535:	8b 55 08             	mov    0x8(%ebp),%edx
  803538:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80353f:	83 ec 08             	sub    $0x8,%esp
  803542:	ff 75 08             	pushl  0x8(%ebp)
  803545:	ff 75 d4             	pushl  -0x2c(%ebp)
  803548:	e8 4c 09 00 00       	call   803e99 <sys_allocate_user_mem>
  80354d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803550:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803553:	eb 65                	jmp    8035ba <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803555:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80355a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80355f:	29 c2                	sub    %eax,%edx
  803561:	89 d0                	mov    %edx,%eax
  803563:	3b 45 08             	cmp    0x8(%ebp),%eax
  803566:	73 07                	jae    80356f <malloc+0x1f9>
  803568:	b8 00 00 00 00       	mov    $0x0,%eax
  80356d:	eb 4b                	jmp    8035ba <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80356f:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803574:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  803577:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80357a:	83 ec 0c             	sub    $0xc,%esp
  80357d:	50                   	push   %eax
  80357e:	e8 25 fc ff ff       	call   8031a8 <ugetindex>
  803583:	83 c4 10             	add    $0x10,%esp
  803586:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803589:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80358c:	8b 55 08             	mov    0x8(%ebp),%edx
  80358f:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  803596:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  80359c:	8b 45 08             	mov    0x8(%ebp),%eax
  80359f:	01 d0                	add    %edx,%eax
  8035a1:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8035a6:	83 ec 08             	sub    $0x8,%esp
  8035a9:	ff 75 08             	pushl  0x8(%ebp)
  8035ac:	ff 75 d0             	pushl  -0x30(%ebp)
  8035af:	e8 e5 08 00 00       	call   803e99 <sys_allocate_user_mem>
  8035b4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8035b7:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8035ba:	c9                   	leave  
  8035bb:	c3                   	ret    

008035bc <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8035bc:	55                   	push   %ebp
  8035bd:	89 e5                	mov    %esp,%ebp
  8035bf:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8035c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8035c5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8035c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035cb:	85 c0                	test   %eax,%eax
  8035cd:	0f 89 fd 01 00 00    	jns    8037d0 <free+0x214>
  8035d3:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8035d8:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8035db:	0f 83 ef 01 00 00    	jae    8037d0 <free+0x214>
  8035e1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8035e5:	0f 84 e5 01 00 00    	je     8037d0 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8035eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035ee:	50                   	push   %eax
  8035ef:	e8 b4 fb ff ff       	call   8031a8 <ugetindex>
  8035f4:	83 c4 04             	add    $0x4,%esp
  8035f7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8035fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035fd:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803604:	85 c0                	test   %eax,%eax
  803606:	74 13                	je     80361b <free+0x5f>
		free_block(virtual_address);
  803608:	83 ec 0c             	sub    $0xc,%esp
  80360b:	ff 75 08             	pushl  0x8(%ebp)
  80360e:	e8 12 0e 00 00       	call   804425 <free_block>
  803613:	83 c4 10             	add    $0x10,%esp
		return;
  803616:	e9 b9 01 00 00       	jmp    8037d4 <free+0x218>
	}
	uint32 size = usz[index];
  80361b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80361e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803625:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803628:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80362b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80362e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803635:	a1 08 60 80 00       	mov    0x806008,%eax
  80363a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80363d:	eb 1b                	jmp    80365a <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80363f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803642:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803645:	73 1e                	jae    803665 <free+0xa9>
  803647:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80364a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80364d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803650:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803657:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80365a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803661:	75 dc                	jne    80363f <free+0x83>
  803663:	eb 01                	jmp    803666 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803665:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803666:	83 ec 08             	sub    $0x8,%esp
  803669:	ff 75 e0             	pushl  -0x20(%ebp)
  80366c:	ff 75 f0             	pushl  -0x10(%ebp)
  80366f:	e8 ff fb ff ff       	call   803273 <uaddgap>
  803674:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  803677:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80367a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803681:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803684:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803687:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80368e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803691:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803698:	74 55                	je     8036ef <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80369a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80369d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036a4:	c1 e8 0c             	shr    $0xc,%eax
  8036a7:	89 c2                	mov    %eax,%edx
  8036a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ac:	01 d0                	add    %edx,%eax
  8036ae:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036b1:	75 3c                	jne    8036ef <free+0x133>
			usz[cur] += usz[nxt];
  8036b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036b6:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8036bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036c0:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036c7:	01 c2                	add    %eax,%edx
  8036c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036cc:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8036d3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036d6:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8036dd:	00 00 00 00 
			uremgap(nxt);
  8036e1:	83 ec 0c             	sub    $0xc,%esp
  8036e4:	ff 75 dc             	pushl  -0x24(%ebp)
  8036e7:	e8 eb fa ff ff       	call   8031d7 <uremgap>
  8036ec:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8036ef:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8036f6:	74 5b                	je     803753 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8036f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036fb:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803702:	c1 e8 0c             	shr    $0xc,%eax
  803705:	89 c2                	mov    %eax,%edx
  803707:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80370a:	01 d0                	add    %edx,%eax
  80370c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80370f:	75 42                	jne    803753 <free+0x197>
			usz[prv] += usz[cur];
  803711:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803714:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80371b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80371e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803725:	01 c2                	add    %eax,%edx
  803727:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80372a:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803731:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803734:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80373b:	00 00 00 00 
			uremgap(cur);
  80373f:	83 ec 0c             	sub    $0xc,%esp
  803742:	ff 75 e0             	pushl  -0x20(%ebp)
  803745:	e8 8d fa ff ff       	call   8031d7 <uremgap>
  80374a:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80374d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803750:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803753:	83 ec 08             	sub    $0x8,%esp
  803756:	ff 75 e4             	pushl  -0x1c(%ebp)
  803759:	ff 75 ec             	pushl  -0x14(%ebp)
  80375c:	e8 1c 07 00 00       	call   803e7d <sys_free_user_mem>
  803761:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803764:	eb 5c                	jmp    8037c2 <free+0x206>
		uint32 tmp = ULastGap;
  803766:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80376b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80376e:	83 ec 0c             	sub    $0xc,%esp
  803771:	ff 75 d4             	pushl  -0x2c(%ebp)
  803774:	e8 4e fa ff ff       	call   8031c7 <ugetaddr>
  803779:	83 c4 10             	add    $0x10,%esp
  80377c:	89 c2                	mov    %eax,%edx
  80377e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803781:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803788:	01 c2                	add    %eax,%edx
  80378a:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80378f:	39 c2                	cmp    %eax,%edx
  803791:	75 40                	jne    8037d3 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803793:	83 ec 0c             	sub    $0xc,%esp
  803796:	ff 75 d4             	pushl  -0x2c(%ebp)
  803799:	e8 29 fa ff ff       	call   8031c7 <ugetaddr>
  80379e:	83 c4 10             	add    $0x10,%esp
  8037a1:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8037a6:	83 ec 0c             	sub    $0xc,%esp
  8037a9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037ac:	e8 26 fa ff ff       	call   8031d7 <uremgap>
  8037b1:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8037b4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037b7:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8037be:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8037c2:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8037c7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8037cc:	75 98                	jne    803766 <free+0x1aa>
  8037ce:	eb 04                	jmp    8037d4 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8037d0:	90                   	nop
  8037d1:	eb 01                	jmp    8037d4 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8037d3:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8037d4:	c9                   	leave  
  8037d5:	c3                   	ret    

008037d6 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8037d6:	55                   	push   %ebp
  8037d7:	89 e5                	mov    %esp,%ebp
  8037d9:	83 ec 38             	sub    $0x38,%esp
  8037dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8037df:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8037e2:	e8 82 f9 ff ff       	call   803169 <uheap_init>
	if (size == 0) return NULL ;
  8037e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8037eb:	75 0a                	jne    8037f7 <smalloc+0x21>
  8037ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8037f2:	e9 87 00 00 00       	jmp    80387e <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8037f7:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8037fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  803801:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803804:	01 d0                	add    %edx,%eax
  803806:	48                   	dec    %eax
  803807:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80380a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80380d:	ba 00 00 00 00       	mov    $0x0,%edx
  803812:	f7 75 f4             	divl   -0xc(%ebp)
  803815:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803818:	29 d0                	sub    %edx,%eax
  80381a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80381d:	83 ec 0c             	sub    $0xc,%esp
  803820:	ff 75 ec             	pushl  -0x14(%ebp)
  803823:	e8 4e fb ff ff       	call   803376 <malloc>
  803828:	83 c4 10             	add    $0x10,%esp
  80382b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80382e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803832:	75 07                	jne    80383b <smalloc+0x65>
  803834:	b8 00 00 00 00       	mov    $0x0,%eax
  803839:	eb 43                	jmp    80387e <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80383b:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80383f:	ff 75 e8             	pushl  -0x18(%ebp)
  803842:	50                   	push   %eax
  803843:	ff 75 0c             	pushl  0xc(%ebp)
  803846:	ff 75 08             	pushl  0x8(%ebp)
  803849:	e8 eb 02 00 00       	call   803b39 <sys_create_shared_object>
  80384e:	83 c4 10             	add    $0x10,%esp
  803851:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803854:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803858:	74 0c                	je     803866 <smalloc+0x90>
  80385a:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80385e:	74 06                	je     803866 <smalloc+0x90>
  803860:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803864:	75 15                	jne    80387b <smalloc+0xa5>
		free(va);
  803866:	83 ec 0c             	sub    $0xc,%esp
  803869:	ff 75 e8             	pushl  -0x18(%ebp)
  80386c:	e8 4b fd ff ff       	call   8035bc <free>
  803871:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803874:	b8 00 00 00 00       	mov    $0x0,%eax
  803879:	eb 03                	jmp    80387e <smalloc+0xa8>
	}
	return va;
  80387b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80387e:	c9                   	leave  
  80387f:	c3                   	ret    

00803880 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803880:	55                   	push   %ebp
  803881:	89 e5                	mov    %esp,%ebp
  803883:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803886:	e8 de f8 ff ff       	call   803169 <uheap_init>
	//==============================================================
	int size = 0;
  80388b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803892:	8b 45 08             	mov    0x8(%ebp),%eax
  803895:	83 ec 04             	sub    $0x4,%esp
  803898:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80389b:	52                   	push   %edx
  80389c:	ff 75 0c             	pushl  0xc(%ebp)
  80389f:	50                   	push   %eax
  8038a0:	e8 be 02 00 00       	call   803b63 <sys_get_share_info>
  8038a5:	83 c4 10             	add    $0x10,%esp
  8038a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8038ab:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8038af:	75 07                	jne    8038b8 <sget+0x38>
  8038b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8038b6:	eb 6b                	jmp    803923 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8038b8:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8038bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038c2:	89 c2                	mov    %eax,%edx
  8038c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8038c7:	01 d0                	add    %edx,%eax
  8038c9:	48                   	dec    %eax
  8038ca:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8038cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038d0:	ba 00 00 00 00       	mov    $0x0,%edx
  8038d5:	f7 75 f0             	divl   -0x10(%ebp)
  8038d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038db:	29 d0                	sub    %edx,%eax
  8038dd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8038e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038e3:	83 ec 0c             	sub    $0xc,%esp
  8038e6:	50                   	push   %eax
  8038e7:	e8 8a fa ff ff       	call   803376 <malloc>
  8038ec:	83 c4 10             	add    $0x10,%esp
  8038ef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8038f2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8038f6:	75 07                	jne    8038ff <sget+0x7f>
  8038f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8038fd:	eb 24                	jmp    803923 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8038ff:	83 ec 08             	sub    $0x8,%esp
  803902:	ff 75 e8             	pushl  -0x18(%ebp)
  803905:	ff 75 f4             	pushl  -0xc(%ebp)
  803908:	e8 74 02 00 00       	call   803b81 <sys_get_shared_object>
  80390d:	83 c4 10             	add    $0x10,%esp
  803910:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803913:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803917:	75 05                	jne    80391e <sget+0x9e>
  803919:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80391c:	eb 05                	jmp    803923 <sget+0xa3>
	else return NULL;
  80391e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803923:	c9                   	leave  
  803924:	c3                   	ret    

00803925 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803925:	55                   	push   %ebp
  803926:	89 e5                	mov    %esp,%ebp
  803928:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80392b:	83 ec 04             	sub    $0x4,%esp
  80392e:	68 48 5e 80 00       	push   $0x805e48
  803933:	68 0b 01 00 00       	push   $0x10b
  803938:	68 6c 5e 80 00       	push   $0x805e6c
  80393d:	e8 74 e6 ff ff       	call   801fb6 <_panic>

00803942 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803942:	55                   	push   %ebp
  803943:	89 e5                	mov    %esp,%ebp
  803945:	57                   	push   %edi
  803946:	56                   	push   %esi
  803947:	53                   	push   %ebx
  803948:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80394b:	8b 45 08             	mov    0x8(%ebp),%eax
  80394e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803951:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803954:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803957:	8b 7d 18             	mov    0x18(%ebp),%edi
  80395a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80395d:	cd 30                	int    $0x30
  80395f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803962:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803965:	83 c4 10             	add    $0x10,%esp
  803968:	5b                   	pop    %ebx
  803969:	5e                   	pop    %esi
  80396a:	5f                   	pop    %edi
  80396b:	5d                   	pop    %ebp
  80396c:	c3                   	ret    

0080396d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80396d:	55                   	push   %ebp
  80396e:	89 e5                	mov    %esp,%ebp
  803970:	83 ec 04             	sub    $0x4,%esp
  803973:	8b 45 10             	mov    0x10(%ebp),%eax
  803976:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803979:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80397c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803980:	8b 45 08             	mov    0x8(%ebp),%eax
  803983:	6a 00                	push   $0x0
  803985:	51                   	push   %ecx
  803986:	52                   	push   %edx
  803987:	ff 75 0c             	pushl  0xc(%ebp)
  80398a:	50                   	push   %eax
  80398b:	6a 00                	push   $0x0
  80398d:	e8 b0 ff ff ff       	call   803942 <syscall>
  803992:	83 c4 18             	add    $0x18,%esp
}
  803995:	90                   	nop
  803996:	c9                   	leave  
  803997:	c3                   	ret    

00803998 <sys_cgetc>:

int
sys_cgetc(void)
{
  803998:	55                   	push   %ebp
  803999:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80399b:	6a 00                	push   $0x0
  80399d:	6a 00                	push   $0x0
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	6a 02                	push   $0x2
  8039a7:	e8 96 ff ff ff       	call   803942 <syscall>
  8039ac:	83 c4 18             	add    $0x18,%esp
}
  8039af:	c9                   	leave  
  8039b0:	c3                   	ret    

008039b1 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8039b1:	55                   	push   %ebp
  8039b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8039b4:	6a 00                	push   $0x0
  8039b6:	6a 00                	push   $0x0
  8039b8:	6a 00                	push   $0x0
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 00                	push   $0x0
  8039be:	6a 03                	push   $0x3
  8039c0:	e8 7d ff ff ff       	call   803942 <syscall>
  8039c5:	83 c4 18             	add    $0x18,%esp
}
  8039c8:	90                   	nop
  8039c9:	c9                   	leave  
  8039ca:	c3                   	ret    

008039cb <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8039cb:	55                   	push   %ebp
  8039cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8039ce:	6a 00                	push   $0x0
  8039d0:	6a 00                	push   $0x0
  8039d2:	6a 00                	push   $0x0
  8039d4:	6a 00                	push   $0x0
  8039d6:	6a 00                	push   $0x0
  8039d8:	6a 04                	push   $0x4
  8039da:	e8 63 ff ff ff       	call   803942 <syscall>
  8039df:	83 c4 18             	add    $0x18,%esp
}
  8039e2:	90                   	nop
  8039e3:	c9                   	leave  
  8039e4:	c3                   	ret    

008039e5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8039e5:	55                   	push   %ebp
  8039e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8039e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8039ee:	6a 00                	push   $0x0
  8039f0:	6a 00                	push   $0x0
  8039f2:	6a 00                	push   $0x0
  8039f4:	52                   	push   %edx
  8039f5:	50                   	push   %eax
  8039f6:	6a 08                	push   $0x8
  8039f8:	e8 45 ff ff ff       	call   803942 <syscall>
  8039fd:	83 c4 18             	add    $0x18,%esp
}
  803a00:	c9                   	leave  
  803a01:	c3                   	ret    

00803a02 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803a02:	55                   	push   %ebp
  803a03:	89 e5                	mov    %esp,%ebp
  803a05:	56                   	push   %esi
  803a06:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803a07:	8b 75 18             	mov    0x18(%ebp),%esi
  803a0a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a0d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a10:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a13:	8b 45 08             	mov    0x8(%ebp),%eax
  803a16:	56                   	push   %esi
  803a17:	53                   	push   %ebx
  803a18:	51                   	push   %ecx
  803a19:	52                   	push   %edx
  803a1a:	50                   	push   %eax
  803a1b:	6a 09                	push   $0x9
  803a1d:	e8 20 ff ff ff       	call   803942 <syscall>
  803a22:	83 c4 18             	add    $0x18,%esp
}
  803a25:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803a28:	5b                   	pop    %ebx
  803a29:	5e                   	pop    %esi
  803a2a:	5d                   	pop    %ebp
  803a2b:	c3                   	ret    

00803a2c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803a2c:	55                   	push   %ebp
  803a2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 00                	push   $0x0
  803a37:	ff 75 08             	pushl  0x8(%ebp)
  803a3a:	6a 0a                	push   $0xa
  803a3c:	e8 01 ff ff ff       	call   803942 <syscall>
  803a41:	83 c4 18             	add    $0x18,%esp
}
  803a44:	c9                   	leave  
  803a45:	c3                   	ret    

00803a46 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803a46:	55                   	push   %ebp
  803a47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	ff 75 0c             	pushl  0xc(%ebp)
  803a52:	ff 75 08             	pushl  0x8(%ebp)
  803a55:	6a 0b                	push   $0xb
  803a57:	e8 e6 fe ff ff       	call   803942 <syscall>
  803a5c:	83 c4 18             	add    $0x18,%esp
}
  803a5f:	c9                   	leave  
  803a60:	c3                   	ret    

00803a61 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803a61:	55                   	push   %ebp
  803a62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803a64:	6a 00                	push   $0x0
  803a66:	6a 00                	push   $0x0
  803a68:	6a 00                	push   $0x0
  803a6a:	6a 00                	push   $0x0
  803a6c:	6a 00                	push   $0x0
  803a6e:	6a 0c                	push   $0xc
  803a70:	e8 cd fe ff ff       	call   803942 <syscall>
  803a75:	83 c4 18             	add    $0x18,%esp
}
  803a78:	c9                   	leave  
  803a79:	c3                   	ret    

00803a7a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803a7a:	55                   	push   %ebp
  803a7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803a7d:	6a 00                	push   $0x0
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 00                	push   $0x0
  803a83:	6a 00                	push   $0x0
  803a85:	6a 00                	push   $0x0
  803a87:	6a 0d                	push   $0xd
  803a89:	e8 b4 fe ff ff       	call   803942 <syscall>
  803a8e:	83 c4 18             	add    $0x18,%esp
}
  803a91:	c9                   	leave  
  803a92:	c3                   	ret    

00803a93 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803a93:	55                   	push   %ebp
  803a94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803a96:	6a 00                	push   $0x0
  803a98:	6a 00                	push   $0x0
  803a9a:	6a 00                	push   $0x0
  803a9c:	6a 00                	push   $0x0
  803a9e:	6a 00                	push   $0x0
  803aa0:	6a 0e                	push   $0xe
  803aa2:	e8 9b fe ff ff       	call   803942 <syscall>
  803aa7:	83 c4 18             	add    $0x18,%esp
}
  803aaa:	c9                   	leave  
  803aab:	c3                   	ret    

00803aac <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803aac:	55                   	push   %ebp
  803aad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 00                	push   $0x0
  803ab5:	6a 00                	push   $0x0
  803ab7:	6a 00                	push   $0x0
  803ab9:	6a 0f                	push   $0xf
  803abb:	e8 82 fe ff ff       	call   803942 <syscall>
  803ac0:	83 c4 18             	add    $0x18,%esp
}
  803ac3:	c9                   	leave  
  803ac4:	c3                   	ret    

00803ac5 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803ac5:	55                   	push   %ebp
  803ac6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803ac8:	6a 00                	push   $0x0
  803aca:	6a 00                	push   $0x0
  803acc:	6a 00                	push   $0x0
  803ace:	6a 00                	push   $0x0
  803ad0:	ff 75 08             	pushl  0x8(%ebp)
  803ad3:	6a 10                	push   $0x10
  803ad5:	e8 68 fe ff ff       	call   803942 <syscall>
  803ada:	83 c4 18             	add    $0x18,%esp
}
  803add:	c9                   	leave  
  803ade:	c3                   	ret    

00803adf <sys_scarce_memory>:

void sys_scarce_memory()
{
  803adf:	55                   	push   %ebp
  803ae0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803ae2:	6a 00                	push   $0x0
  803ae4:	6a 00                	push   $0x0
  803ae6:	6a 00                	push   $0x0
  803ae8:	6a 00                	push   $0x0
  803aea:	6a 00                	push   $0x0
  803aec:	6a 11                	push   $0x11
  803aee:	e8 4f fe ff ff       	call   803942 <syscall>
  803af3:	83 c4 18             	add    $0x18,%esp
}
  803af6:	90                   	nop
  803af7:	c9                   	leave  
  803af8:	c3                   	ret    

00803af9 <sys_cputc>:

void
sys_cputc(const char c)
{
  803af9:	55                   	push   %ebp
  803afa:	89 e5                	mov    %esp,%ebp
  803afc:	83 ec 04             	sub    $0x4,%esp
  803aff:	8b 45 08             	mov    0x8(%ebp),%eax
  803b02:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803b05:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b09:	6a 00                	push   $0x0
  803b0b:	6a 00                	push   $0x0
  803b0d:	6a 00                	push   $0x0
  803b0f:	6a 00                	push   $0x0
  803b11:	50                   	push   %eax
  803b12:	6a 01                	push   $0x1
  803b14:	e8 29 fe ff ff       	call   803942 <syscall>
  803b19:	83 c4 18             	add    $0x18,%esp
}
  803b1c:	90                   	nop
  803b1d:	c9                   	leave  
  803b1e:	c3                   	ret    

00803b1f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803b1f:	55                   	push   %ebp
  803b20:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803b22:	6a 00                	push   $0x0
  803b24:	6a 00                	push   $0x0
  803b26:	6a 00                	push   $0x0
  803b28:	6a 00                	push   $0x0
  803b2a:	6a 00                	push   $0x0
  803b2c:	6a 14                	push   $0x14
  803b2e:	e8 0f fe ff ff       	call   803942 <syscall>
  803b33:	83 c4 18             	add    $0x18,%esp
}
  803b36:	90                   	nop
  803b37:	c9                   	leave  
  803b38:	c3                   	ret    

00803b39 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803b39:	55                   	push   %ebp
  803b3a:	89 e5                	mov    %esp,%ebp
  803b3c:	83 ec 04             	sub    $0x4,%esp
  803b3f:	8b 45 10             	mov    0x10(%ebp),%eax
  803b42:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803b45:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b48:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  803b4f:	6a 00                	push   $0x0
  803b51:	51                   	push   %ecx
  803b52:	52                   	push   %edx
  803b53:	ff 75 0c             	pushl  0xc(%ebp)
  803b56:	50                   	push   %eax
  803b57:	6a 15                	push   $0x15
  803b59:	e8 e4 fd ff ff       	call   803942 <syscall>
  803b5e:	83 c4 18             	add    $0x18,%esp
}
  803b61:	c9                   	leave  
  803b62:	c3                   	ret    

00803b63 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803b63:	55                   	push   %ebp
  803b64:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803b66:	8b 55 10             	mov    0x10(%ebp),%edx
  803b69:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b6c:	6a 00                	push   $0x0
  803b6e:	6a 00                	push   $0x0
  803b70:	52                   	push   %edx
  803b71:	50                   	push   %eax
  803b72:	ff 75 08             	pushl  0x8(%ebp)
  803b75:	6a 16                	push   $0x16
  803b77:	e8 c6 fd ff ff       	call   803942 <syscall>
  803b7c:	83 c4 18             	add    $0x18,%esp
}
  803b7f:	c9                   	leave  
  803b80:	c3                   	ret    

00803b81 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803b81:	55                   	push   %ebp
  803b82:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803b84:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b87:	8b 45 08             	mov    0x8(%ebp),%eax
  803b8a:	6a 00                	push   $0x0
  803b8c:	6a 00                	push   $0x0
  803b8e:	6a 00                	push   $0x0
  803b90:	52                   	push   %edx
  803b91:	50                   	push   %eax
  803b92:	6a 17                	push   $0x17
  803b94:	e8 a9 fd ff ff       	call   803942 <syscall>
  803b99:	83 c4 18             	add    $0x18,%esp
}
  803b9c:	c9                   	leave  
  803b9d:	c3                   	ret    

00803b9e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803b9e:	55                   	push   %ebp
  803b9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803ba1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  803ba7:	6a 00                	push   $0x0
  803ba9:	6a 00                	push   $0x0
  803bab:	6a 00                	push   $0x0
  803bad:	52                   	push   %edx
  803bae:	50                   	push   %eax
  803baf:	6a 18                	push   $0x18
  803bb1:	e8 8c fd ff ff       	call   803942 <syscall>
  803bb6:	83 c4 18             	add    $0x18,%esp
}
  803bb9:	c9                   	leave  
  803bba:	c3                   	ret    

00803bbb <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803bbb:	55                   	push   %ebp
  803bbc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  803bc1:	6a 00                	push   $0x0
  803bc3:	ff 75 14             	pushl  0x14(%ebp)
  803bc6:	ff 75 10             	pushl  0x10(%ebp)
  803bc9:	ff 75 0c             	pushl  0xc(%ebp)
  803bcc:	50                   	push   %eax
  803bcd:	6a 19                	push   $0x19
  803bcf:	e8 6e fd ff ff       	call   803942 <syscall>
  803bd4:	83 c4 18             	add    $0x18,%esp
}
  803bd7:	c9                   	leave  
  803bd8:	c3                   	ret    

00803bd9 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803bd9:	55                   	push   %ebp
  803bda:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  803bdf:	6a 00                	push   $0x0
  803be1:	6a 00                	push   $0x0
  803be3:	6a 00                	push   $0x0
  803be5:	6a 00                	push   $0x0
  803be7:	50                   	push   %eax
  803be8:	6a 1a                	push   $0x1a
  803bea:	e8 53 fd ff ff       	call   803942 <syscall>
  803bef:	83 c4 18             	add    $0x18,%esp
}
  803bf2:	90                   	nop
  803bf3:	c9                   	leave  
  803bf4:	c3                   	ret    

00803bf5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803bf5:	55                   	push   %ebp
  803bf6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  803bfb:	6a 00                	push   $0x0
  803bfd:	6a 00                	push   $0x0
  803bff:	6a 00                	push   $0x0
  803c01:	6a 00                	push   $0x0
  803c03:	50                   	push   %eax
  803c04:	6a 1b                	push   $0x1b
  803c06:	e8 37 fd ff ff       	call   803942 <syscall>
  803c0b:	83 c4 18             	add    $0x18,%esp
}
  803c0e:	c9                   	leave  
  803c0f:	c3                   	ret    

00803c10 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803c10:	55                   	push   %ebp
  803c11:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803c13:	6a 00                	push   $0x0
  803c15:	6a 00                	push   $0x0
  803c17:	6a 00                	push   $0x0
  803c19:	6a 00                	push   $0x0
  803c1b:	6a 00                	push   $0x0
  803c1d:	6a 05                	push   $0x5
  803c1f:	e8 1e fd ff ff       	call   803942 <syscall>
  803c24:	83 c4 18             	add    $0x18,%esp
}
  803c27:	c9                   	leave  
  803c28:	c3                   	ret    

00803c29 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803c29:	55                   	push   %ebp
  803c2a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803c2c:	6a 00                	push   $0x0
  803c2e:	6a 00                	push   $0x0
  803c30:	6a 00                	push   $0x0
  803c32:	6a 00                	push   $0x0
  803c34:	6a 00                	push   $0x0
  803c36:	6a 06                	push   $0x6
  803c38:	e8 05 fd ff ff       	call   803942 <syscall>
  803c3d:	83 c4 18             	add    $0x18,%esp
}
  803c40:	c9                   	leave  
  803c41:	c3                   	ret    

00803c42 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803c42:	55                   	push   %ebp
  803c43:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803c45:	6a 00                	push   $0x0
  803c47:	6a 00                	push   $0x0
  803c49:	6a 00                	push   $0x0
  803c4b:	6a 00                	push   $0x0
  803c4d:	6a 00                	push   $0x0
  803c4f:	6a 07                	push   $0x7
  803c51:	e8 ec fc ff ff       	call   803942 <syscall>
  803c56:	83 c4 18             	add    $0x18,%esp
}
  803c59:	c9                   	leave  
  803c5a:	c3                   	ret    

00803c5b <sys_exit_env>:


void sys_exit_env(void)
{
  803c5b:	55                   	push   %ebp
  803c5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803c5e:	6a 00                	push   $0x0
  803c60:	6a 00                	push   $0x0
  803c62:	6a 00                	push   $0x0
  803c64:	6a 00                	push   $0x0
  803c66:	6a 00                	push   $0x0
  803c68:	6a 1c                	push   $0x1c
  803c6a:	e8 d3 fc ff ff       	call   803942 <syscall>
  803c6f:	83 c4 18             	add    $0x18,%esp
}
  803c72:	90                   	nop
  803c73:	c9                   	leave  
  803c74:	c3                   	ret    

00803c75 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803c75:	55                   	push   %ebp
  803c76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803c78:	6a 00                	push   $0x0
  803c7a:	6a 00                	push   $0x0
  803c7c:	ff 75 10             	pushl  0x10(%ebp)
  803c7f:	ff 75 0c             	pushl  0xc(%ebp)
  803c82:	ff 75 08             	pushl  0x8(%ebp)
  803c85:	6a 13                	push   $0x13
  803c87:	e8 b6 fc ff ff       	call   803942 <syscall>
  803c8c:	83 c4 18             	add    $0x18,%esp
	return ;
  803c8f:	90                   	nop
}
  803c90:	c9                   	leave  
  803c91:	c3                   	ret    

00803c92 <sys_rcr2>:
uint32 sys_rcr2()
{
  803c92:	55                   	push   %ebp
  803c93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803c95:	6a 00                	push   $0x0
  803c97:	6a 00                	push   $0x0
  803c99:	6a 00                	push   $0x0
  803c9b:	6a 00                	push   $0x0
  803c9d:	6a 00                	push   $0x0
  803c9f:	6a 1e                	push   $0x1e
  803ca1:	e8 9c fc ff ff       	call   803942 <syscall>
  803ca6:	83 c4 18             	add    $0x18,%esp
}
  803ca9:	c9                   	leave  
  803caa:	c3                   	ret    

00803cab <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803cab:	55                   	push   %ebp
  803cac:	89 e5                	mov    %esp,%ebp
  803cae:	83 ec 04             	sub    $0x4,%esp
  803cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  803cb4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803cb7:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803cbb:	6a 00                	push   $0x0
  803cbd:	6a 00                	push   $0x0
  803cbf:	6a 00                	push   $0x0
  803cc1:	6a 00                	push   $0x0
  803cc3:	50                   	push   %eax
  803cc4:	6a 1f                	push   $0x1f
  803cc6:	e8 77 fc ff ff       	call   803942 <syscall>
  803ccb:	83 c4 18             	add    $0x18,%esp
	return ;
  803cce:	90                   	nop
}
  803ccf:	c9                   	leave  
  803cd0:	c3                   	ret    

00803cd1 <rsttst>:
void rsttst()
{
  803cd1:	55                   	push   %ebp
  803cd2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803cd4:	6a 00                	push   $0x0
  803cd6:	6a 00                	push   $0x0
  803cd8:	6a 00                	push   $0x0
  803cda:	6a 00                	push   $0x0
  803cdc:	6a 00                	push   $0x0
  803cde:	6a 21                	push   $0x21
  803ce0:	e8 5d fc ff ff       	call   803942 <syscall>
  803ce5:	83 c4 18             	add    $0x18,%esp
	return ;
  803ce8:	90                   	nop
}
  803ce9:	c9                   	leave  
  803cea:	c3                   	ret    

00803ceb <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803ceb:	55                   	push   %ebp
  803cec:	89 e5                	mov    %esp,%ebp
  803cee:	83 ec 04             	sub    $0x4,%esp
  803cf1:	8b 45 14             	mov    0x14(%ebp),%eax
  803cf4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803cf7:	8b 55 18             	mov    0x18(%ebp),%edx
  803cfa:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803cfe:	52                   	push   %edx
  803cff:	50                   	push   %eax
  803d00:	ff 75 10             	pushl  0x10(%ebp)
  803d03:	ff 75 0c             	pushl  0xc(%ebp)
  803d06:	ff 75 08             	pushl  0x8(%ebp)
  803d09:	6a 20                	push   $0x20
  803d0b:	e8 32 fc ff ff       	call   803942 <syscall>
  803d10:	83 c4 18             	add    $0x18,%esp
	return ;
  803d13:	90                   	nop
}
  803d14:	c9                   	leave  
  803d15:	c3                   	ret    

00803d16 <chktst>:
void chktst(uint32 n)
{
  803d16:	55                   	push   %ebp
  803d17:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803d19:	6a 00                	push   $0x0
  803d1b:	6a 00                	push   $0x0
  803d1d:	6a 00                	push   $0x0
  803d1f:	6a 00                	push   $0x0
  803d21:	ff 75 08             	pushl  0x8(%ebp)
  803d24:	6a 22                	push   $0x22
  803d26:	e8 17 fc ff ff       	call   803942 <syscall>
  803d2b:	83 c4 18             	add    $0x18,%esp
	return ;
  803d2e:	90                   	nop
}
  803d2f:	c9                   	leave  
  803d30:	c3                   	ret    

00803d31 <inctst>:

void inctst()
{
  803d31:	55                   	push   %ebp
  803d32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803d34:	6a 00                	push   $0x0
  803d36:	6a 00                	push   $0x0
  803d38:	6a 00                	push   $0x0
  803d3a:	6a 00                	push   $0x0
  803d3c:	6a 00                	push   $0x0
  803d3e:	6a 23                	push   $0x23
  803d40:	e8 fd fb ff ff       	call   803942 <syscall>
  803d45:	83 c4 18             	add    $0x18,%esp
	return ;
  803d48:	90                   	nop
}
  803d49:	c9                   	leave  
  803d4a:	c3                   	ret    

00803d4b <gettst>:
uint32 gettst()
{
  803d4b:	55                   	push   %ebp
  803d4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803d4e:	6a 00                	push   $0x0
  803d50:	6a 00                	push   $0x0
  803d52:	6a 00                	push   $0x0
  803d54:	6a 00                	push   $0x0
  803d56:	6a 00                	push   $0x0
  803d58:	6a 24                	push   $0x24
  803d5a:	e8 e3 fb ff ff       	call   803942 <syscall>
  803d5f:	83 c4 18             	add    $0x18,%esp
}
  803d62:	c9                   	leave  
  803d63:	c3                   	ret    

00803d64 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803d64:	55                   	push   %ebp
  803d65:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803d67:	6a 00                	push   $0x0
  803d69:	6a 00                	push   $0x0
  803d6b:	6a 00                	push   $0x0
  803d6d:	6a 00                	push   $0x0
  803d6f:	6a 00                	push   $0x0
  803d71:	6a 25                	push   $0x25
  803d73:	e8 ca fb ff ff       	call   803942 <syscall>
  803d78:	83 c4 18             	add    $0x18,%esp
  803d7b:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803d80:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803d85:	c9                   	leave  
  803d86:	c3                   	ret    

00803d87 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803d87:	55                   	push   %ebp
  803d88:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  803d8d:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803d92:	6a 00                	push   $0x0
  803d94:	6a 00                	push   $0x0
  803d96:	6a 00                	push   $0x0
  803d98:	6a 00                	push   $0x0
  803d9a:	ff 75 08             	pushl  0x8(%ebp)
  803d9d:	6a 26                	push   $0x26
  803d9f:	e8 9e fb ff ff       	call   803942 <syscall>
  803da4:	83 c4 18             	add    $0x18,%esp
	return ;
  803da7:	90                   	nop
}
  803da8:	c9                   	leave  
  803da9:	c3                   	ret    

00803daa <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803daa:	55                   	push   %ebp
  803dab:	89 e5                	mov    %esp,%ebp
  803dad:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803dae:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803db1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803db4:	8b 55 0c             	mov    0xc(%ebp),%edx
  803db7:	8b 45 08             	mov    0x8(%ebp),%eax
  803dba:	6a 00                	push   $0x0
  803dbc:	53                   	push   %ebx
  803dbd:	51                   	push   %ecx
  803dbe:	52                   	push   %edx
  803dbf:	50                   	push   %eax
  803dc0:	6a 27                	push   $0x27
  803dc2:	e8 7b fb ff ff       	call   803942 <syscall>
  803dc7:	83 c4 18             	add    $0x18,%esp
}
  803dca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803dcd:	c9                   	leave  
  803dce:	c3                   	ret    

00803dcf <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803dcf:	55                   	push   %ebp
  803dd0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803dd2:	8b 55 0c             	mov    0xc(%ebp),%edx
  803dd5:	8b 45 08             	mov    0x8(%ebp),%eax
  803dd8:	6a 00                	push   $0x0
  803dda:	6a 00                	push   $0x0
  803ddc:	6a 00                	push   $0x0
  803dde:	52                   	push   %edx
  803ddf:	50                   	push   %eax
  803de0:	6a 28                	push   $0x28
  803de2:	e8 5b fb ff ff       	call   803942 <syscall>
  803de7:	83 c4 18             	add    $0x18,%esp
}
  803dea:	c9                   	leave  
  803deb:	c3                   	ret    

00803dec <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803dec:	55                   	push   %ebp
  803ded:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803def:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803df2:	8b 55 0c             	mov    0xc(%ebp),%edx
  803df5:	8b 45 08             	mov    0x8(%ebp),%eax
  803df8:	6a 00                	push   $0x0
  803dfa:	51                   	push   %ecx
  803dfb:	ff 75 10             	pushl  0x10(%ebp)
  803dfe:	52                   	push   %edx
  803dff:	50                   	push   %eax
  803e00:	6a 29                	push   $0x29
  803e02:	e8 3b fb ff ff       	call   803942 <syscall>
  803e07:	83 c4 18             	add    $0x18,%esp
}
  803e0a:	c9                   	leave  
  803e0b:	c3                   	ret    

00803e0c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803e0c:	55                   	push   %ebp
  803e0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803e0f:	6a 00                	push   $0x0
  803e11:	6a 00                	push   $0x0
  803e13:	ff 75 10             	pushl  0x10(%ebp)
  803e16:	ff 75 0c             	pushl  0xc(%ebp)
  803e19:	ff 75 08             	pushl  0x8(%ebp)
  803e1c:	6a 12                	push   $0x12
  803e1e:	e8 1f fb ff ff       	call   803942 <syscall>
  803e23:	83 c4 18             	add    $0x18,%esp
	return ;
  803e26:	90                   	nop
}
  803e27:	c9                   	leave  
  803e28:	c3                   	ret    

00803e29 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803e29:	55                   	push   %ebp
  803e2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803e2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  803e32:	6a 00                	push   $0x0
  803e34:	6a 00                	push   $0x0
  803e36:	6a 00                	push   $0x0
  803e38:	52                   	push   %edx
  803e39:	50                   	push   %eax
  803e3a:	6a 2a                	push   $0x2a
  803e3c:	e8 01 fb ff ff       	call   803942 <syscall>
  803e41:	83 c4 18             	add    $0x18,%esp
	return;
  803e44:	90                   	nop
}
  803e45:	c9                   	leave  
  803e46:	c3                   	ret    

00803e47 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803e47:	55                   	push   %ebp
  803e48:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803e4a:	6a 00                	push   $0x0
  803e4c:	6a 00                	push   $0x0
  803e4e:	6a 00                	push   $0x0
  803e50:	6a 00                	push   $0x0
  803e52:	6a 00                	push   $0x0
  803e54:	6a 2b                	push   $0x2b
  803e56:	e8 e7 fa ff ff       	call   803942 <syscall>
  803e5b:	83 c4 18             	add    $0x18,%esp
}
  803e5e:	c9                   	leave  
  803e5f:	c3                   	ret    

00803e60 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803e60:	55                   	push   %ebp
  803e61:	89 e5                	mov    %esp,%ebp
  803e63:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803e66:	83 ec 04             	sub    $0x4,%esp
  803e69:	68 78 5e 80 00       	push   $0x805e78
  803e6e:	68 0a 01 00 00       	push   $0x10a
  803e73:	68 88 5e 80 00       	push   $0x805e88
  803e78:	e8 39 e1 ff ff       	call   801fb6 <_panic>

00803e7d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803e7d:	55                   	push   %ebp
  803e7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803e80:	6a 00                	push   $0x0
  803e82:	6a 00                	push   $0x0
  803e84:	6a 00                	push   $0x0
  803e86:	ff 75 0c             	pushl  0xc(%ebp)
  803e89:	ff 75 08             	pushl  0x8(%ebp)
  803e8c:	6a 33                	push   $0x33
  803e8e:	e8 af fa ff ff       	call   803942 <syscall>
  803e93:	83 c4 18             	add    $0x18,%esp
	return;
  803e96:	90                   	nop
}
  803e97:	c9                   	leave  
  803e98:	c3                   	ret    

00803e99 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803e99:	55                   	push   %ebp
  803e9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803e9c:	6a 00                	push   $0x0
  803e9e:	6a 00                	push   $0x0
  803ea0:	6a 00                	push   $0x0
  803ea2:	ff 75 0c             	pushl  0xc(%ebp)
  803ea5:	ff 75 08             	pushl  0x8(%ebp)
  803ea8:	6a 34                	push   $0x34
  803eaa:	e8 93 fa ff ff       	call   803942 <syscall>
  803eaf:	83 c4 18             	add    $0x18,%esp
	return ;
  803eb2:	90                   	nop
}
  803eb3:	c9                   	leave  
  803eb4:	c3                   	ret    

00803eb5 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803eb5:	55                   	push   %ebp
  803eb6:	89 e5                	mov    %esp,%ebp
  803eb8:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ebb:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803ec2:	eb 36                	jmp    803efa <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ec4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ec7:	c1 e0 04             	shl    $0x4,%eax
  803eca:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ecf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ed5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ed8:	c1 e0 04             	shl    $0x4,%eax
  803edb:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803ee0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ee6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ee9:	c1 e0 04             	shl    $0x4,%eax
  803eec:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ef1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ef7:	ff 45 fc             	incl   -0x4(%ebp)
  803efa:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803efe:	7e c4                	jle    803ec4 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803f00:	90                   	nop
  803f01:	c9                   	leave  
  803f02:	c3                   	ret    

00803f03 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803f03:	55                   	push   %ebp
  803f04:	89 e5                	mov    %esp,%ebp
  803f06:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f09:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803f10:	eb 24                	jmp    803f36 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803f12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f15:	c1 e0 04             	shl    $0x4,%eax
  803f18:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f1d:	8b 00                	mov    (%eax),%eax
  803f1f:	83 ec 04             	sub    $0x4,%esp
  803f22:	50                   	push   %eax
  803f23:	ff 75 f4             	pushl  -0xc(%ebp)
  803f26:	68 98 5e 80 00       	push   $0x805e98
  803f2b:	e8 54 e3 ff ff       	call   802284 <cprintf>
  803f30:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f33:	ff 45 f4             	incl   -0xc(%ebp)
  803f36:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803f3a:	7e d6                	jle    803f12 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803f3c:	90                   	nop
  803f3d:	c9                   	leave  
  803f3e:	c3                   	ret    

00803f3f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803f3f:	55                   	push   %ebp
  803f40:	89 e5                	mov    %esp,%ebp
  803f42:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803f45:	8b 45 08             	mov    0x8(%ebp),%eax
  803f48:	83 e8 0a             	sub    $0xa,%eax
  803f4b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803f4e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f51:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803f54:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803f57:	8a 00                	mov    (%eax),%al
  803f59:	0f b6 c0             	movzbl %al,%eax
  803f5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803f5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f62:	ba 01 00 00 00       	mov    $0x1,%edx
  803f67:	88 c1                	mov    %al,%cl
  803f69:	d3 e2                	shl    %cl,%edx
  803f6b:	89 d0                	mov    %edx,%eax

}
  803f6d:	c9                   	leave  
  803f6e:	c3                   	ret    

00803f6f <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803f6f:	55                   	push   %ebp
  803f70:	89 e5                	mov    %esp,%ebp
  803f72:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803f75:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803f79:	75 0a                	jne    803f85 <alloc_block+0x16>
  803f7b:	b8 00 00 00 00       	mov    $0x0,%eax
  803f80:	e9 9e 04 00 00       	jmp    804423 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803f85:	8b 45 08             	mov    0x8(%ebp),%eax
  803f88:	83 c0 0a             	add    $0xa,%eax
  803f8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803f8e:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803f95:	eb 1e                	jmp    803fb5 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803f97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f9a:	ba 01 00 00 00       	mov    $0x1,%edx
  803f9f:	88 c1                	mov    %al,%cl
  803fa1:	d3 e2                	shl    %cl,%edx
  803fa3:	89 d0                	mov    %edx,%eax
  803fa5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803fa8:	72 08                	jb     803fb2 <alloc_block+0x43>
			level=i;
  803faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fad:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803fb0:	eb 09                	jmp    803fbb <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fb2:	ff 45 f0             	incl   -0x10(%ebp)
  803fb5:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803fb9:	7e dc                	jle    803f97 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803fbb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803fc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fc5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803fc8:	eb 23                	jmp    803fed <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803fca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fcd:	c1 e0 04             	shl    $0x4,%eax
  803fd0:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803fd5:	8b 00                	mov    (%eax),%eax
  803fd7:	85 c0                	test   %eax,%eax
  803fd9:	74 0f                	je     803fea <alloc_block+0x7b>
			found = 1;
  803fdb:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803fe2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fe5:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803fe8:	eb 09                	jmp    803ff3 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803fea:	ff 45 e4             	incl   -0x1c(%ebp)
  803fed:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803ff1:	7e d7                	jle    803fca <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803ff3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803ff7:	0f 85 4e 03 00 00    	jne    80434b <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803ffd:	e8 f7 f2 ff ff       	call   8032f9 <create_buddy_space>
  804002:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  804005:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  804009:	75 0a                	jne    804015 <alloc_block+0xa6>
  80400b:	b8 00 00 00 00       	mov    $0x0,%eax
  804010:	e9 0e 04 00 00       	jmp    804423 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  804015:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804018:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80401b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80401e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804021:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804024:	05 00 08 00 00       	add    $0x800,%eax
  804029:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80402c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80402f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  804032:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804035:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  804039:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80403c:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80403f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804042:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  804046:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804049:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80404c:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804050:	75 14                	jne    804066 <alloc_block+0xf7>
  804052:	83 ec 04             	sub    $0x4,%esp
  804055:	68 a8 5e 80 00       	push   $0x805ea8
  80405a:	6a 5a                	push   $0x5a
  80405c:	68 cb 5e 80 00       	push   $0x805ecb
  804061:	e8 50 df ff ff       	call   801fb6 <_panic>
  804066:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  80406c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80406f:	89 50 02             	mov    %edx,0x2(%eax)
  804072:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804075:	8b 40 02             	mov    0x2(%eax),%eax
  804078:	85 c0                	test   %eax,%eax
  80407a:	74 0d                	je     804089 <alloc_block+0x11a>
  80407c:	a1 90 63 b4 00       	mov    0xb46390,%eax
  804081:	8b 55 cc             	mov    -0x34(%ebp),%edx
  804084:	89 50 06             	mov    %edx,0x6(%eax)
  804087:	eb 08                	jmp    804091 <alloc_block+0x122>
  804089:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80408c:	a3 94 63 b4 00       	mov    %eax,0xb46394
  804091:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804094:	a3 90 63 b4 00       	mov    %eax,0xb46390
  804099:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80409c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040a3:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  8040a8:	40                   	inc    %eax
  8040a9:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8040ae:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8040b2:	75 14                	jne    8040c8 <alloc_block+0x159>
  8040b4:	83 ec 04             	sub    $0x4,%esp
  8040b7:	68 a8 5e 80 00       	push   $0x805ea8
  8040bc:	6a 5b                	push   $0x5b
  8040be:	68 cb 5e 80 00       	push   $0x805ecb
  8040c3:	e8 ee de ff ff       	call   801fb6 <_panic>
  8040c8:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  8040ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040d1:	89 50 02             	mov    %edx,0x2(%eax)
  8040d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040d7:	8b 40 02             	mov    0x2(%eax),%eax
  8040da:	85 c0                	test   %eax,%eax
  8040dc:	74 0d                	je     8040eb <alloc_block+0x17c>
  8040de:	a1 90 63 b4 00       	mov    0xb46390,%eax
  8040e3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8040e6:	89 50 06             	mov    %edx,0x6(%eax)
  8040e9:	eb 08                	jmp    8040f3 <alloc_block+0x184>
  8040eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040ee:	a3 94 63 b4 00       	mov    %eax,0xb46394
  8040f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040f6:	a3 90 63 b4 00       	mov    %eax,0xb46390
  8040fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040fe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804105:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  80410a:	40                   	inc    %eax
  80410b:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  804110:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  804117:	e9 2f 02 00 00       	jmp    80434b <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80411c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80411f:	c1 e0 04             	shl    $0x4,%eax
  804122:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804127:	8b 00                	mov    (%eax),%eax
  804129:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80412c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804130:	75 14                	jne    804146 <alloc_block+0x1d7>
  804132:	83 ec 04             	sub    $0x4,%esp
  804135:	68 e3 5e 80 00       	push   $0x805ee3
  80413a:	6a 62                	push   $0x62
  80413c:	68 cb 5e 80 00       	push   $0x805ecb
  804141:	e8 70 de ff ff       	call   801fb6 <_panic>
  804146:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804149:	8b 40 02             	mov    0x2(%eax),%eax
  80414c:	85 c0                	test   %eax,%eax
  80414e:	74 11                	je     804161 <alloc_block+0x1f2>
  804150:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804153:	8b 40 02             	mov    0x2(%eax),%eax
  804156:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804159:	8b 52 06             	mov    0x6(%edx),%edx
  80415c:	89 50 06             	mov    %edx,0x6(%eax)
  80415f:	eb 14                	jmp    804175 <alloc_block+0x206>
  804161:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804164:	8b 40 06             	mov    0x6(%eax),%eax
  804167:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80416a:	c1 e2 04             	shl    $0x4,%edx
  80416d:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804173:	89 02                	mov    %eax,(%edx)
  804175:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804178:	8b 40 06             	mov    0x6(%eax),%eax
  80417b:	85 c0                	test   %eax,%eax
  80417d:	74 11                	je     804190 <alloc_block+0x221>
  80417f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804182:	8b 40 06             	mov    0x6(%eax),%eax
  804185:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804188:	8b 52 02             	mov    0x2(%edx),%edx
  80418b:	89 50 02             	mov    %edx,0x2(%eax)
  80418e:	eb 14                	jmp    8041a4 <alloc_block+0x235>
  804190:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804193:	8b 40 02             	mov    0x2(%eax),%eax
  804196:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804199:	c1 e2 04             	shl    $0x4,%edx
  80419c:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8041a2:	89 02                	mov    %eax,(%edx)
  8041a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041a7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041ae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041b1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041bb:	c1 e0 04             	shl    $0x4,%eax
  8041be:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041c3:	8b 00                	mov    (%eax),%eax
  8041c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041cb:	c1 e0 04             	shl    $0x4,%eax
  8041ce:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041d3:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8041d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041d8:	48                   	dec    %eax
  8041d9:	ba 01 00 00 00       	mov    $0x1,%edx
  8041de:	88 c1                	mov    %al,%cl
  8041e0:	d3 e2                	shl    %cl,%edx
  8041e2:	89 d0                	mov    %edx,%eax
  8041e4:	89 c2                	mov    %eax,%edx
  8041e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041e9:	31 d0                	xor    %edx,%eax
  8041eb:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8041ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8041f1:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8041f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041fa:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041fd:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8041ff:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804202:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804206:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804209:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80420d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804210:	8d 50 ff             	lea    -0x1(%eax),%edx
  804213:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804216:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804218:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80421c:	75 14                	jne    804232 <alloc_block+0x2c3>
  80421e:	83 ec 04             	sub    $0x4,%esp
  804221:	68 a8 5e 80 00       	push   $0x805ea8
  804226:	6a 69                	push   $0x69
  804228:	68 cb 5e 80 00       	push   $0x805ecb
  80422d:	e8 84 dd ff ff       	call   801fb6 <_panic>
  804232:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804235:	48                   	dec    %eax
  804236:	c1 e0 04             	shl    $0x4,%eax
  804239:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80423e:	8b 10                	mov    (%eax),%edx
  804240:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804243:	89 50 02             	mov    %edx,0x2(%eax)
  804246:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804249:	8b 40 02             	mov    0x2(%eax),%eax
  80424c:	85 c0                	test   %eax,%eax
  80424e:	74 16                	je     804266 <alloc_block+0x2f7>
  804250:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804253:	48                   	dec    %eax
  804254:	c1 e0 04             	shl    $0x4,%eax
  804257:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80425c:	8b 00                	mov    (%eax),%eax
  80425e:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804261:	89 50 06             	mov    %edx,0x6(%eax)
  804264:	eb 12                	jmp    804278 <alloc_block+0x309>
  804266:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804269:	48                   	dec    %eax
  80426a:	c1 e0 04             	shl    $0x4,%eax
  80426d:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804273:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804276:	89 02                	mov    %eax,(%edx)
  804278:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80427b:	48                   	dec    %eax
  80427c:	c1 e0 04             	shl    $0x4,%eax
  80427f:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804285:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804288:	89 02                	mov    %eax,(%edx)
  80428a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80428d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804294:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804297:	48                   	dec    %eax
  804298:	89 c2                	mov    %eax,%edx
  80429a:	c1 e2 04             	shl    $0x4,%edx
  80429d:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042a3:	8b 12                	mov    (%edx),%edx
  8042a5:	42                   	inc    %edx
  8042a6:	c1 e0 04             	shl    $0x4,%eax
  8042a9:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042ae:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8042b0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8042b4:	75 14                	jne    8042ca <alloc_block+0x35b>
  8042b6:	83 ec 04             	sub    $0x4,%esp
  8042b9:	68 a8 5e 80 00       	push   $0x805ea8
  8042be:	6a 6a                	push   $0x6a
  8042c0:	68 cb 5e 80 00       	push   $0x805ecb
  8042c5:	e8 ec dc ff ff       	call   801fb6 <_panic>
  8042ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042cd:	48                   	dec    %eax
  8042ce:	c1 e0 04             	shl    $0x4,%eax
  8042d1:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8042d6:	8b 10                	mov    (%eax),%edx
  8042d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042db:	89 50 02             	mov    %edx,0x2(%eax)
  8042de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042e1:	8b 40 02             	mov    0x2(%eax),%eax
  8042e4:	85 c0                	test   %eax,%eax
  8042e6:	74 16                	je     8042fe <alloc_block+0x38f>
  8042e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042eb:	48                   	dec    %eax
  8042ec:	c1 e0 04             	shl    $0x4,%eax
  8042ef:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8042f4:	8b 00                	mov    (%eax),%eax
  8042f6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8042f9:	89 50 06             	mov    %edx,0x6(%eax)
  8042fc:	eb 12                	jmp    804310 <alloc_block+0x3a1>
  8042fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804301:	48                   	dec    %eax
  804302:	c1 e0 04             	shl    $0x4,%eax
  804305:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80430b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80430e:	89 02                	mov    %eax,(%edx)
  804310:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804313:	48                   	dec    %eax
  804314:	c1 e0 04             	shl    $0x4,%eax
  804317:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80431d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804320:	89 02                	mov    %eax,(%edx)
  804322:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804325:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80432c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80432f:	48                   	dec    %eax
  804330:	89 c2                	mov    %eax,%edx
  804332:	c1 e2 04             	shl    $0x4,%edx
  804335:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80433b:	8b 12                	mov    (%edx),%edx
  80433d:	42                   	inc    %edx
  80433e:	c1 e0 04             	shl    $0x4,%eax
  804341:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804346:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804348:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80434b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80434e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804351:	0f 87 c5 fd ff ff    	ja     80411c <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804357:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80435a:	c1 e0 04             	shl    $0x4,%eax
  80435d:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804362:	8b 00                	mov    (%eax),%eax
  804364:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804367:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80436b:	75 14                	jne    804381 <alloc_block+0x412>
  80436d:	83 ec 04             	sub    $0x4,%esp
  804370:	68 e3 5e 80 00       	push   $0x805ee3
  804375:	6a 6e                	push   $0x6e
  804377:	68 cb 5e 80 00       	push   $0x805ecb
  80437c:	e8 35 dc ff ff       	call   801fb6 <_panic>
  804381:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804384:	8b 40 02             	mov    0x2(%eax),%eax
  804387:	85 c0                	test   %eax,%eax
  804389:	74 11                	je     80439c <alloc_block+0x42d>
  80438b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80438e:	8b 40 02             	mov    0x2(%eax),%eax
  804391:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804394:	8b 52 06             	mov    0x6(%edx),%edx
  804397:	89 50 06             	mov    %edx,0x6(%eax)
  80439a:	eb 14                	jmp    8043b0 <alloc_block+0x441>
  80439c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80439f:	8b 40 06             	mov    0x6(%eax),%eax
  8043a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043a5:	c1 e2 04             	shl    $0x4,%edx
  8043a8:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8043ae:	89 02                	mov    %eax,(%edx)
  8043b0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043b3:	8b 40 06             	mov    0x6(%eax),%eax
  8043b6:	85 c0                	test   %eax,%eax
  8043b8:	74 11                	je     8043cb <alloc_block+0x45c>
  8043ba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043bd:	8b 40 06             	mov    0x6(%eax),%eax
  8043c0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043c3:	8b 52 02             	mov    0x2(%edx),%edx
  8043c6:	89 50 02             	mov    %edx,0x2(%eax)
  8043c9:	eb 14                	jmp    8043df <alloc_block+0x470>
  8043cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043ce:	8b 40 02             	mov    0x2(%eax),%eax
  8043d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043d4:	c1 e2 04             	shl    $0x4,%edx
  8043d7:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8043dd:	89 02                	mov    %eax,(%edx)
  8043df:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043e2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043ec:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043f6:	c1 e0 04             	shl    $0x4,%eax
  8043f9:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8043fe:	8b 00                	mov    (%eax),%eax
  804400:	8d 50 ff             	lea    -0x1(%eax),%edx
  804403:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804406:	c1 e0 04             	shl    $0x4,%eax
  804409:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80440e:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804410:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804413:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804417:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80441a:	83 c0 0a             	add    $0xa,%eax
  80441d:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804420:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804423:	c9                   	leave  
  804424:	c3                   	ret    

00804425 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804425:	55                   	push   %ebp
  804426:	89 e5                	mov    %esp,%ebp
  804428:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80442b:	8b 45 08             	mov    0x8(%ebp),%eax
  80442e:	83 e8 0a             	sub    $0xa,%eax
  804431:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804437:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80443a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80443d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804441:	e9 1a 01 00 00       	jmp    804560 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804446:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804449:	83 c0 0a             	add    $0xa,%eax
  80444c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80444f:	ff 75 ec             	pushl  -0x14(%ebp)
  804452:	e8 e8 fa ff ff       	call   803f3f <get_block_size>
  804457:	83 c4 04             	add    $0x4,%esp
  80445a:	33 45 f4             	xor    -0xc(%ebp),%eax
  80445d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804460:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804463:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804466:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804469:	8a 40 01             	mov    0x1(%eax),%al
  80446c:	3c 01                	cmp    $0x1,%al
  80446e:	0f 85 f9 00 00 00    	jne    80456d <free_block+0x148>
  804474:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804477:	8a 10                	mov    (%eax),%dl
  804479:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80447c:	8a 00                	mov    (%eax),%al
  80447e:	38 c2                	cmp    %al,%dl
  804480:	0f 85 e7 00 00 00    	jne    80456d <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804486:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804489:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80448c:	73 06                	jae    804494 <free_block+0x6f>
  80448e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804491:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804494:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804498:	75 17                	jne    8044b1 <free_block+0x8c>
  80449a:	83 ec 04             	sub    $0x4,%esp
  80449d:	68 e3 5e 80 00       	push   $0x805ee3
  8044a2:	68 83 00 00 00       	push   $0x83
  8044a7:	68 cb 5e 80 00       	push   $0x805ecb
  8044ac:	e8 05 db ff ff       	call   801fb6 <_panic>
  8044b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044b4:	8b 40 02             	mov    0x2(%eax),%eax
  8044b7:	85 c0                	test   %eax,%eax
  8044b9:	74 11                	je     8044cc <free_block+0xa7>
  8044bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044be:	8b 40 02             	mov    0x2(%eax),%eax
  8044c1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8044c4:	8b 52 06             	mov    0x6(%edx),%edx
  8044c7:	89 50 06             	mov    %edx,0x6(%eax)
  8044ca:	eb 19                	jmp    8044e5 <free_block+0xc0>
  8044cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044cf:	8a 00                	mov    (%eax),%al
  8044d1:	0f b6 d0             	movzbl %al,%edx
  8044d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044d7:	8b 40 06             	mov    0x6(%eax),%eax
  8044da:	c1 e2 04             	shl    $0x4,%edx
  8044dd:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8044e3:	89 02                	mov    %eax,(%edx)
  8044e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044e8:	8b 40 06             	mov    0x6(%eax),%eax
  8044eb:	85 c0                	test   %eax,%eax
  8044ed:	74 11                	je     804500 <free_block+0xdb>
  8044ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044f2:	8b 40 06             	mov    0x6(%eax),%eax
  8044f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8044f8:	8b 52 02             	mov    0x2(%edx),%edx
  8044fb:	89 50 02             	mov    %edx,0x2(%eax)
  8044fe:	eb 19                	jmp    804519 <free_block+0xf4>
  804500:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804503:	8a 00                	mov    (%eax),%al
  804505:	0f b6 d0             	movzbl %al,%edx
  804508:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80450b:	8b 40 02             	mov    0x2(%eax),%eax
  80450e:	c1 e2 04             	shl    $0x4,%edx
  804511:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804517:	89 02                	mov    %eax,(%edx)
  804519:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80451c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804523:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804526:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80452d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804530:	8a 00                	mov    (%eax),%al
  804532:	0f b6 c0             	movzbl %al,%eax
  804535:	89 c2                	mov    %eax,%edx
  804537:	c1 e2 04             	shl    $0x4,%edx
  80453a:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804540:	8b 12                	mov    (%edx),%edx
  804542:	4a                   	dec    %edx
  804543:	c1 e0 04             	shl    $0x4,%eax
  804546:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80454b:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80454d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804550:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804553:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804556:	8a 00                	mov    (%eax),%al
  804558:	8d 50 01             	lea    0x1(%eax),%edx
  80455b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80455e:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804560:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804563:	8a 00                	mov    (%eax),%al
  804565:	3c 0b                	cmp    $0xb,%al
  804567:	0f 86 d9 fe ff ff    	jbe    804446 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80456d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804570:	8a 00                	mov    (%eax),%al
  804572:	3c 0b                	cmp    $0xb,%al
  804574:	76 1c                	jbe    804592 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804579:	83 c0 0a             	add    $0xa,%eax
  80457c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80457f:	83 ec 0c             	sub    $0xc,%esp
  804582:	ff 75 e0             	pushl  -0x20(%ebp)
  804585:	e8 b9 ed ff ff       	call   803343 <delete_buddy_space>
  80458a:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80458d:	e9 af 00 00 00       	jmp    804641 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804592:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804596:	75 17                	jne    8045af <free_block+0x18a>
  804598:	83 ec 04             	sub    $0x4,%esp
  80459b:	68 a8 5e 80 00       	push   $0x805ea8
  8045a0:	68 8d 00 00 00       	push   $0x8d
  8045a5:	68 cb 5e 80 00       	push   $0x805ecb
  8045aa:	e8 07 da ff ff       	call   801fb6 <_panic>
  8045af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045b2:	8a 00                	mov    (%eax),%al
  8045b4:	0f b6 c0             	movzbl %al,%eax
  8045b7:	c1 e0 04             	shl    $0x4,%eax
  8045ba:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8045bf:	8b 10                	mov    (%eax),%edx
  8045c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045c4:	89 50 02             	mov    %edx,0x2(%eax)
  8045c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045ca:	8b 40 02             	mov    0x2(%eax),%eax
  8045cd:	85 c0                	test   %eax,%eax
  8045cf:	74 1a                	je     8045eb <free_block+0x1c6>
  8045d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045d4:	8a 00                	mov    (%eax),%al
  8045d6:	0f b6 c0             	movzbl %al,%eax
  8045d9:	c1 e0 04             	shl    $0x4,%eax
  8045dc:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8045e1:	8b 00                	mov    (%eax),%eax
  8045e3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8045e6:	89 50 06             	mov    %edx,0x6(%eax)
  8045e9:	eb 16                	jmp    804601 <free_block+0x1dc>
  8045eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045ee:	8a 00                	mov    (%eax),%al
  8045f0:	0f b6 c0             	movzbl %al,%eax
  8045f3:	c1 e0 04             	shl    $0x4,%eax
  8045f6:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8045fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045ff:	89 02                	mov    %eax,(%edx)
  804601:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804604:	8a 00                	mov    (%eax),%al
  804606:	0f b6 c0             	movzbl %al,%eax
  804609:	c1 e0 04             	shl    $0x4,%eax
  80460c:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804612:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804615:	89 02                	mov    %eax,(%edx)
  804617:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80461a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804621:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804624:	8a 00                	mov    (%eax),%al
  804626:	0f b6 c0             	movzbl %al,%eax
  804629:	89 c2                	mov    %eax,%edx
  80462b:	c1 e2 04             	shl    $0x4,%edx
  80462e:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804634:	8b 12                	mov    (%edx),%edx
  804636:	42                   	inc    %edx
  804637:	c1 e0 04             	shl    $0x4,%eax
  80463a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80463f:	89 10                	mov    %edx,(%eax)
}
  804641:	90                   	nop
  804642:	c9                   	leave  
  804643:	c3                   	ret    

00804644 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804644:	55                   	push   %ebp
  804645:	89 e5                	mov    %esp,%ebp
  804647:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80464a:	83 ec 04             	sub    $0x4,%esp
  80464d:	68 04 5f 80 00       	push   $0x805f04
  804652:	68 9c 00 00 00       	push   $0x9c
  804657:	68 cb 5e 80 00       	push   $0x805ecb
  80465c:	e8 55 d9 ff ff       	call   801fb6 <_panic>
  804661:	66 90                	xchg   %ax,%ax
  804663:	90                   	nop

00804664 <__udivdi3>:
  804664:	55                   	push   %ebp
  804665:	57                   	push   %edi
  804666:	56                   	push   %esi
  804667:	53                   	push   %ebx
  804668:	83 ec 1c             	sub    $0x1c,%esp
  80466b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80466f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804673:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804677:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80467b:	89 ca                	mov    %ecx,%edx
  80467d:	89 f8                	mov    %edi,%eax
  80467f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804683:	85 f6                	test   %esi,%esi
  804685:	75 2d                	jne    8046b4 <__udivdi3+0x50>
  804687:	39 cf                	cmp    %ecx,%edi
  804689:	77 65                	ja     8046f0 <__udivdi3+0x8c>
  80468b:	89 fd                	mov    %edi,%ebp
  80468d:	85 ff                	test   %edi,%edi
  80468f:	75 0b                	jne    80469c <__udivdi3+0x38>
  804691:	b8 01 00 00 00       	mov    $0x1,%eax
  804696:	31 d2                	xor    %edx,%edx
  804698:	f7 f7                	div    %edi
  80469a:	89 c5                	mov    %eax,%ebp
  80469c:	31 d2                	xor    %edx,%edx
  80469e:	89 c8                	mov    %ecx,%eax
  8046a0:	f7 f5                	div    %ebp
  8046a2:	89 c1                	mov    %eax,%ecx
  8046a4:	89 d8                	mov    %ebx,%eax
  8046a6:	f7 f5                	div    %ebp
  8046a8:	89 cf                	mov    %ecx,%edi
  8046aa:	89 fa                	mov    %edi,%edx
  8046ac:	83 c4 1c             	add    $0x1c,%esp
  8046af:	5b                   	pop    %ebx
  8046b0:	5e                   	pop    %esi
  8046b1:	5f                   	pop    %edi
  8046b2:	5d                   	pop    %ebp
  8046b3:	c3                   	ret    
  8046b4:	39 ce                	cmp    %ecx,%esi
  8046b6:	77 28                	ja     8046e0 <__udivdi3+0x7c>
  8046b8:	0f bd fe             	bsr    %esi,%edi
  8046bb:	83 f7 1f             	xor    $0x1f,%edi
  8046be:	75 40                	jne    804700 <__udivdi3+0x9c>
  8046c0:	39 ce                	cmp    %ecx,%esi
  8046c2:	72 0a                	jb     8046ce <__udivdi3+0x6a>
  8046c4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8046c8:	0f 87 9e 00 00 00    	ja     80476c <__udivdi3+0x108>
  8046ce:	b8 01 00 00 00       	mov    $0x1,%eax
  8046d3:	89 fa                	mov    %edi,%edx
  8046d5:	83 c4 1c             	add    $0x1c,%esp
  8046d8:	5b                   	pop    %ebx
  8046d9:	5e                   	pop    %esi
  8046da:	5f                   	pop    %edi
  8046db:	5d                   	pop    %ebp
  8046dc:	c3                   	ret    
  8046dd:	8d 76 00             	lea    0x0(%esi),%esi
  8046e0:	31 ff                	xor    %edi,%edi
  8046e2:	31 c0                	xor    %eax,%eax
  8046e4:	89 fa                	mov    %edi,%edx
  8046e6:	83 c4 1c             	add    $0x1c,%esp
  8046e9:	5b                   	pop    %ebx
  8046ea:	5e                   	pop    %esi
  8046eb:	5f                   	pop    %edi
  8046ec:	5d                   	pop    %ebp
  8046ed:	c3                   	ret    
  8046ee:	66 90                	xchg   %ax,%ax
  8046f0:	89 d8                	mov    %ebx,%eax
  8046f2:	f7 f7                	div    %edi
  8046f4:	31 ff                	xor    %edi,%edi
  8046f6:	89 fa                	mov    %edi,%edx
  8046f8:	83 c4 1c             	add    $0x1c,%esp
  8046fb:	5b                   	pop    %ebx
  8046fc:	5e                   	pop    %esi
  8046fd:	5f                   	pop    %edi
  8046fe:	5d                   	pop    %ebp
  8046ff:	c3                   	ret    
  804700:	bd 20 00 00 00       	mov    $0x20,%ebp
  804705:	89 eb                	mov    %ebp,%ebx
  804707:	29 fb                	sub    %edi,%ebx
  804709:	89 f9                	mov    %edi,%ecx
  80470b:	d3 e6                	shl    %cl,%esi
  80470d:	89 c5                	mov    %eax,%ebp
  80470f:	88 d9                	mov    %bl,%cl
  804711:	d3 ed                	shr    %cl,%ebp
  804713:	89 e9                	mov    %ebp,%ecx
  804715:	09 f1                	or     %esi,%ecx
  804717:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80471b:	89 f9                	mov    %edi,%ecx
  80471d:	d3 e0                	shl    %cl,%eax
  80471f:	89 c5                	mov    %eax,%ebp
  804721:	89 d6                	mov    %edx,%esi
  804723:	88 d9                	mov    %bl,%cl
  804725:	d3 ee                	shr    %cl,%esi
  804727:	89 f9                	mov    %edi,%ecx
  804729:	d3 e2                	shl    %cl,%edx
  80472b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80472f:	88 d9                	mov    %bl,%cl
  804731:	d3 e8                	shr    %cl,%eax
  804733:	09 c2                	or     %eax,%edx
  804735:	89 d0                	mov    %edx,%eax
  804737:	89 f2                	mov    %esi,%edx
  804739:	f7 74 24 0c          	divl   0xc(%esp)
  80473d:	89 d6                	mov    %edx,%esi
  80473f:	89 c3                	mov    %eax,%ebx
  804741:	f7 e5                	mul    %ebp
  804743:	39 d6                	cmp    %edx,%esi
  804745:	72 19                	jb     804760 <__udivdi3+0xfc>
  804747:	74 0b                	je     804754 <__udivdi3+0xf0>
  804749:	89 d8                	mov    %ebx,%eax
  80474b:	31 ff                	xor    %edi,%edi
  80474d:	e9 58 ff ff ff       	jmp    8046aa <__udivdi3+0x46>
  804752:	66 90                	xchg   %ax,%ax
  804754:	8b 54 24 08          	mov    0x8(%esp),%edx
  804758:	89 f9                	mov    %edi,%ecx
  80475a:	d3 e2                	shl    %cl,%edx
  80475c:	39 c2                	cmp    %eax,%edx
  80475e:	73 e9                	jae    804749 <__udivdi3+0xe5>
  804760:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804763:	31 ff                	xor    %edi,%edi
  804765:	e9 40 ff ff ff       	jmp    8046aa <__udivdi3+0x46>
  80476a:	66 90                	xchg   %ax,%ax
  80476c:	31 c0                	xor    %eax,%eax
  80476e:	e9 37 ff ff ff       	jmp    8046aa <__udivdi3+0x46>
  804773:	90                   	nop

00804774 <__umoddi3>:
  804774:	55                   	push   %ebp
  804775:	57                   	push   %edi
  804776:	56                   	push   %esi
  804777:	53                   	push   %ebx
  804778:	83 ec 1c             	sub    $0x1c,%esp
  80477b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80477f:	8b 74 24 34          	mov    0x34(%esp),%esi
  804783:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804787:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80478b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80478f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804793:	89 f3                	mov    %esi,%ebx
  804795:	89 fa                	mov    %edi,%edx
  804797:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80479b:	89 34 24             	mov    %esi,(%esp)
  80479e:	85 c0                	test   %eax,%eax
  8047a0:	75 1a                	jne    8047bc <__umoddi3+0x48>
  8047a2:	39 f7                	cmp    %esi,%edi
  8047a4:	0f 86 a2 00 00 00    	jbe    80484c <__umoddi3+0xd8>
  8047aa:	89 c8                	mov    %ecx,%eax
  8047ac:	89 f2                	mov    %esi,%edx
  8047ae:	f7 f7                	div    %edi
  8047b0:	89 d0                	mov    %edx,%eax
  8047b2:	31 d2                	xor    %edx,%edx
  8047b4:	83 c4 1c             	add    $0x1c,%esp
  8047b7:	5b                   	pop    %ebx
  8047b8:	5e                   	pop    %esi
  8047b9:	5f                   	pop    %edi
  8047ba:	5d                   	pop    %ebp
  8047bb:	c3                   	ret    
  8047bc:	39 f0                	cmp    %esi,%eax
  8047be:	0f 87 ac 00 00 00    	ja     804870 <__umoddi3+0xfc>
  8047c4:	0f bd e8             	bsr    %eax,%ebp
  8047c7:	83 f5 1f             	xor    $0x1f,%ebp
  8047ca:	0f 84 ac 00 00 00    	je     80487c <__umoddi3+0x108>
  8047d0:	bf 20 00 00 00       	mov    $0x20,%edi
  8047d5:	29 ef                	sub    %ebp,%edi
  8047d7:	89 fe                	mov    %edi,%esi
  8047d9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8047dd:	89 e9                	mov    %ebp,%ecx
  8047df:	d3 e0                	shl    %cl,%eax
  8047e1:	89 d7                	mov    %edx,%edi
  8047e3:	89 f1                	mov    %esi,%ecx
  8047e5:	d3 ef                	shr    %cl,%edi
  8047e7:	09 c7                	or     %eax,%edi
  8047e9:	89 e9                	mov    %ebp,%ecx
  8047eb:	d3 e2                	shl    %cl,%edx
  8047ed:	89 14 24             	mov    %edx,(%esp)
  8047f0:	89 d8                	mov    %ebx,%eax
  8047f2:	d3 e0                	shl    %cl,%eax
  8047f4:	89 c2                	mov    %eax,%edx
  8047f6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8047fa:	d3 e0                	shl    %cl,%eax
  8047fc:	89 44 24 04          	mov    %eax,0x4(%esp)
  804800:	8b 44 24 08          	mov    0x8(%esp),%eax
  804804:	89 f1                	mov    %esi,%ecx
  804806:	d3 e8                	shr    %cl,%eax
  804808:	09 d0                	or     %edx,%eax
  80480a:	d3 eb                	shr    %cl,%ebx
  80480c:	89 da                	mov    %ebx,%edx
  80480e:	f7 f7                	div    %edi
  804810:	89 d3                	mov    %edx,%ebx
  804812:	f7 24 24             	mull   (%esp)
  804815:	89 c6                	mov    %eax,%esi
  804817:	89 d1                	mov    %edx,%ecx
  804819:	39 d3                	cmp    %edx,%ebx
  80481b:	0f 82 87 00 00 00    	jb     8048a8 <__umoddi3+0x134>
  804821:	0f 84 91 00 00 00    	je     8048b8 <__umoddi3+0x144>
  804827:	8b 54 24 04          	mov    0x4(%esp),%edx
  80482b:	29 f2                	sub    %esi,%edx
  80482d:	19 cb                	sbb    %ecx,%ebx
  80482f:	89 d8                	mov    %ebx,%eax
  804831:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804835:	d3 e0                	shl    %cl,%eax
  804837:	89 e9                	mov    %ebp,%ecx
  804839:	d3 ea                	shr    %cl,%edx
  80483b:	09 d0                	or     %edx,%eax
  80483d:	89 e9                	mov    %ebp,%ecx
  80483f:	d3 eb                	shr    %cl,%ebx
  804841:	89 da                	mov    %ebx,%edx
  804843:	83 c4 1c             	add    $0x1c,%esp
  804846:	5b                   	pop    %ebx
  804847:	5e                   	pop    %esi
  804848:	5f                   	pop    %edi
  804849:	5d                   	pop    %ebp
  80484a:	c3                   	ret    
  80484b:	90                   	nop
  80484c:	89 fd                	mov    %edi,%ebp
  80484e:	85 ff                	test   %edi,%edi
  804850:	75 0b                	jne    80485d <__umoddi3+0xe9>
  804852:	b8 01 00 00 00       	mov    $0x1,%eax
  804857:	31 d2                	xor    %edx,%edx
  804859:	f7 f7                	div    %edi
  80485b:	89 c5                	mov    %eax,%ebp
  80485d:	89 f0                	mov    %esi,%eax
  80485f:	31 d2                	xor    %edx,%edx
  804861:	f7 f5                	div    %ebp
  804863:	89 c8                	mov    %ecx,%eax
  804865:	f7 f5                	div    %ebp
  804867:	89 d0                	mov    %edx,%eax
  804869:	e9 44 ff ff ff       	jmp    8047b2 <__umoddi3+0x3e>
  80486e:	66 90                	xchg   %ax,%ax
  804870:	89 c8                	mov    %ecx,%eax
  804872:	89 f2                	mov    %esi,%edx
  804874:	83 c4 1c             	add    $0x1c,%esp
  804877:	5b                   	pop    %ebx
  804878:	5e                   	pop    %esi
  804879:	5f                   	pop    %edi
  80487a:	5d                   	pop    %ebp
  80487b:	c3                   	ret    
  80487c:	3b 04 24             	cmp    (%esp),%eax
  80487f:	72 06                	jb     804887 <__umoddi3+0x113>
  804881:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804885:	77 0f                	ja     804896 <__umoddi3+0x122>
  804887:	89 f2                	mov    %esi,%edx
  804889:	29 f9                	sub    %edi,%ecx
  80488b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80488f:	89 14 24             	mov    %edx,(%esp)
  804892:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804896:	8b 44 24 04          	mov    0x4(%esp),%eax
  80489a:	8b 14 24             	mov    (%esp),%edx
  80489d:	83 c4 1c             	add    $0x1c,%esp
  8048a0:	5b                   	pop    %ebx
  8048a1:	5e                   	pop    %esi
  8048a2:	5f                   	pop    %edi
  8048a3:	5d                   	pop    %ebp
  8048a4:	c3                   	ret    
  8048a5:	8d 76 00             	lea    0x0(%esi),%esi
  8048a8:	2b 04 24             	sub    (%esp),%eax
  8048ab:	19 fa                	sbb    %edi,%edx
  8048ad:	89 d1                	mov    %edx,%ecx
  8048af:	89 c6                	mov    %eax,%esi
  8048b1:	e9 71 ff ff ff       	jmp    804827 <__umoddi3+0xb3>
  8048b6:	66 90                	xchg   %ax,%ax
  8048b8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8048bc:	72 ea                	jb     8048a8 <__umoddi3+0x134>
  8048be:	89 d9                	mov    %ebx,%ecx
  8048c0:	e9 62 ff ff ff       	jmp    804827 <__umoddi3+0xb3>
