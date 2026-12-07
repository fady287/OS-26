
obj/user/tst_free_1_slave1:     file format elf32-i386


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
  800031:	e8 51 18 00 00       	call   801887 <libmain>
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
  800067:	e8 f4 35 00 00       	call   803660 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 37 36 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 0e 2e 00 00       	call   802ed5 <malloc>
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
  8000df:	e8 7c 35 00 00       	call   803660 <sys_calculate_free_frames>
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
  800125:	68 80 48 80 00       	push   $0x804880
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 ce 1c 00 00       	call   801dff <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 72 35 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 fc 48 80 00       	push   $0x8048fc
  800150:	6a 0c                	push   $0xc
  800152:	e8 a8 1c 00 00       	call   801dff <cprintf_colored>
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
  800174:	e8 e7 34 00 00       	call   803660 <sys_calculate_free_frames>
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
  8001b9:	e8 a2 34 00 00       	call   803660 <sys_calculate_free_frames>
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
  8001f8:	68 74 49 80 00       	push   $0x804974
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 fb 1b 00 00       	call   801dff <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 9f 34 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 00 4a 80 00       	push   $0x804a00
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 ce 1b 00 00       	call   801dff <cprintf_colored>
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
  800270:	e8 76 37 00 00       	call   8039eb <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 78 4a 80 00       	push   $0x804a78
  80028f:	6a 0c                	push   $0xc
  800291:	e8 69 1b 00 00       	call   801dff <cprintf_colored>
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
  8002ae:	e8 ad 33 00 00       	call   803660 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 f0 33 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 4e 2e 00 00       	call   80311f <free>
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
  8002fc:	e8 aa 33 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 b0 4a 80 00       	push   $0x804ab0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 e0 1a 00 00       	call   801dff <cprintf_colored>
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
  8003b4:	68 fc 4a 80 00       	push   $0x804afc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 3f 1a 00 00       	call   801dff <cprintf_colored>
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
  8003d8:	e8 0e 36 00 00       	call   8039eb <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 38 4b 80 00       	push   $0x804b38
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 01 1a 00 00       	call   801dff <cprintf_colored>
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
  800414:	68 70 4b 80 00       	push   $0x804b70
  800419:	6a 03                	push   $0x3
  80041b:	e8 df 19 00 00       	call   801dff <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 a8 2a 00 00       	call   802ed5 <malloc>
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
  800479:	68 bc 4b 80 00       	push   $0x804bbc
  80047e:	6a 03                	push   $0x3
  800480:	e8 7a 19 00 00       	call   801dff <cprintf_colored>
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
  800542:	68 ec 4b 80 00       	push   $0x804bec
  800547:	6a 0c                	push   $0xc
  800549:	e8 b1 18 00 00       	call   801dff <cprintf_colored>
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
  80061c:	68 ec 4b 80 00       	push   $0x804bec
  800621:	6a 0c                	push   $0xc
  800623:	e8 d7 17 00 00       	call   801dff <cprintf_colored>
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
  8006f6:	68 ec 4b 80 00       	push   $0x804bec
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 fd 16 00 00       	call   801dff <cprintf_colored>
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
  8007d0:	68 ec 4b 80 00       	push   $0x804bec
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 23 16 00 00       	call   801dff <cprintf_colored>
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
  8008aa:	68 ec 4b 80 00       	push   $0x804bec
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 49 15 00 00       	call   801dff <cprintf_colored>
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
  800984:	68 ec 4b 80 00       	push   $0x804bec
  800989:	6a 0c                	push   $0xc
  80098b:	e8 6f 14 00 00       	call   801dff <cprintf_colored>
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
  800a82:	68 ec 4b 80 00       	push   $0x804bec
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 71 13 00 00       	call   801dff <cprintf_colored>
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
  800b80:	68 ec 4b 80 00       	push   $0x804bec
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 73 12 00 00       	call   801dff <cprintf_colored>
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
  800c7e:	68 ec 4b 80 00       	push   $0x804bec
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 75 11 00 00       	call   801dff <cprintf_colored>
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
  800d7c:	68 ec 4b 80 00       	push   $0x804bec
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 77 10 00 00       	call   801dff <cprintf_colored>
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
  800e69:	68 ec 4b 80 00       	push   $0x804bec
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 8a 0f 00 00       	call   801dff <cprintf_colored>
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
  800f56:	68 ec 4b 80 00       	push   $0x804bec
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 9d 0e 00 00       	call   801dff <cprintf_colored>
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
  801043:	68 ec 4b 80 00       	push   $0x804bec
  801048:	6a 0c                	push   $0xc
  80104a:	e8 b0 0d 00 00       	call   801dff <cprintf_colored>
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
  801066:	68 3e 4c 80 00       	push   $0x804c3e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 8d 0d 00 00       	call   801dff <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 d5 25 00 00       	call   803660 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 15 26 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 0f 1e 00 00       	call   802ed5 <malloc>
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
  8010f0:	68 5c 4c 80 00       	push   $0x804c5c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 03 0d 00 00       	call   801dff <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a7 25 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 98 4c 80 00       	push   $0x804c98
  801121:	6a 0c                	push   $0xc
  801123:	e8 d7 0c 00 00       	call   801dff <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 30 25 00 00       	call   803660 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 08 4d 80 00       	push   $0x804d08
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 ab 0c 00 00       	call   801dff <cprintf_colored>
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
  80117e:	e8 52 1d 00 00       	call   802ed5 <malloc>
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
  801225:	68 50 4d 80 00       	push   $0x804d50
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 ce 0b 00 00       	call   801dff <cprintf_colored>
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
  801256:	e8 90 27 00 00       	call   8039eb <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 b0 4d 80 00       	push   $0x804db0
  801275:	6a 0c                	push   $0xc
  801277:	e8 83 0b 00 00       	call   801dff <cprintf_colored>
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
  801297:	e8 fd 13 00 00       	call   802699 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 a4 23 00 00       	call   803660 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e7 23 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 f4 4d 80 00       	push   $0x804df4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 0d 0b 00 00       	call   801dff <cprintf_colored>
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
  801339:	68 2c 4e 80 00       	push   $0x804e2c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 4b 4e 80 00       	push   $0x804e4b
  801348:	e8 b7 07 00 00       	call   801b04 <_panic>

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
  801391:	68 68 4e 80 00       	push   $0x804e68
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 4b 4e 80 00       	push   $0x804e4b
  8013a0:	e8 5f 07 00 00       	call   801b04 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 88 4e 80 00       	push   $0x804e88
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 4b 0a 00 00       	call   801dff <cprintf_colored>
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
  8013e3:	68 e0 4e 80 00       	push   $0x804ee0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 10 0a 00 00       	call   801dff <cprintf_colored>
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
  801420:	68 2c 4f 80 00       	push   $0x804f2c
  801425:	6a 03                	push   $0x3
  801427:	e8 d3 09 00 00       	call   801dff <cprintf_colored>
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
  80149f:	68 6c 4f 80 00       	push   $0x804f6c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 54 09 00 00       	call   801dff <cprintf_colored>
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
  80155a:	68 c4 4f 80 00       	push   $0x804fc4
  80155f:	6a 03                	push   $0x3
  801561:	e8 99 08 00 00       	call   801dff <cprintf_colored>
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
  8015fe:	68 eb 4f 80 00       	push   $0x804feb
  801603:	6a 0c                	push   $0xc
  801605:	e8 f5 07 00 00       	call   801dff <cprintf_colored>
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
  80162b:	68 00 50 80 00       	push   $0x805000
  801630:	6a 03                	push   $0x3
  801632:	e8 c8 07 00 00       	call   801dff <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 5e 20 00 00       	call   8036ab <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 2c 50 80 00       	push   $0x80502c
  801667:	6a 0c                	push   $0xc
  801669:	e8 91 07 00 00       	call   801dff <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e7 1f 00 00       	call   803660 <sys_calculate_free_frames>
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
  8016cd:	68 98 50 80 00       	push   $0x805098
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 26 07 00 00       	call   801dff <cprintf_colored>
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
	 *********************************************************/
#if USE_KHEAP
	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f8:	a1 38 62 94 00       	mov    0x946238,%eax
  8016fd:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  801703:	a1 38 62 94 00       	mov    0x946238,%eax
  801708:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80170e:	39 c2                	cmp    %eax,%edx
  801710:	72 14                	jb     801726 <_main+0x38>
			panic("InitialWSError1: Please increase the WS size");
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	68 f0 50 80 00       	push   $0x8050f0
  80171a:	6a 12                	push   $0x12
  80171c:	68 1d 51 80 00       	push   $0x80511d
  801721:	e8 de 03 00 00       	call   801b04 <_panic>
	//	malloc(0);
	/*=================================================*/
#else
	panic("not handled!");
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
  801745:	c7 05 48 62 94 00 00 	movl   $0x0,0x946248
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
  80175d:	c7 05 50 62 94 00 00 	movl   $0x0,0x946250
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
  8017b9:	a1 48 62 94 00       	mov    0x946248,%eax
  8017be:	01 d0                	add    %edx,%eax
  8017c0:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 1;
  8017c5:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8017cc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8017cf:	a1 50 62 94 00       	mov    0x946250,%eax
  8017d4:	52                   	push   %edx
  8017d5:	6a 01                	push   $0x1
  8017d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8017da:	50                   	push   %eax
  8017db:	e8 79 e8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8017e0:	83 c4 10             	add    $0x10,%esp
  8017e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8017e6:	a1 50 62 94 00       	mov    0x946250,%eax
  8017eb:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8017f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8017f5:	74 2f                	je     801826 <_main+0x138>
  8017f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017fe:	a1 50 62 94 00       	mov    0x946250,%eax
  801803:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80180a:	a1 50 62 94 00       	mov    0x946250,%eax
  80180f:	83 ec 0c             	sub    $0xc,%esp
  801812:	52                   	push   %edx
  801813:	ff 75 f4             	pushl  -0xc(%ebp)
  801816:	50                   	push   %eax
  801817:	68 ec 4b 80 00       	push   $0x804bec
  80181c:	6a 0c                	push   $0xc
  80181e:	e8 dc 05 00 00       	call   801dff <cprintf_colored>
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
  80183c:	74 43                	je     801881 <_main+0x193>
	{
		return;
	}

	inctst(); //to ensure that it reached here
  80183e:	e8 ed 20 00 00       	call   803930 <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 01 21 00 00       	call   80394a <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area but NOT ACCESSED Before (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 50 62 94 00       	mov    0x946250,%eax
  801853:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[8*kilo] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	05 00 20 00 00       	add    $0x2000,%eax
  801865:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801868:	e8 c3 20 00 00       	call   803930 <inctst>
		panic("tst_free_1_slave1 failed: The env must be killed and shouldn't return here.");
  80186d:	83 ec 04             	sub    $0x4,%esp
  801870:	68 38 51 80 00       	push   $0x805138
  801875:	6a 4c                	push   $0x4c
  801877:	68 1d 51 80 00       	push   $0x80511d
  80187c:	e8 83 02 00 00       	call   801b04 <_panic>
			correct = freeSpaceInPageAlloc(0, 1);
		}
	}
	if (!correct)
	{
		return;
  801881:	90                   	nop
		inctst();
		panic("tst_free_1_slave1 failed: The env must be killed and shouldn't return here.");
	}

	return;
}
  801882:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801885:	c9                   	leave  
  801886:	c3                   	ret    

00801887 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801887:	55                   	push   %ebp
  801888:	89 e5                	mov    %esp,%ebp
  80188a:	57                   	push   %edi
  80188b:	56                   	push   %esi
  80188c:	53                   	push   %ebx
  80188d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801893:	e8 90 1f 00 00       	call   803828 <sys_getenvindex>
  801898:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80189b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80189e:	89 d0                	mov    %edx,%eax
  8018a0:	c1 e0 03             	shl    $0x3,%eax
  8018a3:	01 d0                	add    %edx,%eax
  8018a5:	c1 e0 07             	shl    $0x7,%eax
  8018a8:	01 d0                	add    %edx,%eax
  8018aa:	c1 e0 02             	shl    $0x2,%eax
  8018ad:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8018b2:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8018b7:	a1 38 62 94 00       	mov    0x946238,%eax
  8018bc:	8a 40 18             	mov    0x18(%eax),%al
  8018bf:	84 c0                	test   %al,%al
  8018c1:	74 0d                	je     8018d0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8018c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8018c8:	83 c0 18             	add    $0x18,%eax
  8018cb:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8018d0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018d4:	7e 0a                	jle    8018e0 <libmain+0x59>
		binaryname = argv[0];
  8018d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d9:	8b 00                	mov    (%eax),%eax
  8018db:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8018e0:	83 ec 08             	sub    $0x8,%esp
  8018e3:	ff 75 0c             	pushl  0xc(%ebp)
  8018e6:	ff 75 08             	pushl  0x8(%ebp)
  8018e9:	e8 00 fe ff ff       	call   8016ee <_main>
  8018ee:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8018f1:	a1 00 60 80 00       	mov    0x806000,%eax
  8018f6:	85 c0                	test   %eax,%eax
  8018f8:	0f 84 d4 01 00 00    	je     801ad2 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018fe:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801904:	bb ff 52 80 00       	mov    $0x8052ff,%ebx
  801909:	ba 0e 00 00 00       	mov    $0xe,%edx
  80190e:	89 c7                	mov    %eax,%edi
  801910:	89 de                	mov    %ebx,%esi
  801912:	89 d1                	mov    %edx,%ecx
  801914:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801916:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80191c:	b9 56 00 00 00       	mov    $0x56,%ecx
  801921:	b0 00                	mov    $0x0,%al
  801923:	89 d7                	mov    %edx,%edi
  801925:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801927:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80192e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801931:	83 ec 08             	sub    $0x8,%esp
  801934:	50                   	push   %eax
  801935:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80193b:	50                   	push   %eax
  80193c:	e8 e7 20 00 00       	call   803a28 <sys_utilities>
  801941:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801944:	e8 67 1c 00 00       	call   8035b0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801949:	83 ec 0c             	sub    $0xc,%esp
  80194c:	68 9c 51 80 00       	push   $0x80519c
  801951:	e8 7c 04 00 00       	call   801dd2 <cprintf>
  801956:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801959:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80195c:	85 c0                	test   %eax,%eax
  80195e:	74 58                	je     8019b8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801960:	e8 e1 20 00 00       	call   803a46 <sys_get_optimal_num_faults>
  801965:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801968:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80196e:	bb 63 53 80 00       	mov    $0x805363,%ebx
  801973:	ba 11 00 00 00       	mov    $0x11,%edx
  801978:	89 c7                	mov    %eax,%edi
  80197a:	89 de                	mov    %ebx,%esi
  80197c:	89 d1                	mov    %edx,%ecx
  80197e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801980:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801983:	b9 53 00 00 00       	mov    $0x53,%ecx
  801988:	b0 00                	mov    $0x0,%al
  80198a:	89 d7                	mov    %edx,%edi
  80198c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80198e:	83 ec 08             	sub    $0x8,%esp
  801991:	ff 75 dc             	pushl  -0x24(%ebp)
  801994:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80199a:	50                   	push   %eax
  80199b:	e8 88 20 00 00       	call   803a28 <sys_utilities>
  8019a0:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8019a3:	83 ec 08             	sub    $0x8,%esp
  8019a6:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a9:	68 c4 51 80 00       	push   $0x8051c4
  8019ae:	e8 1f 04 00 00       	call   801dd2 <cprintf>
  8019b3:	83 c4 10             	add    $0x10,%esp
  8019b6:	eb 59                	jmp    801a11 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b8:	a1 38 62 94 00       	mov    0x946238,%eax
  8019bd:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8019c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8019ce:	83 ec 04             	sub    $0x4,%esp
  8019d1:	52                   	push   %edx
  8019d2:	50                   	push   %eax
  8019d3:	68 e8 51 80 00       	push   $0x8051e8
  8019d8:	e8 f5 03 00 00       	call   801dd2 <cprintf>
  8019dd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019e0:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e5:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8019eb:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f0:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8019f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019fb:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801a01:	51                   	push   %ecx
  801a02:	52                   	push   %edx
  801a03:	50                   	push   %eax
  801a04:	68 14 52 80 00       	push   $0x805214
  801a09:	e8 c4 03 00 00       	call   801dd2 <cprintf>
  801a0e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801a11:	a1 38 62 94 00       	mov    0x946238,%eax
  801a16:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801a1c:	83 ec 08             	sub    $0x8,%esp
  801a1f:	50                   	push   %eax
  801a20:	68 71 52 80 00       	push   $0x805271
  801a25:	e8 a8 03 00 00       	call   801dd2 <cprintf>
  801a2a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801a2d:	83 ec 0c             	sub    $0xc,%esp
  801a30:	68 8a 52 80 00       	push   $0x80528a
  801a35:	e8 98 03 00 00       	call   801dd2 <cprintf>
  801a3a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a3d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801a44:	eb 29                	jmp    801a6f <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801a46:	a1 38 62 94 00       	mov    0x946238,%eax
  801a4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a4e:	81 c2 74 04 00 00    	add    $0x474,%edx
  801a54:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801a58:	83 ec 04             	sub    $0x4,%esp
  801a5b:	50                   	push   %eax
  801a5c:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a5f:	68 a6 52 80 00       	push   $0x8052a6
  801a64:	e8 69 03 00 00       	call   801dd2 <cprintf>
  801a69:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a6c:	ff 45 e4             	incl   -0x1c(%ebp)
  801a6f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a73:	7e d1                	jle    801a46 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a75:	83 ec 0c             	sub    $0xc,%esp
  801a78:	68 b5 52 80 00       	push   $0x8052b5
  801a7d:	e8 50 03 00 00       	call   801dd2 <cprintf>
  801a82:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801a85:	a1 38 62 94 00       	mov    0x946238,%eax
  801a8a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801a90:	83 ec 08             	sub    $0x8,%esp
  801a93:	50                   	push   %eax
  801a94:	68 bc 52 80 00       	push   $0x8052bc
  801a99:	e8 34 03 00 00       	call   801dd2 <cprintf>
  801a9e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801aa1:	a1 38 62 94 00       	mov    0x946238,%eax
  801aa6:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801aac:	83 ec 08             	sub    $0x8,%esp
  801aaf:	50                   	push   %eax
  801ab0:	68 dc 52 80 00       	push   $0x8052dc
  801ab5:	e8 18 03 00 00       	call   801dd2 <cprintf>
  801aba:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801abd:	83 ec 0c             	sub    $0xc,%esp
  801ac0:	68 9c 51 80 00       	push   $0x80519c
  801ac5:	e8 08 03 00 00       	call   801dd2 <cprintf>
  801aca:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801acd:	e8 f8 1a 00 00       	call   8035ca <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ad2:	e8 1f 00 00 00       	call   801af6 <exit>
}
  801ad7:	90                   	nop
  801ad8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801adb:	5b                   	pop    %ebx
  801adc:	5e                   	pop    %esi
  801add:	5f                   	pop    %edi
  801ade:	5d                   	pop    %ebp
  801adf:	c3                   	ret    

00801ae0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801ae0:	55                   	push   %ebp
  801ae1:	89 e5                	mov    %esp,%ebp
  801ae3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ae6:	83 ec 0c             	sub    $0xc,%esp
  801ae9:	6a 00                	push   $0x0
  801aeb:	e8 04 1d 00 00       	call   8037f4 <sys_destroy_env>
  801af0:	83 c4 10             	add    $0x10,%esp
}
  801af3:	90                   	nop
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <exit>:

void
exit(void)
{
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
  801af9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801afc:	e8 59 1d 00 00       	call   80385a <sys_exit_env>
}
  801b01:	90                   	nop
  801b02:	c9                   	leave  
  801b03:	c3                   	ret    

00801b04 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b04:	55                   	push   %ebp
  801b05:	89 e5                	mov    %esp,%ebp
  801b07:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b0a:	8d 45 10             	lea    0x10(%ebp),%eax
  801b0d:	83 c0 04             	add    $0x4,%eax
  801b10:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b13:	a1 28 63 94 00       	mov    0x946328,%eax
  801b18:	85 c0                	test   %eax,%eax
  801b1a:	74 16                	je     801b32 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b1c:	a1 28 63 94 00       	mov    0x946328,%eax
  801b21:	83 ec 08             	sub    $0x8,%esp
  801b24:	50                   	push   %eax
  801b25:	68 c8 53 80 00       	push   $0x8053c8
  801b2a:	e8 a3 02 00 00       	call   801dd2 <cprintf>
  801b2f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b32:	a1 04 60 80 00       	mov    0x806004,%eax
  801b37:	83 ec 0c             	sub    $0xc,%esp
  801b3a:	ff 75 0c             	pushl  0xc(%ebp)
  801b3d:	ff 75 08             	pushl  0x8(%ebp)
  801b40:	50                   	push   %eax
  801b41:	68 d0 53 80 00       	push   $0x8053d0
  801b46:	6a 74                	push   $0x74
  801b48:	e8 b2 02 00 00       	call   801dff <cprintf_colored>
  801b4d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b50:	8b 45 10             	mov    0x10(%ebp),%eax
  801b53:	83 ec 08             	sub    $0x8,%esp
  801b56:	ff 75 f4             	pushl  -0xc(%ebp)
  801b59:	50                   	push   %eax
  801b5a:	e8 04 02 00 00       	call   801d63 <vcprintf>
  801b5f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b62:	83 ec 08             	sub    $0x8,%esp
  801b65:	6a 00                	push   $0x0
  801b67:	68 f8 53 80 00       	push   $0x8053f8
  801b6c:	e8 f2 01 00 00       	call   801d63 <vcprintf>
  801b71:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b74:	e8 7d ff ff ff       	call   801af6 <exit>

	// should not return here
	while (1) ;
  801b79:	eb fe                	jmp    801b79 <_panic+0x75>

00801b7b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b7b:	55                   	push   %ebp
  801b7c:	89 e5                	mov    %esp,%ebp
  801b7e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b81:	a1 38 62 94 00       	mov    0x946238,%eax
  801b86:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8f:	39 c2                	cmp    %eax,%edx
  801b91:	74 14                	je     801ba7 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b93:	83 ec 04             	sub    $0x4,%esp
  801b96:	68 fc 53 80 00       	push   $0x8053fc
  801b9b:	6a 26                	push   $0x26
  801b9d:	68 48 54 80 00       	push   $0x805448
  801ba2:	e8 5d ff ff ff       	call   801b04 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ba7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801bae:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bb5:	e9 c5 00 00 00       	jmp    801c7f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bbd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc7:	01 d0                	add    %edx,%eax
  801bc9:	8b 00                	mov    (%eax),%eax
  801bcb:	85 c0                	test   %eax,%eax
  801bcd:	75 08                	jne    801bd7 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bcf:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bd2:	e9 a5 00 00 00       	jmp    801c7c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bd7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bde:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801be5:	eb 69                	jmp    801c50 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801be7:	a1 38 62 94 00       	mov    0x946238,%eax
  801bec:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bf2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf5:	89 d0                	mov    %edx,%eax
  801bf7:	01 c0                	add    %eax,%eax
  801bf9:	01 d0                	add    %edx,%eax
  801bfb:	c1 e0 03             	shl    $0x3,%eax
  801bfe:	01 c8                	add    %ecx,%eax
  801c00:	8a 40 04             	mov    0x4(%eax),%al
  801c03:	84 c0                	test   %al,%al
  801c05:	75 46                	jne    801c4d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c07:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c12:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c15:	89 d0                	mov    %edx,%eax
  801c17:	01 c0                	add    %eax,%eax
  801c19:	01 d0                	add    %edx,%eax
  801c1b:	c1 e0 03             	shl    $0x3,%eax
  801c1e:	01 c8                	add    %ecx,%eax
  801c20:	8b 00                	mov    (%eax),%eax
  801c22:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c25:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c28:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c2d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c32:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c39:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3c:	01 c8                	add    %ecx,%eax
  801c3e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c40:	39 c2                	cmp    %eax,%edx
  801c42:	75 09                	jne    801c4d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c44:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c4b:	eb 15                	jmp    801c62 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c4d:	ff 45 e8             	incl   -0x18(%ebp)
  801c50:	a1 38 62 94 00       	mov    0x946238,%eax
  801c55:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c5b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c5e:	39 c2                	cmp    %eax,%edx
  801c60:	77 85                	ja     801be7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c62:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c66:	75 14                	jne    801c7c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c68:	83 ec 04             	sub    $0x4,%esp
  801c6b:	68 54 54 80 00       	push   $0x805454
  801c70:	6a 3a                	push   $0x3a
  801c72:	68 48 54 80 00       	push   $0x805448
  801c77:	e8 88 fe ff ff       	call   801b04 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c7c:	ff 45 f0             	incl   -0x10(%ebp)
  801c7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c82:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c85:	0f 8c 2f ff ff ff    	jl     801bba <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c8b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c92:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c99:	eb 26                	jmp    801cc1 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c9b:	a1 38 62 94 00       	mov    0x946238,%eax
  801ca0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ca6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ca9:	89 d0                	mov    %edx,%eax
  801cab:	01 c0                	add    %eax,%eax
  801cad:	01 d0                	add    %edx,%eax
  801caf:	c1 e0 03             	shl    $0x3,%eax
  801cb2:	01 c8                	add    %ecx,%eax
  801cb4:	8a 40 04             	mov    0x4(%eax),%al
  801cb7:	3c 01                	cmp    $0x1,%al
  801cb9:	75 03                	jne    801cbe <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cbb:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cbe:	ff 45 e0             	incl   -0x20(%ebp)
  801cc1:	a1 38 62 94 00       	mov    0x946238,%eax
  801cc6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801ccc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ccf:	39 c2                	cmp    %eax,%edx
  801cd1:	77 c8                	ja     801c9b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cd9:	74 14                	je     801cef <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cdb:	83 ec 04             	sub    $0x4,%esp
  801cde:	68 a8 54 80 00       	push   $0x8054a8
  801ce3:	6a 44                	push   $0x44
  801ce5:	68 48 54 80 00       	push   $0x805448
  801cea:	e8 15 fe ff ff       	call   801b04 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cef:	90                   	nop
  801cf0:	c9                   	leave  
  801cf1:	c3                   	ret    

00801cf2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cf2:	55                   	push   %ebp
  801cf3:	89 e5                	mov    %esp,%ebp
  801cf5:	53                   	push   %ebx
  801cf6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfc:	8b 00                	mov    (%eax),%eax
  801cfe:	8d 48 01             	lea    0x1(%eax),%ecx
  801d01:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d04:	89 0a                	mov    %ecx,(%edx)
  801d06:	8b 55 08             	mov    0x8(%ebp),%edx
  801d09:	88 d1                	mov    %dl,%cl
  801d0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d0e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801d12:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d15:	8b 00                	mov    (%eax),%eax
  801d17:	3d ff 00 00 00       	cmp    $0xff,%eax
  801d1c:	75 30                	jne    801d4e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801d1e:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801d24:	a0 40 62 94 00       	mov    0x946240,%al
  801d29:	0f b6 c0             	movzbl %al,%eax
  801d2c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d2f:	8b 09                	mov    (%ecx),%ecx
  801d31:	89 cb                	mov    %ecx,%ebx
  801d33:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d36:	83 c1 08             	add    $0x8,%ecx
  801d39:	52                   	push   %edx
  801d3a:	50                   	push   %eax
  801d3b:	53                   	push   %ebx
  801d3c:	51                   	push   %ecx
  801d3d:	e8 2a 18 00 00       	call   80356c <sys_cputs>
  801d42:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d48:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d51:	8b 40 04             	mov    0x4(%eax),%eax
  801d54:	8d 50 01             	lea    0x1(%eax),%edx
  801d57:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d5a:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d5d:	90                   	nop
  801d5e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d61:	c9                   	leave  
  801d62:	c3                   	ret    

00801d63 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d63:	55                   	push   %ebp
  801d64:	89 e5                	mov    %esp,%ebp
  801d66:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d6c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d73:	00 00 00 
	b.cnt = 0;
  801d76:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d7d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d80:	ff 75 0c             	pushl  0xc(%ebp)
  801d83:	ff 75 08             	pushl  0x8(%ebp)
  801d86:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d8c:	50                   	push   %eax
  801d8d:	68 f2 1c 80 00       	push   $0x801cf2
  801d92:	e8 5a 02 00 00       	call   801ff1 <vprintfmt>
  801d97:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d9a:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801da0:	a0 40 62 94 00       	mov    0x946240,%al
  801da5:	0f b6 c0             	movzbl %al,%eax
  801da8:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801dae:	52                   	push   %edx
  801daf:	50                   	push   %eax
  801db0:	51                   	push   %ecx
  801db1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801db7:	83 c0 08             	add    $0x8,%eax
  801dba:	50                   	push   %eax
  801dbb:	e8 ac 17 00 00       	call   80356c <sys_cputs>
  801dc0:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801dc3:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801dca:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801dd0:	c9                   	leave  
  801dd1:	c3                   	ret    

00801dd2 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801dd2:	55                   	push   %ebp
  801dd3:	89 e5                	mov    %esp,%ebp
  801dd5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dd8:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801ddf:	8d 45 0c             	lea    0xc(%ebp),%eax
  801de2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801de5:	8b 45 08             	mov    0x8(%ebp),%eax
  801de8:	83 ec 08             	sub    $0x8,%esp
  801deb:	ff 75 f4             	pushl  -0xc(%ebp)
  801dee:	50                   	push   %eax
  801def:	e8 6f ff ff ff       	call   801d63 <vcprintf>
  801df4:	83 c4 10             	add    $0x10,%esp
  801df7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801dfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dfd:	c9                   	leave  
  801dfe:	c3                   	ret    

00801dff <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801dff:	55                   	push   %ebp
  801e00:	89 e5                	mov    %esp,%ebp
  801e02:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801e05:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0f:	c1 e0 08             	shl    $0x8,%eax
  801e12:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801e17:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e1a:	83 c0 04             	add    $0x4,%eax
  801e1d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e23:	83 ec 08             	sub    $0x8,%esp
  801e26:	ff 75 f4             	pushl  -0xc(%ebp)
  801e29:	50                   	push   %eax
  801e2a:	e8 34 ff ff ff       	call   801d63 <vcprintf>
  801e2f:	83 c4 10             	add    $0x10,%esp
  801e32:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e35:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801e3c:	07 00 00 

	return cnt;
  801e3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e42:	c9                   	leave  
  801e43:	c3                   	ret    

00801e44 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e44:	55                   	push   %ebp
  801e45:	89 e5                	mov    %esp,%ebp
  801e47:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e4a:	e8 61 17 00 00       	call   8035b0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e4f:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e52:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e55:	8b 45 08             	mov    0x8(%ebp),%eax
  801e58:	83 ec 08             	sub    $0x8,%esp
  801e5b:	ff 75 f4             	pushl  -0xc(%ebp)
  801e5e:	50                   	push   %eax
  801e5f:	e8 ff fe ff ff       	call   801d63 <vcprintf>
  801e64:	83 c4 10             	add    $0x10,%esp
  801e67:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e6a:	e8 5b 17 00 00       	call   8035ca <sys_unlock_cons>
	return cnt;
  801e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e72:	c9                   	leave  
  801e73:	c3                   	ret    

00801e74 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e74:	55                   	push   %ebp
  801e75:	89 e5                	mov    %esp,%ebp
  801e77:	53                   	push   %ebx
  801e78:	83 ec 14             	sub    $0x14,%esp
  801e7b:	8b 45 10             	mov    0x10(%ebp),%eax
  801e7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e81:	8b 45 14             	mov    0x14(%ebp),%eax
  801e84:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e87:	8b 45 18             	mov    0x18(%ebp),%eax
  801e8a:	ba 00 00 00 00       	mov    $0x0,%edx
  801e8f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e92:	77 55                	ja     801ee9 <printnum+0x75>
  801e94:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e97:	72 05                	jb     801e9e <printnum+0x2a>
  801e99:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e9c:	77 4b                	ja     801ee9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e9e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801ea1:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801ea4:	8b 45 18             	mov    0x18(%ebp),%eax
  801ea7:	ba 00 00 00 00       	mov    $0x0,%edx
  801eac:	52                   	push   %edx
  801ead:	50                   	push   %eax
  801eae:	ff 75 f4             	pushl  -0xc(%ebp)
  801eb1:	ff 75 f0             	pushl  -0x10(%ebp)
  801eb4:	e8 53 27 00 00       	call   80460c <__udivdi3>
  801eb9:	83 c4 10             	add    $0x10,%esp
  801ebc:	83 ec 04             	sub    $0x4,%esp
  801ebf:	ff 75 20             	pushl  0x20(%ebp)
  801ec2:	53                   	push   %ebx
  801ec3:	ff 75 18             	pushl  0x18(%ebp)
  801ec6:	52                   	push   %edx
  801ec7:	50                   	push   %eax
  801ec8:	ff 75 0c             	pushl  0xc(%ebp)
  801ecb:	ff 75 08             	pushl  0x8(%ebp)
  801ece:	e8 a1 ff ff ff       	call   801e74 <printnum>
  801ed3:	83 c4 20             	add    $0x20,%esp
  801ed6:	eb 1a                	jmp    801ef2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801ed8:	83 ec 08             	sub    $0x8,%esp
  801edb:	ff 75 0c             	pushl  0xc(%ebp)
  801ede:	ff 75 20             	pushl  0x20(%ebp)
  801ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee4:	ff d0                	call   *%eax
  801ee6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ee9:	ff 4d 1c             	decl   0x1c(%ebp)
  801eec:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801ef0:	7f e6                	jg     801ed8 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801ef2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ef5:	bb 00 00 00 00       	mov    $0x0,%ebx
  801efa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801efd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f00:	53                   	push   %ebx
  801f01:	51                   	push   %ecx
  801f02:	52                   	push   %edx
  801f03:	50                   	push   %eax
  801f04:	e8 13 28 00 00       	call   80471c <__umoddi3>
  801f09:	83 c4 10             	add    $0x10,%esp
  801f0c:	05 14 57 80 00       	add    $0x805714,%eax
  801f11:	8a 00                	mov    (%eax),%al
  801f13:	0f be c0             	movsbl %al,%eax
  801f16:	83 ec 08             	sub    $0x8,%esp
  801f19:	ff 75 0c             	pushl  0xc(%ebp)
  801f1c:	50                   	push   %eax
  801f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f20:	ff d0                	call   *%eax
  801f22:	83 c4 10             	add    $0x10,%esp
}
  801f25:	90                   	nop
  801f26:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f29:	c9                   	leave  
  801f2a:	c3                   	ret    

00801f2b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f2b:	55                   	push   %ebp
  801f2c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f2e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f32:	7e 1c                	jle    801f50 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f34:	8b 45 08             	mov    0x8(%ebp),%eax
  801f37:	8b 00                	mov    (%eax),%eax
  801f39:	8d 50 08             	lea    0x8(%eax),%edx
  801f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3f:	89 10                	mov    %edx,(%eax)
  801f41:	8b 45 08             	mov    0x8(%ebp),%eax
  801f44:	8b 00                	mov    (%eax),%eax
  801f46:	83 e8 08             	sub    $0x8,%eax
  801f49:	8b 50 04             	mov    0x4(%eax),%edx
  801f4c:	8b 00                	mov    (%eax),%eax
  801f4e:	eb 40                	jmp    801f90 <getuint+0x65>
	else if (lflag)
  801f50:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f54:	74 1e                	je     801f74 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f56:	8b 45 08             	mov    0x8(%ebp),%eax
  801f59:	8b 00                	mov    (%eax),%eax
  801f5b:	8d 50 04             	lea    0x4(%eax),%edx
  801f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f61:	89 10                	mov    %edx,(%eax)
  801f63:	8b 45 08             	mov    0x8(%ebp),%eax
  801f66:	8b 00                	mov    (%eax),%eax
  801f68:	83 e8 04             	sub    $0x4,%eax
  801f6b:	8b 00                	mov    (%eax),%eax
  801f6d:	ba 00 00 00 00       	mov    $0x0,%edx
  801f72:	eb 1c                	jmp    801f90 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f74:	8b 45 08             	mov    0x8(%ebp),%eax
  801f77:	8b 00                	mov    (%eax),%eax
  801f79:	8d 50 04             	lea    0x4(%eax),%edx
  801f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7f:	89 10                	mov    %edx,(%eax)
  801f81:	8b 45 08             	mov    0x8(%ebp),%eax
  801f84:	8b 00                	mov    (%eax),%eax
  801f86:	83 e8 04             	sub    $0x4,%eax
  801f89:	8b 00                	mov    (%eax),%eax
  801f8b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f90:	5d                   	pop    %ebp
  801f91:	c3                   	ret    

00801f92 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f95:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f99:	7e 1c                	jle    801fb7 <getint+0x25>
		return va_arg(*ap, long long);
  801f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9e:	8b 00                	mov    (%eax),%eax
  801fa0:	8d 50 08             	lea    0x8(%eax),%edx
  801fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa6:	89 10                	mov    %edx,(%eax)
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	8b 00                	mov    (%eax),%eax
  801fad:	83 e8 08             	sub    $0x8,%eax
  801fb0:	8b 50 04             	mov    0x4(%eax),%edx
  801fb3:	8b 00                	mov    (%eax),%eax
  801fb5:	eb 38                	jmp    801fef <getint+0x5d>
	else if (lflag)
  801fb7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801fbb:	74 1a                	je     801fd7 <getint+0x45>
		return va_arg(*ap, long);
  801fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc0:	8b 00                	mov    (%eax),%eax
  801fc2:	8d 50 04             	lea    0x4(%eax),%edx
  801fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc8:	89 10                	mov    %edx,(%eax)
  801fca:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcd:	8b 00                	mov    (%eax),%eax
  801fcf:	83 e8 04             	sub    $0x4,%eax
  801fd2:	8b 00                	mov    (%eax),%eax
  801fd4:	99                   	cltd   
  801fd5:	eb 18                	jmp    801fef <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fda:	8b 00                	mov    (%eax),%eax
  801fdc:	8d 50 04             	lea    0x4(%eax),%edx
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	89 10                	mov    %edx,(%eax)
  801fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe7:	8b 00                	mov    (%eax),%eax
  801fe9:	83 e8 04             	sub    $0x4,%eax
  801fec:	8b 00                	mov    (%eax),%eax
  801fee:	99                   	cltd   
}
  801fef:	5d                   	pop    %ebp
  801ff0:	c3                   	ret    

00801ff1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
  801ff4:	56                   	push   %esi
  801ff5:	53                   	push   %ebx
  801ff6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff9:	eb 17                	jmp    802012 <vprintfmt+0x21>
			if (ch == '\0')
  801ffb:	85 db                	test   %ebx,%ebx
  801ffd:	0f 84 c1 03 00 00    	je     8023c4 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802003:	83 ec 08             	sub    $0x8,%esp
  802006:	ff 75 0c             	pushl  0xc(%ebp)
  802009:	53                   	push   %ebx
  80200a:	8b 45 08             	mov    0x8(%ebp),%eax
  80200d:	ff d0                	call   *%eax
  80200f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802012:	8b 45 10             	mov    0x10(%ebp),%eax
  802015:	8d 50 01             	lea    0x1(%eax),%edx
  802018:	89 55 10             	mov    %edx,0x10(%ebp)
  80201b:	8a 00                	mov    (%eax),%al
  80201d:	0f b6 d8             	movzbl %al,%ebx
  802020:	83 fb 25             	cmp    $0x25,%ebx
  802023:	75 d6                	jne    801ffb <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802025:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802029:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802030:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802037:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80203e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802045:	8b 45 10             	mov    0x10(%ebp),%eax
  802048:	8d 50 01             	lea    0x1(%eax),%edx
  80204b:	89 55 10             	mov    %edx,0x10(%ebp)
  80204e:	8a 00                	mov    (%eax),%al
  802050:	0f b6 d8             	movzbl %al,%ebx
  802053:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802056:	83 f8 5b             	cmp    $0x5b,%eax
  802059:	0f 87 3d 03 00 00    	ja     80239c <vprintfmt+0x3ab>
  80205f:	8b 04 85 38 57 80 00 	mov    0x805738(,%eax,4),%eax
  802066:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802068:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80206c:	eb d7                	jmp    802045 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80206e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802072:	eb d1                	jmp    802045 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802074:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80207b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80207e:	89 d0                	mov    %edx,%eax
  802080:	c1 e0 02             	shl    $0x2,%eax
  802083:	01 d0                	add    %edx,%eax
  802085:	01 c0                	add    %eax,%eax
  802087:	01 d8                	add    %ebx,%eax
  802089:	83 e8 30             	sub    $0x30,%eax
  80208c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80208f:	8b 45 10             	mov    0x10(%ebp),%eax
  802092:	8a 00                	mov    (%eax),%al
  802094:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802097:	83 fb 2f             	cmp    $0x2f,%ebx
  80209a:	7e 3e                	jle    8020da <vprintfmt+0xe9>
  80209c:	83 fb 39             	cmp    $0x39,%ebx
  80209f:	7f 39                	jg     8020da <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8020a1:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8020a4:	eb d5                	jmp    80207b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8020a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8020a9:	83 c0 04             	add    $0x4,%eax
  8020ac:	89 45 14             	mov    %eax,0x14(%ebp)
  8020af:	8b 45 14             	mov    0x14(%ebp),%eax
  8020b2:	83 e8 04             	sub    $0x4,%eax
  8020b5:	8b 00                	mov    (%eax),%eax
  8020b7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8020ba:	eb 1f                	jmp    8020db <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8020bc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020c0:	79 83                	jns    802045 <vprintfmt+0x54>
				width = 0;
  8020c2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020c9:	e9 77 ff ff ff       	jmp    802045 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020ce:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020d5:	e9 6b ff ff ff       	jmp    802045 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020da:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020db:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020df:	0f 89 60 ff ff ff    	jns    802045 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020eb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020f2:	e9 4e ff ff ff       	jmp    802045 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020f7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020fa:	e9 46 ff ff ff       	jmp    802045 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020ff:	8b 45 14             	mov    0x14(%ebp),%eax
  802102:	83 c0 04             	add    $0x4,%eax
  802105:	89 45 14             	mov    %eax,0x14(%ebp)
  802108:	8b 45 14             	mov    0x14(%ebp),%eax
  80210b:	83 e8 04             	sub    $0x4,%eax
  80210e:	8b 00                	mov    (%eax),%eax
  802110:	83 ec 08             	sub    $0x8,%esp
  802113:	ff 75 0c             	pushl  0xc(%ebp)
  802116:	50                   	push   %eax
  802117:	8b 45 08             	mov    0x8(%ebp),%eax
  80211a:	ff d0                	call   *%eax
  80211c:	83 c4 10             	add    $0x10,%esp
			break;
  80211f:	e9 9b 02 00 00       	jmp    8023bf <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802124:	8b 45 14             	mov    0x14(%ebp),%eax
  802127:	83 c0 04             	add    $0x4,%eax
  80212a:	89 45 14             	mov    %eax,0x14(%ebp)
  80212d:	8b 45 14             	mov    0x14(%ebp),%eax
  802130:	83 e8 04             	sub    $0x4,%eax
  802133:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802135:	85 db                	test   %ebx,%ebx
  802137:	79 02                	jns    80213b <vprintfmt+0x14a>
				err = -err;
  802139:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80213b:	83 fb 64             	cmp    $0x64,%ebx
  80213e:	7f 0b                	jg     80214b <vprintfmt+0x15a>
  802140:	8b 34 9d 80 55 80 00 	mov    0x805580(,%ebx,4),%esi
  802147:	85 f6                	test   %esi,%esi
  802149:	75 19                	jne    802164 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80214b:	53                   	push   %ebx
  80214c:	68 25 57 80 00       	push   $0x805725
  802151:	ff 75 0c             	pushl  0xc(%ebp)
  802154:	ff 75 08             	pushl  0x8(%ebp)
  802157:	e8 70 02 00 00       	call   8023cc <printfmt>
  80215c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80215f:	e9 5b 02 00 00       	jmp    8023bf <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802164:	56                   	push   %esi
  802165:	68 2e 57 80 00       	push   $0x80572e
  80216a:	ff 75 0c             	pushl  0xc(%ebp)
  80216d:	ff 75 08             	pushl  0x8(%ebp)
  802170:	e8 57 02 00 00       	call   8023cc <printfmt>
  802175:	83 c4 10             	add    $0x10,%esp
			break;
  802178:	e9 42 02 00 00       	jmp    8023bf <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80217d:	8b 45 14             	mov    0x14(%ebp),%eax
  802180:	83 c0 04             	add    $0x4,%eax
  802183:	89 45 14             	mov    %eax,0x14(%ebp)
  802186:	8b 45 14             	mov    0x14(%ebp),%eax
  802189:	83 e8 04             	sub    $0x4,%eax
  80218c:	8b 30                	mov    (%eax),%esi
  80218e:	85 f6                	test   %esi,%esi
  802190:	75 05                	jne    802197 <vprintfmt+0x1a6>
				p = "(null)";
  802192:	be 31 57 80 00       	mov    $0x805731,%esi
			if (width > 0 && padc != '-')
  802197:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80219b:	7e 6d                	jle    80220a <vprintfmt+0x219>
  80219d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8021a1:	74 67                	je     80220a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8021a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a6:	83 ec 08             	sub    $0x8,%esp
  8021a9:	50                   	push   %eax
  8021aa:	56                   	push   %esi
  8021ab:	e8 1e 03 00 00       	call   8024ce <strnlen>
  8021b0:	83 c4 10             	add    $0x10,%esp
  8021b3:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8021b6:	eb 16                	jmp    8021ce <vprintfmt+0x1dd>
					putch(padc, putdat);
  8021b8:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8021bc:	83 ec 08             	sub    $0x8,%esp
  8021bf:	ff 75 0c             	pushl  0xc(%ebp)
  8021c2:	50                   	push   %eax
  8021c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c6:	ff d0                	call   *%eax
  8021c8:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021cb:	ff 4d e4             	decl   -0x1c(%ebp)
  8021ce:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021d2:	7f e4                	jg     8021b8 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021d4:	eb 34                	jmp    80220a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021d6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021da:	74 1c                	je     8021f8 <vprintfmt+0x207>
  8021dc:	83 fb 1f             	cmp    $0x1f,%ebx
  8021df:	7e 05                	jle    8021e6 <vprintfmt+0x1f5>
  8021e1:	83 fb 7e             	cmp    $0x7e,%ebx
  8021e4:	7e 12                	jle    8021f8 <vprintfmt+0x207>
					putch('?', putdat);
  8021e6:	83 ec 08             	sub    $0x8,%esp
  8021e9:	ff 75 0c             	pushl  0xc(%ebp)
  8021ec:	6a 3f                	push   $0x3f
  8021ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f1:	ff d0                	call   *%eax
  8021f3:	83 c4 10             	add    $0x10,%esp
  8021f6:	eb 0f                	jmp    802207 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021f8:	83 ec 08             	sub    $0x8,%esp
  8021fb:	ff 75 0c             	pushl  0xc(%ebp)
  8021fe:	53                   	push   %ebx
  8021ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802202:	ff d0                	call   *%eax
  802204:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802207:	ff 4d e4             	decl   -0x1c(%ebp)
  80220a:	89 f0                	mov    %esi,%eax
  80220c:	8d 70 01             	lea    0x1(%eax),%esi
  80220f:	8a 00                	mov    (%eax),%al
  802211:	0f be d8             	movsbl %al,%ebx
  802214:	85 db                	test   %ebx,%ebx
  802216:	74 24                	je     80223c <vprintfmt+0x24b>
  802218:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80221c:	78 b8                	js     8021d6 <vprintfmt+0x1e5>
  80221e:	ff 4d e0             	decl   -0x20(%ebp)
  802221:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802225:	79 af                	jns    8021d6 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802227:	eb 13                	jmp    80223c <vprintfmt+0x24b>
				putch(' ', putdat);
  802229:	83 ec 08             	sub    $0x8,%esp
  80222c:	ff 75 0c             	pushl  0xc(%ebp)
  80222f:	6a 20                	push   $0x20
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	ff d0                	call   *%eax
  802236:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802239:	ff 4d e4             	decl   -0x1c(%ebp)
  80223c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802240:	7f e7                	jg     802229 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802242:	e9 78 01 00 00       	jmp    8023bf <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802247:	83 ec 08             	sub    $0x8,%esp
  80224a:	ff 75 e8             	pushl  -0x18(%ebp)
  80224d:	8d 45 14             	lea    0x14(%ebp),%eax
  802250:	50                   	push   %eax
  802251:	e8 3c fd ff ff       	call   801f92 <getint>
  802256:	83 c4 10             	add    $0x10,%esp
  802259:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80225c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80225f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802262:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802265:	85 d2                	test   %edx,%edx
  802267:	79 23                	jns    80228c <vprintfmt+0x29b>
				putch('-', putdat);
  802269:	83 ec 08             	sub    $0x8,%esp
  80226c:	ff 75 0c             	pushl  0xc(%ebp)
  80226f:	6a 2d                	push   $0x2d
  802271:	8b 45 08             	mov    0x8(%ebp),%eax
  802274:	ff d0                	call   *%eax
  802276:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802279:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80227c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80227f:	f7 d8                	neg    %eax
  802281:	83 d2 00             	adc    $0x0,%edx
  802284:	f7 da                	neg    %edx
  802286:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802289:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80228c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802293:	e9 bc 00 00 00       	jmp    802354 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802298:	83 ec 08             	sub    $0x8,%esp
  80229b:	ff 75 e8             	pushl  -0x18(%ebp)
  80229e:	8d 45 14             	lea    0x14(%ebp),%eax
  8022a1:	50                   	push   %eax
  8022a2:	e8 84 fc ff ff       	call   801f2b <getuint>
  8022a7:	83 c4 10             	add    $0x10,%esp
  8022aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8022b0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8022b7:	e9 98 00 00 00       	jmp    802354 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8022bc:	83 ec 08             	sub    $0x8,%esp
  8022bf:	ff 75 0c             	pushl  0xc(%ebp)
  8022c2:	6a 58                	push   $0x58
  8022c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c7:	ff d0                	call   *%eax
  8022c9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022cc:	83 ec 08             	sub    $0x8,%esp
  8022cf:	ff 75 0c             	pushl  0xc(%ebp)
  8022d2:	6a 58                	push   $0x58
  8022d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d7:	ff d0                	call   *%eax
  8022d9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022dc:	83 ec 08             	sub    $0x8,%esp
  8022df:	ff 75 0c             	pushl  0xc(%ebp)
  8022e2:	6a 58                	push   $0x58
  8022e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e7:	ff d0                	call   *%eax
  8022e9:	83 c4 10             	add    $0x10,%esp
			break;
  8022ec:	e9 ce 00 00 00       	jmp    8023bf <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022f1:	83 ec 08             	sub    $0x8,%esp
  8022f4:	ff 75 0c             	pushl  0xc(%ebp)
  8022f7:	6a 30                	push   $0x30
  8022f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fc:	ff d0                	call   *%eax
  8022fe:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802301:	83 ec 08             	sub    $0x8,%esp
  802304:	ff 75 0c             	pushl  0xc(%ebp)
  802307:	6a 78                	push   $0x78
  802309:	8b 45 08             	mov    0x8(%ebp),%eax
  80230c:	ff d0                	call   *%eax
  80230e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802311:	8b 45 14             	mov    0x14(%ebp),%eax
  802314:	83 c0 04             	add    $0x4,%eax
  802317:	89 45 14             	mov    %eax,0x14(%ebp)
  80231a:	8b 45 14             	mov    0x14(%ebp),%eax
  80231d:	83 e8 04             	sub    $0x4,%eax
  802320:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802322:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802325:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80232c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802333:	eb 1f                	jmp    802354 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802335:	83 ec 08             	sub    $0x8,%esp
  802338:	ff 75 e8             	pushl  -0x18(%ebp)
  80233b:	8d 45 14             	lea    0x14(%ebp),%eax
  80233e:	50                   	push   %eax
  80233f:	e8 e7 fb ff ff       	call   801f2b <getuint>
  802344:	83 c4 10             	add    $0x10,%esp
  802347:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80234a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80234d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802354:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802358:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80235b:	83 ec 04             	sub    $0x4,%esp
  80235e:	52                   	push   %edx
  80235f:	ff 75 e4             	pushl  -0x1c(%ebp)
  802362:	50                   	push   %eax
  802363:	ff 75 f4             	pushl  -0xc(%ebp)
  802366:	ff 75 f0             	pushl  -0x10(%ebp)
  802369:	ff 75 0c             	pushl  0xc(%ebp)
  80236c:	ff 75 08             	pushl  0x8(%ebp)
  80236f:	e8 00 fb ff ff       	call   801e74 <printnum>
  802374:	83 c4 20             	add    $0x20,%esp
			break;
  802377:	eb 46                	jmp    8023bf <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802379:	83 ec 08             	sub    $0x8,%esp
  80237c:	ff 75 0c             	pushl  0xc(%ebp)
  80237f:	53                   	push   %ebx
  802380:	8b 45 08             	mov    0x8(%ebp),%eax
  802383:	ff d0                	call   *%eax
  802385:	83 c4 10             	add    $0x10,%esp
			break;
  802388:	eb 35                	jmp    8023bf <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80238a:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802391:	eb 2c                	jmp    8023bf <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802393:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80239a:	eb 23                	jmp    8023bf <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80239c:	83 ec 08             	sub    $0x8,%esp
  80239f:	ff 75 0c             	pushl  0xc(%ebp)
  8023a2:	6a 25                	push   $0x25
  8023a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a7:	ff d0                	call   *%eax
  8023a9:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8023ac:	ff 4d 10             	decl   0x10(%ebp)
  8023af:	eb 03                	jmp    8023b4 <vprintfmt+0x3c3>
  8023b1:	ff 4d 10             	decl   0x10(%ebp)
  8023b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8023b7:	48                   	dec    %eax
  8023b8:	8a 00                	mov    (%eax),%al
  8023ba:	3c 25                	cmp    $0x25,%al
  8023bc:	75 f3                	jne    8023b1 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8023be:	90                   	nop
		}
	}
  8023bf:	e9 35 fc ff ff       	jmp    801ff9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023c4:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023c5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023c8:	5b                   	pop    %ebx
  8023c9:	5e                   	pop    %esi
  8023ca:	5d                   	pop    %ebp
  8023cb:	c3                   	ret    

008023cc <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023cc:	55                   	push   %ebp
  8023cd:	89 e5                	mov    %esp,%ebp
  8023cf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023d2:	8d 45 10             	lea    0x10(%ebp),%eax
  8023d5:	83 c0 04             	add    $0x4,%eax
  8023d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023db:	8b 45 10             	mov    0x10(%ebp),%eax
  8023de:	ff 75 f4             	pushl  -0xc(%ebp)
  8023e1:	50                   	push   %eax
  8023e2:	ff 75 0c             	pushl  0xc(%ebp)
  8023e5:	ff 75 08             	pushl  0x8(%ebp)
  8023e8:	e8 04 fc ff ff       	call   801ff1 <vprintfmt>
  8023ed:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023f0:	90                   	nop
  8023f1:	c9                   	leave  
  8023f2:	c3                   	ret    

008023f3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023f3:	55                   	push   %ebp
  8023f4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f9:	8b 40 08             	mov    0x8(%eax),%eax
  8023fc:	8d 50 01             	lea    0x1(%eax),%edx
  8023ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802402:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802405:	8b 45 0c             	mov    0xc(%ebp),%eax
  802408:	8b 10                	mov    (%eax),%edx
  80240a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80240d:	8b 40 04             	mov    0x4(%eax),%eax
  802410:	39 c2                	cmp    %eax,%edx
  802412:	73 12                	jae    802426 <sprintputch+0x33>
		*b->buf++ = ch;
  802414:	8b 45 0c             	mov    0xc(%ebp),%eax
  802417:	8b 00                	mov    (%eax),%eax
  802419:	8d 48 01             	lea    0x1(%eax),%ecx
  80241c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241f:	89 0a                	mov    %ecx,(%edx)
  802421:	8b 55 08             	mov    0x8(%ebp),%edx
  802424:	88 10                	mov    %dl,(%eax)
}
  802426:	90                   	nop
  802427:	5d                   	pop    %ebp
  802428:	c3                   	ret    

00802429 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802429:	55                   	push   %ebp
  80242a:	89 e5                	mov    %esp,%ebp
  80242c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80242f:	8b 45 08             	mov    0x8(%ebp),%eax
  802432:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802435:	8b 45 0c             	mov    0xc(%ebp),%eax
  802438:	8d 50 ff             	lea    -0x1(%eax),%edx
  80243b:	8b 45 08             	mov    0x8(%ebp),%eax
  80243e:	01 d0                	add    %edx,%eax
  802440:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802443:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80244a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80244e:	74 06                	je     802456 <vsnprintf+0x2d>
  802450:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802454:	7f 07                	jg     80245d <vsnprintf+0x34>
		return -E_INVAL;
  802456:	b8 03 00 00 00       	mov    $0x3,%eax
  80245b:	eb 20                	jmp    80247d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80245d:	ff 75 14             	pushl  0x14(%ebp)
  802460:	ff 75 10             	pushl  0x10(%ebp)
  802463:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802466:	50                   	push   %eax
  802467:	68 f3 23 80 00       	push   $0x8023f3
  80246c:	e8 80 fb ff ff       	call   801ff1 <vprintfmt>
  802471:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802474:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802477:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80247a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80247d:	c9                   	leave  
  80247e:	c3                   	ret    

0080247f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80247f:	55                   	push   %ebp
  802480:	89 e5                	mov    %esp,%ebp
  802482:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802485:	8d 45 10             	lea    0x10(%ebp),%eax
  802488:	83 c0 04             	add    $0x4,%eax
  80248b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80248e:	8b 45 10             	mov    0x10(%ebp),%eax
  802491:	ff 75 f4             	pushl  -0xc(%ebp)
  802494:	50                   	push   %eax
  802495:	ff 75 0c             	pushl  0xc(%ebp)
  802498:	ff 75 08             	pushl  0x8(%ebp)
  80249b:	e8 89 ff ff ff       	call   802429 <vsnprintf>
  8024a0:	83 c4 10             	add    $0x10,%esp
  8024a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8024a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024a9:	c9                   	leave  
  8024aa:	c3                   	ret    

008024ab <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8024ab:	55                   	push   %ebp
  8024ac:	89 e5                	mov    %esp,%ebp
  8024ae:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8024b1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024b8:	eb 06                	jmp    8024c0 <strlen+0x15>
		n++;
  8024ba:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8024bd:	ff 45 08             	incl   0x8(%ebp)
  8024c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c3:	8a 00                	mov    (%eax),%al
  8024c5:	84 c0                	test   %al,%al
  8024c7:	75 f1                	jne    8024ba <strlen+0xf>
		n++;
	return n;
  8024c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024cc:	c9                   	leave  
  8024cd:	c3                   	ret    

008024ce <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024ce:	55                   	push   %ebp
  8024cf:	89 e5                	mov    %esp,%ebp
  8024d1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024d4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024db:	eb 09                	jmp    8024e6 <strnlen+0x18>
		n++;
  8024dd:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024e0:	ff 45 08             	incl   0x8(%ebp)
  8024e3:	ff 4d 0c             	decl   0xc(%ebp)
  8024e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024ea:	74 09                	je     8024f5 <strnlen+0x27>
  8024ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ef:	8a 00                	mov    (%eax),%al
  8024f1:	84 c0                	test   %al,%al
  8024f3:	75 e8                	jne    8024dd <strnlen+0xf>
		n++;
	return n;
  8024f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024f8:	c9                   	leave  
  8024f9:	c3                   	ret    

008024fa <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024fa:	55                   	push   %ebp
  8024fb:	89 e5                	mov    %esp,%ebp
  8024fd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802500:	8b 45 08             	mov    0x8(%ebp),%eax
  802503:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802506:	90                   	nop
  802507:	8b 45 08             	mov    0x8(%ebp),%eax
  80250a:	8d 50 01             	lea    0x1(%eax),%edx
  80250d:	89 55 08             	mov    %edx,0x8(%ebp)
  802510:	8b 55 0c             	mov    0xc(%ebp),%edx
  802513:	8d 4a 01             	lea    0x1(%edx),%ecx
  802516:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802519:	8a 12                	mov    (%edx),%dl
  80251b:	88 10                	mov    %dl,(%eax)
  80251d:	8a 00                	mov    (%eax),%al
  80251f:	84 c0                	test   %al,%al
  802521:	75 e4                	jne    802507 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802523:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802526:	c9                   	leave  
  802527:	c3                   	ret    

00802528 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802528:	55                   	push   %ebp
  802529:	89 e5                	mov    %esp,%ebp
  80252b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80252e:	8b 45 08             	mov    0x8(%ebp),%eax
  802531:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802534:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80253b:	eb 1f                	jmp    80255c <strncpy+0x34>
		*dst++ = *src;
  80253d:	8b 45 08             	mov    0x8(%ebp),%eax
  802540:	8d 50 01             	lea    0x1(%eax),%edx
  802543:	89 55 08             	mov    %edx,0x8(%ebp)
  802546:	8b 55 0c             	mov    0xc(%ebp),%edx
  802549:	8a 12                	mov    (%edx),%dl
  80254b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80254d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802550:	8a 00                	mov    (%eax),%al
  802552:	84 c0                	test   %al,%al
  802554:	74 03                	je     802559 <strncpy+0x31>
			src++;
  802556:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802559:	ff 45 fc             	incl   -0x4(%ebp)
  80255c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80255f:	3b 45 10             	cmp    0x10(%ebp),%eax
  802562:	72 d9                	jb     80253d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802564:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802567:	c9                   	leave  
  802568:	c3                   	ret    

00802569 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802569:	55                   	push   %ebp
  80256a:	89 e5                	mov    %esp,%ebp
  80256c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802575:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802579:	74 30                	je     8025ab <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80257b:	eb 16                	jmp    802593 <strlcpy+0x2a>
			*dst++ = *src++;
  80257d:	8b 45 08             	mov    0x8(%ebp),%eax
  802580:	8d 50 01             	lea    0x1(%eax),%edx
  802583:	89 55 08             	mov    %edx,0x8(%ebp)
  802586:	8b 55 0c             	mov    0xc(%ebp),%edx
  802589:	8d 4a 01             	lea    0x1(%edx),%ecx
  80258c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80258f:	8a 12                	mov    (%edx),%dl
  802591:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802593:	ff 4d 10             	decl   0x10(%ebp)
  802596:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80259a:	74 09                	je     8025a5 <strlcpy+0x3c>
  80259c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259f:	8a 00                	mov    (%eax),%al
  8025a1:	84 c0                	test   %al,%al
  8025a3:	75 d8                	jne    80257d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8025a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a8:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8025ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8025ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025b1:	29 c2                	sub    %eax,%edx
  8025b3:	89 d0                	mov    %edx,%eax
}
  8025b5:	c9                   	leave  
  8025b6:	c3                   	ret    

008025b7 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8025b7:	55                   	push   %ebp
  8025b8:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8025ba:	eb 06                	jmp    8025c2 <strcmp+0xb>
		p++, q++;
  8025bc:	ff 45 08             	incl   0x8(%ebp)
  8025bf:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c5:	8a 00                	mov    (%eax),%al
  8025c7:	84 c0                	test   %al,%al
  8025c9:	74 0e                	je     8025d9 <strcmp+0x22>
  8025cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ce:	8a 10                	mov    (%eax),%dl
  8025d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025d3:	8a 00                	mov    (%eax),%al
  8025d5:	38 c2                	cmp    %al,%dl
  8025d7:	74 e3                	je     8025bc <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025dc:	8a 00                	mov    (%eax),%al
  8025de:	0f b6 d0             	movzbl %al,%edx
  8025e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e4:	8a 00                	mov    (%eax),%al
  8025e6:	0f b6 c0             	movzbl %al,%eax
  8025e9:	29 c2                	sub    %eax,%edx
  8025eb:	89 d0                	mov    %edx,%eax
}
  8025ed:	5d                   	pop    %ebp
  8025ee:	c3                   	ret    

008025ef <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025ef:	55                   	push   %ebp
  8025f0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025f2:	eb 09                	jmp    8025fd <strncmp+0xe>
		n--, p++, q++;
  8025f4:	ff 4d 10             	decl   0x10(%ebp)
  8025f7:	ff 45 08             	incl   0x8(%ebp)
  8025fa:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802601:	74 17                	je     80261a <strncmp+0x2b>
  802603:	8b 45 08             	mov    0x8(%ebp),%eax
  802606:	8a 00                	mov    (%eax),%al
  802608:	84 c0                	test   %al,%al
  80260a:	74 0e                	je     80261a <strncmp+0x2b>
  80260c:	8b 45 08             	mov    0x8(%ebp),%eax
  80260f:	8a 10                	mov    (%eax),%dl
  802611:	8b 45 0c             	mov    0xc(%ebp),%eax
  802614:	8a 00                	mov    (%eax),%al
  802616:	38 c2                	cmp    %al,%dl
  802618:	74 da                	je     8025f4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80261a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80261e:	75 07                	jne    802627 <strncmp+0x38>
		return 0;
  802620:	b8 00 00 00 00       	mov    $0x0,%eax
  802625:	eb 14                	jmp    80263b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802627:	8b 45 08             	mov    0x8(%ebp),%eax
  80262a:	8a 00                	mov    (%eax),%al
  80262c:	0f b6 d0             	movzbl %al,%edx
  80262f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802632:	8a 00                	mov    (%eax),%al
  802634:	0f b6 c0             	movzbl %al,%eax
  802637:	29 c2                	sub    %eax,%edx
  802639:	89 d0                	mov    %edx,%eax
}
  80263b:	5d                   	pop    %ebp
  80263c:	c3                   	ret    

0080263d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80263d:	55                   	push   %ebp
  80263e:	89 e5                	mov    %esp,%ebp
  802640:	83 ec 04             	sub    $0x4,%esp
  802643:	8b 45 0c             	mov    0xc(%ebp),%eax
  802646:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802649:	eb 12                	jmp    80265d <strchr+0x20>
		if (*s == c)
  80264b:	8b 45 08             	mov    0x8(%ebp),%eax
  80264e:	8a 00                	mov    (%eax),%al
  802650:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802653:	75 05                	jne    80265a <strchr+0x1d>
			return (char *) s;
  802655:	8b 45 08             	mov    0x8(%ebp),%eax
  802658:	eb 11                	jmp    80266b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80265a:	ff 45 08             	incl   0x8(%ebp)
  80265d:	8b 45 08             	mov    0x8(%ebp),%eax
  802660:	8a 00                	mov    (%eax),%al
  802662:	84 c0                	test   %al,%al
  802664:	75 e5                	jne    80264b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802666:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80266b:	c9                   	leave  
  80266c:	c3                   	ret    

0080266d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80266d:	55                   	push   %ebp
  80266e:	89 e5                	mov    %esp,%ebp
  802670:	83 ec 04             	sub    $0x4,%esp
  802673:	8b 45 0c             	mov    0xc(%ebp),%eax
  802676:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802679:	eb 0d                	jmp    802688 <strfind+0x1b>
		if (*s == c)
  80267b:	8b 45 08             	mov    0x8(%ebp),%eax
  80267e:	8a 00                	mov    (%eax),%al
  802680:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802683:	74 0e                	je     802693 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802685:	ff 45 08             	incl   0x8(%ebp)
  802688:	8b 45 08             	mov    0x8(%ebp),%eax
  80268b:	8a 00                	mov    (%eax),%al
  80268d:	84 c0                	test   %al,%al
  80268f:	75 ea                	jne    80267b <strfind+0xe>
  802691:	eb 01                	jmp    802694 <strfind+0x27>
		if (*s == c)
			break;
  802693:	90                   	nop
	return (char *) s;
  802694:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802697:	c9                   	leave  
  802698:	c3                   	ret    

00802699 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802699:	55                   	push   %ebp
  80269a:	89 e5                	mov    %esp,%ebp
  80269c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80269f:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8026a5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026a9:	76 63                	jbe    80270e <memset+0x75>
		uint64 data_block = c;
  8026ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026ae:	99                   	cltd   
  8026af:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026b2:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8026b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026bb:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8026bf:	c1 e0 08             	shl    $0x8,%eax
  8026c2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026c5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ce:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026d2:	c1 e0 10             	shl    $0x10,%eax
  8026d5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026d8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026e1:	89 c2                	mov    %eax,%edx
  8026e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8026e8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026eb:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026ee:	eb 18                	jmp    802708 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026f0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026f3:	8d 41 08             	lea    0x8(%ecx),%eax
  8026f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ff:	89 01                	mov    %eax,(%ecx)
  802701:	89 51 04             	mov    %edx,0x4(%ecx)
  802704:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802708:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80270c:	77 e2                	ja     8026f0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80270e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802712:	74 23                	je     802737 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802714:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802717:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80271a:	eb 0e                	jmp    80272a <memset+0x91>
			*p8++ = (uint8)c;
  80271c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80271f:	8d 50 01             	lea    0x1(%eax),%edx
  802722:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802725:	8b 55 0c             	mov    0xc(%ebp),%edx
  802728:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80272a:	8b 45 10             	mov    0x10(%ebp),%eax
  80272d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802730:	89 55 10             	mov    %edx,0x10(%ebp)
  802733:	85 c0                	test   %eax,%eax
  802735:	75 e5                	jne    80271c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802737:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80273a:	c9                   	leave  
  80273b:	c3                   	ret    

0080273c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80273c:	55                   	push   %ebp
  80273d:	89 e5                	mov    %esp,%ebp
  80273f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802742:	8b 45 0c             	mov    0xc(%ebp),%eax
  802745:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802748:	8b 45 08             	mov    0x8(%ebp),%eax
  80274b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80274e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802752:	76 24                	jbe    802778 <memcpy+0x3c>
		while(n >= 8){
  802754:	eb 1c                	jmp    802772 <memcpy+0x36>
			*d64 = *s64;
  802756:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802759:	8b 50 04             	mov    0x4(%eax),%edx
  80275c:	8b 00                	mov    (%eax),%eax
  80275e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802761:	89 01                	mov    %eax,(%ecx)
  802763:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802766:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80276a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80276e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802772:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802776:	77 de                	ja     802756 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802778:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80277c:	74 31                	je     8027af <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80277e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802781:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802784:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802787:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80278a:	eb 16                	jmp    8027a2 <memcpy+0x66>
			*d8++ = *s8++;
  80278c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278f:	8d 50 01             	lea    0x1(%eax),%edx
  802792:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802795:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802798:	8d 4a 01             	lea    0x1(%edx),%ecx
  80279b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80279e:	8a 12                	mov    (%edx),%dl
  8027a0:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8027a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8027a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8027ab:	85 c0                	test   %eax,%eax
  8027ad:	75 dd                	jne    80278c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8027af:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027b2:	c9                   	leave  
  8027b3:	c3                   	ret    

008027b4 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8027b4:	55                   	push   %ebp
  8027b5:	89 e5                	mov    %esp,%ebp
  8027b7:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8027ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8027c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027cc:	73 50                	jae    80281e <memmove+0x6a>
  8027ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d4:	01 d0                	add    %edx,%eax
  8027d6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027d9:	76 43                	jbe    80281e <memmove+0x6a>
		s += n;
  8027db:	8b 45 10             	mov    0x10(%ebp),%eax
  8027de:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8027e4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027e7:	eb 10                	jmp    8027f9 <memmove+0x45>
			*--d = *--s;
  8027e9:	ff 4d f8             	decl   -0x8(%ebp)
  8027ec:	ff 4d fc             	decl   -0x4(%ebp)
  8027ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f2:	8a 10                	mov    (%eax),%dl
  8027f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027f7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8027fc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027ff:	89 55 10             	mov    %edx,0x10(%ebp)
  802802:	85 c0                	test   %eax,%eax
  802804:	75 e3                	jne    8027e9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802806:	eb 23                	jmp    80282b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802808:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80280b:	8d 50 01             	lea    0x1(%eax),%edx
  80280e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802811:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802814:	8d 4a 01             	lea    0x1(%edx),%ecx
  802817:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80281a:	8a 12                	mov    (%edx),%dl
  80281c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80281e:	8b 45 10             	mov    0x10(%ebp),%eax
  802821:	8d 50 ff             	lea    -0x1(%eax),%edx
  802824:	89 55 10             	mov    %edx,0x10(%ebp)
  802827:	85 c0                	test   %eax,%eax
  802829:	75 dd                	jne    802808 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80282b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80282e:	c9                   	leave  
  80282f:	c3                   	ret    

00802830 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802830:	55                   	push   %ebp
  802831:	89 e5                	mov    %esp,%ebp
  802833:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802836:	8b 45 08             	mov    0x8(%ebp),%eax
  802839:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80283c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802842:	eb 2a                	jmp    80286e <memcmp+0x3e>
		if (*s1 != *s2)
  802844:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802847:	8a 10                	mov    (%eax),%dl
  802849:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80284c:	8a 00                	mov    (%eax),%al
  80284e:	38 c2                	cmp    %al,%dl
  802850:	74 16                	je     802868 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802852:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802855:	8a 00                	mov    (%eax),%al
  802857:	0f b6 d0             	movzbl %al,%edx
  80285a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80285d:	8a 00                	mov    (%eax),%al
  80285f:	0f b6 c0             	movzbl %al,%eax
  802862:	29 c2                	sub    %eax,%edx
  802864:	89 d0                	mov    %edx,%eax
  802866:	eb 18                	jmp    802880 <memcmp+0x50>
		s1++, s2++;
  802868:	ff 45 fc             	incl   -0x4(%ebp)
  80286b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80286e:	8b 45 10             	mov    0x10(%ebp),%eax
  802871:	8d 50 ff             	lea    -0x1(%eax),%edx
  802874:	89 55 10             	mov    %edx,0x10(%ebp)
  802877:	85 c0                	test   %eax,%eax
  802879:	75 c9                	jne    802844 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80287b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802880:	c9                   	leave  
  802881:	c3                   	ret    

00802882 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802882:	55                   	push   %ebp
  802883:	89 e5                	mov    %esp,%ebp
  802885:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802888:	8b 55 08             	mov    0x8(%ebp),%edx
  80288b:	8b 45 10             	mov    0x10(%ebp),%eax
  80288e:	01 d0                	add    %edx,%eax
  802890:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802893:	eb 15                	jmp    8028aa <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802895:	8b 45 08             	mov    0x8(%ebp),%eax
  802898:	8a 00                	mov    (%eax),%al
  80289a:	0f b6 d0             	movzbl %al,%edx
  80289d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028a0:	0f b6 c0             	movzbl %al,%eax
  8028a3:	39 c2                	cmp    %eax,%edx
  8028a5:	74 0d                	je     8028b4 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8028a7:	ff 45 08             	incl   0x8(%ebp)
  8028aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ad:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8028b0:	72 e3                	jb     802895 <memfind+0x13>
  8028b2:	eb 01                	jmp    8028b5 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8028b4:	90                   	nop
	return (void *) s;
  8028b5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028b8:	c9                   	leave  
  8028b9:	c3                   	ret    

008028ba <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8028ba:	55                   	push   %ebp
  8028bb:	89 e5                	mov    %esp,%ebp
  8028bd:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8028c0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028c7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028ce:	eb 03                	jmp    8028d3 <strtol+0x19>
		s++;
  8028d0:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d6:	8a 00                	mov    (%eax),%al
  8028d8:	3c 20                	cmp    $0x20,%al
  8028da:	74 f4                	je     8028d0 <strtol+0x16>
  8028dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028df:	8a 00                	mov    (%eax),%al
  8028e1:	3c 09                	cmp    $0x9,%al
  8028e3:	74 eb                	je     8028d0 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e8:	8a 00                	mov    (%eax),%al
  8028ea:	3c 2b                	cmp    $0x2b,%al
  8028ec:	75 05                	jne    8028f3 <strtol+0x39>
		s++;
  8028ee:	ff 45 08             	incl   0x8(%ebp)
  8028f1:	eb 13                	jmp    802906 <strtol+0x4c>
	else if (*s == '-')
  8028f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f6:	8a 00                	mov    (%eax),%al
  8028f8:	3c 2d                	cmp    $0x2d,%al
  8028fa:	75 0a                	jne    802906 <strtol+0x4c>
		s++, neg = 1;
  8028fc:	ff 45 08             	incl   0x8(%ebp)
  8028ff:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802906:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80290a:	74 06                	je     802912 <strtol+0x58>
  80290c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802910:	75 20                	jne    802932 <strtol+0x78>
  802912:	8b 45 08             	mov    0x8(%ebp),%eax
  802915:	8a 00                	mov    (%eax),%al
  802917:	3c 30                	cmp    $0x30,%al
  802919:	75 17                	jne    802932 <strtol+0x78>
  80291b:	8b 45 08             	mov    0x8(%ebp),%eax
  80291e:	40                   	inc    %eax
  80291f:	8a 00                	mov    (%eax),%al
  802921:	3c 78                	cmp    $0x78,%al
  802923:	75 0d                	jne    802932 <strtol+0x78>
		s += 2, base = 16;
  802925:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802929:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802930:	eb 28                	jmp    80295a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802932:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802936:	75 15                	jne    80294d <strtol+0x93>
  802938:	8b 45 08             	mov    0x8(%ebp),%eax
  80293b:	8a 00                	mov    (%eax),%al
  80293d:	3c 30                	cmp    $0x30,%al
  80293f:	75 0c                	jne    80294d <strtol+0x93>
		s++, base = 8;
  802941:	ff 45 08             	incl   0x8(%ebp)
  802944:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80294b:	eb 0d                	jmp    80295a <strtol+0xa0>
	else if (base == 0)
  80294d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802951:	75 07                	jne    80295a <strtol+0xa0>
		base = 10;
  802953:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80295a:	8b 45 08             	mov    0x8(%ebp),%eax
  80295d:	8a 00                	mov    (%eax),%al
  80295f:	3c 2f                	cmp    $0x2f,%al
  802961:	7e 19                	jle    80297c <strtol+0xc2>
  802963:	8b 45 08             	mov    0x8(%ebp),%eax
  802966:	8a 00                	mov    (%eax),%al
  802968:	3c 39                	cmp    $0x39,%al
  80296a:	7f 10                	jg     80297c <strtol+0xc2>
			dig = *s - '0';
  80296c:	8b 45 08             	mov    0x8(%ebp),%eax
  80296f:	8a 00                	mov    (%eax),%al
  802971:	0f be c0             	movsbl %al,%eax
  802974:	83 e8 30             	sub    $0x30,%eax
  802977:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80297a:	eb 42                	jmp    8029be <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80297c:	8b 45 08             	mov    0x8(%ebp),%eax
  80297f:	8a 00                	mov    (%eax),%al
  802981:	3c 60                	cmp    $0x60,%al
  802983:	7e 19                	jle    80299e <strtol+0xe4>
  802985:	8b 45 08             	mov    0x8(%ebp),%eax
  802988:	8a 00                	mov    (%eax),%al
  80298a:	3c 7a                	cmp    $0x7a,%al
  80298c:	7f 10                	jg     80299e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80298e:	8b 45 08             	mov    0x8(%ebp),%eax
  802991:	8a 00                	mov    (%eax),%al
  802993:	0f be c0             	movsbl %al,%eax
  802996:	83 e8 57             	sub    $0x57,%eax
  802999:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80299c:	eb 20                	jmp    8029be <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80299e:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a1:	8a 00                	mov    (%eax),%al
  8029a3:	3c 40                	cmp    $0x40,%al
  8029a5:	7e 39                	jle    8029e0 <strtol+0x126>
  8029a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029aa:	8a 00                	mov    (%eax),%al
  8029ac:	3c 5a                	cmp    $0x5a,%al
  8029ae:	7f 30                	jg     8029e0 <strtol+0x126>
			dig = *s - 'A' + 10;
  8029b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b3:	8a 00                	mov    (%eax),%al
  8029b5:	0f be c0             	movsbl %al,%eax
  8029b8:	83 e8 37             	sub    $0x37,%eax
  8029bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8029be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029c4:	7d 19                	jge    8029df <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029c6:	ff 45 08             	incl   0x8(%ebp)
  8029c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029cc:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029d0:	89 c2                	mov    %eax,%edx
  8029d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d5:	01 d0                	add    %edx,%eax
  8029d7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029da:	e9 7b ff ff ff       	jmp    80295a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029df:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029e0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029e4:	74 08                	je     8029ee <strtol+0x134>
		*endptr = (char *) s;
  8029e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8029ec:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029ee:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029f2:	74 07                	je     8029fb <strtol+0x141>
  8029f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f7:	f7 d8                	neg    %eax
  8029f9:	eb 03                	jmp    8029fe <strtol+0x144>
  8029fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029fe:	c9                   	leave  
  8029ff:	c3                   	ret    

00802a00 <ltostr>:

void
ltostr(long value, char *str)
{
  802a00:	55                   	push   %ebp
  802a01:	89 e5                	mov    %esp,%ebp
  802a03:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802a06:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802a0d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802a14:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a18:	79 13                	jns    802a2d <ltostr+0x2d>
	{
		neg = 1;
  802a1a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a21:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a24:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a27:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a2a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a30:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a35:	99                   	cltd   
  802a36:	f7 f9                	idiv   %ecx
  802a38:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a3b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a3e:	8d 50 01             	lea    0x1(%eax),%edx
  802a41:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a44:	89 c2                	mov    %eax,%edx
  802a46:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a49:	01 d0                	add    %edx,%eax
  802a4b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a4e:	83 c2 30             	add    $0x30,%edx
  802a51:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a53:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a56:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a5b:	f7 e9                	imul   %ecx
  802a5d:	c1 fa 02             	sar    $0x2,%edx
  802a60:	89 c8                	mov    %ecx,%eax
  802a62:	c1 f8 1f             	sar    $0x1f,%eax
  802a65:	29 c2                	sub    %eax,%edx
  802a67:	89 d0                	mov    %edx,%eax
  802a69:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a6c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a70:	75 bb                	jne    802a2d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a72:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a79:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a7c:	48                   	dec    %eax
  802a7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a80:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a84:	74 3d                	je     802ac3 <ltostr+0xc3>
		start = 1 ;
  802a86:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a8d:	eb 34                	jmp    802ac3 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a95:	01 d0                	add    %edx,%eax
  802a97:	8a 00                	mov    (%eax),%al
  802a99:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a9c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa2:	01 c2                	add    %eax,%edx
  802aa4:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802aa7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aaa:	01 c8                	add    %ecx,%eax
  802aac:	8a 00                	mov    (%eax),%al
  802aae:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802ab0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ab3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab6:	01 c2                	add    %eax,%edx
  802ab8:	8a 45 eb             	mov    -0x15(%ebp),%al
  802abb:	88 02                	mov    %al,(%edx)
		start++ ;
  802abd:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ac0:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ac3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ac9:	7c c4                	jl     802a8f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802acb:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ace:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad1:	01 d0                	add    %edx,%eax
  802ad3:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ad6:	90                   	nop
  802ad7:	c9                   	leave  
  802ad8:	c3                   	ret    

00802ad9 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ad9:	55                   	push   %ebp
  802ada:	89 e5                	mov    %esp,%ebp
  802adc:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802adf:	ff 75 08             	pushl  0x8(%ebp)
  802ae2:	e8 c4 f9 ff ff       	call   8024ab <strlen>
  802ae7:	83 c4 04             	add    $0x4,%esp
  802aea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802aed:	ff 75 0c             	pushl  0xc(%ebp)
  802af0:	e8 b6 f9 ff ff       	call   8024ab <strlen>
  802af5:	83 c4 04             	add    $0x4,%esp
  802af8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802afb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802b02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802b09:	eb 17                	jmp    802b22 <strcconcat+0x49>
		final[s] = str1[s] ;
  802b0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b0e:	8b 45 10             	mov    0x10(%ebp),%eax
  802b11:	01 c2                	add    %eax,%edx
  802b13:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b16:	8b 45 08             	mov    0x8(%ebp),%eax
  802b19:	01 c8                	add    %ecx,%eax
  802b1b:	8a 00                	mov    (%eax),%al
  802b1d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802b1f:	ff 45 fc             	incl   -0x4(%ebp)
  802b22:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b25:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b28:	7c e1                	jl     802b0b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b2a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b31:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b38:	eb 1f                	jmp    802b59 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b3a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b3d:	8d 50 01             	lea    0x1(%eax),%edx
  802b40:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b43:	89 c2                	mov    %eax,%edx
  802b45:	8b 45 10             	mov    0x10(%ebp),%eax
  802b48:	01 c2                	add    %eax,%edx
  802b4a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b50:	01 c8                	add    %ecx,%eax
  802b52:	8a 00                	mov    (%eax),%al
  802b54:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b56:	ff 45 f8             	incl   -0x8(%ebp)
  802b59:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b5f:	7c d9                	jl     802b3a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b61:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b64:	8b 45 10             	mov    0x10(%ebp),%eax
  802b67:	01 d0                	add    %edx,%eax
  802b69:	c6 00 00             	movb   $0x0,(%eax)
}
  802b6c:	90                   	nop
  802b6d:	c9                   	leave  
  802b6e:	c3                   	ret    

00802b6f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b6f:	55                   	push   %ebp
  802b70:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b72:	8b 45 14             	mov    0x14(%ebp),%eax
  802b75:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b7b:	8b 45 14             	mov    0x14(%ebp),%eax
  802b7e:	8b 00                	mov    (%eax),%eax
  802b80:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b87:	8b 45 10             	mov    0x10(%ebp),%eax
  802b8a:	01 d0                	add    %edx,%eax
  802b8c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b92:	eb 0c                	jmp    802ba0 <strsplit+0x31>
			*string++ = 0;
  802b94:	8b 45 08             	mov    0x8(%ebp),%eax
  802b97:	8d 50 01             	lea    0x1(%eax),%edx
  802b9a:	89 55 08             	mov    %edx,0x8(%ebp)
  802b9d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802ba0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba3:	8a 00                	mov    (%eax),%al
  802ba5:	84 c0                	test   %al,%al
  802ba7:	74 18                	je     802bc1 <strsplit+0x52>
  802ba9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bac:	8a 00                	mov    (%eax),%al
  802bae:	0f be c0             	movsbl %al,%eax
  802bb1:	50                   	push   %eax
  802bb2:	ff 75 0c             	pushl  0xc(%ebp)
  802bb5:	e8 83 fa ff ff       	call   80263d <strchr>
  802bba:	83 c4 08             	add    $0x8,%esp
  802bbd:	85 c0                	test   %eax,%eax
  802bbf:	75 d3                	jne    802b94 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc4:	8a 00                	mov    (%eax),%al
  802bc6:	84 c0                	test   %al,%al
  802bc8:	74 5a                	je     802c24 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802bca:	8b 45 14             	mov    0x14(%ebp),%eax
  802bcd:	8b 00                	mov    (%eax),%eax
  802bcf:	83 f8 0f             	cmp    $0xf,%eax
  802bd2:	75 07                	jne    802bdb <strsplit+0x6c>
		{
			return 0;
  802bd4:	b8 00 00 00 00       	mov    $0x0,%eax
  802bd9:	eb 66                	jmp    802c41 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bdb:	8b 45 14             	mov    0x14(%ebp),%eax
  802bde:	8b 00                	mov    (%eax),%eax
  802be0:	8d 48 01             	lea    0x1(%eax),%ecx
  802be3:	8b 55 14             	mov    0x14(%ebp),%edx
  802be6:	89 0a                	mov    %ecx,(%edx)
  802be8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bef:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf2:	01 c2                	add    %eax,%edx
  802bf4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bf9:	eb 03                	jmp    802bfe <strsplit+0x8f>
			string++;
  802bfb:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bfe:	8b 45 08             	mov    0x8(%ebp),%eax
  802c01:	8a 00                	mov    (%eax),%al
  802c03:	84 c0                	test   %al,%al
  802c05:	74 8b                	je     802b92 <strsplit+0x23>
  802c07:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0a:	8a 00                	mov    (%eax),%al
  802c0c:	0f be c0             	movsbl %al,%eax
  802c0f:	50                   	push   %eax
  802c10:	ff 75 0c             	pushl  0xc(%ebp)
  802c13:	e8 25 fa ff ff       	call   80263d <strchr>
  802c18:	83 c4 08             	add    $0x8,%esp
  802c1b:	85 c0                	test   %eax,%eax
  802c1d:	74 dc                	je     802bfb <strsplit+0x8c>
			string++;
	}
  802c1f:	e9 6e ff ff ff       	jmp    802b92 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c24:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c25:	8b 45 14             	mov    0x14(%ebp),%eax
  802c28:	8b 00                	mov    (%eax),%eax
  802c2a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c31:	8b 45 10             	mov    0x10(%ebp),%eax
  802c34:	01 d0                	add    %edx,%eax
  802c36:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c3c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c41:	c9                   	leave  
  802c42:	c3                   	ret    

00802c43 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c43:	55                   	push   %ebp
  802c44:	89 e5                	mov    %esp,%ebp
  802c46:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c49:	8b 45 08             	mov    0x8(%ebp),%eax
  802c4c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c4f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c56:	eb 4a                	jmp    802ca2 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c58:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5e:	01 c2                	add    %eax,%edx
  802c60:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c66:	01 c8                	add    %ecx,%eax
  802c68:	8a 00                	mov    (%eax),%al
  802c6a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c6c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c72:	01 d0                	add    %edx,%eax
  802c74:	8a 00                	mov    (%eax),%al
  802c76:	3c 40                	cmp    $0x40,%al
  802c78:	7e 25                	jle    802c9f <str2lower+0x5c>
  802c7a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c80:	01 d0                	add    %edx,%eax
  802c82:	8a 00                	mov    (%eax),%al
  802c84:	3c 5a                	cmp    $0x5a,%al
  802c86:	7f 17                	jg     802c9f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c88:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8e:	01 d0                	add    %edx,%eax
  802c90:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c93:	8b 55 08             	mov    0x8(%ebp),%edx
  802c96:	01 ca                	add    %ecx,%edx
  802c98:	8a 12                	mov    (%edx),%dl
  802c9a:	83 c2 20             	add    $0x20,%edx
  802c9d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c9f:	ff 45 fc             	incl   -0x4(%ebp)
  802ca2:	ff 75 0c             	pushl  0xc(%ebp)
  802ca5:	e8 01 f8 ff ff       	call   8024ab <strlen>
  802caa:	83 c4 04             	add    $0x4,%esp
  802cad:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802cb0:	7f a6                	jg     802c58 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802cb2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cb5:	c9                   	leave  
  802cb6:	c3                   	ret    

00802cb7 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802cb7:	55                   	push   %ebp
  802cb8:	89 e5                	mov    %esp,%ebp
  802cba:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802cbd:	a1 10 60 80 00       	mov    0x806010,%eax
  802cc2:	85 c0                	test   %eax,%eax
  802cc4:	74 2d                	je     802cf3 <uheap_init+0x3c>
	{
		buddy_init();
  802cc6:	e8 e9 0d 00 00       	call   803ab4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ccb:	e8 93 0c 00 00       	call   803963 <sys_get_uheap_strategy>
  802cd0:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802cd5:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802cdc:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cdf:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802ce6:	00 00 80 
		__firstTimeFlag = 0;
  802ce9:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802cf0:	00 00 00 
	}
}
  802cf3:	90                   	nop
  802cf4:	c9                   	leave  
  802cf5:	c3                   	ret    

00802cf6 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802cf6:	55                   	push   %ebp
  802cf7:	89 e5                	mov    %esp,%ebp
  802cf9:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802cff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802d02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d05:	05 00 00 00 80       	add    $0x80000000,%eax
  802d0a:	c1 e8 0c             	shr    $0xc,%eax
  802d0d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802d10:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d13:	c9                   	leave  
  802d14:	c3                   	ret    

00802d15 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802d15:	55                   	push   %ebp
  802d16:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802d18:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1b:	05 00 00 08 00       	add    $0x80000,%eax
  802d20:	c1 e0 0c             	shl    $0xc,%eax
}
  802d23:	5d                   	pop    %ebp
  802d24:	c3                   	ret    

00802d25 <uremgap>:

void uremgap(uint32 curgap)
{
  802d25:	55                   	push   %ebp
  802d26:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802d28:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2b:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802d32:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d37:	74 1d                	je     802d56 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802d39:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3c:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802d43:	8b 55 08             	mov    0x8(%ebp),%edx
  802d46:	8b 14 95 a0 63 ac 00 	mov    0xac63a0(,%edx,4),%edx
  802d4d:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
  802d54:	eb 0f                	jmp    802d65 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802d56:	8b 45 08             	mov    0x8(%ebp),%eax
  802d59:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802d60:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802d65:	8b 45 08             	mov    0x8(%ebp),%eax
  802d68:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802d6f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d74:	74 1d                	je     802d93 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802d76:	8b 45 08             	mov    0x8(%ebp),%eax
  802d79:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802d80:	8b 55 08             	mov    0x8(%ebp),%edx
  802d83:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802d8a:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802d91:	eb 0f                	jmp    802da2 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802d93:	8b 45 08             	mov    0x8(%ebp),%eax
  802d96:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802d9d:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802da2:	8b 45 08             	mov    0x8(%ebp),%eax
  802da5:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802dac:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802db0:	8b 45 08             	mov    0x8(%ebp),%eax
  802db3:	c7 04 85 a0 63 ac 00 	movl   $0xa0000000,0xac63a0(,%eax,4)
  802dba:	00 00 00 a0 
}
  802dbe:	90                   	nop
  802dbf:	5d                   	pop    %ebp
  802dc0:	c3                   	ret    

00802dc1 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802dc1:	55                   	push   %ebp
  802dc2:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc7:	8b 55 08             	mov    0x8(%ebp),%edx
  802dca:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)

    if (idxafter == UMAXXING)
  802dd1:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802dd8:	75 1a                	jne    802df4 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802dda:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802de0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de3:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        UFirstGap = curgap;
  802dea:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ded:	a3 08 60 80 00       	mov    %eax,0x806008
  802df2:	eb 21                	jmp    802e15 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802df4:	8b 45 08             	mov    0x8(%ebp),%eax
  802df7:	8b 14 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%edx
  802dfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e01:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        unext[idxafter] = curgap;
  802e08:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e0e:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802e15:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e18:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e1f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e24:	74 16                	je     802e3c <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802e26:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e29:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e30:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e33:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802e3a:	eb 08                	jmp    802e44 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802e3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e3f:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802e44:	90                   	nop
  802e45:	5d                   	pop    %ebp
  802e46:	c3                   	ret    

00802e47 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e47:	55                   	push   %ebp
  802e48:	89 e5                	mov    %esp,%ebp
  802e4a:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802e4d:	83 ec 0c             	sub    $0xc,%esp
  802e50:	68 00 10 00 00       	push   $0x1000
  802e55:	e8 7b 00 00 00       	call   802ed5 <malloc>
  802e5a:	83 c4 10             	add    $0x10,%esp
  802e5d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802e60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e64:	75 07                	jne    802e6d <create_buddy_space+0x26>
  802e66:	b8 00 00 00 00       	mov    $0x0,%eax
  802e6b:	eb 22                	jmp    802e8f <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802e6d:	83 ec 0c             	sub    $0xc,%esp
  802e70:	ff 75 f4             	pushl  -0xc(%ebp)
  802e73:	e8 7e fe ff ff       	call   802cf6 <ugetindex>
  802e78:	83 c4 10             	add    $0x10,%esp
  802e7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802e7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e81:	c7 04 85 c0 63 b4 00 	movl   $0x1,0xb463c0(,%eax,4)
  802e88:	01 00 00 00 
	return va;
  802e8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e8f:	c9                   	leave  
  802e90:	c3                   	ret    

00802e91 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e91:	55                   	push   %ebp
  802e92:	89 e5                	mov    %esp,%ebp
  802e94:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  802e97:	8b 45 08             	mov    0x8(%ebp),%eax
  802e9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802ea5:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  802ea8:	ff 75 08             	pushl  0x8(%ebp)
  802eab:	e8 46 fe ff ff       	call   802cf6 <ugetindex>
  802eb0:	83 c4 04             	add    $0x4,%esp
  802eb3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  802eb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb9:	c7 04 85 c0 63 b4 00 	movl   $0x0,0xb463c0(,%eax,4)
  802ec0:	00 00 00 00 
	free(va);
  802ec4:	83 ec 0c             	sub    $0xc,%esp
  802ec7:	ff 75 08             	pushl  0x8(%ebp)
  802eca:	e8 50 02 00 00       	call   80311f <free>
  802ecf:	83 c4 10             	add    $0x10,%esp
}
  802ed2:	90                   	nop
  802ed3:	c9                   	leave  
  802ed4:	c3                   	ret    

00802ed5 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802ed5:	55                   	push   %ebp
  802ed6:	89 e5                	mov    %esp,%ebp
  802ed8:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802edb:	e8 d7 fd ff ff       	call   802cb7 <uheap_init>
	if (size == 0) return NULL ;
  802ee0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ee4:	75 0a                	jne    802ef0 <malloc+0x1b>
  802ee6:	b8 00 00 00 00       	mov    $0x0,%eax
  802eeb:	e9 2d 02 00 00       	jmp    80311d <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef3:	83 c0 0a             	add    $0xa,%eax
  802ef6:	3d 00 08 00 00       	cmp    $0x800,%eax
  802efb:	77 13                	ja     802f10 <malloc+0x3b>
  802efd:	83 ec 0c             	sub    $0xc,%esp
  802f00:	ff 75 08             	pushl  0x8(%ebp)
  802f03:	e8 66 0c 00 00       	call   803b6e <alloc_block>
  802f08:	83 c4 10             	add    $0x10,%esp
  802f0b:	e9 0d 02 00 00       	jmp    80311d <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  802f10:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802f17:	8b 55 08             	mov    0x8(%ebp),%edx
  802f1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1d:	01 d0                	add    %edx,%eax
  802f1f:	48                   	dec    %eax
  802f20:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f23:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f26:	ba 00 00 00 00       	mov    $0x0,%edx
  802f2b:	f7 75 ec             	divl   -0x14(%ebp)
  802f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f31:	29 d0                	sub    %edx,%eax
  802f33:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802f36:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802f3d:	76 0a                	jbe    802f49 <malloc+0x74>
  802f3f:	b8 00 00 00 00       	mov    $0x0,%eax
  802f44:	e9 d4 01 00 00       	jmp    80311d <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  802f49:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f50:	a1 08 60 80 00       	mov    0x806008,%eax
  802f55:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f58:	eb 4b                	jmp    802fa5 <malloc+0xd0>
	{
		if(usz[cur] == size){
  802f5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5d:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802f64:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f67:	75 08                	jne    802f71 <malloc+0x9c>
			mx = cur;
  802f69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802f6f:	eb 3d                	jmp    802fae <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802f71:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f78:	74 18                	je     802f92 <malloc+0xbd>
  802f7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f7d:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  802f84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f87:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802f8e:	39 c2                	cmp    %eax,%edx
  802f90:	73 06                	jae    802f98 <malloc+0xc3>
  802f92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f95:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f9b:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802fa2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802fa5:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802fac:	75 ac                	jne    802f5a <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802fae:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802fb5:	0f 84 a3 00 00 00    	je     80305e <malloc+0x189>
  802fbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fbe:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802fc5:	3b 45 08             	cmp    0x8(%ebp),%eax
  802fc8:	0f 86 90 00 00 00    	jbe    80305e <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  802fce:	83 ec 0c             	sub    $0xc,%esp
  802fd1:	ff 75 f0             	pushl  -0x10(%ebp)
  802fd4:	e8 3c fd ff ff       	call   802d15 <ugetaddr>
  802fd9:	83 c4 10             	add    $0x10,%esp
  802fdc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802fdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe2:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802fe9:	2b 45 08             	sub    0x8(%ebp),%eax
  802fec:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802fef:	8b 45 08             	mov    0x8(%ebp),%eax
  802ff2:	c1 e8 0c             	shr    $0xc,%eax
  802ff5:	89 c2                	mov    %eax,%edx
  802ff7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffa:	01 d0                	add    %edx,%eax
  802ffc:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802fff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803002:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  803009:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80300c:	83 ec 0c             	sub    $0xc,%esp
  80300f:	ff 75 f0             	pushl  -0x10(%ebp)
  803012:	e8 0e fd ff ff       	call   802d25 <uremgap>
  803017:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80301a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301d:	8b 55 08             	mov    0x8(%ebp),%edx
  803020:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		usz[newadd] = newsz;
  803027:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80302a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80302d:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uaddgap(prv, newadd);
  803034:	83 ec 08             	sub    $0x8,%esp
  803037:	ff 75 dc             	pushl  -0x24(%ebp)
  80303a:	ff 75 d8             	pushl  -0x28(%ebp)
  80303d:	e8 7f fd ff ff       	call   802dc1 <uaddgap>
  803042:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803045:	83 ec 08             	sub    $0x8,%esp
  803048:	ff 75 08             	pushl  0x8(%ebp)
  80304b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80304e:	e8 45 0a 00 00       	call   803a98 <sys_allocate_user_mem>
  803053:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803056:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803059:	e9 bf 00 00 00       	jmp    80311d <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80305e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803065:	74 51                	je     8030b8 <malloc+0x1e3>
  803067:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306a:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803071:	3b 45 08             	cmp    0x8(%ebp),%eax
  803074:	75 42                	jne    8030b8 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  803076:	83 ec 0c             	sub    $0xc,%esp
  803079:	ff 75 f0             	pushl  -0x10(%ebp)
  80307c:	e8 94 fc ff ff       	call   802d15 <ugetaddr>
  803081:	83 c4 10             	add    $0x10,%esp
  803084:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803087:	83 ec 0c             	sub    $0xc,%esp
  80308a:	ff 75 f0             	pushl  -0x10(%ebp)
  80308d:	e8 93 fc ff ff       	call   802d25 <uremgap>
  803092:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803095:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803098:	8b 55 08             	mov    0x8(%ebp),%edx
  80309b:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8030a2:	83 ec 08             	sub    $0x8,%esp
  8030a5:	ff 75 08             	pushl  0x8(%ebp)
  8030a8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8030ab:	e8 e8 09 00 00       	call   803a98 <sys_allocate_user_mem>
  8030b0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030b6:	eb 65                	jmp    80311d <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8030b8:	a1 54 62 94 00       	mov    0x946254,%eax
  8030bd:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8030c2:	29 c2                	sub    %eax,%edx
  8030c4:	89 d0                	mov    %edx,%eax
  8030c6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8030c9:	73 07                	jae    8030d2 <malloc+0x1fd>
  8030cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8030d0:	eb 4b                	jmp    80311d <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8030d2:	a1 54 62 94 00       	mov    0x946254,%eax
  8030d7:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8030da:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030dd:	83 ec 0c             	sub    $0xc,%esp
  8030e0:	50                   	push   %eax
  8030e1:	e8 10 fc ff ff       	call   802cf6 <ugetindex>
  8030e6:	83 c4 10             	add    $0x10,%esp
  8030e9:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8030ec:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030ef:	8b 55 08             	mov    0x8(%ebp),%edx
  8030f2:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uheapPageAllocBreak += size;
  8030f9:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8030ff:	8b 45 08             	mov    0x8(%ebp),%eax
  803102:	01 d0                	add    %edx,%eax
  803104:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  803109:	83 ec 08             	sub    $0x8,%esp
  80310c:	ff 75 08             	pushl  0x8(%ebp)
  80310f:	ff 75 d0             	pushl  -0x30(%ebp)
  803112:	e8 81 09 00 00       	call   803a98 <sys_allocate_user_mem>
  803117:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80311a:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80311d:	c9                   	leave  
  80311e:	c3                   	ret    

0080311f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80311f:	55                   	push   %ebp
  803120:	89 e5                	mov    %esp,%ebp
  803122:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803125:	8b 45 08             	mov    0x8(%ebp),%eax
  803128:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80312b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80312e:	85 c0                	test   %eax,%eax
  803130:	0f 89 fd 01 00 00    	jns    803333 <free+0x214>
  803136:	a1 54 62 94 00       	mov    0x946254,%eax
  80313b:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80313e:	0f 83 ef 01 00 00    	jae    803333 <free+0x214>
  803144:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803148:	0f 84 e5 01 00 00    	je     803333 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80314e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803151:	50                   	push   %eax
  803152:	e8 9f fb ff ff       	call   802cf6 <ugetindex>
  803157:	83 c4 04             	add    $0x4,%esp
  80315a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80315d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803160:	8b 04 85 c0 63 b4 00 	mov    0xb463c0(,%eax,4),%eax
  803167:	85 c0                	test   %eax,%eax
  803169:	74 13                	je     80317e <free+0x5f>
		free_block(virtual_address);
  80316b:	83 ec 0c             	sub    $0xc,%esp
  80316e:	ff 75 08             	pushl  0x8(%ebp)
  803171:	e8 ae 0e 00 00       	call   804024 <free_block>
  803176:	83 c4 10             	add    $0x10,%esp
		return;
  803179:	e9 b9 01 00 00       	jmp    803337 <free+0x218>
	}
	uint32 size = usz[index];
  80317e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803181:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803188:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80318b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80318e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803191:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803198:	a1 08 60 80 00       	mov    0x806008,%eax
  80319d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031a0:	eb 1b                	jmp    8031bd <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8031a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8031a8:	73 1e                	jae    8031c8 <free+0xa9>
  8031aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8031b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b3:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8031ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031bd:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8031c4:	75 dc                	jne    8031a2 <free+0x83>
  8031c6:	eb 01                	jmp    8031c9 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8031c8:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8031c9:	83 ec 08             	sub    $0x8,%esp
  8031cc:	ff 75 e0             	pushl  -0x20(%ebp)
  8031cf:	ff 75 f0             	pushl  -0x10(%ebp)
  8031d2:	e8 ea fb ff ff       	call   802dc1 <uaddgap>
  8031d7:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8031da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031dd:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8031e4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8031e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ea:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  8031f1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8031f4:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8031fb:	74 55                	je     803252 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8031fd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803200:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803207:	c1 e8 0c             	shr    $0xc,%eax
  80320a:	89 c2                	mov    %eax,%edx
  80320c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80320f:	01 d0                	add    %edx,%eax
  803211:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803214:	75 3c                	jne    803252 <free+0x133>
			usz[cur] += usz[nxt];
  803216:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803219:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  803220:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803223:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80322a:	01 c2                	add    %eax,%edx
  80322c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80322f:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[nxt] = 0;
  803236:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803239:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803240:	00 00 00 00 
			uremgap(nxt);
  803244:	83 ec 0c             	sub    $0xc,%esp
  803247:	ff 75 dc             	pushl  -0x24(%ebp)
  80324a:	e8 d6 fa ff ff       	call   802d25 <uremgap>
  80324f:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803252:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803259:	74 5b                	je     8032b6 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80325b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80325e:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803265:	c1 e8 0c             	shr    $0xc,%eax
  803268:	89 c2                	mov    %eax,%edx
  80326a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80326d:	01 d0                	add    %edx,%eax
  80326f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803272:	75 42                	jne    8032b6 <free+0x197>
			usz[prv] += usz[cur];
  803274:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803277:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  80327e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803281:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803288:	01 c2                	add    %eax,%edx
  80328a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80328d:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[cur] = 0;
  803294:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803297:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  80329e:	00 00 00 00 
			uremgap(cur);
  8032a2:	83 ec 0c             	sub    $0xc,%esp
  8032a5:	ff 75 e0             	pushl  -0x20(%ebp)
  8032a8:	e8 78 fa ff ff       	call   802d25 <uremgap>
  8032ad:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8032b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032b3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8032b6:	83 ec 08             	sub    $0x8,%esp
  8032b9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8032bc:	ff 75 ec             	pushl  -0x14(%ebp)
  8032bf:	e8 b8 07 00 00       	call   803a7c <sys_free_user_mem>
  8032c4:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8032c7:	eb 5c                	jmp    803325 <free+0x206>
		uint32 tmp = ULastGap;
  8032c9:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8032ce:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8032d1:	83 ec 0c             	sub    $0xc,%esp
  8032d4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032d7:	e8 39 fa ff ff       	call   802d15 <ugetaddr>
  8032dc:	83 c4 10             	add    $0x10,%esp
  8032df:	89 c2                	mov    %eax,%edx
  8032e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e4:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8032eb:	01 c2                	add    %eax,%edx
  8032ed:	a1 54 62 94 00       	mov    0x946254,%eax
  8032f2:	39 c2                	cmp    %eax,%edx
  8032f4:	75 40                	jne    803336 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8032f6:	83 ec 0c             	sub    $0xc,%esp
  8032f9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032fc:	e8 14 fa ff ff       	call   802d15 <ugetaddr>
  803301:	83 c4 10             	add    $0x10,%esp
  803304:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  803309:	83 ec 0c             	sub    $0xc,%esp
  80330c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80330f:	e8 11 fa ff ff       	call   802d25 <uremgap>
  803314:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803317:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80331a:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803321:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803325:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80332a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80332f:	75 98                	jne    8032c9 <free+0x1aa>
  803331:	eb 04                	jmp    803337 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803333:	90                   	nop
  803334:	eb 01                	jmp    803337 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803336:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803337:	c9                   	leave  
  803338:	c3                   	ret    

00803339 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803339:	55                   	push   %ebp
  80333a:	89 e5                	mov    %esp,%ebp
  80333c:	83 ec 38             	sub    $0x38,%esp
  80333f:	8b 45 10             	mov    0x10(%ebp),%eax
  803342:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803345:	e8 6d f9 ff ff       	call   802cb7 <uheap_init>
	if (size == 0) return NULL ;
  80334a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80334e:	75 0a                	jne    80335a <smalloc+0x21>
  803350:	b8 00 00 00 00       	mov    $0x0,%eax
  803355:	e9 93 00 00 00       	jmp    8033ed <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80335a:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803361:	8b 55 0c             	mov    0xc(%ebp),%edx
  803364:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803367:	01 d0                	add    %edx,%eax
  803369:	48                   	dec    %eax
  80336a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80336d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803370:	ba 00 00 00 00       	mov    $0x0,%edx
  803375:	f7 75 f4             	divl   -0xc(%ebp)
  803378:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80337b:	29 d0                	sub    %edx,%eax
  80337d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803380:	83 ec 0c             	sub    $0xc,%esp
  803383:	ff 75 ec             	pushl  -0x14(%ebp)
  803386:	e8 4a fb ff ff       	call   802ed5 <malloc>
  80338b:	83 c4 10             	add    $0x10,%esp
  80338e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803391:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803395:	75 07                	jne    80339e <smalloc+0x65>
  803397:	b8 00 00 00 00       	mov    $0x0,%eax
  80339c:	eb 4f                	jmp    8033ed <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80339e:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8033a2:	ff 75 e8             	pushl  -0x18(%ebp)
  8033a5:	50                   	push   %eax
  8033a6:	ff 75 0c             	pushl  0xc(%ebp)
  8033a9:	ff 75 08             	pushl  0x8(%ebp)
  8033ac:	e8 87 03 00 00       	call   803738 <sys_create_shared_object>
  8033b1:	83 c4 10             	add    $0x10,%esp
  8033b4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8033b7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8033bb:	7f 15                	jg     8033d2 <smalloc+0x99>
		free(va);
  8033bd:	83 ec 0c             	sub    $0xc,%esp
  8033c0:	ff 75 e8             	pushl  -0x18(%ebp)
  8033c3:	e8 57 fd ff ff       	call   80311f <free>
  8033c8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8033d0:	eb 1b                	jmp    8033ed <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8033d2:	83 ec 0c             	sub    $0xc,%esp
  8033d5:	ff 75 e8             	pushl  -0x18(%ebp)
  8033d8:	e8 19 f9 ff ff       	call   802cf6 <ugetindex>
  8033dd:	83 c4 10             	add    $0x10,%esp
  8033e0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8033e3:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  8033ea:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8033ed:	c9                   	leave  
  8033ee:	c3                   	ret    

008033ef <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8033ef:	55                   	push   %ebp
  8033f0:	89 e5                	mov    %esp,%ebp
  8033f2:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033f5:	e8 bd f8 ff ff       	call   802cb7 <uheap_init>
	//==============================================================
	int size = 0;
  8033fa:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803401:	8b 45 08             	mov    0x8(%ebp),%eax
  803404:	83 ec 04             	sub    $0x4,%esp
  803407:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80340a:	52                   	push   %edx
  80340b:	ff 75 0c             	pushl  0xc(%ebp)
  80340e:	50                   	push   %eax
  80340f:	e8 4e 03 00 00       	call   803762 <sys_get_share_info>
  803414:	83 c4 10             	add    $0x10,%esp
  803417:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80341a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80341e:	7f 0a                	jg     80342a <sget+0x3b>
  803420:	b8 00 00 00 00       	mov    $0x0,%eax
  803425:	e9 91 00 00 00       	jmp    8034bb <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80342a:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803431:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803434:	89 c2                	mov    %eax,%edx
  803436:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803439:	01 d0                	add    %edx,%eax
  80343b:	48                   	dec    %eax
  80343c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80343f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803442:	ba 00 00 00 00       	mov    $0x0,%edx
  803447:	f7 75 f0             	divl   -0x10(%ebp)
  80344a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80344d:	29 d0                	sub    %edx,%eax
  80344f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803452:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803455:	83 ec 0c             	sub    $0xc,%esp
  803458:	50                   	push   %eax
  803459:	e8 77 fa ff ff       	call   802ed5 <malloc>
  80345e:	83 c4 10             	add    $0x10,%esp
  803461:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803464:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803468:	75 07                	jne    803471 <sget+0x82>
  80346a:	b8 00 00 00 00       	mov    $0x0,%eax
  80346f:	eb 4a                	jmp    8034bb <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  803471:	83 ec 08             	sub    $0x8,%esp
  803474:	ff 75 e8             	pushl  -0x18(%ebp)
  803477:	ff 75 f4             	pushl  -0xc(%ebp)
  80347a:	e8 01 03 00 00       	call   803780 <sys_get_shared_object>
  80347f:	83 c4 10             	add    $0x10,%esp
  803482:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  803485:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803489:	74 15                	je     8034a0 <sget+0xb1>
		free(va);
  80348b:	83 ec 0c             	sub    $0xc,%esp
  80348e:	ff 75 e8             	pushl  -0x18(%ebp)
  803491:	e8 89 fc ff ff       	call   80311f <free>
  803496:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803499:	b8 00 00 00 00       	mov    $0x0,%eax
  80349e:	eb 1b                	jmp    8034bb <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8034a0:	83 ec 0c             	sub    $0xc,%esp
  8034a3:	ff 75 e8             	pushl  -0x18(%ebp)
  8034a6:	e8 4b f8 ff ff       	call   802cf6 <ugetindex>
  8034ab:	83 c4 10             	add    $0x10,%esp
  8034ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8034b1:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  8034b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8034bb:	c9                   	leave  
  8034bc:	c3                   	ret    

008034bd <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8034bd:	55                   	push   %ebp
  8034be:	89 e5                	mov    %esp,%ebp
  8034c0:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8034c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8034c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034cc:	85 c0                	test   %eax,%eax
  8034ce:	79 6b                	jns    80353b <sfree+0x7e>
  8034d0:	a1 54 62 94 00       	mov    0x946254,%eax
  8034d5:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8034d8:	73 61                	jae    80353b <sfree+0x7e>
  8034da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034dd:	25 ff 0f 00 00       	and    $0xfff,%eax
  8034e2:	85 c0                	test   %eax,%eax
  8034e4:	75 55                	jne    80353b <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8034e6:	ff 75 08             	pushl  0x8(%ebp)
  8034e9:	e8 08 f8 ff ff       	call   802cf6 <ugetindex>
  8034ee:	83 c4 04             	add    $0x4,%esp
  8034f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8034f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034f7:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8034fe:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803501:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803505:	74 37                	je     80353e <sfree+0x81>
  803507:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80350a:	83 ec 08             	sub    $0x8,%esp
  80350d:	ff 75 08             	pushl  0x8(%ebp)
  803510:	50                   	push   %eax
  803511:	e8 87 02 00 00       	call   80379d <sys_delete_shared_object>
  803516:	83 c4 10             	add    $0x10,%esp
  803519:	85 c0                	test   %eax,%eax
  80351b:	75 21                	jne    80353e <sfree+0x81>
	Shared_ID[i]=0;
  80351d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803520:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803527:	00 00 00 00 
	free(virtual_address);
  80352b:	83 ec 0c             	sub    $0xc,%esp
  80352e:	ff 75 08             	pushl  0x8(%ebp)
  803531:	e8 e9 fb ff ff       	call   80311f <free>
  803536:	83 c4 10             	add    $0x10,%esp
  803539:	eb 04                	jmp    80353f <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80353b:	90                   	nop
  80353c:	eb 01                	jmp    80353f <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  80353e:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  80353f:	c9                   	leave  
  803540:	c3                   	ret    

00803541 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803541:	55                   	push   %ebp
  803542:	89 e5                	mov    %esp,%ebp
  803544:	57                   	push   %edi
  803545:	56                   	push   %esi
  803546:	53                   	push   %ebx
  803547:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80354a:	8b 45 08             	mov    0x8(%ebp),%eax
  80354d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803550:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803553:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803556:	8b 7d 18             	mov    0x18(%ebp),%edi
  803559:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80355c:	cd 30                	int    $0x30
  80355e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803561:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803564:	83 c4 10             	add    $0x10,%esp
  803567:	5b                   	pop    %ebx
  803568:	5e                   	pop    %esi
  803569:	5f                   	pop    %edi
  80356a:	5d                   	pop    %ebp
  80356b:	c3                   	ret    

0080356c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80356c:	55                   	push   %ebp
  80356d:	89 e5                	mov    %esp,%ebp
  80356f:	83 ec 04             	sub    $0x4,%esp
  803572:	8b 45 10             	mov    0x10(%ebp),%eax
  803575:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803578:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80357b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80357f:	8b 45 08             	mov    0x8(%ebp),%eax
  803582:	6a 00                	push   $0x0
  803584:	51                   	push   %ecx
  803585:	52                   	push   %edx
  803586:	ff 75 0c             	pushl  0xc(%ebp)
  803589:	50                   	push   %eax
  80358a:	6a 00                	push   $0x0
  80358c:	e8 b0 ff ff ff       	call   803541 <syscall>
  803591:	83 c4 18             	add    $0x18,%esp
}
  803594:	90                   	nop
  803595:	c9                   	leave  
  803596:	c3                   	ret    

00803597 <sys_cgetc>:

int
sys_cgetc(void)
{
  803597:	55                   	push   %ebp
  803598:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80359a:	6a 00                	push   $0x0
  80359c:	6a 00                	push   $0x0
  80359e:	6a 00                	push   $0x0
  8035a0:	6a 00                	push   $0x0
  8035a2:	6a 00                	push   $0x0
  8035a4:	6a 02                	push   $0x2
  8035a6:	e8 96 ff ff ff       	call   803541 <syscall>
  8035ab:	83 c4 18             	add    $0x18,%esp
}
  8035ae:	c9                   	leave  
  8035af:	c3                   	ret    

008035b0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8035b0:	55                   	push   %ebp
  8035b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8035b3:	6a 00                	push   $0x0
  8035b5:	6a 00                	push   $0x0
  8035b7:	6a 00                	push   $0x0
  8035b9:	6a 00                	push   $0x0
  8035bb:	6a 00                	push   $0x0
  8035bd:	6a 03                	push   $0x3
  8035bf:	e8 7d ff ff ff       	call   803541 <syscall>
  8035c4:	83 c4 18             	add    $0x18,%esp
}
  8035c7:	90                   	nop
  8035c8:	c9                   	leave  
  8035c9:	c3                   	ret    

008035ca <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8035ca:	55                   	push   %ebp
  8035cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8035cd:	6a 00                	push   $0x0
  8035cf:	6a 00                	push   $0x0
  8035d1:	6a 00                	push   $0x0
  8035d3:	6a 00                	push   $0x0
  8035d5:	6a 00                	push   $0x0
  8035d7:	6a 04                	push   $0x4
  8035d9:	e8 63 ff ff ff       	call   803541 <syscall>
  8035de:	83 c4 18             	add    $0x18,%esp
}
  8035e1:	90                   	nop
  8035e2:	c9                   	leave  
  8035e3:	c3                   	ret    

008035e4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8035e4:	55                   	push   %ebp
  8035e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8035e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ed:	6a 00                	push   $0x0
  8035ef:	6a 00                	push   $0x0
  8035f1:	6a 00                	push   $0x0
  8035f3:	52                   	push   %edx
  8035f4:	50                   	push   %eax
  8035f5:	6a 08                	push   $0x8
  8035f7:	e8 45 ff ff ff       	call   803541 <syscall>
  8035fc:	83 c4 18             	add    $0x18,%esp
}
  8035ff:	c9                   	leave  
  803600:	c3                   	ret    

00803601 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803601:	55                   	push   %ebp
  803602:	89 e5                	mov    %esp,%ebp
  803604:	56                   	push   %esi
  803605:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803606:	8b 75 18             	mov    0x18(%ebp),%esi
  803609:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80360c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80360f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803612:	8b 45 08             	mov    0x8(%ebp),%eax
  803615:	56                   	push   %esi
  803616:	53                   	push   %ebx
  803617:	51                   	push   %ecx
  803618:	52                   	push   %edx
  803619:	50                   	push   %eax
  80361a:	6a 09                	push   $0x9
  80361c:	e8 20 ff ff ff       	call   803541 <syscall>
  803621:	83 c4 18             	add    $0x18,%esp
}
  803624:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803627:	5b                   	pop    %ebx
  803628:	5e                   	pop    %esi
  803629:	5d                   	pop    %ebp
  80362a:	c3                   	ret    

0080362b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80362b:	55                   	push   %ebp
  80362c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80362e:	6a 00                	push   $0x0
  803630:	6a 00                	push   $0x0
  803632:	6a 00                	push   $0x0
  803634:	6a 00                	push   $0x0
  803636:	ff 75 08             	pushl  0x8(%ebp)
  803639:	6a 0a                	push   $0xa
  80363b:	e8 01 ff ff ff       	call   803541 <syscall>
  803640:	83 c4 18             	add    $0x18,%esp
}
  803643:	c9                   	leave  
  803644:	c3                   	ret    

00803645 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803645:	55                   	push   %ebp
  803646:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803648:	6a 00                	push   $0x0
  80364a:	6a 00                	push   $0x0
  80364c:	6a 00                	push   $0x0
  80364e:	ff 75 0c             	pushl  0xc(%ebp)
  803651:	ff 75 08             	pushl  0x8(%ebp)
  803654:	6a 0b                	push   $0xb
  803656:	e8 e6 fe ff ff       	call   803541 <syscall>
  80365b:	83 c4 18             	add    $0x18,%esp
}
  80365e:	c9                   	leave  
  80365f:	c3                   	ret    

00803660 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803660:	55                   	push   %ebp
  803661:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803663:	6a 00                	push   $0x0
  803665:	6a 00                	push   $0x0
  803667:	6a 00                	push   $0x0
  803669:	6a 00                	push   $0x0
  80366b:	6a 00                	push   $0x0
  80366d:	6a 0c                	push   $0xc
  80366f:	e8 cd fe ff ff       	call   803541 <syscall>
  803674:	83 c4 18             	add    $0x18,%esp
}
  803677:	c9                   	leave  
  803678:	c3                   	ret    

00803679 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803679:	55                   	push   %ebp
  80367a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80367c:	6a 00                	push   $0x0
  80367e:	6a 00                	push   $0x0
  803680:	6a 00                	push   $0x0
  803682:	6a 00                	push   $0x0
  803684:	6a 00                	push   $0x0
  803686:	6a 0d                	push   $0xd
  803688:	e8 b4 fe ff ff       	call   803541 <syscall>
  80368d:	83 c4 18             	add    $0x18,%esp
}
  803690:	c9                   	leave  
  803691:	c3                   	ret    

00803692 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803692:	55                   	push   %ebp
  803693:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803695:	6a 00                	push   $0x0
  803697:	6a 00                	push   $0x0
  803699:	6a 00                	push   $0x0
  80369b:	6a 00                	push   $0x0
  80369d:	6a 00                	push   $0x0
  80369f:	6a 0e                	push   $0xe
  8036a1:	e8 9b fe ff ff       	call   803541 <syscall>
  8036a6:	83 c4 18             	add    $0x18,%esp
}
  8036a9:	c9                   	leave  
  8036aa:	c3                   	ret    

008036ab <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8036ab:	55                   	push   %ebp
  8036ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8036ae:	6a 00                	push   $0x0
  8036b0:	6a 00                	push   $0x0
  8036b2:	6a 00                	push   $0x0
  8036b4:	6a 00                	push   $0x0
  8036b6:	6a 00                	push   $0x0
  8036b8:	6a 0f                	push   $0xf
  8036ba:	e8 82 fe ff ff       	call   803541 <syscall>
  8036bf:	83 c4 18             	add    $0x18,%esp
}
  8036c2:	c9                   	leave  
  8036c3:	c3                   	ret    

008036c4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8036c4:	55                   	push   %ebp
  8036c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8036c7:	6a 00                	push   $0x0
  8036c9:	6a 00                	push   $0x0
  8036cb:	6a 00                	push   $0x0
  8036cd:	6a 00                	push   $0x0
  8036cf:	ff 75 08             	pushl  0x8(%ebp)
  8036d2:	6a 10                	push   $0x10
  8036d4:	e8 68 fe ff ff       	call   803541 <syscall>
  8036d9:	83 c4 18             	add    $0x18,%esp
}
  8036dc:	c9                   	leave  
  8036dd:	c3                   	ret    

008036de <sys_scarce_memory>:

void sys_scarce_memory()
{
  8036de:	55                   	push   %ebp
  8036df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8036e1:	6a 00                	push   $0x0
  8036e3:	6a 00                	push   $0x0
  8036e5:	6a 00                	push   $0x0
  8036e7:	6a 00                	push   $0x0
  8036e9:	6a 00                	push   $0x0
  8036eb:	6a 11                	push   $0x11
  8036ed:	e8 4f fe ff ff       	call   803541 <syscall>
  8036f2:	83 c4 18             	add    $0x18,%esp
}
  8036f5:	90                   	nop
  8036f6:	c9                   	leave  
  8036f7:	c3                   	ret    

008036f8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8036f8:	55                   	push   %ebp
  8036f9:	89 e5                	mov    %esp,%ebp
  8036fb:	83 ec 04             	sub    $0x4,%esp
  8036fe:	8b 45 08             	mov    0x8(%ebp),%eax
  803701:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803704:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803708:	6a 00                	push   $0x0
  80370a:	6a 00                	push   $0x0
  80370c:	6a 00                	push   $0x0
  80370e:	6a 00                	push   $0x0
  803710:	50                   	push   %eax
  803711:	6a 01                	push   $0x1
  803713:	e8 29 fe ff ff       	call   803541 <syscall>
  803718:	83 c4 18             	add    $0x18,%esp
}
  80371b:	90                   	nop
  80371c:	c9                   	leave  
  80371d:	c3                   	ret    

0080371e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80371e:	55                   	push   %ebp
  80371f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803721:	6a 00                	push   $0x0
  803723:	6a 00                	push   $0x0
  803725:	6a 00                	push   $0x0
  803727:	6a 00                	push   $0x0
  803729:	6a 00                	push   $0x0
  80372b:	6a 14                	push   $0x14
  80372d:	e8 0f fe ff ff       	call   803541 <syscall>
  803732:	83 c4 18             	add    $0x18,%esp
}
  803735:	90                   	nop
  803736:	c9                   	leave  
  803737:	c3                   	ret    

00803738 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803738:	55                   	push   %ebp
  803739:	89 e5                	mov    %esp,%ebp
  80373b:	83 ec 04             	sub    $0x4,%esp
  80373e:	8b 45 10             	mov    0x10(%ebp),%eax
  803741:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803744:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803747:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80374b:	8b 45 08             	mov    0x8(%ebp),%eax
  80374e:	6a 00                	push   $0x0
  803750:	51                   	push   %ecx
  803751:	52                   	push   %edx
  803752:	ff 75 0c             	pushl  0xc(%ebp)
  803755:	50                   	push   %eax
  803756:	6a 15                	push   $0x15
  803758:	e8 e4 fd ff ff       	call   803541 <syscall>
  80375d:	83 c4 18             	add    $0x18,%esp
}
  803760:	c9                   	leave  
  803761:	c3                   	ret    

00803762 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803762:	55                   	push   %ebp
  803763:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803765:	8b 55 10             	mov    0x10(%ebp),%edx
  803768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80376b:	6a 00                	push   $0x0
  80376d:	6a 00                	push   $0x0
  80376f:	52                   	push   %edx
  803770:	50                   	push   %eax
  803771:	ff 75 08             	pushl  0x8(%ebp)
  803774:	6a 16                	push   $0x16
  803776:	e8 c6 fd ff ff       	call   803541 <syscall>
  80377b:	83 c4 18             	add    $0x18,%esp
}
  80377e:	c9                   	leave  
  80377f:	c3                   	ret    

00803780 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803780:	55                   	push   %ebp
  803781:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803783:	8b 55 0c             	mov    0xc(%ebp),%edx
  803786:	8b 45 08             	mov    0x8(%ebp),%eax
  803789:	6a 00                	push   $0x0
  80378b:	6a 00                	push   $0x0
  80378d:	6a 00                	push   $0x0
  80378f:	52                   	push   %edx
  803790:	50                   	push   %eax
  803791:	6a 17                	push   $0x17
  803793:	e8 a9 fd ff ff       	call   803541 <syscall>
  803798:	83 c4 18             	add    $0x18,%esp
}
  80379b:	c9                   	leave  
  80379c:	c3                   	ret    

0080379d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80379d:	55                   	push   %ebp
  80379e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8037a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8037a6:	6a 00                	push   $0x0
  8037a8:	6a 00                	push   $0x0
  8037aa:	6a 00                	push   $0x0
  8037ac:	52                   	push   %edx
  8037ad:	50                   	push   %eax
  8037ae:	6a 18                	push   $0x18
  8037b0:	e8 8c fd ff ff       	call   803541 <syscall>
  8037b5:	83 c4 18             	add    $0x18,%esp
}
  8037b8:	c9                   	leave  
  8037b9:	c3                   	ret    

008037ba <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8037ba:	55                   	push   %ebp
  8037bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8037bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8037c0:	6a 00                	push   $0x0
  8037c2:	ff 75 14             	pushl  0x14(%ebp)
  8037c5:	ff 75 10             	pushl  0x10(%ebp)
  8037c8:	ff 75 0c             	pushl  0xc(%ebp)
  8037cb:	50                   	push   %eax
  8037cc:	6a 19                	push   $0x19
  8037ce:	e8 6e fd ff ff       	call   803541 <syscall>
  8037d3:	83 c4 18             	add    $0x18,%esp
}
  8037d6:	c9                   	leave  
  8037d7:	c3                   	ret    

008037d8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8037d8:	55                   	push   %ebp
  8037d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8037db:	8b 45 08             	mov    0x8(%ebp),%eax
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 00                	push   $0x0
  8037e2:	6a 00                	push   $0x0
  8037e4:	6a 00                	push   $0x0
  8037e6:	50                   	push   %eax
  8037e7:	6a 1a                	push   $0x1a
  8037e9:	e8 53 fd ff ff       	call   803541 <syscall>
  8037ee:	83 c4 18             	add    $0x18,%esp
}
  8037f1:	90                   	nop
  8037f2:	c9                   	leave  
  8037f3:	c3                   	ret    

008037f4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8037f4:	55                   	push   %ebp
  8037f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8037f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8037fa:	6a 00                	push   $0x0
  8037fc:	6a 00                	push   $0x0
  8037fe:	6a 00                	push   $0x0
  803800:	6a 00                	push   $0x0
  803802:	50                   	push   %eax
  803803:	6a 1b                	push   $0x1b
  803805:	e8 37 fd ff ff       	call   803541 <syscall>
  80380a:	83 c4 18             	add    $0x18,%esp
}
  80380d:	c9                   	leave  
  80380e:	c3                   	ret    

0080380f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80380f:	55                   	push   %ebp
  803810:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803812:	6a 00                	push   $0x0
  803814:	6a 00                	push   $0x0
  803816:	6a 00                	push   $0x0
  803818:	6a 00                	push   $0x0
  80381a:	6a 00                	push   $0x0
  80381c:	6a 05                	push   $0x5
  80381e:	e8 1e fd ff ff       	call   803541 <syscall>
  803823:	83 c4 18             	add    $0x18,%esp
}
  803826:	c9                   	leave  
  803827:	c3                   	ret    

00803828 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803828:	55                   	push   %ebp
  803829:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80382b:	6a 00                	push   $0x0
  80382d:	6a 00                	push   $0x0
  80382f:	6a 00                	push   $0x0
  803831:	6a 00                	push   $0x0
  803833:	6a 00                	push   $0x0
  803835:	6a 06                	push   $0x6
  803837:	e8 05 fd ff ff       	call   803541 <syscall>
  80383c:	83 c4 18             	add    $0x18,%esp
}
  80383f:	c9                   	leave  
  803840:	c3                   	ret    

00803841 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803841:	55                   	push   %ebp
  803842:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803844:	6a 00                	push   $0x0
  803846:	6a 00                	push   $0x0
  803848:	6a 00                	push   $0x0
  80384a:	6a 00                	push   $0x0
  80384c:	6a 00                	push   $0x0
  80384e:	6a 07                	push   $0x7
  803850:	e8 ec fc ff ff       	call   803541 <syscall>
  803855:	83 c4 18             	add    $0x18,%esp
}
  803858:	c9                   	leave  
  803859:	c3                   	ret    

0080385a <sys_exit_env>:


void sys_exit_env(void)
{
  80385a:	55                   	push   %ebp
  80385b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80385d:	6a 00                	push   $0x0
  80385f:	6a 00                	push   $0x0
  803861:	6a 00                	push   $0x0
  803863:	6a 00                	push   $0x0
  803865:	6a 00                	push   $0x0
  803867:	6a 1c                	push   $0x1c
  803869:	e8 d3 fc ff ff       	call   803541 <syscall>
  80386e:	83 c4 18             	add    $0x18,%esp
}
  803871:	90                   	nop
  803872:	c9                   	leave  
  803873:	c3                   	ret    

00803874 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803874:	55                   	push   %ebp
  803875:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803877:	6a 00                	push   $0x0
  803879:	6a 00                	push   $0x0
  80387b:	ff 75 10             	pushl  0x10(%ebp)
  80387e:	ff 75 0c             	pushl  0xc(%ebp)
  803881:	ff 75 08             	pushl  0x8(%ebp)
  803884:	6a 13                	push   $0x13
  803886:	e8 b6 fc ff ff       	call   803541 <syscall>
  80388b:	83 c4 18             	add    $0x18,%esp
	return ;
  80388e:	90                   	nop
}
  80388f:	c9                   	leave  
  803890:	c3                   	ret    

00803891 <sys_rcr2>:
uint32 sys_rcr2()
{
  803891:	55                   	push   %ebp
  803892:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803894:	6a 00                	push   $0x0
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 00                	push   $0x0
  80389e:	6a 1e                	push   $0x1e
  8038a0:	e8 9c fc ff ff       	call   803541 <syscall>
  8038a5:	83 c4 18             	add    $0x18,%esp
}
  8038a8:	c9                   	leave  
  8038a9:	c3                   	ret    

008038aa <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8038aa:	55                   	push   %ebp
  8038ab:	89 e5                	mov    %esp,%ebp
  8038ad:	83 ec 04             	sub    $0x4,%esp
  8038b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8038b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8038b6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8038ba:	6a 00                	push   $0x0
  8038bc:	6a 00                	push   $0x0
  8038be:	6a 00                	push   $0x0
  8038c0:	6a 00                	push   $0x0
  8038c2:	50                   	push   %eax
  8038c3:	6a 1f                	push   $0x1f
  8038c5:	e8 77 fc ff ff       	call   803541 <syscall>
  8038ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8038cd:	90                   	nop
}
  8038ce:	c9                   	leave  
  8038cf:	c3                   	ret    

008038d0 <rsttst>:
void rsttst()
{
  8038d0:	55                   	push   %ebp
  8038d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8038d3:	6a 00                	push   $0x0
  8038d5:	6a 00                	push   $0x0
  8038d7:	6a 00                	push   $0x0
  8038d9:	6a 00                	push   $0x0
  8038db:	6a 00                	push   $0x0
  8038dd:	6a 21                	push   $0x21
  8038df:	e8 5d fc ff ff       	call   803541 <syscall>
  8038e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8038e7:	90                   	nop
}
  8038e8:	c9                   	leave  
  8038e9:	c3                   	ret    

008038ea <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8038ea:	55                   	push   %ebp
  8038eb:	89 e5                	mov    %esp,%ebp
  8038ed:	83 ec 04             	sub    $0x4,%esp
  8038f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8038f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8038f6:	8b 55 18             	mov    0x18(%ebp),%edx
  8038f9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8038fd:	52                   	push   %edx
  8038fe:	50                   	push   %eax
  8038ff:	ff 75 10             	pushl  0x10(%ebp)
  803902:	ff 75 0c             	pushl  0xc(%ebp)
  803905:	ff 75 08             	pushl  0x8(%ebp)
  803908:	6a 20                	push   $0x20
  80390a:	e8 32 fc ff ff       	call   803541 <syscall>
  80390f:	83 c4 18             	add    $0x18,%esp
	return ;
  803912:	90                   	nop
}
  803913:	c9                   	leave  
  803914:	c3                   	ret    

00803915 <chktst>:
void chktst(uint32 n)
{
  803915:	55                   	push   %ebp
  803916:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803918:	6a 00                	push   $0x0
  80391a:	6a 00                	push   $0x0
  80391c:	6a 00                	push   $0x0
  80391e:	6a 00                	push   $0x0
  803920:	ff 75 08             	pushl  0x8(%ebp)
  803923:	6a 22                	push   $0x22
  803925:	e8 17 fc ff ff       	call   803541 <syscall>
  80392a:	83 c4 18             	add    $0x18,%esp
	return ;
  80392d:	90                   	nop
}
  80392e:	c9                   	leave  
  80392f:	c3                   	ret    

00803930 <inctst>:

void inctst()
{
  803930:	55                   	push   %ebp
  803931:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803933:	6a 00                	push   $0x0
  803935:	6a 00                	push   $0x0
  803937:	6a 00                	push   $0x0
  803939:	6a 00                	push   $0x0
  80393b:	6a 00                	push   $0x0
  80393d:	6a 23                	push   $0x23
  80393f:	e8 fd fb ff ff       	call   803541 <syscall>
  803944:	83 c4 18             	add    $0x18,%esp
	return ;
  803947:	90                   	nop
}
  803948:	c9                   	leave  
  803949:	c3                   	ret    

0080394a <gettst>:
uint32 gettst()
{
  80394a:	55                   	push   %ebp
  80394b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80394d:	6a 00                	push   $0x0
  80394f:	6a 00                	push   $0x0
  803951:	6a 00                	push   $0x0
  803953:	6a 00                	push   $0x0
  803955:	6a 00                	push   $0x0
  803957:	6a 24                	push   $0x24
  803959:	e8 e3 fb ff ff       	call   803541 <syscall>
  80395e:	83 c4 18             	add    $0x18,%esp
}
  803961:	c9                   	leave  
  803962:	c3                   	ret    

00803963 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803963:	55                   	push   %ebp
  803964:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803966:	6a 00                	push   $0x0
  803968:	6a 00                	push   $0x0
  80396a:	6a 00                	push   $0x0
  80396c:	6a 00                	push   $0x0
  80396e:	6a 00                	push   $0x0
  803970:	6a 25                	push   $0x25
  803972:	e8 ca fb ff ff       	call   803541 <syscall>
  803977:	83 c4 18             	add    $0x18,%esp
  80397a:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  80397f:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803984:	c9                   	leave  
  803985:	c3                   	ret    

00803986 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803986:	55                   	push   %ebp
  803987:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803989:	8b 45 08             	mov    0x8(%ebp),%eax
  80398c:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803991:	6a 00                	push   $0x0
  803993:	6a 00                	push   $0x0
  803995:	6a 00                	push   $0x0
  803997:	6a 00                	push   $0x0
  803999:	ff 75 08             	pushl  0x8(%ebp)
  80399c:	6a 26                	push   $0x26
  80399e:	e8 9e fb ff ff       	call   803541 <syscall>
  8039a3:	83 c4 18             	add    $0x18,%esp
	return ;
  8039a6:	90                   	nop
}
  8039a7:	c9                   	leave  
  8039a8:	c3                   	ret    

008039a9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8039a9:	55                   	push   %ebp
  8039aa:	89 e5                	mov    %esp,%ebp
  8039ac:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8039ad:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8039b0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8039b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8039b9:	6a 00                	push   $0x0
  8039bb:	53                   	push   %ebx
  8039bc:	51                   	push   %ecx
  8039bd:	52                   	push   %edx
  8039be:	50                   	push   %eax
  8039bf:	6a 27                	push   $0x27
  8039c1:	e8 7b fb ff ff       	call   803541 <syscall>
  8039c6:	83 c4 18             	add    $0x18,%esp
}
  8039c9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8039cc:	c9                   	leave  
  8039cd:	c3                   	ret    

008039ce <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8039ce:	55                   	push   %ebp
  8039cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8039d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d7:	6a 00                	push   $0x0
  8039d9:	6a 00                	push   $0x0
  8039db:	6a 00                	push   $0x0
  8039dd:	52                   	push   %edx
  8039de:	50                   	push   %eax
  8039df:	6a 28                	push   $0x28
  8039e1:	e8 5b fb ff ff       	call   803541 <syscall>
  8039e6:	83 c4 18             	add    $0x18,%esp
}
  8039e9:	c9                   	leave  
  8039ea:	c3                   	ret    

008039eb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8039eb:	55                   	push   %ebp
  8039ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8039ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8039f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f7:	6a 00                	push   $0x0
  8039f9:	51                   	push   %ecx
  8039fa:	ff 75 10             	pushl  0x10(%ebp)
  8039fd:	52                   	push   %edx
  8039fe:	50                   	push   %eax
  8039ff:	6a 29                	push   $0x29
  803a01:	e8 3b fb ff ff       	call   803541 <syscall>
  803a06:	83 c4 18             	add    $0x18,%esp
}
  803a09:	c9                   	leave  
  803a0a:	c3                   	ret    

00803a0b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803a0b:	55                   	push   %ebp
  803a0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803a0e:	6a 00                	push   $0x0
  803a10:	6a 00                	push   $0x0
  803a12:	ff 75 10             	pushl  0x10(%ebp)
  803a15:	ff 75 0c             	pushl  0xc(%ebp)
  803a18:	ff 75 08             	pushl  0x8(%ebp)
  803a1b:	6a 12                	push   $0x12
  803a1d:	e8 1f fb ff ff       	call   803541 <syscall>
  803a22:	83 c4 18             	add    $0x18,%esp
	return ;
  803a25:	90                   	nop
}
  803a26:	c9                   	leave  
  803a27:	c3                   	ret    

00803a28 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803a28:	55                   	push   %ebp
  803a29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803a2b:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a2e:	8b 45 08             	mov    0x8(%ebp),%eax
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 00                	push   $0x0
  803a37:	52                   	push   %edx
  803a38:	50                   	push   %eax
  803a39:	6a 2a                	push   $0x2a
  803a3b:	e8 01 fb ff ff       	call   803541 <syscall>
  803a40:	83 c4 18             	add    $0x18,%esp
	return;
  803a43:	90                   	nop
}
  803a44:	c9                   	leave  
  803a45:	c3                   	ret    

00803a46 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803a46:	55                   	push   %ebp
  803a47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	6a 00                	push   $0x0
  803a51:	6a 00                	push   $0x0
  803a53:	6a 2b                	push   $0x2b
  803a55:	e8 e7 fa ff ff       	call   803541 <syscall>
  803a5a:	83 c4 18             	add    $0x18,%esp
}
  803a5d:	c9                   	leave  
  803a5e:	c3                   	ret    

00803a5f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803a5f:	55                   	push   %ebp
  803a60:	89 e5                	mov    %esp,%ebp
  803a62:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803a65:	83 ec 04             	sub    $0x4,%esp
  803a68:	68 a8 58 80 00       	push   $0x8058a8
  803a6d:	68 0a 01 00 00       	push   $0x10a
  803a72:	68 b8 58 80 00       	push   $0x8058b8
  803a77:	e8 88 e0 ff ff       	call   801b04 <_panic>

00803a7c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803a7c:	55                   	push   %ebp
  803a7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 00                	push   $0x0
  803a83:	6a 00                	push   $0x0
  803a85:	ff 75 0c             	pushl  0xc(%ebp)
  803a88:	ff 75 08             	pushl  0x8(%ebp)
  803a8b:	6a 33                	push   $0x33
  803a8d:	e8 af fa ff ff       	call   803541 <syscall>
  803a92:	83 c4 18             	add    $0x18,%esp
	return;
  803a95:	90                   	nop
}
  803a96:	c9                   	leave  
  803a97:	c3                   	ret    

00803a98 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803a98:	55                   	push   %ebp
  803a99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803a9b:	6a 00                	push   $0x0
  803a9d:	6a 00                	push   $0x0
  803a9f:	6a 00                	push   $0x0
  803aa1:	ff 75 0c             	pushl  0xc(%ebp)
  803aa4:	ff 75 08             	pushl  0x8(%ebp)
  803aa7:	6a 34                	push   $0x34
  803aa9:	e8 93 fa ff ff       	call   803541 <syscall>
  803aae:	83 c4 18             	add    $0x18,%esp
	return ;
  803ab1:	90                   	nop
}
  803ab2:	c9                   	leave  
  803ab3:	c3                   	ret    

00803ab4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ab4:	55                   	push   %ebp
  803ab5:	89 e5                	mov    %esp,%ebp
  803ab7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803aba:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803ac1:	eb 36                	jmp    803af9 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ac3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ac6:	c1 e0 04             	shl    $0x4,%eax
  803ac9:	05 60 62 94 00       	add    $0x946260,%eax
  803ace:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ad4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ad7:	c1 e0 04             	shl    $0x4,%eax
  803ada:	05 64 62 94 00       	add    $0x946264,%eax
  803adf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ae5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ae8:	c1 e0 04             	shl    $0x4,%eax
  803aeb:	05 6c 62 94 00       	add    $0x94626c,%eax
  803af0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803af6:	ff 45 fc             	incl   -0x4(%ebp)
  803af9:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803afd:	7e c4                	jle    803ac3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803aff:	90                   	nop
  803b00:	c9                   	leave  
  803b01:	c3                   	ret    

00803b02 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803b02:	55                   	push   %ebp
  803b03:	89 e5                	mov    %esp,%ebp
  803b05:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b08:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803b0f:	eb 24                	jmp    803b35 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803b11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b14:	c1 e0 04             	shl    $0x4,%eax
  803b17:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b1c:	8b 00                	mov    (%eax),%eax
  803b1e:	83 ec 04             	sub    $0x4,%esp
  803b21:	50                   	push   %eax
  803b22:	ff 75 f4             	pushl  -0xc(%ebp)
  803b25:	68 c8 58 80 00       	push   $0x8058c8
  803b2a:	e8 a3 e2 ff ff       	call   801dd2 <cprintf>
  803b2f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b32:	ff 45 f4             	incl   -0xc(%ebp)
  803b35:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803b39:	7e d6                	jle    803b11 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803b3b:	90                   	nop
  803b3c:	c9                   	leave  
  803b3d:	c3                   	ret    

00803b3e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803b3e:	55                   	push   %ebp
  803b3f:	89 e5                	mov    %esp,%ebp
  803b41:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803b44:	8b 45 08             	mov    0x8(%ebp),%eax
  803b47:	83 e8 0a             	sub    $0xa,%eax
  803b4a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803b4d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b50:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803b53:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803b56:	8a 00                	mov    (%eax),%al
  803b58:	0f b6 c0             	movzbl %al,%eax
  803b5b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803b5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b61:	ba 01 00 00 00       	mov    $0x1,%edx
  803b66:	88 c1                	mov    %al,%cl
  803b68:	d3 e2                	shl    %cl,%edx
  803b6a:	89 d0                	mov    %edx,%eax

}
  803b6c:	c9                   	leave  
  803b6d:	c3                   	ret    

00803b6e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803b6e:	55                   	push   %ebp
  803b6f:	89 e5                	mov    %esp,%ebp
  803b71:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803b74:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b78:	75 0a                	jne    803b84 <alloc_block+0x16>
  803b7a:	b8 00 00 00 00       	mov    $0x0,%eax
  803b7f:	e9 9e 04 00 00       	jmp    804022 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803b84:	8b 45 08             	mov    0x8(%ebp),%eax
  803b87:	83 c0 0a             	add    $0xa,%eax
  803b8a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803b8d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803b94:	eb 1e                	jmp    803bb4 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803b96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b99:	ba 01 00 00 00       	mov    $0x1,%edx
  803b9e:	88 c1                	mov    %al,%cl
  803ba0:	d3 e2                	shl    %cl,%edx
  803ba2:	89 d0                	mov    %edx,%eax
  803ba4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ba7:	72 08                	jb     803bb1 <alloc_block+0x43>
			level=i;
  803ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803bac:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803baf:	eb 09                	jmp    803bba <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803bb1:	ff 45 f0             	incl   -0x10(%ebp)
  803bb4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803bb8:	7e dc                	jle    803b96 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803bba:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803bc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803bc7:	eb 23                	jmp    803bec <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803bc9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803bcc:	c1 e0 04             	shl    $0x4,%eax
  803bcf:	05 6c 62 94 00       	add    $0x94626c,%eax
  803bd4:	8b 00                	mov    (%eax),%eax
  803bd6:	85 c0                	test   %eax,%eax
  803bd8:	74 0f                	je     803be9 <alloc_block+0x7b>
			found = 1;
  803bda:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803be1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803be4:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803be7:	eb 09                	jmp    803bf2 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803be9:	ff 45 e4             	incl   -0x1c(%ebp)
  803bec:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803bf0:	7e d7                	jle    803bc9 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803bf2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bf6:	0f 85 4e 03 00 00    	jne    803f4a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803bfc:	e8 46 f2 ff ff       	call   802e47 <create_buddy_space>
  803c01:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803c04:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803c08:	75 0a                	jne    803c14 <alloc_block+0xa6>
  803c0a:	b8 00 00 00 00       	mov    $0x0,%eax
  803c0f:	e9 0e 04 00 00       	jmp    804022 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803c14:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c17:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803c1a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c1d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803c20:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803c23:	05 00 08 00 00       	add    $0x800,%eax
  803c28:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803c2b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803c2e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803c31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c34:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803c38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c3b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803c3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c41:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803c45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c48:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803c4b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803c4f:	75 14                	jne    803c65 <alloc_block+0xf7>
  803c51:	83 ec 04             	sub    $0x4,%esp
  803c54:	68 d8 58 80 00       	push   $0x8058d8
  803c59:	6a 5a                	push   $0x5a
  803c5b:	68 fb 58 80 00       	push   $0x8058fb
  803c60:	e8 9f de ff ff       	call   801b04 <_panic>
  803c65:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803c6b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c6e:	89 50 02             	mov    %edx,0x2(%eax)
  803c71:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c74:	8b 40 02             	mov    0x2(%eax),%eax
  803c77:	85 c0                	test   %eax,%eax
  803c79:	74 0d                	je     803c88 <alloc_block+0x11a>
  803c7b:	a1 10 63 94 00       	mov    0x946310,%eax
  803c80:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803c83:	89 50 06             	mov    %edx,0x6(%eax)
  803c86:	eb 08                	jmp    803c90 <alloc_block+0x122>
  803c88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c8b:	a3 14 63 94 00       	mov    %eax,0x946314
  803c90:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c93:	a3 10 63 94 00       	mov    %eax,0x946310
  803c98:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c9b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ca2:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803ca7:	40                   	inc    %eax
  803ca8:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803cad:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803cb1:	75 14                	jne    803cc7 <alloc_block+0x159>
  803cb3:	83 ec 04             	sub    $0x4,%esp
  803cb6:	68 d8 58 80 00       	push   $0x8058d8
  803cbb:	6a 5b                	push   $0x5b
  803cbd:	68 fb 58 80 00       	push   $0x8058fb
  803cc2:	e8 3d de ff ff       	call   801b04 <_panic>
  803cc7:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803ccd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cd0:	89 50 02             	mov    %edx,0x2(%eax)
  803cd3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cd6:	8b 40 02             	mov    0x2(%eax),%eax
  803cd9:	85 c0                	test   %eax,%eax
  803cdb:	74 0d                	je     803cea <alloc_block+0x17c>
  803cdd:	a1 10 63 94 00       	mov    0x946310,%eax
  803ce2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803ce5:	89 50 06             	mov    %edx,0x6(%eax)
  803ce8:	eb 08                	jmp    803cf2 <alloc_block+0x184>
  803cea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ced:	a3 14 63 94 00       	mov    %eax,0x946314
  803cf2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cf5:	a3 10 63 94 00       	mov    %eax,0x946310
  803cfa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cfd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d04:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803d09:	40                   	inc    %eax
  803d0a:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803d0f:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803d16:	e9 2f 02 00 00       	jmp    803f4a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803d1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d1e:	c1 e0 04             	shl    $0x4,%eax
  803d21:	05 60 62 94 00       	add    $0x946260,%eax
  803d26:	8b 00                	mov    (%eax),%eax
  803d28:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803d2b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803d2f:	75 14                	jne    803d45 <alloc_block+0x1d7>
  803d31:	83 ec 04             	sub    $0x4,%esp
  803d34:	68 13 59 80 00       	push   $0x805913
  803d39:	6a 62                	push   $0x62
  803d3b:	68 fb 58 80 00       	push   $0x8058fb
  803d40:	e8 bf dd ff ff       	call   801b04 <_panic>
  803d45:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d48:	8b 40 02             	mov    0x2(%eax),%eax
  803d4b:	85 c0                	test   %eax,%eax
  803d4d:	74 11                	je     803d60 <alloc_block+0x1f2>
  803d4f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d52:	8b 40 02             	mov    0x2(%eax),%eax
  803d55:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d58:	8b 52 06             	mov    0x6(%edx),%edx
  803d5b:	89 50 06             	mov    %edx,0x6(%eax)
  803d5e:	eb 14                	jmp    803d74 <alloc_block+0x206>
  803d60:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d63:	8b 40 06             	mov    0x6(%eax),%eax
  803d66:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803d69:	c1 e2 04             	shl    $0x4,%edx
  803d6c:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803d72:	89 02                	mov    %eax,(%edx)
  803d74:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d77:	8b 40 06             	mov    0x6(%eax),%eax
  803d7a:	85 c0                	test   %eax,%eax
  803d7c:	74 11                	je     803d8f <alloc_block+0x221>
  803d7e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d81:	8b 40 06             	mov    0x6(%eax),%eax
  803d84:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d87:	8b 52 02             	mov    0x2(%edx),%edx
  803d8a:	89 50 02             	mov    %edx,0x2(%eax)
  803d8d:	eb 14                	jmp    803da3 <alloc_block+0x235>
  803d8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d92:	8b 40 02             	mov    0x2(%eax),%eax
  803d95:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803d98:	c1 e2 04             	shl    $0x4,%edx
  803d9b:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803da1:	89 02                	mov    %eax,(%edx)
  803da3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803da6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803dad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803db0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803db7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dba:	c1 e0 04             	shl    $0x4,%eax
  803dbd:	05 6c 62 94 00       	add    $0x94626c,%eax
  803dc2:	8b 00                	mov    (%eax),%eax
  803dc4:	8d 50 ff             	lea    -0x1(%eax),%edx
  803dc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dca:	c1 e0 04             	shl    $0x4,%eax
  803dcd:	05 6c 62 94 00       	add    $0x94626c,%eax
  803dd2:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803dd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dd7:	48                   	dec    %eax
  803dd8:	ba 01 00 00 00       	mov    $0x1,%edx
  803ddd:	88 c1                	mov    %al,%cl
  803ddf:	d3 e2                	shl    %cl,%edx
  803de1:	89 d0                	mov    %edx,%eax
  803de3:	89 c2                	mov    %eax,%edx
  803de5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803de8:	31 d0                	xor    %edx,%eax
  803dea:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803ded:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803df0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803df3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803df6:	8d 50 ff             	lea    -0x1(%eax),%edx
  803df9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dfc:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803dfe:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e01:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803e05:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e08:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803e0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e0f:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e12:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e15:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803e17:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803e1b:	75 14                	jne    803e31 <alloc_block+0x2c3>
  803e1d:	83 ec 04             	sub    $0x4,%esp
  803e20:	68 d8 58 80 00       	push   $0x8058d8
  803e25:	6a 69                	push   $0x69
  803e27:	68 fb 58 80 00       	push   $0x8058fb
  803e2c:	e8 d3 dc ff ff       	call   801b04 <_panic>
  803e31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e34:	48                   	dec    %eax
  803e35:	c1 e0 04             	shl    $0x4,%eax
  803e38:	05 60 62 94 00       	add    $0x946260,%eax
  803e3d:	8b 10                	mov    (%eax),%edx
  803e3f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e42:	89 50 02             	mov    %edx,0x2(%eax)
  803e45:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e48:	8b 40 02             	mov    0x2(%eax),%eax
  803e4b:	85 c0                	test   %eax,%eax
  803e4d:	74 16                	je     803e65 <alloc_block+0x2f7>
  803e4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e52:	48                   	dec    %eax
  803e53:	c1 e0 04             	shl    $0x4,%eax
  803e56:	05 60 62 94 00       	add    $0x946260,%eax
  803e5b:	8b 00                	mov    (%eax),%eax
  803e5d:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803e60:	89 50 06             	mov    %edx,0x6(%eax)
  803e63:	eb 12                	jmp    803e77 <alloc_block+0x309>
  803e65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e68:	48                   	dec    %eax
  803e69:	c1 e0 04             	shl    $0x4,%eax
  803e6c:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803e72:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e75:	89 02                	mov    %eax,(%edx)
  803e77:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e7a:	48                   	dec    %eax
  803e7b:	c1 e0 04             	shl    $0x4,%eax
  803e7e:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803e84:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e87:	89 02                	mov    %eax,(%edx)
  803e89:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e8c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e96:	48                   	dec    %eax
  803e97:	89 c2                	mov    %eax,%edx
  803e99:	c1 e2 04             	shl    $0x4,%edx
  803e9c:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803ea2:	8b 12                	mov    (%edx),%edx
  803ea4:	42                   	inc    %edx
  803ea5:	c1 e0 04             	shl    $0x4,%eax
  803ea8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ead:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803eaf:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803eb3:	75 14                	jne    803ec9 <alloc_block+0x35b>
  803eb5:	83 ec 04             	sub    $0x4,%esp
  803eb8:	68 d8 58 80 00       	push   $0x8058d8
  803ebd:	6a 6a                	push   $0x6a
  803ebf:	68 fb 58 80 00       	push   $0x8058fb
  803ec4:	e8 3b dc ff ff       	call   801b04 <_panic>
  803ec9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ecc:	48                   	dec    %eax
  803ecd:	c1 e0 04             	shl    $0x4,%eax
  803ed0:	05 60 62 94 00       	add    $0x946260,%eax
  803ed5:	8b 10                	mov    (%eax),%edx
  803ed7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eda:	89 50 02             	mov    %edx,0x2(%eax)
  803edd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ee0:	8b 40 02             	mov    0x2(%eax),%eax
  803ee3:	85 c0                	test   %eax,%eax
  803ee5:	74 16                	je     803efd <alloc_block+0x38f>
  803ee7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eea:	48                   	dec    %eax
  803eeb:	c1 e0 04             	shl    $0x4,%eax
  803eee:	05 60 62 94 00       	add    $0x946260,%eax
  803ef3:	8b 00                	mov    (%eax),%eax
  803ef5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ef8:	89 50 06             	mov    %edx,0x6(%eax)
  803efb:	eb 12                	jmp    803f0f <alloc_block+0x3a1>
  803efd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f00:	48                   	dec    %eax
  803f01:	c1 e0 04             	shl    $0x4,%eax
  803f04:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803f0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f0d:	89 02                	mov    %eax,(%edx)
  803f0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f12:	48                   	dec    %eax
  803f13:	c1 e0 04             	shl    $0x4,%eax
  803f16:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803f1c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f1f:	89 02                	mov    %eax,(%edx)
  803f21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f24:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f2e:	48                   	dec    %eax
  803f2f:	89 c2                	mov    %eax,%edx
  803f31:	c1 e2 04             	shl    $0x4,%edx
  803f34:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803f3a:	8b 12                	mov    (%edx),%edx
  803f3c:	42                   	inc    %edx
  803f3d:	c1 e0 04             	shl    $0x4,%eax
  803f40:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f45:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803f47:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803f4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803f50:	0f 87 c5 fd ff ff    	ja     803d1b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803f56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f59:	c1 e0 04             	shl    $0x4,%eax
  803f5c:	05 60 62 94 00       	add    $0x946260,%eax
  803f61:	8b 00                	mov    (%eax),%eax
  803f63:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803f66:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803f6a:	75 14                	jne    803f80 <alloc_block+0x412>
  803f6c:	83 ec 04             	sub    $0x4,%esp
  803f6f:	68 13 59 80 00       	push   $0x805913
  803f74:	6a 6e                	push   $0x6e
  803f76:	68 fb 58 80 00       	push   $0x8058fb
  803f7b:	e8 84 db ff ff       	call   801b04 <_panic>
  803f80:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f83:	8b 40 02             	mov    0x2(%eax),%eax
  803f86:	85 c0                	test   %eax,%eax
  803f88:	74 11                	je     803f9b <alloc_block+0x42d>
  803f8a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f8d:	8b 40 02             	mov    0x2(%eax),%eax
  803f90:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803f93:	8b 52 06             	mov    0x6(%edx),%edx
  803f96:	89 50 06             	mov    %edx,0x6(%eax)
  803f99:	eb 14                	jmp    803faf <alloc_block+0x441>
  803f9b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f9e:	8b 40 06             	mov    0x6(%eax),%eax
  803fa1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fa4:	c1 e2 04             	shl    $0x4,%edx
  803fa7:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803fad:	89 02                	mov    %eax,(%edx)
  803faf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fb2:	8b 40 06             	mov    0x6(%eax),%eax
  803fb5:	85 c0                	test   %eax,%eax
  803fb7:	74 11                	je     803fca <alloc_block+0x45c>
  803fb9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fbc:	8b 40 06             	mov    0x6(%eax),%eax
  803fbf:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803fc2:	8b 52 02             	mov    0x2(%edx),%edx
  803fc5:	89 50 02             	mov    %edx,0x2(%eax)
  803fc8:	eb 14                	jmp    803fde <alloc_block+0x470>
  803fca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fcd:	8b 40 02             	mov    0x2(%eax),%eax
  803fd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fd3:	c1 e2 04             	shl    $0x4,%edx
  803fd6:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803fdc:	89 02                	mov    %eax,(%edx)
  803fde:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fe1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803fe8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803feb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ff2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ff5:	c1 e0 04             	shl    $0x4,%eax
  803ff8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ffd:	8b 00                	mov    (%eax),%eax
  803fff:	8d 50 ff             	lea    -0x1(%eax),%edx
  804002:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804005:	c1 e0 04             	shl    $0x4,%eax
  804008:	05 6c 62 94 00       	add    $0x94626c,%eax
  80400d:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80400f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804012:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804016:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804019:	83 c0 0a             	add    $0xa,%eax
  80401c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80401f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804022:	c9                   	leave  
  804023:	c3                   	ret    

00804024 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804024:	55                   	push   %ebp
  804025:	89 e5                	mov    %esp,%ebp
  804027:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80402a:	8b 45 08             	mov    0x8(%ebp),%eax
  80402d:	83 e8 0a             	sub    $0xa,%eax
  804030:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804033:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804036:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804039:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80403c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804040:	e9 1a 01 00 00       	jmp    80415f <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804045:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804048:	83 c0 0a             	add    $0xa,%eax
  80404b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80404e:	ff 75 ec             	pushl  -0x14(%ebp)
  804051:	e8 e8 fa ff ff       	call   803b3e <get_block_size>
  804056:	83 c4 04             	add    $0x4,%esp
  804059:	33 45 f4             	xor    -0xc(%ebp),%eax
  80405c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80405f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804062:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804065:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804068:	8a 40 01             	mov    0x1(%eax),%al
  80406b:	3c 01                	cmp    $0x1,%al
  80406d:	0f 85 f9 00 00 00    	jne    80416c <free_block+0x148>
  804073:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804076:	8a 10                	mov    (%eax),%dl
  804078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80407b:	8a 00                	mov    (%eax),%al
  80407d:	38 c2                	cmp    %al,%dl
  80407f:	0f 85 e7 00 00 00    	jne    80416c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804085:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804088:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80408b:	73 06                	jae    804093 <free_block+0x6f>
  80408d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804090:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804093:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804097:	75 17                	jne    8040b0 <free_block+0x8c>
  804099:	83 ec 04             	sub    $0x4,%esp
  80409c:	68 13 59 80 00       	push   $0x805913
  8040a1:	68 83 00 00 00       	push   $0x83
  8040a6:	68 fb 58 80 00       	push   $0x8058fb
  8040ab:	e8 54 da ff ff       	call   801b04 <_panic>
  8040b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040b3:	8b 40 02             	mov    0x2(%eax),%eax
  8040b6:	85 c0                	test   %eax,%eax
  8040b8:	74 11                	je     8040cb <free_block+0xa7>
  8040ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040bd:	8b 40 02             	mov    0x2(%eax),%eax
  8040c0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040c3:	8b 52 06             	mov    0x6(%edx),%edx
  8040c6:	89 50 06             	mov    %edx,0x6(%eax)
  8040c9:	eb 19                	jmp    8040e4 <free_block+0xc0>
  8040cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ce:	8a 00                	mov    (%eax),%al
  8040d0:	0f b6 d0             	movzbl %al,%edx
  8040d3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040d6:	8b 40 06             	mov    0x6(%eax),%eax
  8040d9:	c1 e2 04             	shl    $0x4,%edx
  8040dc:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8040e2:	89 02                	mov    %eax,(%edx)
  8040e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040e7:	8b 40 06             	mov    0x6(%eax),%eax
  8040ea:	85 c0                	test   %eax,%eax
  8040ec:	74 11                	je     8040ff <free_block+0xdb>
  8040ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040f1:	8b 40 06             	mov    0x6(%eax),%eax
  8040f4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040f7:	8b 52 02             	mov    0x2(%edx),%edx
  8040fa:	89 50 02             	mov    %edx,0x2(%eax)
  8040fd:	eb 19                	jmp    804118 <free_block+0xf4>
  8040ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804102:	8a 00                	mov    (%eax),%al
  804104:	0f b6 d0             	movzbl %al,%edx
  804107:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80410a:	8b 40 02             	mov    0x2(%eax),%eax
  80410d:	c1 e2 04             	shl    $0x4,%edx
  804110:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804116:	89 02                	mov    %eax,(%edx)
  804118:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80411b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804122:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804125:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80412c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80412f:	8a 00                	mov    (%eax),%al
  804131:	0f b6 c0             	movzbl %al,%eax
  804134:	89 c2                	mov    %eax,%edx
  804136:	c1 e2 04             	shl    $0x4,%edx
  804139:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80413f:	8b 12                	mov    (%edx),%edx
  804141:	4a                   	dec    %edx
  804142:	c1 e0 04             	shl    $0x4,%eax
  804145:	05 6c 62 94 00       	add    $0x94626c,%eax
  80414a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80414c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80414f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804152:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804155:	8a 00                	mov    (%eax),%al
  804157:	8d 50 01             	lea    0x1(%eax),%edx
  80415a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80415d:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80415f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804162:	8a 00                	mov    (%eax),%al
  804164:	3c 0b                	cmp    $0xb,%al
  804166:	0f 86 d9 fe ff ff    	jbe    804045 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80416c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80416f:	8a 00                	mov    (%eax),%al
  804171:	3c 0b                	cmp    $0xb,%al
  804173:	76 1c                	jbe    804191 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804175:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804178:	83 c0 0a             	add    $0xa,%eax
  80417b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80417e:	83 ec 0c             	sub    $0xc,%esp
  804181:	ff 75 e0             	pushl  -0x20(%ebp)
  804184:	e8 08 ed ff ff       	call   802e91 <delete_buddy_space>
  804189:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80418c:	e9 af 00 00 00       	jmp    804240 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804191:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804195:	75 17                	jne    8041ae <free_block+0x18a>
  804197:	83 ec 04             	sub    $0x4,%esp
  80419a:	68 d8 58 80 00       	push   $0x8058d8
  80419f:	68 8d 00 00 00       	push   $0x8d
  8041a4:	68 fb 58 80 00       	push   $0x8058fb
  8041a9:	e8 56 d9 ff ff       	call   801b04 <_panic>
  8041ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041b1:	8a 00                	mov    (%eax),%al
  8041b3:	0f b6 c0             	movzbl %al,%eax
  8041b6:	c1 e0 04             	shl    $0x4,%eax
  8041b9:	05 60 62 94 00       	add    $0x946260,%eax
  8041be:	8b 10                	mov    (%eax),%edx
  8041c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c3:	89 50 02             	mov    %edx,0x2(%eax)
  8041c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c9:	8b 40 02             	mov    0x2(%eax),%eax
  8041cc:	85 c0                	test   %eax,%eax
  8041ce:	74 1a                	je     8041ea <free_block+0x1c6>
  8041d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041d3:	8a 00                	mov    (%eax),%al
  8041d5:	0f b6 c0             	movzbl %al,%eax
  8041d8:	c1 e0 04             	shl    $0x4,%eax
  8041db:	05 60 62 94 00       	add    $0x946260,%eax
  8041e0:	8b 00                	mov    (%eax),%eax
  8041e2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8041e5:	89 50 06             	mov    %edx,0x6(%eax)
  8041e8:	eb 16                	jmp    804200 <free_block+0x1dc>
  8041ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ed:	8a 00                	mov    (%eax),%al
  8041ef:	0f b6 c0             	movzbl %al,%eax
  8041f2:	c1 e0 04             	shl    $0x4,%eax
  8041f5:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8041fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041fe:	89 02                	mov    %eax,(%edx)
  804200:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804203:	8a 00                	mov    (%eax),%al
  804205:	0f b6 c0             	movzbl %al,%eax
  804208:	c1 e0 04             	shl    $0x4,%eax
  80420b:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804211:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804214:	89 02                	mov    %eax,(%edx)
  804216:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804219:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804220:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804223:	8a 00                	mov    (%eax),%al
  804225:	0f b6 c0             	movzbl %al,%eax
  804228:	89 c2                	mov    %eax,%edx
  80422a:	c1 e2 04             	shl    $0x4,%edx
  80422d:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804233:	8b 12                	mov    (%edx),%edx
  804235:	42                   	inc    %edx
  804236:	c1 e0 04             	shl    $0x4,%eax
  804239:	05 6c 62 94 00       	add    $0x94626c,%eax
  80423e:	89 10                	mov    %edx,(%eax)
}
  804240:	90                   	nop
  804241:	c9                   	leave  
  804242:	c3                   	ret    

00804243 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804243:	55                   	push   %ebp
  804244:	89 e5                	mov    %esp,%ebp
  804246:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  804249:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80424d:	75 13                	jne    804262 <realloc_block+0x1f>
  80424f:	83 ec 0c             	sub    $0xc,%esp
  804252:	ff 75 0c             	pushl  0xc(%ebp)
  804255:	e8 14 f9 ff ff       	call   803b6e <alloc_block>
  80425a:	83 c4 10             	add    $0x10,%esp
  80425d:	e9 a7 03 00 00       	jmp    804609 <realloc_block+0x3c6>
	if(newSize==0){
  804262:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804266:	75 18                	jne    804280 <realloc_block+0x3d>
		free_block(va);
  804268:	83 ec 0c             	sub    $0xc,%esp
  80426b:	ff 75 08             	pushl  0x8(%ebp)
  80426e:	e8 b1 fd ff ff       	call   804024 <free_block>
  804273:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804276:	b8 00 00 00 00       	mov    $0x0,%eax
  80427b:	e9 89 03 00 00       	jmp    804609 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  804280:	8b 45 08             	mov    0x8(%ebp),%eax
  804283:	83 e8 0a             	sub    $0xa,%eax
  804286:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  804289:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80428c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80428f:	8b 45 0c             	mov    0xc(%ebp),%eax
  804292:	83 c0 0a             	add    $0xa,%eax
  804295:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  804298:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80429f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8042a6:	eb 1e                	jmp    8042c6 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8042a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042ab:	ba 01 00 00 00       	mov    $0x1,%edx
  8042b0:	88 c1                	mov    %al,%cl
  8042b2:	d3 e2                	shl    %cl,%edx
  8042b4:	89 d0                	mov    %edx,%eax
  8042b6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8042b9:	72 08                	jb     8042c3 <realloc_block+0x80>
			needed_level=i;
  8042bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042be:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8042c1:	eb 09                	jmp    8042cc <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8042c3:	ff 45 f0             	incl   -0x10(%ebp)
  8042c6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8042ca:	7e dc                	jle    8042a8 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8042cc:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8042d0:	75 0a                	jne    8042dc <realloc_block+0x99>
  8042d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8042d7:	e9 2d 03 00 00       	jmp    804609 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8042dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042df:	8a 00                	mov    (%eax),%al
  8042e1:	0f b6 c0             	movzbl %al,%eax
  8042e4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042e7:	0f 8c 0b 01 00 00    	jl     8043f8 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8042ed:	e9 ed 00 00 00       	jmp    8043df <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8042f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042f5:	8a 00                	mov    (%eax),%al
  8042f7:	0f b6 c0             	movzbl %al,%eax
  8042fa:	48                   	dec    %eax
  8042fb:	ba 01 00 00 00       	mov    $0x1,%edx
  804300:	88 c1                	mov    %al,%cl
  804302:	d3 e2                	shl    %cl,%edx
  804304:	89 d0                	mov    %edx,%eax
  804306:	33 45 e4             	xor    -0x1c(%ebp),%eax
  804309:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80430c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80430f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  804312:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804315:	8a 00                	mov    (%eax),%al
  804317:	8d 50 ff             	lea    -0x1(%eax),%edx
  80431a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80431d:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  80431f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804322:	8a 10                	mov    (%eax),%dl
  804324:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804327:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  804329:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80432c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  804330:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804334:	75 17                	jne    80434d <realloc_block+0x10a>
  804336:	83 ec 04             	sub    $0x4,%esp
  804339:	68 d8 58 80 00       	push   $0x8058d8
  80433e:	68 b4 00 00 00       	push   $0xb4
  804343:	68 fb 58 80 00       	push   $0x8058fb
  804348:	e8 b7 d7 ff ff       	call   801b04 <_panic>
  80434d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804350:	8a 00                	mov    (%eax),%al
  804352:	0f b6 c0             	movzbl %al,%eax
  804355:	c1 e0 04             	shl    $0x4,%eax
  804358:	05 60 62 94 00       	add    $0x946260,%eax
  80435d:	8b 10                	mov    (%eax),%edx
  80435f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804362:	89 50 02             	mov    %edx,0x2(%eax)
  804365:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804368:	8b 40 02             	mov    0x2(%eax),%eax
  80436b:	85 c0                	test   %eax,%eax
  80436d:	74 1a                	je     804389 <realloc_block+0x146>
  80436f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804372:	8a 00                	mov    (%eax),%al
  804374:	0f b6 c0             	movzbl %al,%eax
  804377:	c1 e0 04             	shl    $0x4,%eax
  80437a:	05 60 62 94 00       	add    $0x946260,%eax
  80437f:	8b 00                	mov    (%eax),%eax
  804381:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804384:	89 50 06             	mov    %edx,0x6(%eax)
  804387:	eb 16                	jmp    80439f <realloc_block+0x15c>
  804389:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80438c:	8a 00                	mov    (%eax),%al
  80438e:	0f b6 c0             	movzbl %al,%eax
  804391:	c1 e0 04             	shl    $0x4,%eax
  804394:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80439a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80439d:	89 02                	mov    %eax,(%edx)
  80439f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043a2:	8a 00                	mov    (%eax),%al
  8043a4:	0f b6 c0             	movzbl %al,%eax
  8043a7:	c1 e0 04             	shl    $0x4,%eax
  8043aa:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8043b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043b3:	89 02                	mov    %eax,(%edx)
  8043b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043b8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043c2:	8a 00                	mov    (%eax),%al
  8043c4:	0f b6 c0             	movzbl %al,%eax
  8043c7:	89 c2                	mov    %eax,%edx
  8043c9:	c1 e2 04             	shl    $0x4,%edx
  8043cc:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8043d2:	8b 12                	mov    (%edx),%edx
  8043d4:	42                   	inc    %edx
  8043d5:	c1 e0 04             	shl    $0x4,%eax
  8043d8:	05 6c 62 94 00       	add    $0x94626c,%eax
  8043dd:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8043df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043e2:	8a 00                	mov    (%eax),%al
  8043e4:	0f b6 c0             	movzbl %al,%eax
  8043e7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8043ea:	0f 8f 02 ff ff ff    	jg     8042f2 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8043f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8043f3:	e9 11 02 00 00       	jmp    804609 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8043f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8043fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804401:	8a 00                	mov    (%eax),%al
  804403:	0f b6 c0             	movzbl %al,%eax
  804406:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  804409:	eb 42                	jmp    80444d <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80440b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80440e:	ba 01 00 00 00       	mov    $0x1,%edx
  804413:	88 c1                	mov    %al,%cl
  804415:	d3 e2                	shl    %cl,%edx
  804417:	89 d0                	mov    %edx,%eax
  804419:	33 45 ec             	xor    -0x14(%ebp),%eax
  80441c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80441f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804422:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804425:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804428:	8a 40 01             	mov    0x1(%eax),%al
  80442b:	3c 01                	cmp    $0x1,%al
  80442d:	75 26                	jne    804455 <realloc_block+0x212>
  80442f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804432:	8a 00                	mov    (%eax),%al
  804434:	0f b6 c0             	movzbl %al,%eax
  804437:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80443a:	75 19                	jne    804455 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80443c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80443f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804442:	73 06                	jae    80444a <realloc_block+0x207>
  804444:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804447:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80444a:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80444d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804450:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804453:	7c b6                	jl     80440b <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804455:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804458:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80445b:	0f 85 56 01 00 00    	jne    8045b7 <realloc_block+0x374>
		check_address=address;
  804461:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804464:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804467:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80446a:	8a 00                	mov    (%eax),%al
  80446c:	0f b6 c0             	movzbl %al,%eax
  80446f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  804472:	e9 e4 00 00 00       	jmp    80455b <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804477:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80447a:	ba 01 00 00 00       	mov    $0x1,%edx
  80447f:	88 c1                	mov    %al,%cl
  804481:	d3 e2                	shl    %cl,%edx
  804483:	89 d0                	mov    %edx,%eax
  804485:	33 45 ec             	xor    -0x14(%ebp),%eax
  804488:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80448b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80448e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804491:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804495:	75 17                	jne    8044ae <realloc_block+0x26b>
  804497:	83 ec 04             	sub    $0x4,%esp
  80449a:	68 13 59 80 00       	push   $0x805913
  80449f:	68 ca 00 00 00       	push   $0xca
  8044a4:	68 fb 58 80 00       	push   $0x8058fb
  8044a9:	e8 56 d6 ff ff       	call   801b04 <_panic>
  8044ae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044b1:	8b 40 02             	mov    0x2(%eax),%eax
  8044b4:	85 c0                	test   %eax,%eax
  8044b6:	74 11                	je     8044c9 <realloc_block+0x286>
  8044b8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044bb:	8b 40 02             	mov    0x2(%eax),%eax
  8044be:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8044c1:	8b 52 06             	mov    0x6(%edx),%edx
  8044c4:	89 50 06             	mov    %edx,0x6(%eax)
  8044c7:	eb 19                	jmp    8044e2 <realloc_block+0x29f>
  8044c9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044cc:	8a 00                	mov    (%eax),%al
  8044ce:	0f b6 d0             	movzbl %al,%edx
  8044d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044d4:	8b 40 06             	mov    0x6(%eax),%eax
  8044d7:	c1 e2 04             	shl    $0x4,%edx
  8044da:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8044e0:	89 02                	mov    %eax,(%edx)
  8044e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044e5:	8b 40 06             	mov    0x6(%eax),%eax
  8044e8:	85 c0                	test   %eax,%eax
  8044ea:	74 11                	je     8044fd <realloc_block+0x2ba>
  8044ec:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044ef:	8b 40 06             	mov    0x6(%eax),%eax
  8044f2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8044f5:	8b 52 02             	mov    0x2(%edx),%edx
  8044f8:	89 50 02             	mov    %edx,0x2(%eax)
  8044fb:	eb 19                	jmp    804516 <realloc_block+0x2d3>
  8044fd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804500:	8a 00                	mov    (%eax),%al
  804502:	0f b6 d0             	movzbl %al,%edx
  804505:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804508:	8b 40 02             	mov    0x2(%eax),%eax
  80450b:	c1 e2 04             	shl    $0x4,%edx
  80450e:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804514:	89 02                	mov    %eax,(%edx)
  804516:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804519:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804520:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804523:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80452a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80452d:	8a 00                	mov    (%eax),%al
  80452f:	0f b6 c0             	movzbl %al,%eax
  804532:	89 c2                	mov    %eax,%edx
  804534:	c1 e2 04             	shl    $0x4,%edx
  804537:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80453d:	8b 12                	mov    (%edx),%edx
  80453f:	4a                   	dec    %edx
  804540:	c1 e0 04             	shl    $0x4,%eax
  804543:	05 6c 62 94 00       	add    $0x94626c,%eax
  804548:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80454a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80454d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804550:	73 06                	jae    804558 <realloc_block+0x315>
  804552:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804555:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804558:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80455b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80455e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804561:	0f 8c 10 ff ff ff    	jl     804477 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804567:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80456a:	83 c0 0a             	add    $0xa,%eax
  80456d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804570:	8b 45 08             	mov    0x8(%ebp),%eax
  804573:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804576:	74 23                	je     80459b <realloc_block+0x358>
  804578:	83 ec 0c             	sub    $0xc,%esp
  80457b:	ff 75 08             	pushl  0x8(%ebp)
  80457e:	e8 bb f5 ff ff       	call   803b3e <get_block_size>
  804583:	83 c4 10             	add    $0x10,%esp
  804586:	83 e8 0a             	sub    $0xa,%eax
  804589:	83 ec 04             	sub    $0x4,%esp
  80458c:	50                   	push   %eax
  80458d:	ff 75 08             	pushl  0x8(%ebp)
  804590:	ff 75 c0             	pushl  -0x40(%ebp)
  804593:	e8 1c e2 ff ff       	call   8027b4 <memmove>
  804598:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80459b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80459e:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8045a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045a4:	88 c2                	mov    %al,%dl
  8045a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8045a9:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8045ab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8045ae:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8045b2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8045b5:	eb 52                	jmp    804609 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8045b7:	83 ec 0c             	sub    $0xc,%esp
  8045ba:	ff 75 0c             	pushl  0xc(%ebp)
  8045bd:	e8 ac f5 ff ff       	call   803b6e <alloc_block>
  8045c2:	83 c4 10             	add    $0x10,%esp
  8045c5:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8045c8:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8045cc:	74 36                	je     804604 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8045ce:	83 ec 0c             	sub    $0xc,%esp
  8045d1:	ff 75 08             	pushl  0x8(%ebp)
  8045d4:	e8 65 f5 ff ff       	call   803b3e <get_block_size>
  8045d9:	83 c4 10             	add    $0x10,%esp
  8045dc:	83 e8 0a             	sub    $0xa,%eax
  8045df:	83 ec 04             	sub    $0x4,%esp
  8045e2:	50                   	push   %eax
  8045e3:	ff 75 08             	pushl  0x8(%ebp)
  8045e6:	ff 75 b8             	pushl  -0x48(%ebp)
  8045e9:	e8 4e e1 ff ff       	call   80273c <memcpy>
  8045ee:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8045f1:	83 ec 0c             	sub    $0xc,%esp
  8045f4:	ff 75 08             	pushl  0x8(%ebp)
  8045f7:	e8 28 fa ff ff       	call   804024 <free_block>
  8045fc:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8045ff:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804602:	eb 05                	jmp    804609 <realloc_block+0x3c6>
	}
	return NULL;
  804604:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804609:	c9                   	leave  
  80460a:	c3                   	ret    
  80460b:	90                   	nop

0080460c <__udivdi3>:
  80460c:	55                   	push   %ebp
  80460d:	57                   	push   %edi
  80460e:	56                   	push   %esi
  80460f:	53                   	push   %ebx
  804610:	83 ec 1c             	sub    $0x1c,%esp
  804613:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804617:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80461b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80461f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804623:	89 ca                	mov    %ecx,%edx
  804625:	89 f8                	mov    %edi,%eax
  804627:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80462b:	85 f6                	test   %esi,%esi
  80462d:	75 2d                	jne    80465c <__udivdi3+0x50>
  80462f:	39 cf                	cmp    %ecx,%edi
  804631:	77 65                	ja     804698 <__udivdi3+0x8c>
  804633:	89 fd                	mov    %edi,%ebp
  804635:	85 ff                	test   %edi,%edi
  804637:	75 0b                	jne    804644 <__udivdi3+0x38>
  804639:	b8 01 00 00 00       	mov    $0x1,%eax
  80463e:	31 d2                	xor    %edx,%edx
  804640:	f7 f7                	div    %edi
  804642:	89 c5                	mov    %eax,%ebp
  804644:	31 d2                	xor    %edx,%edx
  804646:	89 c8                	mov    %ecx,%eax
  804648:	f7 f5                	div    %ebp
  80464a:	89 c1                	mov    %eax,%ecx
  80464c:	89 d8                	mov    %ebx,%eax
  80464e:	f7 f5                	div    %ebp
  804650:	89 cf                	mov    %ecx,%edi
  804652:	89 fa                	mov    %edi,%edx
  804654:	83 c4 1c             	add    $0x1c,%esp
  804657:	5b                   	pop    %ebx
  804658:	5e                   	pop    %esi
  804659:	5f                   	pop    %edi
  80465a:	5d                   	pop    %ebp
  80465b:	c3                   	ret    
  80465c:	39 ce                	cmp    %ecx,%esi
  80465e:	77 28                	ja     804688 <__udivdi3+0x7c>
  804660:	0f bd fe             	bsr    %esi,%edi
  804663:	83 f7 1f             	xor    $0x1f,%edi
  804666:	75 40                	jne    8046a8 <__udivdi3+0x9c>
  804668:	39 ce                	cmp    %ecx,%esi
  80466a:	72 0a                	jb     804676 <__udivdi3+0x6a>
  80466c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804670:	0f 87 9e 00 00 00    	ja     804714 <__udivdi3+0x108>
  804676:	b8 01 00 00 00       	mov    $0x1,%eax
  80467b:	89 fa                	mov    %edi,%edx
  80467d:	83 c4 1c             	add    $0x1c,%esp
  804680:	5b                   	pop    %ebx
  804681:	5e                   	pop    %esi
  804682:	5f                   	pop    %edi
  804683:	5d                   	pop    %ebp
  804684:	c3                   	ret    
  804685:	8d 76 00             	lea    0x0(%esi),%esi
  804688:	31 ff                	xor    %edi,%edi
  80468a:	31 c0                	xor    %eax,%eax
  80468c:	89 fa                	mov    %edi,%edx
  80468e:	83 c4 1c             	add    $0x1c,%esp
  804691:	5b                   	pop    %ebx
  804692:	5e                   	pop    %esi
  804693:	5f                   	pop    %edi
  804694:	5d                   	pop    %ebp
  804695:	c3                   	ret    
  804696:	66 90                	xchg   %ax,%ax
  804698:	89 d8                	mov    %ebx,%eax
  80469a:	f7 f7                	div    %edi
  80469c:	31 ff                	xor    %edi,%edi
  80469e:	89 fa                	mov    %edi,%edx
  8046a0:	83 c4 1c             	add    $0x1c,%esp
  8046a3:	5b                   	pop    %ebx
  8046a4:	5e                   	pop    %esi
  8046a5:	5f                   	pop    %edi
  8046a6:	5d                   	pop    %ebp
  8046a7:	c3                   	ret    
  8046a8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8046ad:	89 eb                	mov    %ebp,%ebx
  8046af:	29 fb                	sub    %edi,%ebx
  8046b1:	89 f9                	mov    %edi,%ecx
  8046b3:	d3 e6                	shl    %cl,%esi
  8046b5:	89 c5                	mov    %eax,%ebp
  8046b7:	88 d9                	mov    %bl,%cl
  8046b9:	d3 ed                	shr    %cl,%ebp
  8046bb:	89 e9                	mov    %ebp,%ecx
  8046bd:	09 f1                	or     %esi,%ecx
  8046bf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8046c3:	89 f9                	mov    %edi,%ecx
  8046c5:	d3 e0                	shl    %cl,%eax
  8046c7:	89 c5                	mov    %eax,%ebp
  8046c9:	89 d6                	mov    %edx,%esi
  8046cb:	88 d9                	mov    %bl,%cl
  8046cd:	d3 ee                	shr    %cl,%esi
  8046cf:	89 f9                	mov    %edi,%ecx
  8046d1:	d3 e2                	shl    %cl,%edx
  8046d3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8046d7:	88 d9                	mov    %bl,%cl
  8046d9:	d3 e8                	shr    %cl,%eax
  8046db:	09 c2                	or     %eax,%edx
  8046dd:	89 d0                	mov    %edx,%eax
  8046df:	89 f2                	mov    %esi,%edx
  8046e1:	f7 74 24 0c          	divl   0xc(%esp)
  8046e5:	89 d6                	mov    %edx,%esi
  8046e7:	89 c3                	mov    %eax,%ebx
  8046e9:	f7 e5                	mul    %ebp
  8046eb:	39 d6                	cmp    %edx,%esi
  8046ed:	72 19                	jb     804708 <__udivdi3+0xfc>
  8046ef:	74 0b                	je     8046fc <__udivdi3+0xf0>
  8046f1:	89 d8                	mov    %ebx,%eax
  8046f3:	31 ff                	xor    %edi,%edi
  8046f5:	e9 58 ff ff ff       	jmp    804652 <__udivdi3+0x46>
  8046fa:	66 90                	xchg   %ax,%ax
  8046fc:	8b 54 24 08          	mov    0x8(%esp),%edx
  804700:	89 f9                	mov    %edi,%ecx
  804702:	d3 e2                	shl    %cl,%edx
  804704:	39 c2                	cmp    %eax,%edx
  804706:	73 e9                	jae    8046f1 <__udivdi3+0xe5>
  804708:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80470b:	31 ff                	xor    %edi,%edi
  80470d:	e9 40 ff ff ff       	jmp    804652 <__udivdi3+0x46>
  804712:	66 90                	xchg   %ax,%ax
  804714:	31 c0                	xor    %eax,%eax
  804716:	e9 37 ff ff ff       	jmp    804652 <__udivdi3+0x46>
  80471b:	90                   	nop

0080471c <__umoddi3>:
  80471c:	55                   	push   %ebp
  80471d:	57                   	push   %edi
  80471e:	56                   	push   %esi
  80471f:	53                   	push   %ebx
  804720:	83 ec 1c             	sub    $0x1c,%esp
  804723:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804727:	8b 74 24 34          	mov    0x34(%esp),%esi
  80472b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80472f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804733:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804737:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80473b:	89 f3                	mov    %esi,%ebx
  80473d:	89 fa                	mov    %edi,%edx
  80473f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804743:	89 34 24             	mov    %esi,(%esp)
  804746:	85 c0                	test   %eax,%eax
  804748:	75 1a                	jne    804764 <__umoddi3+0x48>
  80474a:	39 f7                	cmp    %esi,%edi
  80474c:	0f 86 a2 00 00 00    	jbe    8047f4 <__umoddi3+0xd8>
  804752:	89 c8                	mov    %ecx,%eax
  804754:	89 f2                	mov    %esi,%edx
  804756:	f7 f7                	div    %edi
  804758:	89 d0                	mov    %edx,%eax
  80475a:	31 d2                	xor    %edx,%edx
  80475c:	83 c4 1c             	add    $0x1c,%esp
  80475f:	5b                   	pop    %ebx
  804760:	5e                   	pop    %esi
  804761:	5f                   	pop    %edi
  804762:	5d                   	pop    %ebp
  804763:	c3                   	ret    
  804764:	39 f0                	cmp    %esi,%eax
  804766:	0f 87 ac 00 00 00    	ja     804818 <__umoddi3+0xfc>
  80476c:	0f bd e8             	bsr    %eax,%ebp
  80476f:	83 f5 1f             	xor    $0x1f,%ebp
  804772:	0f 84 ac 00 00 00    	je     804824 <__umoddi3+0x108>
  804778:	bf 20 00 00 00       	mov    $0x20,%edi
  80477d:	29 ef                	sub    %ebp,%edi
  80477f:	89 fe                	mov    %edi,%esi
  804781:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804785:	89 e9                	mov    %ebp,%ecx
  804787:	d3 e0                	shl    %cl,%eax
  804789:	89 d7                	mov    %edx,%edi
  80478b:	89 f1                	mov    %esi,%ecx
  80478d:	d3 ef                	shr    %cl,%edi
  80478f:	09 c7                	or     %eax,%edi
  804791:	89 e9                	mov    %ebp,%ecx
  804793:	d3 e2                	shl    %cl,%edx
  804795:	89 14 24             	mov    %edx,(%esp)
  804798:	89 d8                	mov    %ebx,%eax
  80479a:	d3 e0                	shl    %cl,%eax
  80479c:	89 c2                	mov    %eax,%edx
  80479e:	8b 44 24 08          	mov    0x8(%esp),%eax
  8047a2:	d3 e0                	shl    %cl,%eax
  8047a4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8047a8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8047ac:	89 f1                	mov    %esi,%ecx
  8047ae:	d3 e8                	shr    %cl,%eax
  8047b0:	09 d0                	or     %edx,%eax
  8047b2:	d3 eb                	shr    %cl,%ebx
  8047b4:	89 da                	mov    %ebx,%edx
  8047b6:	f7 f7                	div    %edi
  8047b8:	89 d3                	mov    %edx,%ebx
  8047ba:	f7 24 24             	mull   (%esp)
  8047bd:	89 c6                	mov    %eax,%esi
  8047bf:	89 d1                	mov    %edx,%ecx
  8047c1:	39 d3                	cmp    %edx,%ebx
  8047c3:	0f 82 87 00 00 00    	jb     804850 <__umoddi3+0x134>
  8047c9:	0f 84 91 00 00 00    	je     804860 <__umoddi3+0x144>
  8047cf:	8b 54 24 04          	mov    0x4(%esp),%edx
  8047d3:	29 f2                	sub    %esi,%edx
  8047d5:	19 cb                	sbb    %ecx,%ebx
  8047d7:	89 d8                	mov    %ebx,%eax
  8047d9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8047dd:	d3 e0                	shl    %cl,%eax
  8047df:	89 e9                	mov    %ebp,%ecx
  8047e1:	d3 ea                	shr    %cl,%edx
  8047e3:	09 d0                	or     %edx,%eax
  8047e5:	89 e9                	mov    %ebp,%ecx
  8047e7:	d3 eb                	shr    %cl,%ebx
  8047e9:	89 da                	mov    %ebx,%edx
  8047eb:	83 c4 1c             	add    $0x1c,%esp
  8047ee:	5b                   	pop    %ebx
  8047ef:	5e                   	pop    %esi
  8047f0:	5f                   	pop    %edi
  8047f1:	5d                   	pop    %ebp
  8047f2:	c3                   	ret    
  8047f3:	90                   	nop
  8047f4:	89 fd                	mov    %edi,%ebp
  8047f6:	85 ff                	test   %edi,%edi
  8047f8:	75 0b                	jne    804805 <__umoddi3+0xe9>
  8047fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8047ff:	31 d2                	xor    %edx,%edx
  804801:	f7 f7                	div    %edi
  804803:	89 c5                	mov    %eax,%ebp
  804805:	89 f0                	mov    %esi,%eax
  804807:	31 d2                	xor    %edx,%edx
  804809:	f7 f5                	div    %ebp
  80480b:	89 c8                	mov    %ecx,%eax
  80480d:	f7 f5                	div    %ebp
  80480f:	89 d0                	mov    %edx,%eax
  804811:	e9 44 ff ff ff       	jmp    80475a <__umoddi3+0x3e>
  804816:	66 90                	xchg   %ax,%ax
  804818:	89 c8                	mov    %ecx,%eax
  80481a:	89 f2                	mov    %esi,%edx
  80481c:	83 c4 1c             	add    $0x1c,%esp
  80481f:	5b                   	pop    %ebx
  804820:	5e                   	pop    %esi
  804821:	5f                   	pop    %edi
  804822:	5d                   	pop    %ebp
  804823:	c3                   	ret    
  804824:	3b 04 24             	cmp    (%esp),%eax
  804827:	72 06                	jb     80482f <__umoddi3+0x113>
  804829:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80482d:	77 0f                	ja     80483e <__umoddi3+0x122>
  80482f:	89 f2                	mov    %esi,%edx
  804831:	29 f9                	sub    %edi,%ecx
  804833:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804837:	89 14 24             	mov    %edx,(%esp)
  80483a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80483e:	8b 44 24 04          	mov    0x4(%esp),%eax
  804842:	8b 14 24             	mov    (%esp),%edx
  804845:	83 c4 1c             	add    $0x1c,%esp
  804848:	5b                   	pop    %ebx
  804849:	5e                   	pop    %esi
  80484a:	5f                   	pop    %edi
  80484b:	5d                   	pop    %ebp
  80484c:	c3                   	ret    
  80484d:	8d 76 00             	lea    0x0(%esi),%esi
  804850:	2b 04 24             	sub    (%esp),%eax
  804853:	19 fa                	sbb    %edi,%edx
  804855:	89 d1                	mov    %edx,%ecx
  804857:	89 c6                	mov    %eax,%esi
  804859:	e9 71 ff ff ff       	jmp    8047cf <__umoddi3+0xb3>
  80485e:	66 90                	xchg   %ax,%ax
  804860:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804864:	72 ea                	jb     804850 <__umoddi3+0x134>
  804866:	89 d9                	mov    %ebx,%ecx
  804868:	e9 62 ff ff ff       	jmp    8047cf <__umoddi3+0xb3>
