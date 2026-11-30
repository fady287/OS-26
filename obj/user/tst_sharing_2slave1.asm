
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
  800067:	e8 69 37 00 00       	call   8037d5 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 ac 37 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 23 30 00 00       	call   8030ea <malloc>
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
  8000df:	e8 f1 36 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  80012c:	e8 f4 1e 00 00       	call   802025 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 e7 36 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 bc 46 80 00       	push   $0x8046bc
  800150:	6a 0c                	push   $0xc
  800152:	e8 ce 1e 00 00       	call   802025 <cprintf_colored>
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
  800174:	e8 5c 36 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  8001b9:	e8 17 36 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  8001ff:	e8 21 1e 00 00       	call   802025 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 14 36 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 c0 47 80 00       	push   $0x8047c0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 f4 1d 00 00       	call   802025 <cprintf_colored>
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
  800270:	e8 eb 38 00 00       	call   803b60 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 38 48 80 00       	push   $0x804838
  80028f:	6a 0c                	push   $0xc
  800291:	e8 8f 1d 00 00       	call   802025 <cprintf_colored>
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
  8002ae:	e8 22 35 00 00       	call   8037d5 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 65 35 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 5f 30 00 00       	call   803330 <free>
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
  8002fc:	e8 1f 35 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 70 48 80 00       	push   $0x804870
  800318:	6a 0c                	push   $0xc
  80031a:	e8 06 1d 00 00       	call   802025 <cprintf_colored>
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
  8003bb:	e8 65 1c 00 00       	call   802025 <cprintf_colored>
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
  8003d8:	e8 83 37 00 00       	call   803b60 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 f8 48 80 00       	push   $0x8048f8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 27 1c 00 00       	call   802025 <cprintf_colored>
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
  80041b:	e8 05 1c 00 00       	call   802025 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 bd 2c 00 00       	call   8030ea <malloc>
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
  800480:	e8 a0 1b 00 00       	call   802025 <cprintf_colored>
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
  800549:	e8 d7 1a 00 00       	call   802025 <cprintf_colored>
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
  800623:	e8 fd 19 00 00       	call   802025 <cprintf_colored>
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
  8006fd:	e8 23 19 00 00       	call   802025 <cprintf_colored>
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
  8007d7:	e8 49 18 00 00       	call   802025 <cprintf_colored>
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
  8008b1:	e8 6f 17 00 00       	call   802025 <cprintf_colored>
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
  80098b:	e8 95 16 00 00       	call   802025 <cprintf_colored>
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
  800a89:	e8 97 15 00 00       	call   802025 <cprintf_colored>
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
  800b87:	e8 99 14 00 00       	call   802025 <cprintf_colored>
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
  800c85:	e8 9b 13 00 00       	call   802025 <cprintf_colored>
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
  800d83:	e8 9d 12 00 00       	call   802025 <cprintf_colored>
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
  800e70:	e8 b0 11 00 00       	call   802025 <cprintf_colored>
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
  800f5d:	e8 c3 10 00 00       	call   802025 <cprintf_colored>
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
  80104a:	e8 d6 0f 00 00       	call   802025 <cprintf_colored>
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
  80106d:	e8 b3 0f 00 00       	call   802025 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 4a 27 00 00       	call   8037d5 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 8a 27 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 24 20 00 00       	call   8030ea <malloc>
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
  8010f7:	e8 29 0f 00 00       	call   802025 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 1c 27 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 58 4a 80 00       	push   $0x804a58
  801121:	6a 0c                	push   $0xc
  801123:	e8 fd 0e 00 00       	call   802025 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 a5 26 00 00       	call   8037d5 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 c8 4a 80 00       	push   $0x804ac8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 d1 0e 00 00       	call   802025 <cprintf_colored>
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
  80117e:	e8 67 1f 00 00       	call   8030ea <malloc>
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
  80122c:	e8 f4 0d 00 00       	call   802025 <cprintf_colored>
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
  801256:	e8 05 29 00 00       	call   803b60 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 70 4b 80 00       	push   $0x804b70
  801275:	6a 0c                	push   $0xc
  801277:	e8 a9 0d 00 00       	call   802025 <cprintf_colored>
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
  801297:	e8 23 16 00 00       	call   8028bf <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 19 25 00 00       	call   8037d5 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 5c 25 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 33 0d 00 00       	call   802025 <cprintf_colored>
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
  801348:	e8 dd 09 00 00       	call   801d2a <_panic>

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
  8013a0:	e8 85 09 00 00       	call   801d2a <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 48 4c 80 00       	push   $0x804c48
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 71 0c 00 00       	call   802025 <cprintf_colored>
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
  8013ea:	e8 36 0c 00 00       	call   802025 <cprintf_colored>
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
  801427:	e8 f9 0b 00 00       	call   802025 <cprintf_colored>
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
  8014a6:	e8 7a 0b 00 00       	call   802025 <cprintf_colored>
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
  801561:	e8 bf 0a 00 00       	call   802025 <cprintf_colored>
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
  801605:	e8 1b 0a 00 00       	call   802025 <cprintf_colored>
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
  801632:	e8 ee 09 00 00       	call   802025 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 d3 21 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ec 4d 80 00       	push   $0x804dec
  801667:	6a 0c                	push   $0xc
  801669:	e8 b7 09 00 00       	call   802025 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 5c 21 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  8016d4:	e8 4c 09 00 00       	call   802025 <cprintf_colored>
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
  8016fb:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170c:	39 c2                	cmp    %eax,%edx
  80170e:	72 14                	jb     801724 <_main+0x36>
			panic("InitialWSError1: Please increase the WS size");
  801710:	83 ec 04             	sub    $0x4,%esp
  801713:	68 b0 4e 80 00       	push   $0x804eb0
  801718:	6a 0f                	push   $0xf
  80171a:	68 dd 4e 80 00       	push   $0x804edd
  80171f:	e8 06 06 00 00       	call   801d2a <_panic>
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
  801732:	e8 7f 22 00 00       	call   8039b6 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	//GET: z then y then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 e6 1f 00 00       	call   803725 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 91 20 00 00       	call   8037d5 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 d4 20 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 f8 4e 80 00       	push   $0x804ef8
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 95 1e 00 00       	call   8035f4 <sget>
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
  801788:	e8 9d 05 00 00       	call   801d2a <_panic>
		expected = 1 ; /*1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 39 20 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  8017ca:	e8 06 20 00 00       	call   8037d5 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 78 4f 80 00       	push   $0x804f78
  8017e0:	6a 29                	push   $0x29
  8017e2:	68 dd 4e 80 00       	push   $0x804edd
  8017e7:	e8 3e 05 00 00       	call   801d2a <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 2f 20 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 16 50 80 00       	push   $0x805016
  8017fe:	6a 2a                	push   $0x2a
  801800:	68 dd 4e 80 00       	push   $0x804edd
  801805:	e8 20 05 00 00       	call   801d2a <_panic>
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
  801835:	e8 05 1f 00 00       	call   80373f <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 e6 1e 00 00       	call   803725 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 91 1f 00 00       	call   8037d5 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 d4 1f 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		y = sget(parentenvID,"y");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 33 50 80 00       	push   $0x805033
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 95 1d 00 00       	call   8035f4 <sget>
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
  80188d:	e8 98 04 00 00       	call   801d2a <_panic>
		expected = 0 ;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 34 1f 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  8018c9:	e8 07 1f 00 00       	call   8037d5 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 38 50 80 00       	push   $0x805038
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 dd 4e 80 00       	push   $0x804edd
  8018e5:	e8 40 04 00 00       	call   801d2a <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 31 1f 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 16 50 80 00       	push   $0x805016
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 dd 4e 80 00       	push   $0x804edd
  801903:	e8 22 04 00 00       	call   801d2a <_panic>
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
  801933:	e8 07 1e 00 00       	call   80373f <sys_unlock_cons>

	if (*y != 20) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 14             	cmp    $0x14,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 d0 50 80 00       	push   $0x8050d0
  80194a:	6a 43                	push   $0x43
  80194c:	68 dd 4e 80 00       	push   $0x804edd
  801951:	e8 d4 03 00 00       	call   801d2a <_panic>

	sys_lock_cons();
  801956:	e8 ca 1d 00 00       	call   803725 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80195b:	e8 75 1e 00 00       	call   8037d5 <sys_calculate_free_frames>
  801960:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801963:	e8 b8 1e 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  801968:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80196b:	83 ec 08             	sub    $0x8,%esp
  80196e:	68 07 51 80 00       	push   $0x805107
  801973:	ff 75 ec             	pushl  -0x14(%ebp)
  801976:	e8 79 1c 00 00       	call   8035f4 <sget>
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
  8019a9:	e8 7c 03 00 00       	call   801d2a <_panic>
		expected = 0 ;
  8019ae:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  8019b5:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8019b8:	e8 18 1e 00 00       	call   8037d5 <sys_calculate_free_frames>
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
  8019e5:	e8 eb 1d 00 00       	call   8037d5 <sys_calculate_free_frames>
  8019ea:	29 c3                	sub    %eax,%ebx
  8019ec:	89 d8                	mov    %ebx,%eax
  8019ee:	83 ec 0c             	sub    $0xc,%esp
  8019f1:	ff 75 d8             	pushl  -0x28(%ebp)
  8019f4:	50                   	push   %eax
  8019f5:	68 38 50 80 00       	push   $0x805038
  8019fa:	6a 4f                	push   $0x4f
  8019fc:	68 dd 4e 80 00       	push   $0x804edd
  801a01:	e8 24 03 00 00       	call   801d2a <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  801a06:	e8 15 1e 00 00       	call   803820 <sys_pf_calculate_allocated_pages>
  801a0b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a0e:	74 14                	je     801a24 <_main+0x336>
  801a10:	83 ec 04             	sub    $0x4,%esp
  801a13:	68 16 50 80 00       	push   $0x805016
  801a18:	6a 50                	push   $0x50
  801a1a:	68 dd 4e 80 00       	push   $0x804edd
  801a1f:	e8 06 03 00 00       	call   801d2a <_panic>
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
  801a4f:	e8 eb 1c 00 00       	call   80373f <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801a54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a57:	8b 00                	mov    (%eax),%eax
  801a59:	83 f8 0a             	cmp    $0xa,%eax
  801a5c:	74 14                	je     801a72 <_main+0x384>
  801a5e:	83 ec 04             	sub    $0x4,%esp
  801a61:	68 d0 50 80 00       	push   $0x8050d0
  801a66:	6a 56                	push   $0x56
  801a68:	68 dd 4e 80 00       	push   $0x804edd
  801a6d:	e8 b8 02 00 00       	call   801d2a <_panic>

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
  801a9c:	e8 89 02 00 00       	call   801d2a <_panic>

	//To indicate that it's completed successfully
	inctst();
  801aa1:	e8 ff 1f 00 00       	call   803aa5 <inctst>

	cprintf_colored(TEXT_green, "Slave1 completed.\n");
  801aa6:	83 ec 08             	sub    $0x8,%esp
  801aa9:	68 09 51 80 00       	push   $0x805109
  801aae:	6a 02                	push   $0x2
  801ab0:	e8 70 05 00 00       	call   802025 <cprintf_colored>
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
  801ad6:	e8 c2 1e 00 00       	call   80399d <sys_getenvindex>
  801adb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801ade:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ae1:	89 d0                	mov    %edx,%eax
  801ae3:	c1 e0 03             	shl    $0x3,%eax
  801ae6:	01 d0                	add    %edx,%eax
  801ae8:	c1 e0 07             	shl    $0x7,%eax
  801aeb:	29 d0                	sub    %edx,%eax
  801aed:	c1 e0 02             	shl    $0x2,%eax
  801af0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801af5:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801afa:	a1 38 62 94 00       	mov    0x946238,%eax
  801aff:	8a 40 10             	mov    0x10(%eax),%al
  801b02:	84 c0                	test   %al,%al
  801b04:	74 0d                	je     801b13 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801b06:	a1 38 62 94 00       	mov    0x946238,%eax
  801b0b:	83 c0 10             	add    $0x10,%eax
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
  801b3b:	0f 84 b7 01 00 00    	je     801cf8 <libmain+0x22e>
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
  801b7f:	e8 19 20 00 00       	call   803b9d <sys_utilities>
  801b84:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b87:	e8 99 1b 00 00       	call   803725 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b8c:	83 ec 0c             	sub    $0xc,%esp
  801b8f:	68 34 51 80 00       	push   $0x805134
  801b94:	e8 5f 04 00 00       	call   801ff8 <cprintf>
  801b99:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b9c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9f:	85 c0                	test   %eax,%eax
  801ba1:	74 58                	je     801bfb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ba3:	e8 13 20 00 00       	call   803bbb <sys_get_optimal_num_faults>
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
  801bde:	e8 ba 1f 00 00       	call   803b9d <sys_utilities>
  801be3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801be6:	83 ec 08             	sub    $0x8,%esp
  801be9:	ff 75 dc             	pushl  -0x24(%ebp)
  801bec:	68 5c 51 80 00       	push   $0x80515c
  801bf1:	e8 02 04 00 00       	call   801ff8 <cprintf>
  801bf6:	83 c4 10             	add    $0x10,%esp
  801bf9:	eb 59                	jmp    801c54 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bfb:	a1 38 62 94 00       	mov    0x946238,%eax
  801c00:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801c06:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0b:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801c11:	83 ec 04             	sub    $0x4,%esp
  801c14:	52                   	push   %edx
  801c15:	50                   	push   %eax
  801c16:	68 80 51 80 00       	push   $0x805180
  801c1b:	e8 d8 03 00 00       	call   801ff8 <cprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801c23:	a1 38 62 94 00       	mov    0x946238,%eax
  801c28:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801c2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801c33:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801c39:	a1 38 62 94 00       	mov    0x946238,%eax
  801c3e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801c44:	51                   	push   %ecx
  801c45:	52                   	push   %edx
  801c46:	50                   	push   %eax
  801c47:	68 a8 51 80 00       	push   $0x8051a8
  801c4c:	e8 a7 03 00 00       	call   801ff8 <cprintf>
  801c51:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801c54:	a1 38 62 94 00       	mov    0x946238,%eax
  801c59:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801c5f:	83 ec 08             	sub    $0x8,%esp
  801c62:	50                   	push   %eax
  801c63:	68 00 52 80 00       	push   $0x805200
  801c68:	e8 8b 03 00 00       	call   801ff8 <cprintf>
  801c6d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	68 14 52 80 00       	push   $0x805214
  801c78:	e8 7b 03 00 00       	call   801ff8 <cprintf>
  801c7d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c80:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c87:	eb 28                	jmp    801cb1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801c89:	a1 38 62 94 00       	mov    0x946238,%eax
  801c8e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c91:	81 c2 74 04 00 00    	add    $0x474,%edx
  801c97:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801c9a:	83 ec 04             	sub    $0x4,%esp
  801c9d:	50                   	push   %eax
  801c9e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ca1:	68 2b 52 80 00       	push   $0x80522b
  801ca6:	e8 4d 03 00 00       	call   801ff8 <cprintf>
  801cab:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801cae:	ff 45 e4             	incl   -0x1c(%ebp)
  801cb1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801cb5:	7e d2                	jle    801c89 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801cb7:	83 ec 0c             	sub    $0xc,%esp
  801cba:	68 3a 52 80 00       	push   $0x80523a
  801cbf:	e8 34 03 00 00       	call   801ff8 <cprintf>
  801cc4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801cc7:	a1 38 62 94 00       	mov    0x946238,%eax
  801ccc:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801cd2:	83 ec 08             	sub    $0x8,%esp
  801cd5:	50                   	push   %eax
  801cd6:	68 3e 52 80 00       	push   $0x80523e
  801cdb:	e8 18 03 00 00       	call   801ff8 <cprintf>
  801ce0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ce3:	83 ec 0c             	sub    $0xc,%esp
  801ce6:	68 34 51 80 00       	push   $0x805134
  801ceb:	e8 08 03 00 00       	call   801ff8 <cprintf>
  801cf0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801cf3:	e8 47 1a 00 00       	call   80373f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801cf8:	e8 1f 00 00 00       	call   801d1c <exit>
}
  801cfd:	90                   	nop
  801cfe:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801d01:	5b                   	pop    %ebx
  801d02:	5e                   	pop    %esi
  801d03:	5f                   	pop    %edi
  801d04:	5d                   	pop    %ebp
  801d05:	c3                   	ret    

00801d06 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801d06:	55                   	push   %ebp
  801d07:	89 e5                	mov    %esp,%ebp
  801d09:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801d0c:	83 ec 0c             	sub    $0xc,%esp
  801d0f:	6a 00                	push   $0x0
  801d11:	e8 53 1c 00 00       	call   803969 <sys_destroy_env>
  801d16:	83 c4 10             	add    $0x10,%esp
}
  801d19:	90                   	nop
  801d1a:	c9                   	leave  
  801d1b:	c3                   	ret    

00801d1c <exit>:

void
exit(void)
{
  801d1c:	55                   	push   %ebp
  801d1d:	89 e5                	mov    %esp,%ebp
  801d1f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801d22:	e8 a8 1c 00 00       	call   8039cf <sys_exit_env>
}
  801d27:	90                   	nop
  801d28:	c9                   	leave  
  801d29:	c3                   	ret    

00801d2a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801d2a:	55                   	push   %ebp
  801d2b:	89 e5                	mov    %esp,%ebp
  801d2d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801d30:	8d 45 10             	lea    0x10(%ebp),%eax
  801d33:	83 c0 04             	add    $0x4,%eax
  801d36:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801d39:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801d3e:	85 c0                	test   %eax,%eax
  801d40:	74 16                	je     801d58 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801d42:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801d47:	83 ec 08             	sub    $0x8,%esp
  801d4a:	50                   	push   %eax
  801d4b:	68 20 53 80 00       	push   $0x805320
  801d50:	e8 a3 02 00 00       	call   801ff8 <cprintf>
  801d55:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d58:	a1 04 60 80 00       	mov    0x806004,%eax
  801d5d:	83 ec 0c             	sub    $0xc,%esp
  801d60:	ff 75 0c             	pushl  0xc(%ebp)
  801d63:	ff 75 08             	pushl  0x8(%ebp)
  801d66:	50                   	push   %eax
  801d67:	68 28 53 80 00       	push   $0x805328
  801d6c:	6a 74                	push   $0x74
  801d6e:	e8 b2 02 00 00       	call   802025 <cprintf_colored>
  801d73:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d76:	8b 45 10             	mov    0x10(%ebp),%eax
  801d79:	83 ec 08             	sub    $0x8,%esp
  801d7c:	ff 75 f4             	pushl  -0xc(%ebp)
  801d7f:	50                   	push   %eax
  801d80:	e8 04 02 00 00       	call   801f89 <vcprintf>
  801d85:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801d88:	83 ec 08             	sub    $0x8,%esp
  801d8b:	6a 00                	push   $0x0
  801d8d:	68 50 53 80 00       	push   $0x805350
  801d92:	e8 f2 01 00 00       	call   801f89 <vcprintf>
  801d97:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801d9a:	e8 7d ff ff ff       	call   801d1c <exit>

	// should not return here
	while (1) ;
  801d9f:	eb fe                	jmp    801d9f <_panic+0x75>

00801da1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801da1:	55                   	push   %ebp
  801da2:	89 e5                	mov    %esp,%ebp
  801da4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801da7:	a1 38 62 94 00       	mov    0x946238,%eax
  801dac:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801db2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db5:	39 c2                	cmp    %eax,%edx
  801db7:	74 14                	je     801dcd <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801db9:	83 ec 04             	sub    $0x4,%esp
  801dbc:	68 54 53 80 00       	push   $0x805354
  801dc1:	6a 26                	push   $0x26
  801dc3:	68 a0 53 80 00       	push   $0x8053a0
  801dc8:	e8 5d ff ff ff       	call   801d2a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801dcd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801dd4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ddb:	e9 c5 00 00 00       	jmp    801ea5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801de0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dea:	8b 45 08             	mov    0x8(%ebp),%eax
  801ded:	01 d0                	add    %edx,%eax
  801def:	8b 00                	mov    (%eax),%eax
  801df1:	85 c0                	test   %eax,%eax
  801df3:	75 08                	jne    801dfd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801df5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801df8:	e9 a5 00 00 00       	jmp    801ea2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801dfd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e04:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801e0b:	eb 69                	jmp    801e76 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801e0d:	a1 38 62 94 00       	mov    0x946238,%eax
  801e12:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e18:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e1b:	89 d0                	mov    %edx,%eax
  801e1d:	01 c0                	add    %eax,%eax
  801e1f:	01 d0                	add    %edx,%eax
  801e21:	c1 e0 03             	shl    $0x3,%eax
  801e24:	01 c8                	add    %ecx,%eax
  801e26:	8a 40 04             	mov    0x4(%eax),%al
  801e29:	84 c0                	test   %al,%al
  801e2b:	75 46                	jne    801e73 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e2d:	a1 38 62 94 00       	mov    0x946238,%eax
  801e32:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e38:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e3b:	89 d0                	mov    %edx,%eax
  801e3d:	01 c0                	add    %eax,%eax
  801e3f:	01 d0                	add    %edx,%eax
  801e41:	c1 e0 03             	shl    $0x3,%eax
  801e44:	01 c8                	add    %ecx,%eax
  801e46:	8b 00                	mov    (%eax),%eax
  801e48:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e4b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e4e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e53:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e58:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e62:	01 c8                	add    %ecx,%eax
  801e64:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e66:	39 c2                	cmp    %eax,%edx
  801e68:	75 09                	jne    801e73 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e6a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e71:	eb 15                	jmp    801e88 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e73:	ff 45 e8             	incl   -0x18(%ebp)
  801e76:	a1 38 62 94 00       	mov    0x946238,%eax
  801e7b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e84:	39 c2                	cmp    %eax,%edx
  801e86:	77 85                	ja     801e0d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801e88:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e8c:	75 14                	jne    801ea2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801e8e:	83 ec 04             	sub    $0x4,%esp
  801e91:	68 ac 53 80 00       	push   $0x8053ac
  801e96:	6a 3a                	push   $0x3a
  801e98:	68 a0 53 80 00       	push   $0x8053a0
  801e9d:	e8 88 fe ff ff       	call   801d2a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801ea2:	ff 45 f0             	incl   -0x10(%ebp)
  801ea5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801eab:	0f 8c 2f ff ff ff    	jl     801de0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801eb1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801eb8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801ebf:	eb 26                	jmp    801ee7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801ec1:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ecc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ecf:	89 d0                	mov    %edx,%eax
  801ed1:	01 c0                	add    %eax,%eax
  801ed3:	01 d0                	add    %edx,%eax
  801ed5:	c1 e0 03             	shl    $0x3,%eax
  801ed8:	01 c8                	add    %ecx,%eax
  801eda:	8a 40 04             	mov    0x4(%eax),%al
  801edd:	3c 01                	cmp    $0x1,%al
  801edf:	75 03                	jne    801ee4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801ee1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ee4:	ff 45 e0             	incl   -0x20(%ebp)
  801ee7:	a1 38 62 94 00       	mov    0x946238,%eax
  801eec:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ef2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef5:	39 c2                	cmp    %eax,%edx
  801ef7:	77 c8                	ja     801ec1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801ef9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801eff:	74 14                	je     801f15 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801f01:	83 ec 04             	sub    $0x4,%esp
  801f04:	68 00 54 80 00       	push   $0x805400
  801f09:	6a 44                	push   $0x44
  801f0b:	68 a0 53 80 00       	push   $0x8053a0
  801f10:	e8 15 fe ff ff       	call   801d2a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801f15:	90                   	nop
  801f16:	c9                   	leave  
  801f17:	c3                   	ret    

00801f18 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801f18:	55                   	push   %ebp
  801f19:	89 e5                	mov    %esp,%ebp
  801f1b:	53                   	push   %ebx
  801f1c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801f1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f22:	8b 00                	mov    (%eax),%eax
  801f24:	8d 48 01             	lea    0x1(%eax),%ecx
  801f27:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f2a:	89 0a                	mov    %ecx,(%edx)
  801f2c:	8b 55 08             	mov    0x8(%ebp),%edx
  801f2f:	88 d1                	mov    %dl,%cl
  801f31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f34:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f3b:	8b 00                	mov    (%eax),%eax
  801f3d:	3d ff 00 00 00       	cmp    $0xff,%eax
  801f42:	75 30                	jne    801f74 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801f44:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f4a:	a0 40 62 94 00       	mov    0x946240,%al
  801f4f:	0f b6 c0             	movzbl %al,%eax
  801f52:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f55:	8b 09                	mov    (%ecx),%ecx
  801f57:	89 cb                	mov    %ecx,%ebx
  801f59:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f5c:	83 c1 08             	add    $0x8,%ecx
  801f5f:	52                   	push   %edx
  801f60:	50                   	push   %eax
  801f61:	53                   	push   %ebx
  801f62:	51                   	push   %ecx
  801f63:	e8 79 17 00 00       	call   8036e1 <sys_cputs>
  801f68:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f6e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f77:	8b 40 04             	mov    0x4(%eax),%eax
  801f7a:	8d 50 01             	lea    0x1(%eax),%edx
  801f7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f80:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f83:	90                   	nop
  801f84:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f87:	c9                   	leave  
  801f88:	c3                   	ret    

00801f89 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801f89:	55                   	push   %ebp
  801f8a:	89 e5                	mov    %esp,%ebp
  801f8c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801f92:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801f99:	00 00 00 
	b.cnt = 0;
  801f9c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801fa3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801fa6:	ff 75 0c             	pushl  0xc(%ebp)
  801fa9:	ff 75 08             	pushl  0x8(%ebp)
  801fac:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fb2:	50                   	push   %eax
  801fb3:	68 18 1f 80 00       	push   $0x801f18
  801fb8:	e8 5a 02 00 00       	call   802217 <vprintfmt>
  801fbd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801fc0:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801fc6:	a0 40 62 94 00       	mov    0x946240,%al
  801fcb:	0f b6 c0             	movzbl %al,%eax
  801fce:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801fd4:	52                   	push   %edx
  801fd5:	50                   	push   %eax
  801fd6:	51                   	push   %ecx
  801fd7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fdd:	83 c0 08             	add    $0x8,%eax
  801fe0:	50                   	push   %eax
  801fe1:	e8 fb 16 00 00       	call   8036e1 <sys_cputs>
  801fe6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801fe9:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801ff0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801ff6:	c9                   	leave  
  801ff7:	c3                   	ret    

00801ff8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801ff8:	55                   	push   %ebp
  801ff9:	89 e5                	mov    %esp,%ebp
  801ffb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801ffe:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  802005:	8d 45 0c             	lea    0xc(%ebp),%eax
  802008:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80200b:	8b 45 08             	mov    0x8(%ebp),%eax
  80200e:	83 ec 08             	sub    $0x8,%esp
  802011:	ff 75 f4             	pushl  -0xc(%ebp)
  802014:	50                   	push   %eax
  802015:	e8 6f ff ff ff       	call   801f89 <vcprintf>
  80201a:	83 c4 10             	add    $0x10,%esp
  80201d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802020:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802023:	c9                   	leave  
  802024:	c3                   	ret    

00802025 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802025:	55                   	push   %ebp
  802026:	89 e5                	mov    %esp,%ebp
  802028:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80202b:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802032:	8b 45 08             	mov    0x8(%ebp),%eax
  802035:	c1 e0 08             	shl    $0x8,%eax
  802038:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  80203d:	8d 45 0c             	lea    0xc(%ebp),%eax
  802040:	83 c0 04             	add    $0x4,%eax
  802043:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802046:	8b 45 0c             	mov    0xc(%ebp),%eax
  802049:	83 ec 08             	sub    $0x8,%esp
  80204c:	ff 75 f4             	pushl  -0xc(%ebp)
  80204f:	50                   	push   %eax
  802050:	e8 34 ff ff ff       	call   801f89 <vcprintf>
  802055:	83 c4 10             	add    $0x10,%esp
  802058:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80205b:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  802062:	07 00 00 

	return cnt;
  802065:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802068:	c9                   	leave  
  802069:	c3                   	ret    

0080206a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80206a:	55                   	push   %ebp
  80206b:	89 e5                	mov    %esp,%ebp
  80206d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802070:	e8 b0 16 00 00       	call   803725 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802075:	8d 45 0c             	lea    0xc(%ebp),%eax
  802078:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80207b:	8b 45 08             	mov    0x8(%ebp),%eax
  80207e:	83 ec 08             	sub    $0x8,%esp
  802081:	ff 75 f4             	pushl  -0xc(%ebp)
  802084:	50                   	push   %eax
  802085:	e8 ff fe ff ff       	call   801f89 <vcprintf>
  80208a:	83 c4 10             	add    $0x10,%esp
  80208d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802090:	e8 aa 16 00 00       	call   80373f <sys_unlock_cons>
	return cnt;
  802095:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802098:	c9                   	leave  
  802099:	c3                   	ret    

0080209a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80209a:	55                   	push   %ebp
  80209b:	89 e5                	mov    %esp,%ebp
  80209d:	53                   	push   %ebx
  80209e:	83 ec 14             	sub    $0x14,%esp
  8020a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8020a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8020aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8020ad:	8b 45 18             	mov    0x18(%ebp),%eax
  8020b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8020b5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020b8:	77 55                	ja     80210f <printnum+0x75>
  8020ba:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020bd:	72 05                	jb     8020c4 <printnum+0x2a>
  8020bf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020c2:	77 4b                	ja     80210f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8020c4:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8020c7:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8020ca:	8b 45 18             	mov    0x18(%ebp),%eax
  8020cd:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d2:	52                   	push   %edx
  8020d3:	50                   	push   %eax
  8020d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8020d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8020da:	e8 f9 22 00 00       	call   8043d8 <__udivdi3>
  8020df:	83 c4 10             	add    $0x10,%esp
  8020e2:	83 ec 04             	sub    $0x4,%esp
  8020e5:	ff 75 20             	pushl  0x20(%ebp)
  8020e8:	53                   	push   %ebx
  8020e9:	ff 75 18             	pushl  0x18(%ebp)
  8020ec:	52                   	push   %edx
  8020ed:	50                   	push   %eax
  8020ee:	ff 75 0c             	pushl  0xc(%ebp)
  8020f1:	ff 75 08             	pushl  0x8(%ebp)
  8020f4:	e8 a1 ff ff ff       	call   80209a <printnum>
  8020f9:	83 c4 20             	add    $0x20,%esp
  8020fc:	eb 1a                	jmp    802118 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8020fe:	83 ec 08             	sub    $0x8,%esp
  802101:	ff 75 0c             	pushl  0xc(%ebp)
  802104:	ff 75 20             	pushl  0x20(%ebp)
  802107:	8b 45 08             	mov    0x8(%ebp),%eax
  80210a:	ff d0                	call   *%eax
  80210c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80210f:	ff 4d 1c             	decl   0x1c(%ebp)
  802112:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802116:	7f e6                	jg     8020fe <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802118:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80211b:	bb 00 00 00 00       	mov    $0x0,%ebx
  802120:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802123:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802126:	53                   	push   %ebx
  802127:	51                   	push   %ecx
  802128:	52                   	push   %edx
  802129:	50                   	push   %eax
  80212a:	e8 b9 23 00 00       	call   8044e8 <__umoddi3>
  80212f:	83 c4 10             	add    $0x10,%esp
  802132:	05 74 56 80 00       	add    $0x805674,%eax
  802137:	8a 00                	mov    (%eax),%al
  802139:	0f be c0             	movsbl %al,%eax
  80213c:	83 ec 08             	sub    $0x8,%esp
  80213f:	ff 75 0c             	pushl  0xc(%ebp)
  802142:	50                   	push   %eax
  802143:	8b 45 08             	mov    0x8(%ebp),%eax
  802146:	ff d0                	call   *%eax
  802148:	83 c4 10             	add    $0x10,%esp
}
  80214b:	90                   	nop
  80214c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80214f:	c9                   	leave  
  802150:	c3                   	ret    

00802151 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802151:	55                   	push   %ebp
  802152:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802154:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802158:	7e 1c                	jle    802176 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80215a:	8b 45 08             	mov    0x8(%ebp),%eax
  80215d:	8b 00                	mov    (%eax),%eax
  80215f:	8d 50 08             	lea    0x8(%eax),%edx
  802162:	8b 45 08             	mov    0x8(%ebp),%eax
  802165:	89 10                	mov    %edx,(%eax)
  802167:	8b 45 08             	mov    0x8(%ebp),%eax
  80216a:	8b 00                	mov    (%eax),%eax
  80216c:	83 e8 08             	sub    $0x8,%eax
  80216f:	8b 50 04             	mov    0x4(%eax),%edx
  802172:	8b 00                	mov    (%eax),%eax
  802174:	eb 40                	jmp    8021b6 <getuint+0x65>
	else if (lflag)
  802176:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80217a:	74 1e                	je     80219a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80217c:	8b 45 08             	mov    0x8(%ebp),%eax
  80217f:	8b 00                	mov    (%eax),%eax
  802181:	8d 50 04             	lea    0x4(%eax),%edx
  802184:	8b 45 08             	mov    0x8(%ebp),%eax
  802187:	89 10                	mov    %edx,(%eax)
  802189:	8b 45 08             	mov    0x8(%ebp),%eax
  80218c:	8b 00                	mov    (%eax),%eax
  80218e:	83 e8 04             	sub    $0x4,%eax
  802191:	8b 00                	mov    (%eax),%eax
  802193:	ba 00 00 00 00       	mov    $0x0,%edx
  802198:	eb 1c                	jmp    8021b6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80219a:	8b 45 08             	mov    0x8(%ebp),%eax
  80219d:	8b 00                	mov    (%eax),%eax
  80219f:	8d 50 04             	lea    0x4(%eax),%edx
  8021a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a5:	89 10                	mov    %edx,(%eax)
  8021a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021aa:	8b 00                	mov    (%eax),%eax
  8021ac:	83 e8 04             	sub    $0x4,%eax
  8021af:	8b 00                	mov    (%eax),%eax
  8021b1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8021b6:	5d                   	pop    %ebp
  8021b7:	c3                   	ret    

008021b8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8021b8:	55                   	push   %ebp
  8021b9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8021bb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8021bf:	7e 1c                	jle    8021dd <getint+0x25>
		return va_arg(*ap, long long);
  8021c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c4:	8b 00                	mov    (%eax),%eax
  8021c6:	8d 50 08             	lea    0x8(%eax),%edx
  8021c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021cc:	89 10                	mov    %edx,(%eax)
  8021ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d1:	8b 00                	mov    (%eax),%eax
  8021d3:	83 e8 08             	sub    $0x8,%eax
  8021d6:	8b 50 04             	mov    0x4(%eax),%edx
  8021d9:	8b 00                	mov    (%eax),%eax
  8021db:	eb 38                	jmp    802215 <getint+0x5d>
	else if (lflag)
  8021dd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021e1:	74 1a                	je     8021fd <getint+0x45>
		return va_arg(*ap, long);
  8021e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e6:	8b 00                	mov    (%eax),%eax
  8021e8:	8d 50 04             	lea    0x4(%eax),%edx
  8021eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ee:	89 10                	mov    %edx,(%eax)
  8021f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f3:	8b 00                	mov    (%eax),%eax
  8021f5:	83 e8 04             	sub    $0x4,%eax
  8021f8:	8b 00                	mov    (%eax),%eax
  8021fa:	99                   	cltd   
  8021fb:	eb 18                	jmp    802215 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8021fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802200:	8b 00                	mov    (%eax),%eax
  802202:	8d 50 04             	lea    0x4(%eax),%edx
  802205:	8b 45 08             	mov    0x8(%ebp),%eax
  802208:	89 10                	mov    %edx,(%eax)
  80220a:	8b 45 08             	mov    0x8(%ebp),%eax
  80220d:	8b 00                	mov    (%eax),%eax
  80220f:	83 e8 04             	sub    $0x4,%eax
  802212:	8b 00                	mov    (%eax),%eax
  802214:	99                   	cltd   
}
  802215:	5d                   	pop    %ebp
  802216:	c3                   	ret    

00802217 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802217:	55                   	push   %ebp
  802218:	89 e5                	mov    %esp,%ebp
  80221a:	56                   	push   %esi
  80221b:	53                   	push   %ebx
  80221c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80221f:	eb 17                	jmp    802238 <vprintfmt+0x21>
			if (ch == '\0')
  802221:	85 db                	test   %ebx,%ebx
  802223:	0f 84 c1 03 00 00    	je     8025ea <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802229:	83 ec 08             	sub    $0x8,%esp
  80222c:	ff 75 0c             	pushl  0xc(%ebp)
  80222f:	53                   	push   %ebx
  802230:	8b 45 08             	mov    0x8(%ebp),%eax
  802233:	ff d0                	call   *%eax
  802235:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802238:	8b 45 10             	mov    0x10(%ebp),%eax
  80223b:	8d 50 01             	lea    0x1(%eax),%edx
  80223e:	89 55 10             	mov    %edx,0x10(%ebp)
  802241:	8a 00                	mov    (%eax),%al
  802243:	0f b6 d8             	movzbl %al,%ebx
  802246:	83 fb 25             	cmp    $0x25,%ebx
  802249:	75 d6                	jne    802221 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80224b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80224f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802256:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80225d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802264:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80226b:	8b 45 10             	mov    0x10(%ebp),%eax
  80226e:	8d 50 01             	lea    0x1(%eax),%edx
  802271:	89 55 10             	mov    %edx,0x10(%ebp)
  802274:	8a 00                	mov    (%eax),%al
  802276:	0f b6 d8             	movzbl %al,%ebx
  802279:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80227c:	83 f8 5b             	cmp    $0x5b,%eax
  80227f:	0f 87 3d 03 00 00    	ja     8025c2 <vprintfmt+0x3ab>
  802285:	8b 04 85 98 56 80 00 	mov    0x805698(,%eax,4),%eax
  80228c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80228e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802292:	eb d7                	jmp    80226b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802294:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802298:	eb d1                	jmp    80226b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80229a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8022a1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022a4:	89 d0                	mov    %edx,%eax
  8022a6:	c1 e0 02             	shl    $0x2,%eax
  8022a9:	01 d0                	add    %edx,%eax
  8022ab:	01 c0                	add    %eax,%eax
  8022ad:	01 d8                	add    %ebx,%eax
  8022af:	83 e8 30             	sub    $0x30,%eax
  8022b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8022b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8022b8:	8a 00                	mov    (%eax),%al
  8022ba:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8022bd:	83 fb 2f             	cmp    $0x2f,%ebx
  8022c0:	7e 3e                	jle    802300 <vprintfmt+0xe9>
  8022c2:	83 fb 39             	cmp    $0x39,%ebx
  8022c5:	7f 39                	jg     802300 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8022c7:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8022ca:	eb d5                	jmp    8022a1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8022cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8022cf:	83 c0 04             	add    $0x4,%eax
  8022d2:	89 45 14             	mov    %eax,0x14(%ebp)
  8022d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8022d8:	83 e8 04             	sub    $0x4,%eax
  8022db:	8b 00                	mov    (%eax),%eax
  8022dd:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8022e0:	eb 1f                	jmp    802301 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8022e2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022e6:	79 83                	jns    80226b <vprintfmt+0x54>
				width = 0;
  8022e8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8022ef:	e9 77 ff ff ff       	jmp    80226b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8022f4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8022fb:	e9 6b ff ff ff       	jmp    80226b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802300:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802301:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802305:	0f 89 60 ff ff ff    	jns    80226b <vprintfmt+0x54>
				width = precision, precision = -1;
  80230b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802311:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802318:	e9 4e ff ff ff       	jmp    80226b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80231d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802320:	e9 46 ff ff ff       	jmp    80226b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802325:	8b 45 14             	mov    0x14(%ebp),%eax
  802328:	83 c0 04             	add    $0x4,%eax
  80232b:	89 45 14             	mov    %eax,0x14(%ebp)
  80232e:	8b 45 14             	mov    0x14(%ebp),%eax
  802331:	83 e8 04             	sub    $0x4,%eax
  802334:	8b 00                	mov    (%eax),%eax
  802336:	83 ec 08             	sub    $0x8,%esp
  802339:	ff 75 0c             	pushl  0xc(%ebp)
  80233c:	50                   	push   %eax
  80233d:	8b 45 08             	mov    0x8(%ebp),%eax
  802340:	ff d0                	call   *%eax
  802342:	83 c4 10             	add    $0x10,%esp
			break;
  802345:	e9 9b 02 00 00       	jmp    8025e5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80234a:	8b 45 14             	mov    0x14(%ebp),%eax
  80234d:	83 c0 04             	add    $0x4,%eax
  802350:	89 45 14             	mov    %eax,0x14(%ebp)
  802353:	8b 45 14             	mov    0x14(%ebp),%eax
  802356:	83 e8 04             	sub    $0x4,%eax
  802359:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80235b:	85 db                	test   %ebx,%ebx
  80235d:	79 02                	jns    802361 <vprintfmt+0x14a>
				err = -err;
  80235f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802361:	83 fb 64             	cmp    $0x64,%ebx
  802364:	7f 0b                	jg     802371 <vprintfmt+0x15a>
  802366:	8b 34 9d e0 54 80 00 	mov    0x8054e0(,%ebx,4),%esi
  80236d:	85 f6                	test   %esi,%esi
  80236f:	75 19                	jne    80238a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802371:	53                   	push   %ebx
  802372:	68 85 56 80 00       	push   $0x805685
  802377:	ff 75 0c             	pushl  0xc(%ebp)
  80237a:	ff 75 08             	pushl  0x8(%ebp)
  80237d:	e8 70 02 00 00       	call   8025f2 <printfmt>
  802382:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802385:	e9 5b 02 00 00       	jmp    8025e5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80238a:	56                   	push   %esi
  80238b:	68 8e 56 80 00       	push   $0x80568e
  802390:	ff 75 0c             	pushl  0xc(%ebp)
  802393:	ff 75 08             	pushl  0x8(%ebp)
  802396:	e8 57 02 00 00       	call   8025f2 <printfmt>
  80239b:	83 c4 10             	add    $0x10,%esp
			break;
  80239e:	e9 42 02 00 00       	jmp    8025e5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8023a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8023a6:	83 c0 04             	add    $0x4,%eax
  8023a9:	89 45 14             	mov    %eax,0x14(%ebp)
  8023ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8023af:	83 e8 04             	sub    $0x4,%eax
  8023b2:	8b 30                	mov    (%eax),%esi
  8023b4:	85 f6                	test   %esi,%esi
  8023b6:	75 05                	jne    8023bd <vprintfmt+0x1a6>
				p = "(null)";
  8023b8:	be 91 56 80 00       	mov    $0x805691,%esi
			if (width > 0 && padc != '-')
  8023bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023c1:	7e 6d                	jle    802430 <vprintfmt+0x219>
  8023c3:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8023c7:	74 67                	je     802430 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8023c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023cc:	83 ec 08             	sub    $0x8,%esp
  8023cf:	50                   	push   %eax
  8023d0:	56                   	push   %esi
  8023d1:	e8 1e 03 00 00       	call   8026f4 <strnlen>
  8023d6:	83 c4 10             	add    $0x10,%esp
  8023d9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8023dc:	eb 16                	jmp    8023f4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8023de:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8023e2:	83 ec 08             	sub    $0x8,%esp
  8023e5:	ff 75 0c             	pushl  0xc(%ebp)
  8023e8:	50                   	push   %eax
  8023e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ec:	ff d0                	call   *%eax
  8023ee:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8023f1:	ff 4d e4             	decl   -0x1c(%ebp)
  8023f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f8:	7f e4                	jg     8023de <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023fa:	eb 34                	jmp    802430 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8023fc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802400:	74 1c                	je     80241e <vprintfmt+0x207>
  802402:	83 fb 1f             	cmp    $0x1f,%ebx
  802405:	7e 05                	jle    80240c <vprintfmt+0x1f5>
  802407:	83 fb 7e             	cmp    $0x7e,%ebx
  80240a:	7e 12                	jle    80241e <vprintfmt+0x207>
					putch('?', putdat);
  80240c:	83 ec 08             	sub    $0x8,%esp
  80240f:	ff 75 0c             	pushl  0xc(%ebp)
  802412:	6a 3f                	push   $0x3f
  802414:	8b 45 08             	mov    0x8(%ebp),%eax
  802417:	ff d0                	call   *%eax
  802419:	83 c4 10             	add    $0x10,%esp
  80241c:	eb 0f                	jmp    80242d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80241e:	83 ec 08             	sub    $0x8,%esp
  802421:	ff 75 0c             	pushl  0xc(%ebp)
  802424:	53                   	push   %ebx
  802425:	8b 45 08             	mov    0x8(%ebp),%eax
  802428:	ff d0                	call   *%eax
  80242a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80242d:	ff 4d e4             	decl   -0x1c(%ebp)
  802430:	89 f0                	mov    %esi,%eax
  802432:	8d 70 01             	lea    0x1(%eax),%esi
  802435:	8a 00                	mov    (%eax),%al
  802437:	0f be d8             	movsbl %al,%ebx
  80243a:	85 db                	test   %ebx,%ebx
  80243c:	74 24                	je     802462 <vprintfmt+0x24b>
  80243e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802442:	78 b8                	js     8023fc <vprintfmt+0x1e5>
  802444:	ff 4d e0             	decl   -0x20(%ebp)
  802447:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80244b:	79 af                	jns    8023fc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80244d:	eb 13                	jmp    802462 <vprintfmt+0x24b>
				putch(' ', putdat);
  80244f:	83 ec 08             	sub    $0x8,%esp
  802452:	ff 75 0c             	pushl  0xc(%ebp)
  802455:	6a 20                	push   $0x20
  802457:	8b 45 08             	mov    0x8(%ebp),%eax
  80245a:	ff d0                	call   *%eax
  80245c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80245f:	ff 4d e4             	decl   -0x1c(%ebp)
  802462:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802466:	7f e7                	jg     80244f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802468:	e9 78 01 00 00       	jmp    8025e5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80246d:	83 ec 08             	sub    $0x8,%esp
  802470:	ff 75 e8             	pushl  -0x18(%ebp)
  802473:	8d 45 14             	lea    0x14(%ebp),%eax
  802476:	50                   	push   %eax
  802477:	e8 3c fd ff ff       	call   8021b8 <getint>
  80247c:	83 c4 10             	add    $0x10,%esp
  80247f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802482:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802485:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802488:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80248b:	85 d2                	test   %edx,%edx
  80248d:	79 23                	jns    8024b2 <vprintfmt+0x29b>
				putch('-', putdat);
  80248f:	83 ec 08             	sub    $0x8,%esp
  802492:	ff 75 0c             	pushl  0xc(%ebp)
  802495:	6a 2d                	push   $0x2d
  802497:	8b 45 08             	mov    0x8(%ebp),%eax
  80249a:	ff d0                	call   *%eax
  80249c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80249f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024a5:	f7 d8                	neg    %eax
  8024a7:	83 d2 00             	adc    $0x0,%edx
  8024aa:	f7 da                	neg    %edx
  8024ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024af:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8024b2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024b9:	e9 bc 00 00 00       	jmp    80257a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8024be:	83 ec 08             	sub    $0x8,%esp
  8024c1:	ff 75 e8             	pushl  -0x18(%ebp)
  8024c4:	8d 45 14             	lea    0x14(%ebp),%eax
  8024c7:	50                   	push   %eax
  8024c8:	e8 84 fc ff ff       	call   802151 <getuint>
  8024cd:	83 c4 10             	add    $0x10,%esp
  8024d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024d3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8024d6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024dd:	e9 98 00 00 00       	jmp    80257a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8024e2:	83 ec 08             	sub    $0x8,%esp
  8024e5:	ff 75 0c             	pushl  0xc(%ebp)
  8024e8:	6a 58                	push   $0x58
  8024ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ed:	ff d0                	call   *%eax
  8024ef:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024f2:	83 ec 08             	sub    $0x8,%esp
  8024f5:	ff 75 0c             	pushl  0xc(%ebp)
  8024f8:	6a 58                	push   $0x58
  8024fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fd:	ff d0                	call   *%eax
  8024ff:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802502:	83 ec 08             	sub    $0x8,%esp
  802505:	ff 75 0c             	pushl  0xc(%ebp)
  802508:	6a 58                	push   $0x58
  80250a:	8b 45 08             	mov    0x8(%ebp),%eax
  80250d:	ff d0                	call   *%eax
  80250f:	83 c4 10             	add    $0x10,%esp
			break;
  802512:	e9 ce 00 00 00       	jmp    8025e5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802517:	83 ec 08             	sub    $0x8,%esp
  80251a:	ff 75 0c             	pushl  0xc(%ebp)
  80251d:	6a 30                	push   $0x30
  80251f:	8b 45 08             	mov    0x8(%ebp),%eax
  802522:	ff d0                	call   *%eax
  802524:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802527:	83 ec 08             	sub    $0x8,%esp
  80252a:	ff 75 0c             	pushl  0xc(%ebp)
  80252d:	6a 78                	push   $0x78
  80252f:	8b 45 08             	mov    0x8(%ebp),%eax
  802532:	ff d0                	call   *%eax
  802534:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802537:	8b 45 14             	mov    0x14(%ebp),%eax
  80253a:	83 c0 04             	add    $0x4,%eax
  80253d:	89 45 14             	mov    %eax,0x14(%ebp)
  802540:	8b 45 14             	mov    0x14(%ebp),%eax
  802543:	83 e8 04             	sub    $0x4,%eax
  802546:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802548:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80254b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802552:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802559:	eb 1f                	jmp    80257a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80255b:	83 ec 08             	sub    $0x8,%esp
  80255e:	ff 75 e8             	pushl  -0x18(%ebp)
  802561:	8d 45 14             	lea    0x14(%ebp),%eax
  802564:	50                   	push   %eax
  802565:	e8 e7 fb ff ff       	call   802151 <getuint>
  80256a:	83 c4 10             	add    $0x10,%esp
  80256d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802570:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802573:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80257a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80257e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802581:	83 ec 04             	sub    $0x4,%esp
  802584:	52                   	push   %edx
  802585:	ff 75 e4             	pushl  -0x1c(%ebp)
  802588:	50                   	push   %eax
  802589:	ff 75 f4             	pushl  -0xc(%ebp)
  80258c:	ff 75 f0             	pushl  -0x10(%ebp)
  80258f:	ff 75 0c             	pushl  0xc(%ebp)
  802592:	ff 75 08             	pushl  0x8(%ebp)
  802595:	e8 00 fb ff ff       	call   80209a <printnum>
  80259a:	83 c4 20             	add    $0x20,%esp
			break;
  80259d:	eb 46                	jmp    8025e5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80259f:	83 ec 08             	sub    $0x8,%esp
  8025a2:	ff 75 0c             	pushl  0xc(%ebp)
  8025a5:	53                   	push   %ebx
  8025a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a9:	ff d0                	call   *%eax
  8025ab:	83 c4 10             	add    $0x10,%esp
			break;
  8025ae:	eb 35                	jmp    8025e5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8025b0:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8025b7:	eb 2c                	jmp    8025e5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8025b9:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8025c0:	eb 23                	jmp    8025e5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8025c2:	83 ec 08             	sub    $0x8,%esp
  8025c5:	ff 75 0c             	pushl  0xc(%ebp)
  8025c8:	6a 25                	push   $0x25
  8025ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cd:	ff d0                	call   *%eax
  8025cf:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8025d2:	ff 4d 10             	decl   0x10(%ebp)
  8025d5:	eb 03                	jmp    8025da <vprintfmt+0x3c3>
  8025d7:	ff 4d 10             	decl   0x10(%ebp)
  8025da:	8b 45 10             	mov    0x10(%ebp),%eax
  8025dd:	48                   	dec    %eax
  8025de:	8a 00                	mov    (%eax),%al
  8025e0:	3c 25                	cmp    $0x25,%al
  8025e2:	75 f3                	jne    8025d7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8025e4:	90                   	nop
		}
	}
  8025e5:	e9 35 fc ff ff       	jmp    80221f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8025ea:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8025eb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025ee:	5b                   	pop    %ebx
  8025ef:	5e                   	pop    %esi
  8025f0:	5d                   	pop    %ebp
  8025f1:	c3                   	ret    

008025f2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8025f2:	55                   	push   %ebp
  8025f3:	89 e5                	mov    %esp,%ebp
  8025f5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8025f8:	8d 45 10             	lea    0x10(%ebp),%eax
  8025fb:	83 c0 04             	add    $0x4,%eax
  8025fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802601:	8b 45 10             	mov    0x10(%ebp),%eax
  802604:	ff 75 f4             	pushl  -0xc(%ebp)
  802607:	50                   	push   %eax
  802608:	ff 75 0c             	pushl  0xc(%ebp)
  80260b:	ff 75 08             	pushl  0x8(%ebp)
  80260e:	e8 04 fc ff ff       	call   802217 <vprintfmt>
  802613:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802616:	90                   	nop
  802617:	c9                   	leave  
  802618:	c3                   	ret    

00802619 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802619:	55                   	push   %ebp
  80261a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80261c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80261f:	8b 40 08             	mov    0x8(%eax),%eax
  802622:	8d 50 01             	lea    0x1(%eax),%edx
  802625:	8b 45 0c             	mov    0xc(%ebp),%eax
  802628:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80262b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80262e:	8b 10                	mov    (%eax),%edx
  802630:	8b 45 0c             	mov    0xc(%ebp),%eax
  802633:	8b 40 04             	mov    0x4(%eax),%eax
  802636:	39 c2                	cmp    %eax,%edx
  802638:	73 12                	jae    80264c <sprintputch+0x33>
		*b->buf++ = ch;
  80263a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263d:	8b 00                	mov    (%eax),%eax
  80263f:	8d 48 01             	lea    0x1(%eax),%ecx
  802642:	8b 55 0c             	mov    0xc(%ebp),%edx
  802645:	89 0a                	mov    %ecx,(%edx)
  802647:	8b 55 08             	mov    0x8(%ebp),%edx
  80264a:	88 10                	mov    %dl,(%eax)
}
  80264c:	90                   	nop
  80264d:	5d                   	pop    %ebp
  80264e:	c3                   	ret    

0080264f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80264f:	55                   	push   %ebp
  802650:	89 e5                	mov    %esp,%ebp
  802652:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802655:	8b 45 08             	mov    0x8(%ebp),%eax
  802658:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80265b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80265e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802661:	8b 45 08             	mov    0x8(%ebp),%eax
  802664:	01 d0                	add    %edx,%eax
  802666:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802669:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802670:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802674:	74 06                	je     80267c <vsnprintf+0x2d>
  802676:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80267a:	7f 07                	jg     802683 <vsnprintf+0x34>
		return -E_INVAL;
  80267c:	b8 03 00 00 00       	mov    $0x3,%eax
  802681:	eb 20                	jmp    8026a3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802683:	ff 75 14             	pushl  0x14(%ebp)
  802686:	ff 75 10             	pushl  0x10(%ebp)
  802689:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80268c:	50                   	push   %eax
  80268d:	68 19 26 80 00       	push   $0x802619
  802692:	e8 80 fb ff ff       	call   802217 <vprintfmt>
  802697:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80269a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8026a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8026a3:	c9                   	leave  
  8026a4:	c3                   	ret    

008026a5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8026a5:	55                   	push   %ebp
  8026a6:	89 e5                	mov    %esp,%ebp
  8026a8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8026ab:	8d 45 10             	lea    0x10(%ebp),%eax
  8026ae:	83 c0 04             	add    $0x4,%eax
  8026b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8026b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8026b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8026ba:	50                   	push   %eax
  8026bb:	ff 75 0c             	pushl  0xc(%ebp)
  8026be:	ff 75 08             	pushl  0x8(%ebp)
  8026c1:	e8 89 ff ff ff       	call   80264f <vsnprintf>
  8026c6:	83 c4 10             	add    $0x10,%esp
  8026c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8026cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
  8026d4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8026d7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026de:	eb 06                	jmp    8026e6 <strlen+0x15>
		n++;
  8026e0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8026e3:	ff 45 08             	incl   0x8(%ebp)
  8026e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e9:	8a 00                	mov    (%eax),%al
  8026eb:	84 c0                	test   %al,%al
  8026ed:	75 f1                	jne    8026e0 <strlen+0xf>
		n++;
	return n;
  8026ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026f2:	c9                   	leave  
  8026f3:	c3                   	ret    

008026f4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8026f4:	55                   	push   %ebp
  8026f5:	89 e5                	mov    %esp,%ebp
  8026f7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026fa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802701:	eb 09                	jmp    80270c <strnlen+0x18>
		n++;
  802703:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802706:	ff 45 08             	incl   0x8(%ebp)
  802709:	ff 4d 0c             	decl   0xc(%ebp)
  80270c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802710:	74 09                	je     80271b <strnlen+0x27>
  802712:	8b 45 08             	mov    0x8(%ebp),%eax
  802715:	8a 00                	mov    (%eax),%al
  802717:	84 c0                	test   %al,%al
  802719:	75 e8                	jne    802703 <strnlen+0xf>
		n++;
	return n;
  80271b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
  802723:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802726:	8b 45 08             	mov    0x8(%ebp),%eax
  802729:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80272c:	90                   	nop
  80272d:	8b 45 08             	mov    0x8(%ebp),%eax
  802730:	8d 50 01             	lea    0x1(%eax),%edx
  802733:	89 55 08             	mov    %edx,0x8(%ebp)
  802736:	8b 55 0c             	mov    0xc(%ebp),%edx
  802739:	8d 4a 01             	lea    0x1(%edx),%ecx
  80273c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80273f:	8a 12                	mov    (%edx),%dl
  802741:	88 10                	mov    %dl,(%eax)
  802743:	8a 00                	mov    (%eax),%al
  802745:	84 c0                	test   %al,%al
  802747:	75 e4                	jne    80272d <strcpy+0xd>
		/* do nothing */;
	return ret;
  802749:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80274c:	c9                   	leave  
  80274d:	c3                   	ret    

0080274e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80274e:	55                   	push   %ebp
  80274f:	89 e5                	mov    %esp,%ebp
  802751:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802754:	8b 45 08             	mov    0x8(%ebp),%eax
  802757:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80275a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802761:	eb 1f                	jmp    802782 <strncpy+0x34>
		*dst++ = *src;
  802763:	8b 45 08             	mov    0x8(%ebp),%eax
  802766:	8d 50 01             	lea    0x1(%eax),%edx
  802769:	89 55 08             	mov    %edx,0x8(%ebp)
  80276c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80276f:	8a 12                	mov    (%edx),%dl
  802771:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802773:	8b 45 0c             	mov    0xc(%ebp),%eax
  802776:	8a 00                	mov    (%eax),%al
  802778:	84 c0                	test   %al,%al
  80277a:	74 03                	je     80277f <strncpy+0x31>
			src++;
  80277c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80277f:	ff 45 fc             	incl   -0x4(%ebp)
  802782:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802785:	3b 45 10             	cmp    0x10(%ebp),%eax
  802788:	72 d9                	jb     802763 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80278a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80278d:	c9                   	leave  
  80278e:	c3                   	ret    

0080278f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80278f:	55                   	push   %ebp
  802790:	89 e5                	mov    %esp,%ebp
  802792:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802795:	8b 45 08             	mov    0x8(%ebp),%eax
  802798:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80279b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80279f:	74 30                	je     8027d1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8027a1:	eb 16                	jmp    8027b9 <strlcpy+0x2a>
			*dst++ = *src++;
  8027a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a6:	8d 50 01             	lea    0x1(%eax),%edx
  8027a9:	89 55 08             	mov    %edx,0x8(%ebp)
  8027ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027af:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027b2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8027b5:	8a 12                	mov    (%edx),%dl
  8027b7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8027b9:	ff 4d 10             	decl   0x10(%ebp)
  8027bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027c0:	74 09                	je     8027cb <strlcpy+0x3c>
  8027c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027c5:	8a 00                	mov    (%eax),%al
  8027c7:	84 c0                	test   %al,%al
  8027c9:	75 d8                	jne    8027a3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8027cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ce:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8027d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8027d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d7:	29 c2                	sub    %eax,%edx
  8027d9:	89 d0                	mov    %edx,%eax
}
  8027db:	c9                   	leave  
  8027dc:	c3                   	ret    

008027dd <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8027dd:	55                   	push   %ebp
  8027de:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8027e0:	eb 06                	jmp    8027e8 <strcmp+0xb>
		p++, q++;
  8027e2:	ff 45 08             	incl   0x8(%ebp)
  8027e5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8027e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027eb:	8a 00                	mov    (%eax),%al
  8027ed:	84 c0                	test   %al,%al
  8027ef:	74 0e                	je     8027ff <strcmp+0x22>
  8027f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f4:	8a 10                	mov    (%eax),%dl
  8027f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f9:	8a 00                	mov    (%eax),%al
  8027fb:	38 c2                	cmp    %al,%dl
  8027fd:	74 e3                	je     8027e2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8027ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802802:	8a 00                	mov    (%eax),%al
  802804:	0f b6 d0             	movzbl %al,%edx
  802807:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280a:	8a 00                	mov    (%eax),%al
  80280c:	0f b6 c0             	movzbl %al,%eax
  80280f:	29 c2                	sub    %eax,%edx
  802811:	89 d0                	mov    %edx,%eax
}
  802813:	5d                   	pop    %ebp
  802814:	c3                   	ret    

00802815 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802815:	55                   	push   %ebp
  802816:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802818:	eb 09                	jmp    802823 <strncmp+0xe>
		n--, p++, q++;
  80281a:	ff 4d 10             	decl   0x10(%ebp)
  80281d:	ff 45 08             	incl   0x8(%ebp)
  802820:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802823:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802827:	74 17                	je     802840 <strncmp+0x2b>
  802829:	8b 45 08             	mov    0x8(%ebp),%eax
  80282c:	8a 00                	mov    (%eax),%al
  80282e:	84 c0                	test   %al,%al
  802830:	74 0e                	je     802840 <strncmp+0x2b>
  802832:	8b 45 08             	mov    0x8(%ebp),%eax
  802835:	8a 10                	mov    (%eax),%dl
  802837:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283a:	8a 00                	mov    (%eax),%al
  80283c:	38 c2                	cmp    %al,%dl
  80283e:	74 da                	je     80281a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802840:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802844:	75 07                	jne    80284d <strncmp+0x38>
		return 0;
  802846:	b8 00 00 00 00       	mov    $0x0,%eax
  80284b:	eb 14                	jmp    802861 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80284d:	8b 45 08             	mov    0x8(%ebp),%eax
  802850:	8a 00                	mov    (%eax),%al
  802852:	0f b6 d0             	movzbl %al,%edx
  802855:	8b 45 0c             	mov    0xc(%ebp),%eax
  802858:	8a 00                	mov    (%eax),%al
  80285a:	0f b6 c0             	movzbl %al,%eax
  80285d:	29 c2                	sub    %eax,%edx
  80285f:	89 d0                	mov    %edx,%eax
}
  802861:	5d                   	pop    %ebp
  802862:	c3                   	ret    

00802863 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802863:	55                   	push   %ebp
  802864:	89 e5                	mov    %esp,%ebp
  802866:	83 ec 04             	sub    $0x4,%esp
  802869:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80286f:	eb 12                	jmp    802883 <strchr+0x20>
		if (*s == c)
  802871:	8b 45 08             	mov    0x8(%ebp),%eax
  802874:	8a 00                	mov    (%eax),%al
  802876:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802879:	75 05                	jne    802880 <strchr+0x1d>
			return (char *) s;
  80287b:	8b 45 08             	mov    0x8(%ebp),%eax
  80287e:	eb 11                	jmp    802891 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802880:	ff 45 08             	incl   0x8(%ebp)
  802883:	8b 45 08             	mov    0x8(%ebp),%eax
  802886:	8a 00                	mov    (%eax),%al
  802888:	84 c0                	test   %al,%al
  80288a:	75 e5                	jne    802871 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80288c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802891:	c9                   	leave  
  802892:	c3                   	ret    

00802893 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
  802896:	83 ec 04             	sub    $0x4,%esp
  802899:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80289f:	eb 0d                	jmp    8028ae <strfind+0x1b>
		if (*s == c)
  8028a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a4:	8a 00                	mov    (%eax),%al
  8028a6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8028a9:	74 0e                	je     8028b9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8028ab:	ff 45 08             	incl   0x8(%ebp)
  8028ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b1:	8a 00                	mov    (%eax),%al
  8028b3:	84 c0                	test   %al,%al
  8028b5:	75 ea                	jne    8028a1 <strfind+0xe>
  8028b7:	eb 01                	jmp    8028ba <strfind+0x27>
		if (*s == c)
			break;
  8028b9:	90                   	nop
	return (char *) s;
  8028ba:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
  8028c2:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8028c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8028cb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028cf:	76 63                	jbe    802934 <memset+0x75>
		uint64 data_block = c;
  8028d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d4:	99                   	cltd   
  8028d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028d8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8028db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028e1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8028e5:	c1 e0 08             	shl    $0x8,%eax
  8028e8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028eb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8028ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028f4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8028f8:	c1 e0 10             	shl    $0x10,%eax
  8028fb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028fe:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802901:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802904:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802907:	89 c2                	mov    %eax,%edx
  802909:	b8 00 00 00 00       	mov    $0x0,%eax
  80290e:	09 45 f0             	or     %eax,-0x10(%ebp)
  802911:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802914:	eb 18                	jmp    80292e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802916:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802919:	8d 41 08             	lea    0x8(%ecx),%eax
  80291c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80291f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802922:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802925:	89 01                	mov    %eax,(%ecx)
  802927:	89 51 04             	mov    %edx,0x4(%ecx)
  80292a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80292e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802932:	77 e2                	ja     802916 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802934:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802938:	74 23                	je     80295d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80293a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80293d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802940:	eb 0e                	jmp    802950 <memset+0x91>
			*p8++ = (uint8)c;
  802942:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802945:	8d 50 01             	lea    0x1(%eax),%edx
  802948:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80294b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80294e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802950:	8b 45 10             	mov    0x10(%ebp),%eax
  802953:	8d 50 ff             	lea    -0x1(%eax),%edx
  802956:	89 55 10             	mov    %edx,0x10(%ebp)
  802959:	85 c0                	test   %eax,%eax
  80295b:	75 e5                	jne    802942 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80295d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802960:	c9                   	leave  
  802961:	c3                   	ret    

00802962 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802962:	55                   	push   %ebp
  802963:	89 e5                	mov    %esp,%ebp
  802965:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802968:	8b 45 0c             	mov    0xc(%ebp),%eax
  80296b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80296e:	8b 45 08             	mov    0x8(%ebp),%eax
  802971:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802974:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802978:	76 24                	jbe    80299e <memcpy+0x3c>
		while(n >= 8){
  80297a:	eb 1c                	jmp    802998 <memcpy+0x36>
			*d64 = *s64;
  80297c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297f:	8b 50 04             	mov    0x4(%eax),%edx
  802982:	8b 00                	mov    (%eax),%eax
  802984:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802987:	89 01                	mov    %eax,(%ecx)
  802989:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80298c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802990:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802994:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802998:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80299c:	77 de                	ja     80297c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80299e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029a2:	74 31                	je     8029d5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8029a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8029aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8029b0:	eb 16                	jmp    8029c8 <memcpy+0x66>
			*d8++ = *s8++;
  8029b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b5:	8d 50 01             	lea    0x1(%eax),%edx
  8029b8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8029bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029be:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029c1:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8029c4:	8a 12                	mov    (%edx),%dl
  8029c6:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8029c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8029cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8029d1:	85 c0                	test   %eax,%eax
  8029d3:	75 dd                	jne    8029b2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8029d5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029d8:	c9                   	leave  
  8029d9:	c3                   	ret    

008029da <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8029da:	55                   	push   %ebp
  8029db:	89 e5                	mov    %esp,%ebp
  8029dd:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8029e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8029e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8029ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ef:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029f2:	73 50                	jae    802a44 <memmove+0x6a>
  8029f4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8029fa:	01 d0                	add    %edx,%eax
  8029fc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029ff:	76 43                	jbe    802a44 <memmove+0x6a>
		s += n;
  802a01:	8b 45 10             	mov    0x10(%ebp),%eax
  802a04:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802a07:	8b 45 10             	mov    0x10(%ebp),%eax
  802a0a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a0d:	eb 10                	jmp    802a1f <memmove+0x45>
			*--d = *--s;
  802a0f:	ff 4d f8             	decl   -0x8(%ebp)
  802a12:	ff 4d fc             	decl   -0x4(%ebp)
  802a15:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a18:	8a 10                	mov    (%eax),%dl
  802a1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802a1f:	8b 45 10             	mov    0x10(%ebp),%eax
  802a22:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a25:	89 55 10             	mov    %edx,0x10(%ebp)
  802a28:	85 c0                	test   %eax,%eax
  802a2a:	75 e3                	jne    802a0f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802a2c:	eb 23                	jmp    802a51 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802a2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a31:	8d 50 01             	lea    0x1(%eax),%edx
  802a34:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a3a:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a3d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802a40:	8a 12                	mov    (%edx),%dl
  802a42:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802a44:	8b 45 10             	mov    0x10(%ebp),%eax
  802a47:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a4a:	89 55 10             	mov    %edx,0x10(%ebp)
  802a4d:	85 c0                	test   %eax,%eax
  802a4f:	75 dd                	jne    802a2e <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a51:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a54:	c9                   	leave  
  802a55:	c3                   	ret    

00802a56 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a56:	55                   	push   %ebp
  802a57:	89 e5                	mov    %esp,%ebp
  802a59:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a62:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a65:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a68:	eb 2a                	jmp    802a94 <memcmp+0x3e>
		if (*s1 != *s2)
  802a6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a6d:	8a 10                	mov    (%eax),%dl
  802a6f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a72:	8a 00                	mov    (%eax),%al
  802a74:	38 c2                	cmp    %al,%dl
  802a76:	74 16                	je     802a8e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a7b:	8a 00                	mov    (%eax),%al
  802a7d:	0f b6 d0             	movzbl %al,%edx
  802a80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a83:	8a 00                	mov    (%eax),%al
  802a85:	0f b6 c0             	movzbl %al,%eax
  802a88:	29 c2                	sub    %eax,%edx
  802a8a:	89 d0                	mov    %edx,%eax
  802a8c:	eb 18                	jmp    802aa6 <memcmp+0x50>
		s1++, s2++;
  802a8e:	ff 45 fc             	incl   -0x4(%ebp)
  802a91:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802a94:	8b 45 10             	mov    0x10(%ebp),%eax
  802a97:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a9a:	89 55 10             	mov    %edx,0x10(%ebp)
  802a9d:	85 c0                	test   %eax,%eax
  802a9f:	75 c9                	jne    802a6a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802aa1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802aa6:	c9                   	leave  
  802aa7:	c3                   	ret    

00802aa8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802aa8:	55                   	push   %ebp
  802aa9:	89 e5                	mov    %esp,%ebp
  802aab:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802aae:	8b 55 08             	mov    0x8(%ebp),%edx
  802ab1:	8b 45 10             	mov    0x10(%ebp),%eax
  802ab4:	01 d0                	add    %edx,%eax
  802ab6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802ab9:	eb 15                	jmp    802ad0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802abb:	8b 45 08             	mov    0x8(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	0f b6 d0             	movzbl %al,%edx
  802ac3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac6:	0f b6 c0             	movzbl %al,%eax
  802ac9:	39 c2                	cmp    %eax,%edx
  802acb:	74 0d                	je     802ada <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802acd:	ff 45 08             	incl   0x8(%ebp)
  802ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802ad6:	72 e3                	jb     802abb <memfind+0x13>
  802ad8:	eb 01                	jmp    802adb <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802ada:	90                   	nop
	return (void *) s;
  802adb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ade:	c9                   	leave  
  802adf:	c3                   	ret    

00802ae0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802ae0:	55                   	push   %ebp
  802ae1:	89 e5                	mov    %esp,%ebp
  802ae3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802ae6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802aed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802af4:	eb 03                	jmp    802af9 <strtol+0x19>
		s++;
  802af6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802af9:	8b 45 08             	mov    0x8(%ebp),%eax
  802afc:	8a 00                	mov    (%eax),%al
  802afe:	3c 20                	cmp    $0x20,%al
  802b00:	74 f4                	je     802af6 <strtol+0x16>
  802b02:	8b 45 08             	mov    0x8(%ebp),%eax
  802b05:	8a 00                	mov    (%eax),%al
  802b07:	3c 09                	cmp    $0x9,%al
  802b09:	74 eb                	je     802af6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0e:	8a 00                	mov    (%eax),%al
  802b10:	3c 2b                	cmp    $0x2b,%al
  802b12:	75 05                	jne    802b19 <strtol+0x39>
		s++;
  802b14:	ff 45 08             	incl   0x8(%ebp)
  802b17:	eb 13                	jmp    802b2c <strtol+0x4c>
	else if (*s == '-')
  802b19:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1c:	8a 00                	mov    (%eax),%al
  802b1e:	3c 2d                	cmp    $0x2d,%al
  802b20:	75 0a                	jne    802b2c <strtol+0x4c>
		s++, neg = 1;
  802b22:	ff 45 08             	incl   0x8(%ebp)
  802b25:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802b2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b30:	74 06                	je     802b38 <strtol+0x58>
  802b32:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802b36:	75 20                	jne    802b58 <strtol+0x78>
  802b38:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3b:	8a 00                	mov    (%eax),%al
  802b3d:	3c 30                	cmp    $0x30,%al
  802b3f:	75 17                	jne    802b58 <strtol+0x78>
  802b41:	8b 45 08             	mov    0x8(%ebp),%eax
  802b44:	40                   	inc    %eax
  802b45:	8a 00                	mov    (%eax),%al
  802b47:	3c 78                	cmp    $0x78,%al
  802b49:	75 0d                	jne    802b58 <strtol+0x78>
		s += 2, base = 16;
  802b4b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b4f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b56:	eb 28                	jmp    802b80 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b5c:	75 15                	jne    802b73 <strtol+0x93>
  802b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b61:	8a 00                	mov    (%eax),%al
  802b63:	3c 30                	cmp    $0x30,%al
  802b65:	75 0c                	jne    802b73 <strtol+0x93>
		s++, base = 8;
  802b67:	ff 45 08             	incl   0x8(%ebp)
  802b6a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b71:	eb 0d                	jmp    802b80 <strtol+0xa0>
	else if (base == 0)
  802b73:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b77:	75 07                	jne    802b80 <strtol+0xa0>
		base = 10;
  802b79:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b80:	8b 45 08             	mov    0x8(%ebp),%eax
  802b83:	8a 00                	mov    (%eax),%al
  802b85:	3c 2f                	cmp    $0x2f,%al
  802b87:	7e 19                	jle    802ba2 <strtol+0xc2>
  802b89:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8c:	8a 00                	mov    (%eax),%al
  802b8e:	3c 39                	cmp    $0x39,%al
  802b90:	7f 10                	jg     802ba2 <strtol+0xc2>
			dig = *s - '0';
  802b92:	8b 45 08             	mov    0x8(%ebp),%eax
  802b95:	8a 00                	mov    (%eax),%al
  802b97:	0f be c0             	movsbl %al,%eax
  802b9a:	83 e8 30             	sub    $0x30,%eax
  802b9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ba0:	eb 42                	jmp    802be4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba5:	8a 00                	mov    (%eax),%al
  802ba7:	3c 60                	cmp    $0x60,%al
  802ba9:	7e 19                	jle    802bc4 <strtol+0xe4>
  802bab:	8b 45 08             	mov    0x8(%ebp),%eax
  802bae:	8a 00                	mov    (%eax),%al
  802bb0:	3c 7a                	cmp    $0x7a,%al
  802bb2:	7f 10                	jg     802bc4 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb7:	8a 00                	mov    (%eax),%al
  802bb9:	0f be c0             	movsbl %al,%eax
  802bbc:	83 e8 57             	sub    $0x57,%eax
  802bbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802bc2:	eb 20                	jmp    802be4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc7:	8a 00                	mov    (%eax),%al
  802bc9:	3c 40                	cmp    $0x40,%al
  802bcb:	7e 39                	jle    802c06 <strtol+0x126>
  802bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd0:	8a 00                	mov    (%eax),%al
  802bd2:	3c 5a                	cmp    $0x5a,%al
  802bd4:	7f 30                	jg     802c06 <strtol+0x126>
			dig = *s - 'A' + 10;
  802bd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd9:	8a 00                	mov    (%eax),%al
  802bdb:	0f be c0             	movsbl %al,%eax
  802bde:	83 e8 37             	sub    $0x37,%eax
  802be1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802be4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be7:	3b 45 10             	cmp    0x10(%ebp),%eax
  802bea:	7d 19                	jge    802c05 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802bec:	ff 45 08             	incl   0x8(%ebp)
  802bef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bf2:	0f af 45 10          	imul   0x10(%ebp),%eax
  802bf6:	89 c2                	mov    %eax,%edx
  802bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfb:	01 d0                	add    %edx,%eax
  802bfd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802c00:	e9 7b ff ff ff       	jmp    802b80 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802c05:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802c06:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c0a:	74 08                	je     802c14 <strtol+0x134>
		*endptr = (char *) s;
  802c0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c0f:	8b 55 08             	mov    0x8(%ebp),%edx
  802c12:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802c14:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c18:	74 07                	je     802c21 <strtol+0x141>
  802c1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c1d:	f7 d8                	neg    %eax
  802c1f:	eb 03                	jmp    802c24 <strtol+0x144>
  802c21:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c24:	c9                   	leave  
  802c25:	c3                   	ret    

00802c26 <ltostr>:

void
ltostr(long value, char *str)
{
  802c26:	55                   	push   %ebp
  802c27:	89 e5                	mov    %esp,%ebp
  802c29:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802c2c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802c33:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802c3a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c3e:	79 13                	jns    802c53 <ltostr+0x2d>
	{
		neg = 1;
  802c40:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c4a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c4d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c50:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c53:	8b 45 08             	mov    0x8(%ebp),%eax
  802c56:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c5b:	99                   	cltd   
  802c5c:	f7 f9                	idiv   %ecx
  802c5e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c64:	8d 50 01             	lea    0x1(%eax),%edx
  802c67:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c6a:	89 c2                	mov    %eax,%edx
  802c6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c6f:	01 d0                	add    %edx,%eax
  802c71:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c74:	83 c2 30             	add    $0x30,%edx
  802c77:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c79:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c7c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c81:	f7 e9                	imul   %ecx
  802c83:	c1 fa 02             	sar    $0x2,%edx
  802c86:	89 c8                	mov    %ecx,%eax
  802c88:	c1 f8 1f             	sar    $0x1f,%eax
  802c8b:	29 c2                	sub    %eax,%edx
  802c8d:	89 d0                	mov    %edx,%eax
  802c8f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802c92:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c96:	75 bb                	jne    802c53 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802c98:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802c9f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ca2:	48                   	dec    %eax
  802ca3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802ca6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802caa:	74 3d                	je     802ce9 <ltostr+0xc3>
		start = 1 ;
  802cac:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802cb3:	eb 34                	jmp    802ce9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802cb5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cbb:	01 d0                	add    %edx,%eax
  802cbd:	8a 00                	mov    (%eax),%al
  802cbf:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802cc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cc8:	01 c2                	add    %eax,%edx
  802cca:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802ccd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cd0:	01 c8                	add    %ecx,%eax
  802cd2:	8a 00                	mov    (%eax),%al
  802cd4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802cd6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cdc:	01 c2                	add    %eax,%edx
  802cde:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ce1:	88 02                	mov    %al,(%edx)
		start++ ;
  802ce3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ce6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ce9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cef:	7c c4                	jl     802cb5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802cf1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802cf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf7:	01 d0                	add    %edx,%eax
  802cf9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802cfc:	90                   	nop
  802cfd:	c9                   	leave  
  802cfe:	c3                   	ret    

00802cff <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802cff:	55                   	push   %ebp
  802d00:	89 e5                	mov    %esp,%ebp
  802d02:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802d05:	ff 75 08             	pushl  0x8(%ebp)
  802d08:	e8 c4 f9 ff ff       	call   8026d1 <strlen>
  802d0d:	83 c4 04             	add    $0x4,%esp
  802d10:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802d13:	ff 75 0c             	pushl  0xc(%ebp)
  802d16:	e8 b6 f9 ff ff       	call   8026d1 <strlen>
  802d1b:	83 c4 04             	add    $0x4,%esp
  802d1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802d21:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802d28:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d2f:	eb 17                	jmp    802d48 <strcconcat+0x49>
		final[s] = str1[s] ;
  802d31:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d34:	8b 45 10             	mov    0x10(%ebp),%eax
  802d37:	01 c2                	add    %eax,%edx
  802d39:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3f:	01 c8                	add    %ecx,%eax
  802d41:	8a 00                	mov    (%eax),%al
  802d43:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802d45:	ff 45 fc             	incl   -0x4(%ebp)
  802d48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d4b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d4e:	7c e1                	jl     802d31 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d50:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d57:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d5e:	eb 1f                	jmp    802d7f <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d60:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d63:	8d 50 01             	lea    0x1(%eax),%edx
  802d66:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d69:	89 c2                	mov    %eax,%edx
  802d6b:	8b 45 10             	mov    0x10(%ebp),%eax
  802d6e:	01 c2                	add    %eax,%edx
  802d70:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d73:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d76:	01 c8                	add    %ecx,%eax
  802d78:	8a 00                	mov    (%eax),%al
  802d7a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d7c:	ff 45 f8             	incl   -0x8(%ebp)
  802d7f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d82:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d85:	7c d9                	jl     802d60 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802d87:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d8a:	8b 45 10             	mov    0x10(%ebp),%eax
  802d8d:	01 d0                	add    %edx,%eax
  802d8f:	c6 00 00             	movb   $0x0,(%eax)
}
  802d92:	90                   	nop
  802d93:	c9                   	leave  
  802d94:	c3                   	ret    

00802d95 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802d95:	55                   	push   %ebp
  802d96:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802d98:	8b 45 14             	mov    0x14(%ebp),%eax
  802d9b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802da1:	8b 45 14             	mov    0x14(%ebp),%eax
  802da4:	8b 00                	mov    (%eax),%eax
  802da6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dad:	8b 45 10             	mov    0x10(%ebp),%eax
  802db0:	01 d0                	add    %edx,%eax
  802db2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802db8:	eb 0c                	jmp    802dc6 <strsplit+0x31>
			*string++ = 0;
  802dba:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbd:	8d 50 01             	lea    0x1(%eax),%edx
  802dc0:	89 55 08             	mov    %edx,0x8(%ebp)
  802dc3:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802dc6:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc9:	8a 00                	mov    (%eax),%al
  802dcb:	84 c0                	test   %al,%al
  802dcd:	74 18                	je     802de7 <strsplit+0x52>
  802dcf:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd2:	8a 00                	mov    (%eax),%al
  802dd4:	0f be c0             	movsbl %al,%eax
  802dd7:	50                   	push   %eax
  802dd8:	ff 75 0c             	pushl  0xc(%ebp)
  802ddb:	e8 83 fa ff ff       	call   802863 <strchr>
  802de0:	83 c4 08             	add    $0x8,%esp
  802de3:	85 c0                	test   %eax,%eax
  802de5:	75 d3                	jne    802dba <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802de7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dea:	8a 00                	mov    (%eax),%al
  802dec:	84 c0                	test   %al,%al
  802dee:	74 5a                	je     802e4a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802df0:	8b 45 14             	mov    0x14(%ebp),%eax
  802df3:	8b 00                	mov    (%eax),%eax
  802df5:	83 f8 0f             	cmp    $0xf,%eax
  802df8:	75 07                	jne    802e01 <strsplit+0x6c>
		{
			return 0;
  802dfa:	b8 00 00 00 00       	mov    $0x0,%eax
  802dff:	eb 66                	jmp    802e67 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802e01:	8b 45 14             	mov    0x14(%ebp),%eax
  802e04:	8b 00                	mov    (%eax),%eax
  802e06:	8d 48 01             	lea    0x1(%eax),%ecx
  802e09:	8b 55 14             	mov    0x14(%ebp),%edx
  802e0c:	89 0a                	mov    %ecx,(%edx)
  802e0e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e15:	8b 45 10             	mov    0x10(%ebp),%eax
  802e18:	01 c2                	add    %eax,%edx
  802e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e1f:	eb 03                	jmp    802e24 <strsplit+0x8f>
			string++;
  802e21:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e24:	8b 45 08             	mov    0x8(%ebp),%eax
  802e27:	8a 00                	mov    (%eax),%al
  802e29:	84 c0                	test   %al,%al
  802e2b:	74 8b                	je     802db8 <strsplit+0x23>
  802e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e30:	8a 00                	mov    (%eax),%al
  802e32:	0f be c0             	movsbl %al,%eax
  802e35:	50                   	push   %eax
  802e36:	ff 75 0c             	pushl  0xc(%ebp)
  802e39:	e8 25 fa ff ff       	call   802863 <strchr>
  802e3e:	83 c4 08             	add    $0x8,%esp
  802e41:	85 c0                	test   %eax,%eax
  802e43:	74 dc                	je     802e21 <strsplit+0x8c>
			string++;
	}
  802e45:	e9 6e ff ff ff       	jmp    802db8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e4a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e4b:	8b 45 14             	mov    0x14(%ebp),%eax
  802e4e:	8b 00                	mov    (%eax),%eax
  802e50:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e57:	8b 45 10             	mov    0x10(%ebp),%eax
  802e5a:	01 d0                	add    %edx,%eax
  802e5c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e62:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e67:	c9                   	leave  
  802e68:	c3                   	ret    

00802e69 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e69:	55                   	push   %ebp
  802e6a:	89 e5                	mov    %esp,%ebp
  802e6c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e72:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e75:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e7c:	eb 4a                	jmp    802ec8 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e7e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e81:	8b 45 08             	mov    0x8(%ebp),%eax
  802e84:	01 c2                	add    %eax,%edx
  802e86:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e89:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e8c:	01 c8                	add    %ecx,%eax
  802e8e:	8a 00                	mov    (%eax),%al
  802e90:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802e92:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e95:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e98:	01 d0                	add    %edx,%eax
  802e9a:	8a 00                	mov    (%eax),%al
  802e9c:	3c 40                	cmp    $0x40,%al
  802e9e:	7e 25                	jle    802ec5 <str2lower+0x5c>
  802ea0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ea3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ea6:	01 d0                	add    %edx,%eax
  802ea8:	8a 00                	mov    (%eax),%al
  802eaa:	3c 5a                	cmp    $0x5a,%al
  802eac:	7f 17                	jg     802ec5 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802eae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb4:	01 d0                	add    %edx,%eax
  802eb6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802eb9:	8b 55 08             	mov    0x8(%ebp),%edx
  802ebc:	01 ca                	add    %ecx,%edx
  802ebe:	8a 12                	mov    (%edx),%dl
  802ec0:	83 c2 20             	add    $0x20,%edx
  802ec3:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802ec5:	ff 45 fc             	incl   -0x4(%ebp)
  802ec8:	ff 75 0c             	pushl  0xc(%ebp)
  802ecb:	e8 01 f8 ff ff       	call   8026d1 <strlen>
  802ed0:	83 c4 04             	add    $0x4,%esp
  802ed3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802ed6:	7f a6                	jg     802e7e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802ed8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802edb:	c9                   	leave  
  802edc:	c3                   	ret    

00802edd <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802edd:	55                   	push   %ebp
  802ede:	89 e5                	mov    %esp,%ebp
  802ee0:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802ee3:	a1 10 60 80 00       	mov    0x806010,%eax
  802ee8:	85 c0                	test   %eax,%eax
  802eea:	74 2d                	je     802f19 <uheap_init+0x3c>
	{
		buddy_init();
  802eec:	e8 38 0d 00 00       	call   803c29 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ef1:	e8 e2 0b 00 00       	call   803ad8 <sys_get_uheap_strategy>
  802ef6:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802efb:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802f02:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802f05:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802f0c:	00 00 80 
		__firstTimeFlag = 0;
  802f0f:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802f16:	00 00 00 
	}
}
  802f19:	90                   	nop
  802f1a:	c9                   	leave  
  802f1b:	c3                   	ret    

00802f1c <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802f1c:	55                   	push   %ebp
  802f1d:	89 e5                	mov    %esp,%ebp
  802f1f:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802f22:	8b 45 08             	mov    0x8(%ebp),%eax
  802f25:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802f28:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f2b:	05 00 00 00 80       	add    $0x80000000,%eax
  802f30:	c1 e8 0c             	shr    $0xc,%eax
  802f33:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802f36:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802f39:	c9                   	leave  
  802f3a:	c3                   	ret    

00802f3b <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802f3b:	55                   	push   %ebp
  802f3c:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f41:	05 00 00 08 00       	add    $0x80000,%eax
  802f46:	c1 e0 0c             	shl    $0xc,%eax
}
  802f49:	5d                   	pop    %ebp
  802f4a:	c3                   	ret    

00802f4b <uremgap>:

void uremgap(uint32 curgap)
{
  802f4b:	55                   	push   %ebp
  802f4c:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f51:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f58:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f5d:	74 1d                	je     802f7c <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f62:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f69:	8b 55 08             	mov    0x8(%ebp),%edx
  802f6c:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802f73:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802f7a:	eb 0f                	jmp    802f8b <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f7f:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f86:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f8e:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f95:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f9a:	74 1d                	je     802fb9 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f9f:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802fa6:	8b 55 08             	mov    0x8(%ebp),%edx
  802fa9:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802fb0:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802fb7:	eb 0f                	jmp    802fc8 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbc:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802fc3:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fcb:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802fd2:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd9:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802fe0:	00 00 00 a0 
}
  802fe4:	90                   	nop
  802fe5:	5d                   	pop    %ebp
  802fe6:	c3                   	ret    

00802fe7 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802fe7:	55                   	push   %ebp
  802fe8:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802fea:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fed:	8b 55 08             	mov    0x8(%ebp),%edx
  802ff0:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802ff7:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802ffe:	75 1a                	jne    80301a <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  803000:	8b 15 08 60 80 00    	mov    0x806008,%edx
  803006:	8b 45 0c             	mov    0xc(%ebp),%eax
  803009:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  803010:	8b 45 0c             	mov    0xc(%ebp),%eax
  803013:	a3 08 60 80 00       	mov    %eax,0x806008
  803018:	eb 21                	jmp    80303b <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80301a:	8b 45 08             	mov    0x8(%ebp),%eax
  80301d:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  803024:	8b 45 0c             	mov    0xc(%ebp),%eax
  803027:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  80302e:	8b 45 08             	mov    0x8(%ebp),%eax
  803031:	8b 55 0c             	mov    0xc(%ebp),%edx
  803034:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80303b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80303e:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803045:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80304a:	74 16                	je     803062 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80304c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80304f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803056:	8b 55 0c             	mov    0xc(%ebp),%edx
  803059:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803060:	eb 08                	jmp    80306a <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803062:	8b 45 0c             	mov    0xc(%ebp),%eax
  803065:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  80306a:	90                   	nop
  80306b:	5d                   	pop    %ebp
  80306c:	c3                   	ret    

0080306d <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80306d:	55                   	push   %ebp
  80306e:	89 e5                	mov    %esp,%ebp
  803070:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803073:	83 ec 0c             	sub    $0xc,%esp
  803076:	68 00 10 00 00       	push   $0x1000
  80307b:	e8 6a 00 00 00       	call   8030ea <malloc>
  803080:	83 c4 10             	add    $0x10,%esp
  803083:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803086:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80308a:	75 07                	jne    803093 <create_buddy_space+0x26>
  80308c:	b8 00 00 00 00       	mov    $0x0,%eax
  803091:	eb 22                	jmp    8030b5 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803093:	83 ec 0c             	sub    $0xc,%esp
  803096:	ff 75 f4             	pushl  -0xc(%ebp)
  803099:	e8 7e fe ff ff       	call   802f1c <ugetindex>
  80309e:	83 c4 10             	add    $0x10,%esp
  8030a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8030a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a7:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  8030ae:	01 00 00 00 
	return va;
  8030b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8030b5:	c9                   	leave  
  8030b6:	c3                   	ret    

008030b7 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8030b7:	55                   	push   %ebp
  8030b8:	89 e5                	mov    %esp,%ebp
  8030ba:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8030bd:	ff 75 08             	pushl  0x8(%ebp)
  8030c0:	e8 57 fe ff ff       	call   802f1c <ugetindex>
  8030c5:	83 c4 04             	add    $0x4,%esp
  8030c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8030cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ce:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  8030d5:	00 00 00 00 
	free(va);
  8030d9:	83 ec 0c             	sub    $0xc,%esp
  8030dc:	ff 75 08             	pushl  0x8(%ebp)
  8030df:	e8 4c 02 00 00       	call   803330 <free>
  8030e4:	83 c4 10             	add    $0x10,%esp
}
  8030e7:	90                   	nop
  8030e8:	c9                   	leave  
  8030e9:	c3                   	ret    

008030ea <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8030ea:	55                   	push   %ebp
  8030eb:	89 e5                	mov    %esp,%ebp
  8030ed:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8030f0:	e8 e8 fd ff ff       	call   802edd <uheap_init>
	if (size == 0) return NULL ;
  8030f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030f9:	75 0a                	jne    803105 <malloc+0x1b>
  8030fb:	b8 00 00 00 00       	mov    $0x0,%eax
  803100:	e9 29 02 00 00       	jmp    80332e <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803105:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80310c:	77 13                	ja     803121 <malloc+0x37>
  80310e:	83 ec 0c             	sub    $0xc,%esp
  803111:	ff 75 08             	pushl  0x8(%ebp)
  803114:	e8 ca 0b 00 00       	call   803ce3 <alloc_block>
  803119:	83 c4 10             	add    $0x10,%esp
  80311c:	e9 0d 02 00 00       	jmp    80332e <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803121:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803128:	76 0a                	jbe    803134 <malloc+0x4a>
  80312a:	b8 00 00 00 00       	mov    $0x0,%eax
  80312f:	e9 fa 01 00 00       	jmp    80332e <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803134:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80313b:	8b 55 08             	mov    0x8(%ebp),%edx
  80313e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803141:	01 d0                	add    %edx,%eax
  803143:	48                   	dec    %eax
  803144:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803147:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80314a:	ba 00 00 00 00       	mov    $0x0,%edx
  80314f:	f7 75 ec             	divl   -0x14(%ebp)
  803152:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803155:	29 d0                	sub    %edx,%eax
  803157:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80315a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803161:	a1 08 60 80 00       	mov    0x806008,%eax
  803166:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803169:	eb 4b                	jmp    8031b6 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80316b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803175:	3b 45 08             	cmp    0x8(%ebp),%eax
  803178:	75 08                	jne    803182 <malloc+0x98>
			mx = cur;
  80317a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803180:	eb 3d                	jmp    8031bf <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803182:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803189:	74 18                	je     8031a3 <malloc+0xb9>
  80318b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80318e:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803195:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803198:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80319f:	39 c2                	cmp    %eax,%edx
  8031a1:	73 06                	jae    8031a9 <malloc+0xbf>
  8031a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8031a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ac:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031b6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8031bd:	75 ac                	jne    80316b <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8031bf:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031c6:	0f 84 a3 00 00 00    	je     80326f <malloc+0x185>
  8031cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031cf:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031d6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031d9:	0f 86 90 00 00 00    	jbe    80326f <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8031df:	83 ec 0c             	sub    $0xc,%esp
  8031e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8031e5:	e8 51 fd ff ff       	call   802f3b <ugetaddr>
  8031ea:	83 c4 10             	add    $0x10,%esp
  8031ed:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8031f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f3:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031fa:	2b 45 08             	sub    0x8(%ebp),%eax
  8031fd:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803200:	8b 45 08             	mov    0x8(%ebp),%eax
  803203:	c1 e8 0c             	shr    $0xc,%eax
  803206:	89 c2                	mov    %eax,%edx
  803208:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320b:	01 d0                	add    %edx,%eax
  80320d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803210:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803213:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80321a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80321d:	83 ec 0c             	sub    $0xc,%esp
  803220:	ff 75 f0             	pushl  -0x10(%ebp)
  803223:	e8 23 fd ff ff       	call   802f4b <uremgap>
  803228:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80322b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322e:	8b 55 08             	mov    0x8(%ebp),%edx
  803231:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  803238:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80323b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80323e:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803245:	83 ec 08             	sub    $0x8,%esp
  803248:	ff 75 dc             	pushl  -0x24(%ebp)
  80324b:	ff 75 d8             	pushl  -0x28(%ebp)
  80324e:	e8 94 fd ff ff       	call   802fe7 <uaddgap>
  803253:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803256:	83 ec 08             	sub    $0x8,%esp
  803259:	ff 75 08             	pushl  0x8(%ebp)
  80325c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80325f:	e8 a9 09 00 00       	call   803c0d <sys_allocate_user_mem>
  803264:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803267:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80326a:	e9 bf 00 00 00       	jmp    80332e <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80326f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803276:	74 51                	je     8032c9 <malloc+0x1df>
  803278:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80327b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803282:	3b 45 08             	cmp    0x8(%ebp),%eax
  803285:	75 42                	jne    8032c9 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803287:	83 ec 0c             	sub    $0xc,%esp
  80328a:	ff 75 f0             	pushl  -0x10(%ebp)
  80328d:	e8 a9 fc ff ff       	call   802f3b <ugetaddr>
  803292:	83 c4 10             	add    $0x10,%esp
  803295:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803298:	83 ec 0c             	sub    $0xc,%esp
  80329b:	ff 75 f0             	pushl  -0x10(%ebp)
  80329e:	e8 a8 fc ff ff       	call   802f4b <uremgap>
  8032a3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8032a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8032ac:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8032b3:	83 ec 08             	sub    $0x8,%esp
  8032b6:	ff 75 08             	pushl  0x8(%ebp)
  8032b9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032bc:	e8 4c 09 00 00       	call   803c0d <sys_allocate_user_mem>
  8032c1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8032c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c7:	eb 65                	jmp    80332e <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8032c9:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032ce:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8032d3:	29 c2                	sub    %eax,%edx
  8032d5:	89 d0                	mov    %edx,%eax
  8032d7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032da:	73 07                	jae    8032e3 <malloc+0x1f9>
  8032dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8032e1:	eb 4b                	jmp    80332e <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8032e3:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032e8:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8032eb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032ee:	83 ec 0c             	sub    $0xc,%esp
  8032f1:	50                   	push   %eax
  8032f2:	e8 25 fc ff ff       	call   802f1c <ugetindex>
  8032f7:	83 c4 10             	add    $0x10,%esp
  8032fa:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8032fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803300:	8b 55 08             	mov    0x8(%ebp),%edx
  803303:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  80330a:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  803310:	8b 45 08             	mov    0x8(%ebp),%eax
  803313:	01 d0                	add    %edx,%eax
  803315:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  80331a:	83 ec 08             	sub    $0x8,%esp
  80331d:	ff 75 08             	pushl  0x8(%ebp)
  803320:	ff 75 d0             	pushl  -0x30(%ebp)
  803323:	e8 e5 08 00 00       	call   803c0d <sys_allocate_user_mem>
  803328:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80332b:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80332e:	c9                   	leave  
  80332f:	c3                   	ret    

00803330 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803330:	55                   	push   %ebp
  803331:	89 e5                	mov    %esp,%ebp
  803333:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803336:	8b 45 08             	mov    0x8(%ebp),%eax
  803339:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80333c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80333f:	85 c0                	test   %eax,%eax
  803341:	0f 89 fd 01 00 00    	jns    803544 <free+0x214>
  803347:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80334c:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80334f:	0f 83 ef 01 00 00    	jae    803544 <free+0x214>
  803355:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803359:	0f 84 e5 01 00 00    	je     803544 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80335f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803362:	50                   	push   %eax
  803363:	e8 b4 fb ff ff       	call   802f1c <ugetindex>
  803368:	83 c4 04             	add    $0x4,%esp
  80336b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80336e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803371:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803378:	85 c0                	test   %eax,%eax
  80337a:	74 13                	je     80338f <free+0x5f>
		free_block(virtual_address);
  80337c:	83 ec 0c             	sub    $0xc,%esp
  80337f:	ff 75 08             	pushl  0x8(%ebp)
  803382:	e8 12 0e 00 00       	call   804199 <free_block>
  803387:	83 c4 10             	add    $0x10,%esp
		return;
  80338a:	e9 b9 01 00 00       	jmp    803548 <free+0x218>
	}
	uint32 size = usz[index];
  80338f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803392:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803399:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80339c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80339f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8033a2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033a9:	a1 08 60 80 00       	mov    0x806008,%eax
  8033ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033b1:	eb 1b                	jmp    8033ce <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8033b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033b9:	73 1e                	jae    8033d9 <free+0xa9>
  8033bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033be:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c4:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8033cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033ce:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8033d5:	75 dc                	jne    8033b3 <free+0x83>
  8033d7:	eb 01                	jmp    8033da <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8033d9:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8033da:	83 ec 08             	sub    $0x8,%esp
  8033dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8033e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8033e3:	e8 ff fb ff ff       	call   802fe7 <uaddgap>
  8033e8:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8033eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ee:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8033f5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8033f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033fb:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803402:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803405:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80340c:	74 55                	je     803463 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80340e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803411:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803418:	c1 e8 0c             	shr    $0xc,%eax
  80341b:	89 c2                	mov    %eax,%edx
  80341d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803420:	01 d0                	add    %edx,%eax
  803422:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803425:	75 3c                	jne    803463 <free+0x133>
			usz[cur] += usz[nxt];
  803427:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80342a:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803434:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80343b:	01 c2                	add    %eax,%edx
  80343d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803440:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803447:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80344a:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803451:	00 00 00 00 
			uremgap(nxt);
  803455:	83 ec 0c             	sub    $0xc,%esp
  803458:	ff 75 dc             	pushl  -0x24(%ebp)
  80345b:	e8 eb fa ff ff       	call   802f4b <uremgap>
  803460:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803463:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80346a:	74 5b                	je     8034c7 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80346c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80346f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803476:	c1 e8 0c             	shr    $0xc,%eax
  803479:	89 c2                	mov    %eax,%edx
  80347b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80347e:	01 d0                	add    %edx,%eax
  803480:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803483:	75 42                	jne    8034c7 <free+0x197>
			usz[prv] += usz[cur];
  803485:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803488:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80348f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803492:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803499:	01 c2                	add    %eax,%edx
  80349b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80349e:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  8034a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034a8:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8034af:	00 00 00 00 
			uremgap(cur);
  8034b3:	83 ec 0c             	sub    $0xc,%esp
  8034b6:	ff 75 e0             	pushl  -0x20(%ebp)
  8034b9:	e8 8d fa ff ff       	call   802f4b <uremgap>
  8034be:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8034c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8034c7:	83 ec 08             	sub    $0x8,%esp
  8034ca:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034cd:	ff 75 ec             	pushl  -0x14(%ebp)
  8034d0:	e8 1c 07 00 00       	call   803bf1 <sys_free_user_mem>
  8034d5:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8034d8:	eb 5c                	jmp    803536 <free+0x206>
		uint32 tmp = ULastGap;
  8034da:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8034df:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8034e2:	83 ec 0c             	sub    $0xc,%esp
  8034e5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034e8:	e8 4e fa ff ff       	call   802f3b <ugetaddr>
  8034ed:	83 c4 10             	add    $0x10,%esp
  8034f0:	89 c2                	mov    %eax,%edx
  8034f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034f5:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8034fc:	01 c2                	add    %eax,%edx
  8034fe:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803503:	39 c2                	cmp    %eax,%edx
  803505:	75 40                	jne    803547 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803507:	83 ec 0c             	sub    $0xc,%esp
  80350a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80350d:	e8 29 fa ff ff       	call   802f3b <ugetaddr>
  803512:	83 c4 10             	add    $0x10,%esp
  803515:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  80351a:	83 ec 0c             	sub    $0xc,%esp
  80351d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803520:	e8 26 fa ff ff       	call   802f4b <uremgap>
  803525:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803528:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80352b:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803532:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803536:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80353b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803540:	75 98                	jne    8034da <free+0x1aa>
  803542:	eb 04                	jmp    803548 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803544:	90                   	nop
  803545:	eb 01                	jmp    803548 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803547:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803548:	c9                   	leave  
  803549:	c3                   	ret    

0080354a <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80354a:	55                   	push   %ebp
  80354b:	89 e5                	mov    %esp,%ebp
  80354d:	83 ec 38             	sub    $0x38,%esp
  803550:	8b 45 10             	mov    0x10(%ebp),%eax
  803553:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803556:	e8 82 f9 ff ff       	call   802edd <uheap_init>
	if (size == 0) return NULL ;
  80355b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80355f:	75 0a                	jne    80356b <smalloc+0x21>
  803561:	b8 00 00 00 00       	mov    $0x0,%eax
  803566:	e9 87 00 00 00       	jmp    8035f2 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80356b:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803572:	8b 55 0c             	mov    0xc(%ebp),%edx
  803575:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803578:	01 d0                	add    %edx,%eax
  80357a:	48                   	dec    %eax
  80357b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80357e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803581:	ba 00 00 00 00       	mov    $0x0,%edx
  803586:	f7 75 f4             	divl   -0xc(%ebp)
  803589:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80358c:	29 d0                	sub    %edx,%eax
  80358e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803591:	83 ec 0c             	sub    $0xc,%esp
  803594:	ff 75 ec             	pushl  -0x14(%ebp)
  803597:	e8 4e fb ff ff       	call   8030ea <malloc>
  80359c:	83 c4 10             	add    $0x10,%esp
  80359f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8035a2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8035a6:	75 07                	jne    8035af <smalloc+0x65>
  8035a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8035ad:	eb 43                	jmp    8035f2 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8035af:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8035b3:	ff 75 e8             	pushl  -0x18(%ebp)
  8035b6:	50                   	push   %eax
  8035b7:	ff 75 0c             	pushl  0xc(%ebp)
  8035ba:	ff 75 08             	pushl  0x8(%ebp)
  8035bd:	e8 eb 02 00 00       	call   8038ad <sys_create_shared_object>
  8035c2:	83 c4 10             	add    $0x10,%esp
  8035c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8035c8:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8035cc:	74 0c                	je     8035da <smalloc+0x90>
  8035ce:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8035d2:	74 06                	je     8035da <smalloc+0x90>
  8035d4:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8035d8:	75 15                	jne    8035ef <smalloc+0xa5>
		free(va);
  8035da:	83 ec 0c             	sub    $0xc,%esp
  8035dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8035e0:	e8 4b fd ff ff       	call   803330 <free>
  8035e5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8035e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8035ed:	eb 03                	jmp    8035f2 <smalloc+0xa8>
	}
	return va;
  8035ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8035f2:	c9                   	leave  
  8035f3:	c3                   	ret    

008035f4 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8035f4:	55                   	push   %ebp
  8035f5:	89 e5                	mov    %esp,%ebp
  8035f7:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8035fa:	e8 de f8 ff ff       	call   802edd <uheap_init>
	//==============================================================
	int size = 0;
  8035ff:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803606:	8b 45 08             	mov    0x8(%ebp),%eax
  803609:	83 ec 04             	sub    $0x4,%esp
  80360c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80360f:	52                   	push   %edx
  803610:	ff 75 0c             	pushl  0xc(%ebp)
  803613:	50                   	push   %eax
  803614:	e8 be 02 00 00       	call   8038d7 <sys_get_share_info>
  803619:	83 c4 10             	add    $0x10,%esp
  80361c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80361f:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803623:	75 07                	jne    80362c <sget+0x38>
  803625:	b8 00 00 00 00       	mov    $0x0,%eax
  80362a:	eb 6b                	jmp    803697 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80362c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803633:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803636:	89 c2                	mov    %eax,%edx
  803638:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80363b:	01 d0                	add    %edx,%eax
  80363d:	48                   	dec    %eax
  80363e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803641:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803644:	ba 00 00 00 00       	mov    $0x0,%edx
  803649:	f7 75 f0             	divl   -0x10(%ebp)
  80364c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80364f:	29 d0                	sub    %edx,%eax
  803651:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803654:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803657:	83 ec 0c             	sub    $0xc,%esp
  80365a:	50                   	push   %eax
  80365b:	e8 8a fa ff ff       	call   8030ea <malloc>
  803660:	83 c4 10             	add    $0x10,%esp
  803663:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803666:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80366a:	75 07                	jne    803673 <sget+0x7f>
  80366c:	b8 00 00 00 00       	mov    $0x0,%eax
  803671:	eb 24                	jmp    803697 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803673:	83 ec 08             	sub    $0x8,%esp
  803676:	ff 75 e8             	pushl  -0x18(%ebp)
  803679:	ff 75 f4             	pushl  -0xc(%ebp)
  80367c:	e8 74 02 00 00       	call   8038f5 <sys_get_shared_object>
  803681:	83 c4 10             	add    $0x10,%esp
  803684:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803687:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80368b:	75 05                	jne    803692 <sget+0x9e>
  80368d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803690:	eb 05                	jmp    803697 <sget+0xa3>
	else return NULL;
  803692:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803697:	c9                   	leave  
  803698:	c3                   	ret    

00803699 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803699:	55                   	push   %ebp
  80369a:	89 e5                	mov    %esp,%ebp
  80369c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80369f:	83 ec 04             	sub    $0x4,%esp
  8036a2:	68 08 58 80 00       	push   $0x805808
  8036a7:	68 0b 01 00 00       	push   $0x10b
  8036ac:	68 2c 58 80 00       	push   $0x80582c
  8036b1:	e8 74 e6 ff ff       	call   801d2a <_panic>

008036b6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8036b6:	55                   	push   %ebp
  8036b7:	89 e5                	mov    %esp,%ebp
  8036b9:	57                   	push   %edi
  8036ba:	56                   	push   %esi
  8036bb:	53                   	push   %ebx
  8036bc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8036bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8036c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036c5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8036c8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8036cb:	8b 7d 18             	mov    0x18(%ebp),%edi
  8036ce:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8036d1:	cd 30                	int    $0x30
  8036d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8036d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8036d9:	83 c4 10             	add    $0x10,%esp
  8036dc:	5b                   	pop    %ebx
  8036dd:	5e                   	pop    %esi
  8036de:	5f                   	pop    %edi
  8036df:	5d                   	pop    %ebp
  8036e0:	c3                   	ret    

008036e1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8036e1:	55                   	push   %ebp
  8036e2:	89 e5                	mov    %esp,%ebp
  8036e4:	83 ec 04             	sub    $0x4,%esp
  8036e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8036ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8036ed:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8036f0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8036f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f7:	6a 00                	push   $0x0
  8036f9:	51                   	push   %ecx
  8036fa:	52                   	push   %edx
  8036fb:	ff 75 0c             	pushl  0xc(%ebp)
  8036fe:	50                   	push   %eax
  8036ff:	6a 00                	push   $0x0
  803701:	e8 b0 ff ff ff       	call   8036b6 <syscall>
  803706:	83 c4 18             	add    $0x18,%esp
}
  803709:	90                   	nop
  80370a:	c9                   	leave  
  80370b:	c3                   	ret    

0080370c <sys_cgetc>:

int
sys_cgetc(void)
{
  80370c:	55                   	push   %ebp
  80370d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80370f:	6a 00                	push   $0x0
  803711:	6a 00                	push   $0x0
  803713:	6a 00                	push   $0x0
  803715:	6a 00                	push   $0x0
  803717:	6a 00                	push   $0x0
  803719:	6a 02                	push   $0x2
  80371b:	e8 96 ff ff ff       	call   8036b6 <syscall>
  803720:	83 c4 18             	add    $0x18,%esp
}
  803723:	c9                   	leave  
  803724:	c3                   	ret    

00803725 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803725:	55                   	push   %ebp
  803726:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803728:	6a 00                	push   $0x0
  80372a:	6a 00                	push   $0x0
  80372c:	6a 00                	push   $0x0
  80372e:	6a 00                	push   $0x0
  803730:	6a 00                	push   $0x0
  803732:	6a 03                	push   $0x3
  803734:	e8 7d ff ff ff       	call   8036b6 <syscall>
  803739:	83 c4 18             	add    $0x18,%esp
}
  80373c:	90                   	nop
  80373d:	c9                   	leave  
  80373e:	c3                   	ret    

0080373f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80373f:	55                   	push   %ebp
  803740:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803742:	6a 00                	push   $0x0
  803744:	6a 00                	push   $0x0
  803746:	6a 00                	push   $0x0
  803748:	6a 00                	push   $0x0
  80374a:	6a 00                	push   $0x0
  80374c:	6a 04                	push   $0x4
  80374e:	e8 63 ff ff ff       	call   8036b6 <syscall>
  803753:	83 c4 18             	add    $0x18,%esp
}
  803756:	90                   	nop
  803757:	c9                   	leave  
  803758:	c3                   	ret    

00803759 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803759:	55                   	push   %ebp
  80375a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80375c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80375f:	8b 45 08             	mov    0x8(%ebp),%eax
  803762:	6a 00                	push   $0x0
  803764:	6a 00                	push   $0x0
  803766:	6a 00                	push   $0x0
  803768:	52                   	push   %edx
  803769:	50                   	push   %eax
  80376a:	6a 08                	push   $0x8
  80376c:	e8 45 ff ff ff       	call   8036b6 <syscall>
  803771:	83 c4 18             	add    $0x18,%esp
}
  803774:	c9                   	leave  
  803775:	c3                   	ret    

00803776 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803776:	55                   	push   %ebp
  803777:	89 e5                	mov    %esp,%ebp
  803779:	56                   	push   %esi
  80377a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80377b:	8b 75 18             	mov    0x18(%ebp),%esi
  80377e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803781:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803784:	8b 55 0c             	mov    0xc(%ebp),%edx
  803787:	8b 45 08             	mov    0x8(%ebp),%eax
  80378a:	56                   	push   %esi
  80378b:	53                   	push   %ebx
  80378c:	51                   	push   %ecx
  80378d:	52                   	push   %edx
  80378e:	50                   	push   %eax
  80378f:	6a 09                	push   $0x9
  803791:	e8 20 ff ff ff       	call   8036b6 <syscall>
  803796:	83 c4 18             	add    $0x18,%esp
}
  803799:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80379c:	5b                   	pop    %ebx
  80379d:	5e                   	pop    %esi
  80379e:	5d                   	pop    %ebp
  80379f:	c3                   	ret    

008037a0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8037a0:	55                   	push   %ebp
  8037a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8037a3:	6a 00                	push   $0x0
  8037a5:	6a 00                	push   $0x0
  8037a7:	6a 00                	push   $0x0
  8037a9:	6a 00                	push   $0x0
  8037ab:	ff 75 08             	pushl  0x8(%ebp)
  8037ae:	6a 0a                	push   $0xa
  8037b0:	e8 01 ff ff ff       	call   8036b6 <syscall>
  8037b5:	83 c4 18             	add    $0x18,%esp
}
  8037b8:	c9                   	leave  
  8037b9:	c3                   	ret    

008037ba <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8037ba:	55                   	push   %ebp
  8037bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8037bd:	6a 00                	push   $0x0
  8037bf:	6a 00                	push   $0x0
  8037c1:	6a 00                	push   $0x0
  8037c3:	ff 75 0c             	pushl  0xc(%ebp)
  8037c6:	ff 75 08             	pushl  0x8(%ebp)
  8037c9:	6a 0b                	push   $0xb
  8037cb:	e8 e6 fe ff ff       	call   8036b6 <syscall>
  8037d0:	83 c4 18             	add    $0x18,%esp
}
  8037d3:	c9                   	leave  
  8037d4:	c3                   	ret    

008037d5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8037d5:	55                   	push   %ebp
  8037d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8037d8:	6a 00                	push   $0x0
  8037da:	6a 00                	push   $0x0
  8037dc:	6a 00                	push   $0x0
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 00                	push   $0x0
  8037e2:	6a 0c                	push   $0xc
  8037e4:	e8 cd fe ff ff       	call   8036b6 <syscall>
  8037e9:	83 c4 18             	add    $0x18,%esp
}
  8037ec:	c9                   	leave  
  8037ed:	c3                   	ret    

008037ee <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8037ee:	55                   	push   %ebp
  8037ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8037f1:	6a 00                	push   $0x0
  8037f3:	6a 00                	push   $0x0
  8037f5:	6a 00                	push   $0x0
  8037f7:	6a 00                	push   $0x0
  8037f9:	6a 00                	push   $0x0
  8037fb:	6a 0d                	push   $0xd
  8037fd:	e8 b4 fe ff ff       	call   8036b6 <syscall>
  803802:	83 c4 18             	add    $0x18,%esp
}
  803805:	c9                   	leave  
  803806:	c3                   	ret    

00803807 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803807:	55                   	push   %ebp
  803808:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80380a:	6a 00                	push   $0x0
  80380c:	6a 00                	push   $0x0
  80380e:	6a 00                	push   $0x0
  803810:	6a 00                	push   $0x0
  803812:	6a 00                	push   $0x0
  803814:	6a 0e                	push   $0xe
  803816:	e8 9b fe ff ff       	call   8036b6 <syscall>
  80381b:	83 c4 18             	add    $0x18,%esp
}
  80381e:	c9                   	leave  
  80381f:	c3                   	ret    

00803820 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803820:	55                   	push   %ebp
  803821:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803823:	6a 00                	push   $0x0
  803825:	6a 00                	push   $0x0
  803827:	6a 00                	push   $0x0
  803829:	6a 00                	push   $0x0
  80382b:	6a 00                	push   $0x0
  80382d:	6a 0f                	push   $0xf
  80382f:	e8 82 fe ff ff       	call   8036b6 <syscall>
  803834:	83 c4 18             	add    $0x18,%esp
}
  803837:	c9                   	leave  
  803838:	c3                   	ret    

00803839 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803839:	55                   	push   %ebp
  80383a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80383c:	6a 00                	push   $0x0
  80383e:	6a 00                	push   $0x0
  803840:	6a 00                	push   $0x0
  803842:	6a 00                	push   $0x0
  803844:	ff 75 08             	pushl  0x8(%ebp)
  803847:	6a 10                	push   $0x10
  803849:	e8 68 fe ff ff       	call   8036b6 <syscall>
  80384e:	83 c4 18             	add    $0x18,%esp
}
  803851:	c9                   	leave  
  803852:	c3                   	ret    

00803853 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803853:	55                   	push   %ebp
  803854:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803856:	6a 00                	push   $0x0
  803858:	6a 00                	push   $0x0
  80385a:	6a 00                	push   $0x0
  80385c:	6a 00                	push   $0x0
  80385e:	6a 00                	push   $0x0
  803860:	6a 11                	push   $0x11
  803862:	e8 4f fe ff ff       	call   8036b6 <syscall>
  803867:	83 c4 18             	add    $0x18,%esp
}
  80386a:	90                   	nop
  80386b:	c9                   	leave  
  80386c:	c3                   	ret    

0080386d <sys_cputc>:

void
sys_cputc(const char c)
{
  80386d:	55                   	push   %ebp
  80386e:	89 e5                	mov    %esp,%ebp
  803870:	83 ec 04             	sub    $0x4,%esp
  803873:	8b 45 08             	mov    0x8(%ebp),%eax
  803876:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803879:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	6a 00                	push   $0x0
  803885:	50                   	push   %eax
  803886:	6a 01                	push   $0x1
  803888:	e8 29 fe ff ff       	call   8036b6 <syscall>
  80388d:	83 c4 18             	add    $0x18,%esp
}
  803890:	90                   	nop
  803891:	c9                   	leave  
  803892:	c3                   	ret    

00803893 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803893:	55                   	push   %ebp
  803894:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 00                	push   $0x0
  80389e:	6a 00                	push   $0x0
  8038a0:	6a 14                	push   $0x14
  8038a2:	e8 0f fe ff ff       	call   8036b6 <syscall>
  8038a7:	83 c4 18             	add    $0x18,%esp
}
  8038aa:	90                   	nop
  8038ab:	c9                   	leave  
  8038ac:	c3                   	ret    

008038ad <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8038ad:	55                   	push   %ebp
  8038ae:	89 e5                	mov    %esp,%ebp
  8038b0:	83 ec 04             	sub    $0x4,%esp
  8038b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8038b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8038b9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8038bc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8038c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8038c3:	6a 00                	push   $0x0
  8038c5:	51                   	push   %ecx
  8038c6:	52                   	push   %edx
  8038c7:	ff 75 0c             	pushl  0xc(%ebp)
  8038ca:	50                   	push   %eax
  8038cb:	6a 15                	push   $0x15
  8038cd:	e8 e4 fd ff ff       	call   8036b6 <syscall>
  8038d2:	83 c4 18             	add    $0x18,%esp
}
  8038d5:	c9                   	leave  
  8038d6:	c3                   	ret    

008038d7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8038d7:	55                   	push   %ebp
  8038d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8038da:	8b 55 10             	mov    0x10(%ebp),%edx
  8038dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 00                	push   $0x0
  8038e4:	52                   	push   %edx
  8038e5:	50                   	push   %eax
  8038e6:	ff 75 08             	pushl  0x8(%ebp)
  8038e9:	6a 16                	push   $0x16
  8038eb:	e8 c6 fd ff ff       	call   8036b6 <syscall>
  8038f0:	83 c4 18             	add    $0x18,%esp
}
  8038f3:	c9                   	leave  
  8038f4:	c3                   	ret    

008038f5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8038f5:	55                   	push   %ebp
  8038f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8038f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8038fe:	6a 00                	push   $0x0
  803900:	6a 00                	push   $0x0
  803902:	6a 00                	push   $0x0
  803904:	52                   	push   %edx
  803905:	50                   	push   %eax
  803906:	6a 17                	push   $0x17
  803908:	e8 a9 fd ff ff       	call   8036b6 <syscall>
  80390d:	83 c4 18             	add    $0x18,%esp
}
  803910:	c9                   	leave  
  803911:	c3                   	ret    

00803912 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803912:	55                   	push   %ebp
  803913:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803915:	8b 55 0c             	mov    0xc(%ebp),%edx
  803918:	8b 45 08             	mov    0x8(%ebp),%eax
  80391b:	6a 00                	push   $0x0
  80391d:	6a 00                	push   $0x0
  80391f:	6a 00                	push   $0x0
  803921:	52                   	push   %edx
  803922:	50                   	push   %eax
  803923:	6a 18                	push   $0x18
  803925:	e8 8c fd ff ff       	call   8036b6 <syscall>
  80392a:	83 c4 18             	add    $0x18,%esp
}
  80392d:	c9                   	leave  
  80392e:	c3                   	ret    

0080392f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80392f:	55                   	push   %ebp
  803930:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803932:	8b 45 08             	mov    0x8(%ebp),%eax
  803935:	6a 00                	push   $0x0
  803937:	ff 75 14             	pushl  0x14(%ebp)
  80393a:	ff 75 10             	pushl  0x10(%ebp)
  80393d:	ff 75 0c             	pushl  0xc(%ebp)
  803940:	50                   	push   %eax
  803941:	6a 19                	push   $0x19
  803943:	e8 6e fd ff ff       	call   8036b6 <syscall>
  803948:	83 c4 18             	add    $0x18,%esp
}
  80394b:	c9                   	leave  
  80394c:	c3                   	ret    

0080394d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80394d:	55                   	push   %ebp
  80394e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803950:	8b 45 08             	mov    0x8(%ebp),%eax
  803953:	6a 00                	push   $0x0
  803955:	6a 00                	push   $0x0
  803957:	6a 00                	push   $0x0
  803959:	6a 00                	push   $0x0
  80395b:	50                   	push   %eax
  80395c:	6a 1a                	push   $0x1a
  80395e:	e8 53 fd ff ff       	call   8036b6 <syscall>
  803963:	83 c4 18             	add    $0x18,%esp
}
  803966:	90                   	nop
  803967:	c9                   	leave  
  803968:	c3                   	ret    

00803969 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803969:	55                   	push   %ebp
  80396a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80396c:	8b 45 08             	mov    0x8(%ebp),%eax
  80396f:	6a 00                	push   $0x0
  803971:	6a 00                	push   $0x0
  803973:	6a 00                	push   $0x0
  803975:	6a 00                	push   $0x0
  803977:	50                   	push   %eax
  803978:	6a 1b                	push   $0x1b
  80397a:	e8 37 fd ff ff       	call   8036b6 <syscall>
  80397f:	83 c4 18             	add    $0x18,%esp
}
  803982:	c9                   	leave  
  803983:	c3                   	ret    

00803984 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803984:	55                   	push   %ebp
  803985:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803987:	6a 00                	push   $0x0
  803989:	6a 00                	push   $0x0
  80398b:	6a 00                	push   $0x0
  80398d:	6a 00                	push   $0x0
  80398f:	6a 00                	push   $0x0
  803991:	6a 05                	push   $0x5
  803993:	e8 1e fd ff ff       	call   8036b6 <syscall>
  803998:	83 c4 18             	add    $0x18,%esp
}
  80399b:	c9                   	leave  
  80399c:	c3                   	ret    

0080399d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80399d:	55                   	push   %ebp
  80399e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8039a0:	6a 00                	push   $0x0
  8039a2:	6a 00                	push   $0x0
  8039a4:	6a 00                	push   $0x0
  8039a6:	6a 00                	push   $0x0
  8039a8:	6a 00                	push   $0x0
  8039aa:	6a 06                	push   $0x6
  8039ac:	e8 05 fd ff ff       	call   8036b6 <syscall>
  8039b1:	83 c4 18             	add    $0x18,%esp
}
  8039b4:	c9                   	leave  
  8039b5:	c3                   	ret    

008039b6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8039b6:	55                   	push   %ebp
  8039b7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8039b9:	6a 00                	push   $0x0
  8039bb:	6a 00                	push   $0x0
  8039bd:	6a 00                	push   $0x0
  8039bf:	6a 00                	push   $0x0
  8039c1:	6a 00                	push   $0x0
  8039c3:	6a 07                	push   $0x7
  8039c5:	e8 ec fc ff ff       	call   8036b6 <syscall>
  8039ca:	83 c4 18             	add    $0x18,%esp
}
  8039cd:	c9                   	leave  
  8039ce:	c3                   	ret    

008039cf <sys_exit_env>:


void sys_exit_env(void)
{
  8039cf:	55                   	push   %ebp
  8039d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8039d2:	6a 00                	push   $0x0
  8039d4:	6a 00                	push   $0x0
  8039d6:	6a 00                	push   $0x0
  8039d8:	6a 00                	push   $0x0
  8039da:	6a 00                	push   $0x0
  8039dc:	6a 1c                	push   $0x1c
  8039de:	e8 d3 fc ff ff       	call   8036b6 <syscall>
  8039e3:	83 c4 18             	add    $0x18,%esp
}
  8039e6:	90                   	nop
  8039e7:	c9                   	leave  
  8039e8:	c3                   	ret    

008039e9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8039e9:	55                   	push   %ebp
  8039ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8039ec:	6a 00                	push   $0x0
  8039ee:	6a 00                	push   $0x0
  8039f0:	ff 75 10             	pushl  0x10(%ebp)
  8039f3:	ff 75 0c             	pushl  0xc(%ebp)
  8039f6:	ff 75 08             	pushl  0x8(%ebp)
  8039f9:	6a 13                	push   $0x13
  8039fb:	e8 b6 fc ff ff       	call   8036b6 <syscall>
  803a00:	83 c4 18             	add    $0x18,%esp
	return ;
  803a03:	90                   	nop
}
  803a04:	c9                   	leave  
  803a05:	c3                   	ret    

00803a06 <sys_rcr2>:
uint32 sys_rcr2()
{
  803a06:	55                   	push   %ebp
  803a07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803a09:	6a 00                	push   $0x0
  803a0b:	6a 00                	push   $0x0
  803a0d:	6a 00                	push   $0x0
  803a0f:	6a 00                	push   $0x0
  803a11:	6a 00                	push   $0x0
  803a13:	6a 1e                	push   $0x1e
  803a15:	e8 9c fc ff ff       	call   8036b6 <syscall>
  803a1a:	83 c4 18             	add    $0x18,%esp
}
  803a1d:	c9                   	leave  
  803a1e:	c3                   	ret    

00803a1f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803a1f:	55                   	push   %ebp
  803a20:	89 e5                	mov    %esp,%ebp
  803a22:	83 ec 04             	sub    $0x4,%esp
  803a25:	8b 45 08             	mov    0x8(%ebp),%eax
  803a28:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803a2b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 00                	push   $0x0
  803a37:	50                   	push   %eax
  803a38:	6a 1f                	push   $0x1f
  803a3a:	e8 77 fc ff ff       	call   8036b6 <syscall>
  803a3f:	83 c4 18             	add    $0x18,%esp
	return ;
  803a42:	90                   	nop
}
  803a43:	c9                   	leave  
  803a44:	c3                   	ret    

00803a45 <rsttst>:
void rsttst()
{
  803a45:	55                   	push   %ebp
  803a46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	6a 00                	push   $0x0
  803a50:	6a 00                	push   $0x0
  803a52:	6a 21                	push   $0x21
  803a54:	e8 5d fc ff ff       	call   8036b6 <syscall>
  803a59:	83 c4 18             	add    $0x18,%esp
	return ;
  803a5c:	90                   	nop
}
  803a5d:	c9                   	leave  
  803a5e:	c3                   	ret    

00803a5f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803a5f:	55                   	push   %ebp
  803a60:	89 e5                	mov    %esp,%ebp
  803a62:	83 ec 04             	sub    $0x4,%esp
  803a65:	8b 45 14             	mov    0x14(%ebp),%eax
  803a68:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803a6b:	8b 55 18             	mov    0x18(%ebp),%edx
  803a6e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a72:	52                   	push   %edx
  803a73:	50                   	push   %eax
  803a74:	ff 75 10             	pushl  0x10(%ebp)
  803a77:	ff 75 0c             	pushl  0xc(%ebp)
  803a7a:	ff 75 08             	pushl  0x8(%ebp)
  803a7d:	6a 20                	push   $0x20
  803a7f:	e8 32 fc ff ff       	call   8036b6 <syscall>
  803a84:	83 c4 18             	add    $0x18,%esp
	return ;
  803a87:	90                   	nop
}
  803a88:	c9                   	leave  
  803a89:	c3                   	ret    

00803a8a <chktst>:
void chktst(uint32 n)
{
  803a8a:	55                   	push   %ebp
  803a8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803a8d:	6a 00                	push   $0x0
  803a8f:	6a 00                	push   $0x0
  803a91:	6a 00                	push   $0x0
  803a93:	6a 00                	push   $0x0
  803a95:	ff 75 08             	pushl  0x8(%ebp)
  803a98:	6a 22                	push   $0x22
  803a9a:	e8 17 fc ff ff       	call   8036b6 <syscall>
  803a9f:	83 c4 18             	add    $0x18,%esp
	return ;
  803aa2:	90                   	nop
}
  803aa3:	c9                   	leave  
  803aa4:	c3                   	ret    

00803aa5 <inctst>:

void inctst()
{
  803aa5:	55                   	push   %ebp
  803aa6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803aa8:	6a 00                	push   $0x0
  803aaa:	6a 00                	push   $0x0
  803aac:	6a 00                	push   $0x0
  803aae:	6a 00                	push   $0x0
  803ab0:	6a 00                	push   $0x0
  803ab2:	6a 23                	push   $0x23
  803ab4:	e8 fd fb ff ff       	call   8036b6 <syscall>
  803ab9:	83 c4 18             	add    $0x18,%esp
	return ;
  803abc:	90                   	nop
}
  803abd:	c9                   	leave  
  803abe:	c3                   	ret    

00803abf <gettst>:
uint32 gettst()
{
  803abf:	55                   	push   %ebp
  803ac0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803ac2:	6a 00                	push   $0x0
  803ac4:	6a 00                	push   $0x0
  803ac6:	6a 00                	push   $0x0
  803ac8:	6a 00                	push   $0x0
  803aca:	6a 00                	push   $0x0
  803acc:	6a 24                	push   $0x24
  803ace:	e8 e3 fb ff ff       	call   8036b6 <syscall>
  803ad3:	83 c4 18             	add    $0x18,%esp
}
  803ad6:	c9                   	leave  
  803ad7:	c3                   	ret    

00803ad8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803ad8:	55                   	push   %ebp
  803ad9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803adb:	6a 00                	push   $0x0
  803add:	6a 00                	push   $0x0
  803adf:	6a 00                	push   $0x0
  803ae1:	6a 00                	push   $0x0
  803ae3:	6a 00                	push   $0x0
  803ae5:	6a 25                	push   $0x25
  803ae7:	e8 ca fb ff ff       	call   8036b6 <syscall>
  803aec:	83 c4 18             	add    $0x18,%esp
  803aef:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803af4:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803af9:	c9                   	leave  
  803afa:	c3                   	ret    

00803afb <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803afb:	55                   	push   %ebp
  803afc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803afe:	8b 45 08             	mov    0x8(%ebp),%eax
  803b01:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803b06:	6a 00                	push   $0x0
  803b08:	6a 00                	push   $0x0
  803b0a:	6a 00                	push   $0x0
  803b0c:	6a 00                	push   $0x0
  803b0e:	ff 75 08             	pushl  0x8(%ebp)
  803b11:	6a 26                	push   $0x26
  803b13:	e8 9e fb ff ff       	call   8036b6 <syscall>
  803b18:	83 c4 18             	add    $0x18,%esp
	return ;
  803b1b:	90                   	nop
}
  803b1c:	c9                   	leave  
  803b1d:	c3                   	ret    

00803b1e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803b1e:	55                   	push   %ebp
  803b1f:	89 e5                	mov    %esp,%ebp
  803b21:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803b22:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803b25:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803b28:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b2b:	8b 45 08             	mov    0x8(%ebp),%eax
  803b2e:	6a 00                	push   $0x0
  803b30:	53                   	push   %ebx
  803b31:	51                   	push   %ecx
  803b32:	52                   	push   %edx
  803b33:	50                   	push   %eax
  803b34:	6a 27                	push   $0x27
  803b36:	e8 7b fb ff ff       	call   8036b6 <syscall>
  803b3b:	83 c4 18             	add    $0x18,%esp
}
  803b3e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803b41:	c9                   	leave  
  803b42:	c3                   	ret    

00803b43 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803b43:	55                   	push   %ebp
  803b44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803b46:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b49:	8b 45 08             	mov    0x8(%ebp),%eax
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 00                	push   $0x0
  803b52:	52                   	push   %edx
  803b53:	50                   	push   %eax
  803b54:	6a 28                	push   $0x28
  803b56:	e8 5b fb ff ff       	call   8036b6 <syscall>
  803b5b:	83 c4 18             	add    $0x18,%esp
}
  803b5e:	c9                   	leave  
  803b5f:	c3                   	ret    

00803b60 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803b60:	55                   	push   %ebp
  803b61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803b63:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b66:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b69:	8b 45 08             	mov    0x8(%ebp),%eax
  803b6c:	6a 00                	push   $0x0
  803b6e:	51                   	push   %ecx
  803b6f:	ff 75 10             	pushl  0x10(%ebp)
  803b72:	52                   	push   %edx
  803b73:	50                   	push   %eax
  803b74:	6a 29                	push   $0x29
  803b76:	e8 3b fb ff ff       	call   8036b6 <syscall>
  803b7b:	83 c4 18             	add    $0x18,%esp
}
  803b7e:	c9                   	leave  
  803b7f:	c3                   	ret    

00803b80 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803b80:	55                   	push   %ebp
  803b81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803b83:	6a 00                	push   $0x0
  803b85:	6a 00                	push   $0x0
  803b87:	ff 75 10             	pushl  0x10(%ebp)
  803b8a:	ff 75 0c             	pushl  0xc(%ebp)
  803b8d:	ff 75 08             	pushl  0x8(%ebp)
  803b90:	6a 12                	push   $0x12
  803b92:	e8 1f fb ff ff       	call   8036b6 <syscall>
  803b97:	83 c4 18             	add    $0x18,%esp
	return ;
  803b9a:	90                   	nop
}
  803b9b:	c9                   	leave  
  803b9c:	c3                   	ret    

00803b9d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803b9d:	55                   	push   %ebp
  803b9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803ba0:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  803ba6:	6a 00                	push   $0x0
  803ba8:	6a 00                	push   $0x0
  803baa:	6a 00                	push   $0x0
  803bac:	52                   	push   %edx
  803bad:	50                   	push   %eax
  803bae:	6a 2a                	push   $0x2a
  803bb0:	e8 01 fb ff ff       	call   8036b6 <syscall>
  803bb5:	83 c4 18             	add    $0x18,%esp
	return;
  803bb8:	90                   	nop
}
  803bb9:	c9                   	leave  
  803bba:	c3                   	ret    

00803bbb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803bbb:	55                   	push   %ebp
  803bbc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803bbe:	6a 00                	push   $0x0
  803bc0:	6a 00                	push   $0x0
  803bc2:	6a 00                	push   $0x0
  803bc4:	6a 00                	push   $0x0
  803bc6:	6a 00                	push   $0x0
  803bc8:	6a 2b                	push   $0x2b
  803bca:	e8 e7 fa ff ff       	call   8036b6 <syscall>
  803bcf:	83 c4 18             	add    $0x18,%esp
}
  803bd2:	c9                   	leave  
  803bd3:	c3                   	ret    

00803bd4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803bd4:	55                   	push   %ebp
  803bd5:	89 e5                	mov    %esp,%ebp
  803bd7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803bda:	83 ec 04             	sub    $0x4,%esp
  803bdd:	68 38 58 80 00       	push   $0x805838
  803be2:	68 0a 01 00 00       	push   $0x10a
  803be7:	68 48 58 80 00       	push   $0x805848
  803bec:	e8 39 e1 ff ff       	call   801d2a <_panic>

00803bf1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803bf1:	55                   	push   %ebp
  803bf2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803bf4:	6a 00                	push   $0x0
  803bf6:	6a 00                	push   $0x0
  803bf8:	6a 00                	push   $0x0
  803bfa:	ff 75 0c             	pushl  0xc(%ebp)
  803bfd:	ff 75 08             	pushl  0x8(%ebp)
  803c00:	6a 33                	push   $0x33
  803c02:	e8 af fa ff ff       	call   8036b6 <syscall>
  803c07:	83 c4 18             	add    $0x18,%esp
	return;
  803c0a:	90                   	nop
}
  803c0b:	c9                   	leave  
  803c0c:	c3                   	ret    

00803c0d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803c0d:	55                   	push   %ebp
  803c0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803c10:	6a 00                	push   $0x0
  803c12:	6a 00                	push   $0x0
  803c14:	6a 00                	push   $0x0
  803c16:	ff 75 0c             	pushl  0xc(%ebp)
  803c19:	ff 75 08             	pushl  0x8(%ebp)
  803c1c:	6a 34                	push   $0x34
  803c1e:	e8 93 fa ff ff       	call   8036b6 <syscall>
  803c23:	83 c4 18             	add    $0x18,%esp
	return ;
  803c26:	90                   	nop
}
  803c27:	c9                   	leave  
  803c28:	c3                   	ret    

00803c29 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803c29:	55                   	push   %ebp
  803c2a:	89 e5                	mov    %esp,%ebp
  803c2c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c2f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803c36:	eb 36                	jmp    803c6e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803c38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c3b:	c1 e0 04             	shl    $0x4,%eax
  803c3e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c43:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c4c:	c1 e0 04             	shl    $0x4,%eax
  803c4f:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803c54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c5d:	c1 e0 04             	shl    $0x4,%eax
  803c60:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c65:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c6b:	ff 45 fc             	incl   -0x4(%ebp)
  803c6e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803c72:	7e c4                	jle    803c38 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803c74:	90                   	nop
  803c75:	c9                   	leave  
  803c76:	c3                   	ret    

00803c77 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803c77:	55                   	push   %ebp
  803c78:	89 e5                	mov    %esp,%ebp
  803c7a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803c7d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803c84:	eb 24                	jmp    803caa <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803c86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c89:	c1 e0 04             	shl    $0x4,%eax
  803c8c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c91:	8b 00                	mov    (%eax),%eax
  803c93:	83 ec 04             	sub    $0x4,%esp
  803c96:	50                   	push   %eax
  803c97:	ff 75 f4             	pushl  -0xc(%ebp)
  803c9a:	68 58 58 80 00       	push   $0x805858
  803c9f:	e8 54 e3 ff ff       	call   801ff8 <cprintf>
  803ca4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803ca7:	ff 45 f4             	incl   -0xc(%ebp)
  803caa:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803cae:	7e d6                	jle    803c86 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803cb0:	90                   	nop
  803cb1:	c9                   	leave  
  803cb2:	c3                   	ret    

00803cb3 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803cb3:	55                   	push   %ebp
  803cb4:	89 e5                	mov    %esp,%ebp
  803cb6:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  803cbc:	83 e8 0a             	sub    $0xa,%eax
  803cbf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803cc2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cc5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803cc8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803ccb:	8a 00                	mov    (%eax),%al
  803ccd:	0f b6 c0             	movzbl %al,%eax
  803cd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cd6:	ba 01 00 00 00       	mov    $0x1,%edx
  803cdb:	88 c1                	mov    %al,%cl
  803cdd:	d3 e2                	shl    %cl,%edx
  803cdf:	89 d0                	mov    %edx,%eax

}
  803ce1:	c9                   	leave  
  803ce2:	c3                   	ret    

00803ce3 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ce3:	55                   	push   %ebp
  803ce4:	89 e5                	mov    %esp,%ebp
  803ce6:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803ce9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803ced:	75 0a                	jne    803cf9 <alloc_block+0x16>
  803cef:	b8 00 00 00 00       	mov    $0x0,%eax
  803cf4:	e9 9e 04 00 00       	jmp    804197 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  803cfc:	83 c0 0a             	add    $0xa,%eax
  803cff:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803d02:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803d09:	eb 1e                	jmp    803d29 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803d0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d0e:	ba 01 00 00 00       	mov    $0x1,%edx
  803d13:	88 c1                	mov    %al,%cl
  803d15:	d3 e2                	shl    %cl,%edx
  803d17:	89 d0                	mov    %edx,%eax
  803d19:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803d1c:	72 08                	jb     803d26 <alloc_block+0x43>
			level=i;
  803d1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d21:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803d24:	eb 09                	jmp    803d2f <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803d26:	ff 45 f0             	incl   -0x10(%ebp)
  803d29:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803d2d:	7e dc                	jle    803d0b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803d2f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803d3c:	eb 23                	jmp    803d61 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803d3e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d41:	c1 e0 04             	shl    $0x4,%eax
  803d44:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d49:	8b 00                	mov    (%eax),%eax
  803d4b:	85 c0                	test   %eax,%eax
  803d4d:	74 0f                	je     803d5e <alloc_block+0x7b>
			found = 1;
  803d4f:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803d56:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d59:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803d5c:	eb 09                	jmp    803d67 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d5e:	ff 45 e4             	incl   -0x1c(%ebp)
  803d61:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803d65:	7e d7                	jle    803d3e <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803d67:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803d6b:	0f 85 4e 03 00 00    	jne    8040bf <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803d71:	e8 f7 f2 ff ff       	call   80306d <create_buddy_space>
  803d76:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803d79:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803d7d:	75 0a                	jne    803d89 <alloc_block+0xa6>
  803d7f:	b8 00 00 00 00       	mov    $0x0,%eax
  803d84:	e9 0e 04 00 00       	jmp    804197 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803d89:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d8c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803d8f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d92:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803d95:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803d98:	05 00 08 00 00       	add    $0x800,%eax
  803d9d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803da0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803da3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803da6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803da9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803dad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803db0:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803db3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803db6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803dba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dbd:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803dc0:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803dc4:	75 14                	jne    803dda <alloc_block+0xf7>
  803dc6:	83 ec 04             	sub    $0x4,%esp
  803dc9:	68 68 58 80 00       	push   $0x805868
  803dce:	6a 5a                	push   $0x5a
  803dd0:	68 8b 58 80 00       	push   $0x80588b
  803dd5:	e8 50 df ff ff       	call   801d2a <_panic>
  803dda:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803de0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803de3:	89 50 02             	mov    %edx,0x2(%eax)
  803de6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803de9:	8b 40 02             	mov    0x2(%eax),%eax
  803dec:	85 c0                	test   %eax,%eax
  803dee:	74 0d                	je     803dfd <alloc_block+0x11a>
  803df0:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803df5:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803df8:	89 50 06             	mov    %edx,0x6(%eax)
  803dfb:	eb 08                	jmp    803e05 <alloc_block+0x122>
  803dfd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e00:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803e05:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e08:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803e0d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e10:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e17:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803e1c:	40                   	inc    %eax
  803e1d:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803e22:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803e26:	75 14                	jne    803e3c <alloc_block+0x159>
  803e28:	83 ec 04             	sub    $0x4,%esp
  803e2b:	68 68 58 80 00       	push   $0x805868
  803e30:	6a 5b                	push   $0x5b
  803e32:	68 8b 58 80 00       	push   $0x80588b
  803e37:	e8 ee de ff ff       	call   801d2a <_panic>
  803e3c:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803e42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e45:	89 50 02             	mov    %edx,0x2(%eax)
  803e48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e4b:	8b 40 02             	mov    0x2(%eax),%eax
  803e4e:	85 c0                	test   %eax,%eax
  803e50:	74 0d                	je     803e5f <alloc_block+0x17c>
  803e52:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803e57:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e5a:	89 50 06             	mov    %edx,0x6(%eax)
  803e5d:	eb 08                	jmp    803e67 <alloc_block+0x184>
  803e5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e62:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803e67:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e6a:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803e6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e72:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e79:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803e7e:	40                   	inc    %eax
  803e7f:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803e84:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803e8b:	e9 2f 02 00 00       	jmp    8040bf <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803e90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e93:	c1 e0 04             	shl    $0x4,%eax
  803e96:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e9b:	8b 00                	mov    (%eax),%eax
  803e9d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803ea0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803ea4:	75 14                	jne    803eba <alloc_block+0x1d7>
  803ea6:	83 ec 04             	sub    $0x4,%esp
  803ea9:	68 a3 58 80 00       	push   $0x8058a3
  803eae:	6a 62                	push   $0x62
  803eb0:	68 8b 58 80 00       	push   $0x80588b
  803eb5:	e8 70 de ff ff       	call   801d2a <_panic>
  803eba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ebd:	8b 40 02             	mov    0x2(%eax),%eax
  803ec0:	85 c0                	test   %eax,%eax
  803ec2:	74 11                	je     803ed5 <alloc_block+0x1f2>
  803ec4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ec7:	8b 40 02             	mov    0x2(%eax),%eax
  803eca:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ecd:	8b 52 06             	mov    0x6(%edx),%edx
  803ed0:	89 50 06             	mov    %edx,0x6(%eax)
  803ed3:	eb 14                	jmp    803ee9 <alloc_block+0x206>
  803ed5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed8:	8b 40 06             	mov    0x6(%eax),%eax
  803edb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803ede:	c1 e2 04             	shl    $0x4,%edx
  803ee1:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ee7:	89 02                	mov    %eax,(%edx)
  803ee9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eec:	8b 40 06             	mov    0x6(%eax),%eax
  803eef:	85 c0                	test   %eax,%eax
  803ef1:	74 11                	je     803f04 <alloc_block+0x221>
  803ef3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ef6:	8b 40 06             	mov    0x6(%eax),%eax
  803ef9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803efc:	8b 52 02             	mov    0x2(%edx),%edx
  803eff:	89 50 02             	mov    %edx,0x2(%eax)
  803f02:	eb 14                	jmp    803f18 <alloc_block+0x235>
  803f04:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f07:	8b 40 02             	mov    0x2(%eax),%eax
  803f0a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803f0d:	c1 e2 04             	shl    $0x4,%edx
  803f10:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803f16:	89 02                	mov    %eax,(%edx)
  803f18:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f1b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f22:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f25:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f2f:	c1 e0 04             	shl    $0x4,%eax
  803f32:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f37:	8b 00                	mov    (%eax),%eax
  803f39:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f3f:	c1 e0 04             	shl    $0x4,%eax
  803f42:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f47:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803f49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4c:	48                   	dec    %eax
  803f4d:	ba 01 00 00 00       	mov    $0x1,%edx
  803f52:	88 c1                	mov    %al,%cl
  803f54:	d3 e2                	shl    %cl,%edx
  803f56:	89 d0                	mov    %edx,%eax
  803f58:	89 c2                	mov    %eax,%edx
  803f5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f5d:	31 d0                	xor    %edx,%eax
  803f5f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803f62:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f65:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803f68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f6b:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f6e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f71:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803f73:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f76:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803f7a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f7d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803f81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f84:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f87:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f8a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803f8c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803f90:	75 14                	jne    803fa6 <alloc_block+0x2c3>
  803f92:	83 ec 04             	sub    $0x4,%esp
  803f95:	68 68 58 80 00       	push   $0x805868
  803f9a:	6a 69                	push   $0x69
  803f9c:	68 8b 58 80 00       	push   $0x80588b
  803fa1:	e8 84 dd ff ff       	call   801d2a <_panic>
  803fa6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fa9:	48                   	dec    %eax
  803faa:	c1 e0 04             	shl    $0x4,%eax
  803fad:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803fb2:	8b 10                	mov    (%eax),%edx
  803fb4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fb7:	89 50 02             	mov    %edx,0x2(%eax)
  803fba:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fbd:	8b 40 02             	mov    0x2(%eax),%eax
  803fc0:	85 c0                	test   %eax,%eax
  803fc2:	74 16                	je     803fda <alloc_block+0x2f7>
  803fc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc7:	48                   	dec    %eax
  803fc8:	c1 e0 04             	shl    $0x4,%eax
  803fcb:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803fd0:	8b 00                	mov    (%eax),%eax
  803fd2:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803fd5:	89 50 06             	mov    %edx,0x6(%eax)
  803fd8:	eb 12                	jmp    803fec <alloc_block+0x309>
  803fda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fdd:	48                   	dec    %eax
  803fde:	c1 e0 04             	shl    $0x4,%eax
  803fe1:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803fe7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fea:	89 02                	mov    %eax,(%edx)
  803fec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fef:	48                   	dec    %eax
  803ff0:	c1 e0 04             	shl    $0x4,%eax
  803ff3:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803ff9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ffc:	89 02                	mov    %eax,(%edx)
  803ffe:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804001:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804008:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80400b:	48                   	dec    %eax
  80400c:	89 c2                	mov    %eax,%edx
  80400e:	c1 e2 04             	shl    $0x4,%edx
  804011:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804017:	8b 12                	mov    (%edx),%edx
  804019:	42                   	inc    %edx
  80401a:	c1 e0 04             	shl    $0x4,%eax
  80401d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804022:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804024:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804028:	75 14                	jne    80403e <alloc_block+0x35b>
  80402a:	83 ec 04             	sub    $0x4,%esp
  80402d:	68 68 58 80 00       	push   $0x805868
  804032:	6a 6a                	push   $0x6a
  804034:	68 8b 58 80 00       	push   $0x80588b
  804039:	e8 ec dc ff ff       	call   801d2a <_panic>
  80403e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804041:	48                   	dec    %eax
  804042:	c1 e0 04             	shl    $0x4,%eax
  804045:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80404a:	8b 10                	mov    (%eax),%edx
  80404c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80404f:	89 50 02             	mov    %edx,0x2(%eax)
  804052:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804055:	8b 40 02             	mov    0x2(%eax),%eax
  804058:	85 c0                	test   %eax,%eax
  80405a:	74 16                	je     804072 <alloc_block+0x38f>
  80405c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80405f:	48                   	dec    %eax
  804060:	c1 e0 04             	shl    $0x4,%eax
  804063:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804068:	8b 00                	mov    (%eax),%eax
  80406a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80406d:	89 50 06             	mov    %edx,0x6(%eax)
  804070:	eb 12                	jmp    804084 <alloc_block+0x3a1>
  804072:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804075:	48                   	dec    %eax
  804076:	c1 e0 04             	shl    $0x4,%eax
  804079:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80407f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804082:	89 02                	mov    %eax,(%edx)
  804084:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804087:	48                   	dec    %eax
  804088:	c1 e0 04             	shl    $0x4,%eax
  80408b:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804091:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804094:	89 02                	mov    %eax,(%edx)
  804096:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804099:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040a3:	48                   	dec    %eax
  8040a4:	89 c2                	mov    %eax,%edx
  8040a6:	c1 e2 04             	shl    $0x4,%edx
  8040a9:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8040af:	8b 12                	mov    (%edx),%edx
  8040b1:	42                   	inc    %edx
  8040b2:	c1 e0 04             	shl    $0x4,%eax
  8040b5:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040ba:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8040bc:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8040bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040c2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8040c5:	0f 87 c5 fd ff ff    	ja     803e90 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8040cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040ce:	c1 e0 04             	shl    $0x4,%eax
  8040d1:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040d6:	8b 00                	mov    (%eax),%eax
  8040d8:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8040db:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8040df:	75 14                	jne    8040f5 <alloc_block+0x412>
  8040e1:	83 ec 04             	sub    $0x4,%esp
  8040e4:	68 a3 58 80 00       	push   $0x8058a3
  8040e9:	6a 6e                	push   $0x6e
  8040eb:	68 8b 58 80 00       	push   $0x80588b
  8040f0:	e8 35 dc ff ff       	call   801d2a <_panic>
  8040f5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040f8:	8b 40 02             	mov    0x2(%eax),%eax
  8040fb:	85 c0                	test   %eax,%eax
  8040fd:	74 11                	je     804110 <alloc_block+0x42d>
  8040ff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804102:	8b 40 02             	mov    0x2(%eax),%eax
  804105:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804108:	8b 52 06             	mov    0x6(%edx),%edx
  80410b:	89 50 06             	mov    %edx,0x6(%eax)
  80410e:	eb 14                	jmp    804124 <alloc_block+0x441>
  804110:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804113:	8b 40 06             	mov    0x6(%eax),%eax
  804116:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804119:	c1 e2 04             	shl    $0x4,%edx
  80411c:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804122:	89 02                	mov    %eax,(%edx)
  804124:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804127:	8b 40 06             	mov    0x6(%eax),%eax
  80412a:	85 c0                	test   %eax,%eax
  80412c:	74 11                	je     80413f <alloc_block+0x45c>
  80412e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804131:	8b 40 06             	mov    0x6(%eax),%eax
  804134:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804137:	8b 52 02             	mov    0x2(%edx),%edx
  80413a:	89 50 02             	mov    %edx,0x2(%eax)
  80413d:	eb 14                	jmp    804153 <alloc_block+0x470>
  80413f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804142:	8b 40 02             	mov    0x2(%eax),%eax
  804145:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804148:	c1 e2 04             	shl    $0x4,%edx
  80414b:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804151:	89 02                	mov    %eax,(%edx)
  804153:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804156:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80415d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804160:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804167:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80416a:	c1 e0 04             	shl    $0x4,%eax
  80416d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804172:	8b 00                	mov    (%eax),%eax
  804174:	8d 50 ff             	lea    -0x1(%eax),%edx
  804177:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80417a:	c1 e0 04             	shl    $0x4,%eax
  80417d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804182:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804184:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804187:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80418b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80418e:	83 c0 0a             	add    $0xa,%eax
  804191:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804194:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804197:	c9                   	leave  
  804198:	c3                   	ret    

00804199 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804199:	55                   	push   %ebp
  80419a:	89 e5                	mov    %esp,%ebp
  80419c:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80419f:	8b 45 08             	mov    0x8(%ebp),%eax
  8041a2:	83 e8 0a             	sub    $0xa,%eax
  8041a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8041a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8041ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041b1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8041b5:	e9 1a 01 00 00       	jmp    8042d4 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8041ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041bd:	83 c0 0a             	add    $0xa,%eax
  8041c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8041c3:	ff 75 ec             	pushl  -0x14(%ebp)
  8041c6:	e8 e8 fa ff ff       	call   803cb3 <get_block_size>
  8041cb:	83 c4 04             	add    $0x4,%esp
  8041ce:	33 45 f4             	xor    -0xc(%ebp),%eax
  8041d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8041d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041d7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8041da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041dd:	8a 40 01             	mov    0x1(%eax),%al
  8041e0:	3c 01                	cmp    $0x1,%al
  8041e2:	0f 85 f9 00 00 00    	jne    8042e1 <free_block+0x148>
  8041e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041eb:	8a 10                	mov    (%eax),%dl
  8041ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041f0:	8a 00                	mov    (%eax),%al
  8041f2:	38 c2                	cmp    %al,%dl
  8041f4:	0f 85 e7 00 00 00    	jne    8042e1 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8041fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041fd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804200:	73 06                	jae    804208 <free_block+0x6f>
  804202:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804205:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804208:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80420c:	75 17                	jne    804225 <free_block+0x8c>
  80420e:	83 ec 04             	sub    $0x4,%esp
  804211:	68 a3 58 80 00       	push   $0x8058a3
  804216:	68 83 00 00 00       	push   $0x83
  80421b:	68 8b 58 80 00       	push   $0x80588b
  804220:	e8 05 db ff ff       	call   801d2a <_panic>
  804225:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804228:	8b 40 02             	mov    0x2(%eax),%eax
  80422b:	85 c0                	test   %eax,%eax
  80422d:	74 11                	je     804240 <free_block+0xa7>
  80422f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804232:	8b 40 02             	mov    0x2(%eax),%eax
  804235:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804238:	8b 52 06             	mov    0x6(%edx),%edx
  80423b:	89 50 06             	mov    %edx,0x6(%eax)
  80423e:	eb 19                	jmp    804259 <free_block+0xc0>
  804240:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804243:	8a 00                	mov    (%eax),%al
  804245:	0f b6 d0             	movzbl %al,%edx
  804248:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80424b:	8b 40 06             	mov    0x6(%eax),%eax
  80424e:	c1 e2 04             	shl    $0x4,%edx
  804251:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804257:	89 02                	mov    %eax,(%edx)
  804259:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80425c:	8b 40 06             	mov    0x6(%eax),%eax
  80425f:	85 c0                	test   %eax,%eax
  804261:	74 11                	je     804274 <free_block+0xdb>
  804263:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804266:	8b 40 06             	mov    0x6(%eax),%eax
  804269:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80426c:	8b 52 02             	mov    0x2(%edx),%edx
  80426f:	89 50 02             	mov    %edx,0x2(%eax)
  804272:	eb 19                	jmp    80428d <free_block+0xf4>
  804274:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804277:	8a 00                	mov    (%eax),%al
  804279:	0f b6 d0             	movzbl %al,%edx
  80427c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80427f:	8b 40 02             	mov    0x2(%eax),%eax
  804282:	c1 e2 04             	shl    $0x4,%edx
  804285:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80428b:	89 02                	mov    %eax,(%edx)
  80428d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804290:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804297:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80429a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042a4:	8a 00                	mov    (%eax),%al
  8042a6:	0f b6 c0             	movzbl %al,%eax
  8042a9:	89 c2                	mov    %eax,%edx
  8042ab:	c1 e2 04             	shl    $0x4,%edx
  8042ae:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042b4:	8b 12                	mov    (%edx),%edx
  8042b6:	4a                   	dec    %edx
  8042b7:	c1 e0 04             	shl    $0x4,%eax
  8042ba:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042bf:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8042c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8042c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042ca:	8a 00                	mov    (%eax),%al
  8042cc:	8d 50 01             	lea    0x1(%eax),%edx
  8042cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d2:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8042d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d7:	8a 00                	mov    (%eax),%al
  8042d9:	3c 0b                	cmp    $0xb,%al
  8042db:	0f 86 d9 fe ff ff    	jbe    8041ba <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8042e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042e4:	8a 00                	mov    (%eax),%al
  8042e6:	3c 0b                	cmp    $0xb,%al
  8042e8:	76 1c                	jbe    804306 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8042ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042ed:	83 c0 0a             	add    $0xa,%eax
  8042f0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8042f3:	83 ec 0c             	sub    $0xc,%esp
  8042f6:	ff 75 e0             	pushl  -0x20(%ebp)
  8042f9:	e8 b9 ed ff ff       	call   8030b7 <delete_buddy_space>
  8042fe:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804301:	e9 af 00 00 00       	jmp    8043b5 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804306:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80430a:	75 17                	jne    804323 <free_block+0x18a>
  80430c:	83 ec 04             	sub    $0x4,%esp
  80430f:	68 68 58 80 00       	push   $0x805868
  804314:	68 8d 00 00 00       	push   $0x8d
  804319:	68 8b 58 80 00       	push   $0x80588b
  80431e:	e8 07 da ff ff       	call   801d2a <_panic>
  804323:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804326:	8a 00                	mov    (%eax),%al
  804328:	0f b6 c0             	movzbl %al,%eax
  80432b:	c1 e0 04             	shl    $0x4,%eax
  80432e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804333:	8b 10                	mov    (%eax),%edx
  804335:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804338:	89 50 02             	mov    %edx,0x2(%eax)
  80433b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80433e:	8b 40 02             	mov    0x2(%eax),%eax
  804341:	85 c0                	test   %eax,%eax
  804343:	74 1a                	je     80435f <free_block+0x1c6>
  804345:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804348:	8a 00                	mov    (%eax),%al
  80434a:	0f b6 c0             	movzbl %al,%eax
  80434d:	c1 e0 04             	shl    $0x4,%eax
  804350:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804355:	8b 00                	mov    (%eax),%eax
  804357:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80435a:	89 50 06             	mov    %edx,0x6(%eax)
  80435d:	eb 16                	jmp    804375 <free_block+0x1dc>
  80435f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804362:	8a 00                	mov    (%eax),%al
  804364:	0f b6 c0             	movzbl %al,%eax
  804367:	c1 e0 04             	shl    $0x4,%eax
  80436a:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804370:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804373:	89 02                	mov    %eax,(%edx)
  804375:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804378:	8a 00                	mov    (%eax),%al
  80437a:	0f b6 c0             	movzbl %al,%eax
  80437d:	c1 e0 04             	shl    $0x4,%eax
  804380:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804386:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804389:	89 02                	mov    %eax,(%edx)
  80438b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80438e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804395:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804398:	8a 00                	mov    (%eax),%al
  80439a:	0f b6 c0             	movzbl %al,%eax
  80439d:	89 c2                	mov    %eax,%edx
  80439f:	c1 e2 04             	shl    $0x4,%edx
  8043a2:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8043a8:	8b 12                	mov    (%edx),%edx
  8043aa:	42                   	inc    %edx
  8043ab:	c1 e0 04             	shl    $0x4,%eax
  8043ae:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8043b3:	89 10                	mov    %edx,(%eax)
}
  8043b5:	90                   	nop
  8043b6:	c9                   	leave  
  8043b7:	c3                   	ret    

008043b8 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8043b8:	55                   	push   %ebp
  8043b9:	89 e5                	mov    %esp,%ebp
  8043bb:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8043be:	83 ec 04             	sub    $0x4,%esp
  8043c1:	68 c4 58 80 00       	push   $0x8058c4
  8043c6:	68 9c 00 00 00       	push   $0x9c
  8043cb:	68 8b 58 80 00       	push   $0x80588b
  8043d0:	e8 55 d9 ff ff       	call   801d2a <_panic>
  8043d5:	66 90                	xchg   %ax,%ax
  8043d7:	90                   	nop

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
