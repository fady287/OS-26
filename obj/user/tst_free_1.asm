
obj/user/tst_free_1:     file format elf32-i386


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
  800031:	e8 4c 1a 00 00       	call   801a82 <libmain>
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
  800067:	e8 ef 37 00 00       	call   80385b <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 32 38 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 09 30 00 00       	call   8030d0 <malloc>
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
  8000df:	e8 77 37 00 00       	call   80385b <sys_calculate_free_frames>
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
  800125:	68 40 4b 80 00       	push   $0x804b40
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 c9 1e 00 00       	call   801ffa <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 6d 37 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 bc 4b 80 00       	push   $0x804bbc
  800150:	6a 0c                	push   $0xc
  800152:	e8 a3 1e 00 00       	call   801ffa <cprintf_colored>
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
  800174:	e8 e2 36 00 00       	call   80385b <sys_calculate_free_frames>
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
  8001b9:	e8 9d 36 00 00       	call   80385b <sys_calculate_free_frames>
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
  8001f8:	68 34 4c 80 00       	push   $0x804c34
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 f6 1d 00 00       	call   801ffa <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 9a 36 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 c0 4c 80 00       	push   $0x804cc0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 c9 1d 00 00       	call   801ffa <cprintf_colored>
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
  800270:	e8 71 39 00 00       	call   803be6 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 38 4d 80 00       	push   $0x804d38
  80028f:	6a 0c                	push   $0xc
  800291:	e8 64 1d 00 00       	call   801ffa <cprintf_colored>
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
  8002ae:	e8 a8 35 00 00       	call   80385b <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 eb 35 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 49 30 00 00       	call   80331a <free>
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
  8002fc:	e8 a5 35 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 70 4d 80 00       	push   $0x804d70
  800318:	6a 0c                	push   $0xc
  80031a:	e8 db 1c 00 00       	call   801ffa <cprintf_colored>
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
  8003b4:	68 bc 4d 80 00       	push   $0x804dbc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 3a 1c 00 00       	call   801ffa <cprintf_colored>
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
  8003d8:	e8 09 38 00 00       	call   803be6 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 f8 4d 80 00       	push   $0x804df8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 fc 1b 00 00       	call   801ffa <cprintf_colored>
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
  800414:	68 30 4e 80 00       	push   $0x804e30
  800419:	6a 03                	push   $0x3
  80041b:	e8 da 1b 00 00       	call   801ffa <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 a3 2c 00 00       	call   8030d0 <malloc>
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
  800479:	68 7c 4e 80 00       	push   $0x804e7c
  80047e:	6a 03                	push   $0x3
  800480:	e8 75 1b 00 00       	call   801ffa <cprintf_colored>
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
  800542:	68 ac 4e 80 00       	push   $0x804eac
  800547:	6a 0c                	push   $0xc
  800549:	e8 ac 1a 00 00       	call   801ffa <cprintf_colored>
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
  80061c:	68 ac 4e 80 00       	push   $0x804eac
  800621:	6a 0c                	push   $0xc
  800623:	e8 d2 19 00 00       	call   801ffa <cprintf_colored>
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
  8006f6:	68 ac 4e 80 00       	push   $0x804eac
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 f8 18 00 00       	call   801ffa <cprintf_colored>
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
  8007d0:	68 ac 4e 80 00       	push   $0x804eac
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 1e 18 00 00       	call   801ffa <cprintf_colored>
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
  8008aa:	68 ac 4e 80 00       	push   $0x804eac
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 44 17 00 00       	call   801ffa <cprintf_colored>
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
  800984:	68 ac 4e 80 00       	push   $0x804eac
  800989:	6a 0c                	push   $0xc
  80098b:	e8 6a 16 00 00       	call   801ffa <cprintf_colored>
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
  800a82:	68 ac 4e 80 00       	push   $0x804eac
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 6c 15 00 00       	call   801ffa <cprintf_colored>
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
  800b80:	68 ac 4e 80 00       	push   $0x804eac
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 6e 14 00 00       	call   801ffa <cprintf_colored>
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
  800c7e:	68 ac 4e 80 00       	push   $0x804eac
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 70 13 00 00       	call   801ffa <cprintf_colored>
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
  800d7c:	68 ac 4e 80 00       	push   $0x804eac
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 72 12 00 00       	call   801ffa <cprintf_colored>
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
  800e69:	68 ac 4e 80 00       	push   $0x804eac
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 85 11 00 00       	call   801ffa <cprintf_colored>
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
  800f56:	68 ac 4e 80 00       	push   $0x804eac
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 98 10 00 00       	call   801ffa <cprintf_colored>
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
  801043:	68 ac 4e 80 00       	push   $0x804eac
  801048:	6a 0c                	push   $0xc
  80104a:	e8 ab 0f 00 00       	call   801ffa <cprintf_colored>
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
  801066:	68 fe 4e 80 00       	push   $0x804efe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 88 0f 00 00       	call   801ffa <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 d0 27 00 00       	call   80385b <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 10 28 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 0a 20 00 00       	call   8030d0 <malloc>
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
  8010f0:	68 1c 4f 80 00       	push   $0x804f1c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 fe 0e 00 00       	call   801ffa <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a2 27 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 58 4f 80 00       	push   $0x804f58
  801121:	6a 0c                	push   $0xc
  801123:	e8 d2 0e 00 00       	call   801ffa <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 2b 27 00 00       	call   80385b <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 c8 4f 80 00       	push   $0x804fc8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 a6 0e 00 00       	call   801ffa <cprintf_colored>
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
  80117e:	e8 4d 1f 00 00       	call   8030d0 <malloc>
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
  801225:	68 10 50 80 00       	push   $0x805010
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 c9 0d 00 00       	call   801ffa <cprintf_colored>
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
  801256:	e8 8b 29 00 00       	call   803be6 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 70 50 80 00       	push   $0x805070
  801275:	6a 0c                	push   $0xc
  801277:	e8 7e 0d 00 00       	call   801ffa <cprintf_colored>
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
  801297:	e8 f8 15 00 00       	call   802894 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 9f 25 00 00       	call   80385b <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e2 25 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 b4 50 80 00       	push   $0x8050b4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 08 0d 00 00       	call   801ffa <cprintf_colored>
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
  801339:	68 ec 50 80 00       	push   $0x8050ec
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 0b 51 80 00       	push   $0x80510b
  801348:	e8 b2 09 00 00       	call   801cff <_panic>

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
  801391:	68 28 51 80 00       	push   $0x805128
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 0b 51 80 00       	push   $0x80510b
  8013a0:	e8 5a 09 00 00       	call   801cff <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 48 51 80 00       	push   $0x805148
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 46 0c 00 00       	call   801ffa <cprintf_colored>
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
  8013e3:	68 a0 51 80 00       	push   $0x8051a0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 0b 0c 00 00       	call   801ffa <cprintf_colored>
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
  801420:	68 ec 51 80 00       	push   $0x8051ec
  801425:	6a 03                	push   $0x3
  801427:	e8 ce 0b 00 00       	call   801ffa <cprintf_colored>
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
  80149f:	68 2c 52 80 00       	push   $0x80522c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 4f 0b 00 00       	call   801ffa <cprintf_colored>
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
  80155a:	68 84 52 80 00       	push   $0x805284
  80155f:	6a 03                	push   $0x3
  801561:	e8 94 0a 00 00       	call   801ffa <cprintf_colored>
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
  8015fe:	68 ab 52 80 00       	push   $0x8052ab
  801603:	6a 0c                	push   $0xc
  801605:	e8 f0 09 00 00       	call   801ffa <cprintf_colored>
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
  80162b:	68 c0 52 80 00       	push   $0x8052c0
  801630:	6a 03                	push   $0x3
  801632:	e8 c3 09 00 00       	call   801ffa <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 59 22 00 00       	call   8038a6 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ec 52 80 00       	push   $0x8052ec
  801667:	6a 0c                	push   $0xc
  801669:	e8 8c 09 00 00       	call   801ffa <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e2 21 00 00       	call   80385b <sys_calculate_free_frames>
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
  8016cd:	68 58 53 80 00       	push   $0x805358
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 21 09 00 00       	call   801ffa <cprintf_colored>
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
  8016f1:	83 ec 28             	sub    $0x28,%esp
	printStats = 0;
  8016f4:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016fb:	00 00 00 

#if USE_KHEAP
	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016fe:	a1 38 62 94 00       	mov    0x946238,%eax
  801703:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  801709:	a1 38 62 94 00       	mov    0x946238,%eax
  80170e:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801714:	39 c2                	cmp    %eax,%edx
  801716:	72 14                	jb     80172c <_main+0x3e>
			panic("InitialWSError1: Please increase the WS size");
  801718:	83 ec 04             	sub    $0x4,%esp
  80171b:	68 b0 53 80 00       	push   $0x8053b0
  801720:	6a 18                	push   $0x18
  801722:	68 dd 53 80 00       	push   $0x8053dd
  801727:	e8 d3 05 00 00       	call   801cff <_panic>
#else
	panic("not handled!");
#endif

	//1. Alloc some spaces in PAGE allocator
	int correct = 1;
  80172c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801733:	83 ec 08             	sub    $0x8,%esp
  801736:	68 f0 53 80 00       	push   $0x8053f0
  80173b:	6a 03                	push   $0x3
  80173d:	e8 b8 08 00 00       	call   801ffa <cprintf_colored>
  801742:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801745:	e8 bc ec ff ff       	call   800406 <initial_page_allocations>
  80174a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if (eval != 100)
  80174d:	83 7d f0 64          	cmpl   $0x64,-0x10(%ebp)
  801751:	74 17                	je     80176a <_main+0x7c>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"%~initial allocations are not correct!\nplease make sure the the kmalloc test is correct before testing the kfree\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 1c 54 80 00       	push   $0x80541c
  80175b:	6a 0c                	push   $0xc
  80175d:	e8 98 08 00 00       	call   801ffa <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp
			return ;
  801765:	e9 16 03 00 00       	jmp    801a80 <_main+0x392>
		}
	}
	eval = 0;
  80176a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	totalRequestedSize += PAGE_SIZE;
  801771:	a1 48 62 94 00       	mov    0x946248,%eax
  801776:	05 00 10 00 00       	add    $0x1000,%eax
  80177b:	a3 48 62 94 00       	mov    %eax,0x946248

	correct = 1;
  801780:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	//2. FREE Some
	cprintf_colored(TEXT_cyan,"%~\n2. Free some allocated spaces from PAGE ALLOCATOR [50%]\n");
  801787:	83 ec 08             	sub    $0x8,%esp
  80178a:	68 90 54 80 00       	push   $0x805490
  80178f:	6a 03                	push   $0x3
  801791:	e8 64 08 00 00       	call   801ffa <cprintf_colored>
  801796:	83 c4 10             	add    $0x10,%esp
	{
		//3 MB Hole
		correct = freeSpaceInPageAlloc(1, 1);
  801799:	83 ec 08             	sub    $0x8,%esp
  80179c:	6a 01                	push   $0x1
  80179e:	6a 01                	push   $0x1
  8017a0:	e8 fc ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017a5:	83 c4 10             	add    $0x10,%esp
  8017a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 10;
  8017ab:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017af:	74 04                	je     8017b5 <_main+0xc7>
  8017b1:	83 45 f0 0a          	addl   $0xa,-0x10(%ebp)
		correct = 1;
  8017b5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 4 MB Hole
		correct = freeSpaceInPageAlloc(3, 1);
  8017bc:	83 ec 08             	sub    $0x8,%esp
  8017bf:	6a 01                	push   $0x1
  8017c1:	6a 03                	push   $0x3
  8017c3:	e8 d9 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017c8:	83 c4 10             	add    $0x10,%esp
  8017cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 10;
  8017ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017d2:	74 04                	je     8017d8 <_main+0xea>
  8017d4:	83 45 f0 0a          	addl   $0xa,-0x10(%ebp)
		correct = 1;
  8017d8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 1 MB Hole
		correct = freeSpaceInPageAlloc(5, 1);
  8017df:	83 ec 08             	sub    $0x8,%esp
  8017e2:	6a 01                	push   $0x1
  8017e4:	6a 05                	push   $0x5
  8017e6:	e8 b6 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017eb:	83 c4 10             	add    $0x10,%esp
  8017ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  8017f1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017f5:	74 04                	je     8017fb <_main+0x10d>
  8017f7:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  8017fb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 2 MB Hole
		correct = freeSpaceInPageAlloc(7, 1);
  801802:	83 ec 08             	sub    $0x8,%esp
  801805:	6a 01                	push   $0x1
  801807:	6a 07                	push   $0x7
  801809:	e8 93 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  80180e:	83 c4 10             	add    $0x10,%esp
  801811:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  801814:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801818:	74 04                	je     80181e <_main+0x130>
  80181a:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  80181e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//1st 3 KB Hole
		correct = freeSpaceInPageAlloc(9, 1);
  801825:	83 ec 08             	sub    $0x8,%esp
  801828:	6a 01                	push   $0x1
  80182a:	6a 09                	push   $0x9
  80182c:	e8 70 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801831:	83 c4 10             	add    $0x10,%esp
  801834:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  801837:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80183b:	74 04                	je     801841 <_main+0x153>
  80183d:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  801841:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 3 KB Hole
		correct = freeSpaceInPageAlloc(11, 1);
  801848:	83 ec 08             	sub    $0x8,%esp
  80184b:	6a 01                	push   $0x1
  80184d:	6a 0b                	push   $0xb
  80184f:	e8 4d ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801854:	83 c4 10             	add    $0x10,%esp
  801857:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  80185a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80185e:	74 04                	je     801864 <_main+0x176>
  801860:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  801864:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//5 KB Hole (should be merged with prev & next)
		correct = freeSpaceInPageAlloc(10, 1);
  80186b:	83 ec 08             	sub    $0x8,%esp
  80186e:	6a 01                	push   $0x1
  801870:	6a 0a                	push   $0xa
  801872:	e8 2a ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801877:	83 c4 10             	add    $0x10,%esp
  80187a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  80187d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801881:	74 04                	je     801887 <_main+0x199>
  801883:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  801887:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//LAST 9 KB Hole (break should be moved down to the begin of alloc#9)
		correct = freeSpaceInPageAlloc(12, 1);
  80188e:	83 ec 08             	sub    $0x8,%esp
  801891:	6a 01                	push   $0x1
  801893:	6a 0c                	push   $0xc
  801895:	e8 07 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  80189a:	83 c4 10             	add    $0x10,%esp
  80189d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  8018a0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8018a4:	74 04                	je     8018aa <_main+0x1bc>
  8018a6:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  8018aa:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}

	//3. Test accessing a freed area (processes should be killed by the validation of the fault handler)
	correct = 1;
  8018b1:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n3. Test accessing a freed area (processes should be killed by the validation of the fault handler) [30%]\n");
  8018b8:	83 ec 08             	sub    $0x8,%esp
  8018bb:	68 cc 54 80 00       	push   $0x8054cc
  8018c0:	6a 03                	push   $0x3
  8018c2:	e8 33 07 00 00       	call   801ffa <cprintf_colored>
  8018c7:	83 c4 10             	add    $0x10,%esp
	{
		rsttst();
  8018ca:	e8 fc 21 00 00       	call   803acb <rsttst>
		int ID1 = sys_create_env("tf1_slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  8018cf:	a1 38 62 94 00       	mov    0x946238,%eax
  8018d4:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8018da:	a1 38 62 94 00       	mov    0x946238,%eax
  8018df:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  8018e5:	a1 38 62 94 00       	mov    0x946238,%eax
  8018ea:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  8018f0:	51                   	push   %ecx
  8018f1:	52                   	push   %edx
  8018f2:	50                   	push   %eax
  8018f3:	68 39 55 80 00       	push   $0x805539
  8018f8:	e8 b8 20 00 00       	call   8039b5 <sys_create_env>
  8018fd:	83 c4 10             	add    $0x10,%esp
  801900:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(ID1);
  801903:	83 ec 0c             	sub    $0xc,%esp
  801906:	ff 75 ec             	pushl  -0x14(%ebp)
  801909:	e8 c5 20 00 00       	call   8039d3 <sys_run_env>
  80190e:	83 c4 10             	add    $0x10,%esp

		//wait until the 1st slave finishes the allocation & freeing operations
		while (gettst() != 1) ;
  801911:	90                   	nop
  801912:	e8 2e 22 00 00       	call   803b45 <gettst>
  801917:	83 f8 01             	cmp    $0x1,%eax
  80191a:	75 f6                	jne    801912 <_main+0x224>

		int ID2 = sys_create_env("tf1_slave2", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80191c:	a1 38 62 94 00       	mov    0x946238,%eax
  801921:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801927:	a1 38 62 94 00       	mov    0x946238,%eax
  80192c:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801932:	a1 38 62 94 00       	mov    0x946238,%eax
  801937:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80193d:	51                   	push   %ecx
  80193e:	52                   	push   %edx
  80193f:	50                   	push   %eax
  801940:	68 44 55 80 00       	push   $0x805544
  801945:	e8 6b 20 00 00       	call   8039b5 <sys_create_env>
  80194a:	83 c4 10             	add    $0x10,%esp
  80194d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		sys_run_env(ID2);
  801950:	83 ec 0c             	sub    $0xc,%esp
  801953:	ff 75 e8             	pushl  -0x18(%ebp)
  801956:	e8 78 20 00 00       	call   8039d3 <sys_run_env>
  80195b:	83 c4 10             	add    $0x10,%esp

		//wait until the 2nd slave finishes the allocation & freeing operations
		while (gettst() != 2) ;
  80195e:	90                   	nop
  80195f:	e8 e1 21 00 00       	call   803b45 <gettst>
  801964:	83 f8 02             	cmp    $0x2,%eax
  801967:	75 f6                	jne    80195f <_main+0x271>

		//signal them to start accessing the freed area
		inctst();
  801969:	e8 bd 21 00 00       	call   803b2b <inctst>

		//sleep for a while to allow each slave to try access its freed location
		env_sleep(15000);
  80196e:	83 ec 0c             	sub    $0xc,%esp
  801971:	68 98 3a 00 00       	push   $0x3a98
  801976:	e8 8b 2e 00 00       	call   804806 <env_sleep>
  80197b:	83 c4 10             	add    $0x10,%esp

		if (gettst() > 3)
  80197e:	e8 c2 21 00 00       	call   803b45 <gettst>
  801983:	83 f8 03             	cmp    $0x3,%eax
  801986:	76 19                	jbe    8019a1 <_main+0x2b3>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Free: access to freed space is done while it's NOT expected to be!! (processes should be killed by the validation of the fault handler)\n");}
  801988:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80198f:	83 ec 08             	sub    $0x8,%esp
  801992:	68 50 55 80 00       	push   $0x805550
  801997:	6a 0c                	push   $0xc
  801999:	e8 5c 06 00 00       	call   801ffa <cprintf_colored>
  80199e:	83 c4 10             	add    $0x10,%esp
	}
	if (correct)
  8019a1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8019a5:	74 04                	je     8019ab <_main+0x2bd>
	{
		eval += 30;
  8019a7:	83 45 f0 1e          	addl   $0x1e,-0x10(%ebp)
	}

	//4. FREE ALL
	cprintf_colored(TEXT_cyan,"%~\n4. Free ALL allocated spaces from PAGE ALLOCATOR\n");
  8019ab:	83 ec 08             	sub    $0x8,%esp
  8019ae:	68 dc 55 80 00       	push   $0x8055dc
  8019b3:	6a 03                	push   $0x3
  8019b5:	e8 40 06 00 00       	call   801ffa <cprintf_colored>
  8019ba:	83 c4 10             	add    $0x10,%esp
	{
		correct = freeSpaceInPageAlloc(0, 1);
  8019bd:	83 ec 08             	sub    $0x8,%esp
  8019c0:	6a 01                	push   $0x1
  8019c2:	6a 00                	push   $0x0
  8019c4:	e8 d8 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019c9:	83 c4 10             	add    $0x10,%esp
  8019cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(2, 1);
  8019cf:	83 ec 08             	sub    $0x8,%esp
  8019d2:	6a 01                	push   $0x1
  8019d4:	6a 02                	push   $0x2
  8019d6:	e8 c6 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019db:	83 c4 10             	add    $0x10,%esp
  8019de:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(4, 1);
  8019e1:	83 ec 08             	sub    $0x8,%esp
  8019e4:	6a 01                	push   $0x1
  8019e6:	6a 04                	push   $0x4
  8019e8:	e8 b4 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019ed:	83 c4 10             	add    $0x10,%esp
  8019f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(6, 1);
  8019f3:	83 ec 08             	sub    $0x8,%esp
  8019f6:	6a 01                	push   $0x1
  8019f8:	6a 06                	push   $0x6
  8019fa:	e8 a2 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019ff:	83 c4 10             	add    $0x10,%esp
  801a02:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(8, 1);
  801a05:	83 ec 08             	sub    $0x8,%esp
  801a08:	6a 01                	push   $0x1
  801a0a:	6a 08                	push   $0x8
  801a0c:	e8 90 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801a11:	83 c4 10             	add    $0x10,%esp
  801a14:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}

	//5. Check the move-down of the BREAK
	correct = 1;
  801a17:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n5. Check the move-down of the BREAK [20%]\n");
  801a1e:	83 ec 08             	sub    $0x8,%esp
  801a21:	68 14 56 80 00       	push   $0x805614
  801a26:	6a 03                	push   $0x3
  801a28:	e8 cd 05 00 00       	call   801ffa <cprintf_colored>
  801a2d:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedBreak = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE /*page that is preallocated for the initial buddy*/;
  801a30:	c7 45 e4 00 10 00 80 	movl   $0x80001000,-0x1c(%ebp)
		if(uheapPageAllocBreak != expectedBreak)
  801a37:	a1 54 62 94 00       	mov    0x946254,%eax
  801a3c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a3f:	74 1f                	je     801a60 <_main+0x372>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  801a41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a48:	a1 54 62 94 00       	mov    0x946254,%eax
  801a4d:	50                   	push   %eax
  801a4e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a51:	68 44 56 80 00       	push   $0x805644
  801a56:	6a 0c                	push   $0xc
  801a58:	e8 9d 05 00 00       	call   801ffa <cprintf_colored>
  801a5d:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 20;
  801a60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a64:	74 04                	je     801a6a <_main+0x37c>
  801a66:	83 45 f0 14          	addl   $0x14,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\ntest free [1] [PAGE ALLOCATOR] completed. Eval = %d%%\n\n", eval);
  801a6a:	83 ec 04             	sub    $0x4,%esp
  801a6d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a70:	68 80 56 80 00       	push   $0x805680
  801a75:	6a 0a                	push   $0xa
  801a77:	e8 7e 05 00 00       	call   801ffa <cprintf_colored>
  801a7c:	83 c4 10             	add    $0x10,%esp

	return;
  801a7f:	90                   	nop
}
  801a80:	c9                   	leave  
  801a81:	c3                   	ret    

00801a82 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
  801a85:	57                   	push   %edi
  801a86:	56                   	push   %esi
  801a87:	53                   	push   %ebx
  801a88:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801a8e:	e8 90 1f 00 00       	call   803a23 <sys_getenvindex>
  801a93:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801a96:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a99:	89 d0                	mov    %edx,%eax
  801a9b:	c1 e0 03             	shl    $0x3,%eax
  801a9e:	01 d0                	add    %edx,%eax
  801aa0:	c1 e0 07             	shl    $0x7,%eax
  801aa3:	01 d0                	add    %edx,%eax
  801aa5:	c1 e0 02             	shl    $0x2,%eax
  801aa8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801aad:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801ab2:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab7:	8a 40 18             	mov    0x18(%eax),%al
  801aba:	84 c0                	test   %al,%al
  801abc:	74 0d                	je     801acb <libmain+0x49>
		binaryname = myEnv->prog_name;
  801abe:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac3:	83 c0 18             	add    $0x18,%eax
  801ac6:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801acb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801acf:	7e 0a                	jle    801adb <libmain+0x59>
		binaryname = argv[0];
  801ad1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ad4:	8b 00                	mov    (%eax),%eax
  801ad6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801adb:	83 ec 08             	sub    $0x8,%esp
  801ade:	ff 75 0c             	pushl  0xc(%ebp)
  801ae1:	ff 75 08             	pushl  0x8(%ebp)
  801ae4:	e8 05 fc ff ff       	call   8016ee <_main>
  801ae9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801aec:	a1 00 60 80 00       	mov    0x806000,%eax
  801af1:	85 c0                	test   %eax,%eax
  801af3:	0f 84 d4 01 00 00    	je     801ccd <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801af9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801aff:	bb 37 58 80 00       	mov    $0x805837,%ebx
  801b04:	ba 0e 00 00 00       	mov    $0xe,%edx
  801b09:	89 c7                	mov    %eax,%edi
  801b0b:	89 de                	mov    %ebx,%esi
  801b0d:	89 d1                	mov    %edx,%ecx
  801b0f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b11:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801b17:	b9 56 00 00 00       	mov    $0x56,%ecx
  801b1c:	b0 00                	mov    $0x0,%al
  801b1e:	89 d7                	mov    %edx,%edi
  801b20:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801b22:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801b29:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801b2c:	83 ec 08             	sub    $0x8,%esp
  801b2f:	50                   	push   %eax
  801b30:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b36:	50                   	push   %eax
  801b37:	e8 e7 20 00 00       	call   803c23 <sys_utilities>
  801b3c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b3f:	e8 67 1c 00 00       	call   8037ab <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b44:	83 ec 0c             	sub    $0xc,%esp
  801b47:	68 d4 56 80 00       	push   $0x8056d4
  801b4c:	e8 7c 04 00 00       	call   801fcd <cprintf>
  801b51:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b54:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b57:	85 c0                	test   %eax,%eax
  801b59:	74 58                	je     801bb3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801b5b:	e8 e1 20 00 00       	call   803c41 <sys_get_optimal_num_faults>
  801b60:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801b63:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b69:	bb 9b 58 80 00       	mov    $0x80589b,%ebx
  801b6e:	ba 11 00 00 00       	mov    $0x11,%edx
  801b73:	89 c7                	mov    %eax,%edi
  801b75:	89 de                	mov    %ebx,%esi
  801b77:	89 d1                	mov    %edx,%ecx
  801b79:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b7b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801b7e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801b83:	b0 00                	mov    $0x0,%al
  801b85:	89 d7                	mov    %edx,%edi
  801b87:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801b89:	83 ec 08             	sub    $0x8,%esp
  801b8c:	ff 75 dc             	pushl  -0x24(%ebp)
  801b8f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b95:	50                   	push   %eax
  801b96:	e8 88 20 00 00       	call   803c23 <sys_utilities>
  801b9b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b9e:	83 ec 08             	sub    $0x8,%esp
  801ba1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ba4:	68 fc 56 80 00       	push   $0x8056fc
  801ba9:	e8 1f 04 00 00       	call   801fcd <cprintf>
  801bae:	83 c4 10             	add    $0x10,%esp
  801bb1:	eb 59                	jmp    801c0c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bb3:	a1 38 62 94 00       	mov    0x946238,%eax
  801bb8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801bbe:	a1 38 62 94 00       	mov    0x946238,%eax
  801bc3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801bc9:	83 ec 04             	sub    $0x4,%esp
  801bcc:	52                   	push   %edx
  801bcd:	50                   	push   %eax
  801bce:	68 20 57 80 00       	push   $0x805720
  801bd3:	e8 f5 03 00 00       	call   801fcd <cprintf>
  801bd8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801bdb:	a1 38 62 94 00       	mov    0x946238,%eax
  801be0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801be6:	a1 38 62 94 00       	mov    0x946238,%eax
  801beb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801bf1:	a1 38 62 94 00       	mov    0x946238,%eax
  801bf6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801bfc:	51                   	push   %ecx
  801bfd:	52                   	push   %edx
  801bfe:	50                   	push   %eax
  801bff:	68 4c 57 80 00       	push   $0x80574c
  801c04:	e8 c4 03 00 00       	call   801fcd <cprintf>
  801c09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801c0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801c11:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801c17:	83 ec 08             	sub    $0x8,%esp
  801c1a:	50                   	push   %eax
  801c1b:	68 a9 57 80 00       	push   $0x8057a9
  801c20:	e8 a8 03 00 00       	call   801fcd <cprintf>
  801c25:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801c28:	83 ec 0c             	sub    $0xc,%esp
  801c2b:	68 c2 57 80 00       	push   $0x8057c2
  801c30:	e8 98 03 00 00       	call   801fcd <cprintf>
  801c35:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c38:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c3f:	eb 29                	jmp    801c6a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801c41:	a1 38 62 94 00       	mov    0x946238,%eax
  801c46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c49:	81 c2 74 04 00 00    	add    $0x474,%edx
  801c4f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801c53:	83 ec 04             	sub    $0x4,%esp
  801c56:	50                   	push   %eax
  801c57:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c5a:	68 de 57 80 00       	push   $0x8057de
  801c5f:	e8 69 03 00 00       	call   801fcd <cprintf>
  801c64:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c67:	ff 45 e4             	incl   -0x1c(%ebp)
  801c6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c6e:	7e d1                	jle    801c41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	68 ed 57 80 00       	push   $0x8057ed
  801c78:	e8 50 03 00 00       	call   801fcd <cprintf>
  801c7d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801c80:	a1 38 62 94 00       	mov    0x946238,%eax
  801c85:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801c8b:	83 ec 08             	sub    $0x8,%esp
  801c8e:	50                   	push   %eax
  801c8f:	68 f4 57 80 00       	push   $0x8057f4
  801c94:	e8 34 03 00 00       	call   801fcd <cprintf>
  801c99:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801c9c:	a1 38 62 94 00       	mov    0x946238,%eax
  801ca1:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801ca7:	83 ec 08             	sub    $0x8,%esp
  801caa:	50                   	push   %eax
  801cab:	68 14 58 80 00       	push   $0x805814
  801cb0:	e8 18 03 00 00       	call   801fcd <cprintf>
  801cb5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801cb8:	83 ec 0c             	sub    $0xc,%esp
  801cbb:	68 d4 56 80 00       	push   $0x8056d4
  801cc0:	e8 08 03 00 00       	call   801fcd <cprintf>
  801cc5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801cc8:	e8 f8 1a 00 00       	call   8037c5 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ccd:	e8 1f 00 00 00       	call   801cf1 <exit>
}
  801cd2:	90                   	nop
  801cd3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801cd6:	5b                   	pop    %ebx
  801cd7:	5e                   	pop    %esi
  801cd8:	5f                   	pop    %edi
  801cd9:	5d                   	pop    %ebp
  801cda:	c3                   	ret    

00801cdb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801cdb:	55                   	push   %ebp
  801cdc:	89 e5                	mov    %esp,%ebp
  801cde:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ce1:	83 ec 0c             	sub    $0xc,%esp
  801ce4:	6a 00                	push   $0x0
  801ce6:	e8 04 1d 00 00       	call   8039ef <sys_destroy_env>
  801ceb:	83 c4 10             	add    $0x10,%esp
}
  801cee:	90                   	nop
  801cef:	c9                   	leave  
  801cf0:	c3                   	ret    

00801cf1 <exit>:

void
exit(void)
{
  801cf1:	55                   	push   %ebp
  801cf2:	89 e5                	mov    %esp,%ebp
  801cf4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801cf7:	e8 59 1d 00 00       	call   803a55 <sys_exit_env>
}
  801cfc:	90                   	nop
  801cfd:	c9                   	leave  
  801cfe:	c3                   	ret    

00801cff <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801cff:	55                   	push   %ebp
  801d00:	89 e5                	mov    %esp,%ebp
  801d02:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801d05:	8d 45 10             	lea    0x10(%ebp),%eax
  801d08:	83 c0 04             	add    $0x4,%eax
  801d0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801d0e:	a1 28 63 94 00       	mov    0x946328,%eax
  801d13:	85 c0                	test   %eax,%eax
  801d15:	74 16                	je     801d2d <_panic+0x2e>
		cprintf("%s: ", argv0);
  801d17:	a1 28 63 94 00       	mov    0x946328,%eax
  801d1c:	83 ec 08             	sub    $0x8,%esp
  801d1f:	50                   	push   %eax
  801d20:	68 00 59 80 00       	push   $0x805900
  801d25:	e8 a3 02 00 00       	call   801fcd <cprintf>
  801d2a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d2d:	a1 04 60 80 00       	mov    0x806004,%eax
  801d32:	83 ec 0c             	sub    $0xc,%esp
  801d35:	ff 75 0c             	pushl  0xc(%ebp)
  801d38:	ff 75 08             	pushl  0x8(%ebp)
  801d3b:	50                   	push   %eax
  801d3c:	68 08 59 80 00       	push   $0x805908
  801d41:	6a 74                	push   $0x74
  801d43:	e8 b2 02 00 00       	call   801ffa <cprintf_colored>
  801d48:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d4b:	8b 45 10             	mov    0x10(%ebp),%eax
  801d4e:	83 ec 08             	sub    $0x8,%esp
  801d51:	ff 75 f4             	pushl  -0xc(%ebp)
  801d54:	50                   	push   %eax
  801d55:	e8 04 02 00 00       	call   801f5e <vcprintf>
  801d5a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801d5d:	83 ec 08             	sub    $0x8,%esp
  801d60:	6a 00                	push   $0x0
  801d62:	68 30 59 80 00       	push   $0x805930
  801d67:	e8 f2 01 00 00       	call   801f5e <vcprintf>
  801d6c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801d6f:	e8 7d ff ff ff       	call   801cf1 <exit>

	// should not return here
	while (1) ;
  801d74:	eb fe                	jmp    801d74 <_panic+0x75>

00801d76 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801d76:	55                   	push   %ebp
  801d77:	89 e5                	mov    %esp,%ebp
  801d79:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801d7c:	a1 38 62 94 00       	mov    0x946238,%eax
  801d81:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d87:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d8a:	39 c2                	cmp    %eax,%edx
  801d8c:	74 14                	je     801da2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801d8e:	83 ec 04             	sub    $0x4,%esp
  801d91:	68 34 59 80 00       	push   $0x805934
  801d96:	6a 26                	push   $0x26
  801d98:	68 80 59 80 00       	push   $0x805980
  801d9d:	e8 5d ff ff ff       	call   801cff <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801da2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801da9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801db0:	e9 c5 00 00 00       	jmp    801e7a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801db5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc2:	01 d0                	add    %edx,%eax
  801dc4:	8b 00                	mov    (%eax),%eax
  801dc6:	85 c0                	test   %eax,%eax
  801dc8:	75 08                	jne    801dd2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801dca:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801dcd:	e9 a5 00 00 00       	jmp    801e77 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801dd2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801dd9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801de0:	eb 69                	jmp    801e4b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801de2:	a1 38 62 94 00       	mov    0x946238,%eax
  801de7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ded:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801df0:	89 d0                	mov    %edx,%eax
  801df2:	01 c0                	add    %eax,%eax
  801df4:	01 d0                	add    %edx,%eax
  801df6:	c1 e0 03             	shl    $0x3,%eax
  801df9:	01 c8                	add    %ecx,%eax
  801dfb:	8a 40 04             	mov    0x4(%eax),%al
  801dfe:	84 c0                	test   %al,%al
  801e00:	75 46                	jne    801e48 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e02:	a1 38 62 94 00       	mov    0x946238,%eax
  801e07:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e0d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e10:	89 d0                	mov    %edx,%eax
  801e12:	01 c0                	add    %eax,%eax
  801e14:	01 d0                	add    %edx,%eax
  801e16:	c1 e0 03             	shl    $0x3,%eax
  801e19:	01 c8                	add    %ecx,%eax
  801e1b:	8b 00                	mov    (%eax),%eax
  801e1d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e20:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e23:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e28:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e34:	8b 45 08             	mov    0x8(%ebp),%eax
  801e37:	01 c8                	add    %ecx,%eax
  801e39:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e3b:	39 c2                	cmp    %eax,%edx
  801e3d:	75 09                	jne    801e48 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e3f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e46:	eb 15                	jmp    801e5d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e48:	ff 45 e8             	incl   -0x18(%ebp)
  801e4b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e50:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e56:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e59:	39 c2                	cmp    %eax,%edx
  801e5b:	77 85                	ja     801de2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801e5d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e61:	75 14                	jne    801e77 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801e63:	83 ec 04             	sub    $0x4,%esp
  801e66:	68 8c 59 80 00       	push   $0x80598c
  801e6b:	6a 3a                	push   $0x3a
  801e6d:	68 80 59 80 00       	push   $0x805980
  801e72:	e8 88 fe ff ff       	call   801cff <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801e77:	ff 45 f0             	incl   -0x10(%ebp)
  801e7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801e80:	0f 8c 2f ff ff ff    	jl     801db5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801e86:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e8d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e94:	eb 26                	jmp    801ebc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e96:	a1 38 62 94 00       	mov    0x946238,%eax
  801e9b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ea1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ea4:	89 d0                	mov    %edx,%eax
  801ea6:	01 c0                	add    %eax,%eax
  801ea8:	01 d0                	add    %edx,%eax
  801eaa:	c1 e0 03             	shl    $0x3,%eax
  801ead:	01 c8                	add    %ecx,%eax
  801eaf:	8a 40 04             	mov    0x4(%eax),%al
  801eb2:	3c 01                	cmp    $0x1,%al
  801eb4:	75 03                	jne    801eb9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801eb6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801eb9:	ff 45 e0             	incl   -0x20(%ebp)
  801ebc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801ec7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eca:	39 c2                	cmp    %eax,%edx
  801ecc:	77 c8                	ja     801e96 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801ece:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801ed4:	74 14                	je     801eea <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801ed6:	83 ec 04             	sub    $0x4,%esp
  801ed9:	68 e0 59 80 00       	push   $0x8059e0
  801ede:	6a 44                	push   $0x44
  801ee0:	68 80 59 80 00       	push   $0x805980
  801ee5:	e8 15 fe ff ff       	call   801cff <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801eea:	90                   	nop
  801eeb:	c9                   	leave  
  801eec:	c3                   	ret    

00801eed <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801eed:	55                   	push   %ebp
  801eee:	89 e5                	mov    %esp,%ebp
  801ef0:	53                   	push   %ebx
  801ef1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801ef4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ef7:	8b 00                	mov    (%eax),%eax
  801ef9:	8d 48 01             	lea    0x1(%eax),%ecx
  801efc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eff:	89 0a                	mov    %ecx,(%edx)
  801f01:	8b 55 08             	mov    0x8(%ebp),%edx
  801f04:	88 d1                	mov    %dl,%cl
  801f06:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f09:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801f0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f10:	8b 00                	mov    (%eax),%eax
  801f12:	3d ff 00 00 00       	cmp    $0xff,%eax
  801f17:	75 30                	jne    801f49 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801f19:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801f1f:	a0 40 62 94 00       	mov    0x946240,%al
  801f24:	0f b6 c0             	movzbl %al,%eax
  801f27:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f2a:	8b 09                	mov    (%ecx),%ecx
  801f2c:	89 cb                	mov    %ecx,%ebx
  801f2e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f31:	83 c1 08             	add    $0x8,%ecx
  801f34:	52                   	push   %edx
  801f35:	50                   	push   %eax
  801f36:	53                   	push   %ebx
  801f37:	51                   	push   %ecx
  801f38:	e8 2a 18 00 00       	call   803767 <sys_cputs>
  801f3d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f40:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f43:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f4c:	8b 40 04             	mov    0x4(%eax),%eax
  801f4f:	8d 50 01             	lea    0x1(%eax),%edx
  801f52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f55:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f58:	90                   	nop
  801f59:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f5c:	c9                   	leave  
  801f5d:	c3                   	ret    

00801f5e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801f5e:	55                   	push   %ebp
  801f5f:	89 e5                	mov    %esp,%ebp
  801f61:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801f67:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801f6e:	00 00 00 
	b.cnt = 0;
  801f71:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801f78:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801f7b:	ff 75 0c             	pushl  0xc(%ebp)
  801f7e:	ff 75 08             	pushl  0x8(%ebp)
  801f81:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f87:	50                   	push   %eax
  801f88:	68 ed 1e 80 00       	push   $0x801eed
  801f8d:	e8 5a 02 00 00       	call   8021ec <vprintfmt>
  801f92:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f95:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801f9b:	a0 40 62 94 00       	mov    0x946240,%al
  801fa0:	0f b6 c0             	movzbl %al,%eax
  801fa3:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801fa9:	52                   	push   %edx
  801faa:	50                   	push   %eax
  801fab:	51                   	push   %ecx
  801fac:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fb2:	83 c0 08             	add    $0x8,%eax
  801fb5:	50                   	push   %eax
  801fb6:	e8 ac 17 00 00       	call   803767 <sys_cputs>
  801fbb:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801fbe:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801fc5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801fcb:	c9                   	leave  
  801fcc:	c3                   	ret    

00801fcd <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801fcd:	55                   	push   %ebp
  801fce:	89 e5                	mov    %esp,%ebp
  801fd0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fd3:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801fda:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fdd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe3:	83 ec 08             	sub    $0x8,%esp
  801fe6:	ff 75 f4             	pushl  -0xc(%ebp)
  801fe9:	50                   	push   %eax
  801fea:	e8 6f ff ff ff       	call   801f5e <vcprintf>
  801fef:	83 c4 10             	add    $0x10,%esp
  801ff2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ff5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
  801ffd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802000:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802007:	8b 45 08             	mov    0x8(%ebp),%eax
  80200a:	c1 e0 08             	shl    $0x8,%eax
  80200d:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  802012:	8d 45 0c             	lea    0xc(%ebp),%eax
  802015:	83 c0 04             	add    $0x4,%eax
  802018:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80201b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80201e:	83 ec 08             	sub    $0x8,%esp
  802021:	ff 75 f4             	pushl  -0xc(%ebp)
  802024:	50                   	push   %eax
  802025:	e8 34 ff ff ff       	call   801f5e <vcprintf>
  80202a:	83 c4 10             	add    $0x10,%esp
  80202d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802030:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  802037:	07 00 00 

	return cnt;
  80203a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
  802042:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802045:	e8 61 17 00 00       	call   8037ab <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80204a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80204d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802050:	8b 45 08             	mov    0x8(%ebp),%eax
  802053:	83 ec 08             	sub    $0x8,%esp
  802056:	ff 75 f4             	pushl  -0xc(%ebp)
  802059:	50                   	push   %eax
  80205a:	e8 ff fe ff ff       	call   801f5e <vcprintf>
  80205f:	83 c4 10             	add    $0x10,%esp
  802062:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802065:	e8 5b 17 00 00       	call   8037c5 <sys_unlock_cons>
	return cnt;
  80206a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80206d:	c9                   	leave  
  80206e:	c3                   	ret    

0080206f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80206f:	55                   	push   %ebp
  802070:	89 e5                	mov    %esp,%ebp
  802072:	53                   	push   %ebx
  802073:	83 ec 14             	sub    $0x14,%esp
  802076:	8b 45 10             	mov    0x10(%ebp),%eax
  802079:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80207c:	8b 45 14             	mov    0x14(%ebp),%eax
  80207f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802082:	8b 45 18             	mov    0x18(%ebp),%eax
  802085:	ba 00 00 00 00       	mov    $0x0,%edx
  80208a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80208d:	77 55                	ja     8020e4 <printnum+0x75>
  80208f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802092:	72 05                	jb     802099 <printnum+0x2a>
  802094:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802097:	77 4b                	ja     8020e4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802099:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80209c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80209f:	8b 45 18             	mov    0x18(%ebp),%eax
  8020a2:	ba 00 00 00 00       	mov    $0x0,%edx
  8020a7:	52                   	push   %edx
  8020a8:	50                   	push   %eax
  8020a9:	ff 75 f4             	pushl  -0xc(%ebp)
  8020ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8020af:	e8 10 28 00 00       	call   8048c4 <__udivdi3>
  8020b4:	83 c4 10             	add    $0x10,%esp
  8020b7:	83 ec 04             	sub    $0x4,%esp
  8020ba:	ff 75 20             	pushl  0x20(%ebp)
  8020bd:	53                   	push   %ebx
  8020be:	ff 75 18             	pushl  0x18(%ebp)
  8020c1:	52                   	push   %edx
  8020c2:	50                   	push   %eax
  8020c3:	ff 75 0c             	pushl  0xc(%ebp)
  8020c6:	ff 75 08             	pushl  0x8(%ebp)
  8020c9:	e8 a1 ff ff ff       	call   80206f <printnum>
  8020ce:	83 c4 20             	add    $0x20,%esp
  8020d1:	eb 1a                	jmp    8020ed <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8020d3:	83 ec 08             	sub    $0x8,%esp
  8020d6:	ff 75 0c             	pushl  0xc(%ebp)
  8020d9:	ff 75 20             	pushl  0x20(%ebp)
  8020dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8020df:	ff d0                	call   *%eax
  8020e1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8020e4:	ff 4d 1c             	decl   0x1c(%ebp)
  8020e7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8020eb:	7f e6                	jg     8020d3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8020ed:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8020f0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8020f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020fb:	53                   	push   %ebx
  8020fc:	51                   	push   %ecx
  8020fd:	52                   	push   %edx
  8020fe:	50                   	push   %eax
  8020ff:	e8 d0 28 00 00       	call   8049d4 <__umoddi3>
  802104:	83 c4 10             	add    $0x10,%esp
  802107:	05 54 5c 80 00       	add    $0x805c54,%eax
  80210c:	8a 00                	mov    (%eax),%al
  80210e:	0f be c0             	movsbl %al,%eax
  802111:	83 ec 08             	sub    $0x8,%esp
  802114:	ff 75 0c             	pushl  0xc(%ebp)
  802117:	50                   	push   %eax
  802118:	8b 45 08             	mov    0x8(%ebp),%eax
  80211b:	ff d0                	call   *%eax
  80211d:	83 c4 10             	add    $0x10,%esp
}
  802120:	90                   	nop
  802121:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802124:	c9                   	leave  
  802125:	c3                   	ret    

00802126 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802126:	55                   	push   %ebp
  802127:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802129:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80212d:	7e 1c                	jle    80214b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80212f:	8b 45 08             	mov    0x8(%ebp),%eax
  802132:	8b 00                	mov    (%eax),%eax
  802134:	8d 50 08             	lea    0x8(%eax),%edx
  802137:	8b 45 08             	mov    0x8(%ebp),%eax
  80213a:	89 10                	mov    %edx,(%eax)
  80213c:	8b 45 08             	mov    0x8(%ebp),%eax
  80213f:	8b 00                	mov    (%eax),%eax
  802141:	83 e8 08             	sub    $0x8,%eax
  802144:	8b 50 04             	mov    0x4(%eax),%edx
  802147:	8b 00                	mov    (%eax),%eax
  802149:	eb 40                	jmp    80218b <getuint+0x65>
	else if (lflag)
  80214b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80214f:	74 1e                	je     80216f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802151:	8b 45 08             	mov    0x8(%ebp),%eax
  802154:	8b 00                	mov    (%eax),%eax
  802156:	8d 50 04             	lea    0x4(%eax),%edx
  802159:	8b 45 08             	mov    0x8(%ebp),%eax
  80215c:	89 10                	mov    %edx,(%eax)
  80215e:	8b 45 08             	mov    0x8(%ebp),%eax
  802161:	8b 00                	mov    (%eax),%eax
  802163:	83 e8 04             	sub    $0x4,%eax
  802166:	8b 00                	mov    (%eax),%eax
  802168:	ba 00 00 00 00       	mov    $0x0,%edx
  80216d:	eb 1c                	jmp    80218b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80216f:	8b 45 08             	mov    0x8(%ebp),%eax
  802172:	8b 00                	mov    (%eax),%eax
  802174:	8d 50 04             	lea    0x4(%eax),%edx
  802177:	8b 45 08             	mov    0x8(%ebp),%eax
  80217a:	89 10                	mov    %edx,(%eax)
  80217c:	8b 45 08             	mov    0x8(%ebp),%eax
  80217f:	8b 00                	mov    (%eax),%eax
  802181:	83 e8 04             	sub    $0x4,%eax
  802184:	8b 00                	mov    (%eax),%eax
  802186:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80218b:	5d                   	pop    %ebp
  80218c:	c3                   	ret    

0080218d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80218d:	55                   	push   %ebp
  80218e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802190:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802194:	7e 1c                	jle    8021b2 <getint+0x25>
		return va_arg(*ap, long long);
  802196:	8b 45 08             	mov    0x8(%ebp),%eax
  802199:	8b 00                	mov    (%eax),%eax
  80219b:	8d 50 08             	lea    0x8(%eax),%edx
  80219e:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a1:	89 10                	mov    %edx,(%eax)
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	8b 00                	mov    (%eax),%eax
  8021a8:	83 e8 08             	sub    $0x8,%eax
  8021ab:	8b 50 04             	mov    0x4(%eax),%edx
  8021ae:	8b 00                	mov    (%eax),%eax
  8021b0:	eb 38                	jmp    8021ea <getint+0x5d>
	else if (lflag)
  8021b2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021b6:	74 1a                	je     8021d2 <getint+0x45>
		return va_arg(*ap, long);
  8021b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021bb:	8b 00                	mov    (%eax),%eax
  8021bd:	8d 50 04             	lea    0x4(%eax),%edx
  8021c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c3:	89 10                	mov    %edx,(%eax)
  8021c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c8:	8b 00                	mov    (%eax),%eax
  8021ca:	83 e8 04             	sub    $0x4,%eax
  8021cd:	8b 00                	mov    (%eax),%eax
  8021cf:	99                   	cltd   
  8021d0:	eb 18                	jmp    8021ea <getint+0x5d>
	else
		return va_arg(*ap, int);
  8021d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d5:	8b 00                	mov    (%eax),%eax
  8021d7:	8d 50 04             	lea    0x4(%eax),%edx
  8021da:	8b 45 08             	mov    0x8(%ebp),%eax
  8021dd:	89 10                	mov    %edx,(%eax)
  8021df:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e2:	8b 00                	mov    (%eax),%eax
  8021e4:	83 e8 04             	sub    $0x4,%eax
  8021e7:	8b 00                	mov    (%eax),%eax
  8021e9:	99                   	cltd   
}
  8021ea:	5d                   	pop    %ebp
  8021eb:	c3                   	ret    

008021ec <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8021ec:	55                   	push   %ebp
  8021ed:	89 e5                	mov    %esp,%ebp
  8021ef:	56                   	push   %esi
  8021f0:	53                   	push   %ebx
  8021f1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8021f4:	eb 17                	jmp    80220d <vprintfmt+0x21>
			if (ch == '\0')
  8021f6:	85 db                	test   %ebx,%ebx
  8021f8:	0f 84 c1 03 00 00    	je     8025bf <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8021fe:	83 ec 08             	sub    $0x8,%esp
  802201:	ff 75 0c             	pushl  0xc(%ebp)
  802204:	53                   	push   %ebx
  802205:	8b 45 08             	mov    0x8(%ebp),%eax
  802208:	ff d0                	call   *%eax
  80220a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80220d:	8b 45 10             	mov    0x10(%ebp),%eax
  802210:	8d 50 01             	lea    0x1(%eax),%edx
  802213:	89 55 10             	mov    %edx,0x10(%ebp)
  802216:	8a 00                	mov    (%eax),%al
  802218:	0f b6 d8             	movzbl %al,%ebx
  80221b:	83 fb 25             	cmp    $0x25,%ebx
  80221e:	75 d6                	jne    8021f6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802220:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802224:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80222b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802232:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802239:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802240:	8b 45 10             	mov    0x10(%ebp),%eax
  802243:	8d 50 01             	lea    0x1(%eax),%edx
  802246:	89 55 10             	mov    %edx,0x10(%ebp)
  802249:	8a 00                	mov    (%eax),%al
  80224b:	0f b6 d8             	movzbl %al,%ebx
  80224e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802251:	83 f8 5b             	cmp    $0x5b,%eax
  802254:	0f 87 3d 03 00 00    	ja     802597 <vprintfmt+0x3ab>
  80225a:	8b 04 85 78 5c 80 00 	mov    0x805c78(,%eax,4),%eax
  802261:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802263:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802267:	eb d7                	jmp    802240 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802269:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80226d:	eb d1                	jmp    802240 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80226f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802276:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802279:	89 d0                	mov    %edx,%eax
  80227b:	c1 e0 02             	shl    $0x2,%eax
  80227e:	01 d0                	add    %edx,%eax
  802280:	01 c0                	add    %eax,%eax
  802282:	01 d8                	add    %ebx,%eax
  802284:	83 e8 30             	sub    $0x30,%eax
  802287:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80228a:	8b 45 10             	mov    0x10(%ebp),%eax
  80228d:	8a 00                	mov    (%eax),%al
  80228f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802292:	83 fb 2f             	cmp    $0x2f,%ebx
  802295:	7e 3e                	jle    8022d5 <vprintfmt+0xe9>
  802297:	83 fb 39             	cmp    $0x39,%ebx
  80229a:	7f 39                	jg     8022d5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80229c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80229f:	eb d5                	jmp    802276 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8022a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8022a4:	83 c0 04             	add    $0x4,%eax
  8022a7:	89 45 14             	mov    %eax,0x14(%ebp)
  8022aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8022ad:	83 e8 04             	sub    $0x4,%eax
  8022b0:	8b 00                	mov    (%eax),%eax
  8022b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8022b5:	eb 1f                	jmp    8022d6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8022b7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022bb:	79 83                	jns    802240 <vprintfmt+0x54>
				width = 0;
  8022bd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8022c4:	e9 77 ff ff ff       	jmp    802240 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8022c9:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8022d0:	e9 6b ff ff ff       	jmp    802240 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8022d5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8022d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022da:	0f 89 60 ff ff ff    	jns    802240 <vprintfmt+0x54>
				width = precision, precision = -1;
  8022e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022e3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8022e6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8022ed:	e9 4e ff ff ff       	jmp    802240 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8022f2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8022f5:	e9 46 ff ff ff       	jmp    802240 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8022fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8022fd:	83 c0 04             	add    $0x4,%eax
  802300:	89 45 14             	mov    %eax,0x14(%ebp)
  802303:	8b 45 14             	mov    0x14(%ebp),%eax
  802306:	83 e8 04             	sub    $0x4,%eax
  802309:	8b 00                	mov    (%eax),%eax
  80230b:	83 ec 08             	sub    $0x8,%esp
  80230e:	ff 75 0c             	pushl  0xc(%ebp)
  802311:	50                   	push   %eax
  802312:	8b 45 08             	mov    0x8(%ebp),%eax
  802315:	ff d0                	call   *%eax
  802317:	83 c4 10             	add    $0x10,%esp
			break;
  80231a:	e9 9b 02 00 00       	jmp    8025ba <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80231f:	8b 45 14             	mov    0x14(%ebp),%eax
  802322:	83 c0 04             	add    $0x4,%eax
  802325:	89 45 14             	mov    %eax,0x14(%ebp)
  802328:	8b 45 14             	mov    0x14(%ebp),%eax
  80232b:	83 e8 04             	sub    $0x4,%eax
  80232e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802330:	85 db                	test   %ebx,%ebx
  802332:	79 02                	jns    802336 <vprintfmt+0x14a>
				err = -err;
  802334:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802336:	83 fb 64             	cmp    $0x64,%ebx
  802339:	7f 0b                	jg     802346 <vprintfmt+0x15a>
  80233b:	8b 34 9d c0 5a 80 00 	mov    0x805ac0(,%ebx,4),%esi
  802342:	85 f6                	test   %esi,%esi
  802344:	75 19                	jne    80235f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802346:	53                   	push   %ebx
  802347:	68 65 5c 80 00       	push   $0x805c65
  80234c:	ff 75 0c             	pushl  0xc(%ebp)
  80234f:	ff 75 08             	pushl  0x8(%ebp)
  802352:	e8 70 02 00 00       	call   8025c7 <printfmt>
  802357:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80235a:	e9 5b 02 00 00       	jmp    8025ba <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80235f:	56                   	push   %esi
  802360:	68 6e 5c 80 00       	push   $0x805c6e
  802365:	ff 75 0c             	pushl  0xc(%ebp)
  802368:	ff 75 08             	pushl  0x8(%ebp)
  80236b:	e8 57 02 00 00       	call   8025c7 <printfmt>
  802370:	83 c4 10             	add    $0x10,%esp
			break;
  802373:	e9 42 02 00 00       	jmp    8025ba <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802378:	8b 45 14             	mov    0x14(%ebp),%eax
  80237b:	83 c0 04             	add    $0x4,%eax
  80237e:	89 45 14             	mov    %eax,0x14(%ebp)
  802381:	8b 45 14             	mov    0x14(%ebp),%eax
  802384:	83 e8 04             	sub    $0x4,%eax
  802387:	8b 30                	mov    (%eax),%esi
  802389:	85 f6                	test   %esi,%esi
  80238b:	75 05                	jne    802392 <vprintfmt+0x1a6>
				p = "(null)";
  80238d:	be 71 5c 80 00       	mov    $0x805c71,%esi
			if (width > 0 && padc != '-')
  802392:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802396:	7e 6d                	jle    802405 <vprintfmt+0x219>
  802398:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80239c:	74 67                	je     802405 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80239e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023a1:	83 ec 08             	sub    $0x8,%esp
  8023a4:	50                   	push   %eax
  8023a5:	56                   	push   %esi
  8023a6:	e8 1e 03 00 00       	call   8026c9 <strnlen>
  8023ab:	83 c4 10             	add    $0x10,%esp
  8023ae:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8023b1:	eb 16                	jmp    8023c9 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8023b3:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8023b7:	83 ec 08             	sub    $0x8,%esp
  8023ba:	ff 75 0c             	pushl  0xc(%ebp)
  8023bd:	50                   	push   %eax
  8023be:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c1:	ff d0                	call   *%eax
  8023c3:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8023c6:	ff 4d e4             	decl   -0x1c(%ebp)
  8023c9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023cd:	7f e4                	jg     8023b3 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023cf:	eb 34                	jmp    802405 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8023d1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8023d5:	74 1c                	je     8023f3 <vprintfmt+0x207>
  8023d7:	83 fb 1f             	cmp    $0x1f,%ebx
  8023da:	7e 05                	jle    8023e1 <vprintfmt+0x1f5>
  8023dc:	83 fb 7e             	cmp    $0x7e,%ebx
  8023df:	7e 12                	jle    8023f3 <vprintfmt+0x207>
					putch('?', putdat);
  8023e1:	83 ec 08             	sub    $0x8,%esp
  8023e4:	ff 75 0c             	pushl  0xc(%ebp)
  8023e7:	6a 3f                	push   $0x3f
  8023e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ec:	ff d0                	call   *%eax
  8023ee:	83 c4 10             	add    $0x10,%esp
  8023f1:	eb 0f                	jmp    802402 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8023f3:	83 ec 08             	sub    $0x8,%esp
  8023f6:	ff 75 0c             	pushl  0xc(%ebp)
  8023f9:	53                   	push   %ebx
  8023fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fd:	ff d0                	call   *%eax
  8023ff:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802402:	ff 4d e4             	decl   -0x1c(%ebp)
  802405:	89 f0                	mov    %esi,%eax
  802407:	8d 70 01             	lea    0x1(%eax),%esi
  80240a:	8a 00                	mov    (%eax),%al
  80240c:	0f be d8             	movsbl %al,%ebx
  80240f:	85 db                	test   %ebx,%ebx
  802411:	74 24                	je     802437 <vprintfmt+0x24b>
  802413:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802417:	78 b8                	js     8023d1 <vprintfmt+0x1e5>
  802419:	ff 4d e0             	decl   -0x20(%ebp)
  80241c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802420:	79 af                	jns    8023d1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802422:	eb 13                	jmp    802437 <vprintfmt+0x24b>
				putch(' ', putdat);
  802424:	83 ec 08             	sub    $0x8,%esp
  802427:	ff 75 0c             	pushl  0xc(%ebp)
  80242a:	6a 20                	push   $0x20
  80242c:	8b 45 08             	mov    0x8(%ebp),%eax
  80242f:	ff d0                	call   *%eax
  802431:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802434:	ff 4d e4             	decl   -0x1c(%ebp)
  802437:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80243b:	7f e7                	jg     802424 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80243d:	e9 78 01 00 00       	jmp    8025ba <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802442:	83 ec 08             	sub    $0x8,%esp
  802445:	ff 75 e8             	pushl  -0x18(%ebp)
  802448:	8d 45 14             	lea    0x14(%ebp),%eax
  80244b:	50                   	push   %eax
  80244c:	e8 3c fd ff ff       	call   80218d <getint>
  802451:	83 c4 10             	add    $0x10,%esp
  802454:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802457:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80245a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80245d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802460:	85 d2                	test   %edx,%edx
  802462:	79 23                	jns    802487 <vprintfmt+0x29b>
				putch('-', putdat);
  802464:	83 ec 08             	sub    $0x8,%esp
  802467:	ff 75 0c             	pushl  0xc(%ebp)
  80246a:	6a 2d                	push   $0x2d
  80246c:	8b 45 08             	mov    0x8(%ebp),%eax
  80246f:	ff d0                	call   *%eax
  802471:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802474:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802477:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80247a:	f7 d8                	neg    %eax
  80247c:	83 d2 00             	adc    $0x0,%edx
  80247f:	f7 da                	neg    %edx
  802481:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802484:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802487:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80248e:	e9 bc 00 00 00       	jmp    80254f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802493:	83 ec 08             	sub    $0x8,%esp
  802496:	ff 75 e8             	pushl  -0x18(%ebp)
  802499:	8d 45 14             	lea    0x14(%ebp),%eax
  80249c:	50                   	push   %eax
  80249d:	e8 84 fc ff ff       	call   802126 <getuint>
  8024a2:	83 c4 10             	add    $0x10,%esp
  8024a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024a8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8024ab:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024b2:	e9 98 00 00 00       	jmp    80254f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8024b7:	83 ec 08             	sub    $0x8,%esp
  8024ba:	ff 75 0c             	pushl  0xc(%ebp)
  8024bd:	6a 58                	push   $0x58
  8024bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c2:	ff d0                	call   *%eax
  8024c4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024c7:	83 ec 08             	sub    $0x8,%esp
  8024ca:	ff 75 0c             	pushl  0xc(%ebp)
  8024cd:	6a 58                	push   $0x58
  8024cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d2:	ff d0                	call   *%eax
  8024d4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024d7:	83 ec 08             	sub    $0x8,%esp
  8024da:	ff 75 0c             	pushl  0xc(%ebp)
  8024dd:	6a 58                	push   $0x58
  8024df:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e2:	ff d0                	call   *%eax
  8024e4:	83 c4 10             	add    $0x10,%esp
			break;
  8024e7:	e9 ce 00 00 00       	jmp    8025ba <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8024ec:	83 ec 08             	sub    $0x8,%esp
  8024ef:	ff 75 0c             	pushl  0xc(%ebp)
  8024f2:	6a 30                	push   $0x30
  8024f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f7:	ff d0                	call   *%eax
  8024f9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8024fc:	83 ec 08             	sub    $0x8,%esp
  8024ff:	ff 75 0c             	pushl  0xc(%ebp)
  802502:	6a 78                	push   $0x78
  802504:	8b 45 08             	mov    0x8(%ebp),%eax
  802507:	ff d0                	call   *%eax
  802509:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80250c:	8b 45 14             	mov    0x14(%ebp),%eax
  80250f:	83 c0 04             	add    $0x4,%eax
  802512:	89 45 14             	mov    %eax,0x14(%ebp)
  802515:	8b 45 14             	mov    0x14(%ebp),%eax
  802518:	83 e8 04             	sub    $0x4,%eax
  80251b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80251d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802520:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802527:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80252e:	eb 1f                	jmp    80254f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802530:	83 ec 08             	sub    $0x8,%esp
  802533:	ff 75 e8             	pushl  -0x18(%ebp)
  802536:	8d 45 14             	lea    0x14(%ebp),%eax
  802539:	50                   	push   %eax
  80253a:	e8 e7 fb ff ff       	call   802126 <getuint>
  80253f:	83 c4 10             	add    $0x10,%esp
  802542:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802545:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802548:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80254f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802553:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802556:	83 ec 04             	sub    $0x4,%esp
  802559:	52                   	push   %edx
  80255a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80255d:	50                   	push   %eax
  80255e:	ff 75 f4             	pushl  -0xc(%ebp)
  802561:	ff 75 f0             	pushl  -0x10(%ebp)
  802564:	ff 75 0c             	pushl  0xc(%ebp)
  802567:	ff 75 08             	pushl  0x8(%ebp)
  80256a:	e8 00 fb ff ff       	call   80206f <printnum>
  80256f:	83 c4 20             	add    $0x20,%esp
			break;
  802572:	eb 46                	jmp    8025ba <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802574:	83 ec 08             	sub    $0x8,%esp
  802577:	ff 75 0c             	pushl  0xc(%ebp)
  80257a:	53                   	push   %ebx
  80257b:	8b 45 08             	mov    0x8(%ebp),%eax
  80257e:	ff d0                	call   *%eax
  802580:	83 c4 10             	add    $0x10,%esp
			break;
  802583:	eb 35                	jmp    8025ba <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802585:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80258c:	eb 2c                	jmp    8025ba <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80258e:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802595:	eb 23                	jmp    8025ba <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802597:	83 ec 08             	sub    $0x8,%esp
  80259a:	ff 75 0c             	pushl  0xc(%ebp)
  80259d:	6a 25                	push   $0x25
  80259f:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a2:	ff d0                	call   *%eax
  8025a4:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8025a7:	ff 4d 10             	decl   0x10(%ebp)
  8025aa:	eb 03                	jmp    8025af <vprintfmt+0x3c3>
  8025ac:	ff 4d 10             	decl   0x10(%ebp)
  8025af:	8b 45 10             	mov    0x10(%ebp),%eax
  8025b2:	48                   	dec    %eax
  8025b3:	8a 00                	mov    (%eax),%al
  8025b5:	3c 25                	cmp    $0x25,%al
  8025b7:	75 f3                	jne    8025ac <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8025b9:	90                   	nop
		}
	}
  8025ba:	e9 35 fc ff ff       	jmp    8021f4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8025bf:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8025c0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025c3:	5b                   	pop    %ebx
  8025c4:	5e                   	pop    %esi
  8025c5:	5d                   	pop    %ebp
  8025c6:	c3                   	ret    

008025c7 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8025c7:	55                   	push   %ebp
  8025c8:	89 e5                	mov    %esp,%ebp
  8025ca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8025cd:	8d 45 10             	lea    0x10(%ebp),%eax
  8025d0:	83 c0 04             	add    $0x4,%eax
  8025d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8025d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8025d9:	ff 75 f4             	pushl  -0xc(%ebp)
  8025dc:	50                   	push   %eax
  8025dd:	ff 75 0c             	pushl  0xc(%ebp)
  8025e0:	ff 75 08             	pushl  0x8(%ebp)
  8025e3:	e8 04 fc ff ff       	call   8021ec <vprintfmt>
  8025e8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8025eb:	90                   	nop
  8025ec:	c9                   	leave  
  8025ed:	c3                   	ret    

008025ee <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8025ee:	55                   	push   %ebp
  8025ef:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8025f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f4:	8b 40 08             	mov    0x8(%eax),%eax
  8025f7:	8d 50 01             	lea    0x1(%eax),%edx
  8025fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025fd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802600:	8b 45 0c             	mov    0xc(%ebp),%eax
  802603:	8b 10                	mov    (%eax),%edx
  802605:	8b 45 0c             	mov    0xc(%ebp),%eax
  802608:	8b 40 04             	mov    0x4(%eax),%eax
  80260b:	39 c2                	cmp    %eax,%edx
  80260d:	73 12                	jae    802621 <sprintputch+0x33>
		*b->buf++ = ch;
  80260f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802612:	8b 00                	mov    (%eax),%eax
  802614:	8d 48 01             	lea    0x1(%eax),%ecx
  802617:	8b 55 0c             	mov    0xc(%ebp),%edx
  80261a:	89 0a                	mov    %ecx,(%edx)
  80261c:	8b 55 08             	mov    0x8(%ebp),%edx
  80261f:	88 10                	mov    %dl,(%eax)
}
  802621:	90                   	nop
  802622:	5d                   	pop    %ebp
  802623:	c3                   	ret    

00802624 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802624:	55                   	push   %ebp
  802625:	89 e5                	mov    %esp,%ebp
  802627:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80262a:	8b 45 08             	mov    0x8(%ebp),%eax
  80262d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802630:	8b 45 0c             	mov    0xc(%ebp),%eax
  802633:	8d 50 ff             	lea    -0x1(%eax),%edx
  802636:	8b 45 08             	mov    0x8(%ebp),%eax
  802639:	01 d0                	add    %edx,%eax
  80263b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80263e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802645:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802649:	74 06                	je     802651 <vsnprintf+0x2d>
  80264b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80264f:	7f 07                	jg     802658 <vsnprintf+0x34>
		return -E_INVAL;
  802651:	b8 03 00 00 00       	mov    $0x3,%eax
  802656:	eb 20                	jmp    802678 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802658:	ff 75 14             	pushl  0x14(%ebp)
  80265b:	ff 75 10             	pushl  0x10(%ebp)
  80265e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802661:	50                   	push   %eax
  802662:	68 ee 25 80 00       	push   $0x8025ee
  802667:	e8 80 fb ff ff       	call   8021ec <vprintfmt>
  80266c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80266f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802672:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802675:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802678:	c9                   	leave  
  802679:	c3                   	ret    

0080267a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80267a:	55                   	push   %ebp
  80267b:	89 e5                	mov    %esp,%ebp
  80267d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802680:	8d 45 10             	lea    0x10(%ebp),%eax
  802683:	83 c0 04             	add    $0x4,%eax
  802686:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802689:	8b 45 10             	mov    0x10(%ebp),%eax
  80268c:	ff 75 f4             	pushl  -0xc(%ebp)
  80268f:	50                   	push   %eax
  802690:	ff 75 0c             	pushl  0xc(%ebp)
  802693:	ff 75 08             	pushl  0x8(%ebp)
  802696:	e8 89 ff ff ff       	call   802624 <vsnprintf>
  80269b:	83 c4 10             	add    $0x10,%esp
  80269e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8026a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026a4:	c9                   	leave  
  8026a5:	c3                   	ret    

008026a6 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8026a6:	55                   	push   %ebp
  8026a7:	89 e5                	mov    %esp,%ebp
  8026a9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8026ac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026b3:	eb 06                	jmp    8026bb <strlen+0x15>
		n++;
  8026b5:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8026b8:	ff 45 08             	incl   0x8(%ebp)
  8026bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026be:	8a 00                	mov    (%eax),%al
  8026c0:	84 c0                	test   %al,%al
  8026c2:	75 f1                	jne    8026b5 <strlen+0xf>
		n++;
	return n;
  8026c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026c7:	c9                   	leave  
  8026c8:	c3                   	ret    

008026c9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8026c9:	55                   	push   %ebp
  8026ca:	89 e5                	mov    %esp,%ebp
  8026cc:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026cf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026d6:	eb 09                	jmp    8026e1 <strnlen+0x18>
		n++;
  8026d8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026db:	ff 45 08             	incl   0x8(%ebp)
  8026de:	ff 4d 0c             	decl   0xc(%ebp)
  8026e1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026e5:	74 09                	je     8026f0 <strnlen+0x27>
  8026e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ea:	8a 00                	mov    (%eax),%al
  8026ec:	84 c0                	test   %al,%al
  8026ee:	75 e8                	jne    8026d8 <strnlen+0xf>
		n++;
	return n;
  8026f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026f3:	c9                   	leave  
  8026f4:	c3                   	ret    

008026f5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8026f5:	55                   	push   %ebp
  8026f6:	89 e5                	mov    %esp,%ebp
  8026f8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8026fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802701:	90                   	nop
  802702:	8b 45 08             	mov    0x8(%ebp),%eax
  802705:	8d 50 01             	lea    0x1(%eax),%edx
  802708:	89 55 08             	mov    %edx,0x8(%ebp)
  80270b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802711:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802714:	8a 12                	mov    (%edx),%dl
  802716:	88 10                	mov    %dl,(%eax)
  802718:	8a 00                	mov    (%eax),%al
  80271a:	84 c0                	test   %al,%al
  80271c:	75 e4                	jne    802702 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80271e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802721:	c9                   	leave  
  802722:	c3                   	ret    

00802723 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802723:	55                   	push   %ebp
  802724:	89 e5                	mov    %esp,%ebp
  802726:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802729:	8b 45 08             	mov    0x8(%ebp),%eax
  80272c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80272f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802736:	eb 1f                	jmp    802757 <strncpy+0x34>
		*dst++ = *src;
  802738:	8b 45 08             	mov    0x8(%ebp),%eax
  80273b:	8d 50 01             	lea    0x1(%eax),%edx
  80273e:	89 55 08             	mov    %edx,0x8(%ebp)
  802741:	8b 55 0c             	mov    0xc(%ebp),%edx
  802744:	8a 12                	mov    (%edx),%dl
  802746:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80274b:	8a 00                	mov    (%eax),%al
  80274d:	84 c0                	test   %al,%al
  80274f:	74 03                	je     802754 <strncpy+0x31>
			src++;
  802751:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802754:	ff 45 fc             	incl   -0x4(%ebp)
  802757:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80275a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80275d:	72 d9                	jb     802738 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80275f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802762:	c9                   	leave  
  802763:	c3                   	ret    

00802764 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802764:	55                   	push   %ebp
  802765:	89 e5                	mov    %esp,%ebp
  802767:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80276a:	8b 45 08             	mov    0x8(%ebp),%eax
  80276d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802770:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802774:	74 30                	je     8027a6 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802776:	eb 16                	jmp    80278e <strlcpy+0x2a>
			*dst++ = *src++;
  802778:	8b 45 08             	mov    0x8(%ebp),%eax
  80277b:	8d 50 01             	lea    0x1(%eax),%edx
  80277e:	89 55 08             	mov    %edx,0x8(%ebp)
  802781:	8b 55 0c             	mov    0xc(%ebp),%edx
  802784:	8d 4a 01             	lea    0x1(%edx),%ecx
  802787:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80278a:	8a 12                	mov    (%edx),%dl
  80278c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80278e:	ff 4d 10             	decl   0x10(%ebp)
  802791:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802795:	74 09                	je     8027a0 <strlcpy+0x3c>
  802797:	8b 45 0c             	mov    0xc(%ebp),%eax
  80279a:	8a 00                	mov    (%eax),%al
  80279c:	84 c0                	test   %al,%al
  80279e:	75 d8                	jne    802778 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8027a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a3:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8027a6:	8b 55 08             	mov    0x8(%ebp),%edx
  8027a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ac:	29 c2                	sub    %eax,%edx
  8027ae:	89 d0                	mov    %edx,%eax
}
  8027b0:	c9                   	leave  
  8027b1:	c3                   	ret    

008027b2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8027b2:	55                   	push   %ebp
  8027b3:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8027b5:	eb 06                	jmp    8027bd <strcmp+0xb>
		p++, q++;
  8027b7:	ff 45 08             	incl   0x8(%ebp)
  8027ba:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8027bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c0:	8a 00                	mov    (%eax),%al
  8027c2:	84 c0                	test   %al,%al
  8027c4:	74 0e                	je     8027d4 <strcmp+0x22>
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	8a 10                	mov    (%eax),%dl
  8027cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027ce:	8a 00                	mov    (%eax),%al
  8027d0:	38 c2                	cmp    %al,%dl
  8027d2:	74 e3                	je     8027b7 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8027d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d7:	8a 00                	mov    (%eax),%al
  8027d9:	0f b6 d0             	movzbl %al,%edx
  8027dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027df:	8a 00                	mov    (%eax),%al
  8027e1:	0f b6 c0             	movzbl %al,%eax
  8027e4:	29 c2                	sub    %eax,%edx
  8027e6:	89 d0                	mov    %edx,%eax
}
  8027e8:	5d                   	pop    %ebp
  8027e9:	c3                   	ret    

008027ea <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8027ea:	55                   	push   %ebp
  8027eb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8027ed:	eb 09                	jmp    8027f8 <strncmp+0xe>
		n--, p++, q++;
  8027ef:	ff 4d 10             	decl   0x10(%ebp)
  8027f2:	ff 45 08             	incl   0x8(%ebp)
  8027f5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8027f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027fc:	74 17                	je     802815 <strncmp+0x2b>
  8027fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802801:	8a 00                	mov    (%eax),%al
  802803:	84 c0                	test   %al,%al
  802805:	74 0e                	je     802815 <strncmp+0x2b>
  802807:	8b 45 08             	mov    0x8(%ebp),%eax
  80280a:	8a 10                	mov    (%eax),%dl
  80280c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280f:	8a 00                	mov    (%eax),%al
  802811:	38 c2                	cmp    %al,%dl
  802813:	74 da                	je     8027ef <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802815:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802819:	75 07                	jne    802822 <strncmp+0x38>
		return 0;
  80281b:	b8 00 00 00 00       	mov    $0x0,%eax
  802820:	eb 14                	jmp    802836 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802822:	8b 45 08             	mov    0x8(%ebp),%eax
  802825:	8a 00                	mov    (%eax),%al
  802827:	0f b6 d0             	movzbl %al,%edx
  80282a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80282d:	8a 00                	mov    (%eax),%al
  80282f:	0f b6 c0             	movzbl %al,%eax
  802832:	29 c2                	sub    %eax,%edx
  802834:	89 d0                	mov    %edx,%eax
}
  802836:	5d                   	pop    %ebp
  802837:	c3                   	ret    

00802838 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802838:	55                   	push   %ebp
  802839:	89 e5                	mov    %esp,%ebp
  80283b:	83 ec 04             	sub    $0x4,%esp
  80283e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802841:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802844:	eb 12                	jmp    802858 <strchr+0x20>
		if (*s == c)
  802846:	8b 45 08             	mov    0x8(%ebp),%eax
  802849:	8a 00                	mov    (%eax),%al
  80284b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80284e:	75 05                	jne    802855 <strchr+0x1d>
			return (char *) s;
  802850:	8b 45 08             	mov    0x8(%ebp),%eax
  802853:	eb 11                	jmp    802866 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802855:	ff 45 08             	incl   0x8(%ebp)
  802858:	8b 45 08             	mov    0x8(%ebp),%eax
  80285b:	8a 00                	mov    (%eax),%al
  80285d:	84 c0                	test   %al,%al
  80285f:	75 e5                	jne    802846 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802861:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802866:	c9                   	leave  
  802867:	c3                   	ret    

00802868 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802868:	55                   	push   %ebp
  802869:	89 e5                	mov    %esp,%ebp
  80286b:	83 ec 04             	sub    $0x4,%esp
  80286e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802871:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802874:	eb 0d                	jmp    802883 <strfind+0x1b>
		if (*s == c)
  802876:	8b 45 08             	mov    0x8(%ebp),%eax
  802879:	8a 00                	mov    (%eax),%al
  80287b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80287e:	74 0e                	je     80288e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802880:	ff 45 08             	incl   0x8(%ebp)
  802883:	8b 45 08             	mov    0x8(%ebp),%eax
  802886:	8a 00                	mov    (%eax),%al
  802888:	84 c0                	test   %al,%al
  80288a:	75 ea                	jne    802876 <strfind+0xe>
  80288c:	eb 01                	jmp    80288f <strfind+0x27>
		if (*s == c)
			break;
  80288e:	90                   	nop
	return (char *) s;
  80288f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
  802897:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80289a:	8b 45 08             	mov    0x8(%ebp),%eax
  80289d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8028a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028a4:	76 63                	jbe    802909 <memset+0x75>
		uint64 data_block = c;
  8028a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028a9:	99                   	cltd   
  8028aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8028b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028b6:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8028ba:	c1 e0 08             	shl    $0x8,%eax
  8028bd:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028c0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8028c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8028cd:	c1 e0 10             	shl    $0x10,%eax
  8028d0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028d3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8028d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028dc:	89 c2                	mov    %eax,%edx
  8028de:	b8 00 00 00 00       	mov    $0x0,%eax
  8028e3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028e6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8028e9:	eb 18                	jmp    802903 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8028eb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8028ee:	8d 41 08             	lea    0x8(%ecx),%eax
  8028f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8028f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028fa:	89 01                	mov    %eax,(%ecx)
  8028fc:	89 51 04             	mov    %edx,0x4(%ecx)
  8028ff:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802903:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802907:	77 e2                	ja     8028eb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802909:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80290d:	74 23                	je     802932 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80290f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802912:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802915:	eb 0e                	jmp    802925 <memset+0x91>
			*p8++ = (uint8)c;
  802917:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80291a:	8d 50 01             	lea    0x1(%eax),%edx
  80291d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802920:	8b 55 0c             	mov    0xc(%ebp),%edx
  802923:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802925:	8b 45 10             	mov    0x10(%ebp),%eax
  802928:	8d 50 ff             	lea    -0x1(%eax),%edx
  80292b:	89 55 10             	mov    %edx,0x10(%ebp)
  80292e:	85 c0                	test   %eax,%eax
  802930:	75 e5                	jne    802917 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802932:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802935:	c9                   	leave  
  802936:	c3                   	ret    

00802937 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802937:	55                   	push   %ebp
  802938:	89 e5                	mov    %esp,%ebp
  80293a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80293d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802940:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802943:	8b 45 08             	mov    0x8(%ebp),%eax
  802946:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802949:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80294d:	76 24                	jbe    802973 <memcpy+0x3c>
		while(n >= 8){
  80294f:	eb 1c                	jmp    80296d <memcpy+0x36>
			*d64 = *s64;
  802951:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802954:	8b 50 04             	mov    0x4(%eax),%edx
  802957:	8b 00                	mov    (%eax),%eax
  802959:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80295c:	89 01                	mov    %eax,(%ecx)
  80295e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802961:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802965:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802969:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80296d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802971:	77 de                	ja     802951 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802973:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802977:	74 31                	je     8029aa <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802979:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80297f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802982:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802985:	eb 16                	jmp    80299d <memcpy+0x66>
			*d8++ = *s8++;
  802987:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298a:	8d 50 01             	lea    0x1(%eax),%edx
  80298d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802990:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802993:	8d 4a 01             	lea    0x1(%edx),%ecx
  802996:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802999:	8a 12                	mov    (%edx),%dl
  80299b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80299d:	8b 45 10             	mov    0x10(%ebp),%eax
  8029a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8029a6:	85 c0                	test   %eax,%eax
  8029a8:	75 dd                	jne    802987 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8029aa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029ad:	c9                   	leave  
  8029ae:	c3                   	ret    

008029af <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8029af:	55                   	push   %ebp
  8029b0:	89 e5                	mov    %esp,%ebp
  8029b2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8029b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029b8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8029bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8029c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029c4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029c7:	73 50                	jae    802a19 <memmove+0x6a>
  8029c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8029cf:	01 d0                	add    %edx,%eax
  8029d1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029d4:	76 43                	jbe    802a19 <memmove+0x6a>
		s += n;
  8029d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8029d9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8029dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8029df:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8029e2:	eb 10                	jmp    8029f4 <memmove+0x45>
			*--d = *--s;
  8029e4:	ff 4d f8             	decl   -0x8(%ebp)
  8029e7:	ff 4d fc             	decl   -0x4(%ebp)
  8029ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ed:	8a 10                	mov    (%eax),%dl
  8029ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8029f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8029fd:	85 c0                	test   %eax,%eax
  8029ff:	75 e3                	jne    8029e4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802a01:	eb 23                	jmp    802a26 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802a03:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a06:	8d 50 01             	lea    0x1(%eax),%edx
  802a09:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a0f:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a12:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802a15:	8a 12                	mov    (%edx),%dl
  802a17:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802a19:	8b 45 10             	mov    0x10(%ebp),%eax
  802a1c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a1f:	89 55 10             	mov    %edx,0x10(%ebp)
  802a22:	85 c0                	test   %eax,%eax
  802a24:	75 dd                	jne    802a03 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a26:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a29:	c9                   	leave  
  802a2a:	c3                   	ret    

00802a2b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a2b:	55                   	push   %ebp
  802a2c:	89 e5                	mov    %esp,%ebp
  802a2e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a31:	8b 45 08             	mov    0x8(%ebp),%eax
  802a34:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a3a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a3d:	eb 2a                	jmp    802a69 <memcmp+0x3e>
		if (*s1 != *s2)
  802a3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a42:	8a 10                	mov    (%eax),%dl
  802a44:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a47:	8a 00                	mov    (%eax),%al
  802a49:	38 c2                	cmp    %al,%dl
  802a4b:	74 16                	je     802a63 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a4d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a50:	8a 00                	mov    (%eax),%al
  802a52:	0f b6 d0             	movzbl %al,%edx
  802a55:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a58:	8a 00                	mov    (%eax),%al
  802a5a:	0f b6 c0             	movzbl %al,%eax
  802a5d:	29 c2                	sub    %eax,%edx
  802a5f:	89 d0                	mov    %edx,%eax
  802a61:	eb 18                	jmp    802a7b <memcmp+0x50>
		s1++, s2++;
  802a63:	ff 45 fc             	incl   -0x4(%ebp)
  802a66:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802a69:	8b 45 10             	mov    0x10(%ebp),%eax
  802a6c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a6f:	89 55 10             	mov    %edx,0x10(%ebp)
  802a72:	85 c0                	test   %eax,%eax
  802a74:	75 c9                	jne    802a3f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802a76:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a7b:	c9                   	leave  
  802a7c:	c3                   	ret    

00802a7d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802a7d:	55                   	push   %ebp
  802a7e:	89 e5                	mov    %esp,%ebp
  802a80:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802a83:	8b 55 08             	mov    0x8(%ebp),%edx
  802a86:	8b 45 10             	mov    0x10(%ebp),%eax
  802a89:	01 d0                	add    %edx,%eax
  802a8b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802a8e:	eb 15                	jmp    802aa5 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802a90:	8b 45 08             	mov    0x8(%ebp),%eax
  802a93:	8a 00                	mov    (%eax),%al
  802a95:	0f b6 d0             	movzbl %al,%edx
  802a98:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9b:	0f b6 c0             	movzbl %al,%eax
  802a9e:	39 c2                	cmp    %eax,%edx
  802aa0:	74 0d                	je     802aaf <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802aa2:	ff 45 08             	incl   0x8(%ebp)
  802aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802aab:	72 e3                	jb     802a90 <memfind+0x13>
  802aad:	eb 01                	jmp    802ab0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802aaf:	90                   	nop
	return (void *) s;
  802ab0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ab3:	c9                   	leave  
  802ab4:	c3                   	ret    

00802ab5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802ab5:	55                   	push   %ebp
  802ab6:	89 e5                	mov    %esp,%ebp
  802ab8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802abb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802ac2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802ac9:	eb 03                	jmp    802ace <strtol+0x19>
		s++;
  802acb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802ace:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad1:	8a 00                	mov    (%eax),%al
  802ad3:	3c 20                	cmp    $0x20,%al
  802ad5:	74 f4                	je     802acb <strtol+0x16>
  802ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  802ada:	8a 00                	mov    (%eax),%al
  802adc:	3c 09                	cmp    $0x9,%al
  802ade:	74 eb                	je     802acb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae3:	8a 00                	mov    (%eax),%al
  802ae5:	3c 2b                	cmp    $0x2b,%al
  802ae7:	75 05                	jne    802aee <strtol+0x39>
		s++;
  802ae9:	ff 45 08             	incl   0x8(%ebp)
  802aec:	eb 13                	jmp    802b01 <strtol+0x4c>
	else if (*s == '-')
  802aee:	8b 45 08             	mov    0x8(%ebp),%eax
  802af1:	8a 00                	mov    (%eax),%al
  802af3:	3c 2d                	cmp    $0x2d,%al
  802af5:	75 0a                	jne    802b01 <strtol+0x4c>
		s++, neg = 1;
  802af7:	ff 45 08             	incl   0x8(%ebp)
  802afa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802b01:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b05:	74 06                	je     802b0d <strtol+0x58>
  802b07:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802b0b:	75 20                	jne    802b2d <strtol+0x78>
  802b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b10:	8a 00                	mov    (%eax),%al
  802b12:	3c 30                	cmp    $0x30,%al
  802b14:	75 17                	jne    802b2d <strtol+0x78>
  802b16:	8b 45 08             	mov    0x8(%ebp),%eax
  802b19:	40                   	inc    %eax
  802b1a:	8a 00                	mov    (%eax),%al
  802b1c:	3c 78                	cmp    $0x78,%al
  802b1e:	75 0d                	jne    802b2d <strtol+0x78>
		s += 2, base = 16;
  802b20:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b24:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b2b:	eb 28                	jmp    802b55 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b2d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b31:	75 15                	jne    802b48 <strtol+0x93>
  802b33:	8b 45 08             	mov    0x8(%ebp),%eax
  802b36:	8a 00                	mov    (%eax),%al
  802b38:	3c 30                	cmp    $0x30,%al
  802b3a:	75 0c                	jne    802b48 <strtol+0x93>
		s++, base = 8;
  802b3c:	ff 45 08             	incl   0x8(%ebp)
  802b3f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b46:	eb 0d                	jmp    802b55 <strtol+0xa0>
	else if (base == 0)
  802b48:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b4c:	75 07                	jne    802b55 <strtol+0xa0>
		base = 10;
  802b4e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b55:	8b 45 08             	mov    0x8(%ebp),%eax
  802b58:	8a 00                	mov    (%eax),%al
  802b5a:	3c 2f                	cmp    $0x2f,%al
  802b5c:	7e 19                	jle    802b77 <strtol+0xc2>
  802b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b61:	8a 00                	mov    (%eax),%al
  802b63:	3c 39                	cmp    $0x39,%al
  802b65:	7f 10                	jg     802b77 <strtol+0xc2>
			dig = *s - '0';
  802b67:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6a:	8a 00                	mov    (%eax),%al
  802b6c:	0f be c0             	movsbl %al,%eax
  802b6f:	83 e8 30             	sub    $0x30,%eax
  802b72:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b75:	eb 42                	jmp    802bb9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802b77:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7a:	8a 00                	mov    (%eax),%al
  802b7c:	3c 60                	cmp    $0x60,%al
  802b7e:	7e 19                	jle    802b99 <strtol+0xe4>
  802b80:	8b 45 08             	mov    0x8(%ebp),%eax
  802b83:	8a 00                	mov    (%eax),%al
  802b85:	3c 7a                	cmp    $0x7a,%al
  802b87:	7f 10                	jg     802b99 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802b89:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8c:	8a 00                	mov    (%eax),%al
  802b8e:	0f be c0             	movsbl %al,%eax
  802b91:	83 e8 57             	sub    $0x57,%eax
  802b94:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b97:	eb 20                	jmp    802bb9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b99:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9c:	8a 00                	mov    (%eax),%al
  802b9e:	3c 40                	cmp    $0x40,%al
  802ba0:	7e 39                	jle    802bdb <strtol+0x126>
  802ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba5:	8a 00                	mov    (%eax),%al
  802ba7:	3c 5a                	cmp    $0x5a,%al
  802ba9:	7f 30                	jg     802bdb <strtol+0x126>
			dig = *s - 'A' + 10;
  802bab:	8b 45 08             	mov    0x8(%ebp),%eax
  802bae:	8a 00                	mov    (%eax),%al
  802bb0:	0f be c0             	movsbl %al,%eax
  802bb3:	83 e8 37             	sub    $0x37,%eax
  802bb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802bb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bbc:	3b 45 10             	cmp    0x10(%ebp),%eax
  802bbf:	7d 19                	jge    802bda <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802bc1:	ff 45 08             	incl   0x8(%ebp)
  802bc4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bc7:	0f af 45 10          	imul   0x10(%ebp),%eax
  802bcb:	89 c2                	mov    %eax,%edx
  802bcd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bd0:	01 d0                	add    %edx,%eax
  802bd2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802bd5:	e9 7b ff ff ff       	jmp    802b55 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802bda:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802bdb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bdf:	74 08                	je     802be9 <strtol+0x134>
		*endptr = (char *) s;
  802be1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802be4:	8b 55 08             	mov    0x8(%ebp),%edx
  802be7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802be9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802bed:	74 07                	je     802bf6 <strtol+0x141>
  802bef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bf2:	f7 d8                	neg    %eax
  802bf4:	eb 03                	jmp    802bf9 <strtol+0x144>
  802bf6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802bf9:	c9                   	leave  
  802bfa:	c3                   	ret    

00802bfb <ltostr>:

void
ltostr(long value, char *str)
{
  802bfb:	55                   	push   %ebp
  802bfc:	89 e5                	mov    %esp,%ebp
  802bfe:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802c01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802c08:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802c0f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c13:	79 13                	jns    802c28 <ltostr+0x2d>
	{
		neg = 1;
  802c15:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c22:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c25:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c28:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c30:	99                   	cltd   
  802c31:	f7 f9                	idiv   %ecx
  802c33:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c39:	8d 50 01             	lea    0x1(%eax),%edx
  802c3c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c3f:	89 c2                	mov    %eax,%edx
  802c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c44:	01 d0                	add    %edx,%eax
  802c46:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c49:	83 c2 30             	add    $0x30,%edx
  802c4c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c4e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c51:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c56:	f7 e9                	imul   %ecx
  802c58:	c1 fa 02             	sar    $0x2,%edx
  802c5b:	89 c8                	mov    %ecx,%eax
  802c5d:	c1 f8 1f             	sar    $0x1f,%eax
  802c60:	29 c2                	sub    %eax,%edx
  802c62:	89 d0                	mov    %edx,%eax
  802c64:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802c67:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c6b:	75 bb                	jne    802c28 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802c6d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802c74:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c77:	48                   	dec    %eax
  802c78:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802c7b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c7f:	74 3d                	je     802cbe <ltostr+0xc3>
		start = 1 ;
  802c81:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802c88:	eb 34                	jmp    802cbe <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802c8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c90:	01 d0                	add    %edx,%eax
  802c92:	8a 00                	mov    (%eax),%al
  802c94:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c9d:	01 c2                	add    %eax,%edx
  802c9f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ca5:	01 c8                	add    %ecx,%eax
  802ca7:	8a 00                	mov    (%eax),%al
  802ca9:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802cab:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cb1:	01 c2                	add    %eax,%edx
  802cb3:	8a 45 eb             	mov    -0x15(%ebp),%al
  802cb6:	88 02                	mov    %al,(%edx)
		start++ ;
  802cb8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802cbb:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802cbe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cc4:	7c c4                	jl     802c8a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802cc6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802cc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ccc:	01 d0                	add    %edx,%eax
  802cce:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802cd1:	90                   	nop
  802cd2:	c9                   	leave  
  802cd3:	c3                   	ret    

00802cd4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802cd4:	55                   	push   %ebp
  802cd5:	89 e5                	mov    %esp,%ebp
  802cd7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802cda:	ff 75 08             	pushl  0x8(%ebp)
  802cdd:	e8 c4 f9 ff ff       	call   8026a6 <strlen>
  802ce2:	83 c4 04             	add    $0x4,%esp
  802ce5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ce8:	ff 75 0c             	pushl  0xc(%ebp)
  802ceb:	e8 b6 f9 ff ff       	call   8026a6 <strlen>
  802cf0:	83 c4 04             	add    $0x4,%esp
  802cf3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802cf6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802cfd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d04:	eb 17                	jmp    802d1d <strcconcat+0x49>
		final[s] = str1[s] ;
  802d06:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d09:	8b 45 10             	mov    0x10(%ebp),%eax
  802d0c:	01 c2                	add    %eax,%edx
  802d0e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d11:	8b 45 08             	mov    0x8(%ebp),%eax
  802d14:	01 c8                	add    %ecx,%eax
  802d16:	8a 00                	mov    (%eax),%al
  802d18:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802d1a:	ff 45 fc             	incl   -0x4(%ebp)
  802d1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d20:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d23:	7c e1                	jl     802d06 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d25:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d2c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d33:	eb 1f                	jmp    802d54 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d38:	8d 50 01             	lea    0x1(%eax),%edx
  802d3b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d3e:	89 c2                	mov    %eax,%edx
  802d40:	8b 45 10             	mov    0x10(%ebp),%eax
  802d43:	01 c2                	add    %eax,%edx
  802d45:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d48:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d4b:	01 c8                	add    %ecx,%eax
  802d4d:	8a 00                	mov    (%eax),%al
  802d4f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d51:	ff 45 f8             	incl   -0x8(%ebp)
  802d54:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d57:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d5a:	7c d9                	jl     802d35 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802d5c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d5f:	8b 45 10             	mov    0x10(%ebp),%eax
  802d62:	01 d0                	add    %edx,%eax
  802d64:	c6 00 00             	movb   $0x0,(%eax)
}
  802d67:	90                   	nop
  802d68:	c9                   	leave  
  802d69:	c3                   	ret    

00802d6a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802d6a:	55                   	push   %ebp
  802d6b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802d6d:	8b 45 14             	mov    0x14(%ebp),%eax
  802d70:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802d76:	8b 45 14             	mov    0x14(%ebp),%eax
  802d79:	8b 00                	mov    (%eax),%eax
  802d7b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d82:	8b 45 10             	mov    0x10(%ebp),%eax
  802d85:	01 d0                	add    %edx,%eax
  802d87:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d8d:	eb 0c                	jmp    802d9b <strsplit+0x31>
			*string++ = 0;
  802d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d92:	8d 50 01             	lea    0x1(%eax),%edx
  802d95:	89 55 08             	mov    %edx,0x8(%ebp)
  802d98:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9e:	8a 00                	mov    (%eax),%al
  802da0:	84 c0                	test   %al,%al
  802da2:	74 18                	je     802dbc <strsplit+0x52>
  802da4:	8b 45 08             	mov    0x8(%ebp),%eax
  802da7:	8a 00                	mov    (%eax),%al
  802da9:	0f be c0             	movsbl %al,%eax
  802dac:	50                   	push   %eax
  802dad:	ff 75 0c             	pushl  0xc(%ebp)
  802db0:	e8 83 fa ff ff       	call   802838 <strchr>
  802db5:	83 c4 08             	add    $0x8,%esp
  802db8:	85 c0                	test   %eax,%eax
  802dba:	75 d3                	jne    802d8f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbf:	8a 00                	mov    (%eax),%al
  802dc1:	84 c0                	test   %al,%al
  802dc3:	74 5a                	je     802e1f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802dc5:	8b 45 14             	mov    0x14(%ebp),%eax
  802dc8:	8b 00                	mov    (%eax),%eax
  802dca:	83 f8 0f             	cmp    $0xf,%eax
  802dcd:	75 07                	jne    802dd6 <strsplit+0x6c>
		{
			return 0;
  802dcf:	b8 00 00 00 00       	mov    $0x0,%eax
  802dd4:	eb 66                	jmp    802e3c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802dd6:	8b 45 14             	mov    0x14(%ebp),%eax
  802dd9:	8b 00                	mov    (%eax),%eax
  802ddb:	8d 48 01             	lea    0x1(%eax),%ecx
  802dde:	8b 55 14             	mov    0x14(%ebp),%edx
  802de1:	89 0a                	mov    %ecx,(%edx)
  802de3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dea:	8b 45 10             	mov    0x10(%ebp),%eax
  802ded:	01 c2                	add    %eax,%edx
  802def:	8b 45 08             	mov    0x8(%ebp),%eax
  802df2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802df4:	eb 03                	jmp    802df9 <strsplit+0x8f>
			string++;
  802df6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802df9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dfc:	8a 00                	mov    (%eax),%al
  802dfe:	84 c0                	test   %al,%al
  802e00:	74 8b                	je     802d8d <strsplit+0x23>
  802e02:	8b 45 08             	mov    0x8(%ebp),%eax
  802e05:	8a 00                	mov    (%eax),%al
  802e07:	0f be c0             	movsbl %al,%eax
  802e0a:	50                   	push   %eax
  802e0b:	ff 75 0c             	pushl  0xc(%ebp)
  802e0e:	e8 25 fa ff ff       	call   802838 <strchr>
  802e13:	83 c4 08             	add    $0x8,%esp
  802e16:	85 c0                	test   %eax,%eax
  802e18:	74 dc                	je     802df6 <strsplit+0x8c>
			string++;
	}
  802e1a:	e9 6e ff ff ff       	jmp    802d8d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e1f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e20:	8b 45 14             	mov    0x14(%ebp),%eax
  802e23:	8b 00                	mov    (%eax),%eax
  802e25:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e2c:	8b 45 10             	mov    0x10(%ebp),%eax
  802e2f:	01 d0                	add    %edx,%eax
  802e31:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e37:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e3c:	c9                   	leave  
  802e3d:	c3                   	ret    

00802e3e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e3e:	55                   	push   %ebp
  802e3f:	89 e5                	mov    %esp,%ebp
  802e41:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e44:	8b 45 08             	mov    0x8(%ebp),%eax
  802e47:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e4a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e51:	eb 4a                	jmp    802e9d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e53:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e56:	8b 45 08             	mov    0x8(%ebp),%eax
  802e59:	01 c2                	add    %eax,%edx
  802e5b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e61:	01 c8                	add    %ecx,%eax
  802e63:	8a 00                	mov    (%eax),%al
  802e65:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802e67:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6d:	01 d0                	add    %edx,%eax
  802e6f:	8a 00                	mov    (%eax),%al
  802e71:	3c 40                	cmp    $0x40,%al
  802e73:	7e 25                	jle    802e9a <str2lower+0x5c>
  802e75:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e78:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e7b:	01 d0                	add    %edx,%eax
  802e7d:	8a 00                	mov    (%eax),%al
  802e7f:	3c 5a                	cmp    $0x5a,%al
  802e81:	7f 17                	jg     802e9a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802e83:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e86:	8b 45 08             	mov    0x8(%ebp),%eax
  802e89:	01 d0                	add    %edx,%eax
  802e8b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e8e:	8b 55 08             	mov    0x8(%ebp),%edx
  802e91:	01 ca                	add    %ecx,%edx
  802e93:	8a 12                	mov    (%edx),%dl
  802e95:	83 c2 20             	add    $0x20,%edx
  802e98:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e9a:	ff 45 fc             	incl   -0x4(%ebp)
  802e9d:	ff 75 0c             	pushl  0xc(%ebp)
  802ea0:	e8 01 f8 ff ff       	call   8026a6 <strlen>
  802ea5:	83 c4 04             	add    $0x4,%esp
  802ea8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802eab:	7f a6                	jg     802e53 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802ead:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802eb0:	c9                   	leave  
  802eb1:	c3                   	ret    

00802eb2 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802eb2:	55                   	push   %ebp
  802eb3:	89 e5                	mov    %esp,%ebp
  802eb5:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802eb8:	a1 10 60 80 00       	mov    0x806010,%eax
  802ebd:	85 c0                	test   %eax,%eax
  802ebf:	74 2d                	je     802eee <uheap_init+0x3c>
	{
		buddy_init();
  802ec1:	e8 e9 0d 00 00       	call   803caf <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ec6:	e8 93 0c 00 00       	call   803b5e <sys_get_uheap_strategy>
  802ecb:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802ed0:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802ed7:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802eda:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802ee1:	00 00 80 
		__firstTimeFlag = 0;
  802ee4:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802eeb:	00 00 00 
	}
}
  802eee:	90                   	nop
  802eef:	c9                   	leave  
  802ef0:	c3                   	ret    

00802ef1 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802ef1:	55                   	push   %ebp
  802ef2:	89 e5                	mov    %esp,%ebp
  802ef4:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  802efa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802efd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f00:	05 00 00 00 80       	add    $0x80000000,%eax
  802f05:	c1 e8 0c             	shr    $0xc,%eax
  802f08:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802f0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802f0e:	c9                   	leave  
  802f0f:	c3                   	ret    

00802f10 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802f10:	55                   	push   %ebp
  802f11:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802f13:	8b 45 08             	mov    0x8(%ebp),%eax
  802f16:	05 00 00 08 00       	add    $0x80000,%eax
  802f1b:	c1 e0 0c             	shl    $0xc,%eax
}
  802f1e:	5d                   	pop    %ebp
  802f1f:	c3                   	ret    

00802f20 <uremgap>:

void uremgap(uint32 curgap)
{
  802f20:	55                   	push   %ebp
  802f21:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802f23:	8b 45 08             	mov    0x8(%ebp),%eax
  802f26:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802f2d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f32:	74 1d                	je     802f51 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802f34:	8b 45 08             	mov    0x8(%ebp),%eax
  802f37:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802f3e:	8b 55 08             	mov    0x8(%ebp),%edx
  802f41:	8b 14 95 a0 63 ac 00 	mov    0xac63a0(,%edx,4),%edx
  802f48:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
  802f4f:	eb 0f                	jmp    802f60 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802f51:	8b 45 08             	mov    0x8(%ebp),%eax
  802f54:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802f5b:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802f60:	8b 45 08             	mov    0x8(%ebp),%eax
  802f63:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802f6a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f6f:	74 1d                	je     802f8e <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802f71:	8b 45 08             	mov    0x8(%ebp),%eax
  802f74:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802f7b:	8b 55 08             	mov    0x8(%ebp),%edx
  802f7e:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802f85:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802f8c:	eb 0f                	jmp    802f9d <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f91:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802f98:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa0:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802fa7:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802fab:	8b 45 08             	mov    0x8(%ebp),%eax
  802fae:	c7 04 85 a0 63 ac 00 	movl   $0xa0000000,0xac63a0(,%eax,4)
  802fb5:	00 00 00 a0 
}
  802fb9:	90                   	nop
  802fba:	5d                   	pop    %ebp
  802fbb:	c3                   	ret    

00802fbc <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802fbc:	55                   	push   %ebp
  802fbd:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802fbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fc2:	8b 55 08             	mov    0x8(%ebp),%edx
  802fc5:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)

    if (idxafter == UMAXXING)
  802fcc:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802fd3:	75 1a                	jne    802fef <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802fd5:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802fdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fde:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        UFirstGap = curgap;
  802fe5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe8:	a3 08 60 80 00       	mov    %eax,0x806008
  802fed:	eb 21                	jmp    803010 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802fef:	8b 45 08             	mov    0x8(%ebp),%eax
  802ff2:	8b 14 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%edx
  802ff9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ffc:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        unext[idxafter] = curgap;
  803003:	8b 45 08             	mov    0x8(%ebp),%eax
  803006:	8b 55 0c             	mov    0xc(%ebp),%edx
  803009:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  803010:	8b 45 0c             	mov    0xc(%ebp),%eax
  803013:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  80301a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80301f:	74 16                	je     803037 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803021:	8b 45 0c             	mov    0xc(%ebp),%eax
  803024:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  80302b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80302e:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803035:	eb 08                	jmp    80303f <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803037:	8b 45 0c             	mov    0xc(%ebp),%eax
  80303a:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  80303f:	90                   	nop
  803040:	5d                   	pop    %ebp
  803041:	c3                   	ret    

00803042 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803042:	55                   	push   %ebp
  803043:	89 e5                	mov    %esp,%ebp
  803045:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803048:	83 ec 0c             	sub    $0xc,%esp
  80304b:	68 00 10 00 00       	push   $0x1000
  803050:	e8 7b 00 00 00       	call   8030d0 <malloc>
  803055:	83 c4 10             	add    $0x10,%esp
  803058:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80305b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80305f:	75 07                	jne    803068 <create_buddy_space+0x26>
  803061:	b8 00 00 00 00       	mov    $0x0,%eax
  803066:	eb 22                	jmp    80308a <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803068:	83 ec 0c             	sub    $0xc,%esp
  80306b:	ff 75 f4             	pushl  -0xc(%ebp)
  80306e:	e8 7e fe ff ff       	call   802ef1 <ugetindex>
  803073:	83 c4 10             	add    $0x10,%esp
  803076:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803079:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307c:	c7 04 85 c0 63 b4 00 	movl   $0x1,0xb463c0(,%eax,4)
  803083:	01 00 00 00 
	return va;
  803087:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80308a:	c9                   	leave  
  80308b:	c3                   	ret    

0080308c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80308c:	55                   	push   %ebp
  80308d:	89 e5                	mov    %esp,%ebp
  80308f:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  803092:	8b 45 08             	mov    0x8(%ebp),%eax
  803095:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803098:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80309b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8030a0:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8030a3:	ff 75 08             	pushl  0x8(%ebp)
  8030a6:	e8 46 fe ff ff       	call   802ef1 <ugetindex>
  8030ab:	83 c4 04             	add    $0x4,%esp
  8030ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8030b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b4:	c7 04 85 c0 63 b4 00 	movl   $0x0,0xb463c0(,%eax,4)
  8030bb:	00 00 00 00 
	free(va);
  8030bf:	83 ec 0c             	sub    $0xc,%esp
  8030c2:	ff 75 08             	pushl  0x8(%ebp)
  8030c5:	e8 50 02 00 00       	call   80331a <free>
  8030ca:	83 c4 10             	add    $0x10,%esp
}
  8030cd:	90                   	nop
  8030ce:	c9                   	leave  
  8030cf:	c3                   	ret    

008030d0 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8030d0:	55                   	push   %ebp
  8030d1:	89 e5                	mov    %esp,%ebp
  8030d3:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8030d6:	e8 d7 fd ff ff       	call   802eb2 <uheap_init>
	if (size == 0) return NULL ;
  8030db:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030df:	75 0a                	jne    8030eb <malloc+0x1b>
  8030e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8030e6:	e9 2d 02 00 00       	jmp    803318 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8030eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8030ee:	83 c0 0a             	add    $0xa,%eax
  8030f1:	3d 00 08 00 00       	cmp    $0x800,%eax
  8030f6:	77 13                	ja     80310b <malloc+0x3b>
  8030f8:	83 ec 0c             	sub    $0xc,%esp
  8030fb:	ff 75 08             	pushl  0x8(%ebp)
  8030fe:	e8 66 0c 00 00       	call   803d69 <alloc_block>
  803103:	83 c4 10             	add    $0x10,%esp
  803106:	e9 0d 02 00 00       	jmp    803318 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80310b:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  803112:	8b 55 08             	mov    0x8(%ebp),%edx
  803115:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803118:	01 d0                	add    %edx,%eax
  80311a:	48                   	dec    %eax
  80311b:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80311e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803121:	ba 00 00 00 00       	mov    $0x0,%edx
  803126:	f7 75 ec             	divl   -0x14(%ebp)
  803129:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80312c:	29 d0                	sub    %edx,%eax
  80312e:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803131:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803138:	76 0a                	jbe    803144 <malloc+0x74>
  80313a:	b8 00 00 00 00       	mov    $0x0,%eax
  80313f:	e9 d4 01 00 00       	jmp    803318 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  803144:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80314b:	a1 08 60 80 00       	mov    0x806008,%eax
  803150:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803153:	eb 4b                	jmp    8031a0 <malloc+0xd0>
	{
		if(usz[cur] == size){
  803155:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803158:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80315f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803162:	75 08                	jne    80316c <malloc+0x9c>
			mx = cur;
  803164:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803167:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80316a:	eb 3d                	jmp    8031a9 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80316c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803173:	74 18                	je     80318d <malloc+0xbd>
  803175:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803178:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  80317f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803182:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803189:	39 c2                	cmp    %eax,%edx
  80318b:	73 06                	jae    803193 <malloc+0xc3>
  80318d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803190:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803193:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803196:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  80319d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031a0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8031a7:	75 ac                	jne    803155 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8031a9:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031b0:	0f 84 a3 00 00 00    	je     803259 <malloc+0x189>
  8031b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b9:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031c0:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031c3:	0f 86 90 00 00 00    	jbe    803259 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8031c9:	83 ec 0c             	sub    $0xc,%esp
  8031cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8031cf:	e8 3c fd ff ff       	call   802f10 <ugetaddr>
  8031d4:	83 c4 10             	add    $0x10,%esp
  8031d7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8031da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031dd:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031e4:	2b 45 08             	sub    0x8(%ebp),%eax
  8031e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8031ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ed:	c1 e8 0c             	shr    $0xc,%eax
  8031f0:	89 c2                	mov    %eax,%edx
  8031f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f5:	01 d0                	add    %edx,%eax
  8031f7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8031fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031fd:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  803204:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803207:	83 ec 0c             	sub    $0xc,%esp
  80320a:	ff 75 f0             	pushl  -0x10(%ebp)
  80320d:	e8 0e fd ff ff       	call   802f20 <uremgap>
  803212:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803215:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803218:	8b 55 08             	mov    0x8(%ebp),%edx
  80321b:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		usz[newadd] = newsz;
  803222:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803225:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803228:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uaddgap(prv, newadd);
  80322f:	83 ec 08             	sub    $0x8,%esp
  803232:	ff 75 dc             	pushl  -0x24(%ebp)
  803235:	ff 75 d8             	pushl  -0x28(%ebp)
  803238:	e8 7f fd ff ff       	call   802fbc <uaddgap>
  80323d:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803240:	83 ec 08             	sub    $0x8,%esp
  803243:	ff 75 08             	pushl  0x8(%ebp)
  803246:	ff 75 e4             	pushl  -0x1c(%ebp)
  803249:	e8 45 0a 00 00       	call   803c93 <sys_allocate_user_mem>
  80324e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803251:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803254:	e9 bf 00 00 00       	jmp    803318 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803259:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803260:	74 51                	je     8032b3 <malloc+0x1e3>
  803262:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803265:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80326c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80326f:	75 42                	jne    8032b3 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  803271:	83 ec 0c             	sub    $0xc,%esp
  803274:	ff 75 f0             	pushl  -0x10(%ebp)
  803277:	e8 94 fc ff ff       	call   802f10 <ugetaddr>
  80327c:	83 c4 10             	add    $0x10,%esp
  80327f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803282:	83 ec 0c             	sub    $0xc,%esp
  803285:	ff 75 f0             	pushl  -0x10(%ebp)
  803288:	e8 93 fc ff ff       	call   802f20 <uremgap>
  80328d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803290:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803293:	8b 55 08             	mov    0x8(%ebp),%edx
  803296:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80329d:	83 ec 08             	sub    $0x8,%esp
  8032a0:	ff 75 08             	pushl  0x8(%ebp)
  8032a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032a6:	e8 e8 09 00 00       	call   803c93 <sys_allocate_user_mem>
  8032ab:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8032ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b1:	eb 65                	jmp    803318 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8032b3:	a1 54 62 94 00       	mov    0x946254,%eax
  8032b8:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8032bd:	29 c2                	sub    %eax,%edx
  8032bf:	89 d0                	mov    %edx,%eax
  8032c1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032c4:	73 07                	jae    8032cd <malloc+0x1fd>
  8032c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8032cb:	eb 4b                	jmp    803318 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8032cd:	a1 54 62 94 00       	mov    0x946254,%eax
  8032d2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8032d5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032d8:	83 ec 0c             	sub    $0xc,%esp
  8032db:	50                   	push   %eax
  8032dc:	e8 10 fc ff ff       	call   802ef1 <ugetindex>
  8032e1:	83 c4 10             	add    $0x10,%esp
  8032e4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8032e7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8032ed:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uheapPageAllocBreak += size;
  8032f4:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8032fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8032fd:	01 d0                	add    %edx,%eax
  8032ff:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  803304:	83 ec 08             	sub    $0x8,%esp
  803307:	ff 75 08             	pushl  0x8(%ebp)
  80330a:	ff 75 d0             	pushl  -0x30(%ebp)
  80330d:	e8 81 09 00 00       	call   803c93 <sys_allocate_user_mem>
  803312:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803315:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803318:	c9                   	leave  
  803319:	c3                   	ret    

0080331a <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80331a:	55                   	push   %ebp
  80331b:	89 e5                	mov    %esp,%ebp
  80331d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803320:	8b 45 08             	mov    0x8(%ebp),%eax
  803323:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803326:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803329:	85 c0                	test   %eax,%eax
  80332b:	0f 89 fd 01 00 00    	jns    80352e <free+0x214>
  803331:	a1 54 62 94 00       	mov    0x946254,%eax
  803336:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803339:	0f 83 ef 01 00 00    	jae    80352e <free+0x214>
  80333f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803343:	0f 84 e5 01 00 00    	je     80352e <free+0x214>
	uint32 index = ugetindex((void*)va);
  803349:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80334c:	50                   	push   %eax
  80334d:	e8 9f fb ff ff       	call   802ef1 <ugetindex>
  803352:	83 c4 04             	add    $0x4,%esp
  803355:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803358:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80335b:	8b 04 85 c0 63 b4 00 	mov    0xb463c0(,%eax,4),%eax
  803362:	85 c0                	test   %eax,%eax
  803364:	74 13                	je     803379 <free+0x5f>
		free_block(virtual_address);
  803366:	83 ec 0c             	sub    $0xc,%esp
  803369:	ff 75 08             	pushl  0x8(%ebp)
  80336c:	e8 ae 0e 00 00       	call   80421f <free_block>
  803371:	83 c4 10             	add    $0x10,%esp
		return;
  803374:	e9 b9 01 00 00       	jmp    803532 <free+0x218>
	}
	uint32 size = usz[index];
  803379:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80337c:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803383:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803386:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803389:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80338c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803393:	a1 08 60 80 00       	mov    0x806008,%eax
  803398:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80339b:	eb 1b                	jmp    8033b8 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80339d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033a3:	73 1e                	jae    8033c3 <free+0xa9>
  8033a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ae:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8033b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033b8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8033bf:	75 dc                	jne    80339d <free+0x83>
  8033c1:	eb 01                	jmp    8033c4 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8033c3:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8033c4:	83 ec 08             	sub    $0x8,%esp
  8033c7:	ff 75 e0             	pushl  -0x20(%ebp)
  8033ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8033cd:	e8 ea fb ff ff       	call   802fbc <uaddgap>
  8033d2:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8033d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d8:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8033df:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8033e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033e5:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  8033ec:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8033ef:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8033f6:	74 55                	je     80344d <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8033f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033fb:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803402:	c1 e8 0c             	shr    $0xc,%eax
  803405:	89 c2                	mov    %eax,%edx
  803407:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80340a:	01 d0                	add    %edx,%eax
  80340c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80340f:	75 3c                	jne    80344d <free+0x133>
			usz[cur] += usz[nxt];
  803411:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803414:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  80341b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80341e:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803425:	01 c2                	add    %eax,%edx
  803427:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80342a:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[nxt] = 0;
  803431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803434:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  80343b:	00 00 00 00 
			uremgap(nxt);
  80343f:	83 ec 0c             	sub    $0xc,%esp
  803442:	ff 75 dc             	pushl  -0x24(%ebp)
  803445:	e8 d6 fa ff ff       	call   802f20 <uremgap>
  80344a:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80344d:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803454:	74 5b                	je     8034b1 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803456:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803459:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803460:	c1 e8 0c             	shr    $0xc,%eax
  803463:	89 c2                	mov    %eax,%edx
  803465:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803468:	01 d0                	add    %edx,%eax
  80346a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80346d:	75 42                	jne    8034b1 <free+0x197>
			usz[prv] += usz[cur];
  80346f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803472:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  803479:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80347c:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803483:	01 c2                	add    %eax,%edx
  803485:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803488:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[cur] = 0;
  80348f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803492:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803499:	00 00 00 00 
			uremgap(cur);
  80349d:	83 ec 0c             	sub    $0xc,%esp
  8034a0:	ff 75 e0             	pushl  -0x20(%ebp)
  8034a3:	e8 78 fa ff ff       	call   802f20 <uremgap>
  8034a8:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8034ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034ae:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8034b1:	83 ec 08             	sub    $0x8,%esp
  8034b4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8034ba:	e8 b8 07 00 00       	call   803c77 <sys_free_user_mem>
  8034bf:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8034c2:	eb 5c                	jmp    803520 <free+0x206>
		uint32 tmp = ULastGap;
  8034c4:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8034c9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8034cc:	83 ec 0c             	sub    $0xc,%esp
  8034cf:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034d2:	e8 39 fa ff ff       	call   802f10 <ugetaddr>
  8034d7:	83 c4 10             	add    $0x10,%esp
  8034da:	89 c2                	mov    %eax,%edx
  8034dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034df:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8034e6:	01 c2                	add    %eax,%edx
  8034e8:	a1 54 62 94 00       	mov    0x946254,%eax
  8034ed:	39 c2                	cmp    %eax,%edx
  8034ef:	75 40                	jne    803531 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8034f1:	83 ec 0c             	sub    $0xc,%esp
  8034f4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034f7:	e8 14 fa ff ff       	call   802f10 <ugetaddr>
  8034fc:	83 c4 10             	add    $0x10,%esp
  8034ff:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  803504:	83 ec 0c             	sub    $0xc,%esp
  803507:	ff 75 d4             	pushl  -0x2c(%ebp)
  80350a:	e8 11 fa ff ff       	call   802f20 <uremgap>
  80350f:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803512:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803515:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  80351c:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803520:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803525:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80352a:	75 98                	jne    8034c4 <free+0x1aa>
  80352c:	eb 04                	jmp    803532 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80352e:	90                   	nop
  80352f:	eb 01                	jmp    803532 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803531:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803532:	c9                   	leave  
  803533:	c3                   	ret    

00803534 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803534:	55                   	push   %ebp
  803535:	89 e5                	mov    %esp,%ebp
  803537:	83 ec 38             	sub    $0x38,%esp
  80353a:	8b 45 10             	mov    0x10(%ebp),%eax
  80353d:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803540:	e8 6d f9 ff ff       	call   802eb2 <uheap_init>
	if (size == 0) return NULL ;
  803545:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803549:	75 0a                	jne    803555 <smalloc+0x21>
  80354b:	b8 00 00 00 00       	mov    $0x0,%eax
  803550:	e9 93 00 00 00       	jmp    8035e8 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803555:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80355c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80355f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803562:	01 d0                	add    %edx,%eax
  803564:	48                   	dec    %eax
  803565:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803568:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80356b:	ba 00 00 00 00       	mov    $0x0,%edx
  803570:	f7 75 f4             	divl   -0xc(%ebp)
  803573:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803576:	29 d0                	sub    %edx,%eax
  803578:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80357b:	83 ec 0c             	sub    $0xc,%esp
  80357e:	ff 75 ec             	pushl  -0x14(%ebp)
  803581:	e8 4a fb ff ff       	call   8030d0 <malloc>
  803586:	83 c4 10             	add    $0x10,%esp
  803589:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80358c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803590:	75 07                	jne    803599 <smalloc+0x65>
  803592:	b8 00 00 00 00       	mov    $0x0,%eax
  803597:	eb 4f                	jmp    8035e8 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803599:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80359d:	ff 75 e8             	pushl  -0x18(%ebp)
  8035a0:	50                   	push   %eax
  8035a1:	ff 75 0c             	pushl  0xc(%ebp)
  8035a4:	ff 75 08             	pushl  0x8(%ebp)
  8035a7:	e8 87 03 00 00       	call   803933 <sys_create_shared_object>
  8035ac:	83 c4 10             	add    $0x10,%esp
  8035af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8035b2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8035b6:	7f 15                	jg     8035cd <smalloc+0x99>
		free(va);
  8035b8:	83 ec 0c             	sub    $0xc,%esp
  8035bb:	ff 75 e8             	pushl  -0x18(%ebp)
  8035be:	e8 57 fd ff ff       	call   80331a <free>
  8035c3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8035c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8035cb:	eb 1b                	jmp    8035e8 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8035cd:	83 ec 0c             	sub    $0xc,%esp
  8035d0:	ff 75 e8             	pushl  -0x18(%ebp)
  8035d3:	e8 19 f9 ff ff       	call   802ef1 <ugetindex>
  8035d8:	83 c4 10             	add    $0x10,%esp
  8035db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8035de:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  8035e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8035e8:	c9                   	leave  
  8035e9:	c3                   	ret    

008035ea <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8035ea:	55                   	push   %ebp
  8035eb:	89 e5                	mov    %esp,%ebp
  8035ed:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8035f0:	e8 bd f8 ff ff       	call   802eb2 <uheap_init>
	//==============================================================
	int size = 0;
  8035f5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8035fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ff:	83 ec 04             	sub    $0x4,%esp
  803602:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803605:	52                   	push   %edx
  803606:	ff 75 0c             	pushl  0xc(%ebp)
  803609:	50                   	push   %eax
  80360a:	e8 4e 03 00 00       	call   80395d <sys_get_share_info>
  80360f:	83 c4 10             	add    $0x10,%esp
  803612:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  803615:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803619:	7f 0a                	jg     803625 <sget+0x3b>
  80361b:	b8 00 00 00 00       	mov    $0x0,%eax
  803620:	e9 91 00 00 00       	jmp    8036b6 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  803625:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80362c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80362f:	89 c2                	mov    %eax,%edx
  803631:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803634:	01 d0                	add    %edx,%eax
  803636:	48                   	dec    %eax
  803637:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80363a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80363d:	ba 00 00 00 00       	mov    $0x0,%edx
  803642:	f7 75 f0             	divl   -0x10(%ebp)
  803645:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803648:	29 d0                	sub    %edx,%eax
  80364a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80364d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803650:	83 ec 0c             	sub    $0xc,%esp
  803653:	50                   	push   %eax
  803654:	e8 77 fa ff ff       	call   8030d0 <malloc>
  803659:	83 c4 10             	add    $0x10,%esp
  80365c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80365f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803663:	75 07                	jne    80366c <sget+0x82>
  803665:	b8 00 00 00 00       	mov    $0x0,%eax
  80366a:	eb 4a                	jmp    8036b6 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80366c:	83 ec 08             	sub    $0x8,%esp
  80366f:	ff 75 e8             	pushl  -0x18(%ebp)
  803672:	ff 75 f4             	pushl  -0xc(%ebp)
  803675:	e8 01 03 00 00       	call   80397b <sys_get_shared_object>
  80367a:	83 c4 10             	add    $0x10,%esp
  80367d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  803680:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803684:	74 15                	je     80369b <sget+0xb1>
		free(va);
  803686:	83 ec 0c             	sub    $0xc,%esp
  803689:	ff 75 e8             	pushl  -0x18(%ebp)
  80368c:	e8 89 fc ff ff       	call   80331a <free>
  803691:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803694:	b8 00 00 00 00       	mov    $0x0,%eax
  803699:	eb 1b                	jmp    8036b6 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80369b:	83 ec 0c             	sub    $0xc,%esp
  80369e:	ff 75 e8             	pushl  -0x18(%ebp)
  8036a1:	e8 4b f8 ff ff       	call   802ef1 <ugetindex>
  8036a6:	83 c4 10             	add    $0x10,%esp
  8036a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8036ac:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  8036b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8036b6:	c9                   	leave  
  8036b7:	c3                   	ret    

008036b8 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8036b8:	55                   	push   %ebp
  8036b9:	89 e5                	mov    %esp,%ebp
  8036bb:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8036be:	8b 45 08             	mov    0x8(%ebp),%eax
  8036c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8036c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036c7:	85 c0                	test   %eax,%eax
  8036c9:	79 6b                	jns    803736 <sfree+0x7e>
  8036cb:	a1 54 62 94 00       	mov    0x946254,%eax
  8036d0:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8036d3:	73 61                	jae    803736 <sfree+0x7e>
  8036d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036d8:	25 ff 0f 00 00       	and    $0xfff,%eax
  8036dd:	85 c0                	test   %eax,%eax
  8036df:	75 55                	jne    803736 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8036e1:	ff 75 08             	pushl  0x8(%ebp)
  8036e4:	e8 08 f8 ff ff       	call   802ef1 <ugetindex>
  8036e9:	83 c4 04             	add    $0x4,%esp
  8036ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8036ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036f2:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8036f9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8036fc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803700:	74 37                	je     803739 <sfree+0x81>
  803702:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803705:	83 ec 08             	sub    $0x8,%esp
  803708:	ff 75 08             	pushl  0x8(%ebp)
  80370b:	50                   	push   %eax
  80370c:	e8 87 02 00 00       	call   803998 <sys_delete_shared_object>
  803711:	83 c4 10             	add    $0x10,%esp
  803714:	85 c0                	test   %eax,%eax
  803716:	75 21                	jne    803739 <sfree+0x81>
	Shared_ID[i]=0;
  803718:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80371b:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803722:	00 00 00 00 
	free(virtual_address);
  803726:	83 ec 0c             	sub    $0xc,%esp
  803729:	ff 75 08             	pushl  0x8(%ebp)
  80372c:	e8 e9 fb ff ff       	call   80331a <free>
  803731:	83 c4 10             	add    $0x10,%esp
  803734:	eb 04                	jmp    80373a <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803736:	90                   	nop
  803737:	eb 01                	jmp    80373a <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803739:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  80373a:	c9                   	leave  
  80373b:	c3                   	ret    

0080373c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80373c:	55                   	push   %ebp
  80373d:	89 e5                	mov    %esp,%ebp
  80373f:	57                   	push   %edi
  803740:	56                   	push   %esi
  803741:	53                   	push   %ebx
  803742:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803745:	8b 45 08             	mov    0x8(%ebp),%eax
  803748:	8b 55 0c             	mov    0xc(%ebp),%edx
  80374b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80374e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803751:	8b 7d 18             	mov    0x18(%ebp),%edi
  803754:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803757:	cd 30                	int    $0x30
  803759:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80375c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80375f:	83 c4 10             	add    $0x10,%esp
  803762:	5b                   	pop    %ebx
  803763:	5e                   	pop    %esi
  803764:	5f                   	pop    %edi
  803765:	5d                   	pop    %ebp
  803766:	c3                   	ret    

00803767 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803767:	55                   	push   %ebp
  803768:	89 e5                	mov    %esp,%ebp
  80376a:	83 ec 04             	sub    $0x4,%esp
  80376d:	8b 45 10             	mov    0x10(%ebp),%eax
  803770:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803773:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803776:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80377a:	8b 45 08             	mov    0x8(%ebp),%eax
  80377d:	6a 00                	push   $0x0
  80377f:	51                   	push   %ecx
  803780:	52                   	push   %edx
  803781:	ff 75 0c             	pushl  0xc(%ebp)
  803784:	50                   	push   %eax
  803785:	6a 00                	push   $0x0
  803787:	e8 b0 ff ff ff       	call   80373c <syscall>
  80378c:	83 c4 18             	add    $0x18,%esp
}
  80378f:	90                   	nop
  803790:	c9                   	leave  
  803791:	c3                   	ret    

00803792 <sys_cgetc>:

int
sys_cgetc(void)
{
  803792:	55                   	push   %ebp
  803793:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803795:	6a 00                	push   $0x0
  803797:	6a 00                	push   $0x0
  803799:	6a 00                	push   $0x0
  80379b:	6a 00                	push   $0x0
  80379d:	6a 00                	push   $0x0
  80379f:	6a 02                	push   $0x2
  8037a1:	e8 96 ff ff ff       	call   80373c <syscall>
  8037a6:	83 c4 18             	add    $0x18,%esp
}
  8037a9:	c9                   	leave  
  8037aa:	c3                   	ret    

008037ab <sys_lock_cons>:

void sys_lock_cons(void)
{
  8037ab:	55                   	push   %ebp
  8037ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8037ae:	6a 00                	push   $0x0
  8037b0:	6a 00                	push   $0x0
  8037b2:	6a 00                	push   $0x0
  8037b4:	6a 00                	push   $0x0
  8037b6:	6a 00                	push   $0x0
  8037b8:	6a 03                	push   $0x3
  8037ba:	e8 7d ff ff ff       	call   80373c <syscall>
  8037bf:	83 c4 18             	add    $0x18,%esp
}
  8037c2:	90                   	nop
  8037c3:	c9                   	leave  
  8037c4:	c3                   	ret    

008037c5 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8037c5:	55                   	push   %ebp
  8037c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8037c8:	6a 00                	push   $0x0
  8037ca:	6a 00                	push   $0x0
  8037cc:	6a 00                	push   $0x0
  8037ce:	6a 00                	push   $0x0
  8037d0:	6a 00                	push   $0x0
  8037d2:	6a 04                	push   $0x4
  8037d4:	e8 63 ff ff ff       	call   80373c <syscall>
  8037d9:	83 c4 18             	add    $0x18,%esp
}
  8037dc:	90                   	nop
  8037dd:	c9                   	leave  
  8037de:	c3                   	ret    

008037df <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8037df:	55                   	push   %ebp
  8037e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8037e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8037e8:	6a 00                	push   $0x0
  8037ea:	6a 00                	push   $0x0
  8037ec:	6a 00                	push   $0x0
  8037ee:	52                   	push   %edx
  8037ef:	50                   	push   %eax
  8037f0:	6a 08                	push   $0x8
  8037f2:	e8 45 ff ff ff       	call   80373c <syscall>
  8037f7:	83 c4 18             	add    $0x18,%esp
}
  8037fa:	c9                   	leave  
  8037fb:	c3                   	ret    

008037fc <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8037fc:	55                   	push   %ebp
  8037fd:	89 e5                	mov    %esp,%ebp
  8037ff:	56                   	push   %esi
  803800:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803801:	8b 75 18             	mov    0x18(%ebp),%esi
  803804:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803807:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80380a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80380d:	8b 45 08             	mov    0x8(%ebp),%eax
  803810:	56                   	push   %esi
  803811:	53                   	push   %ebx
  803812:	51                   	push   %ecx
  803813:	52                   	push   %edx
  803814:	50                   	push   %eax
  803815:	6a 09                	push   $0x9
  803817:	e8 20 ff ff ff       	call   80373c <syscall>
  80381c:	83 c4 18             	add    $0x18,%esp
}
  80381f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803822:	5b                   	pop    %ebx
  803823:	5e                   	pop    %esi
  803824:	5d                   	pop    %ebp
  803825:	c3                   	ret    

00803826 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803826:	55                   	push   %ebp
  803827:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803829:	6a 00                	push   $0x0
  80382b:	6a 00                	push   $0x0
  80382d:	6a 00                	push   $0x0
  80382f:	6a 00                	push   $0x0
  803831:	ff 75 08             	pushl  0x8(%ebp)
  803834:	6a 0a                	push   $0xa
  803836:	e8 01 ff ff ff       	call   80373c <syscall>
  80383b:	83 c4 18             	add    $0x18,%esp
}
  80383e:	c9                   	leave  
  80383f:	c3                   	ret    

00803840 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803840:	55                   	push   %ebp
  803841:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803843:	6a 00                	push   $0x0
  803845:	6a 00                	push   $0x0
  803847:	6a 00                	push   $0x0
  803849:	ff 75 0c             	pushl  0xc(%ebp)
  80384c:	ff 75 08             	pushl  0x8(%ebp)
  80384f:	6a 0b                	push   $0xb
  803851:	e8 e6 fe ff ff       	call   80373c <syscall>
  803856:	83 c4 18             	add    $0x18,%esp
}
  803859:	c9                   	leave  
  80385a:	c3                   	ret    

0080385b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80385b:	55                   	push   %ebp
  80385c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80385e:	6a 00                	push   $0x0
  803860:	6a 00                	push   $0x0
  803862:	6a 00                	push   $0x0
  803864:	6a 00                	push   $0x0
  803866:	6a 00                	push   $0x0
  803868:	6a 0c                	push   $0xc
  80386a:	e8 cd fe ff ff       	call   80373c <syscall>
  80386f:	83 c4 18             	add    $0x18,%esp
}
  803872:	c9                   	leave  
  803873:	c3                   	ret    

00803874 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803874:	55                   	push   %ebp
  803875:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803877:	6a 00                	push   $0x0
  803879:	6a 00                	push   $0x0
  80387b:	6a 00                	push   $0x0
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 0d                	push   $0xd
  803883:	e8 b4 fe ff ff       	call   80373c <syscall>
  803888:	83 c4 18             	add    $0x18,%esp
}
  80388b:	c9                   	leave  
  80388c:	c3                   	ret    

0080388d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80388d:	55                   	push   %ebp
  80388e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803890:	6a 00                	push   $0x0
  803892:	6a 00                	push   $0x0
  803894:	6a 00                	push   $0x0
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 0e                	push   $0xe
  80389c:	e8 9b fe ff ff       	call   80373c <syscall>
  8038a1:	83 c4 18             	add    $0x18,%esp
}
  8038a4:	c9                   	leave  
  8038a5:	c3                   	ret    

008038a6 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8038a6:	55                   	push   %ebp
  8038a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8038a9:	6a 00                	push   $0x0
  8038ab:	6a 00                	push   $0x0
  8038ad:	6a 00                	push   $0x0
  8038af:	6a 00                	push   $0x0
  8038b1:	6a 00                	push   $0x0
  8038b3:	6a 0f                	push   $0xf
  8038b5:	e8 82 fe ff ff       	call   80373c <syscall>
  8038ba:	83 c4 18             	add    $0x18,%esp
}
  8038bd:	c9                   	leave  
  8038be:	c3                   	ret    

008038bf <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8038bf:	55                   	push   %ebp
  8038c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8038c2:	6a 00                	push   $0x0
  8038c4:	6a 00                	push   $0x0
  8038c6:	6a 00                	push   $0x0
  8038c8:	6a 00                	push   $0x0
  8038ca:	ff 75 08             	pushl  0x8(%ebp)
  8038cd:	6a 10                	push   $0x10
  8038cf:	e8 68 fe ff ff       	call   80373c <syscall>
  8038d4:	83 c4 18             	add    $0x18,%esp
}
  8038d7:	c9                   	leave  
  8038d8:	c3                   	ret    

008038d9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8038d9:	55                   	push   %ebp
  8038da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8038dc:	6a 00                	push   $0x0
  8038de:	6a 00                	push   $0x0
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 00                	push   $0x0
  8038e4:	6a 00                	push   $0x0
  8038e6:	6a 11                	push   $0x11
  8038e8:	e8 4f fe ff ff       	call   80373c <syscall>
  8038ed:	83 c4 18             	add    $0x18,%esp
}
  8038f0:	90                   	nop
  8038f1:	c9                   	leave  
  8038f2:	c3                   	ret    

008038f3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8038f3:	55                   	push   %ebp
  8038f4:	89 e5                	mov    %esp,%ebp
  8038f6:	83 ec 04             	sub    $0x4,%esp
  8038f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8038fc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8038ff:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803903:	6a 00                	push   $0x0
  803905:	6a 00                	push   $0x0
  803907:	6a 00                	push   $0x0
  803909:	6a 00                	push   $0x0
  80390b:	50                   	push   %eax
  80390c:	6a 01                	push   $0x1
  80390e:	e8 29 fe ff ff       	call   80373c <syscall>
  803913:	83 c4 18             	add    $0x18,%esp
}
  803916:	90                   	nop
  803917:	c9                   	leave  
  803918:	c3                   	ret    

00803919 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803919:	55                   	push   %ebp
  80391a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80391c:	6a 00                	push   $0x0
  80391e:	6a 00                	push   $0x0
  803920:	6a 00                	push   $0x0
  803922:	6a 00                	push   $0x0
  803924:	6a 00                	push   $0x0
  803926:	6a 14                	push   $0x14
  803928:	e8 0f fe ff ff       	call   80373c <syscall>
  80392d:	83 c4 18             	add    $0x18,%esp
}
  803930:	90                   	nop
  803931:	c9                   	leave  
  803932:	c3                   	ret    

00803933 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803933:	55                   	push   %ebp
  803934:	89 e5                	mov    %esp,%ebp
  803936:	83 ec 04             	sub    $0x4,%esp
  803939:	8b 45 10             	mov    0x10(%ebp),%eax
  80393c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80393f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803942:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803946:	8b 45 08             	mov    0x8(%ebp),%eax
  803949:	6a 00                	push   $0x0
  80394b:	51                   	push   %ecx
  80394c:	52                   	push   %edx
  80394d:	ff 75 0c             	pushl  0xc(%ebp)
  803950:	50                   	push   %eax
  803951:	6a 15                	push   $0x15
  803953:	e8 e4 fd ff ff       	call   80373c <syscall>
  803958:	83 c4 18             	add    $0x18,%esp
}
  80395b:	c9                   	leave  
  80395c:	c3                   	ret    

0080395d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80395d:	55                   	push   %ebp
  80395e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803960:	8b 55 10             	mov    0x10(%ebp),%edx
  803963:	8b 45 0c             	mov    0xc(%ebp),%eax
  803966:	6a 00                	push   $0x0
  803968:	6a 00                	push   $0x0
  80396a:	52                   	push   %edx
  80396b:	50                   	push   %eax
  80396c:	ff 75 08             	pushl  0x8(%ebp)
  80396f:	6a 16                	push   $0x16
  803971:	e8 c6 fd ff ff       	call   80373c <syscall>
  803976:	83 c4 18             	add    $0x18,%esp
}
  803979:	c9                   	leave  
  80397a:	c3                   	ret    

0080397b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80397b:	55                   	push   %ebp
  80397c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80397e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803981:	8b 45 08             	mov    0x8(%ebp),%eax
  803984:	6a 00                	push   $0x0
  803986:	6a 00                	push   $0x0
  803988:	6a 00                	push   $0x0
  80398a:	52                   	push   %edx
  80398b:	50                   	push   %eax
  80398c:	6a 17                	push   $0x17
  80398e:	e8 a9 fd ff ff       	call   80373c <syscall>
  803993:	83 c4 18             	add    $0x18,%esp
}
  803996:	c9                   	leave  
  803997:	c3                   	ret    

00803998 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803998:	55                   	push   %ebp
  803999:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80399b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80399e:	8b 45 08             	mov    0x8(%ebp),%eax
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	6a 00                	push   $0x0
  8039a7:	52                   	push   %edx
  8039a8:	50                   	push   %eax
  8039a9:	6a 18                	push   $0x18
  8039ab:	e8 8c fd ff ff       	call   80373c <syscall>
  8039b0:	83 c4 18             	add    $0x18,%esp
}
  8039b3:	c9                   	leave  
  8039b4:	c3                   	ret    

008039b5 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8039b5:	55                   	push   %ebp
  8039b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8039b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8039bb:	6a 00                	push   $0x0
  8039bd:	ff 75 14             	pushl  0x14(%ebp)
  8039c0:	ff 75 10             	pushl  0x10(%ebp)
  8039c3:	ff 75 0c             	pushl  0xc(%ebp)
  8039c6:	50                   	push   %eax
  8039c7:	6a 19                	push   $0x19
  8039c9:	e8 6e fd ff ff       	call   80373c <syscall>
  8039ce:	83 c4 18             	add    $0x18,%esp
}
  8039d1:	c9                   	leave  
  8039d2:	c3                   	ret    

008039d3 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8039d3:	55                   	push   %ebp
  8039d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8039d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d9:	6a 00                	push   $0x0
  8039db:	6a 00                	push   $0x0
  8039dd:	6a 00                	push   $0x0
  8039df:	6a 00                	push   $0x0
  8039e1:	50                   	push   %eax
  8039e2:	6a 1a                	push   $0x1a
  8039e4:	e8 53 fd ff ff       	call   80373c <syscall>
  8039e9:	83 c4 18             	add    $0x18,%esp
}
  8039ec:	90                   	nop
  8039ed:	c9                   	leave  
  8039ee:	c3                   	ret    

008039ef <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8039ef:	55                   	push   %ebp
  8039f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8039f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f5:	6a 00                	push   $0x0
  8039f7:	6a 00                	push   $0x0
  8039f9:	6a 00                	push   $0x0
  8039fb:	6a 00                	push   $0x0
  8039fd:	50                   	push   %eax
  8039fe:	6a 1b                	push   $0x1b
  803a00:	e8 37 fd ff ff       	call   80373c <syscall>
  803a05:	83 c4 18             	add    $0x18,%esp
}
  803a08:	c9                   	leave  
  803a09:	c3                   	ret    

00803a0a <sys_getenvid>:

int32 sys_getenvid(void)
{
  803a0a:	55                   	push   %ebp
  803a0b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803a0d:	6a 00                	push   $0x0
  803a0f:	6a 00                	push   $0x0
  803a11:	6a 00                	push   $0x0
  803a13:	6a 00                	push   $0x0
  803a15:	6a 00                	push   $0x0
  803a17:	6a 05                	push   $0x5
  803a19:	e8 1e fd ff ff       	call   80373c <syscall>
  803a1e:	83 c4 18             	add    $0x18,%esp
}
  803a21:	c9                   	leave  
  803a22:	c3                   	ret    

00803a23 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803a23:	55                   	push   %ebp
  803a24:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803a26:	6a 00                	push   $0x0
  803a28:	6a 00                	push   $0x0
  803a2a:	6a 00                	push   $0x0
  803a2c:	6a 00                	push   $0x0
  803a2e:	6a 00                	push   $0x0
  803a30:	6a 06                	push   $0x6
  803a32:	e8 05 fd ff ff       	call   80373c <syscall>
  803a37:	83 c4 18             	add    $0x18,%esp
}
  803a3a:	c9                   	leave  
  803a3b:	c3                   	ret    

00803a3c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803a3c:	55                   	push   %ebp
  803a3d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803a3f:	6a 00                	push   $0x0
  803a41:	6a 00                	push   $0x0
  803a43:	6a 00                	push   $0x0
  803a45:	6a 00                	push   $0x0
  803a47:	6a 00                	push   $0x0
  803a49:	6a 07                	push   $0x7
  803a4b:	e8 ec fc ff ff       	call   80373c <syscall>
  803a50:	83 c4 18             	add    $0x18,%esp
}
  803a53:	c9                   	leave  
  803a54:	c3                   	ret    

00803a55 <sys_exit_env>:


void sys_exit_env(void)
{
  803a55:	55                   	push   %ebp
  803a56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803a58:	6a 00                	push   $0x0
  803a5a:	6a 00                	push   $0x0
  803a5c:	6a 00                	push   $0x0
  803a5e:	6a 00                	push   $0x0
  803a60:	6a 00                	push   $0x0
  803a62:	6a 1c                	push   $0x1c
  803a64:	e8 d3 fc ff ff       	call   80373c <syscall>
  803a69:	83 c4 18             	add    $0x18,%esp
}
  803a6c:	90                   	nop
  803a6d:	c9                   	leave  
  803a6e:	c3                   	ret    

00803a6f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803a6f:	55                   	push   %ebp
  803a70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803a72:	6a 00                	push   $0x0
  803a74:	6a 00                	push   $0x0
  803a76:	ff 75 10             	pushl  0x10(%ebp)
  803a79:	ff 75 0c             	pushl  0xc(%ebp)
  803a7c:	ff 75 08             	pushl  0x8(%ebp)
  803a7f:	6a 13                	push   $0x13
  803a81:	e8 b6 fc ff ff       	call   80373c <syscall>
  803a86:	83 c4 18             	add    $0x18,%esp
	return ;
  803a89:	90                   	nop
}
  803a8a:	c9                   	leave  
  803a8b:	c3                   	ret    

00803a8c <sys_rcr2>:
uint32 sys_rcr2()
{
  803a8c:	55                   	push   %ebp
  803a8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803a8f:	6a 00                	push   $0x0
  803a91:	6a 00                	push   $0x0
  803a93:	6a 00                	push   $0x0
  803a95:	6a 00                	push   $0x0
  803a97:	6a 00                	push   $0x0
  803a99:	6a 1e                	push   $0x1e
  803a9b:	e8 9c fc ff ff       	call   80373c <syscall>
  803aa0:	83 c4 18             	add    $0x18,%esp
}
  803aa3:	c9                   	leave  
  803aa4:	c3                   	ret    

00803aa5 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803aa5:	55                   	push   %ebp
  803aa6:	89 e5                	mov    %esp,%ebp
  803aa8:	83 ec 04             	sub    $0x4,%esp
  803aab:	8b 45 08             	mov    0x8(%ebp),%eax
  803aae:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803ab1:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803ab5:	6a 00                	push   $0x0
  803ab7:	6a 00                	push   $0x0
  803ab9:	6a 00                	push   $0x0
  803abb:	6a 00                	push   $0x0
  803abd:	50                   	push   %eax
  803abe:	6a 1f                	push   $0x1f
  803ac0:	e8 77 fc ff ff       	call   80373c <syscall>
  803ac5:	83 c4 18             	add    $0x18,%esp
	return ;
  803ac8:	90                   	nop
}
  803ac9:	c9                   	leave  
  803aca:	c3                   	ret    

00803acb <rsttst>:
void rsttst()
{
  803acb:	55                   	push   %ebp
  803acc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803ace:	6a 00                	push   $0x0
  803ad0:	6a 00                	push   $0x0
  803ad2:	6a 00                	push   $0x0
  803ad4:	6a 00                	push   $0x0
  803ad6:	6a 00                	push   $0x0
  803ad8:	6a 21                	push   $0x21
  803ada:	e8 5d fc ff ff       	call   80373c <syscall>
  803adf:	83 c4 18             	add    $0x18,%esp
	return ;
  803ae2:	90                   	nop
}
  803ae3:	c9                   	leave  
  803ae4:	c3                   	ret    

00803ae5 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803ae5:	55                   	push   %ebp
  803ae6:	89 e5                	mov    %esp,%ebp
  803ae8:	83 ec 04             	sub    $0x4,%esp
  803aeb:	8b 45 14             	mov    0x14(%ebp),%eax
  803aee:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803af1:	8b 55 18             	mov    0x18(%ebp),%edx
  803af4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803af8:	52                   	push   %edx
  803af9:	50                   	push   %eax
  803afa:	ff 75 10             	pushl  0x10(%ebp)
  803afd:	ff 75 0c             	pushl  0xc(%ebp)
  803b00:	ff 75 08             	pushl  0x8(%ebp)
  803b03:	6a 20                	push   $0x20
  803b05:	e8 32 fc ff ff       	call   80373c <syscall>
  803b0a:	83 c4 18             	add    $0x18,%esp
	return ;
  803b0d:	90                   	nop
}
  803b0e:	c9                   	leave  
  803b0f:	c3                   	ret    

00803b10 <chktst>:
void chktst(uint32 n)
{
  803b10:	55                   	push   %ebp
  803b11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803b13:	6a 00                	push   $0x0
  803b15:	6a 00                	push   $0x0
  803b17:	6a 00                	push   $0x0
  803b19:	6a 00                	push   $0x0
  803b1b:	ff 75 08             	pushl  0x8(%ebp)
  803b1e:	6a 22                	push   $0x22
  803b20:	e8 17 fc ff ff       	call   80373c <syscall>
  803b25:	83 c4 18             	add    $0x18,%esp
	return ;
  803b28:	90                   	nop
}
  803b29:	c9                   	leave  
  803b2a:	c3                   	ret    

00803b2b <inctst>:

void inctst()
{
  803b2b:	55                   	push   %ebp
  803b2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803b2e:	6a 00                	push   $0x0
  803b30:	6a 00                	push   $0x0
  803b32:	6a 00                	push   $0x0
  803b34:	6a 00                	push   $0x0
  803b36:	6a 00                	push   $0x0
  803b38:	6a 23                	push   $0x23
  803b3a:	e8 fd fb ff ff       	call   80373c <syscall>
  803b3f:	83 c4 18             	add    $0x18,%esp
	return ;
  803b42:	90                   	nop
}
  803b43:	c9                   	leave  
  803b44:	c3                   	ret    

00803b45 <gettst>:
uint32 gettst()
{
  803b45:	55                   	push   %ebp
  803b46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803b48:	6a 00                	push   $0x0
  803b4a:	6a 00                	push   $0x0
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 00                	push   $0x0
  803b52:	6a 24                	push   $0x24
  803b54:	e8 e3 fb ff ff       	call   80373c <syscall>
  803b59:	83 c4 18             	add    $0x18,%esp
}
  803b5c:	c9                   	leave  
  803b5d:	c3                   	ret    

00803b5e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803b5e:	55                   	push   %ebp
  803b5f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803b61:	6a 00                	push   $0x0
  803b63:	6a 00                	push   $0x0
  803b65:	6a 00                	push   $0x0
  803b67:	6a 00                	push   $0x0
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 25                	push   $0x25
  803b6d:	e8 ca fb ff ff       	call   80373c <syscall>
  803b72:	83 c4 18             	add    $0x18,%esp
  803b75:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803b7a:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803b7f:	c9                   	leave  
  803b80:	c3                   	ret    

00803b81 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803b81:	55                   	push   %ebp
  803b82:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803b84:	8b 45 08             	mov    0x8(%ebp),%eax
  803b87:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803b8c:	6a 00                	push   $0x0
  803b8e:	6a 00                	push   $0x0
  803b90:	6a 00                	push   $0x0
  803b92:	6a 00                	push   $0x0
  803b94:	ff 75 08             	pushl  0x8(%ebp)
  803b97:	6a 26                	push   $0x26
  803b99:	e8 9e fb ff ff       	call   80373c <syscall>
  803b9e:	83 c4 18             	add    $0x18,%esp
	return ;
  803ba1:	90                   	nop
}
  803ba2:	c9                   	leave  
  803ba3:	c3                   	ret    

00803ba4 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803ba4:	55                   	push   %ebp
  803ba5:	89 e5                	mov    %esp,%ebp
  803ba7:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803ba8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803bab:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803bae:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bb1:	8b 45 08             	mov    0x8(%ebp),%eax
  803bb4:	6a 00                	push   $0x0
  803bb6:	53                   	push   %ebx
  803bb7:	51                   	push   %ecx
  803bb8:	52                   	push   %edx
  803bb9:	50                   	push   %eax
  803bba:	6a 27                	push   $0x27
  803bbc:	e8 7b fb ff ff       	call   80373c <syscall>
  803bc1:	83 c4 18             	add    $0x18,%esp
}
  803bc4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803bc7:	c9                   	leave  
  803bc8:	c3                   	ret    

00803bc9 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803bc9:	55                   	push   %ebp
  803bca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803bcc:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd2:	6a 00                	push   $0x0
  803bd4:	6a 00                	push   $0x0
  803bd6:	6a 00                	push   $0x0
  803bd8:	52                   	push   %edx
  803bd9:	50                   	push   %eax
  803bda:	6a 28                	push   $0x28
  803bdc:	e8 5b fb ff ff       	call   80373c <syscall>
  803be1:	83 c4 18             	add    $0x18,%esp
}
  803be4:	c9                   	leave  
  803be5:	c3                   	ret    

00803be6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803be6:	55                   	push   %ebp
  803be7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803be9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803bec:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bef:	8b 45 08             	mov    0x8(%ebp),%eax
  803bf2:	6a 00                	push   $0x0
  803bf4:	51                   	push   %ecx
  803bf5:	ff 75 10             	pushl  0x10(%ebp)
  803bf8:	52                   	push   %edx
  803bf9:	50                   	push   %eax
  803bfa:	6a 29                	push   $0x29
  803bfc:	e8 3b fb ff ff       	call   80373c <syscall>
  803c01:	83 c4 18             	add    $0x18,%esp
}
  803c04:	c9                   	leave  
  803c05:	c3                   	ret    

00803c06 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803c06:	55                   	push   %ebp
  803c07:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803c09:	6a 00                	push   $0x0
  803c0b:	6a 00                	push   $0x0
  803c0d:	ff 75 10             	pushl  0x10(%ebp)
  803c10:	ff 75 0c             	pushl  0xc(%ebp)
  803c13:	ff 75 08             	pushl  0x8(%ebp)
  803c16:	6a 12                	push   $0x12
  803c18:	e8 1f fb ff ff       	call   80373c <syscall>
  803c1d:	83 c4 18             	add    $0x18,%esp
	return ;
  803c20:	90                   	nop
}
  803c21:	c9                   	leave  
  803c22:	c3                   	ret    

00803c23 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803c23:	55                   	push   %ebp
  803c24:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803c26:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c29:	8b 45 08             	mov    0x8(%ebp),%eax
  803c2c:	6a 00                	push   $0x0
  803c2e:	6a 00                	push   $0x0
  803c30:	6a 00                	push   $0x0
  803c32:	52                   	push   %edx
  803c33:	50                   	push   %eax
  803c34:	6a 2a                	push   $0x2a
  803c36:	e8 01 fb ff ff       	call   80373c <syscall>
  803c3b:	83 c4 18             	add    $0x18,%esp
	return;
  803c3e:	90                   	nop
}
  803c3f:	c9                   	leave  
  803c40:	c3                   	ret    

00803c41 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803c41:	55                   	push   %ebp
  803c42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803c44:	6a 00                	push   $0x0
  803c46:	6a 00                	push   $0x0
  803c48:	6a 00                	push   $0x0
  803c4a:	6a 00                	push   $0x0
  803c4c:	6a 00                	push   $0x0
  803c4e:	6a 2b                	push   $0x2b
  803c50:	e8 e7 fa ff ff       	call   80373c <syscall>
  803c55:	83 c4 18             	add    $0x18,%esp
}
  803c58:	c9                   	leave  
  803c59:	c3                   	ret    

00803c5a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803c5a:	55                   	push   %ebp
  803c5b:	89 e5                	mov    %esp,%ebp
  803c5d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803c60:	83 ec 04             	sub    $0x4,%esp
  803c63:	68 e8 5d 80 00       	push   $0x805de8
  803c68:	68 0a 01 00 00       	push   $0x10a
  803c6d:	68 f8 5d 80 00       	push   $0x805df8
  803c72:	e8 88 e0 ff ff       	call   801cff <_panic>

00803c77 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803c77:	55                   	push   %ebp
  803c78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803c7a:	6a 00                	push   $0x0
  803c7c:	6a 00                	push   $0x0
  803c7e:	6a 00                	push   $0x0
  803c80:	ff 75 0c             	pushl  0xc(%ebp)
  803c83:	ff 75 08             	pushl  0x8(%ebp)
  803c86:	6a 33                	push   $0x33
  803c88:	e8 af fa ff ff       	call   80373c <syscall>
  803c8d:	83 c4 18             	add    $0x18,%esp
	return;
  803c90:	90                   	nop
}
  803c91:	c9                   	leave  
  803c92:	c3                   	ret    

00803c93 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803c93:	55                   	push   %ebp
  803c94:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803c96:	6a 00                	push   $0x0
  803c98:	6a 00                	push   $0x0
  803c9a:	6a 00                	push   $0x0
  803c9c:	ff 75 0c             	pushl  0xc(%ebp)
  803c9f:	ff 75 08             	pushl  0x8(%ebp)
  803ca2:	6a 34                	push   $0x34
  803ca4:	e8 93 fa ff ff       	call   80373c <syscall>
  803ca9:	83 c4 18             	add    $0x18,%esp
	return ;
  803cac:	90                   	nop
}
  803cad:	c9                   	leave  
  803cae:	c3                   	ret    

00803caf <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803caf:	55                   	push   %ebp
  803cb0:	89 e5                	mov    %esp,%ebp
  803cb2:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803cb5:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803cbc:	eb 36                	jmp    803cf4 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803cbe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cc1:	c1 e0 04             	shl    $0x4,%eax
  803cc4:	05 60 62 94 00       	add    $0x946260,%eax
  803cc9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ccf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cd2:	c1 e0 04             	shl    $0x4,%eax
  803cd5:	05 64 62 94 00       	add    $0x946264,%eax
  803cda:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ce0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ce3:	c1 e0 04             	shl    $0x4,%eax
  803ce6:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ceb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803cf1:	ff 45 fc             	incl   -0x4(%ebp)
  803cf4:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803cf8:	7e c4                	jle    803cbe <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803cfa:	90                   	nop
  803cfb:	c9                   	leave  
  803cfc:	c3                   	ret    

00803cfd <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803cfd:	55                   	push   %ebp
  803cfe:	89 e5                	mov    %esp,%ebp
  803d00:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d03:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803d0a:	eb 24                	jmp    803d30 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803d0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d0f:	c1 e0 04             	shl    $0x4,%eax
  803d12:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d17:	8b 00                	mov    (%eax),%eax
  803d19:	83 ec 04             	sub    $0x4,%esp
  803d1c:	50                   	push   %eax
  803d1d:	ff 75 f4             	pushl  -0xc(%ebp)
  803d20:	68 08 5e 80 00       	push   $0x805e08
  803d25:	e8 a3 e2 ff ff       	call   801fcd <cprintf>
  803d2a:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d2d:	ff 45 f4             	incl   -0xc(%ebp)
  803d30:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803d34:	7e d6                	jle    803d0c <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803d36:	90                   	nop
  803d37:	c9                   	leave  
  803d38:	c3                   	ret    

00803d39 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803d39:	55                   	push   %ebp
  803d3a:	89 e5                	mov    %esp,%ebp
  803d3c:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  803d42:	83 e8 0a             	sub    $0xa,%eax
  803d45:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803d48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d4b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803d4e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803d51:	8a 00                	mov    (%eax),%al
  803d53:	0f b6 c0             	movzbl %al,%eax
  803d56:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803d59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d5c:	ba 01 00 00 00       	mov    $0x1,%edx
  803d61:	88 c1                	mov    %al,%cl
  803d63:	d3 e2                	shl    %cl,%edx
  803d65:	89 d0                	mov    %edx,%eax

}
  803d67:	c9                   	leave  
  803d68:	c3                   	ret    

00803d69 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803d69:	55                   	push   %ebp
  803d6a:	89 e5                	mov    %esp,%ebp
  803d6c:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803d6f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803d73:	75 0a                	jne    803d7f <alloc_block+0x16>
  803d75:	b8 00 00 00 00       	mov    $0x0,%eax
  803d7a:	e9 9e 04 00 00       	jmp    80421d <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  803d82:	83 c0 0a             	add    $0xa,%eax
  803d85:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803d88:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803d8f:	eb 1e                	jmp    803daf <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803d91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d94:	ba 01 00 00 00       	mov    $0x1,%edx
  803d99:	88 c1                	mov    %al,%cl
  803d9b:	d3 e2                	shl    %cl,%edx
  803d9d:	89 d0                	mov    %edx,%eax
  803d9f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803da2:	72 08                	jb     803dac <alloc_block+0x43>
			level=i;
  803da4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803da7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803daa:	eb 09                	jmp    803db5 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803dac:	ff 45 f0             	incl   -0x10(%ebp)
  803daf:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803db3:	7e dc                	jle    803d91 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803db5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803dbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dbf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803dc2:	eb 23                	jmp    803de7 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803dc4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803dc7:	c1 e0 04             	shl    $0x4,%eax
  803dca:	05 6c 62 94 00       	add    $0x94626c,%eax
  803dcf:	8b 00                	mov    (%eax),%eax
  803dd1:	85 c0                	test   %eax,%eax
  803dd3:	74 0f                	je     803de4 <alloc_block+0x7b>
			found = 1;
  803dd5:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803ddc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ddf:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803de2:	eb 09                	jmp    803ded <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803de4:	ff 45 e4             	incl   -0x1c(%ebp)
  803de7:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803deb:	7e d7                	jle    803dc4 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803ded:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803df1:	0f 85 4e 03 00 00    	jne    804145 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803df7:	e8 46 f2 ff ff       	call   803042 <create_buddy_space>
  803dfc:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803dff:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803e03:	75 0a                	jne    803e0f <alloc_block+0xa6>
  803e05:	b8 00 00 00 00       	mov    $0x0,%eax
  803e0a:	e9 0e 04 00 00       	jmp    80421d <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803e0f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e12:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803e15:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e18:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803e1b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803e1e:	05 00 08 00 00       	add    $0x800,%eax
  803e23:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803e26:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803e29:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803e2c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e2f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803e33:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e36:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803e39:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e3c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803e40:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e43:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803e46:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803e4a:	75 14                	jne    803e60 <alloc_block+0xf7>
  803e4c:	83 ec 04             	sub    $0x4,%esp
  803e4f:	68 18 5e 80 00       	push   $0x805e18
  803e54:	6a 5a                	push   $0x5a
  803e56:	68 3b 5e 80 00       	push   $0x805e3b
  803e5b:	e8 9f de ff ff       	call   801cff <_panic>
  803e60:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803e66:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e69:	89 50 02             	mov    %edx,0x2(%eax)
  803e6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e6f:	8b 40 02             	mov    0x2(%eax),%eax
  803e72:	85 c0                	test   %eax,%eax
  803e74:	74 0d                	je     803e83 <alloc_block+0x11a>
  803e76:	a1 10 63 94 00       	mov    0x946310,%eax
  803e7b:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803e7e:	89 50 06             	mov    %edx,0x6(%eax)
  803e81:	eb 08                	jmp    803e8b <alloc_block+0x122>
  803e83:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e86:	a3 14 63 94 00       	mov    %eax,0x946314
  803e8b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e8e:	a3 10 63 94 00       	mov    %eax,0x946310
  803e93:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e96:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e9d:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803ea2:	40                   	inc    %eax
  803ea3:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803ea8:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803eac:	75 14                	jne    803ec2 <alloc_block+0x159>
  803eae:	83 ec 04             	sub    $0x4,%esp
  803eb1:	68 18 5e 80 00       	push   $0x805e18
  803eb6:	6a 5b                	push   $0x5b
  803eb8:	68 3b 5e 80 00       	push   $0x805e3b
  803ebd:	e8 3d de ff ff       	call   801cff <_panic>
  803ec2:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803ec8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ecb:	89 50 02             	mov    %edx,0x2(%eax)
  803ece:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ed1:	8b 40 02             	mov    0x2(%eax),%eax
  803ed4:	85 c0                	test   %eax,%eax
  803ed6:	74 0d                	je     803ee5 <alloc_block+0x17c>
  803ed8:	a1 10 63 94 00       	mov    0x946310,%eax
  803edd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803ee0:	89 50 06             	mov    %edx,0x6(%eax)
  803ee3:	eb 08                	jmp    803eed <alloc_block+0x184>
  803ee5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ee8:	a3 14 63 94 00       	mov    %eax,0x946314
  803eed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ef0:	a3 10 63 94 00       	mov    %eax,0x946310
  803ef5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ef8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803eff:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803f04:	40                   	inc    %eax
  803f05:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803f0a:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803f11:	e9 2f 02 00 00       	jmp    804145 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803f16:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f19:	c1 e0 04             	shl    $0x4,%eax
  803f1c:	05 60 62 94 00       	add    $0x946260,%eax
  803f21:	8b 00                	mov    (%eax),%eax
  803f23:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803f26:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f2a:	75 14                	jne    803f40 <alloc_block+0x1d7>
  803f2c:	83 ec 04             	sub    $0x4,%esp
  803f2f:	68 53 5e 80 00       	push   $0x805e53
  803f34:	6a 62                	push   $0x62
  803f36:	68 3b 5e 80 00       	push   $0x805e3b
  803f3b:	e8 bf dd ff ff       	call   801cff <_panic>
  803f40:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f43:	8b 40 02             	mov    0x2(%eax),%eax
  803f46:	85 c0                	test   %eax,%eax
  803f48:	74 11                	je     803f5b <alloc_block+0x1f2>
  803f4a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f4d:	8b 40 02             	mov    0x2(%eax),%eax
  803f50:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803f53:	8b 52 06             	mov    0x6(%edx),%edx
  803f56:	89 50 06             	mov    %edx,0x6(%eax)
  803f59:	eb 14                	jmp    803f6f <alloc_block+0x206>
  803f5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f5e:	8b 40 06             	mov    0x6(%eax),%eax
  803f61:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803f64:	c1 e2 04             	shl    $0x4,%edx
  803f67:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803f6d:	89 02                	mov    %eax,(%edx)
  803f6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f72:	8b 40 06             	mov    0x6(%eax),%eax
  803f75:	85 c0                	test   %eax,%eax
  803f77:	74 11                	je     803f8a <alloc_block+0x221>
  803f79:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f7c:	8b 40 06             	mov    0x6(%eax),%eax
  803f7f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803f82:	8b 52 02             	mov    0x2(%edx),%edx
  803f85:	89 50 02             	mov    %edx,0x2(%eax)
  803f88:	eb 14                	jmp    803f9e <alloc_block+0x235>
  803f8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f8d:	8b 40 02             	mov    0x2(%eax),%eax
  803f90:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803f93:	c1 e2 04             	shl    $0x4,%edx
  803f96:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803f9c:	89 02                	mov    %eax,(%edx)
  803f9e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fa1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803fa8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fab:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fb2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fb5:	c1 e0 04             	shl    $0x4,%eax
  803fb8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803fbd:	8b 00                	mov    (%eax),%eax
  803fbf:	8d 50 ff             	lea    -0x1(%eax),%edx
  803fc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc5:	c1 e0 04             	shl    $0x4,%eax
  803fc8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803fcd:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803fcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fd2:	48                   	dec    %eax
  803fd3:	ba 01 00 00 00       	mov    $0x1,%edx
  803fd8:	88 c1                	mov    %al,%cl
  803fda:	d3 e2                	shl    %cl,%edx
  803fdc:	89 d0                	mov    %edx,%eax
  803fde:	89 c2                	mov    %eax,%edx
  803fe0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fe3:	31 d0                	xor    %edx,%eax
  803fe5:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803fe8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803feb:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803fee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ff1:	8d 50 ff             	lea    -0x1(%eax),%edx
  803ff4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ff7:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803ff9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ffc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804000:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804003:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804007:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80400a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80400d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804010:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804012:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804016:	75 14                	jne    80402c <alloc_block+0x2c3>
  804018:	83 ec 04             	sub    $0x4,%esp
  80401b:	68 18 5e 80 00       	push   $0x805e18
  804020:	6a 69                	push   $0x69
  804022:	68 3b 5e 80 00       	push   $0x805e3b
  804027:	e8 d3 dc ff ff       	call   801cff <_panic>
  80402c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80402f:	48                   	dec    %eax
  804030:	c1 e0 04             	shl    $0x4,%eax
  804033:	05 60 62 94 00       	add    $0x946260,%eax
  804038:	8b 10                	mov    (%eax),%edx
  80403a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80403d:	89 50 02             	mov    %edx,0x2(%eax)
  804040:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804043:	8b 40 02             	mov    0x2(%eax),%eax
  804046:	85 c0                	test   %eax,%eax
  804048:	74 16                	je     804060 <alloc_block+0x2f7>
  80404a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80404d:	48                   	dec    %eax
  80404e:	c1 e0 04             	shl    $0x4,%eax
  804051:	05 60 62 94 00       	add    $0x946260,%eax
  804056:	8b 00                	mov    (%eax),%eax
  804058:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80405b:	89 50 06             	mov    %edx,0x6(%eax)
  80405e:	eb 12                	jmp    804072 <alloc_block+0x309>
  804060:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804063:	48                   	dec    %eax
  804064:	c1 e0 04             	shl    $0x4,%eax
  804067:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80406d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804070:	89 02                	mov    %eax,(%edx)
  804072:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804075:	48                   	dec    %eax
  804076:	c1 e0 04             	shl    $0x4,%eax
  804079:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80407f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804082:	89 02                	mov    %eax,(%edx)
  804084:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804087:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80408e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804091:	48                   	dec    %eax
  804092:	89 c2                	mov    %eax,%edx
  804094:	c1 e2 04             	shl    $0x4,%edx
  804097:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80409d:	8b 12                	mov    (%edx),%edx
  80409f:	42                   	inc    %edx
  8040a0:	c1 e0 04             	shl    $0x4,%eax
  8040a3:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040a8:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8040aa:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8040ae:	75 14                	jne    8040c4 <alloc_block+0x35b>
  8040b0:	83 ec 04             	sub    $0x4,%esp
  8040b3:	68 18 5e 80 00       	push   $0x805e18
  8040b8:	6a 6a                	push   $0x6a
  8040ba:	68 3b 5e 80 00       	push   $0x805e3b
  8040bf:	e8 3b dc ff ff       	call   801cff <_panic>
  8040c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040c7:	48                   	dec    %eax
  8040c8:	c1 e0 04             	shl    $0x4,%eax
  8040cb:	05 60 62 94 00       	add    $0x946260,%eax
  8040d0:	8b 10                	mov    (%eax),%edx
  8040d2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040d5:	89 50 02             	mov    %edx,0x2(%eax)
  8040d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040db:	8b 40 02             	mov    0x2(%eax),%eax
  8040de:	85 c0                	test   %eax,%eax
  8040e0:	74 16                	je     8040f8 <alloc_block+0x38f>
  8040e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040e5:	48                   	dec    %eax
  8040e6:	c1 e0 04             	shl    $0x4,%eax
  8040e9:	05 60 62 94 00       	add    $0x946260,%eax
  8040ee:	8b 00                	mov    (%eax),%eax
  8040f0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8040f3:	89 50 06             	mov    %edx,0x6(%eax)
  8040f6:	eb 12                	jmp    80410a <alloc_block+0x3a1>
  8040f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040fb:	48                   	dec    %eax
  8040fc:	c1 e0 04             	shl    $0x4,%eax
  8040ff:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804105:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804108:	89 02                	mov    %eax,(%edx)
  80410a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80410d:	48                   	dec    %eax
  80410e:	c1 e0 04             	shl    $0x4,%eax
  804111:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804117:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80411a:	89 02                	mov    %eax,(%edx)
  80411c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80411f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804126:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804129:	48                   	dec    %eax
  80412a:	89 c2                	mov    %eax,%edx
  80412c:	c1 e2 04             	shl    $0x4,%edx
  80412f:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804135:	8b 12                	mov    (%edx),%edx
  804137:	42                   	inc    %edx
  804138:	c1 e0 04             	shl    $0x4,%eax
  80413b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804140:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804142:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804145:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804148:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80414b:	0f 87 c5 fd ff ff    	ja     803f16 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804151:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804154:	c1 e0 04             	shl    $0x4,%eax
  804157:	05 60 62 94 00       	add    $0x946260,%eax
  80415c:	8b 00                	mov    (%eax),%eax
  80415e:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804161:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804165:	75 14                	jne    80417b <alloc_block+0x412>
  804167:	83 ec 04             	sub    $0x4,%esp
  80416a:	68 53 5e 80 00       	push   $0x805e53
  80416f:	6a 6e                	push   $0x6e
  804171:	68 3b 5e 80 00       	push   $0x805e3b
  804176:	e8 84 db ff ff       	call   801cff <_panic>
  80417b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80417e:	8b 40 02             	mov    0x2(%eax),%eax
  804181:	85 c0                	test   %eax,%eax
  804183:	74 11                	je     804196 <alloc_block+0x42d>
  804185:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804188:	8b 40 02             	mov    0x2(%eax),%eax
  80418b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80418e:	8b 52 06             	mov    0x6(%edx),%edx
  804191:	89 50 06             	mov    %edx,0x6(%eax)
  804194:	eb 14                	jmp    8041aa <alloc_block+0x441>
  804196:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804199:	8b 40 06             	mov    0x6(%eax),%eax
  80419c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80419f:	c1 e2 04             	shl    $0x4,%edx
  8041a2:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8041a8:	89 02                	mov    %eax,(%edx)
  8041aa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041ad:	8b 40 06             	mov    0x6(%eax),%eax
  8041b0:	85 c0                	test   %eax,%eax
  8041b2:	74 11                	je     8041c5 <alloc_block+0x45c>
  8041b4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041b7:	8b 40 06             	mov    0x6(%eax),%eax
  8041ba:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8041bd:	8b 52 02             	mov    0x2(%edx),%edx
  8041c0:	89 50 02             	mov    %edx,0x2(%eax)
  8041c3:	eb 14                	jmp    8041d9 <alloc_block+0x470>
  8041c5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041c8:	8b 40 02             	mov    0x2(%eax),%eax
  8041cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8041ce:	c1 e2 04             	shl    $0x4,%edx
  8041d1:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8041d7:	89 02                	mov    %eax,(%edx)
  8041d9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041dc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041e3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041e6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041f0:	c1 e0 04             	shl    $0x4,%eax
  8041f3:	05 6c 62 94 00       	add    $0x94626c,%eax
  8041f8:	8b 00                	mov    (%eax),%eax
  8041fa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804200:	c1 e0 04             	shl    $0x4,%eax
  804203:	05 6c 62 94 00       	add    $0x94626c,%eax
  804208:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80420a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80420d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804211:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804214:	83 c0 0a             	add    $0xa,%eax
  804217:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80421a:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80421d:	c9                   	leave  
  80421e:	c3                   	ret    

0080421f <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80421f:	55                   	push   %ebp
  804220:	89 e5                	mov    %esp,%ebp
  804222:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804225:	8b 45 08             	mov    0x8(%ebp),%eax
  804228:	83 e8 0a             	sub    $0xa,%eax
  80422b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80422e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804231:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804234:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804237:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80423b:	e9 1a 01 00 00       	jmp    80435a <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804240:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804243:	83 c0 0a             	add    $0xa,%eax
  804246:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804249:	ff 75 ec             	pushl  -0x14(%ebp)
  80424c:	e8 e8 fa ff ff       	call   803d39 <get_block_size>
  804251:	83 c4 04             	add    $0x4,%esp
  804254:	33 45 f4             	xor    -0xc(%ebp),%eax
  804257:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80425a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80425d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804260:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804263:	8a 40 01             	mov    0x1(%eax),%al
  804266:	3c 01                	cmp    $0x1,%al
  804268:	0f 85 f9 00 00 00    	jne    804367 <free_block+0x148>
  80426e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804271:	8a 10                	mov    (%eax),%dl
  804273:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804276:	8a 00                	mov    (%eax),%al
  804278:	38 c2                	cmp    %al,%dl
  80427a:	0f 85 e7 00 00 00    	jne    804367 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804280:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804283:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804286:	73 06                	jae    80428e <free_block+0x6f>
  804288:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80428b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80428e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804292:	75 17                	jne    8042ab <free_block+0x8c>
  804294:	83 ec 04             	sub    $0x4,%esp
  804297:	68 53 5e 80 00       	push   $0x805e53
  80429c:	68 83 00 00 00       	push   $0x83
  8042a1:	68 3b 5e 80 00       	push   $0x805e3b
  8042a6:	e8 54 da ff ff       	call   801cff <_panic>
  8042ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042ae:	8b 40 02             	mov    0x2(%eax),%eax
  8042b1:	85 c0                	test   %eax,%eax
  8042b3:	74 11                	je     8042c6 <free_block+0xa7>
  8042b5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042b8:	8b 40 02             	mov    0x2(%eax),%eax
  8042bb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8042be:	8b 52 06             	mov    0x6(%edx),%edx
  8042c1:	89 50 06             	mov    %edx,0x6(%eax)
  8042c4:	eb 19                	jmp    8042df <free_block+0xc0>
  8042c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042c9:	8a 00                	mov    (%eax),%al
  8042cb:	0f b6 d0             	movzbl %al,%edx
  8042ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042d1:	8b 40 06             	mov    0x6(%eax),%eax
  8042d4:	c1 e2 04             	shl    $0x4,%edx
  8042d7:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8042dd:	89 02                	mov    %eax,(%edx)
  8042df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042e2:	8b 40 06             	mov    0x6(%eax),%eax
  8042e5:	85 c0                	test   %eax,%eax
  8042e7:	74 11                	je     8042fa <free_block+0xdb>
  8042e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042ec:	8b 40 06             	mov    0x6(%eax),%eax
  8042ef:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8042f2:	8b 52 02             	mov    0x2(%edx),%edx
  8042f5:	89 50 02             	mov    %edx,0x2(%eax)
  8042f8:	eb 19                	jmp    804313 <free_block+0xf4>
  8042fa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042fd:	8a 00                	mov    (%eax),%al
  8042ff:	0f b6 d0             	movzbl %al,%edx
  804302:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804305:	8b 40 02             	mov    0x2(%eax),%eax
  804308:	c1 e2 04             	shl    $0x4,%edx
  80430b:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804311:	89 02                	mov    %eax,(%edx)
  804313:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804316:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80431d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804320:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804327:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80432a:	8a 00                	mov    (%eax),%al
  80432c:	0f b6 c0             	movzbl %al,%eax
  80432f:	89 c2                	mov    %eax,%edx
  804331:	c1 e2 04             	shl    $0x4,%edx
  804334:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80433a:	8b 12                	mov    (%edx),%edx
  80433c:	4a                   	dec    %edx
  80433d:	c1 e0 04             	shl    $0x4,%eax
  804340:	05 6c 62 94 00       	add    $0x94626c,%eax
  804345:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804347:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80434a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80434d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804350:	8a 00                	mov    (%eax),%al
  804352:	8d 50 01             	lea    0x1(%eax),%edx
  804355:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804358:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80435a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80435d:	8a 00                	mov    (%eax),%al
  80435f:	3c 0b                	cmp    $0xb,%al
  804361:	0f 86 d9 fe ff ff    	jbe    804240 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804367:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80436a:	8a 00                	mov    (%eax),%al
  80436c:	3c 0b                	cmp    $0xb,%al
  80436e:	76 1c                	jbe    80438c <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804370:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804373:	83 c0 0a             	add    $0xa,%eax
  804376:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804379:	83 ec 0c             	sub    $0xc,%esp
  80437c:	ff 75 e0             	pushl  -0x20(%ebp)
  80437f:	e8 08 ed ff ff       	call   80308c <delete_buddy_space>
  804384:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804387:	e9 af 00 00 00       	jmp    80443b <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80438c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804390:	75 17                	jne    8043a9 <free_block+0x18a>
  804392:	83 ec 04             	sub    $0x4,%esp
  804395:	68 18 5e 80 00       	push   $0x805e18
  80439a:	68 8d 00 00 00       	push   $0x8d
  80439f:	68 3b 5e 80 00       	push   $0x805e3b
  8043a4:	e8 56 d9 ff ff       	call   801cff <_panic>
  8043a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043ac:	8a 00                	mov    (%eax),%al
  8043ae:	0f b6 c0             	movzbl %al,%eax
  8043b1:	c1 e0 04             	shl    $0x4,%eax
  8043b4:	05 60 62 94 00       	add    $0x946260,%eax
  8043b9:	8b 10                	mov    (%eax),%edx
  8043bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043be:	89 50 02             	mov    %edx,0x2(%eax)
  8043c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043c4:	8b 40 02             	mov    0x2(%eax),%eax
  8043c7:	85 c0                	test   %eax,%eax
  8043c9:	74 1a                	je     8043e5 <free_block+0x1c6>
  8043cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043ce:	8a 00                	mov    (%eax),%al
  8043d0:	0f b6 c0             	movzbl %al,%eax
  8043d3:	c1 e0 04             	shl    $0x4,%eax
  8043d6:	05 60 62 94 00       	add    $0x946260,%eax
  8043db:	8b 00                	mov    (%eax),%eax
  8043dd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8043e0:	89 50 06             	mov    %edx,0x6(%eax)
  8043e3:	eb 16                	jmp    8043fb <free_block+0x1dc>
  8043e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043e8:	8a 00                	mov    (%eax),%al
  8043ea:	0f b6 c0             	movzbl %al,%eax
  8043ed:	c1 e0 04             	shl    $0x4,%eax
  8043f0:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8043f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043f9:	89 02                	mov    %eax,(%edx)
  8043fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043fe:	8a 00                	mov    (%eax),%al
  804400:	0f b6 c0             	movzbl %al,%eax
  804403:	c1 e0 04             	shl    $0x4,%eax
  804406:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80440c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80440f:	89 02                	mov    %eax,(%edx)
  804411:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804414:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80441b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80441e:	8a 00                	mov    (%eax),%al
  804420:	0f b6 c0             	movzbl %al,%eax
  804423:	89 c2                	mov    %eax,%edx
  804425:	c1 e2 04             	shl    $0x4,%edx
  804428:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80442e:	8b 12                	mov    (%edx),%edx
  804430:	42                   	inc    %edx
  804431:	c1 e0 04             	shl    $0x4,%eax
  804434:	05 6c 62 94 00       	add    $0x94626c,%eax
  804439:	89 10                	mov    %edx,(%eax)
}
  80443b:	90                   	nop
  80443c:	c9                   	leave  
  80443d:	c3                   	ret    

0080443e <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80443e:	55                   	push   %ebp
  80443f:	89 e5                	mov    %esp,%ebp
  804441:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  804444:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804448:	75 13                	jne    80445d <realloc_block+0x1f>
  80444a:	83 ec 0c             	sub    $0xc,%esp
  80444d:	ff 75 0c             	pushl  0xc(%ebp)
  804450:	e8 14 f9 ff ff       	call   803d69 <alloc_block>
  804455:	83 c4 10             	add    $0x10,%esp
  804458:	e9 a7 03 00 00       	jmp    804804 <realloc_block+0x3c6>
	if(newSize==0){
  80445d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804461:	75 18                	jne    80447b <realloc_block+0x3d>
		free_block(va);
  804463:	83 ec 0c             	sub    $0xc,%esp
  804466:	ff 75 08             	pushl  0x8(%ebp)
  804469:	e8 b1 fd ff ff       	call   80421f <free_block>
  80446e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804471:	b8 00 00 00 00       	mov    $0x0,%eax
  804476:	e9 89 03 00 00       	jmp    804804 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80447b:	8b 45 08             	mov    0x8(%ebp),%eax
  80447e:	83 e8 0a             	sub    $0xa,%eax
  804481:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  804484:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804487:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80448a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80448d:	83 c0 0a             	add    $0xa,%eax
  804490:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  804493:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80449a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8044a1:	eb 1e                	jmp    8044c1 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8044a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044a6:	ba 01 00 00 00       	mov    $0x1,%edx
  8044ab:	88 c1                	mov    %al,%cl
  8044ad:	d3 e2                	shl    %cl,%edx
  8044af:	89 d0                	mov    %edx,%eax
  8044b1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8044b4:	72 08                	jb     8044be <realloc_block+0x80>
			needed_level=i;
  8044b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8044bc:	eb 09                	jmp    8044c7 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8044be:	ff 45 f0             	incl   -0x10(%ebp)
  8044c1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8044c5:	7e dc                	jle    8044a3 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8044c7:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8044cb:	75 0a                	jne    8044d7 <realloc_block+0x99>
  8044cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8044d2:	e9 2d 03 00 00       	jmp    804804 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8044d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044da:	8a 00                	mov    (%eax),%al
  8044dc:	0f b6 c0             	movzbl %al,%eax
  8044df:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8044e2:	0f 8c 0b 01 00 00    	jl     8045f3 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8044e8:	e9 ed 00 00 00       	jmp    8045da <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8044ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044f0:	8a 00                	mov    (%eax),%al
  8044f2:	0f b6 c0             	movzbl %al,%eax
  8044f5:	48                   	dec    %eax
  8044f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8044fb:	88 c1                	mov    %al,%cl
  8044fd:	d3 e2                	shl    %cl,%edx
  8044ff:	89 d0                	mov    %edx,%eax
  804501:	33 45 e4             	xor    -0x1c(%ebp),%eax
  804504:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  804507:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80450a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  80450d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804510:	8a 00                	mov    (%eax),%al
  804512:	8d 50 ff             	lea    -0x1(%eax),%edx
  804515:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804518:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  80451a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80451d:	8a 10                	mov    (%eax),%dl
  80451f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804522:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  804524:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804527:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  80452b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80452f:	75 17                	jne    804548 <realloc_block+0x10a>
  804531:	83 ec 04             	sub    $0x4,%esp
  804534:	68 18 5e 80 00       	push   $0x805e18
  804539:	68 b4 00 00 00       	push   $0xb4
  80453e:	68 3b 5e 80 00       	push   $0x805e3b
  804543:	e8 b7 d7 ff ff       	call   801cff <_panic>
  804548:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80454b:	8a 00                	mov    (%eax),%al
  80454d:	0f b6 c0             	movzbl %al,%eax
  804550:	c1 e0 04             	shl    $0x4,%eax
  804553:	05 60 62 94 00       	add    $0x946260,%eax
  804558:	8b 10                	mov    (%eax),%edx
  80455a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80455d:	89 50 02             	mov    %edx,0x2(%eax)
  804560:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804563:	8b 40 02             	mov    0x2(%eax),%eax
  804566:	85 c0                	test   %eax,%eax
  804568:	74 1a                	je     804584 <realloc_block+0x146>
  80456a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80456d:	8a 00                	mov    (%eax),%al
  80456f:	0f b6 c0             	movzbl %al,%eax
  804572:	c1 e0 04             	shl    $0x4,%eax
  804575:	05 60 62 94 00       	add    $0x946260,%eax
  80457a:	8b 00                	mov    (%eax),%eax
  80457c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80457f:	89 50 06             	mov    %edx,0x6(%eax)
  804582:	eb 16                	jmp    80459a <realloc_block+0x15c>
  804584:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804587:	8a 00                	mov    (%eax),%al
  804589:	0f b6 c0             	movzbl %al,%eax
  80458c:	c1 e0 04             	shl    $0x4,%eax
  80458f:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804595:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804598:	89 02                	mov    %eax,(%edx)
  80459a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80459d:	8a 00                	mov    (%eax),%al
  80459f:	0f b6 c0             	movzbl %al,%eax
  8045a2:	c1 e0 04             	shl    $0x4,%eax
  8045a5:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8045ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045ae:	89 02                	mov    %eax,(%edx)
  8045b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045b3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045ba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045bd:	8a 00                	mov    (%eax),%al
  8045bf:	0f b6 c0             	movzbl %al,%eax
  8045c2:	89 c2                	mov    %eax,%edx
  8045c4:	c1 e2 04             	shl    $0x4,%edx
  8045c7:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8045cd:	8b 12                	mov    (%edx),%edx
  8045cf:	42                   	inc    %edx
  8045d0:	c1 e0 04             	shl    $0x4,%eax
  8045d3:	05 6c 62 94 00       	add    $0x94626c,%eax
  8045d8:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8045da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8045dd:	8a 00                	mov    (%eax),%al
  8045df:	0f b6 c0             	movzbl %al,%eax
  8045e2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8045e5:	0f 8f 02 ff ff ff    	jg     8044ed <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8045eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8045ee:	e9 11 02 00 00       	jmp    804804 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8045f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8045f6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8045f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8045fc:	8a 00                	mov    (%eax),%al
  8045fe:	0f b6 c0             	movzbl %al,%eax
  804601:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  804604:	eb 42                	jmp    804648 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804606:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804609:	ba 01 00 00 00       	mov    $0x1,%edx
  80460e:	88 c1                	mov    %al,%cl
  804610:	d3 e2                	shl    %cl,%edx
  804612:	89 d0                	mov    %edx,%eax
  804614:	33 45 ec             	xor    -0x14(%ebp),%eax
  804617:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80461a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80461d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804620:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804623:	8a 40 01             	mov    0x1(%eax),%al
  804626:	3c 01                	cmp    $0x1,%al
  804628:	75 26                	jne    804650 <realloc_block+0x212>
  80462a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80462d:	8a 00                	mov    (%eax),%al
  80462f:	0f b6 c0             	movzbl %al,%eax
  804632:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  804635:	75 19                	jne    804650 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  804637:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80463a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80463d:	73 06                	jae    804645 <realloc_block+0x207>
  80463f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804642:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804645:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804648:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80464b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80464e:	7c b6                	jl     804606 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804650:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804653:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804656:	0f 85 56 01 00 00    	jne    8047b2 <realloc_block+0x374>
		check_address=address;
  80465c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80465f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804662:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804665:	8a 00                	mov    (%eax),%al
  804667:	0f b6 c0             	movzbl %al,%eax
  80466a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80466d:	e9 e4 00 00 00       	jmp    804756 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804672:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804675:	ba 01 00 00 00       	mov    $0x1,%edx
  80467a:	88 c1                	mov    %al,%cl
  80467c:	d3 e2                	shl    %cl,%edx
  80467e:	89 d0                	mov    %edx,%eax
  804680:	33 45 ec             	xor    -0x14(%ebp),%eax
  804683:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804686:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804689:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80468c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804690:	75 17                	jne    8046a9 <realloc_block+0x26b>
  804692:	83 ec 04             	sub    $0x4,%esp
  804695:	68 53 5e 80 00       	push   $0x805e53
  80469a:	68 ca 00 00 00       	push   $0xca
  80469f:	68 3b 5e 80 00       	push   $0x805e3b
  8046a4:	e8 56 d6 ff ff       	call   801cff <_panic>
  8046a9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046ac:	8b 40 02             	mov    0x2(%eax),%eax
  8046af:	85 c0                	test   %eax,%eax
  8046b1:	74 11                	je     8046c4 <realloc_block+0x286>
  8046b3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046b6:	8b 40 02             	mov    0x2(%eax),%eax
  8046b9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8046bc:	8b 52 06             	mov    0x6(%edx),%edx
  8046bf:	89 50 06             	mov    %edx,0x6(%eax)
  8046c2:	eb 19                	jmp    8046dd <realloc_block+0x29f>
  8046c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046c7:	8a 00                	mov    (%eax),%al
  8046c9:	0f b6 d0             	movzbl %al,%edx
  8046cc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046cf:	8b 40 06             	mov    0x6(%eax),%eax
  8046d2:	c1 e2 04             	shl    $0x4,%edx
  8046d5:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8046db:	89 02                	mov    %eax,(%edx)
  8046dd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046e0:	8b 40 06             	mov    0x6(%eax),%eax
  8046e3:	85 c0                	test   %eax,%eax
  8046e5:	74 11                	je     8046f8 <realloc_block+0x2ba>
  8046e7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046ea:	8b 40 06             	mov    0x6(%eax),%eax
  8046ed:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8046f0:	8b 52 02             	mov    0x2(%edx),%edx
  8046f3:	89 50 02             	mov    %edx,0x2(%eax)
  8046f6:	eb 19                	jmp    804711 <realloc_block+0x2d3>
  8046f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046fb:	8a 00                	mov    (%eax),%al
  8046fd:	0f b6 d0             	movzbl %al,%edx
  804700:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804703:	8b 40 02             	mov    0x2(%eax),%eax
  804706:	c1 e2 04             	shl    $0x4,%edx
  804709:	81 c2 60 62 94 00    	add    $0x946260,%edx
  80470f:	89 02                	mov    %eax,(%edx)
  804711:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804714:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80471b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80471e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804725:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804728:	8a 00                	mov    (%eax),%al
  80472a:	0f b6 c0             	movzbl %al,%eax
  80472d:	89 c2                	mov    %eax,%edx
  80472f:	c1 e2 04             	shl    $0x4,%edx
  804732:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804738:	8b 12                	mov    (%edx),%edx
  80473a:	4a                   	dec    %edx
  80473b:	c1 e0 04             	shl    $0x4,%eax
  80473e:	05 6c 62 94 00       	add    $0x94626c,%eax
  804743:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804745:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804748:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80474b:	73 06                	jae    804753 <realloc_block+0x315>
  80474d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804750:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804753:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804756:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804759:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80475c:	0f 8c 10 ff ff ff    	jl     804672 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804762:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804765:	83 c0 0a             	add    $0xa,%eax
  804768:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80476b:	8b 45 08             	mov    0x8(%ebp),%eax
  80476e:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804771:	74 23                	je     804796 <realloc_block+0x358>
  804773:	83 ec 0c             	sub    $0xc,%esp
  804776:	ff 75 08             	pushl  0x8(%ebp)
  804779:	e8 bb f5 ff ff       	call   803d39 <get_block_size>
  80477e:	83 c4 10             	add    $0x10,%esp
  804781:	83 e8 0a             	sub    $0xa,%eax
  804784:	83 ec 04             	sub    $0x4,%esp
  804787:	50                   	push   %eax
  804788:	ff 75 08             	pushl  0x8(%ebp)
  80478b:	ff 75 c0             	pushl  -0x40(%ebp)
  80478e:	e8 1c e2 ff ff       	call   8029af <memmove>
  804793:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  804796:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804799:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80479c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80479f:	88 c2                	mov    %al,%dl
  8047a1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8047a4:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8047a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8047a9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8047ad:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8047b0:	eb 52                	jmp    804804 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8047b2:	83 ec 0c             	sub    $0xc,%esp
  8047b5:	ff 75 0c             	pushl  0xc(%ebp)
  8047b8:	e8 ac f5 ff ff       	call   803d69 <alloc_block>
  8047bd:	83 c4 10             	add    $0x10,%esp
  8047c0:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8047c3:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8047c7:	74 36                	je     8047ff <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8047c9:	83 ec 0c             	sub    $0xc,%esp
  8047cc:	ff 75 08             	pushl  0x8(%ebp)
  8047cf:	e8 65 f5 ff ff       	call   803d39 <get_block_size>
  8047d4:	83 c4 10             	add    $0x10,%esp
  8047d7:	83 e8 0a             	sub    $0xa,%eax
  8047da:	83 ec 04             	sub    $0x4,%esp
  8047dd:	50                   	push   %eax
  8047de:	ff 75 08             	pushl  0x8(%ebp)
  8047e1:	ff 75 b8             	pushl  -0x48(%ebp)
  8047e4:	e8 4e e1 ff ff       	call   802937 <memcpy>
  8047e9:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8047ec:	83 ec 0c             	sub    $0xc,%esp
  8047ef:	ff 75 08             	pushl  0x8(%ebp)
  8047f2:	e8 28 fa ff ff       	call   80421f <free_block>
  8047f7:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8047fa:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8047fd:	eb 05                	jmp    804804 <realloc_block+0x3c6>
	}
	return NULL;
  8047ff:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804804:	c9                   	leave  
  804805:	c3                   	ret    

00804806 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  804806:	55                   	push   %ebp
  804807:	89 e5                	mov    %esp,%ebp
  804809:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  80480c:	8b 55 08             	mov    0x8(%ebp),%edx
  80480f:	89 d0                	mov    %edx,%eax
  804811:	c1 e0 02             	shl    $0x2,%eax
  804814:	01 d0                	add    %edx,%eax
  804816:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80481d:	01 d0                	add    %edx,%eax
  80481f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  804826:	01 d0                	add    %edx,%eax
  804828:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80482f:	01 d0                	add    %edx,%eax
  804831:	c1 e0 04             	shl    $0x4,%eax
  804834:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  804837:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80483e:	0f 31                	rdtsc  
  804840:	89 45 e8             	mov    %eax,-0x18(%ebp)
  804843:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  804846:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804849:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80484c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80484f:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  804852:	eb 46                	jmp    80489a <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  804854:	0f 31                	rdtsc  
  804856:	89 45 d0             	mov    %eax,-0x30(%ebp)
  804859:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80485c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80485f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804862:	89 45 e0             	mov    %eax,-0x20(%ebp)
  804865:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  804868:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80486b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80486e:	29 c2                	sub    %eax,%edx
  804870:	89 d0                	mov    %edx,%eax
  804872:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  804875:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804878:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80487b:	89 d1                	mov    %edx,%ecx
  80487d:	29 c1                	sub    %eax,%ecx
  80487f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  804882:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804885:	39 c2                	cmp    %eax,%edx
  804887:	0f 97 c0             	seta   %al
  80488a:	0f b6 c0             	movzbl %al,%eax
  80488d:	29 c1                	sub    %eax,%ecx
  80488f:	89 c8                	mov    %ecx,%eax
  804891:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  804894:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804897:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  80489a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80489d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8048a0:	72 b2                	jb     804854 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  8048a2:	90                   	nop
  8048a3:	c9                   	leave  
  8048a4:	c3                   	ret    

008048a5 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  8048a5:	55                   	push   %ebp
  8048a6:	89 e5                	mov    %esp,%ebp
  8048a8:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  8048ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  8048b2:	eb 03                	jmp    8048b7 <busy_wait+0x12>
  8048b4:	ff 45 fc             	incl   -0x4(%ebp)
  8048b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8048ba:	3b 45 08             	cmp    0x8(%ebp),%eax
  8048bd:	72 f5                	jb     8048b4 <busy_wait+0xf>
	return i;
  8048bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8048c2:	c9                   	leave  
  8048c3:	c3                   	ret    

008048c4 <__udivdi3>:
  8048c4:	55                   	push   %ebp
  8048c5:	57                   	push   %edi
  8048c6:	56                   	push   %esi
  8048c7:	53                   	push   %ebx
  8048c8:	83 ec 1c             	sub    $0x1c,%esp
  8048cb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8048cf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8048d3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8048d7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8048db:	89 ca                	mov    %ecx,%edx
  8048dd:	89 f8                	mov    %edi,%eax
  8048df:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8048e3:	85 f6                	test   %esi,%esi
  8048e5:	75 2d                	jne    804914 <__udivdi3+0x50>
  8048e7:	39 cf                	cmp    %ecx,%edi
  8048e9:	77 65                	ja     804950 <__udivdi3+0x8c>
  8048eb:	89 fd                	mov    %edi,%ebp
  8048ed:	85 ff                	test   %edi,%edi
  8048ef:	75 0b                	jne    8048fc <__udivdi3+0x38>
  8048f1:	b8 01 00 00 00       	mov    $0x1,%eax
  8048f6:	31 d2                	xor    %edx,%edx
  8048f8:	f7 f7                	div    %edi
  8048fa:	89 c5                	mov    %eax,%ebp
  8048fc:	31 d2                	xor    %edx,%edx
  8048fe:	89 c8                	mov    %ecx,%eax
  804900:	f7 f5                	div    %ebp
  804902:	89 c1                	mov    %eax,%ecx
  804904:	89 d8                	mov    %ebx,%eax
  804906:	f7 f5                	div    %ebp
  804908:	89 cf                	mov    %ecx,%edi
  80490a:	89 fa                	mov    %edi,%edx
  80490c:	83 c4 1c             	add    $0x1c,%esp
  80490f:	5b                   	pop    %ebx
  804910:	5e                   	pop    %esi
  804911:	5f                   	pop    %edi
  804912:	5d                   	pop    %ebp
  804913:	c3                   	ret    
  804914:	39 ce                	cmp    %ecx,%esi
  804916:	77 28                	ja     804940 <__udivdi3+0x7c>
  804918:	0f bd fe             	bsr    %esi,%edi
  80491b:	83 f7 1f             	xor    $0x1f,%edi
  80491e:	75 40                	jne    804960 <__udivdi3+0x9c>
  804920:	39 ce                	cmp    %ecx,%esi
  804922:	72 0a                	jb     80492e <__udivdi3+0x6a>
  804924:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804928:	0f 87 9e 00 00 00    	ja     8049cc <__udivdi3+0x108>
  80492e:	b8 01 00 00 00       	mov    $0x1,%eax
  804933:	89 fa                	mov    %edi,%edx
  804935:	83 c4 1c             	add    $0x1c,%esp
  804938:	5b                   	pop    %ebx
  804939:	5e                   	pop    %esi
  80493a:	5f                   	pop    %edi
  80493b:	5d                   	pop    %ebp
  80493c:	c3                   	ret    
  80493d:	8d 76 00             	lea    0x0(%esi),%esi
  804940:	31 ff                	xor    %edi,%edi
  804942:	31 c0                	xor    %eax,%eax
  804944:	89 fa                	mov    %edi,%edx
  804946:	83 c4 1c             	add    $0x1c,%esp
  804949:	5b                   	pop    %ebx
  80494a:	5e                   	pop    %esi
  80494b:	5f                   	pop    %edi
  80494c:	5d                   	pop    %ebp
  80494d:	c3                   	ret    
  80494e:	66 90                	xchg   %ax,%ax
  804950:	89 d8                	mov    %ebx,%eax
  804952:	f7 f7                	div    %edi
  804954:	31 ff                	xor    %edi,%edi
  804956:	89 fa                	mov    %edi,%edx
  804958:	83 c4 1c             	add    $0x1c,%esp
  80495b:	5b                   	pop    %ebx
  80495c:	5e                   	pop    %esi
  80495d:	5f                   	pop    %edi
  80495e:	5d                   	pop    %ebp
  80495f:	c3                   	ret    
  804960:	bd 20 00 00 00       	mov    $0x20,%ebp
  804965:	89 eb                	mov    %ebp,%ebx
  804967:	29 fb                	sub    %edi,%ebx
  804969:	89 f9                	mov    %edi,%ecx
  80496b:	d3 e6                	shl    %cl,%esi
  80496d:	89 c5                	mov    %eax,%ebp
  80496f:	88 d9                	mov    %bl,%cl
  804971:	d3 ed                	shr    %cl,%ebp
  804973:	89 e9                	mov    %ebp,%ecx
  804975:	09 f1                	or     %esi,%ecx
  804977:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80497b:	89 f9                	mov    %edi,%ecx
  80497d:	d3 e0                	shl    %cl,%eax
  80497f:	89 c5                	mov    %eax,%ebp
  804981:	89 d6                	mov    %edx,%esi
  804983:	88 d9                	mov    %bl,%cl
  804985:	d3 ee                	shr    %cl,%esi
  804987:	89 f9                	mov    %edi,%ecx
  804989:	d3 e2                	shl    %cl,%edx
  80498b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80498f:	88 d9                	mov    %bl,%cl
  804991:	d3 e8                	shr    %cl,%eax
  804993:	09 c2                	or     %eax,%edx
  804995:	89 d0                	mov    %edx,%eax
  804997:	89 f2                	mov    %esi,%edx
  804999:	f7 74 24 0c          	divl   0xc(%esp)
  80499d:	89 d6                	mov    %edx,%esi
  80499f:	89 c3                	mov    %eax,%ebx
  8049a1:	f7 e5                	mul    %ebp
  8049a3:	39 d6                	cmp    %edx,%esi
  8049a5:	72 19                	jb     8049c0 <__udivdi3+0xfc>
  8049a7:	74 0b                	je     8049b4 <__udivdi3+0xf0>
  8049a9:	89 d8                	mov    %ebx,%eax
  8049ab:	31 ff                	xor    %edi,%edi
  8049ad:	e9 58 ff ff ff       	jmp    80490a <__udivdi3+0x46>
  8049b2:	66 90                	xchg   %ax,%ax
  8049b4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8049b8:	89 f9                	mov    %edi,%ecx
  8049ba:	d3 e2                	shl    %cl,%edx
  8049bc:	39 c2                	cmp    %eax,%edx
  8049be:	73 e9                	jae    8049a9 <__udivdi3+0xe5>
  8049c0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8049c3:	31 ff                	xor    %edi,%edi
  8049c5:	e9 40 ff ff ff       	jmp    80490a <__udivdi3+0x46>
  8049ca:	66 90                	xchg   %ax,%ax
  8049cc:	31 c0                	xor    %eax,%eax
  8049ce:	e9 37 ff ff ff       	jmp    80490a <__udivdi3+0x46>
  8049d3:	90                   	nop

008049d4 <__umoddi3>:
  8049d4:	55                   	push   %ebp
  8049d5:	57                   	push   %edi
  8049d6:	56                   	push   %esi
  8049d7:	53                   	push   %ebx
  8049d8:	83 ec 1c             	sub    $0x1c,%esp
  8049db:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8049df:	8b 74 24 34          	mov    0x34(%esp),%esi
  8049e3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8049e7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8049eb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8049ef:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8049f3:	89 f3                	mov    %esi,%ebx
  8049f5:	89 fa                	mov    %edi,%edx
  8049f7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8049fb:	89 34 24             	mov    %esi,(%esp)
  8049fe:	85 c0                	test   %eax,%eax
  804a00:	75 1a                	jne    804a1c <__umoddi3+0x48>
  804a02:	39 f7                	cmp    %esi,%edi
  804a04:	0f 86 a2 00 00 00    	jbe    804aac <__umoddi3+0xd8>
  804a0a:	89 c8                	mov    %ecx,%eax
  804a0c:	89 f2                	mov    %esi,%edx
  804a0e:	f7 f7                	div    %edi
  804a10:	89 d0                	mov    %edx,%eax
  804a12:	31 d2                	xor    %edx,%edx
  804a14:	83 c4 1c             	add    $0x1c,%esp
  804a17:	5b                   	pop    %ebx
  804a18:	5e                   	pop    %esi
  804a19:	5f                   	pop    %edi
  804a1a:	5d                   	pop    %ebp
  804a1b:	c3                   	ret    
  804a1c:	39 f0                	cmp    %esi,%eax
  804a1e:	0f 87 ac 00 00 00    	ja     804ad0 <__umoddi3+0xfc>
  804a24:	0f bd e8             	bsr    %eax,%ebp
  804a27:	83 f5 1f             	xor    $0x1f,%ebp
  804a2a:	0f 84 ac 00 00 00    	je     804adc <__umoddi3+0x108>
  804a30:	bf 20 00 00 00       	mov    $0x20,%edi
  804a35:	29 ef                	sub    %ebp,%edi
  804a37:	89 fe                	mov    %edi,%esi
  804a39:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804a3d:	89 e9                	mov    %ebp,%ecx
  804a3f:	d3 e0                	shl    %cl,%eax
  804a41:	89 d7                	mov    %edx,%edi
  804a43:	89 f1                	mov    %esi,%ecx
  804a45:	d3 ef                	shr    %cl,%edi
  804a47:	09 c7                	or     %eax,%edi
  804a49:	89 e9                	mov    %ebp,%ecx
  804a4b:	d3 e2                	shl    %cl,%edx
  804a4d:	89 14 24             	mov    %edx,(%esp)
  804a50:	89 d8                	mov    %ebx,%eax
  804a52:	d3 e0                	shl    %cl,%eax
  804a54:	89 c2                	mov    %eax,%edx
  804a56:	8b 44 24 08          	mov    0x8(%esp),%eax
  804a5a:	d3 e0                	shl    %cl,%eax
  804a5c:	89 44 24 04          	mov    %eax,0x4(%esp)
  804a60:	8b 44 24 08          	mov    0x8(%esp),%eax
  804a64:	89 f1                	mov    %esi,%ecx
  804a66:	d3 e8                	shr    %cl,%eax
  804a68:	09 d0                	or     %edx,%eax
  804a6a:	d3 eb                	shr    %cl,%ebx
  804a6c:	89 da                	mov    %ebx,%edx
  804a6e:	f7 f7                	div    %edi
  804a70:	89 d3                	mov    %edx,%ebx
  804a72:	f7 24 24             	mull   (%esp)
  804a75:	89 c6                	mov    %eax,%esi
  804a77:	89 d1                	mov    %edx,%ecx
  804a79:	39 d3                	cmp    %edx,%ebx
  804a7b:	0f 82 87 00 00 00    	jb     804b08 <__umoddi3+0x134>
  804a81:	0f 84 91 00 00 00    	je     804b18 <__umoddi3+0x144>
  804a87:	8b 54 24 04          	mov    0x4(%esp),%edx
  804a8b:	29 f2                	sub    %esi,%edx
  804a8d:	19 cb                	sbb    %ecx,%ebx
  804a8f:	89 d8                	mov    %ebx,%eax
  804a91:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804a95:	d3 e0                	shl    %cl,%eax
  804a97:	89 e9                	mov    %ebp,%ecx
  804a99:	d3 ea                	shr    %cl,%edx
  804a9b:	09 d0                	or     %edx,%eax
  804a9d:	89 e9                	mov    %ebp,%ecx
  804a9f:	d3 eb                	shr    %cl,%ebx
  804aa1:	89 da                	mov    %ebx,%edx
  804aa3:	83 c4 1c             	add    $0x1c,%esp
  804aa6:	5b                   	pop    %ebx
  804aa7:	5e                   	pop    %esi
  804aa8:	5f                   	pop    %edi
  804aa9:	5d                   	pop    %ebp
  804aaa:	c3                   	ret    
  804aab:	90                   	nop
  804aac:	89 fd                	mov    %edi,%ebp
  804aae:	85 ff                	test   %edi,%edi
  804ab0:	75 0b                	jne    804abd <__umoddi3+0xe9>
  804ab2:	b8 01 00 00 00       	mov    $0x1,%eax
  804ab7:	31 d2                	xor    %edx,%edx
  804ab9:	f7 f7                	div    %edi
  804abb:	89 c5                	mov    %eax,%ebp
  804abd:	89 f0                	mov    %esi,%eax
  804abf:	31 d2                	xor    %edx,%edx
  804ac1:	f7 f5                	div    %ebp
  804ac3:	89 c8                	mov    %ecx,%eax
  804ac5:	f7 f5                	div    %ebp
  804ac7:	89 d0                	mov    %edx,%eax
  804ac9:	e9 44 ff ff ff       	jmp    804a12 <__umoddi3+0x3e>
  804ace:	66 90                	xchg   %ax,%ax
  804ad0:	89 c8                	mov    %ecx,%eax
  804ad2:	89 f2                	mov    %esi,%edx
  804ad4:	83 c4 1c             	add    $0x1c,%esp
  804ad7:	5b                   	pop    %ebx
  804ad8:	5e                   	pop    %esi
  804ad9:	5f                   	pop    %edi
  804ada:	5d                   	pop    %ebp
  804adb:	c3                   	ret    
  804adc:	3b 04 24             	cmp    (%esp),%eax
  804adf:	72 06                	jb     804ae7 <__umoddi3+0x113>
  804ae1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804ae5:	77 0f                	ja     804af6 <__umoddi3+0x122>
  804ae7:	89 f2                	mov    %esi,%edx
  804ae9:	29 f9                	sub    %edi,%ecx
  804aeb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804aef:	89 14 24             	mov    %edx,(%esp)
  804af2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804af6:	8b 44 24 04          	mov    0x4(%esp),%eax
  804afa:	8b 14 24             	mov    (%esp),%edx
  804afd:	83 c4 1c             	add    $0x1c,%esp
  804b00:	5b                   	pop    %ebx
  804b01:	5e                   	pop    %esi
  804b02:	5f                   	pop    %edi
  804b03:	5d                   	pop    %ebp
  804b04:	c3                   	ret    
  804b05:	8d 76 00             	lea    0x0(%esi),%esi
  804b08:	2b 04 24             	sub    (%esp),%eax
  804b0b:	19 fa                	sbb    %edi,%edx
  804b0d:	89 d1                	mov    %edx,%ecx
  804b0f:	89 c6                	mov    %eax,%esi
  804b11:	e9 71 ff ff ff       	jmp    804a87 <__umoddi3+0xb3>
  804b16:	66 90                	xchg   %ax,%ax
  804b18:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804b1c:	72 ea                	jb     804b08 <__umoddi3+0x134>
  804b1e:	89 d9                	mov    %ebx,%ecx
  804b20:	e9 62 ff ff ff       	jmp    804a87 <__umoddi3+0xb3>
