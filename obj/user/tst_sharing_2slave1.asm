
obj/user/tst_sharing_2slave1:     file format elf32-i386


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
  800031:	e8 94 1a 00 00       	call   801aca <libmain>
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
  800067:	e8 6a 37 00 00       	call   8037d6 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 ad 37 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 24 30 00 00       	call   8030eb <malloc>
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
  8000df:	e8 f2 36 00 00       	call   8037d6 <sys_calculate_free_frames>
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
  800125:	68 40 46 80 00       	push   $0x804640
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 f5 1e 00 00       	call   802026 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 e8 36 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 bc 46 80 00       	push   $0x8046bc
  800150:	6a 0c                	push   $0xc
  800152:	e8 cf 1e 00 00       	call   802026 <cprintf_colored>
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
  800174:	e8 5d 36 00 00       	call   8037d6 <sys_calculate_free_frames>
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
  8001b9:	e8 18 36 00 00       	call   8037d6 <sys_calculate_free_frames>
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
  8001f8:	68 34 47 80 00       	push   $0x804734
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 22 1e 00 00       	call   802026 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 15 36 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 c0 47 80 00       	push   $0x8047c0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 f5 1d 00 00       	call   802026 <cprintf_colored>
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
  800270:	e8 ec 38 00 00       	call   803b61 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 38 48 80 00       	push   $0x804838
  80028f:	6a 0c                	push   $0xc
  800291:	e8 90 1d 00 00       	call   802026 <cprintf_colored>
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
  8002ae:	e8 23 35 00 00       	call   8037d6 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 66 35 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 60 30 00 00       	call   803331 <free>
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
  8002fc:	e8 20 35 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 70 48 80 00       	push   $0x804870
  800318:	6a 0c                	push   $0xc
  80031a:	e8 07 1d 00 00       	call   802026 <cprintf_colored>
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
  8003b4:	68 bc 48 80 00       	push   $0x8048bc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 66 1c 00 00       	call   802026 <cprintf_colored>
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
  8003d8:	e8 84 37 00 00       	call   803b61 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 f8 48 80 00       	push   $0x8048f8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 28 1c 00 00       	call   802026 <cprintf_colored>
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
  800414:	68 30 49 80 00       	push   $0x804930
  800419:	6a 03                	push   $0x3
  80041b:	e8 06 1c 00 00       	call   802026 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 be 2c 00 00       	call   8030eb <malloc>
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
  800479:	68 7c 49 80 00       	push   $0x80497c
  80047e:	6a 03                	push   $0x3
  800480:	e8 a1 1b 00 00       	call   802026 <cprintf_colored>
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
  800542:	68 ac 49 80 00       	push   $0x8049ac
  800547:	6a 0c                	push   $0xc
  800549:	e8 d8 1a 00 00       	call   802026 <cprintf_colored>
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
  80061c:	68 ac 49 80 00       	push   $0x8049ac
  800621:	6a 0c                	push   $0xc
  800623:	e8 fe 19 00 00       	call   802026 <cprintf_colored>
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
  8006f6:	68 ac 49 80 00       	push   $0x8049ac
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 24 19 00 00       	call   802026 <cprintf_colored>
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
  8007d0:	68 ac 49 80 00       	push   $0x8049ac
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 4a 18 00 00       	call   802026 <cprintf_colored>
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
  8008aa:	68 ac 49 80 00       	push   $0x8049ac
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 70 17 00 00       	call   802026 <cprintf_colored>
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
  800984:	68 ac 49 80 00       	push   $0x8049ac
  800989:	6a 0c                	push   $0xc
  80098b:	e8 96 16 00 00       	call   802026 <cprintf_colored>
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
  800a82:	68 ac 49 80 00       	push   $0x8049ac
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 98 15 00 00       	call   802026 <cprintf_colored>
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
  800b80:	68 ac 49 80 00       	push   $0x8049ac
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 9a 14 00 00       	call   802026 <cprintf_colored>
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
  800c7e:	68 ac 49 80 00       	push   $0x8049ac
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 9c 13 00 00       	call   802026 <cprintf_colored>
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
  800d7c:	68 ac 49 80 00       	push   $0x8049ac
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 9e 12 00 00       	call   802026 <cprintf_colored>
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
  800e69:	68 ac 49 80 00       	push   $0x8049ac
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 b1 11 00 00       	call   802026 <cprintf_colored>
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
  800f56:	68 ac 49 80 00       	push   $0x8049ac
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 c4 10 00 00       	call   802026 <cprintf_colored>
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
  801043:	68 ac 49 80 00       	push   $0x8049ac
  801048:	6a 0c                	push   $0xc
  80104a:	e8 d7 0f 00 00       	call   802026 <cprintf_colored>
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
  801066:	68 fe 49 80 00       	push   $0x8049fe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 b4 0f 00 00       	call   802026 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 4b 27 00 00       	call   8037d6 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 8b 27 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 25 20 00 00       	call   8030eb <malloc>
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
  8010f0:	68 1c 4a 80 00       	push   $0x804a1c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 2a 0f 00 00       	call   802026 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 1d 27 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 58 4a 80 00       	push   $0x804a58
  801121:	6a 0c                	push   $0xc
  801123:	e8 fe 0e 00 00       	call   802026 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 a6 26 00 00       	call   8037d6 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 c8 4a 80 00       	push   $0x804ac8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 d2 0e 00 00       	call   802026 <cprintf_colored>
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
  80117e:	e8 68 1f 00 00       	call   8030eb <malloc>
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
  801225:	68 10 4b 80 00       	push   $0x804b10
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 f5 0d 00 00       	call   802026 <cprintf_colored>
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
  801256:	e8 06 29 00 00       	call   803b61 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 70 4b 80 00       	push   $0x804b70
  801275:	6a 0c                	push   $0xc
  801277:	e8 aa 0d 00 00       	call   802026 <cprintf_colored>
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
  801297:	e8 24 16 00 00       	call   8028c0 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 1a 25 00 00       	call   8037d6 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 5d 25 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 b4 4b 80 00       	push   $0x804bb4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 34 0d 00 00       	call   802026 <cprintf_colored>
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
  801339:	68 ec 4b 80 00       	push   $0x804bec
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 0b 4c 80 00       	push   $0x804c0b
  801348:	e8 de 09 00 00       	call   801d2b <_panic>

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
  801391:	68 28 4c 80 00       	push   $0x804c28
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 0b 4c 80 00       	push   $0x804c0b
  8013a0:	e8 86 09 00 00       	call   801d2b <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 48 4c 80 00       	push   $0x804c48
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 72 0c 00 00       	call   802026 <cprintf_colored>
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
  8013e3:	68 a0 4c 80 00       	push   $0x804ca0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 37 0c 00 00       	call   802026 <cprintf_colored>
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
  801420:	68 ec 4c 80 00       	push   $0x804cec
  801425:	6a 03                	push   $0x3
  801427:	e8 fa 0b 00 00       	call   802026 <cprintf_colored>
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
  80149f:	68 2c 4d 80 00       	push   $0x804d2c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 7b 0b 00 00       	call   802026 <cprintf_colored>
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
  80155a:	68 84 4d 80 00       	push   $0x804d84
  80155f:	6a 03                	push   $0x3
  801561:	e8 c0 0a 00 00       	call   802026 <cprintf_colored>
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
  8015fe:	68 ab 4d 80 00       	push   $0x804dab
  801603:	6a 0c                	push   $0xc
  801605:	e8 1c 0a 00 00       	call   802026 <cprintf_colored>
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
  80162b:	68 c0 4d 80 00       	push   $0x804dc0
  801630:	6a 03                	push   $0x3
  801632:	e8 ef 09 00 00       	call   802026 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 d4 21 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ec 4d 80 00       	push   $0x804dec
  801667:	6a 0c                	push   $0xc
  801669:	e8 b8 09 00 00       	call   802026 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 5d 21 00 00       	call   8037d6 <sys_calculate_free_frames>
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
  8016cd:	68 58 4e 80 00       	push   $0x804e58
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 4d 09 00 00       	call   802026 <cprintf_colored>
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
  801713:	68 b0 4e 80 00       	push   $0x804eb0
  801718:	6a 0f                	push   $0xf
  80171a:	68 dd 4e 80 00       	push   $0x804edd
  80171f:	e8 07 06 00 00       	call   801d2b <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801724:	c7 45 f0 00 00 00 80 	movl   $0x80000000,-0x10(%ebp)

	int extraPages = 2;
  80172b:	c7 45 f4 02 00 00 00 	movl   $0x2,-0xc(%ebp)
	uint32 *x,*y,*z, *expectedVA;
	int diff, expected;
	int freeFrames, usedDiskPages ;
	int32 parentenvID = sys_getparentenvid();
  801732:	e8 80 22 00 00       	call   8039b7 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	//GET: z then y then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 e7 1f 00 00       	call   803726 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 92 20 00 00       	call   8037d6 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 d5 20 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 f8 4e 80 00       	push   $0x804ef8
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 96 1e 00 00       	call   8035f5 <sget>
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
  80177c:	68 fc 4e 80 00       	push   $0x804efc
  801781:	6a 25                	push   $0x25
  801783:	68 dd 4e 80 00       	push   $0x804edd
  801788:	e8 9e 05 00 00       	call   801d2b <_panic>
		expected = 1 ; /*1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 3a 20 00 00       	call   8037d6 <sys_calculate_free_frames>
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
  8017ca:	e8 07 20 00 00       	call   8037d6 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 78 4f 80 00       	push   $0x804f78
  8017e0:	6a 29                	push   $0x29
  8017e2:	68 dd 4e 80 00       	push   $0x804edd
  8017e7:	e8 3f 05 00 00       	call   801d2b <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 30 20 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 16 50 80 00       	push   $0x805016
  8017fe:	6a 2a                	push   $0x2a
  801800:	68 dd 4e 80 00       	push   $0x804edd
  801805:	e8 21 05 00 00       	call   801d2b <_panic>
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
  801835:	e8 06 1f 00 00       	call   803740 <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 e7 1e 00 00       	call   803726 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 92 1f 00 00       	call   8037d6 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 d5 1f 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		y = sget(parentenvID,"y");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 33 50 80 00       	push   $0x805033
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 96 1d 00 00       	call   8035f5 <sget>
  80185f:	83 c4 10             	add    $0x10,%esp
  801862:	89 45 d0             	mov    %eax,-0x30(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 1 * PAGE_SIZE);
  801865:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801868:	05 00 10 00 00       	add    $0x1000,%eax
  80186d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (y != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, y);
  801870:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801873:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801876:	74 1a                	je     801892 <_main+0x1a4>
  801878:	83 ec 0c             	sub    $0xc,%esp
  80187b:	ff 75 d0             	pushl  -0x30(%ebp)
  80187e:	ff 75 dc             	pushl  -0x24(%ebp)
  801881:	68 fc 4e 80 00       	push   $0x804efc
  801886:	6a 37                	push   $0x37
  801888:	68 dd 4e 80 00       	push   $0x804edd
  80188d:	e8 99 04 00 00       	call   801d2b <_panic>
		expected = 0 ;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 35 1f 00 00       	call   8037d6 <sys_calculate_free_frames>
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
  8018c9:	e8 08 1f 00 00       	call   8037d6 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 38 50 80 00       	push   $0x805038
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 dd 4e 80 00       	push   $0x804edd
  8018e5:	e8 41 04 00 00       	call   801d2b <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 32 1f 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 16 50 80 00       	push   $0x805016
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 dd 4e 80 00       	push   $0x804edd
  801903:	e8 23 04 00 00       	call   801d2b <_panic>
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
  801933:	e8 08 1e 00 00       	call   803740 <sys_unlock_cons>

	if (*y != 20) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 14             	cmp    $0x14,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 d0 50 80 00       	push   $0x8050d0
  80194a:	6a 43                	push   $0x43
  80194c:	68 dd 4e 80 00       	push   $0x804edd
  801951:	e8 d5 03 00 00       	call   801d2b <_panic>

	sys_lock_cons();
  801956:	e8 cb 1d 00 00       	call   803726 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80195b:	e8 76 1e 00 00       	call   8037d6 <sys_calculate_free_frames>
  801960:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801963:	e8 b9 1e 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  801968:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80196b:	83 ec 08             	sub    $0x8,%esp
  80196e:	68 07 51 80 00       	push   $0x805107
  801973:	ff 75 ec             	pushl  -0x14(%ebp)
  801976:	e8 7a 1c 00 00       	call   8035f5 <sget>
  80197b:	83 c4 10             	add    $0x10,%esp
  80197e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 2 * PAGE_SIZE);
  801981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801984:	05 00 20 00 00       	add    $0x2000,%eax
  801989:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, x);
  80198c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80198f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801992:	74 1a                	je     8019ae <_main+0x2c0>
  801994:	83 ec 0c             	sub    $0xc,%esp
  801997:	ff 75 cc             	pushl  -0x34(%ebp)
  80199a:	ff 75 dc             	pushl  -0x24(%ebp)
  80199d:	68 fc 4e 80 00       	push   $0x804efc
  8019a2:	6a 4b                	push   $0x4b
  8019a4:	68 dd 4e 80 00       	push   $0x804edd
  8019a9:	e8 7d 03 00 00       	call   801d2b <_panic>
		expected = 0 ;
  8019ae:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  8019b5:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8019b8:	e8 19 1e 00 00       	call   8037d6 <sys_calculate_free_frames>
  8019bd:	29 c3                	sub    %eax,%ebx
  8019bf:	89 d8                	mov    %ebx,%eax
  8019c1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages))
  8019c4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ca:	01 d0                	add    %edx,%eax
  8019cc:	83 ec 04             	sub    $0x4,%esp
  8019cf:	50                   	push   %eax
  8019d0:	ff 75 d8             	pushl  -0x28(%ebp)
  8019d3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019d6:	e8 5d e6 ff ff       	call   800038 <inRange>
  8019db:	83 c4 10             	add    $0x10,%esp
  8019de:	85 c0                	test   %eax,%eax
  8019e0:	75 24                	jne    801a06 <_main+0x318>
			panic("Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);
  8019e2:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8019e5:	e8 ec 1d 00 00       	call   8037d6 <sys_calculate_free_frames>
  8019ea:	29 c3                	sub    %eax,%ebx
  8019ec:	89 d8                	mov    %ebx,%eax
  8019ee:	83 ec 0c             	sub    $0xc,%esp
  8019f1:	ff 75 d8             	pushl  -0x28(%ebp)
  8019f4:	50                   	push   %eax
  8019f5:	68 38 50 80 00       	push   $0x805038
  8019fa:	6a 4f                	push   $0x4f
  8019fc:	68 dd 4e 80 00       	push   $0x804edd
  801a01:	e8 25 03 00 00       	call   801d2b <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  801a06:	e8 16 1e 00 00       	call   803821 <sys_pf_calculate_allocated_pages>
  801a0b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a0e:	74 14                	je     801a24 <_main+0x336>
  801a10:	83 ec 04             	sub    $0x4,%esp
  801a13:	68 16 50 80 00       	push   $0x805016
  801a18:	6a 50                	push   $0x50
  801a1a:	68 dd 4e 80 00       	push   $0x804edd
  801a1f:	e8 07 03 00 00       	call   801d2b <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a24:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a2a:	01 d0                	add    %edx,%eax
  801a2c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a2f:	75 09                	jne    801a3a <_main+0x34c>
  801a31:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a38:	eb 15                	jmp    801a4f <_main+0x361>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801a3a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a40:	01 d0                	add    %edx,%eax
  801a42:	48                   	dec    %eax
  801a43:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a46:	75 07                	jne    801a4f <_main+0x361>
  801a48:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}
	sys_unlock_cons();
  801a4f:	e8 ec 1c 00 00       	call   803740 <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801a54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a57:	8b 00                	mov    (%eax),%eax
  801a59:	83 f8 0a             	cmp    $0xa,%eax
  801a5c:	74 14                	je     801a72 <_main+0x384>
  801a5e:	83 ec 04             	sub    $0x4,%esp
  801a61:	68 d0 50 80 00       	push   $0x8050d0
  801a66:	6a 56                	push   $0x56
  801a68:	68 dd 4e 80 00       	push   $0x804edd
  801a6d:	e8 b9 02 00 00       	call   801d2b <_panic>

	*z = *x + *y ;
  801a72:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a75:	8b 10                	mov    (%eax),%edx
  801a77:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a7a:	8b 00                	mov    (%eax),%eax
  801a7c:	01 c2                	add    %eax,%edx
  801a7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a81:	89 10                	mov    %edx,(%eax)
	if (*z != 30) panic("Get(): Shared Variable is not created or got correctly") ;
  801a83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a86:	8b 00                	mov    (%eax),%eax
  801a88:	83 f8 1e             	cmp    $0x1e,%eax
  801a8b:	74 14                	je     801aa1 <_main+0x3b3>
  801a8d:	83 ec 04             	sub    $0x4,%esp
  801a90:	68 d0 50 80 00       	push   $0x8050d0
  801a95:	6a 59                	push   $0x59
  801a97:	68 dd 4e 80 00       	push   $0x804edd
  801a9c:	e8 8a 02 00 00       	call   801d2b <_panic>

	//To indicate that it's completed successfully
	inctst();
  801aa1:	e8 00 20 00 00       	call   803aa6 <inctst>

	cprintf_colored(TEXT_green, "Slave1 completed.\n");
  801aa6:	83 ec 08             	sub    $0x8,%esp
  801aa9:	68 09 51 80 00       	push   $0x805109
  801aae:	6a 02                	push   $0x2
  801ab0:	e8 71 05 00 00       	call   802026 <cprintf_colored>
  801ab5:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  801ab8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  801abf:	00 00 00 
	return;
  801ac2:	90                   	nop
}
  801ac3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ac6:	5b                   	pop    %ebx
  801ac7:	5e                   	pop    %esi
  801ac8:	5d                   	pop    %ebp
  801ac9:	c3                   	ret    

00801aca <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
  801acd:	57                   	push   %edi
  801ace:	56                   	push   %esi
  801acf:	53                   	push   %ebx
  801ad0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801ad6:	e8 c3 1e 00 00       	call   80399e <sys_getenvindex>
  801adb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801ade:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ae1:	89 d0                	mov    %edx,%eax
  801ae3:	c1 e0 03             	shl    $0x3,%eax
  801ae6:	01 d0                	add    %edx,%eax
  801ae8:	c1 e0 07             	shl    $0x7,%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	c1 e0 02             	shl    $0x2,%eax
  801af0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801af5:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801afa:	a1 38 62 94 00       	mov    0x946238,%eax
  801aff:	8a 40 18             	mov    0x18(%eax),%al
  801b02:	84 c0                	test   %al,%al
  801b04:	74 0d                	je     801b13 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801b06:	a1 38 62 94 00       	mov    0x946238,%eax
  801b0b:	83 c0 18             	add    $0x18,%eax
  801b0e:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801b13:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b17:	7e 0a                	jle    801b23 <libmain+0x59>
		binaryname = argv[0];
  801b19:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1c:	8b 00                	mov    (%eax),%eax
  801b1e:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801b23:	83 ec 08             	sub    $0x8,%esp
  801b26:	ff 75 0c             	pushl  0xc(%ebp)
  801b29:	ff 75 08             	pushl  0x8(%ebp)
  801b2c:	e8 bd fb ff ff       	call   8016ee <_main>
  801b31:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801b34:	a1 00 60 80 00       	mov    0x806000,%eax
  801b39:	85 c0                	test   %eax,%eax
  801b3b:	0f 84 b8 01 00 00    	je     801cf9 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801b41:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b47:	bb 58 52 80 00       	mov    $0x805258,%ebx
  801b4c:	ba 0e 00 00 00       	mov    $0xe,%edx
  801b51:	89 c7                	mov    %eax,%edi
  801b53:	89 de                	mov    %ebx,%esi
  801b55:	89 d1                	mov    %edx,%ecx
  801b57:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b59:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801b5f:	b9 56 00 00 00       	mov    $0x56,%ecx
  801b64:	b0 00                	mov    $0x0,%al
  801b66:	89 d7                	mov    %edx,%edi
  801b68:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801b6a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801b71:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801b74:	83 ec 08             	sub    $0x8,%esp
  801b77:	50                   	push   %eax
  801b78:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b7e:	50                   	push   %eax
  801b7f:	e8 1a 20 00 00       	call   803b9e <sys_utilities>
  801b84:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b87:	e8 9a 1b 00 00       	call   803726 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b8c:	83 ec 0c             	sub    $0xc,%esp
  801b8f:	68 34 51 80 00       	push   $0x805134
  801b94:	e8 60 04 00 00       	call   801ff9 <cprintf>
  801b99:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b9c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9f:	85 c0                	test   %eax,%eax
  801ba1:	74 58                	je     801bfb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ba3:	e8 14 20 00 00       	call   803bbc <sys_get_optimal_num_faults>
  801ba8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801bab:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801bb1:	bb bc 52 80 00       	mov    $0x8052bc,%ebx
  801bb6:	ba 11 00 00 00       	mov    $0x11,%edx
  801bbb:	89 c7                	mov    %eax,%edi
  801bbd:	89 de                	mov    %ebx,%esi
  801bbf:	89 d1                	mov    %edx,%ecx
  801bc1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801bc3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801bc6:	b9 53 00 00 00       	mov    $0x53,%ecx
  801bcb:	b0 00                	mov    $0x0,%al
  801bcd:	89 d7                	mov    %edx,%edi
  801bcf:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801bd1:	83 ec 08             	sub    $0x8,%esp
  801bd4:	ff 75 dc             	pushl  -0x24(%ebp)
  801bd7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801bdd:	50                   	push   %eax
  801bde:	e8 bb 1f 00 00       	call   803b9e <sys_utilities>
  801be3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801be6:	83 ec 08             	sub    $0x8,%esp
  801be9:	ff 75 dc             	pushl  -0x24(%ebp)
  801bec:	68 5c 51 80 00       	push   $0x80515c
  801bf1:	e8 03 04 00 00       	call   801ff9 <cprintf>
  801bf6:	83 c4 10             	add    $0x10,%esp
  801bf9:	eb 59                	jmp    801c54 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bfb:	a1 38 62 94 00       	mov    0x946238,%eax
  801c00:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801c06:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801c11:	83 ec 04             	sub    $0x4,%esp
  801c14:	52                   	push   %edx
  801c15:	50                   	push   %eax
  801c16:	68 80 51 80 00       	push   $0x805180
  801c1b:	e8 d9 03 00 00       	call   801ff9 <cprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801c23:	a1 38 62 94 00       	mov    0x946238,%eax
  801c28:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801c2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801c33:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801c39:	a1 38 62 94 00       	mov    0x946238,%eax
  801c3e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801c44:	51                   	push   %ecx
  801c45:	52                   	push   %edx
  801c46:	50                   	push   %eax
  801c47:	68 a8 51 80 00       	push   $0x8051a8
  801c4c:	e8 a8 03 00 00       	call   801ff9 <cprintf>
  801c51:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801c54:	a1 38 62 94 00       	mov    0x946238,%eax
  801c59:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801c5f:	83 ec 08             	sub    $0x8,%esp
  801c62:	50                   	push   %eax
  801c63:	68 00 52 80 00       	push   $0x805200
  801c68:	e8 8c 03 00 00       	call   801ff9 <cprintf>
  801c6d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	68 14 52 80 00       	push   $0x805214
  801c78:	e8 7c 03 00 00       	call   801ff9 <cprintf>
  801c7d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c80:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c87:	eb 29                	jmp    801cb2 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801c89:	a1 38 62 94 00       	mov    0x946238,%eax
  801c8e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c91:	81 c2 74 04 00 00    	add    $0x474,%edx
  801c97:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801c9b:	83 ec 04             	sub    $0x4,%esp
  801c9e:	50                   	push   %eax
  801c9f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ca2:	68 2b 52 80 00       	push   $0x80522b
  801ca7:	e8 4d 03 00 00       	call   801ff9 <cprintf>
  801cac:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801caf:	ff 45 e4             	incl   -0x1c(%ebp)
  801cb2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801cb6:	7e d1                	jle    801c89 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801cb8:	83 ec 0c             	sub    $0xc,%esp
  801cbb:	68 3a 52 80 00       	push   $0x80523a
  801cc0:	e8 34 03 00 00       	call   801ff9 <cprintf>
  801cc5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801cc8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ccd:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801cd3:	83 ec 08             	sub    $0x8,%esp
  801cd6:	50                   	push   %eax
  801cd7:	68 3e 52 80 00       	push   $0x80523e
  801cdc:	e8 18 03 00 00       	call   801ff9 <cprintf>
  801ce1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ce4:	83 ec 0c             	sub    $0xc,%esp
  801ce7:	68 34 51 80 00       	push   $0x805134
  801cec:	e8 08 03 00 00       	call   801ff9 <cprintf>
  801cf1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801cf4:	e8 47 1a 00 00       	call   803740 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801cf9:	e8 1f 00 00 00       	call   801d1d <exit>
}
  801cfe:	90                   	nop
  801cff:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801d02:	5b                   	pop    %ebx
  801d03:	5e                   	pop    %esi
  801d04:	5f                   	pop    %edi
  801d05:	5d                   	pop    %ebp
  801d06:	c3                   	ret    

00801d07 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801d07:	55                   	push   %ebp
  801d08:	89 e5                	mov    %esp,%ebp
  801d0a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801d0d:	83 ec 0c             	sub    $0xc,%esp
  801d10:	6a 00                	push   $0x0
  801d12:	e8 53 1c 00 00       	call   80396a <sys_destroy_env>
  801d17:	83 c4 10             	add    $0x10,%esp
}
  801d1a:	90                   	nop
  801d1b:	c9                   	leave  
  801d1c:	c3                   	ret    

00801d1d <exit>:

void
exit(void)
{
  801d1d:	55                   	push   %ebp
  801d1e:	89 e5                	mov    %esp,%ebp
  801d20:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801d23:	e8 a8 1c 00 00       	call   8039d0 <sys_exit_env>
}
  801d28:	90                   	nop
  801d29:	c9                   	leave  
  801d2a:	c3                   	ret    

00801d2b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
  801d2e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801d31:	8d 45 10             	lea    0x10(%ebp),%eax
  801d34:	83 c0 04             	add    $0x4,%eax
  801d37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801d3a:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801d3f:	85 c0                	test   %eax,%eax
  801d41:	74 16                	je     801d59 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801d43:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801d48:	83 ec 08             	sub    $0x8,%esp
  801d4b:	50                   	push   %eax
  801d4c:	68 20 53 80 00       	push   $0x805320
  801d51:	e8 a3 02 00 00       	call   801ff9 <cprintf>
  801d56:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d59:	a1 04 60 80 00       	mov    0x806004,%eax
  801d5e:	83 ec 0c             	sub    $0xc,%esp
  801d61:	ff 75 0c             	pushl  0xc(%ebp)
  801d64:	ff 75 08             	pushl  0x8(%ebp)
  801d67:	50                   	push   %eax
  801d68:	68 28 53 80 00       	push   $0x805328
  801d6d:	6a 74                	push   $0x74
  801d6f:	e8 b2 02 00 00       	call   802026 <cprintf_colored>
  801d74:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d77:	8b 45 10             	mov    0x10(%ebp),%eax
  801d7a:	83 ec 08             	sub    $0x8,%esp
  801d7d:	ff 75 f4             	pushl  -0xc(%ebp)
  801d80:	50                   	push   %eax
  801d81:	e8 04 02 00 00       	call   801f8a <vcprintf>
  801d86:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801d89:	83 ec 08             	sub    $0x8,%esp
  801d8c:	6a 00                	push   $0x0
  801d8e:	68 50 53 80 00       	push   $0x805350
  801d93:	e8 f2 01 00 00       	call   801f8a <vcprintf>
  801d98:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801d9b:	e8 7d ff ff ff       	call   801d1d <exit>

	// should not return here
	while (1) ;
  801da0:	eb fe                	jmp    801da0 <_panic+0x75>

00801da2 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801da2:	55                   	push   %ebp
  801da3:	89 e5                	mov    %esp,%ebp
  801da5:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801da8:	a1 38 62 94 00       	mov    0x946238,%eax
  801dad:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801db3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db6:	39 c2                	cmp    %eax,%edx
  801db8:	74 14                	je     801dce <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801dba:	83 ec 04             	sub    $0x4,%esp
  801dbd:	68 54 53 80 00       	push   $0x805354
  801dc2:	6a 26                	push   $0x26
  801dc4:	68 a0 53 80 00       	push   $0x8053a0
  801dc9:	e8 5d ff ff ff       	call   801d2b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801dce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801dd5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ddc:	e9 c5 00 00 00       	jmp    801ea6 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801de1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801deb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dee:	01 d0                	add    %edx,%eax
  801df0:	8b 00                	mov    (%eax),%eax
  801df2:	85 c0                	test   %eax,%eax
  801df4:	75 08                	jne    801dfe <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801df6:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801df9:	e9 a5 00 00 00       	jmp    801ea3 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801dfe:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e05:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801e0c:	eb 69                	jmp    801e77 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801e0e:	a1 38 62 94 00       	mov    0x946238,%eax
  801e13:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e19:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e1c:	89 d0                	mov    %edx,%eax
  801e1e:	01 c0                	add    %eax,%eax
  801e20:	01 d0                	add    %edx,%eax
  801e22:	c1 e0 03             	shl    $0x3,%eax
  801e25:	01 c8                	add    %ecx,%eax
  801e27:	8a 40 04             	mov    0x4(%eax),%al
  801e2a:	84 c0                	test   %al,%al
  801e2c:	75 46                	jne    801e74 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801e33:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e39:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e3c:	89 d0                	mov    %edx,%eax
  801e3e:	01 c0                	add    %eax,%eax
  801e40:	01 d0                	add    %edx,%eax
  801e42:	c1 e0 03             	shl    $0x3,%eax
  801e45:	01 c8                	add    %ecx,%eax
  801e47:	8b 00                	mov    (%eax),%eax
  801e49:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e4c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e4f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e54:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e59:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e60:	8b 45 08             	mov    0x8(%ebp),%eax
  801e63:	01 c8                	add    %ecx,%eax
  801e65:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e67:	39 c2                	cmp    %eax,%edx
  801e69:	75 09                	jne    801e74 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e6b:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e72:	eb 15                	jmp    801e89 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e74:	ff 45 e8             	incl   -0x18(%ebp)
  801e77:	a1 38 62 94 00       	mov    0x946238,%eax
  801e7c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e85:	39 c2                	cmp    %eax,%edx
  801e87:	77 85                	ja     801e0e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801e89:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e8d:	75 14                	jne    801ea3 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801e8f:	83 ec 04             	sub    $0x4,%esp
  801e92:	68 ac 53 80 00       	push   $0x8053ac
  801e97:	6a 3a                	push   $0x3a
  801e99:	68 a0 53 80 00       	push   $0x8053a0
  801e9e:	e8 88 fe ff ff       	call   801d2b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801ea3:	ff 45 f0             	incl   -0x10(%ebp)
  801ea6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801eac:	0f 8c 2f ff ff ff    	jl     801de1 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801eb2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801eb9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801ec0:	eb 26                	jmp    801ee8 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801ec2:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ecd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ed0:	89 d0                	mov    %edx,%eax
  801ed2:	01 c0                	add    %eax,%eax
  801ed4:	01 d0                	add    %edx,%eax
  801ed6:	c1 e0 03             	shl    $0x3,%eax
  801ed9:	01 c8                	add    %ecx,%eax
  801edb:	8a 40 04             	mov    0x4(%eax),%al
  801ede:	3c 01                	cmp    $0x1,%al
  801ee0:	75 03                	jne    801ee5 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801ee2:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ee5:	ff 45 e0             	incl   -0x20(%ebp)
  801ee8:	a1 38 62 94 00       	mov    0x946238,%eax
  801eed:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801ef3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef6:	39 c2                	cmp    %eax,%edx
  801ef8:	77 c8                	ja     801ec2 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801efa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801f00:	74 14                	je     801f16 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801f02:	83 ec 04             	sub    $0x4,%esp
  801f05:	68 00 54 80 00       	push   $0x805400
  801f0a:	6a 44                	push   $0x44
  801f0c:	68 a0 53 80 00       	push   $0x8053a0
  801f11:	e8 15 fe ff ff       	call   801d2b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801f16:	90                   	nop
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
  801f1c:	53                   	push   %ebx
  801f1d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801f20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f23:	8b 00                	mov    (%eax),%eax
  801f25:	8d 48 01             	lea    0x1(%eax),%ecx
  801f28:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f2b:	89 0a                	mov    %ecx,(%edx)
  801f2d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f30:	88 d1                	mov    %dl,%cl
  801f32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f35:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801f39:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f3c:	8b 00                	mov    (%eax),%eax
  801f3e:	3d ff 00 00 00       	cmp    $0xff,%eax
  801f43:	75 30                	jne    801f75 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801f45:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f4b:	a0 40 62 94 00       	mov    0x946240,%al
  801f50:	0f b6 c0             	movzbl %al,%eax
  801f53:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f56:	8b 09                	mov    (%ecx),%ecx
  801f58:	89 cb                	mov    %ecx,%ebx
  801f5a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f5d:	83 c1 08             	add    $0x8,%ecx
  801f60:	52                   	push   %edx
  801f61:	50                   	push   %eax
  801f62:	53                   	push   %ebx
  801f63:	51                   	push   %ecx
  801f64:	e8 79 17 00 00       	call   8036e2 <sys_cputs>
  801f69:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f75:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f78:	8b 40 04             	mov    0x4(%eax),%eax
  801f7b:	8d 50 01             	lea    0x1(%eax),%edx
  801f7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f81:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f84:	90                   	nop
  801f85:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f88:	c9                   	leave  
  801f89:	c3                   	ret    

00801f8a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801f8a:	55                   	push   %ebp
  801f8b:	89 e5                	mov    %esp,%ebp
  801f8d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801f93:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801f9a:	00 00 00 
	b.cnt = 0;
  801f9d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801fa4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801fa7:	ff 75 0c             	pushl  0xc(%ebp)
  801faa:	ff 75 08             	pushl  0x8(%ebp)
  801fad:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fb3:	50                   	push   %eax
  801fb4:	68 19 1f 80 00       	push   $0x801f19
  801fb9:	e8 5a 02 00 00       	call   802218 <vprintfmt>
  801fbe:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801fc1:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801fc7:	a0 40 62 94 00       	mov    0x946240,%al
  801fcc:	0f b6 c0             	movzbl %al,%eax
  801fcf:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801fd5:	52                   	push   %edx
  801fd6:	50                   	push   %eax
  801fd7:	51                   	push   %ecx
  801fd8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fde:	83 c0 08             	add    $0x8,%eax
  801fe1:	50                   	push   %eax
  801fe2:	e8 fb 16 00 00       	call   8036e2 <sys_cputs>
  801fe7:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801fea:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801ff1:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801ff7:	c9                   	leave  
  801ff8:	c3                   	ret    

00801ff9 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801ff9:	55                   	push   %ebp
  801ffa:	89 e5                	mov    %esp,%ebp
  801ffc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fff:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  802006:	8d 45 0c             	lea    0xc(%ebp),%eax
  802009:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80200c:	8b 45 08             	mov    0x8(%ebp),%eax
  80200f:	83 ec 08             	sub    $0x8,%esp
  802012:	ff 75 f4             	pushl  -0xc(%ebp)
  802015:	50                   	push   %eax
  802016:	e8 6f ff ff ff       	call   801f8a <vcprintf>
  80201b:	83 c4 10             	add    $0x10,%esp
  80201e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802021:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802024:	c9                   	leave  
  802025:	c3                   	ret    

00802026 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802026:	55                   	push   %ebp
  802027:	89 e5                	mov    %esp,%ebp
  802029:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80202c:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802033:	8b 45 08             	mov    0x8(%ebp),%eax
  802036:	c1 e0 08             	shl    $0x8,%eax
  802039:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  80203e:	8d 45 0c             	lea    0xc(%ebp),%eax
  802041:	83 c0 04             	add    $0x4,%eax
  802044:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802047:	8b 45 0c             	mov    0xc(%ebp),%eax
  80204a:	83 ec 08             	sub    $0x8,%esp
  80204d:	ff 75 f4             	pushl  -0xc(%ebp)
  802050:	50                   	push   %eax
  802051:	e8 34 ff ff ff       	call   801f8a <vcprintf>
  802056:	83 c4 10             	add    $0x10,%esp
  802059:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80205c:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  802063:	07 00 00 

	return cnt;
  802066:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802069:	c9                   	leave  
  80206a:	c3                   	ret    

0080206b <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80206b:	55                   	push   %ebp
  80206c:	89 e5                	mov    %esp,%ebp
  80206e:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802071:	e8 b0 16 00 00       	call   803726 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802076:	8d 45 0c             	lea    0xc(%ebp),%eax
  802079:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80207c:	8b 45 08             	mov    0x8(%ebp),%eax
  80207f:	83 ec 08             	sub    $0x8,%esp
  802082:	ff 75 f4             	pushl  -0xc(%ebp)
  802085:	50                   	push   %eax
  802086:	e8 ff fe ff ff       	call   801f8a <vcprintf>
  80208b:	83 c4 10             	add    $0x10,%esp
  80208e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802091:	e8 aa 16 00 00       	call   803740 <sys_unlock_cons>
	return cnt;
  802096:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802099:	c9                   	leave  
  80209a:	c3                   	ret    

0080209b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80209b:	55                   	push   %ebp
  80209c:	89 e5                	mov    %esp,%ebp
  80209e:	53                   	push   %ebx
  80209f:	83 ec 14             	sub    $0x14,%esp
  8020a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8020a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8020ae:	8b 45 18             	mov    0x18(%ebp),%eax
  8020b1:	ba 00 00 00 00       	mov    $0x0,%edx
  8020b6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020b9:	77 55                	ja     802110 <printnum+0x75>
  8020bb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020be:	72 05                	jb     8020c5 <printnum+0x2a>
  8020c0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020c3:	77 4b                	ja     802110 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8020c5:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8020c8:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8020cb:	8b 45 18             	mov    0x18(%ebp),%eax
  8020ce:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d3:	52                   	push   %edx
  8020d4:	50                   	push   %eax
  8020d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8020d8:	ff 75 f0             	pushl  -0x10(%ebp)
  8020db:	e8 f8 22 00 00       	call   8043d8 <__udivdi3>
  8020e0:	83 c4 10             	add    $0x10,%esp
  8020e3:	83 ec 04             	sub    $0x4,%esp
  8020e6:	ff 75 20             	pushl  0x20(%ebp)
  8020e9:	53                   	push   %ebx
  8020ea:	ff 75 18             	pushl  0x18(%ebp)
  8020ed:	52                   	push   %edx
  8020ee:	50                   	push   %eax
  8020ef:	ff 75 0c             	pushl  0xc(%ebp)
  8020f2:	ff 75 08             	pushl  0x8(%ebp)
  8020f5:	e8 a1 ff ff ff       	call   80209b <printnum>
  8020fa:	83 c4 20             	add    $0x20,%esp
  8020fd:	eb 1a                	jmp    802119 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8020ff:	83 ec 08             	sub    $0x8,%esp
  802102:	ff 75 0c             	pushl  0xc(%ebp)
  802105:	ff 75 20             	pushl  0x20(%ebp)
  802108:	8b 45 08             	mov    0x8(%ebp),%eax
  80210b:	ff d0                	call   *%eax
  80210d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802110:	ff 4d 1c             	decl   0x1c(%ebp)
  802113:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802117:	7f e6                	jg     8020ff <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802119:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80211c:	bb 00 00 00 00       	mov    $0x0,%ebx
  802121:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802124:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802127:	53                   	push   %ebx
  802128:	51                   	push   %ecx
  802129:	52                   	push   %edx
  80212a:	50                   	push   %eax
  80212b:	e8 b8 23 00 00       	call   8044e8 <__umoddi3>
  802130:	83 c4 10             	add    $0x10,%esp
  802133:	05 74 56 80 00       	add    $0x805674,%eax
  802138:	8a 00                	mov    (%eax),%al
  80213a:	0f be c0             	movsbl %al,%eax
  80213d:	83 ec 08             	sub    $0x8,%esp
  802140:	ff 75 0c             	pushl  0xc(%ebp)
  802143:	50                   	push   %eax
  802144:	8b 45 08             	mov    0x8(%ebp),%eax
  802147:	ff d0                	call   *%eax
  802149:	83 c4 10             	add    $0x10,%esp
}
  80214c:	90                   	nop
  80214d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802150:	c9                   	leave  
  802151:	c3                   	ret    

00802152 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802152:	55                   	push   %ebp
  802153:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802155:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802159:	7e 1c                	jle    802177 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80215b:	8b 45 08             	mov    0x8(%ebp),%eax
  80215e:	8b 00                	mov    (%eax),%eax
  802160:	8d 50 08             	lea    0x8(%eax),%edx
  802163:	8b 45 08             	mov    0x8(%ebp),%eax
  802166:	89 10                	mov    %edx,(%eax)
  802168:	8b 45 08             	mov    0x8(%ebp),%eax
  80216b:	8b 00                	mov    (%eax),%eax
  80216d:	83 e8 08             	sub    $0x8,%eax
  802170:	8b 50 04             	mov    0x4(%eax),%edx
  802173:	8b 00                	mov    (%eax),%eax
  802175:	eb 40                	jmp    8021b7 <getuint+0x65>
	else if (lflag)
  802177:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80217b:	74 1e                	je     80219b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80217d:	8b 45 08             	mov    0x8(%ebp),%eax
  802180:	8b 00                	mov    (%eax),%eax
  802182:	8d 50 04             	lea    0x4(%eax),%edx
  802185:	8b 45 08             	mov    0x8(%ebp),%eax
  802188:	89 10                	mov    %edx,(%eax)
  80218a:	8b 45 08             	mov    0x8(%ebp),%eax
  80218d:	8b 00                	mov    (%eax),%eax
  80218f:	83 e8 04             	sub    $0x4,%eax
  802192:	8b 00                	mov    (%eax),%eax
  802194:	ba 00 00 00 00       	mov    $0x0,%edx
  802199:	eb 1c                	jmp    8021b7 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80219b:	8b 45 08             	mov    0x8(%ebp),%eax
  80219e:	8b 00                	mov    (%eax),%eax
  8021a0:	8d 50 04             	lea    0x4(%eax),%edx
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	89 10                	mov    %edx,(%eax)
  8021a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ab:	8b 00                	mov    (%eax),%eax
  8021ad:	83 e8 04             	sub    $0x4,%eax
  8021b0:	8b 00                	mov    (%eax),%eax
  8021b2:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8021b7:	5d                   	pop    %ebp
  8021b8:	c3                   	ret    

008021b9 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8021b9:	55                   	push   %ebp
  8021ba:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8021bc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8021c0:	7e 1c                	jle    8021de <getint+0x25>
		return va_arg(*ap, long long);
  8021c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c5:	8b 00                	mov    (%eax),%eax
  8021c7:	8d 50 08             	lea    0x8(%eax),%edx
  8021ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8021cd:	89 10                	mov    %edx,(%eax)
  8021cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d2:	8b 00                	mov    (%eax),%eax
  8021d4:	83 e8 08             	sub    $0x8,%eax
  8021d7:	8b 50 04             	mov    0x4(%eax),%edx
  8021da:	8b 00                	mov    (%eax),%eax
  8021dc:	eb 38                	jmp    802216 <getint+0x5d>
	else if (lflag)
  8021de:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021e2:	74 1a                	je     8021fe <getint+0x45>
		return va_arg(*ap, long);
  8021e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e7:	8b 00                	mov    (%eax),%eax
  8021e9:	8d 50 04             	lea    0x4(%eax),%edx
  8021ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ef:	89 10                	mov    %edx,(%eax)
  8021f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f4:	8b 00                	mov    (%eax),%eax
  8021f6:	83 e8 04             	sub    $0x4,%eax
  8021f9:	8b 00                	mov    (%eax),%eax
  8021fb:	99                   	cltd   
  8021fc:	eb 18                	jmp    802216 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8021fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802201:	8b 00                	mov    (%eax),%eax
  802203:	8d 50 04             	lea    0x4(%eax),%edx
  802206:	8b 45 08             	mov    0x8(%ebp),%eax
  802209:	89 10                	mov    %edx,(%eax)
  80220b:	8b 45 08             	mov    0x8(%ebp),%eax
  80220e:	8b 00                	mov    (%eax),%eax
  802210:	83 e8 04             	sub    $0x4,%eax
  802213:	8b 00                	mov    (%eax),%eax
  802215:	99                   	cltd   
}
  802216:	5d                   	pop    %ebp
  802217:	c3                   	ret    

00802218 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802218:	55                   	push   %ebp
  802219:	89 e5                	mov    %esp,%ebp
  80221b:	56                   	push   %esi
  80221c:	53                   	push   %ebx
  80221d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802220:	eb 17                	jmp    802239 <vprintfmt+0x21>
			if (ch == '\0')
  802222:	85 db                	test   %ebx,%ebx
  802224:	0f 84 c1 03 00 00    	je     8025eb <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80222a:	83 ec 08             	sub    $0x8,%esp
  80222d:	ff 75 0c             	pushl  0xc(%ebp)
  802230:	53                   	push   %ebx
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	ff d0                	call   *%eax
  802236:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802239:	8b 45 10             	mov    0x10(%ebp),%eax
  80223c:	8d 50 01             	lea    0x1(%eax),%edx
  80223f:	89 55 10             	mov    %edx,0x10(%ebp)
  802242:	8a 00                	mov    (%eax),%al
  802244:	0f b6 d8             	movzbl %al,%ebx
  802247:	83 fb 25             	cmp    $0x25,%ebx
  80224a:	75 d6                	jne    802222 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80224c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802250:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802257:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80225e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802265:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80226c:	8b 45 10             	mov    0x10(%ebp),%eax
  80226f:	8d 50 01             	lea    0x1(%eax),%edx
  802272:	89 55 10             	mov    %edx,0x10(%ebp)
  802275:	8a 00                	mov    (%eax),%al
  802277:	0f b6 d8             	movzbl %al,%ebx
  80227a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80227d:	83 f8 5b             	cmp    $0x5b,%eax
  802280:	0f 87 3d 03 00 00    	ja     8025c3 <vprintfmt+0x3ab>
  802286:	8b 04 85 98 56 80 00 	mov    0x805698(,%eax,4),%eax
  80228d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80228f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802293:	eb d7                	jmp    80226c <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802295:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802299:	eb d1                	jmp    80226c <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80229b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8022a2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022a5:	89 d0                	mov    %edx,%eax
  8022a7:	c1 e0 02             	shl    $0x2,%eax
  8022aa:	01 d0                	add    %edx,%eax
  8022ac:	01 c0                	add    %eax,%eax
  8022ae:	01 d8                	add    %ebx,%eax
  8022b0:	83 e8 30             	sub    $0x30,%eax
  8022b3:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8022b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8022b9:	8a 00                	mov    (%eax),%al
  8022bb:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8022be:	83 fb 2f             	cmp    $0x2f,%ebx
  8022c1:	7e 3e                	jle    802301 <vprintfmt+0xe9>
  8022c3:	83 fb 39             	cmp    $0x39,%ebx
  8022c6:	7f 39                	jg     802301 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8022c8:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8022cb:	eb d5                	jmp    8022a2 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8022cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8022d0:	83 c0 04             	add    $0x4,%eax
  8022d3:	89 45 14             	mov    %eax,0x14(%ebp)
  8022d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8022d9:	83 e8 04             	sub    $0x4,%eax
  8022dc:	8b 00                	mov    (%eax),%eax
  8022de:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8022e1:	eb 1f                	jmp    802302 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8022e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022e7:	79 83                	jns    80226c <vprintfmt+0x54>
				width = 0;
  8022e9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8022f0:	e9 77 ff ff ff       	jmp    80226c <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8022f5:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8022fc:	e9 6b ff ff ff       	jmp    80226c <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802301:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802302:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802306:	0f 89 60 ff ff ff    	jns    80226c <vprintfmt+0x54>
				width = precision, precision = -1;
  80230c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802312:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802319:	e9 4e ff ff ff       	jmp    80226c <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80231e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802321:	e9 46 ff ff ff       	jmp    80226c <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802326:	8b 45 14             	mov    0x14(%ebp),%eax
  802329:	83 c0 04             	add    $0x4,%eax
  80232c:	89 45 14             	mov    %eax,0x14(%ebp)
  80232f:	8b 45 14             	mov    0x14(%ebp),%eax
  802332:	83 e8 04             	sub    $0x4,%eax
  802335:	8b 00                	mov    (%eax),%eax
  802337:	83 ec 08             	sub    $0x8,%esp
  80233a:	ff 75 0c             	pushl  0xc(%ebp)
  80233d:	50                   	push   %eax
  80233e:	8b 45 08             	mov    0x8(%ebp),%eax
  802341:	ff d0                	call   *%eax
  802343:	83 c4 10             	add    $0x10,%esp
			break;
  802346:	e9 9b 02 00 00       	jmp    8025e6 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80234b:	8b 45 14             	mov    0x14(%ebp),%eax
  80234e:	83 c0 04             	add    $0x4,%eax
  802351:	89 45 14             	mov    %eax,0x14(%ebp)
  802354:	8b 45 14             	mov    0x14(%ebp),%eax
  802357:	83 e8 04             	sub    $0x4,%eax
  80235a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80235c:	85 db                	test   %ebx,%ebx
  80235e:	79 02                	jns    802362 <vprintfmt+0x14a>
				err = -err;
  802360:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802362:	83 fb 64             	cmp    $0x64,%ebx
  802365:	7f 0b                	jg     802372 <vprintfmt+0x15a>
  802367:	8b 34 9d e0 54 80 00 	mov    0x8054e0(,%ebx,4),%esi
  80236e:	85 f6                	test   %esi,%esi
  802370:	75 19                	jne    80238b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802372:	53                   	push   %ebx
  802373:	68 85 56 80 00       	push   $0x805685
  802378:	ff 75 0c             	pushl  0xc(%ebp)
  80237b:	ff 75 08             	pushl  0x8(%ebp)
  80237e:	e8 70 02 00 00       	call   8025f3 <printfmt>
  802383:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802386:	e9 5b 02 00 00       	jmp    8025e6 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80238b:	56                   	push   %esi
  80238c:	68 8e 56 80 00       	push   $0x80568e
  802391:	ff 75 0c             	pushl  0xc(%ebp)
  802394:	ff 75 08             	pushl  0x8(%ebp)
  802397:	e8 57 02 00 00       	call   8025f3 <printfmt>
  80239c:	83 c4 10             	add    $0x10,%esp
			break;
  80239f:	e9 42 02 00 00       	jmp    8025e6 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8023a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8023a7:	83 c0 04             	add    $0x4,%eax
  8023aa:	89 45 14             	mov    %eax,0x14(%ebp)
  8023ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8023b0:	83 e8 04             	sub    $0x4,%eax
  8023b3:	8b 30                	mov    (%eax),%esi
  8023b5:	85 f6                	test   %esi,%esi
  8023b7:	75 05                	jne    8023be <vprintfmt+0x1a6>
				p = "(null)";
  8023b9:	be 91 56 80 00       	mov    $0x805691,%esi
			if (width > 0 && padc != '-')
  8023be:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023c2:	7e 6d                	jle    802431 <vprintfmt+0x219>
  8023c4:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8023c8:	74 67                	je     802431 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8023ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023cd:	83 ec 08             	sub    $0x8,%esp
  8023d0:	50                   	push   %eax
  8023d1:	56                   	push   %esi
  8023d2:	e8 1e 03 00 00       	call   8026f5 <strnlen>
  8023d7:	83 c4 10             	add    $0x10,%esp
  8023da:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8023dd:	eb 16                	jmp    8023f5 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8023df:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8023e3:	83 ec 08             	sub    $0x8,%esp
  8023e6:	ff 75 0c             	pushl  0xc(%ebp)
  8023e9:	50                   	push   %eax
  8023ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ed:	ff d0                	call   *%eax
  8023ef:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8023f2:	ff 4d e4             	decl   -0x1c(%ebp)
  8023f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f9:	7f e4                	jg     8023df <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023fb:	eb 34                	jmp    802431 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8023fd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802401:	74 1c                	je     80241f <vprintfmt+0x207>
  802403:	83 fb 1f             	cmp    $0x1f,%ebx
  802406:	7e 05                	jle    80240d <vprintfmt+0x1f5>
  802408:	83 fb 7e             	cmp    $0x7e,%ebx
  80240b:	7e 12                	jle    80241f <vprintfmt+0x207>
					putch('?', putdat);
  80240d:	83 ec 08             	sub    $0x8,%esp
  802410:	ff 75 0c             	pushl  0xc(%ebp)
  802413:	6a 3f                	push   $0x3f
  802415:	8b 45 08             	mov    0x8(%ebp),%eax
  802418:	ff d0                	call   *%eax
  80241a:	83 c4 10             	add    $0x10,%esp
  80241d:	eb 0f                	jmp    80242e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80241f:	83 ec 08             	sub    $0x8,%esp
  802422:	ff 75 0c             	pushl  0xc(%ebp)
  802425:	53                   	push   %ebx
  802426:	8b 45 08             	mov    0x8(%ebp),%eax
  802429:	ff d0                	call   *%eax
  80242b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80242e:	ff 4d e4             	decl   -0x1c(%ebp)
  802431:	89 f0                	mov    %esi,%eax
  802433:	8d 70 01             	lea    0x1(%eax),%esi
  802436:	8a 00                	mov    (%eax),%al
  802438:	0f be d8             	movsbl %al,%ebx
  80243b:	85 db                	test   %ebx,%ebx
  80243d:	74 24                	je     802463 <vprintfmt+0x24b>
  80243f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802443:	78 b8                	js     8023fd <vprintfmt+0x1e5>
  802445:	ff 4d e0             	decl   -0x20(%ebp)
  802448:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80244c:	79 af                	jns    8023fd <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80244e:	eb 13                	jmp    802463 <vprintfmt+0x24b>
				putch(' ', putdat);
  802450:	83 ec 08             	sub    $0x8,%esp
  802453:	ff 75 0c             	pushl  0xc(%ebp)
  802456:	6a 20                	push   $0x20
  802458:	8b 45 08             	mov    0x8(%ebp),%eax
  80245b:	ff d0                	call   *%eax
  80245d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802460:	ff 4d e4             	decl   -0x1c(%ebp)
  802463:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802467:	7f e7                	jg     802450 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802469:	e9 78 01 00 00       	jmp    8025e6 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80246e:	83 ec 08             	sub    $0x8,%esp
  802471:	ff 75 e8             	pushl  -0x18(%ebp)
  802474:	8d 45 14             	lea    0x14(%ebp),%eax
  802477:	50                   	push   %eax
  802478:	e8 3c fd ff ff       	call   8021b9 <getint>
  80247d:	83 c4 10             	add    $0x10,%esp
  802480:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802483:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802486:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802489:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80248c:	85 d2                	test   %edx,%edx
  80248e:	79 23                	jns    8024b3 <vprintfmt+0x29b>
				putch('-', putdat);
  802490:	83 ec 08             	sub    $0x8,%esp
  802493:	ff 75 0c             	pushl  0xc(%ebp)
  802496:	6a 2d                	push   $0x2d
  802498:	8b 45 08             	mov    0x8(%ebp),%eax
  80249b:	ff d0                	call   *%eax
  80249d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8024a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024a6:	f7 d8                	neg    %eax
  8024a8:	83 d2 00             	adc    $0x0,%edx
  8024ab:	f7 da                	neg    %edx
  8024ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8024b3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024ba:	e9 bc 00 00 00       	jmp    80257b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8024bf:	83 ec 08             	sub    $0x8,%esp
  8024c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8024c5:	8d 45 14             	lea    0x14(%ebp),%eax
  8024c8:	50                   	push   %eax
  8024c9:	e8 84 fc ff ff       	call   802152 <getuint>
  8024ce:	83 c4 10             	add    $0x10,%esp
  8024d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8024d7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024de:	e9 98 00 00 00       	jmp    80257b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8024e3:	83 ec 08             	sub    $0x8,%esp
  8024e6:	ff 75 0c             	pushl  0xc(%ebp)
  8024e9:	6a 58                	push   $0x58
  8024eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ee:	ff d0                	call   *%eax
  8024f0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024f3:	83 ec 08             	sub    $0x8,%esp
  8024f6:	ff 75 0c             	pushl  0xc(%ebp)
  8024f9:	6a 58                	push   $0x58
  8024fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fe:	ff d0                	call   *%eax
  802500:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802503:	83 ec 08             	sub    $0x8,%esp
  802506:	ff 75 0c             	pushl  0xc(%ebp)
  802509:	6a 58                	push   $0x58
  80250b:	8b 45 08             	mov    0x8(%ebp),%eax
  80250e:	ff d0                	call   *%eax
  802510:	83 c4 10             	add    $0x10,%esp
			break;
  802513:	e9 ce 00 00 00       	jmp    8025e6 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802518:	83 ec 08             	sub    $0x8,%esp
  80251b:	ff 75 0c             	pushl  0xc(%ebp)
  80251e:	6a 30                	push   $0x30
  802520:	8b 45 08             	mov    0x8(%ebp),%eax
  802523:	ff d0                	call   *%eax
  802525:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802528:	83 ec 08             	sub    $0x8,%esp
  80252b:	ff 75 0c             	pushl  0xc(%ebp)
  80252e:	6a 78                	push   $0x78
  802530:	8b 45 08             	mov    0x8(%ebp),%eax
  802533:	ff d0                	call   *%eax
  802535:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802538:	8b 45 14             	mov    0x14(%ebp),%eax
  80253b:	83 c0 04             	add    $0x4,%eax
  80253e:	89 45 14             	mov    %eax,0x14(%ebp)
  802541:	8b 45 14             	mov    0x14(%ebp),%eax
  802544:	83 e8 04             	sub    $0x4,%eax
  802547:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802549:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80254c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802553:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80255a:	eb 1f                	jmp    80257b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80255c:	83 ec 08             	sub    $0x8,%esp
  80255f:	ff 75 e8             	pushl  -0x18(%ebp)
  802562:	8d 45 14             	lea    0x14(%ebp),%eax
  802565:	50                   	push   %eax
  802566:	e8 e7 fb ff ff       	call   802152 <getuint>
  80256b:	83 c4 10             	add    $0x10,%esp
  80256e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802571:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802574:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80257b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80257f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802582:	83 ec 04             	sub    $0x4,%esp
  802585:	52                   	push   %edx
  802586:	ff 75 e4             	pushl  -0x1c(%ebp)
  802589:	50                   	push   %eax
  80258a:	ff 75 f4             	pushl  -0xc(%ebp)
  80258d:	ff 75 f0             	pushl  -0x10(%ebp)
  802590:	ff 75 0c             	pushl  0xc(%ebp)
  802593:	ff 75 08             	pushl  0x8(%ebp)
  802596:	e8 00 fb ff ff       	call   80209b <printnum>
  80259b:	83 c4 20             	add    $0x20,%esp
			break;
  80259e:	eb 46                	jmp    8025e6 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8025a0:	83 ec 08             	sub    $0x8,%esp
  8025a3:	ff 75 0c             	pushl  0xc(%ebp)
  8025a6:	53                   	push   %ebx
  8025a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025aa:	ff d0                	call   *%eax
  8025ac:	83 c4 10             	add    $0x10,%esp
			break;
  8025af:	eb 35                	jmp    8025e6 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8025b1:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8025b8:	eb 2c                	jmp    8025e6 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8025ba:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8025c1:	eb 23                	jmp    8025e6 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8025c3:	83 ec 08             	sub    $0x8,%esp
  8025c6:	ff 75 0c             	pushl  0xc(%ebp)
  8025c9:	6a 25                	push   $0x25
  8025cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ce:	ff d0                	call   *%eax
  8025d0:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8025d3:	ff 4d 10             	decl   0x10(%ebp)
  8025d6:	eb 03                	jmp    8025db <vprintfmt+0x3c3>
  8025d8:	ff 4d 10             	decl   0x10(%ebp)
  8025db:	8b 45 10             	mov    0x10(%ebp),%eax
  8025de:	48                   	dec    %eax
  8025df:	8a 00                	mov    (%eax),%al
  8025e1:	3c 25                	cmp    $0x25,%al
  8025e3:	75 f3                	jne    8025d8 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8025e5:	90                   	nop
		}
	}
  8025e6:	e9 35 fc ff ff       	jmp    802220 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8025eb:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8025ec:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025ef:	5b                   	pop    %ebx
  8025f0:	5e                   	pop    %esi
  8025f1:	5d                   	pop    %ebp
  8025f2:	c3                   	ret    

008025f3 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8025f3:	55                   	push   %ebp
  8025f4:	89 e5                	mov    %esp,%ebp
  8025f6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8025f9:	8d 45 10             	lea    0x10(%ebp),%eax
  8025fc:	83 c0 04             	add    $0x4,%eax
  8025ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802602:	8b 45 10             	mov    0x10(%ebp),%eax
  802605:	ff 75 f4             	pushl  -0xc(%ebp)
  802608:	50                   	push   %eax
  802609:	ff 75 0c             	pushl  0xc(%ebp)
  80260c:	ff 75 08             	pushl  0x8(%ebp)
  80260f:	e8 04 fc ff ff       	call   802218 <vprintfmt>
  802614:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802617:	90                   	nop
  802618:	c9                   	leave  
  802619:	c3                   	ret    

0080261a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80261a:	55                   	push   %ebp
  80261b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80261d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802620:	8b 40 08             	mov    0x8(%eax),%eax
  802623:	8d 50 01             	lea    0x1(%eax),%edx
  802626:	8b 45 0c             	mov    0xc(%ebp),%eax
  802629:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80262c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80262f:	8b 10                	mov    (%eax),%edx
  802631:	8b 45 0c             	mov    0xc(%ebp),%eax
  802634:	8b 40 04             	mov    0x4(%eax),%eax
  802637:	39 c2                	cmp    %eax,%edx
  802639:	73 12                	jae    80264d <sprintputch+0x33>
		*b->buf++ = ch;
  80263b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263e:	8b 00                	mov    (%eax),%eax
  802640:	8d 48 01             	lea    0x1(%eax),%ecx
  802643:	8b 55 0c             	mov    0xc(%ebp),%edx
  802646:	89 0a                	mov    %ecx,(%edx)
  802648:	8b 55 08             	mov    0x8(%ebp),%edx
  80264b:	88 10                	mov    %dl,(%eax)
}
  80264d:	90                   	nop
  80264e:	5d                   	pop    %ebp
  80264f:	c3                   	ret    

00802650 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802650:	55                   	push   %ebp
  802651:	89 e5                	mov    %esp,%ebp
  802653:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802656:	8b 45 08             	mov    0x8(%ebp),%eax
  802659:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80265c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80265f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802662:	8b 45 08             	mov    0x8(%ebp),%eax
  802665:	01 d0                	add    %edx,%eax
  802667:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80266a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802671:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802675:	74 06                	je     80267d <vsnprintf+0x2d>
  802677:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80267b:	7f 07                	jg     802684 <vsnprintf+0x34>
		return -E_INVAL;
  80267d:	b8 03 00 00 00       	mov    $0x3,%eax
  802682:	eb 20                	jmp    8026a4 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802684:	ff 75 14             	pushl  0x14(%ebp)
  802687:	ff 75 10             	pushl  0x10(%ebp)
  80268a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80268d:	50                   	push   %eax
  80268e:	68 1a 26 80 00       	push   $0x80261a
  802693:	e8 80 fb ff ff       	call   802218 <vprintfmt>
  802698:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80269b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8026a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8026a4:	c9                   	leave  
  8026a5:	c3                   	ret    

008026a6 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8026a6:	55                   	push   %ebp
  8026a7:	89 e5                	mov    %esp,%ebp
  8026a9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8026ac:	8d 45 10             	lea    0x10(%ebp),%eax
  8026af:	83 c0 04             	add    $0x4,%eax
  8026b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8026b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8026b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8026bb:	50                   	push   %eax
  8026bc:	ff 75 0c             	pushl  0xc(%ebp)
  8026bf:	ff 75 08             	pushl  0x8(%ebp)
  8026c2:	e8 89 ff ff ff       	call   802650 <vsnprintf>
  8026c7:	83 c4 10             	add    $0x10,%esp
  8026ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8026cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026d0:	c9                   	leave  
  8026d1:	c3                   	ret    

008026d2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8026d2:	55                   	push   %ebp
  8026d3:	89 e5                	mov    %esp,%ebp
  8026d5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8026d8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026df:	eb 06                	jmp    8026e7 <strlen+0x15>
		n++;
  8026e1:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8026e4:	ff 45 08             	incl   0x8(%ebp)
  8026e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ea:	8a 00                	mov    (%eax),%al
  8026ec:	84 c0                	test   %al,%al
  8026ee:	75 f1                	jne    8026e1 <strlen+0xf>
		n++;
	return n;
  8026f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026f3:	c9                   	leave  
  8026f4:	c3                   	ret    

008026f5 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8026f5:	55                   	push   %ebp
  8026f6:	89 e5                	mov    %esp,%ebp
  8026f8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026fb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802702:	eb 09                	jmp    80270d <strnlen+0x18>
		n++;
  802704:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802707:	ff 45 08             	incl   0x8(%ebp)
  80270a:	ff 4d 0c             	decl   0xc(%ebp)
  80270d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802711:	74 09                	je     80271c <strnlen+0x27>
  802713:	8b 45 08             	mov    0x8(%ebp),%eax
  802716:	8a 00                	mov    (%eax),%al
  802718:	84 c0                	test   %al,%al
  80271a:	75 e8                	jne    802704 <strnlen+0xf>
		n++;
	return n;
  80271c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80271f:	c9                   	leave  
  802720:	c3                   	ret    

00802721 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802721:	55                   	push   %ebp
  802722:	89 e5                	mov    %esp,%ebp
  802724:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802727:	8b 45 08             	mov    0x8(%ebp),%eax
  80272a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80272d:	90                   	nop
  80272e:	8b 45 08             	mov    0x8(%ebp),%eax
  802731:	8d 50 01             	lea    0x1(%eax),%edx
  802734:	89 55 08             	mov    %edx,0x8(%ebp)
  802737:	8b 55 0c             	mov    0xc(%ebp),%edx
  80273a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80273d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802740:	8a 12                	mov    (%edx),%dl
  802742:	88 10                	mov    %dl,(%eax)
  802744:	8a 00                	mov    (%eax),%al
  802746:	84 c0                	test   %al,%al
  802748:	75 e4                	jne    80272e <strcpy+0xd>
		/* do nothing */;
	return ret;
  80274a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80274d:	c9                   	leave  
  80274e:	c3                   	ret    

0080274f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80274f:	55                   	push   %ebp
  802750:	89 e5                	mov    %esp,%ebp
  802752:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802755:	8b 45 08             	mov    0x8(%ebp),%eax
  802758:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80275b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802762:	eb 1f                	jmp    802783 <strncpy+0x34>
		*dst++ = *src;
  802764:	8b 45 08             	mov    0x8(%ebp),%eax
  802767:	8d 50 01             	lea    0x1(%eax),%edx
  80276a:	89 55 08             	mov    %edx,0x8(%ebp)
  80276d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802770:	8a 12                	mov    (%edx),%dl
  802772:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802774:	8b 45 0c             	mov    0xc(%ebp),%eax
  802777:	8a 00                	mov    (%eax),%al
  802779:	84 c0                	test   %al,%al
  80277b:	74 03                	je     802780 <strncpy+0x31>
			src++;
  80277d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802780:	ff 45 fc             	incl   -0x4(%ebp)
  802783:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802786:	3b 45 10             	cmp    0x10(%ebp),%eax
  802789:	72 d9                	jb     802764 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80278b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80278e:	c9                   	leave  
  80278f:	c3                   	ret    

00802790 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802790:	55                   	push   %ebp
  802791:	89 e5                	mov    %esp,%ebp
  802793:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802796:	8b 45 08             	mov    0x8(%ebp),%eax
  802799:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80279c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027a0:	74 30                	je     8027d2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8027a2:	eb 16                	jmp    8027ba <strlcpy+0x2a>
			*dst++ = *src++;
  8027a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a7:	8d 50 01             	lea    0x1(%eax),%edx
  8027aa:	89 55 08             	mov    %edx,0x8(%ebp)
  8027ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027b3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8027b6:	8a 12                	mov    (%edx),%dl
  8027b8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8027ba:	ff 4d 10             	decl   0x10(%ebp)
  8027bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027c1:	74 09                	je     8027cc <strlcpy+0x3c>
  8027c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027c6:	8a 00                	mov    (%eax),%al
  8027c8:	84 c0                	test   %al,%al
  8027ca:	75 d8                	jne    8027a4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8027cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027cf:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8027d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8027d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d8:	29 c2                	sub    %eax,%edx
  8027da:	89 d0                	mov    %edx,%eax
}
  8027dc:	c9                   	leave  
  8027dd:	c3                   	ret    

008027de <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8027de:	55                   	push   %ebp
  8027df:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8027e1:	eb 06                	jmp    8027e9 <strcmp+0xb>
		p++, q++;
  8027e3:	ff 45 08             	incl   0x8(%ebp)
  8027e6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8027e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ec:	8a 00                	mov    (%eax),%al
  8027ee:	84 c0                	test   %al,%al
  8027f0:	74 0e                	je     802800 <strcmp+0x22>
  8027f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f5:	8a 10                	mov    (%eax),%dl
  8027f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027fa:	8a 00                	mov    (%eax),%al
  8027fc:	38 c2                	cmp    %al,%dl
  8027fe:	74 e3                	je     8027e3 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802800:	8b 45 08             	mov    0x8(%ebp),%eax
  802803:	8a 00                	mov    (%eax),%al
  802805:	0f b6 d0             	movzbl %al,%edx
  802808:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280b:	8a 00                	mov    (%eax),%al
  80280d:	0f b6 c0             	movzbl %al,%eax
  802810:	29 c2                	sub    %eax,%edx
  802812:	89 d0                	mov    %edx,%eax
}
  802814:	5d                   	pop    %ebp
  802815:	c3                   	ret    

00802816 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802816:	55                   	push   %ebp
  802817:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802819:	eb 09                	jmp    802824 <strncmp+0xe>
		n--, p++, q++;
  80281b:	ff 4d 10             	decl   0x10(%ebp)
  80281e:	ff 45 08             	incl   0x8(%ebp)
  802821:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802824:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802828:	74 17                	je     802841 <strncmp+0x2b>
  80282a:	8b 45 08             	mov    0x8(%ebp),%eax
  80282d:	8a 00                	mov    (%eax),%al
  80282f:	84 c0                	test   %al,%al
  802831:	74 0e                	je     802841 <strncmp+0x2b>
  802833:	8b 45 08             	mov    0x8(%ebp),%eax
  802836:	8a 10                	mov    (%eax),%dl
  802838:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283b:	8a 00                	mov    (%eax),%al
  80283d:	38 c2                	cmp    %al,%dl
  80283f:	74 da                	je     80281b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802841:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802845:	75 07                	jne    80284e <strncmp+0x38>
		return 0;
  802847:	b8 00 00 00 00       	mov    $0x0,%eax
  80284c:	eb 14                	jmp    802862 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	8a 00                	mov    (%eax),%al
  802853:	0f b6 d0             	movzbl %al,%edx
  802856:	8b 45 0c             	mov    0xc(%ebp),%eax
  802859:	8a 00                	mov    (%eax),%al
  80285b:	0f b6 c0             	movzbl %al,%eax
  80285e:	29 c2                	sub    %eax,%edx
  802860:	89 d0                	mov    %edx,%eax
}
  802862:	5d                   	pop    %ebp
  802863:	c3                   	ret    

00802864 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802864:	55                   	push   %ebp
  802865:	89 e5                	mov    %esp,%ebp
  802867:	83 ec 04             	sub    $0x4,%esp
  80286a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802870:	eb 12                	jmp    802884 <strchr+0x20>
		if (*s == c)
  802872:	8b 45 08             	mov    0x8(%ebp),%eax
  802875:	8a 00                	mov    (%eax),%al
  802877:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80287a:	75 05                	jne    802881 <strchr+0x1d>
			return (char *) s;
  80287c:	8b 45 08             	mov    0x8(%ebp),%eax
  80287f:	eb 11                	jmp    802892 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802881:	ff 45 08             	incl   0x8(%ebp)
  802884:	8b 45 08             	mov    0x8(%ebp),%eax
  802887:	8a 00                	mov    (%eax),%al
  802889:	84 c0                	test   %al,%al
  80288b:	75 e5                	jne    802872 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80288d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
  802897:	83 ec 04             	sub    $0x4,%esp
  80289a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8028a0:	eb 0d                	jmp    8028af <strfind+0x1b>
		if (*s == c)
  8028a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a5:	8a 00                	mov    (%eax),%al
  8028a7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8028aa:	74 0e                	je     8028ba <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8028ac:	ff 45 08             	incl   0x8(%ebp)
  8028af:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b2:	8a 00                	mov    (%eax),%al
  8028b4:	84 c0                	test   %al,%al
  8028b6:	75 ea                	jne    8028a2 <strfind+0xe>
  8028b8:	eb 01                	jmp    8028bb <strfind+0x27>
		if (*s == c)
			break;
  8028ba:	90                   	nop
	return (char *) s;
  8028bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
  8028c3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8028c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8028cc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028d0:	76 63                	jbe    802935 <memset+0x75>
		uint64 data_block = c;
  8028d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d5:	99                   	cltd   
  8028d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028d9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8028dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028e2:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8028e6:	c1 e0 08             	shl    $0x8,%eax
  8028e9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028ec:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8028ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028f5:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8028f9:	c1 e0 10             	shl    $0x10,%eax
  8028fc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028ff:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802902:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802905:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802908:	89 c2                	mov    %eax,%edx
  80290a:	b8 00 00 00 00       	mov    $0x0,%eax
  80290f:	09 45 f0             	or     %eax,-0x10(%ebp)
  802912:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802915:	eb 18                	jmp    80292f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802917:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80291a:	8d 41 08             	lea    0x8(%ecx),%eax
  80291d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802920:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802923:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802926:	89 01                	mov    %eax,(%ecx)
  802928:	89 51 04             	mov    %edx,0x4(%ecx)
  80292b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80292f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802933:	77 e2                	ja     802917 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802935:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802939:	74 23                	je     80295e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80293b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80293e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802941:	eb 0e                	jmp    802951 <memset+0x91>
			*p8++ = (uint8)c;
  802943:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802946:	8d 50 01             	lea    0x1(%eax),%edx
  802949:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80294c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80294f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802951:	8b 45 10             	mov    0x10(%ebp),%eax
  802954:	8d 50 ff             	lea    -0x1(%eax),%edx
  802957:	89 55 10             	mov    %edx,0x10(%ebp)
  80295a:	85 c0                	test   %eax,%eax
  80295c:	75 e5                	jne    802943 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80295e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802961:	c9                   	leave  
  802962:	c3                   	ret    

00802963 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802963:	55                   	push   %ebp
  802964:	89 e5                	mov    %esp,%ebp
  802966:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802969:	8b 45 0c             	mov    0xc(%ebp),%eax
  80296c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80296f:	8b 45 08             	mov    0x8(%ebp),%eax
  802972:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802975:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802979:	76 24                	jbe    80299f <memcpy+0x3c>
		while(n >= 8){
  80297b:	eb 1c                	jmp    802999 <memcpy+0x36>
			*d64 = *s64;
  80297d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802980:	8b 50 04             	mov    0x4(%eax),%edx
  802983:	8b 00                	mov    (%eax),%eax
  802985:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802988:	89 01                	mov    %eax,(%ecx)
  80298a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80298d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802991:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802995:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802999:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80299d:	77 de                	ja     80297d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80299f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029a3:	74 31                	je     8029d6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8029a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8029ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8029b1:	eb 16                	jmp    8029c9 <memcpy+0x66>
			*d8++ = *s8++;
  8029b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b6:	8d 50 01             	lea    0x1(%eax),%edx
  8029b9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8029bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029c2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8029c5:	8a 12                	mov    (%edx),%dl
  8029c7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8029c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8029cc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029cf:	89 55 10             	mov    %edx,0x10(%ebp)
  8029d2:	85 c0                	test   %eax,%eax
  8029d4:	75 dd                	jne    8029b3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8029d6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
  8029de:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8029e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8029e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8029ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029f0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029f3:	73 50                	jae    802a45 <memmove+0x6a>
  8029f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8029fb:	01 d0                	add    %edx,%eax
  8029fd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a00:	76 43                	jbe    802a45 <memmove+0x6a>
		s += n;
  802a02:	8b 45 10             	mov    0x10(%ebp),%eax
  802a05:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802a08:	8b 45 10             	mov    0x10(%ebp),%eax
  802a0b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a0e:	eb 10                	jmp    802a20 <memmove+0x45>
			*--d = *--s;
  802a10:	ff 4d f8             	decl   -0x8(%ebp)
  802a13:	ff 4d fc             	decl   -0x4(%ebp)
  802a16:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a19:	8a 10                	mov    (%eax),%dl
  802a1b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802a20:	8b 45 10             	mov    0x10(%ebp),%eax
  802a23:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a26:	89 55 10             	mov    %edx,0x10(%ebp)
  802a29:	85 c0                	test   %eax,%eax
  802a2b:	75 e3                	jne    802a10 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802a2d:	eb 23                	jmp    802a52 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802a2f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a32:	8d 50 01             	lea    0x1(%eax),%edx
  802a35:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a38:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a3b:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a3e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802a41:	8a 12                	mov    (%edx),%dl
  802a43:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802a45:	8b 45 10             	mov    0x10(%ebp),%eax
  802a48:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a4b:	89 55 10             	mov    %edx,0x10(%ebp)
  802a4e:	85 c0                	test   %eax,%eax
  802a50:	75 dd                	jne    802a2f <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a52:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a55:	c9                   	leave  
  802a56:	c3                   	ret    

00802a57 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a57:	55                   	push   %ebp
  802a58:	89 e5                	mov    %esp,%ebp
  802a5a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a60:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a63:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a66:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a69:	eb 2a                	jmp    802a95 <memcmp+0x3e>
		if (*s1 != *s2)
  802a6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a6e:	8a 10                	mov    (%eax),%dl
  802a70:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a73:	8a 00                	mov    (%eax),%al
  802a75:	38 c2                	cmp    %al,%dl
  802a77:	74 16                	je     802a8f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a7c:	8a 00                	mov    (%eax),%al
  802a7e:	0f b6 d0             	movzbl %al,%edx
  802a81:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a84:	8a 00                	mov    (%eax),%al
  802a86:	0f b6 c0             	movzbl %al,%eax
  802a89:	29 c2                	sub    %eax,%edx
  802a8b:	89 d0                	mov    %edx,%eax
  802a8d:	eb 18                	jmp    802aa7 <memcmp+0x50>
		s1++, s2++;
  802a8f:	ff 45 fc             	incl   -0x4(%ebp)
  802a92:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802a95:	8b 45 10             	mov    0x10(%ebp),%eax
  802a98:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a9b:	89 55 10             	mov    %edx,0x10(%ebp)
  802a9e:	85 c0                	test   %eax,%eax
  802aa0:	75 c9                	jne    802a6b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802aa2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802aa7:	c9                   	leave  
  802aa8:	c3                   	ret    

00802aa9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802aa9:	55                   	push   %ebp
  802aaa:	89 e5                	mov    %esp,%ebp
  802aac:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802aaf:	8b 55 08             	mov    0x8(%ebp),%edx
  802ab2:	8b 45 10             	mov    0x10(%ebp),%eax
  802ab5:	01 d0                	add    %edx,%eax
  802ab7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802aba:	eb 15                	jmp    802ad1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802abc:	8b 45 08             	mov    0x8(%ebp),%eax
  802abf:	8a 00                	mov    (%eax),%al
  802ac1:	0f b6 d0             	movzbl %al,%edx
  802ac4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac7:	0f b6 c0             	movzbl %al,%eax
  802aca:	39 c2                	cmp    %eax,%edx
  802acc:	74 0d                	je     802adb <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802ace:	ff 45 08             	incl   0x8(%ebp)
  802ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802ad7:	72 e3                	jb     802abc <memfind+0x13>
  802ad9:	eb 01                	jmp    802adc <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802adb:	90                   	nop
	return (void *) s;
  802adc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802adf:	c9                   	leave  
  802ae0:	c3                   	ret    

00802ae1 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802ae1:	55                   	push   %ebp
  802ae2:	89 e5                	mov    %esp,%ebp
  802ae4:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802ae7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802aee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802af5:	eb 03                	jmp    802afa <strtol+0x19>
		s++;
  802af7:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802afa:	8b 45 08             	mov    0x8(%ebp),%eax
  802afd:	8a 00                	mov    (%eax),%al
  802aff:	3c 20                	cmp    $0x20,%al
  802b01:	74 f4                	je     802af7 <strtol+0x16>
  802b03:	8b 45 08             	mov    0x8(%ebp),%eax
  802b06:	8a 00                	mov    (%eax),%al
  802b08:	3c 09                	cmp    $0x9,%al
  802b0a:	74 eb                	je     802af7 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0f:	8a 00                	mov    (%eax),%al
  802b11:	3c 2b                	cmp    $0x2b,%al
  802b13:	75 05                	jne    802b1a <strtol+0x39>
		s++;
  802b15:	ff 45 08             	incl   0x8(%ebp)
  802b18:	eb 13                	jmp    802b2d <strtol+0x4c>
	else if (*s == '-')
  802b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1d:	8a 00                	mov    (%eax),%al
  802b1f:	3c 2d                	cmp    $0x2d,%al
  802b21:	75 0a                	jne    802b2d <strtol+0x4c>
		s++, neg = 1;
  802b23:	ff 45 08             	incl   0x8(%ebp)
  802b26:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802b2d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b31:	74 06                	je     802b39 <strtol+0x58>
  802b33:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802b37:	75 20                	jne    802b59 <strtol+0x78>
  802b39:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3c:	8a 00                	mov    (%eax),%al
  802b3e:	3c 30                	cmp    $0x30,%al
  802b40:	75 17                	jne    802b59 <strtol+0x78>
  802b42:	8b 45 08             	mov    0x8(%ebp),%eax
  802b45:	40                   	inc    %eax
  802b46:	8a 00                	mov    (%eax),%al
  802b48:	3c 78                	cmp    $0x78,%al
  802b4a:	75 0d                	jne    802b59 <strtol+0x78>
		s += 2, base = 16;
  802b4c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b50:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b57:	eb 28                	jmp    802b81 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b5d:	75 15                	jne    802b74 <strtol+0x93>
  802b5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b62:	8a 00                	mov    (%eax),%al
  802b64:	3c 30                	cmp    $0x30,%al
  802b66:	75 0c                	jne    802b74 <strtol+0x93>
		s++, base = 8;
  802b68:	ff 45 08             	incl   0x8(%ebp)
  802b6b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b72:	eb 0d                	jmp    802b81 <strtol+0xa0>
	else if (base == 0)
  802b74:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b78:	75 07                	jne    802b81 <strtol+0xa0>
		base = 10;
  802b7a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b81:	8b 45 08             	mov    0x8(%ebp),%eax
  802b84:	8a 00                	mov    (%eax),%al
  802b86:	3c 2f                	cmp    $0x2f,%al
  802b88:	7e 19                	jle    802ba3 <strtol+0xc2>
  802b8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8d:	8a 00                	mov    (%eax),%al
  802b8f:	3c 39                	cmp    $0x39,%al
  802b91:	7f 10                	jg     802ba3 <strtol+0xc2>
			dig = *s - '0';
  802b93:	8b 45 08             	mov    0x8(%ebp),%eax
  802b96:	8a 00                	mov    (%eax),%al
  802b98:	0f be c0             	movsbl %al,%eax
  802b9b:	83 e8 30             	sub    $0x30,%eax
  802b9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ba1:	eb 42                	jmp    802be5 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba6:	8a 00                	mov    (%eax),%al
  802ba8:	3c 60                	cmp    $0x60,%al
  802baa:	7e 19                	jle    802bc5 <strtol+0xe4>
  802bac:	8b 45 08             	mov    0x8(%ebp),%eax
  802baf:	8a 00                	mov    (%eax),%al
  802bb1:	3c 7a                	cmp    $0x7a,%al
  802bb3:	7f 10                	jg     802bc5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb8:	8a 00                	mov    (%eax),%al
  802bba:	0f be c0             	movsbl %al,%eax
  802bbd:	83 e8 57             	sub    $0x57,%eax
  802bc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802bc3:	eb 20                	jmp    802be5 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802bc5:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc8:	8a 00                	mov    (%eax),%al
  802bca:	3c 40                	cmp    $0x40,%al
  802bcc:	7e 39                	jle    802c07 <strtol+0x126>
  802bce:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd1:	8a 00                	mov    (%eax),%al
  802bd3:	3c 5a                	cmp    $0x5a,%al
  802bd5:	7f 30                	jg     802c07 <strtol+0x126>
			dig = *s - 'A' + 10;
  802bd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802bda:	8a 00                	mov    (%eax),%al
  802bdc:	0f be c0             	movsbl %al,%eax
  802bdf:	83 e8 37             	sub    $0x37,%eax
  802be2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802be5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be8:	3b 45 10             	cmp    0x10(%ebp),%eax
  802beb:	7d 19                	jge    802c06 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802bed:	ff 45 08             	incl   0x8(%ebp)
  802bf0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bf3:	0f af 45 10          	imul   0x10(%ebp),%eax
  802bf7:	89 c2                	mov    %eax,%edx
  802bf9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfc:	01 d0                	add    %edx,%eax
  802bfe:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802c01:	e9 7b ff ff ff       	jmp    802b81 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802c06:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802c07:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c0b:	74 08                	je     802c15 <strtol+0x134>
		*endptr = (char *) s;
  802c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c10:	8b 55 08             	mov    0x8(%ebp),%edx
  802c13:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802c15:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c19:	74 07                	je     802c22 <strtol+0x141>
  802c1b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c1e:	f7 d8                	neg    %eax
  802c20:	eb 03                	jmp    802c25 <strtol+0x144>
  802c22:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c25:	c9                   	leave  
  802c26:	c3                   	ret    

00802c27 <ltostr>:

void
ltostr(long value, char *str)
{
  802c27:	55                   	push   %ebp
  802c28:	89 e5                	mov    %esp,%ebp
  802c2a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802c2d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802c34:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802c3b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c3f:	79 13                	jns    802c54 <ltostr+0x2d>
	{
		neg = 1;
  802c41:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c48:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c4b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c4e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c51:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c54:	8b 45 08             	mov    0x8(%ebp),%eax
  802c57:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c5c:	99                   	cltd   
  802c5d:	f7 f9                	idiv   %ecx
  802c5f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c62:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c65:	8d 50 01             	lea    0x1(%eax),%edx
  802c68:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c6b:	89 c2                	mov    %eax,%edx
  802c6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c70:	01 d0                	add    %edx,%eax
  802c72:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c75:	83 c2 30             	add    $0x30,%edx
  802c78:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c7a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c7d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c82:	f7 e9                	imul   %ecx
  802c84:	c1 fa 02             	sar    $0x2,%edx
  802c87:	89 c8                	mov    %ecx,%eax
  802c89:	c1 f8 1f             	sar    $0x1f,%eax
  802c8c:	29 c2                	sub    %eax,%edx
  802c8e:	89 d0                	mov    %edx,%eax
  802c90:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802c93:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c97:	75 bb                	jne    802c54 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802c99:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802ca0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ca3:	48                   	dec    %eax
  802ca4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802ca7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802cab:	74 3d                	je     802cea <ltostr+0xc3>
		start = 1 ;
  802cad:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802cb4:	eb 34                	jmp    802cea <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802cb6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cbc:	01 d0                	add    %edx,%eax
  802cbe:	8a 00                	mov    (%eax),%al
  802cc0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802cc3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cc9:	01 c2                	add    %eax,%edx
  802ccb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802cce:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cd1:	01 c8                	add    %ecx,%eax
  802cd3:	8a 00                	mov    (%eax),%al
  802cd5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802cd7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cda:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cdd:	01 c2                	add    %eax,%edx
  802cdf:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ce2:	88 02                	mov    %al,(%edx)
		start++ ;
  802ce4:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ce7:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802cea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ced:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cf0:	7c c4                	jl     802cb6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802cf2:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802cf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf8:	01 d0                	add    %edx,%eax
  802cfa:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802cfd:	90                   	nop
  802cfe:	c9                   	leave  
  802cff:	c3                   	ret    

00802d00 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802d00:	55                   	push   %ebp
  802d01:	89 e5                	mov    %esp,%ebp
  802d03:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802d06:	ff 75 08             	pushl  0x8(%ebp)
  802d09:	e8 c4 f9 ff ff       	call   8026d2 <strlen>
  802d0e:	83 c4 04             	add    $0x4,%esp
  802d11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802d14:	ff 75 0c             	pushl  0xc(%ebp)
  802d17:	e8 b6 f9 ff ff       	call   8026d2 <strlen>
  802d1c:	83 c4 04             	add    $0x4,%esp
  802d1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802d22:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802d29:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d30:	eb 17                	jmp    802d49 <strcconcat+0x49>
		final[s] = str1[s] ;
  802d32:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d35:	8b 45 10             	mov    0x10(%ebp),%eax
  802d38:	01 c2                	add    %eax,%edx
  802d3a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d40:	01 c8                	add    %ecx,%eax
  802d42:	8a 00                	mov    (%eax),%al
  802d44:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802d46:	ff 45 fc             	incl   -0x4(%ebp)
  802d49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d4c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d4f:	7c e1                	jl     802d32 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d51:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d58:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d5f:	eb 1f                	jmp    802d80 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d64:	8d 50 01             	lea    0x1(%eax),%edx
  802d67:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d6a:	89 c2                	mov    %eax,%edx
  802d6c:	8b 45 10             	mov    0x10(%ebp),%eax
  802d6f:	01 c2                	add    %eax,%edx
  802d71:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d74:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d77:	01 c8                	add    %ecx,%eax
  802d79:	8a 00                	mov    (%eax),%al
  802d7b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d7d:	ff 45 f8             	incl   -0x8(%ebp)
  802d80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d83:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d86:	7c d9                	jl     802d61 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802d88:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d8b:	8b 45 10             	mov    0x10(%ebp),%eax
  802d8e:	01 d0                	add    %edx,%eax
  802d90:	c6 00 00             	movb   $0x0,(%eax)
}
  802d93:	90                   	nop
  802d94:	c9                   	leave  
  802d95:	c3                   	ret    

00802d96 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802d96:	55                   	push   %ebp
  802d97:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802d99:	8b 45 14             	mov    0x14(%ebp),%eax
  802d9c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802da2:	8b 45 14             	mov    0x14(%ebp),%eax
  802da5:	8b 00                	mov    (%eax),%eax
  802da7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dae:	8b 45 10             	mov    0x10(%ebp),%eax
  802db1:	01 d0                	add    %edx,%eax
  802db3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802db9:	eb 0c                	jmp    802dc7 <strsplit+0x31>
			*string++ = 0;
  802dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbe:	8d 50 01             	lea    0x1(%eax),%edx
  802dc1:	89 55 08             	mov    %edx,0x8(%ebp)
  802dc4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dca:	8a 00                	mov    (%eax),%al
  802dcc:	84 c0                	test   %al,%al
  802dce:	74 18                	je     802de8 <strsplit+0x52>
  802dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd3:	8a 00                	mov    (%eax),%al
  802dd5:	0f be c0             	movsbl %al,%eax
  802dd8:	50                   	push   %eax
  802dd9:	ff 75 0c             	pushl  0xc(%ebp)
  802ddc:	e8 83 fa ff ff       	call   802864 <strchr>
  802de1:	83 c4 08             	add    $0x8,%esp
  802de4:	85 c0                	test   %eax,%eax
  802de6:	75 d3                	jne    802dbb <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802de8:	8b 45 08             	mov    0x8(%ebp),%eax
  802deb:	8a 00                	mov    (%eax),%al
  802ded:	84 c0                	test   %al,%al
  802def:	74 5a                	je     802e4b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802df1:	8b 45 14             	mov    0x14(%ebp),%eax
  802df4:	8b 00                	mov    (%eax),%eax
  802df6:	83 f8 0f             	cmp    $0xf,%eax
  802df9:	75 07                	jne    802e02 <strsplit+0x6c>
		{
			return 0;
  802dfb:	b8 00 00 00 00       	mov    $0x0,%eax
  802e00:	eb 66                	jmp    802e68 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802e02:	8b 45 14             	mov    0x14(%ebp),%eax
  802e05:	8b 00                	mov    (%eax),%eax
  802e07:	8d 48 01             	lea    0x1(%eax),%ecx
  802e0a:	8b 55 14             	mov    0x14(%ebp),%edx
  802e0d:	89 0a                	mov    %ecx,(%edx)
  802e0f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e16:	8b 45 10             	mov    0x10(%ebp),%eax
  802e19:	01 c2                	add    %eax,%edx
  802e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e20:	eb 03                	jmp    802e25 <strsplit+0x8f>
			string++;
  802e22:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e25:	8b 45 08             	mov    0x8(%ebp),%eax
  802e28:	8a 00                	mov    (%eax),%al
  802e2a:	84 c0                	test   %al,%al
  802e2c:	74 8b                	je     802db9 <strsplit+0x23>
  802e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e31:	8a 00                	mov    (%eax),%al
  802e33:	0f be c0             	movsbl %al,%eax
  802e36:	50                   	push   %eax
  802e37:	ff 75 0c             	pushl  0xc(%ebp)
  802e3a:	e8 25 fa ff ff       	call   802864 <strchr>
  802e3f:	83 c4 08             	add    $0x8,%esp
  802e42:	85 c0                	test   %eax,%eax
  802e44:	74 dc                	je     802e22 <strsplit+0x8c>
			string++;
	}
  802e46:	e9 6e ff ff ff       	jmp    802db9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e4b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e4c:	8b 45 14             	mov    0x14(%ebp),%eax
  802e4f:	8b 00                	mov    (%eax),%eax
  802e51:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e58:	8b 45 10             	mov    0x10(%ebp),%eax
  802e5b:	01 d0                	add    %edx,%eax
  802e5d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e63:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e68:	c9                   	leave  
  802e69:	c3                   	ret    

00802e6a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e6a:	55                   	push   %ebp
  802e6b:	89 e5                	mov    %esp,%ebp
  802e6d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e70:	8b 45 08             	mov    0x8(%ebp),%eax
  802e73:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e76:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e7d:	eb 4a                	jmp    802ec9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e7f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e82:	8b 45 08             	mov    0x8(%ebp),%eax
  802e85:	01 c2                	add    %eax,%edx
  802e87:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e8d:	01 c8                	add    %ecx,%eax
  802e8f:	8a 00                	mov    (%eax),%al
  802e91:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802e93:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e96:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e99:	01 d0                	add    %edx,%eax
  802e9b:	8a 00                	mov    (%eax),%al
  802e9d:	3c 40                	cmp    $0x40,%al
  802e9f:	7e 25                	jle    802ec6 <str2lower+0x5c>
  802ea1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ea4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ea7:	01 d0                	add    %edx,%eax
  802ea9:	8a 00                	mov    (%eax),%al
  802eab:	3c 5a                	cmp    $0x5a,%al
  802ead:	7f 17                	jg     802ec6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802eaf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb5:	01 d0                	add    %edx,%eax
  802eb7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802eba:	8b 55 08             	mov    0x8(%ebp),%edx
  802ebd:	01 ca                	add    %ecx,%edx
  802ebf:	8a 12                	mov    (%edx),%dl
  802ec1:	83 c2 20             	add    $0x20,%edx
  802ec4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802ec6:	ff 45 fc             	incl   -0x4(%ebp)
  802ec9:	ff 75 0c             	pushl  0xc(%ebp)
  802ecc:	e8 01 f8 ff ff       	call   8026d2 <strlen>
  802ed1:	83 c4 04             	add    $0x4,%esp
  802ed4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802ed7:	7f a6                	jg     802e7f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802ed9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802edc:	c9                   	leave  
  802edd:	c3                   	ret    

00802ede <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802ede:	55                   	push   %ebp
  802edf:	89 e5                	mov    %esp,%ebp
  802ee1:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802ee4:	a1 10 60 80 00       	mov    0x806010,%eax
  802ee9:	85 c0                	test   %eax,%eax
  802eeb:	74 2d                	je     802f1a <uheap_init+0x3c>
	{
		buddy_init();
  802eed:	e8 38 0d 00 00       	call   803c2a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ef2:	e8 e2 0b 00 00       	call   803ad9 <sys_get_uheap_strategy>
  802ef7:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802efc:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802f03:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802f06:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802f0d:	00 00 80 
		__firstTimeFlag = 0;
  802f10:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802f17:	00 00 00 
	}
}
  802f1a:	90                   	nop
  802f1b:	c9                   	leave  
  802f1c:	c3                   	ret    

00802f1d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802f1d:	55                   	push   %ebp
  802f1e:	89 e5                	mov    %esp,%ebp
  802f20:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802f23:	8b 45 08             	mov    0x8(%ebp),%eax
  802f26:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802f29:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f2c:	05 00 00 00 80       	add    $0x80000000,%eax
  802f31:	c1 e8 0c             	shr    $0xc,%eax
  802f34:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802f37:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802f3a:	c9                   	leave  
  802f3b:	c3                   	ret    

00802f3c <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802f3c:	55                   	push   %ebp
  802f3d:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f42:	05 00 00 08 00       	add    $0x80000,%eax
  802f47:	c1 e0 0c             	shl    $0xc,%eax
}
  802f4a:	5d                   	pop    %ebp
  802f4b:	c3                   	ret    

00802f4c <uremgap>:

void uremgap(uint32 curgap)
{
  802f4c:	55                   	push   %ebp
  802f4d:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f52:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f59:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f5e:	74 1d                	je     802f7d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802f60:	8b 45 08             	mov    0x8(%ebp),%eax
  802f63:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f6a:	8b 55 08             	mov    0x8(%ebp),%edx
  802f6d:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802f74:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802f7b:	eb 0f                	jmp    802f8c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802f80:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f87:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f8f:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f96:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f9b:	74 1d                	je     802fba <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa0:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802fa7:	8b 55 08             	mov    0x8(%ebp),%edx
  802faa:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802fb1:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802fb8:	eb 0f                	jmp    802fc9 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802fba:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbd:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802fc4:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fcc:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802fd3:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802fd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802fda:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802fe1:	00 00 00 a0 
}
  802fe5:	90                   	nop
  802fe6:	5d                   	pop    %ebp
  802fe7:	c3                   	ret    

00802fe8 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802fe8:	55                   	push   %ebp
  802fe9:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802feb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fee:	8b 55 08             	mov    0x8(%ebp),%edx
  802ff1:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802ff8:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802fff:	75 1a                	jne    80301b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  803001:	8b 15 08 60 80 00    	mov    0x806008,%edx
  803007:	8b 45 0c             	mov    0xc(%ebp),%eax
  80300a:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  803011:	8b 45 0c             	mov    0xc(%ebp),%eax
  803014:	a3 08 60 80 00       	mov    %eax,0x806008
  803019:	eb 21                	jmp    80303c <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80301b:	8b 45 08             	mov    0x8(%ebp),%eax
  80301e:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  803025:	8b 45 0c             	mov    0xc(%ebp),%eax
  803028:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  80302f:	8b 45 08             	mov    0x8(%ebp),%eax
  803032:	8b 55 0c             	mov    0xc(%ebp),%edx
  803035:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80303c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80303f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803046:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80304b:	74 16                	je     803063 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80304d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803050:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803057:	8b 55 0c             	mov    0xc(%ebp),%edx
  80305a:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803061:	eb 08                	jmp    80306b <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803063:	8b 45 0c             	mov    0xc(%ebp),%eax
  803066:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  80306b:	90                   	nop
  80306c:	5d                   	pop    %ebp
  80306d:	c3                   	ret    

0080306e <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80306e:	55                   	push   %ebp
  80306f:	89 e5                	mov    %esp,%ebp
  803071:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803074:	83 ec 0c             	sub    $0xc,%esp
  803077:	68 00 10 00 00       	push   $0x1000
  80307c:	e8 6a 00 00 00       	call   8030eb <malloc>
  803081:	83 c4 10             	add    $0x10,%esp
  803084:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803087:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80308b:	75 07                	jne    803094 <create_buddy_space+0x26>
  80308d:	b8 00 00 00 00       	mov    $0x0,%eax
  803092:	eb 22                	jmp    8030b6 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803094:	83 ec 0c             	sub    $0xc,%esp
  803097:	ff 75 f4             	pushl  -0xc(%ebp)
  80309a:	e8 7e fe ff ff       	call   802f1d <ugetindex>
  80309f:	83 c4 10             	add    $0x10,%esp
  8030a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8030a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a8:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  8030af:	01 00 00 00 
	return va;
  8030b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8030b6:	c9                   	leave  
  8030b7:	c3                   	ret    

008030b8 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8030b8:	55                   	push   %ebp
  8030b9:	89 e5                	mov    %esp,%ebp
  8030bb:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8030be:	ff 75 08             	pushl  0x8(%ebp)
  8030c1:	e8 57 fe ff ff       	call   802f1d <ugetindex>
  8030c6:	83 c4 04             	add    $0x4,%esp
  8030c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8030cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030cf:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  8030d6:	00 00 00 00 
	free(va);
  8030da:	83 ec 0c             	sub    $0xc,%esp
  8030dd:	ff 75 08             	pushl  0x8(%ebp)
  8030e0:	e8 4c 02 00 00       	call   803331 <free>
  8030e5:	83 c4 10             	add    $0x10,%esp
}
  8030e8:	90                   	nop
  8030e9:	c9                   	leave  
  8030ea:	c3                   	ret    

008030eb <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8030eb:	55                   	push   %ebp
  8030ec:	89 e5                	mov    %esp,%ebp
  8030ee:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8030f1:	e8 e8 fd ff ff       	call   802ede <uheap_init>
	if (size == 0) return NULL ;
  8030f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030fa:	75 0a                	jne    803106 <malloc+0x1b>
  8030fc:	b8 00 00 00 00       	mov    $0x0,%eax
  803101:	e9 29 02 00 00       	jmp    80332f <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803106:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80310d:	77 13                	ja     803122 <malloc+0x37>
  80310f:	83 ec 0c             	sub    $0xc,%esp
  803112:	ff 75 08             	pushl  0x8(%ebp)
  803115:	e8 ca 0b 00 00       	call   803ce4 <alloc_block>
  80311a:	83 c4 10             	add    $0x10,%esp
  80311d:	e9 0d 02 00 00       	jmp    80332f <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803122:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803129:	76 0a                	jbe    803135 <malloc+0x4a>
  80312b:	b8 00 00 00 00       	mov    $0x0,%eax
  803130:	e9 fa 01 00 00       	jmp    80332f <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803135:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80313c:	8b 55 08             	mov    0x8(%ebp),%edx
  80313f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803142:	01 d0                	add    %edx,%eax
  803144:	48                   	dec    %eax
  803145:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803148:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80314b:	ba 00 00 00 00       	mov    $0x0,%edx
  803150:	f7 75 ec             	divl   -0x14(%ebp)
  803153:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803156:	29 d0                	sub    %edx,%eax
  803158:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80315b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803162:	a1 08 60 80 00       	mov    0x806008,%eax
  803167:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80316a:	eb 4b                	jmp    8031b7 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80316c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803176:	3b 45 08             	cmp    0x8(%ebp),%eax
  803179:	75 08                	jne    803183 <malloc+0x98>
			mx = cur;
  80317b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803181:	eb 3d                	jmp    8031c0 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803183:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80318a:	74 18                	je     8031a4 <malloc+0xb9>
  80318c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80318f:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803196:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803199:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031a0:	39 c2                	cmp    %eax,%edx
  8031a2:	73 06                	jae    8031aa <malloc+0xbf>
  8031a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8031aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ad:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031b7:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8031be:	75 ac                	jne    80316c <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8031c0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031c7:	0f 84 a3 00 00 00    	je     803270 <malloc+0x185>
  8031cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d0:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031d7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031da:	0f 86 90 00 00 00    	jbe    803270 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8031e0:	83 ec 0c             	sub    $0xc,%esp
  8031e3:	ff 75 f0             	pushl  -0x10(%ebp)
  8031e6:	e8 51 fd ff ff       	call   802f3c <ugetaddr>
  8031eb:	83 c4 10             	add    $0x10,%esp
  8031ee:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8031f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f4:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031fb:	2b 45 08             	sub    0x8(%ebp),%eax
  8031fe:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803201:	8b 45 08             	mov    0x8(%ebp),%eax
  803204:	c1 e8 0c             	shr    $0xc,%eax
  803207:	89 c2                	mov    %eax,%edx
  803209:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320c:	01 d0                	add    %edx,%eax
  80320e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803211:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803214:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80321b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80321e:	83 ec 0c             	sub    $0xc,%esp
  803221:	ff 75 f0             	pushl  -0x10(%ebp)
  803224:	e8 23 fd ff ff       	call   802f4c <uremgap>
  803229:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80322c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322f:	8b 55 08             	mov    0x8(%ebp),%edx
  803232:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  803239:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80323c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80323f:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803246:	83 ec 08             	sub    $0x8,%esp
  803249:	ff 75 dc             	pushl  -0x24(%ebp)
  80324c:	ff 75 d8             	pushl  -0x28(%ebp)
  80324f:	e8 94 fd ff ff       	call   802fe8 <uaddgap>
  803254:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803257:	83 ec 08             	sub    $0x8,%esp
  80325a:	ff 75 08             	pushl  0x8(%ebp)
  80325d:	ff 75 e4             	pushl  -0x1c(%ebp)
  803260:	e8 a9 09 00 00       	call   803c0e <sys_allocate_user_mem>
  803265:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803268:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80326b:	e9 bf 00 00 00       	jmp    80332f <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803270:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803277:	74 51                	je     8032ca <malloc+0x1df>
  803279:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80327c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803283:	3b 45 08             	cmp    0x8(%ebp),%eax
  803286:	75 42                	jne    8032ca <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803288:	83 ec 0c             	sub    $0xc,%esp
  80328b:	ff 75 f0             	pushl  -0x10(%ebp)
  80328e:	e8 a9 fc ff ff       	call   802f3c <ugetaddr>
  803293:	83 c4 10             	add    $0x10,%esp
  803296:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803299:	83 ec 0c             	sub    $0xc,%esp
  80329c:	ff 75 f0             	pushl  -0x10(%ebp)
  80329f:	e8 a8 fc ff ff       	call   802f4c <uremgap>
  8032a4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8032a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8032ad:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8032b4:	83 ec 08             	sub    $0x8,%esp
  8032b7:	ff 75 08             	pushl  0x8(%ebp)
  8032ba:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032bd:	e8 4c 09 00 00       	call   803c0e <sys_allocate_user_mem>
  8032c2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8032c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c8:	eb 65                	jmp    80332f <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8032ca:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032cf:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8032d4:	29 c2                	sub    %eax,%edx
  8032d6:	89 d0                	mov    %edx,%eax
  8032d8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032db:	73 07                	jae    8032e4 <malloc+0x1f9>
  8032dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8032e2:	eb 4b                	jmp    80332f <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8032e4:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032e9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8032ec:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032ef:	83 ec 0c             	sub    $0xc,%esp
  8032f2:	50                   	push   %eax
  8032f3:	e8 25 fc ff ff       	call   802f1d <ugetindex>
  8032f8:	83 c4 10             	add    $0x10,%esp
  8032fb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8032fe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803301:	8b 55 08             	mov    0x8(%ebp),%edx
  803304:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  80330b:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  803311:	8b 45 08             	mov    0x8(%ebp),%eax
  803314:	01 d0                	add    %edx,%eax
  803316:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  80331b:	83 ec 08             	sub    $0x8,%esp
  80331e:	ff 75 08             	pushl  0x8(%ebp)
  803321:	ff 75 d0             	pushl  -0x30(%ebp)
  803324:	e8 e5 08 00 00       	call   803c0e <sys_allocate_user_mem>
  803329:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80332c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80332f:	c9                   	leave  
  803330:	c3                   	ret    

00803331 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803331:	55                   	push   %ebp
  803332:	89 e5                	mov    %esp,%ebp
  803334:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803337:	8b 45 08             	mov    0x8(%ebp),%eax
  80333a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80333d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803340:	85 c0                	test   %eax,%eax
  803342:	0f 89 fd 01 00 00    	jns    803545 <free+0x214>
  803348:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80334d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803350:	0f 83 ef 01 00 00    	jae    803545 <free+0x214>
  803356:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80335a:	0f 84 e5 01 00 00    	je     803545 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803360:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803363:	50                   	push   %eax
  803364:	e8 b4 fb ff ff       	call   802f1d <ugetindex>
  803369:	83 c4 04             	add    $0x4,%esp
  80336c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80336f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803372:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803379:	85 c0                	test   %eax,%eax
  80337b:	74 13                	je     803390 <free+0x5f>
		free_block(virtual_address);
  80337d:	83 ec 0c             	sub    $0xc,%esp
  803380:	ff 75 08             	pushl  0x8(%ebp)
  803383:	e8 12 0e 00 00       	call   80419a <free_block>
  803388:	83 c4 10             	add    $0x10,%esp
		return;
  80338b:	e9 b9 01 00 00       	jmp    803549 <free+0x218>
	}
	uint32 size = usz[index];
  803390:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803393:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80339a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80339d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8033a3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033aa:	a1 08 60 80 00       	mov    0x806008,%eax
  8033af:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033b2:	eb 1b                	jmp    8033cf <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8033b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033ba:	73 1e                	jae    8033da <free+0xa9>
  8033bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c5:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8033cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033cf:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8033d6:	75 dc                	jne    8033b4 <free+0x83>
  8033d8:	eb 01                	jmp    8033db <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8033da:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8033db:	83 ec 08             	sub    $0x8,%esp
  8033de:	ff 75 e0             	pushl  -0x20(%ebp)
  8033e1:	ff 75 f0             	pushl  -0x10(%ebp)
  8033e4:	e8 ff fb ff ff       	call   802fe8 <uaddgap>
  8033e9:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8033ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ef:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8033f6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8033f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033fc:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803403:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803406:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80340d:	74 55                	je     803464 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80340f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803412:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803419:	c1 e8 0c             	shr    $0xc,%eax
  80341c:	89 c2                	mov    %eax,%edx
  80341e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803421:	01 d0                	add    %edx,%eax
  803423:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803426:	75 3c                	jne    803464 <free+0x133>
			usz[cur] += usz[nxt];
  803428:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80342b:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803432:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803435:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80343c:	01 c2                	add    %eax,%edx
  80343e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803441:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803448:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80344b:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803452:	00 00 00 00 
			uremgap(nxt);
  803456:	83 ec 0c             	sub    $0xc,%esp
  803459:	ff 75 dc             	pushl  -0x24(%ebp)
  80345c:	e8 eb fa ff ff       	call   802f4c <uremgap>
  803461:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803464:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80346b:	74 5b                	je     8034c8 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80346d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803470:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803477:	c1 e8 0c             	shr    $0xc,%eax
  80347a:	89 c2                	mov    %eax,%edx
  80347c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80347f:	01 d0                	add    %edx,%eax
  803481:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803484:	75 42                	jne    8034c8 <free+0x197>
			usz[prv] += usz[cur];
  803486:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803489:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803490:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803493:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80349a:	01 c2                	add    %eax,%edx
  80349c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80349f:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  8034a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034a9:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8034b0:	00 00 00 00 
			uremgap(cur);
  8034b4:	83 ec 0c             	sub    $0xc,%esp
  8034b7:	ff 75 e0             	pushl  -0x20(%ebp)
  8034ba:	e8 8d fa ff ff       	call   802f4c <uremgap>
  8034bf:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8034c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034c5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8034c8:	83 ec 08             	sub    $0x8,%esp
  8034cb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034ce:	ff 75 ec             	pushl  -0x14(%ebp)
  8034d1:	e8 1c 07 00 00       	call   803bf2 <sys_free_user_mem>
  8034d6:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8034d9:	eb 5c                	jmp    803537 <free+0x206>
		uint32 tmp = ULastGap;
  8034db:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8034e0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8034e3:	83 ec 0c             	sub    $0xc,%esp
  8034e6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034e9:	e8 4e fa ff ff       	call   802f3c <ugetaddr>
  8034ee:	83 c4 10             	add    $0x10,%esp
  8034f1:	89 c2                	mov    %eax,%edx
  8034f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034f6:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8034fd:	01 c2                	add    %eax,%edx
  8034ff:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803504:	39 c2                	cmp    %eax,%edx
  803506:	75 40                	jne    803548 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803508:	83 ec 0c             	sub    $0xc,%esp
  80350b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80350e:	e8 29 fa ff ff       	call   802f3c <ugetaddr>
  803513:	83 c4 10             	add    $0x10,%esp
  803516:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  80351b:	83 ec 0c             	sub    $0xc,%esp
  80351e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803521:	e8 26 fa ff ff       	call   802f4c <uremgap>
  803526:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803529:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80352c:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803533:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803537:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80353c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803541:	75 98                	jne    8034db <free+0x1aa>
  803543:	eb 04                	jmp    803549 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803545:	90                   	nop
  803546:	eb 01                	jmp    803549 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803548:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803549:	c9                   	leave  
  80354a:	c3                   	ret    

0080354b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80354b:	55                   	push   %ebp
  80354c:	89 e5                	mov    %esp,%ebp
  80354e:	83 ec 38             	sub    $0x38,%esp
  803551:	8b 45 10             	mov    0x10(%ebp),%eax
  803554:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803557:	e8 82 f9 ff ff       	call   802ede <uheap_init>
	if (size == 0) return NULL ;
  80355c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803560:	75 0a                	jne    80356c <smalloc+0x21>
  803562:	b8 00 00 00 00       	mov    $0x0,%eax
  803567:	e9 87 00 00 00       	jmp    8035f3 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80356c:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803573:	8b 55 0c             	mov    0xc(%ebp),%edx
  803576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803579:	01 d0                	add    %edx,%eax
  80357b:	48                   	dec    %eax
  80357c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80357f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803582:	ba 00 00 00 00       	mov    $0x0,%edx
  803587:	f7 75 f4             	divl   -0xc(%ebp)
  80358a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80358d:	29 d0                	sub    %edx,%eax
  80358f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803592:	83 ec 0c             	sub    $0xc,%esp
  803595:	ff 75 ec             	pushl  -0x14(%ebp)
  803598:	e8 4e fb ff ff       	call   8030eb <malloc>
  80359d:	83 c4 10             	add    $0x10,%esp
  8035a0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8035a3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8035a7:	75 07                	jne    8035b0 <smalloc+0x65>
  8035a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8035ae:	eb 43                	jmp    8035f3 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8035b0:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8035b4:	ff 75 e8             	pushl  -0x18(%ebp)
  8035b7:	50                   	push   %eax
  8035b8:	ff 75 0c             	pushl  0xc(%ebp)
  8035bb:	ff 75 08             	pushl  0x8(%ebp)
  8035be:	e8 eb 02 00 00       	call   8038ae <sys_create_shared_object>
  8035c3:	83 c4 10             	add    $0x10,%esp
  8035c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8035c9:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8035cd:	74 0c                	je     8035db <smalloc+0x90>
  8035cf:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8035d3:	74 06                	je     8035db <smalloc+0x90>
  8035d5:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8035d9:	75 15                	jne    8035f0 <smalloc+0xa5>
		free(va);
  8035db:	83 ec 0c             	sub    $0xc,%esp
  8035de:	ff 75 e8             	pushl  -0x18(%ebp)
  8035e1:	e8 4b fd ff ff       	call   803331 <free>
  8035e6:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8035e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8035ee:	eb 03                	jmp    8035f3 <smalloc+0xa8>
	}
	return va;
  8035f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8035f3:	c9                   	leave  
  8035f4:	c3                   	ret    

008035f5 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8035f5:	55                   	push   %ebp
  8035f6:	89 e5                	mov    %esp,%ebp
  8035f8:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8035fb:	e8 de f8 ff ff       	call   802ede <uheap_init>
	//==============================================================
	int size = 0;
  803600:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803607:	8b 45 08             	mov    0x8(%ebp),%eax
  80360a:	83 ec 04             	sub    $0x4,%esp
  80360d:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803610:	52                   	push   %edx
  803611:	ff 75 0c             	pushl  0xc(%ebp)
  803614:	50                   	push   %eax
  803615:	e8 be 02 00 00       	call   8038d8 <sys_get_share_info>
  80361a:	83 c4 10             	add    $0x10,%esp
  80361d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803620:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803624:	75 07                	jne    80362d <sget+0x38>
  803626:	b8 00 00 00 00       	mov    $0x0,%eax
  80362b:	eb 6b                	jmp    803698 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80362d:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803634:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803637:	89 c2                	mov    %eax,%edx
  803639:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80363c:	01 d0                	add    %edx,%eax
  80363e:	48                   	dec    %eax
  80363f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803642:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803645:	ba 00 00 00 00       	mov    $0x0,%edx
  80364a:	f7 75 f0             	divl   -0x10(%ebp)
  80364d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803650:	29 d0                	sub    %edx,%eax
  803652:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803655:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803658:	83 ec 0c             	sub    $0xc,%esp
  80365b:	50                   	push   %eax
  80365c:	e8 8a fa ff ff       	call   8030eb <malloc>
  803661:	83 c4 10             	add    $0x10,%esp
  803664:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803667:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80366b:	75 07                	jne    803674 <sget+0x7f>
  80366d:	b8 00 00 00 00       	mov    $0x0,%eax
  803672:	eb 24                	jmp    803698 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803674:	83 ec 08             	sub    $0x8,%esp
  803677:	ff 75 e8             	pushl  -0x18(%ebp)
  80367a:	ff 75 f4             	pushl  -0xc(%ebp)
  80367d:	e8 74 02 00 00       	call   8038f6 <sys_get_shared_object>
  803682:	83 c4 10             	add    $0x10,%esp
  803685:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803688:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80368c:	75 05                	jne    803693 <sget+0x9e>
  80368e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803691:	eb 05                	jmp    803698 <sget+0xa3>
	else return NULL;
  803693:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803698:	c9                   	leave  
  803699:	c3                   	ret    

0080369a <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80369a:	55                   	push   %ebp
  80369b:	89 e5                	mov    %esp,%ebp
  80369d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8036a0:	83 ec 04             	sub    $0x4,%esp
  8036a3:	68 08 58 80 00       	push   $0x805808
  8036a8:	68 0b 01 00 00       	push   $0x10b
  8036ad:	68 2c 58 80 00       	push   $0x80582c
  8036b2:	e8 74 e6 ff ff       	call   801d2b <_panic>

008036b7 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8036b7:	55                   	push   %ebp
  8036b8:	89 e5                	mov    %esp,%ebp
  8036ba:	57                   	push   %edi
  8036bb:	56                   	push   %esi
  8036bc:	53                   	push   %ebx
  8036bd:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8036c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8036c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036c6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8036c9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8036cc:	8b 7d 18             	mov    0x18(%ebp),%edi
  8036cf:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8036d2:	cd 30                	int    $0x30
  8036d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8036d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8036da:	83 c4 10             	add    $0x10,%esp
  8036dd:	5b                   	pop    %ebx
  8036de:	5e                   	pop    %esi
  8036df:	5f                   	pop    %edi
  8036e0:	5d                   	pop    %ebp
  8036e1:	c3                   	ret    

008036e2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8036e2:	55                   	push   %ebp
  8036e3:	89 e5                	mov    %esp,%ebp
  8036e5:	83 ec 04             	sub    $0x4,%esp
  8036e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8036eb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8036ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8036f1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8036f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f8:	6a 00                	push   $0x0
  8036fa:	51                   	push   %ecx
  8036fb:	52                   	push   %edx
  8036fc:	ff 75 0c             	pushl  0xc(%ebp)
  8036ff:	50                   	push   %eax
  803700:	6a 00                	push   $0x0
  803702:	e8 b0 ff ff ff       	call   8036b7 <syscall>
  803707:	83 c4 18             	add    $0x18,%esp
}
  80370a:	90                   	nop
  80370b:	c9                   	leave  
  80370c:	c3                   	ret    

0080370d <sys_cgetc>:

int
sys_cgetc(void)
{
  80370d:	55                   	push   %ebp
  80370e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803710:	6a 00                	push   $0x0
  803712:	6a 00                	push   $0x0
  803714:	6a 00                	push   $0x0
  803716:	6a 00                	push   $0x0
  803718:	6a 00                	push   $0x0
  80371a:	6a 02                	push   $0x2
  80371c:	e8 96 ff ff ff       	call   8036b7 <syscall>
  803721:	83 c4 18             	add    $0x18,%esp
}
  803724:	c9                   	leave  
  803725:	c3                   	ret    

00803726 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803726:	55                   	push   %ebp
  803727:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803729:	6a 00                	push   $0x0
  80372b:	6a 00                	push   $0x0
  80372d:	6a 00                	push   $0x0
  80372f:	6a 00                	push   $0x0
  803731:	6a 00                	push   $0x0
  803733:	6a 03                	push   $0x3
  803735:	e8 7d ff ff ff       	call   8036b7 <syscall>
  80373a:	83 c4 18             	add    $0x18,%esp
}
  80373d:	90                   	nop
  80373e:	c9                   	leave  
  80373f:	c3                   	ret    

00803740 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803740:	55                   	push   %ebp
  803741:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803743:	6a 00                	push   $0x0
  803745:	6a 00                	push   $0x0
  803747:	6a 00                	push   $0x0
  803749:	6a 00                	push   $0x0
  80374b:	6a 00                	push   $0x0
  80374d:	6a 04                	push   $0x4
  80374f:	e8 63 ff ff ff       	call   8036b7 <syscall>
  803754:	83 c4 18             	add    $0x18,%esp
}
  803757:	90                   	nop
  803758:	c9                   	leave  
  803759:	c3                   	ret    

0080375a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80375a:	55                   	push   %ebp
  80375b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80375d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803760:	8b 45 08             	mov    0x8(%ebp),%eax
  803763:	6a 00                	push   $0x0
  803765:	6a 00                	push   $0x0
  803767:	6a 00                	push   $0x0
  803769:	52                   	push   %edx
  80376a:	50                   	push   %eax
  80376b:	6a 08                	push   $0x8
  80376d:	e8 45 ff ff ff       	call   8036b7 <syscall>
  803772:	83 c4 18             	add    $0x18,%esp
}
  803775:	c9                   	leave  
  803776:	c3                   	ret    

00803777 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803777:	55                   	push   %ebp
  803778:	89 e5                	mov    %esp,%ebp
  80377a:	56                   	push   %esi
  80377b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80377c:	8b 75 18             	mov    0x18(%ebp),%esi
  80377f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803782:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803785:	8b 55 0c             	mov    0xc(%ebp),%edx
  803788:	8b 45 08             	mov    0x8(%ebp),%eax
  80378b:	56                   	push   %esi
  80378c:	53                   	push   %ebx
  80378d:	51                   	push   %ecx
  80378e:	52                   	push   %edx
  80378f:	50                   	push   %eax
  803790:	6a 09                	push   $0x9
  803792:	e8 20 ff ff ff       	call   8036b7 <syscall>
  803797:	83 c4 18             	add    $0x18,%esp
}
  80379a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80379d:	5b                   	pop    %ebx
  80379e:	5e                   	pop    %esi
  80379f:	5d                   	pop    %ebp
  8037a0:	c3                   	ret    

008037a1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8037a1:	55                   	push   %ebp
  8037a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8037a4:	6a 00                	push   $0x0
  8037a6:	6a 00                	push   $0x0
  8037a8:	6a 00                	push   $0x0
  8037aa:	6a 00                	push   $0x0
  8037ac:	ff 75 08             	pushl  0x8(%ebp)
  8037af:	6a 0a                	push   $0xa
  8037b1:	e8 01 ff ff ff       	call   8036b7 <syscall>
  8037b6:	83 c4 18             	add    $0x18,%esp
}
  8037b9:	c9                   	leave  
  8037ba:	c3                   	ret    

008037bb <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8037bb:	55                   	push   %ebp
  8037bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8037be:	6a 00                	push   $0x0
  8037c0:	6a 00                	push   $0x0
  8037c2:	6a 00                	push   $0x0
  8037c4:	ff 75 0c             	pushl  0xc(%ebp)
  8037c7:	ff 75 08             	pushl  0x8(%ebp)
  8037ca:	6a 0b                	push   $0xb
  8037cc:	e8 e6 fe ff ff       	call   8036b7 <syscall>
  8037d1:	83 c4 18             	add    $0x18,%esp
}
  8037d4:	c9                   	leave  
  8037d5:	c3                   	ret    

008037d6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8037d6:	55                   	push   %ebp
  8037d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8037d9:	6a 00                	push   $0x0
  8037db:	6a 00                	push   $0x0
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 00                	push   $0x0
  8037e1:	6a 00                	push   $0x0
  8037e3:	6a 0c                	push   $0xc
  8037e5:	e8 cd fe ff ff       	call   8036b7 <syscall>
  8037ea:	83 c4 18             	add    $0x18,%esp
}
  8037ed:	c9                   	leave  
  8037ee:	c3                   	ret    

008037ef <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8037ef:	55                   	push   %ebp
  8037f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8037f2:	6a 00                	push   $0x0
  8037f4:	6a 00                	push   $0x0
  8037f6:	6a 00                	push   $0x0
  8037f8:	6a 00                	push   $0x0
  8037fa:	6a 00                	push   $0x0
  8037fc:	6a 0d                	push   $0xd
  8037fe:	e8 b4 fe ff ff       	call   8036b7 <syscall>
  803803:	83 c4 18             	add    $0x18,%esp
}
  803806:	c9                   	leave  
  803807:	c3                   	ret    

00803808 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803808:	55                   	push   %ebp
  803809:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80380b:	6a 00                	push   $0x0
  80380d:	6a 00                	push   $0x0
  80380f:	6a 00                	push   $0x0
  803811:	6a 00                	push   $0x0
  803813:	6a 00                	push   $0x0
  803815:	6a 0e                	push   $0xe
  803817:	e8 9b fe ff ff       	call   8036b7 <syscall>
  80381c:	83 c4 18             	add    $0x18,%esp
}
  80381f:	c9                   	leave  
  803820:	c3                   	ret    

00803821 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803821:	55                   	push   %ebp
  803822:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803824:	6a 00                	push   $0x0
  803826:	6a 00                	push   $0x0
  803828:	6a 00                	push   $0x0
  80382a:	6a 00                	push   $0x0
  80382c:	6a 00                	push   $0x0
  80382e:	6a 0f                	push   $0xf
  803830:	e8 82 fe ff ff       	call   8036b7 <syscall>
  803835:	83 c4 18             	add    $0x18,%esp
}
  803838:	c9                   	leave  
  803839:	c3                   	ret    

0080383a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80383a:	55                   	push   %ebp
  80383b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80383d:	6a 00                	push   $0x0
  80383f:	6a 00                	push   $0x0
  803841:	6a 00                	push   $0x0
  803843:	6a 00                	push   $0x0
  803845:	ff 75 08             	pushl  0x8(%ebp)
  803848:	6a 10                	push   $0x10
  80384a:	e8 68 fe ff ff       	call   8036b7 <syscall>
  80384f:	83 c4 18             	add    $0x18,%esp
}
  803852:	c9                   	leave  
  803853:	c3                   	ret    

00803854 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803854:	55                   	push   %ebp
  803855:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803857:	6a 00                	push   $0x0
  803859:	6a 00                	push   $0x0
  80385b:	6a 00                	push   $0x0
  80385d:	6a 00                	push   $0x0
  80385f:	6a 00                	push   $0x0
  803861:	6a 11                	push   $0x11
  803863:	e8 4f fe ff ff       	call   8036b7 <syscall>
  803868:	83 c4 18             	add    $0x18,%esp
}
  80386b:	90                   	nop
  80386c:	c9                   	leave  
  80386d:	c3                   	ret    

0080386e <sys_cputc>:

void
sys_cputc(const char c)
{
  80386e:	55                   	push   %ebp
  80386f:	89 e5                	mov    %esp,%ebp
  803871:	83 ec 04             	sub    $0x4,%esp
  803874:	8b 45 08             	mov    0x8(%ebp),%eax
  803877:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80387a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80387e:	6a 00                	push   $0x0
  803880:	6a 00                	push   $0x0
  803882:	6a 00                	push   $0x0
  803884:	6a 00                	push   $0x0
  803886:	50                   	push   %eax
  803887:	6a 01                	push   $0x1
  803889:	e8 29 fe ff ff       	call   8036b7 <syscall>
  80388e:	83 c4 18             	add    $0x18,%esp
}
  803891:	90                   	nop
  803892:	c9                   	leave  
  803893:	c3                   	ret    

00803894 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803894:	55                   	push   %ebp
  803895:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	6a 00                	push   $0x0
  80389f:	6a 00                	push   $0x0
  8038a1:	6a 14                	push   $0x14
  8038a3:	e8 0f fe ff ff       	call   8036b7 <syscall>
  8038a8:	83 c4 18             	add    $0x18,%esp
}
  8038ab:	90                   	nop
  8038ac:	c9                   	leave  
  8038ad:	c3                   	ret    

008038ae <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8038ae:	55                   	push   %ebp
  8038af:	89 e5                	mov    %esp,%ebp
  8038b1:	83 ec 04             	sub    $0x4,%esp
  8038b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8038b7:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8038ba:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8038bd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8038c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8038c4:	6a 00                	push   $0x0
  8038c6:	51                   	push   %ecx
  8038c7:	52                   	push   %edx
  8038c8:	ff 75 0c             	pushl  0xc(%ebp)
  8038cb:	50                   	push   %eax
  8038cc:	6a 15                	push   $0x15
  8038ce:	e8 e4 fd ff ff       	call   8036b7 <syscall>
  8038d3:	83 c4 18             	add    $0x18,%esp
}
  8038d6:	c9                   	leave  
  8038d7:	c3                   	ret    

008038d8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8038d8:	55                   	push   %ebp
  8038d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8038db:	8b 55 10             	mov    0x10(%ebp),%edx
  8038de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038e1:	6a 00                	push   $0x0
  8038e3:	6a 00                	push   $0x0
  8038e5:	52                   	push   %edx
  8038e6:	50                   	push   %eax
  8038e7:	ff 75 08             	pushl  0x8(%ebp)
  8038ea:	6a 16                	push   $0x16
  8038ec:	e8 c6 fd ff ff       	call   8036b7 <syscall>
  8038f1:	83 c4 18             	add    $0x18,%esp
}
  8038f4:	c9                   	leave  
  8038f5:	c3                   	ret    

008038f6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8038f6:	55                   	push   %ebp
  8038f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8038f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8038ff:	6a 00                	push   $0x0
  803901:	6a 00                	push   $0x0
  803903:	6a 00                	push   $0x0
  803905:	52                   	push   %edx
  803906:	50                   	push   %eax
  803907:	6a 17                	push   $0x17
  803909:	e8 a9 fd ff ff       	call   8036b7 <syscall>
  80390e:	83 c4 18             	add    $0x18,%esp
}
  803911:	c9                   	leave  
  803912:	c3                   	ret    

00803913 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803913:	55                   	push   %ebp
  803914:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803916:	8b 55 0c             	mov    0xc(%ebp),%edx
  803919:	8b 45 08             	mov    0x8(%ebp),%eax
  80391c:	6a 00                	push   $0x0
  80391e:	6a 00                	push   $0x0
  803920:	6a 00                	push   $0x0
  803922:	52                   	push   %edx
  803923:	50                   	push   %eax
  803924:	6a 18                	push   $0x18
  803926:	e8 8c fd ff ff       	call   8036b7 <syscall>
  80392b:	83 c4 18             	add    $0x18,%esp
}
  80392e:	c9                   	leave  
  80392f:	c3                   	ret    

00803930 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803930:	55                   	push   %ebp
  803931:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803933:	8b 45 08             	mov    0x8(%ebp),%eax
  803936:	6a 00                	push   $0x0
  803938:	ff 75 14             	pushl  0x14(%ebp)
  80393b:	ff 75 10             	pushl  0x10(%ebp)
  80393e:	ff 75 0c             	pushl  0xc(%ebp)
  803941:	50                   	push   %eax
  803942:	6a 19                	push   $0x19
  803944:	e8 6e fd ff ff       	call   8036b7 <syscall>
  803949:	83 c4 18             	add    $0x18,%esp
}
  80394c:	c9                   	leave  
  80394d:	c3                   	ret    

0080394e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80394e:	55                   	push   %ebp
  80394f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803951:	8b 45 08             	mov    0x8(%ebp),%eax
  803954:	6a 00                	push   $0x0
  803956:	6a 00                	push   $0x0
  803958:	6a 00                	push   $0x0
  80395a:	6a 00                	push   $0x0
  80395c:	50                   	push   %eax
  80395d:	6a 1a                	push   $0x1a
  80395f:	e8 53 fd ff ff       	call   8036b7 <syscall>
  803964:	83 c4 18             	add    $0x18,%esp
}
  803967:	90                   	nop
  803968:	c9                   	leave  
  803969:	c3                   	ret    

0080396a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80396a:	55                   	push   %ebp
  80396b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80396d:	8b 45 08             	mov    0x8(%ebp),%eax
  803970:	6a 00                	push   $0x0
  803972:	6a 00                	push   $0x0
  803974:	6a 00                	push   $0x0
  803976:	6a 00                	push   $0x0
  803978:	50                   	push   %eax
  803979:	6a 1b                	push   $0x1b
  80397b:	e8 37 fd ff ff       	call   8036b7 <syscall>
  803980:	83 c4 18             	add    $0x18,%esp
}
  803983:	c9                   	leave  
  803984:	c3                   	ret    

00803985 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803985:	55                   	push   %ebp
  803986:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803988:	6a 00                	push   $0x0
  80398a:	6a 00                	push   $0x0
  80398c:	6a 00                	push   $0x0
  80398e:	6a 00                	push   $0x0
  803990:	6a 00                	push   $0x0
  803992:	6a 05                	push   $0x5
  803994:	e8 1e fd ff ff       	call   8036b7 <syscall>
  803999:	83 c4 18             	add    $0x18,%esp
}
  80399c:	c9                   	leave  
  80399d:	c3                   	ret    

0080399e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80399e:	55                   	push   %ebp
  80399f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	6a 00                	push   $0x0
  8039a7:	6a 00                	push   $0x0
  8039a9:	6a 00                	push   $0x0
  8039ab:	6a 06                	push   $0x6
  8039ad:	e8 05 fd ff ff       	call   8036b7 <syscall>
  8039b2:	83 c4 18             	add    $0x18,%esp
}
  8039b5:	c9                   	leave  
  8039b6:	c3                   	ret    

008039b7 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8039b7:	55                   	push   %ebp
  8039b8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 00                	push   $0x0
  8039be:	6a 00                	push   $0x0
  8039c0:	6a 00                	push   $0x0
  8039c2:	6a 00                	push   $0x0
  8039c4:	6a 07                	push   $0x7
  8039c6:	e8 ec fc ff ff       	call   8036b7 <syscall>
  8039cb:	83 c4 18             	add    $0x18,%esp
}
  8039ce:	c9                   	leave  
  8039cf:	c3                   	ret    

008039d0 <sys_exit_env>:


void sys_exit_env(void)
{
  8039d0:	55                   	push   %ebp
  8039d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8039d3:	6a 00                	push   $0x0
  8039d5:	6a 00                	push   $0x0
  8039d7:	6a 00                	push   $0x0
  8039d9:	6a 00                	push   $0x0
  8039db:	6a 00                	push   $0x0
  8039dd:	6a 1c                	push   $0x1c
  8039df:	e8 d3 fc ff ff       	call   8036b7 <syscall>
  8039e4:	83 c4 18             	add    $0x18,%esp
}
  8039e7:	90                   	nop
  8039e8:	c9                   	leave  
  8039e9:	c3                   	ret    

008039ea <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8039ea:	55                   	push   %ebp
  8039eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8039ed:	6a 00                	push   $0x0
  8039ef:	6a 00                	push   $0x0
  8039f1:	ff 75 10             	pushl  0x10(%ebp)
  8039f4:	ff 75 0c             	pushl  0xc(%ebp)
  8039f7:	ff 75 08             	pushl  0x8(%ebp)
  8039fa:	6a 13                	push   $0x13
  8039fc:	e8 b6 fc ff ff       	call   8036b7 <syscall>
  803a01:	83 c4 18             	add    $0x18,%esp
	return ;
  803a04:	90                   	nop
}
  803a05:	c9                   	leave  
  803a06:	c3                   	ret    

00803a07 <sys_rcr2>:
uint32 sys_rcr2()
{
  803a07:	55                   	push   %ebp
  803a08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803a0a:	6a 00                	push   $0x0
  803a0c:	6a 00                	push   $0x0
  803a0e:	6a 00                	push   $0x0
  803a10:	6a 00                	push   $0x0
  803a12:	6a 00                	push   $0x0
  803a14:	6a 1e                	push   $0x1e
  803a16:	e8 9c fc ff ff       	call   8036b7 <syscall>
  803a1b:	83 c4 18             	add    $0x18,%esp
}
  803a1e:	c9                   	leave  
  803a1f:	c3                   	ret    

00803a20 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803a20:	55                   	push   %ebp
  803a21:	89 e5                	mov    %esp,%ebp
  803a23:	83 ec 04             	sub    $0x4,%esp
  803a26:	8b 45 08             	mov    0x8(%ebp),%eax
  803a29:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803a2c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803a30:	6a 00                	push   $0x0
  803a32:	6a 00                	push   $0x0
  803a34:	6a 00                	push   $0x0
  803a36:	6a 00                	push   $0x0
  803a38:	50                   	push   %eax
  803a39:	6a 1f                	push   $0x1f
  803a3b:	e8 77 fc ff ff       	call   8036b7 <syscall>
  803a40:	83 c4 18             	add    $0x18,%esp
	return ;
  803a43:	90                   	nop
}
  803a44:	c9                   	leave  
  803a45:	c3                   	ret    

00803a46 <rsttst>:
void rsttst()
{
  803a46:	55                   	push   %ebp
  803a47:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	6a 00                	push   $0x0
  803a51:	6a 00                	push   $0x0
  803a53:	6a 21                	push   $0x21
  803a55:	e8 5d fc ff ff       	call   8036b7 <syscall>
  803a5a:	83 c4 18             	add    $0x18,%esp
	return ;
  803a5d:	90                   	nop
}
  803a5e:	c9                   	leave  
  803a5f:	c3                   	ret    

00803a60 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803a60:	55                   	push   %ebp
  803a61:	89 e5                	mov    %esp,%ebp
  803a63:	83 ec 04             	sub    $0x4,%esp
  803a66:	8b 45 14             	mov    0x14(%ebp),%eax
  803a69:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803a6c:	8b 55 18             	mov    0x18(%ebp),%edx
  803a6f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a73:	52                   	push   %edx
  803a74:	50                   	push   %eax
  803a75:	ff 75 10             	pushl  0x10(%ebp)
  803a78:	ff 75 0c             	pushl  0xc(%ebp)
  803a7b:	ff 75 08             	pushl  0x8(%ebp)
  803a7e:	6a 20                	push   $0x20
  803a80:	e8 32 fc ff ff       	call   8036b7 <syscall>
  803a85:	83 c4 18             	add    $0x18,%esp
	return ;
  803a88:	90                   	nop
}
  803a89:	c9                   	leave  
  803a8a:	c3                   	ret    

00803a8b <chktst>:
void chktst(uint32 n)
{
  803a8b:	55                   	push   %ebp
  803a8c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803a8e:	6a 00                	push   $0x0
  803a90:	6a 00                	push   $0x0
  803a92:	6a 00                	push   $0x0
  803a94:	6a 00                	push   $0x0
  803a96:	ff 75 08             	pushl  0x8(%ebp)
  803a99:	6a 22                	push   $0x22
  803a9b:	e8 17 fc ff ff       	call   8036b7 <syscall>
  803aa0:	83 c4 18             	add    $0x18,%esp
	return ;
  803aa3:	90                   	nop
}
  803aa4:	c9                   	leave  
  803aa5:	c3                   	ret    

00803aa6 <inctst>:

void inctst()
{
  803aa6:	55                   	push   %ebp
  803aa7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803aa9:	6a 00                	push   $0x0
  803aab:	6a 00                	push   $0x0
  803aad:	6a 00                	push   $0x0
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 23                	push   $0x23
  803ab5:	e8 fd fb ff ff       	call   8036b7 <syscall>
  803aba:	83 c4 18             	add    $0x18,%esp
	return ;
  803abd:	90                   	nop
}
  803abe:	c9                   	leave  
  803abf:	c3                   	ret    

00803ac0 <gettst>:
uint32 gettst()
{
  803ac0:	55                   	push   %ebp
  803ac1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	6a 00                	push   $0x0
  803ac9:	6a 00                	push   $0x0
  803acb:	6a 00                	push   $0x0
  803acd:	6a 24                	push   $0x24
  803acf:	e8 e3 fb ff ff       	call   8036b7 <syscall>
  803ad4:	83 c4 18             	add    $0x18,%esp
}
  803ad7:	c9                   	leave  
  803ad8:	c3                   	ret    

00803ad9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803ad9:	55                   	push   %ebp
  803ada:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803adc:	6a 00                	push   $0x0
  803ade:	6a 00                	push   $0x0
  803ae0:	6a 00                	push   $0x0
  803ae2:	6a 00                	push   $0x0
  803ae4:	6a 00                	push   $0x0
  803ae6:	6a 25                	push   $0x25
  803ae8:	e8 ca fb ff ff       	call   8036b7 <syscall>
  803aed:	83 c4 18             	add    $0x18,%esp
  803af0:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803af5:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803afa:	c9                   	leave  
  803afb:	c3                   	ret    

00803afc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803afc:	55                   	push   %ebp
  803afd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803aff:	8b 45 08             	mov    0x8(%ebp),%eax
  803b02:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803b07:	6a 00                	push   $0x0
  803b09:	6a 00                	push   $0x0
  803b0b:	6a 00                	push   $0x0
  803b0d:	6a 00                	push   $0x0
  803b0f:	ff 75 08             	pushl  0x8(%ebp)
  803b12:	6a 26                	push   $0x26
  803b14:	e8 9e fb ff ff       	call   8036b7 <syscall>
  803b19:	83 c4 18             	add    $0x18,%esp
	return ;
  803b1c:	90                   	nop
}
  803b1d:	c9                   	leave  
  803b1e:	c3                   	ret    

00803b1f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803b1f:	55                   	push   %ebp
  803b20:	89 e5                	mov    %esp,%ebp
  803b22:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803b23:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803b26:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803b29:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  803b2f:	6a 00                	push   $0x0
  803b31:	53                   	push   %ebx
  803b32:	51                   	push   %ecx
  803b33:	52                   	push   %edx
  803b34:	50                   	push   %eax
  803b35:	6a 27                	push   $0x27
  803b37:	e8 7b fb ff ff       	call   8036b7 <syscall>
  803b3c:	83 c4 18             	add    $0x18,%esp
}
  803b3f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803b42:	c9                   	leave  
  803b43:	c3                   	ret    

00803b44 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803b44:	55                   	push   %ebp
  803b45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803b47:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  803b4d:	6a 00                	push   $0x0
  803b4f:	6a 00                	push   $0x0
  803b51:	6a 00                	push   $0x0
  803b53:	52                   	push   %edx
  803b54:	50                   	push   %eax
  803b55:	6a 28                	push   $0x28
  803b57:	e8 5b fb ff ff       	call   8036b7 <syscall>
  803b5c:	83 c4 18             	add    $0x18,%esp
}
  803b5f:	c9                   	leave  
  803b60:	c3                   	ret    

00803b61 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803b61:	55                   	push   %ebp
  803b62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803b64:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b67:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  803b6d:	6a 00                	push   $0x0
  803b6f:	51                   	push   %ecx
  803b70:	ff 75 10             	pushl  0x10(%ebp)
  803b73:	52                   	push   %edx
  803b74:	50                   	push   %eax
  803b75:	6a 29                	push   $0x29
  803b77:	e8 3b fb ff ff       	call   8036b7 <syscall>
  803b7c:	83 c4 18             	add    $0x18,%esp
}
  803b7f:	c9                   	leave  
  803b80:	c3                   	ret    

00803b81 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803b81:	55                   	push   %ebp
  803b82:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803b84:	6a 00                	push   $0x0
  803b86:	6a 00                	push   $0x0
  803b88:	ff 75 10             	pushl  0x10(%ebp)
  803b8b:	ff 75 0c             	pushl  0xc(%ebp)
  803b8e:	ff 75 08             	pushl  0x8(%ebp)
  803b91:	6a 12                	push   $0x12
  803b93:	e8 1f fb ff ff       	call   8036b7 <syscall>
  803b98:	83 c4 18             	add    $0x18,%esp
	return ;
  803b9b:	90                   	nop
}
  803b9c:	c9                   	leave  
  803b9d:	c3                   	ret    

00803b9e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803b9e:	55                   	push   %ebp
  803b9f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803ba1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  803ba7:	6a 00                	push   $0x0
  803ba9:	6a 00                	push   $0x0
  803bab:	6a 00                	push   $0x0
  803bad:	52                   	push   %edx
  803bae:	50                   	push   %eax
  803baf:	6a 2a                	push   $0x2a
  803bb1:	e8 01 fb ff ff       	call   8036b7 <syscall>
  803bb6:	83 c4 18             	add    $0x18,%esp
	return;
  803bb9:	90                   	nop
}
  803bba:	c9                   	leave  
  803bbb:	c3                   	ret    

00803bbc <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803bbc:	55                   	push   %ebp
  803bbd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803bbf:	6a 00                	push   $0x0
  803bc1:	6a 00                	push   $0x0
  803bc3:	6a 00                	push   $0x0
  803bc5:	6a 00                	push   $0x0
  803bc7:	6a 00                	push   $0x0
  803bc9:	6a 2b                	push   $0x2b
  803bcb:	e8 e7 fa ff ff       	call   8036b7 <syscall>
  803bd0:	83 c4 18             	add    $0x18,%esp
}
  803bd3:	c9                   	leave  
  803bd4:	c3                   	ret    

00803bd5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803bd5:	55                   	push   %ebp
  803bd6:	89 e5                	mov    %esp,%ebp
  803bd8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803bdb:	83 ec 04             	sub    $0x4,%esp
  803bde:	68 38 58 80 00       	push   $0x805838
  803be3:	68 0a 01 00 00       	push   $0x10a
  803be8:	68 48 58 80 00       	push   $0x805848
  803bed:	e8 39 e1 ff ff       	call   801d2b <_panic>

00803bf2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803bf2:	55                   	push   %ebp
  803bf3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803bf5:	6a 00                	push   $0x0
  803bf7:	6a 00                	push   $0x0
  803bf9:	6a 00                	push   $0x0
  803bfb:	ff 75 0c             	pushl  0xc(%ebp)
  803bfe:	ff 75 08             	pushl  0x8(%ebp)
  803c01:	6a 33                	push   $0x33
  803c03:	e8 af fa ff ff       	call   8036b7 <syscall>
  803c08:	83 c4 18             	add    $0x18,%esp
	return;
  803c0b:	90                   	nop
}
  803c0c:	c9                   	leave  
  803c0d:	c3                   	ret    

00803c0e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803c0e:	55                   	push   %ebp
  803c0f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803c11:	6a 00                	push   $0x0
  803c13:	6a 00                	push   $0x0
  803c15:	6a 00                	push   $0x0
  803c17:	ff 75 0c             	pushl  0xc(%ebp)
  803c1a:	ff 75 08             	pushl  0x8(%ebp)
  803c1d:	6a 34                	push   $0x34
  803c1f:	e8 93 fa ff ff       	call   8036b7 <syscall>
  803c24:	83 c4 18             	add    $0x18,%esp
	return ;
  803c27:	90                   	nop
}
  803c28:	c9                   	leave  
  803c29:	c3                   	ret    

00803c2a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803c2a:	55                   	push   %ebp
  803c2b:	89 e5                	mov    %esp,%ebp
  803c2d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c30:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803c37:	eb 36                	jmp    803c6f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803c39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c3c:	c1 e0 04             	shl    $0x4,%eax
  803c3f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c44:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c4a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c4d:	c1 e0 04             	shl    $0x4,%eax
  803c50:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803c55:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c5e:	c1 e0 04             	shl    $0x4,%eax
  803c61:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c66:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c6c:	ff 45 fc             	incl   -0x4(%ebp)
  803c6f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803c73:	7e c4                	jle    803c39 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803c75:	90                   	nop
  803c76:	c9                   	leave  
  803c77:	c3                   	ret    

00803c78 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803c78:	55                   	push   %ebp
  803c79:	89 e5                	mov    %esp,%ebp
  803c7b:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803c7e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803c85:	eb 24                	jmp    803cab <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803c87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c8a:	c1 e0 04             	shl    $0x4,%eax
  803c8d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c92:	8b 00                	mov    (%eax),%eax
  803c94:	83 ec 04             	sub    $0x4,%esp
  803c97:	50                   	push   %eax
  803c98:	ff 75 f4             	pushl  -0xc(%ebp)
  803c9b:	68 58 58 80 00       	push   $0x805858
  803ca0:	e8 54 e3 ff ff       	call   801ff9 <cprintf>
  803ca5:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803ca8:	ff 45 f4             	incl   -0xc(%ebp)
  803cab:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803caf:	7e d6                	jle    803c87 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803cb1:	90                   	nop
  803cb2:	c9                   	leave  
  803cb3:	c3                   	ret    

00803cb4 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803cb4:	55                   	push   %ebp
  803cb5:	89 e5                	mov    %esp,%ebp
  803cb7:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803cba:	8b 45 08             	mov    0x8(%ebp),%eax
  803cbd:	83 e8 0a             	sub    $0xa,%eax
  803cc0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803cc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cc6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803cc9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803ccc:	8a 00                	mov    (%eax),%al
  803cce:	0f b6 c0             	movzbl %al,%eax
  803cd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803cd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cd7:	ba 01 00 00 00       	mov    $0x1,%edx
  803cdc:	88 c1                	mov    %al,%cl
  803cde:	d3 e2                	shl    %cl,%edx
  803ce0:	89 d0                	mov    %edx,%eax

}
  803ce2:	c9                   	leave  
  803ce3:	c3                   	ret    

00803ce4 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ce4:	55                   	push   %ebp
  803ce5:	89 e5                	mov    %esp,%ebp
  803ce7:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803cea:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803cee:	75 0a                	jne    803cfa <alloc_block+0x16>
  803cf0:	b8 00 00 00 00       	mov    $0x0,%eax
  803cf5:	e9 9e 04 00 00       	jmp    804198 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  803cfd:	83 c0 0a             	add    $0xa,%eax
  803d00:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803d03:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803d0a:	eb 1e                	jmp    803d2a <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803d0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d0f:	ba 01 00 00 00       	mov    $0x1,%edx
  803d14:	88 c1                	mov    %al,%cl
  803d16:	d3 e2                	shl    %cl,%edx
  803d18:	89 d0                	mov    %edx,%eax
  803d1a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803d1d:	72 08                	jb     803d27 <alloc_block+0x43>
			level=i;
  803d1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d22:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803d25:	eb 09                	jmp    803d30 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803d27:	ff 45 f0             	incl   -0x10(%ebp)
  803d2a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803d2e:	7e dc                	jle    803d0c <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803d30:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d3a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803d3d:	eb 23                	jmp    803d62 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803d3f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d42:	c1 e0 04             	shl    $0x4,%eax
  803d45:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d4a:	8b 00                	mov    (%eax),%eax
  803d4c:	85 c0                	test   %eax,%eax
  803d4e:	74 0f                	je     803d5f <alloc_block+0x7b>
			found = 1;
  803d50:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803d57:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d5a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803d5d:	eb 09                	jmp    803d68 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d5f:	ff 45 e4             	incl   -0x1c(%ebp)
  803d62:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803d66:	7e d7                	jle    803d3f <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803d68:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803d6c:	0f 85 4e 03 00 00    	jne    8040c0 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803d72:	e8 f7 f2 ff ff       	call   80306e <create_buddy_space>
  803d77:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803d7a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803d7e:	75 0a                	jne    803d8a <alloc_block+0xa6>
  803d80:	b8 00 00 00 00       	mov    $0x0,%eax
  803d85:	e9 0e 04 00 00       	jmp    804198 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803d8a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d8d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803d90:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d93:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803d96:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803d99:	05 00 08 00 00       	add    $0x800,%eax
  803d9e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803da1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803da4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803da7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803daa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803dae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803db1:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803db4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803db7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803dbb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dbe:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803dc1:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803dc5:	75 14                	jne    803ddb <alloc_block+0xf7>
  803dc7:	83 ec 04             	sub    $0x4,%esp
  803dca:	68 68 58 80 00       	push   $0x805868
  803dcf:	6a 5a                	push   $0x5a
  803dd1:	68 8b 58 80 00       	push   $0x80588b
  803dd6:	e8 50 df ff ff       	call   801d2b <_panic>
  803ddb:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803de1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803de4:	89 50 02             	mov    %edx,0x2(%eax)
  803de7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dea:	8b 40 02             	mov    0x2(%eax),%eax
  803ded:	85 c0                	test   %eax,%eax
  803def:	74 0d                	je     803dfe <alloc_block+0x11a>
  803df1:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803df6:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803df9:	89 50 06             	mov    %edx,0x6(%eax)
  803dfc:	eb 08                	jmp    803e06 <alloc_block+0x122>
  803dfe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e01:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803e06:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e09:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803e0e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e11:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e18:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803e1d:	40                   	inc    %eax
  803e1e:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803e23:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803e27:	75 14                	jne    803e3d <alloc_block+0x159>
  803e29:	83 ec 04             	sub    $0x4,%esp
  803e2c:	68 68 58 80 00       	push   $0x805868
  803e31:	6a 5b                	push   $0x5b
  803e33:	68 8b 58 80 00       	push   $0x80588b
  803e38:	e8 ee de ff ff       	call   801d2b <_panic>
  803e3d:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803e43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e46:	89 50 02             	mov    %edx,0x2(%eax)
  803e49:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e4c:	8b 40 02             	mov    0x2(%eax),%eax
  803e4f:	85 c0                	test   %eax,%eax
  803e51:	74 0d                	je     803e60 <alloc_block+0x17c>
  803e53:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803e58:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e5b:	89 50 06             	mov    %edx,0x6(%eax)
  803e5e:	eb 08                	jmp    803e68 <alloc_block+0x184>
  803e60:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e63:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803e68:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e6b:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803e70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e73:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e7a:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803e7f:	40                   	inc    %eax
  803e80:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803e85:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803e8c:	e9 2f 02 00 00       	jmp    8040c0 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803e91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e94:	c1 e0 04             	shl    $0x4,%eax
  803e97:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e9c:	8b 00                	mov    (%eax),%eax
  803e9e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803ea1:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803ea5:	75 14                	jne    803ebb <alloc_block+0x1d7>
  803ea7:	83 ec 04             	sub    $0x4,%esp
  803eaa:	68 a3 58 80 00       	push   $0x8058a3
  803eaf:	6a 62                	push   $0x62
  803eb1:	68 8b 58 80 00       	push   $0x80588b
  803eb6:	e8 70 de ff ff       	call   801d2b <_panic>
  803ebb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ebe:	8b 40 02             	mov    0x2(%eax),%eax
  803ec1:	85 c0                	test   %eax,%eax
  803ec3:	74 11                	je     803ed6 <alloc_block+0x1f2>
  803ec5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ec8:	8b 40 02             	mov    0x2(%eax),%eax
  803ecb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ece:	8b 52 06             	mov    0x6(%edx),%edx
  803ed1:	89 50 06             	mov    %edx,0x6(%eax)
  803ed4:	eb 14                	jmp    803eea <alloc_block+0x206>
  803ed6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed9:	8b 40 06             	mov    0x6(%eax),%eax
  803edc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803edf:	c1 e2 04             	shl    $0x4,%edx
  803ee2:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ee8:	89 02                	mov    %eax,(%edx)
  803eea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eed:	8b 40 06             	mov    0x6(%eax),%eax
  803ef0:	85 c0                	test   %eax,%eax
  803ef2:	74 11                	je     803f05 <alloc_block+0x221>
  803ef4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ef7:	8b 40 06             	mov    0x6(%eax),%eax
  803efa:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803efd:	8b 52 02             	mov    0x2(%edx),%edx
  803f00:	89 50 02             	mov    %edx,0x2(%eax)
  803f03:	eb 14                	jmp    803f19 <alloc_block+0x235>
  803f05:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f08:	8b 40 02             	mov    0x2(%eax),%eax
  803f0b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803f0e:	c1 e2 04             	shl    $0x4,%edx
  803f11:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803f17:	89 02                	mov    %eax,(%edx)
  803f19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f1c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f26:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f30:	c1 e0 04             	shl    $0x4,%eax
  803f33:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f38:	8b 00                	mov    (%eax),%eax
  803f3a:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f40:	c1 e0 04             	shl    $0x4,%eax
  803f43:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f48:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803f4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4d:	48                   	dec    %eax
  803f4e:	ba 01 00 00 00       	mov    $0x1,%edx
  803f53:	88 c1                	mov    %al,%cl
  803f55:	d3 e2                	shl    %cl,%edx
  803f57:	89 d0                	mov    %edx,%eax
  803f59:	89 c2                	mov    %eax,%edx
  803f5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f5e:	31 d0                	xor    %edx,%eax
  803f60:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803f63:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f66:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803f69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f6c:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f6f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f72:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803f74:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f77:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803f7b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f7e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803f82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f85:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f8b:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803f8d:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803f91:	75 14                	jne    803fa7 <alloc_block+0x2c3>
  803f93:	83 ec 04             	sub    $0x4,%esp
  803f96:	68 68 58 80 00       	push   $0x805868
  803f9b:	6a 69                	push   $0x69
  803f9d:	68 8b 58 80 00       	push   $0x80588b
  803fa2:	e8 84 dd ff ff       	call   801d2b <_panic>
  803fa7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803faa:	48                   	dec    %eax
  803fab:	c1 e0 04             	shl    $0x4,%eax
  803fae:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803fb3:	8b 10                	mov    (%eax),%edx
  803fb5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fb8:	89 50 02             	mov    %edx,0x2(%eax)
  803fbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fbe:	8b 40 02             	mov    0x2(%eax),%eax
  803fc1:	85 c0                	test   %eax,%eax
  803fc3:	74 16                	je     803fdb <alloc_block+0x2f7>
  803fc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc8:	48                   	dec    %eax
  803fc9:	c1 e0 04             	shl    $0x4,%eax
  803fcc:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803fd1:	8b 00                	mov    (%eax),%eax
  803fd3:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803fd6:	89 50 06             	mov    %edx,0x6(%eax)
  803fd9:	eb 12                	jmp    803fed <alloc_block+0x309>
  803fdb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fde:	48                   	dec    %eax
  803fdf:	c1 e0 04             	shl    $0x4,%eax
  803fe2:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803fe8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803feb:	89 02                	mov    %eax,(%edx)
  803fed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ff0:	48                   	dec    %eax
  803ff1:	c1 e0 04             	shl    $0x4,%eax
  803ff4:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803ffa:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ffd:	89 02                	mov    %eax,(%edx)
  803fff:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804002:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804009:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80400c:	48                   	dec    %eax
  80400d:	89 c2                	mov    %eax,%edx
  80400f:	c1 e2 04             	shl    $0x4,%edx
  804012:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804018:	8b 12                	mov    (%edx),%edx
  80401a:	42                   	inc    %edx
  80401b:	c1 e0 04             	shl    $0x4,%eax
  80401e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804023:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804025:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804029:	75 14                	jne    80403f <alloc_block+0x35b>
  80402b:	83 ec 04             	sub    $0x4,%esp
  80402e:	68 68 58 80 00       	push   $0x805868
  804033:	6a 6a                	push   $0x6a
  804035:	68 8b 58 80 00       	push   $0x80588b
  80403a:	e8 ec dc ff ff       	call   801d2b <_panic>
  80403f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804042:	48                   	dec    %eax
  804043:	c1 e0 04             	shl    $0x4,%eax
  804046:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80404b:	8b 10                	mov    (%eax),%edx
  80404d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804050:	89 50 02             	mov    %edx,0x2(%eax)
  804053:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804056:	8b 40 02             	mov    0x2(%eax),%eax
  804059:	85 c0                	test   %eax,%eax
  80405b:	74 16                	je     804073 <alloc_block+0x38f>
  80405d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804060:	48                   	dec    %eax
  804061:	c1 e0 04             	shl    $0x4,%eax
  804064:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804069:	8b 00                	mov    (%eax),%eax
  80406b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80406e:	89 50 06             	mov    %edx,0x6(%eax)
  804071:	eb 12                	jmp    804085 <alloc_block+0x3a1>
  804073:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804076:	48                   	dec    %eax
  804077:	c1 e0 04             	shl    $0x4,%eax
  80407a:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804080:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804083:	89 02                	mov    %eax,(%edx)
  804085:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804088:	48                   	dec    %eax
  804089:	c1 e0 04             	shl    $0x4,%eax
  80408c:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804092:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804095:	89 02                	mov    %eax,(%edx)
  804097:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80409a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040a4:	48                   	dec    %eax
  8040a5:	89 c2                	mov    %eax,%edx
  8040a7:	c1 e2 04             	shl    $0x4,%edx
  8040aa:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8040b0:	8b 12                	mov    (%edx),%edx
  8040b2:	42                   	inc    %edx
  8040b3:	c1 e0 04             	shl    $0x4,%eax
  8040b6:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040bb:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8040bd:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8040c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040c3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8040c6:	0f 87 c5 fd ff ff    	ja     803e91 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8040cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040cf:	c1 e0 04             	shl    $0x4,%eax
  8040d2:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040d7:	8b 00                	mov    (%eax),%eax
  8040d9:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8040dc:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8040e0:	75 14                	jne    8040f6 <alloc_block+0x412>
  8040e2:	83 ec 04             	sub    $0x4,%esp
  8040e5:	68 a3 58 80 00       	push   $0x8058a3
  8040ea:	6a 6e                	push   $0x6e
  8040ec:	68 8b 58 80 00       	push   $0x80588b
  8040f1:	e8 35 dc ff ff       	call   801d2b <_panic>
  8040f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040f9:	8b 40 02             	mov    0x2(%eax),%eax
  8040fc:	85 c0                	test   %eax,%eax
  8040fe:	74 11                	je     804111 <alloc_block+0x42d>
  804100:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804103:	8b 40 02             	mov    0x2(%eax),%eax
  804106:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804109:	8b 52 06             	mov    0x6(%edx),%edx
  80410c:	89 50 06             	mov    %edx,0x6(%eax)
  80410f:	eb 14                	jmp    804125 <alloc_block+0x441>
  804111:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804114:	8b 40 06             	mov    0x6(%eax),%eax
  804117:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80411a:	c1 e2 04             	shl    $0x4,%edx
  80411d:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804123:	89 02                	mov    %eax,(%edx)
  804125:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804128:	8b 40 06             	mov    0x6(%eax),%eax
  80412b:	85 c0                	test   %eax,%eax
  80412d:	74 11                	je     804140 <alloc_block+0x45c>
  80412f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804132:	8b 40 06             	mov    0x6(%eax),%eax
  804135:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804138:	8b 52 02             	mov    0x2(%edx),%edx
  80413b:	89 50 02             	mov    %edx,0x2(%eax)
  80413e:	eb 14                	jmp    804154 <alloc_block+0x470>
  804140:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804143:	8b 40 02             	mov    0x2(%eax),%eax
  804146:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804149:	c1 e2 04             	shl    $0x4,%edx
  80414c:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804152:	89 02                	mov    %eax,(%edx)
  804154:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804157:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80415e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804161:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804168:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80416b:	c1 e0 04             	shl    $0x4,%eax
  80416e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804173:	8b 00                	mov    (%eax),%eax
  804175:	8d 50 ff             	lea    -0x1(%eax),%edx
  804178:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80417b:	c1 e0 04             	shl    $0x4,%eax
  80417e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804183:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804185:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804188:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80418c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80418f:	83 c0 0a             	add    $0xa,%eax
  804192:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804195:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804198:	c9                   	leave  
  804199:	c3                   	ret    

0080419a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80419a:	55                   	push   %ebp
  80419b:	89 e5                	mov    %esp,%ebp
  80419d:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8041a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8041a3:	83 e8 0a             	sub    $0xa,%eax
  8041a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8041a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8041af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041b2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8041b6:	e9 1a 01 00 00       	jmp    8042d5 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8041bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041be:	83 c0 0a             	add    $0xa,%eax
  8041c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8041c4:	ff 75 ec             	pushl  -0x14(%ebp)
  8041c7:	e8 e8 fa ff ff       	call   803cb4 <get_block_size>
  8041cc:	83 c4 04             	add    $0x4,%esp
  8041cf:	33 45 f4             	xor    -0xc(%ebp),%eax
  8041d2:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8041d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8041db:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041de:	8a 40 01             	mov    0x1(%eax),%al
  8041e1:	3c 01                	cmp    $0x1,%al
  8041e3:	0f 85 f9 00 00 00    	jne    8042e2 <free_block+0x148>
  8041e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041ec:	8a 10                	mov    (%eax),%dl
  8041ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041f1:	8a 00                	mov    (%eax),%al
  8041f3:	38 c2                	cmp    %al,%dl
  8041f5:	0f 85 e7 00 00 00    	jne    8042e2 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8041fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041fe:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804201:	73 06                	jae    804209 <free_block+0x6f>
  804203:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804206:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804209:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80420d:	75 17                	jne    804226 <free_block+0x8c>
  80420f:	83 ec 04             	sub    $0x4,%esp
  804212:	68 a3 58 80 00       	push   $0x8058a3
  804217:	68 83 00 00 00       	push   $0x83
  80421c:	68 8b 58 80 00       	push   $0x80588b
  804221:	e8 05 db ff ff       	call   801d2b <_panic>
  804226:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804229:	8b 40 02             	mov    0x2(%eax),%eax
  80422c:	85 c0                	test   %eax,%eax
  80422e:	74 11                	je     804241 <free_block+0xa7>
  804230:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804233:	8b 40 02             	mov    0x2(%eax),%eax
  804236:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804239:	8b 52 06             	mov    0x6(%edx),%edx
  80423c:	89 50 06             	mov    %edx,0x6(%eax)
  80423f:	eb 19                	jmp    80425a <free_block+0xc0>
  804241:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804244:	8a 00                	mov    (%eax),%al
  804246:	0f b6 d0             	movzbl %al,%edx
  804249:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80424c:	8b 40 06             	mov    0x6(%eax),%eax
  80424f:	c1 e2 04             	shl    $0x4,%edx
  804252:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804258:	89 02                	mov    %eax,(%edx)
  80425a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80425d:	8b 40 06             	mov    0x6(%eax),%eax
  804260:	85 c0                	test   %eax,%eax
  804262:	74 11                	je     804275 <free_block+0xdb>
  804264:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804267:	8b 40 06             	mov    0x6(%eax),%eax
  80426a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80426d:	8b 52 02             	mov    0x2(%edx),%edx
  804270:	89 50 02             	mov    %edx,0x2(%eax)
  804273:	eb 19                	jmp    80428e <free_block+0xf4>
  804275:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804278:	8a 00                	mov    (%eax),%al
  80427a:	0f b6 d0             	movzbl %al,%edx
  80427d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804280:	8b 40 02             	mov    0x2(%eax),%eax
  804283:	c1 e2 04             	shl    $0x4,%edx
  804286:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80428c:	89 02                	mov    %eax,(%edx)
  80428e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804291:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804298:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80429b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042a5:	8a 00                	mov    (%eax),%al
  8042a7:	0f b6 c0             	movzbl %al,%eax
  8042aa:	89 c2                	mov    %eax,%edx
  8042ac:	c1 e2 04             	shl    $0x4,%edx
  8042af:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042b5:	8b 12                	mov    (%edx),%edx
  8042b7:	4a                   	dec    %edx
  8042b8:	c1 e0 04             	shl    $0x4,%eax
  8042bb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042c0:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8042c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8042c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042cb:	8a 00                	mov    (%eax),%al
  8042cd:	8d 50 01             	lea    0x1(%eax),%edx
  8042d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d3:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8042d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d8:	8a 00                	mov    (%eax),%al
  8042da:	3c 0b                	cmp    $0xb,%al
  8042dc:	0f 86 d9 fe ff ff    	jbe    8041bb <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8042e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042e5:	8a 00                	mov    (%eax),%al
  8042e7:	3c 0b                	cmp    $0xb,%al
  8042e9:	76 1c                	jbe    804307 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8042eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042ee:	83 c0 0a             	add    $0xa,%eax
  8042f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8042f4:	83 ec 0c             	sub    $0xc,%esp
  8042f7:	ff 75 e0             	pushl  -0x20(%ebp)
  8042fa:	e8 b9 ed ff ff       	call   8030b8 <delete_buddy_space>
  8042ff:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804302:	e9 af 00 00 00       	jmp    8043b6 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804307:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80430b:	75 17                	jne    804324 <free_block+0x18a>
  80430d:	83 ec 04             	sub    $0x4,%esp
  804310:	68 68 58 80 00       	push   $0x805868
  804315:	68 8d 00 00 00       	push   $0x8d
  80431a:	68 8b 58 80 00       	push   $0x80588b
  80431f:	e8 07 da ff ff       	call   801d2b <_panic>
  804324:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804327:	8a 00                	mov    (%eax),%al
  804329:	0f b6 c0             	movzbl %al,%eax
  80432c:	c1 e0 04             	shl    $0x4,%eax
  80432f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804334:	8b 10                	mov    (%eax),%edx
  804336:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804339:	89 50 02             	mov    %edx,0x2(%eax)
  80433c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80433f:	8b 40 02             	mov    0x2(%eax),%eax
  804342:	85 c0                	test   %eax,%eax
  804344:	74 1a                	je     804360 <free_block+0x1c6>
  804346:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804349:	8a 00                	mov    (%eax),%al
  80434b:	0f b6 c0             	movzbl %al,%eax
  80434e:	c1 e0 04             	shl    $0x4,%eax
  804351:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804356:	8b 00                	mov    (%eax),%eax
  804358:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80435b:	89 50 06             	mov    %edx,0x6(%eax)
  80435e:	eb 16                	jmp    804376 <free_block+0x1dc>
  804360:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804363:	8a 00                	mov    (%eax),%al
  804365:	0f b6 c0             	movzbl %al,%eax
  804368:	c1 e0 04             	shl    $0x4,%eax
  80436b:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804371:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804374:	89 02                	mov    %eax,(%edx)
  804376:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804379:	8a 00                	mov    (%eax),%al
  80437b:	0f b6 c0             	movzbl %al,%eax
  80437e:	c1 e0 04             	shl    $0x4,%eax
  804381:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804387:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80438a:	89 02                	mov    %eax,(%edx)
  80438c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80438f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804396:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804399:	8a 00                	mov    (%eax),%al
  80439b:	0f b6 c0             	movzbl %al,%eax
  80439e:	89 c2                	mov    %eax,%edx
  8043a0:	c1 e2 04             	shl    $0x4,%edx
  8043a3:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8043a9:	8b 12                	mov    (%edx),%edx
  8043ab:	42                   	inc    %edx
  8043ac:	c1 e0 04             	shl    $0x4,%eax
  8043af:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8043b4:	89 10                	mov    %edx,(%eax)
}
  8043b6:	90                   	nop
  8043b7:	c9                   	leave  
  8043b8:	c3                   	ret    

008043b9 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8043b9:	55                   	push   %ebp
  8043ba:	89 e5                	mov    %esp,%ebp
  8043bc:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8043bf:	83 ec 04             	sub    $0x4,%esp
  8043c2:	68 c4 58 80 00       	push   $0x8058c4
  8043c7:	68 9c 00 00 00       	push   $0x9c
  8043cc:	68 8b 58 80 00       	push   $0x80588b
  8043d1:	e8 55 d9 ff ff       	call   801d2b <_panic>
  8043d6:	66 90                	xchg   %ax,%ax

008043d8 <__udivdi3>:
  8043d8:	55                   	push   %ebp
  8043d9:	57                   	push   %edi
  8043da:	56                   	push   %esi
  8043db:	53                   	push   %ebx
  8043dc:	83 ec 1c             	sub    $0x1c,%esp
  8043df:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8043e3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8043e7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8043eb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8043ef:	89 ca                	mov    %ecx,%edx
  8043f1:	89 f8                	mov    %edi,%eax
  8043f3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8043f7:	85 f6                	test   %esi,%esi
  8043f9:	75 2d                	jne    804428 <__udivdi3+0x50>
  8043fb:	39 cf                	cmp    %ecx,%edi
  8043fd:	77 65                	ja     804464 <__udivdi3+0x8c>
  8043ff:	89 fd                	mov    %edi,%ebp
  804401:	85 ff                	test   %edi,%edi
  804403:	75 0b                	jne    804410 <__udivdi3+0x38>
  804405:	b8 01 00 00 00       	mov    $0x1,%eax
  80440a:	31 d2                	xor    %edx,%edx
  80440c:	f7 f7                	div    %edi
  80440e:	89 c5                	mov    %eax,%ebp
  804410:	31 d2                	xor    %edx,%edx
  804412:	89 c8                	mov    %ecx,%eax
  804414:	f7 f5                	div    %ebp
  804416:	89 c1                	mov    %eax,%ecx
  804418:	89 d8                	mov    %ebx,%eax
  80441a:	f7 f5                	div    %ebp
  80441c:	89 cf                	mov    %ecx,%edi
  80441e:	89 fa                	mov    %edi,%edx
  804420:	83 c4 1c             	add    $0x1c,%esp
  804423:	5b                   	pop    %ebx
  804424:	5e                   	pop    %esi
  804425:	5f                   	pop    %edi
  804426:	5d                   	pop    %ebp
  804427:	c3                   	ret    
  804428:	39 ce                	cmp    %ecx,%esi
  80442a:	77 28                	ja     804454 <__udivdi3+0x7c>
  80442c:	0f bd fe             	bsr    %esi,%edi
  80442f:	83 f7 1f             	xor    $0x1f,%edi
  804432:	75 40                	jne    804474 <__udivdi3+0x9c>
  804434:	39 ce                	cmp    %ecx,%esi
  804436:	72 0a                	jb     804442 <__udivdi3+0x6a>
  804438:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80443c:	0f 87 9e 00 00 00    	ja     8044e0 <__udivdi3+0x108>
  804442:	b8 01 00 00 00       	mov    $0x1,%eax
  804447:	89 fa                	mov    %edi,%edx
  804449:	83 c4 1c             	add    $0x1c,%esp
  80444c:	5b                   	pop    %ebx
  80444d:	5e                   	pop    %esi
  80444e:	5f                   	pop    %edi
  80444f:	5d                   	pop    %ebp
  804450:	c3                   	ret    
  804451:	8d 76 00             	lea    0x0(%esi),%esi
  804454:	31 ff                	xor    %edi,%edi
  804456:	31 c0                	xor    %eax,%eax
  804458:	89 fa                	mov    %edi,%edx
  80445a:	83 c4 1c             	add    $0x1c,%esp
  80445d:	5b                   	pop    %ebx
  80445e:	5e                   	pop    %esi
  80445f:	5f                   	pop    %edi
  804460:	5d                   	pop    %ebp
  804461:	c3                   	ret    
  804462:	66 90                	xchg   %ax,%ax
  804464:	89 d8                	mov    %ebx,%eax
  804466:	f7 f7                	div    %edi
  804468:	31 ff                	xor    %edi,%edi
  80446a:	89 fa                	mov    %edi,%edx
  80446c:	83 c4 1c             	add    $0x1c,%esp
  80446f:	5b                   	pop    %ebx
  804470:	5e                   	pop    %esi
  804471:	5f                   	pop    %edi
  804472:	5d                   	pop    %ebp
  804473:	c3                   	ret    
  804474:	bd 20 00 00 00       	mov    $0x20,%ebp
  804479:	89 eb                	mov    %ebp,%ebx
  80447b:	29 fb                	sub    %edi,%ebx
  80447d:	89 f9                	mov    %edi,%ecx
  80447f:	d3 e6                	shl    %cl,%esi
  804481:	89 c5                	mov    %eax,%ebp
  804483:	88 d9                	mov    %bl,%cl
  804485:	d3 ed                	shr    %cl,%ebp
  804487:	89 e9                	mov    %ebp,%ecx
  804489:	09 f1                	or     %esi,%ecx
  80448b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80448f:	89 f9                	mov    %edi,%ecx
  804491:	d3 e0                	shl    %cl,%eax
  804493:	89 c5                	mov    %eax,%ebp
  804495:	89 d6                	mov    %edx,%esi
  804497:	88 d9                	mov    %bl,%cl
  804499:	d3 ee                	shr    %cl,%esi
  80449b:	89 f9                	mov    %edi,%ecx
  80449d:	d3 e2                	shl    %cl,%edx
  80449f:	8b 44 24 08          	mov    0x8(%esp),%eax
  8044a3:	88 d9                	mov    %bl,%cl
  8044a5:	d3 e8                	shr    %cl,%eax
  8044a7:	09 c2                	or     %eax,%edx
  8044a9:	89 d0                	mov    %edx,%eax
  8044ab:	89 f2                	mov    %esi,%edx
  8044ad:	f7 74 24 0c          	divl   0xc(%esp)
  8044b1:	89 d6                	mov    %edx,%esi
  8044b3:	89 c3                	mov    %eax,%ebx
  8044b5:	f7 e5                	mul    %ebp
  8044b7:	39 d6                	cmp    %edx,%esi
  8044b9:	72 19                	jb     8044d4 <__udivdi3+0xfc>
  8044bb:	74 0b                	je     8044c8 <__udivdi3+0xf0>
  8044bd:	89 d8                	mov    %ebx,%eax
  8044bf:	31 ff                	xor    %edi,%edi
  8044c1:	e9 58 ff ff ff       	jmp    80441e <__udivdi3+0x46>
  8044c6:	66 90                	xchg   %ax,%ax
  8044c8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8044cc:	89 f9                	mov    %edi,%ecx
  8044ce:	d3 e2                	shl    %cl,%edx
  8044d0:	39 c2                	cmp    %eax,%edx
  8044d2:	73 e9                	jae    8044bd <__udivdi3+0xe5>
  8044d4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8044d7:	31 ff                	xor    %edi,%edi
  8044d9:	e9 40 ff ff ff       	jmp    80441e <__udivdi3+0x46>
  8044de:	66 90                	xchg   %ax,%ax
  8044e0:	31 c0                	xor    %eax,%eax
  8044e2:	e9 37 ff ff ff       	jmp    80441e <__udivdi3+0x46>
  8044e7:	90                   	nop

008044e8 <__umoddi3>:
  8044e8:	55                   	push   %ebp
  8044e9:	57                   	push   %edi
  8044ea:	56                   	push   %esi
  8044eb:	53                   	push   %ebx
  8044ec:	83 ec 1c             	sub    $0x1c,%esp
  8044ef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8044f3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8044f7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8044fb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8044ff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804503:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804507:	89 f3                	mov    %esi,%ebx
  804509:	89 fa                	mov    %edi,%edx
  80450b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80450f:	89 34 24             	mov    %esi,(%esp)
  804512:	85 c0                	test   %eax,%eax
  804514:	75 1a                	jne    804530 <__umoddi3+0x48>
  804516:	39 f7                	cmp    %esi,%edi
  804518:	0f 86 a2 00 00 00    	jbe    8045c0 <__umoddi3+0xd8>
  80451e:	89 c8                	mov    %ecx,%eax
  804520:	89 f2                	mov    %esi,%edx
  804522:	f7 f7                	div    %edi
  804524:	89 d0                	mov    %edx,%eax
  804526:	31 d2                	xor    %edx,%edx
  804528:	83 c4 1c             	add    $0x1c,%esp
  80452b:	5b                   	pop    %ebx
  80452c:	5e                   	pop    %esi
  80452d:	5f                   	pop    %edi
  80452e:	5d                   	pop    %ebp
  80452f:	c3                   	ret    
  804530:	39 f0                	cmp    %esi,%eax
  804532:	0f 87 ac 00 00 00    	ja     8045e4 <__umoddi3+0xfc>
  804538:	0f bd e8             	bsr    %eax,%ebp
  80453b:	83 f5 1f             	xor    $0x1f,%ebp
  80453e:	0f 84 ac 00 00 00    	je     8045f0 <__umoddi3+0x108>
  804544:	bf 20 00 00 00       	mov    $0x20,%edi
  804549:	29 ef                	sub    %ebp,%edi
  80454b:	89 fe                	mov    %edi,%esi
  80454d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804551:	89 e9                	mov    %ebp,%ecx
  804553:	d3 e0                	shl    %cl,%eax
  804555:	89 d7                	mov    %edx,%edi
  804557:	89 f1                	mov    %esi,%ecx
  804559:	d3 ef                	shr    %cl,%edi
  80455b:	09 c7                	or     %eax,%edi
  80455d:	89 e9                	mov    %ebp,%ecx
  80455f:	d3 e2                	shl    %cl,%edx
  804561:	89 14 24             	mov    %edx,(%esp)
  804564:	89 d8                	mov    %ebx,%eax
  804566:	d3 e0                	shl    %cl,%eax
  804568:	89 c2                	mov    %eax,%edx
  80456a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80456e:	d3 e0                	shl    %cl,%eax
  804570:	89 44 24 04          	mov    %eax,0x4(%esp)
  804574:	8b 44 24 08          	mov    0x8(%esp),%eax
  804578:	89 f1                	mov    %esi,%ecx
  80457a:	d3 e8                	shr    %cl,%eax
  80457c:	09 d0                	or     %edx,%eax
  80457e:	d3 eb                	shr    %cl,%ebx
  804580:	89 da                	mov    %ebx,%edx
  804582:	f7 f7                	div    %edi
  804584:	89 d3                	mov    %edx,%ebx
  804586:	f7 24 24             	mull   (%esp)
  804589:	89 c6                	mov    %eax,%esi
  80458b:	89 d1                	mov    %edx,%ecx
  80458d:	39 d3                	cmp    %edx,%ebx
  80458f:	0f 82 87 00 00 00    	jb     80461c <__umoddi3+0x134>
  804595:	0f 84 91 00 00 00    	je     80462c <__umoddi3+0x144>
  80459b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80459f:	29 f2                	sub    %esi,%edx
  8045a1:	19 cb                	sbb    %ecx,%ebx
  8045a3:	89 d8                	mov    %ebx,%eax
  8045a5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8045a9:	d3 e0                	shl    %cl,%eax
  8045ab:	89 e9                	mov    %ebp,%ecx
  8045ad:	d3 ea                	shr    %cl,%edx
  8045af:	09 d0                	or     %edx,%eax
  8045b1:	89 e9                	mov    %ebp,%ecx
  8045b3:	d3 eb                	shr    %cl,%ebx
  8045b5:	89 da                	mov    %ebx,%edx
  8045b7:	83 c4 1c             	add    $0x1c,%esp
  8045ba:	5b                   	pop    %ebx
  8045bb:	5e                   	pop    %esi
  8045bc:	5f                   	pop    %edi
  8045bd:	5d                   	pop    %ebp
  8045be:	c3                   	ret    
  8045bf:	90                   	nop
  8045c0:	89 fd                	mov    %edi,%ebp
  8045c2:	85 ff                	test   %edi,%edi
  8045c4:	75 0b                	jne    8045d1 <__umoddi3+0xe9>
  8045c6:	b8 01 00 00 00       	mov    $0x1,%eax
  8045cb:	31 d2                	xor    %edx,%edx
  8045cd:	f7 f7                	div    %edi
  8045cf:	89 c5                	mov    %eax,%ebp
  8045d1:	89 f0                	mov    %esi,%eax
  8045d3:	31 d2                	xor    %edx,%edx
  8045d5:	f7 f5                	div    %ebp
  8045d7:	89 c8                	mov    %ecx,%eax
  8045d9:	f7 f5                	div    %ebp
  8045db:	89 d0                	mov    %edx,%eax
  8045dd:	e9 44 ff ff ff       	jmp    804526 <__umoddi3+0x3e>
  8045e2:	66 90                	xchg   %ax,%ax
  8045e4:	89 c8                	mov    %ecx,%eax
  8045e6:	89 f2                	mov    %esi,%edx
  8045e8:	83 c4 1c             	add    $0x1c,%esp
  8045eb:	5b                   	pop    %ebx
  8045ec:	5e                   	pop    %esi
  8045ed:	5f                   	pop    %edi
  8045ee:	5d                   	pop    %ebp
  8045ef:	c3                   	ret    
  8045f0:	3b 04 24             	cmp    (%esp),%eax
  8045f3:	72 06                	jb     8045fb <__umoddi3+0x113>
  8045f5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8045f9:	77 0f                	ja     80460a <__umoddi3+0x122>
  8045fb:	89 f2                	mov    %esi,%edx
  8045fd:	29 f9                	sub    %edi,%ecx
  8045ff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804603:	89 14 24             	mov    %edx,(%esp)
  804606:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80460a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80460e:	8b 14 24             	mov    (%esp),%edx
  804611:	83 c4 1c             	add    $0x1c,%esp
  804614:	5b                   	pop    %ebx
  804615:	5e                   	pop    %esi
  804616:	5f                   	pop    %edi
  804617:	5d                   	pop    %ebp
  804618:	c3                   	ret    
  804619:	8d 76 00             	lea    0x0(%esi),%esi
  80461c:	2b 04 24             	sub    (%esp),%eax
  80461f:	19 fa                	sbb    %edi,%edx
  804621:	89 d1                	mov    %edx,%ecx
  804623:	89 c6                	mov    %eax,%esi
  804625:	e9 71 ff ff ff       	jmp    80459b <__umoddi3+0xb3>
  80462a:	66 90                	xchg   %ax,%ax
  80462c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804630:	72 ea                	jb     80461c <__umoddi3+0x134>
  804632:	89 d9                	mov    %ebx,%ecx
  804634:	e9 62 ff ff ff       	jmp    80459b <__umoddi3+0xb3>
