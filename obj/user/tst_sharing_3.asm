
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
  800067:	e8 44 38 00 00       	call   8038b0 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 87 38 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 fe 30 00 00       	call   8031c5 <malloc>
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
  8000df:	e8 cc 37 00 00       	call   8038b0 <sys_calculate_free_frames>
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
  800125:	68 20 47 80 00       	push   $0x804720
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 cf 1f 00 00       	call   802100 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 c2 37 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 47 80 00       	push   $0x80479c
  800150:	6a 0c                	push   $0xc
  800152:	e8 a9 1f 00 00       	call   802100 <cprintf_colored>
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
  800174:	e8 37 37 00 00       	call   8038b0 <sys_calculate_free_frames>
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
  8001b9:	e8 f2 36 00 00       	call   8038b0 <sys_calculate_free_frames>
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
  8001f8:	68 14 48 80 00       	push   $0x804814
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 fc 1e 00 00       	call   802100 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 ef 36 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 48 80 00       	push   $0x8048a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 cf 1e 00 00       	call   802100 <cprintf_colored>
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
  800270:	e8 c6 39 00 00       	call   803c3b <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 49 80 00       	push   $0x804918
  80028f:	6a 0c                	push   $0xc
  800291:	e8 6a 1e 00 00       	call   802100 <cprintf_colored>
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
  8002ae:	e8 fd 35 00 00       	call   8038b0 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 40 36 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 3a 31 00 00       	call   80340b <free>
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
  8002fc:	e8 fa 35 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 49 80 00       	push   $0x804950
  800318:	6a 0c                	push   $0xc
  80031a:	e8 e1 1d 00 00       	call   802100 <cprintf_colored>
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
  8003b4:	68 9c 49 80 00       	push   $0x80499c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 40 1d 00 00       	call   802100 <cprintf_colored>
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
  8003d8:	e8 5e 38 00 00       	call   803c3b <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 49 80 00       	push   $0x8049d8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 02 1d 00 00       	call   802100 <cprintf_colored>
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
  800414:	68 10 4a 80 00       	push   $0x804a10
  800419:	6a 03                	push   $0x3
  80041b:	e8 e0 1c 00 00       	call   802100 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 98 2d 00 00       	call   8031c5 <malloc>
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
  800479:	68 5c 4a 80 00       	push   $0x804a5c
  80047e:	6a 03                	push   $0x3
  800480:	e8 7b 1c 00 00       	call   802100 <cprintf_colored>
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
  800542:	68 8c 4a 80 00       	push   $0x804a8c
  800547:	6a 0c                	push   $0xc
  800549:	e8 b2 1b 00 00       	call   802100 <cprintf_colored>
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
  80061c:	68 8c 4a 80 00       	push   $0x804a8c
  800621:	6a 0c                	push   $0xc
  800623:	e8 d8 1a 00 00       	call   802100 <cprintf_colored>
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
  8006f6:	68 8c 4a 80 00       	push   $0x804a8c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 fe 19 00 00       	call   802100 <cprintf_colored>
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
  8007d0:	68 8c 4a 80 00       	push   $0x804a8c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 24 19 00 00       	call   802100 <cprintf_colored>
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
  8008aa:	68 8c 4a 80 00       	push   $0x804a8c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 4a 18 00 00       	call   802100 <cprintf_colored>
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
  800984:	68 8c 4a 80 00       	push   $0x804a8c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 70 17 00 00       	call   802100 <cprintf_colored>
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
  800a82:	68 8c 4a 80 00       	push   $0x804a8c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 72 16 00 00       	call   802100 <cprintf_colored>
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
  800b80:	68 8c 4a 80 00       	push   $0x804a8c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 74 15 00 00       	call   802100 <cprintf_colored>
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
  800c7e:	68 8c 4a 80 00       	push   $0x804a8c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 76 14 00 00       	call   802100 <cprintf_colored>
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
  800d7c:	68 8c 4a 80 00       	push   $0x804a8c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 78 13 00 00       	call   802100 <cprintf_colored>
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
  800e69:	68 8c 4a 80 00       	push   $0x804a8c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 8b 12 00 00       	call   802100 <cprintf_colored>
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
  800f56:	68 8c 4a 80 00       	push   $0x804a8c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 9e 11 00 00       	call   802100 <cprintf_colored>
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
  801043:	68 8c 4a 80 00       	push   $0x804a8c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 b1 10 00 00       	call   802100 <cprintf_colored>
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
  801066:	68 de 4a 80 00       	push   $0x804ade
  80106b:	6a 03                	push   $0x3
  80106d:	e8 8e 10 00 00       	call   802100 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 25 28 00 00       	call   8038b0 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 65 28 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 ff 20 00 00       	call   8031c5 <malloc>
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
  8010f0:	68 fc 4a 80 00       	push   $0x804afc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 04 10 00 00       	call   802100 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 f7 27 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 4b 80 00       	push   $0x804b38
  801121:	6a 0c                	push   $0xc
  801123:	e8 d8 0f 00 00       	call   802100 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 80 27 00 00       	call   8038b0 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 4b 80 00       	push   $0x804ba8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 ac 0f 00 00       	call   802100 <cprintf_colored>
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
  80117e:	e8 42 20 00 00       	call   8031c5 <malloc>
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
  801225:	68 f0 4b 80 00       	push   $0x804bf0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 cf 0e 00 00       	call   802100 <cprintf_colored>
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
  801256:	e8 e0 29 00 00       	call   803c3b <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 4c 80 00       	push   $0x804c50
  801275:	6a 0c                	push   $0xc
  801277:	e8 84 0e 00 00       	call   802100 <cprintf_colored>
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
  801297:	e8 fe 16 00 00       	call   80299a <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 f4 25 00 00       	call   8038b0 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 37 26 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 4c 80 00       	push   $0x804c94
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 0e 0e 00 00       	call   802100 <cprintf_colored>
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
  801339:	68 cc 4c 80 00       	push   $0x804ccc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 4c 80 00       	push   $0x804ceb
  801348:	e8 b8 0a 00 00       	call   801e05 <_panic>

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
  801391:	68 08 4d 80 00       	push   $0x804d08
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 4c 80 00       	push   $0x804ceb
  8013a0:	e8 60 0a 00 00       	call   801e05 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 4d 80 00       	push   $0x804d28
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 4c 0d 00 00       	call   802100 <cprintf_colored>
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
  8013e3:	68 80 4d 80 00       	push   $0x804d80
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 11 0d 00 00       	call   802100 <cprintf_colored>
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
  801420:	68 cc 4d 80 00       	push   $0x804dcc
  801425:	6a 03                	push   $0x3
  801427:	e8 d4 0c 00 00       	call   802100 <cprintf_colored>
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
  80149f:	68 0c 4e 80 00       	push   $0x804e0c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 55 0c 00 00       	call   802100 <cprintf_colored>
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
  80155a:	68 64 4e 80 00       	push   $0x804e64
  80155f:	6a 03                	push   $0x3
  801561:	e8 9a 0b 00 00       	call   802100 <cprintf_colored>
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
  8015fe:	68 8b 4e 80 00       	push   $0x804e8b
  801603:	6a 0c                	push   $0xc
  801605:	e8 f6 0a 00 00       	call   802100 <cprintf_colored>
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
  80162b:	68 a0 4e 80 00       	push   $0x804ea0
  801630:	6a 03                	push   $0x3
  801632:	e8 c9 0a 00 00       	call   802100 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 ae 22 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 4e 80 00       	push   $0x804ecc
  801667:	6a 0c                	push   $0xc
  801669:	e8 92 0a 00 00       	call   802100 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 37 22 00 00       	call   8038b0 <sys_calculate_free_frames>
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
  8016cd:	68 38 4f 80 00       	push   $0x804f38
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 27 0a 00 00       	call   802100 <cprintf_colored>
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
  8016f7:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016fe:	00 00 00 

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80170c:	a1 38 62 94 00       	mov    0x946238,%eax
  801711:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801717:	39 c2                	cmp    %eax,%edx
  801719:	72 14                	jb     80172f <_main+0x41>
			panic("InitialWSError1: Please increase the WS size");
  80171b:	83 ec 04             	sub    $0x4,%esp
  80171e:	68 90 4f 80 00       	push   $0x804f90
  801723:	6a 11                	push   $0x11
  801725:	68 bd 4f 80 00       	push   $0x804fbd
  80172a:	e8 d6 06 00 00       	call   801e05 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  80172f:	83 ec 08             	sub    $0x8,%esp
  801732:	68 d4 4f 80 00       	push   $0x804fd4
  801737:	6a 0e                	push   $0xe
  801739:	e8 c2 09 00 00       	call   802100 <cprintf_colored>
  80173e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801741:	83 ec 08             	sub    $0x8,%esp
  801744:	68 08 50 80 00       	push   $0x805008
  801749:	6a 0e                	push   $0xe
  80174b:	e8 b0 09 00 00       	call   802100 <cprintf_colored>
  801750:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 64 50 80 00       	push   $0x805064
  80175b:	6a 0e                	push   $0xe
  80175d:	e8 9e 09 00 00       	call   802100 <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp

	int eval = 0;
  801765:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS + 32MB + 4KB
  80176c:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	int freeFrames, usedDiskPages ;

	uint32 *x, *y, *z ;
	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking creation of shared object that is already exists... [20%] \n\n");
  801773:	83 ec 08             	sub    $0x8,%esp
  801776:	68 9c 50 80 00       	push   $0x80509c
  80177b:	6a 03                	push   $0x3
  80177d:	e8 7e 09 00 00       	call   802100 <cprintf_colored>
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
  801796:	68 ed 50 80 00       	push   $0x8050ed
  80179b:	e8 85 1e 00 00       	call   803625 <smalloc>
  8017a0:	83 c4 10             	add    $0x10,%esp
  8017a3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8017a6:	e8 05 21 00 00       	call   8038b0 <sys_calculate_free_frames>
  8017ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017ae:	e8 48 21 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  8017b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017b6:	83 ec 04             	sub    $0x4,%esp
  8017b9:	6a 01                	push   $0x1
  8017bb:	68 00 10 00 00       	push   $0x1000
  8017c0:	68 ed 50 80 00       	push   $0x8050ed
  8017c5:	e8 5b 1e 00 00       	call   803625 <smalloc>
  8017ca:	83 c4 10             	add    $0x10,%esp
  8017cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (x != NULL) {is_correct = 0;
  8017d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8017d4:	74 19                	je     8017ef <_main+0x101>
  8017d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create an already exists object and corresponding error is not returned!!");}
  8017dd:	83 ec 08             	sub    $0x8,%esp
  8017e0:	68 f0 50 80 00       	push   $0x8050f0
  8017e5:	6a 0c                	push   $0xc
  8017e7:	e8 14 09 00 00       	call   802100 <cprintf_colored>
  8017ec:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8017ef:	e8 bc 20 00 00       	call   8038b0 <sys_calculate_free_frames>
  8017f4:	89 c2                	mov    %eax,%edx
  8017f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017f9:	39 c2                	cmp    %eax,%edx
  8017fb:	74 19                	je     801816 <_main+0x128>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exists");}
  8017fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801804:	83 ec 08             	sub    $0x8,%esp
  801807:	68 48 51 80 00       	push   $0x805148
  80180c:	6a 0c                	push   $0xc
  80180e:	e8 ed 08 00 00       	call   802100 <cprintf_colored>
  801813:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801816:	e8 e0 20 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  80181b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80181e:	74 19                	je     801839 <_main+0x14b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801820:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801827:	83 ec 08             	sub    $0x8,%esp
  80182a:	68 a8 51 80 00       	push   $0x8051a8
  80182f:	6a 0c                	push   $0xc
  801831:	e8 ca 08 00 00       	call   802100 <cprintf_colored>
  801836:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801839:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80183d:	74 04                	je     801843 <_main+0x155>
  80183f:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking getting shared object that is NOT exists... [40%]\n\n");
  801843:	83 ec 08             	sub    $0x8,%esp
  801846:	68 c8 51 80 00       	push   $0x8051c8
  80184b:	6a 03                	push   $0x3
  80184d:	e8 ae 08 00 00       	call   802100 <cprintf_colored>
  801852:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801855:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		x = sget(myEnv->env_id, "xx");
  80185c:	a1 38 62 94 00       	mov    0x946238,%eax
  801861:	8b 40 08             	mov    0x8(%eax),%eax
  801864:	83 ec 08             	sub    $0x8,%esp
  801867:	68 10 52 80 00       	push   $0x805210
  80186c:	50                   	push   %eax
  80186d:	e8 5d 1e 00 00       	call   8036cf <sget>
  801872:	83 c4 10             	add    $0x10,%esp
  801875:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801878:	e8 33 20 00 00       	call   8038b0 <sys_calculate_free_frames>
  80187d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801880:	e8 76 20 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  801885:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != NULL)
  801888:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80188c:	74 19                	je     8018a7 <_main+0x1b9>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  80188e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801895:	83 ec 08             	sub    $0x8,%esp
  801898:	68 14 52 80 00       	push   $0x805214
  80189d:	6a 0c                	push   $0xc
  80189f:	e8 5c 08 00 00       	call   802100 <cprintf_colored>
  8018a4:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8018a7:	e8 04 20 00 00       	call   8038b0 <sys_calculate_free_frames>
  8018ac:	89 c2                	mov    %eax,%edx
  8018ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b1:	39 c2                	cmp    %eax,%edx
  8018b3:	74 19                	je     8018ce <_main+0x1e0>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  8018b5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bc:	83 ec 08             	sub    $0x8,%esp
  8018bf:	68 68 52 80 00       	push   $0x805268
  8018c4:	6a 0c                	push   $0xc
  8018c6:	e8 35 08 00 00       	call   802100 <cprintf_colored>
  8018cb:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  8018ce:	e8 28 20 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  8018d3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018d6:	74 19                	je     8018f1 <_main+0x203>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8018d8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018df:	83 ec 08             	sub    $0x8,%esp
  8018e2:	68 a8 51 80 00       	push   $0x8051a8
  8018e7:	6a 0c                	push   $0xc
  8018e9:	e8 12 08 00 00       	call   802100 <cprintf_colored>
  8018ee:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8018f1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018f5:	74 04                	je     8018fb <_main+0x20d>
  8018f7:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		is_correct = 1;
  8018fb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		int size;
		int xID = sys_get_share_info(myEnv->env_id, "x", &size);
  801902:	a1 38 62 94 00       	mov    0x946238,%eax
  801907:	8b 40 08             	mov    0x8(%eax),%eax
  80190a:	89 c2                	mov    %eax,%edx
  80190c:	83 ec 04             	sub    $0x4,%esp
  80190f:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  801912:	50                   	push   %eax
  801913:	68 ed 50 80 00       	push   $0x8050ed
  801918:	52                   	push   %edx
  801919:	e8 94 20 00 00       	call   8039b2 <sys_get_share_info>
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
  801936:	e8 95 20 00 00       	call   8039d0 <sys_get_shared_object>
  80193b:	83 c4 10             	add    $0x10,%esp
  80193e:	89 45 d0             	mov    %eax,-0x30(%ebp)

		freeFrames = sys_calculate_free_frames() ;
  801941:	e8 6a 1f 00 00       	call   8038b0 <sys_calculate_free_frames>
  801946:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801949:	e8 ad 1f 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  80194e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_SHARED_MEM_NOT_EXISTS)
  801951:	83 7d d0 ef          	cmpl   $0xffffffef,-0x30(%ebp)
  801955:	74 19                	je     801970 <_main+0x282>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  801957:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80195e:	83 ec 08             	sub    $0x8,%esp
  801961:	68 14 52 80 00       	push   $0x805214
  801966:	6a 0c                	push   $0xc
  801968:	e8 93 07 00 00       	call   802100 <cprintf_colored>
  80196d:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801970:	e8 3b 1f 00 00       	call   8038b0 <sys_calculate_free_frames>
  801975:	89 c2                	mov    %eax,%edx
  801977:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80197a:	39 c2                	cmp    %eax,%edx
  80197c:	74 19                	je     801997 <_main+0x2a9>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  80197e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801985:	83 ec 08             	sub    $0x8,%esp
  801988:	68 68 52 80 00       	push   $0x805268
  80198d:	6a 0c                	push   $0xc
  80198f:	e8 6c 07 00 00       	call   802100 <cprintf_colored>
  801994:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801997:	e8 5f 1f 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  80199c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80199f:	74 19                	je     8019ba <_main+0x2cc>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8019a1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019a8:	83 ec 08             	sub    $0x8,%esp
  8019ab:	68 a8 51 80 00       	push   $0x8051a8
  8019b0:	6a 0c                	push   $0xc
  8019b2:	e8 49 07 00 00       	call   802100 <cprintf_colored>
  8019b7:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8019ba:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019be:	74 04                	je     8019c4 <_main+0x2d6>
  8019c0:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking the creation of shared object that exceeds the SHARED area limit... [20%]\n\n");
  8019c4:	83 ec 08             	sub    $0x8,%esp
  8019c7:	68 c4 52 80 00       	push   $0x8052c4
  8019cc:	6a 03                	push   $0x3
  8019ce:	e8 2d 07 00 00       	call   802100 <cprintf_colored>
  8019d3:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  8019d6:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		freeFrames = sys_calculate_free_frames() ;
  8019dd:	e8 ce 1e 00 00       	call   8038b0 <sys_calculate_free_frames>
  8019e2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019e5:	e8 11 1f 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  8019ea:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 size = USER_HEAP_MAX - pagealloc_start - PAGE_SIZE + 1;
  8019ed:	b8 01 f0 ff 9f       	mov    $0x9ffff001,%eax
  8019f2:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8019f5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		y = smalloc("y", size, 1);
  8019f8:	83 ec 04             	sub    $0x4,%esp
  8019fb:	6a 01                	push   $0x1
  8019fd:	ff 75 cc             	pushl  -0x34(%ebp)
  801a00:	68 24 53 80 00       	push   $0x805324
  801a05:	e8 1b 1c 00 00       	call   803625 <smalloc>
  801a0a:	83 c4 10             	add    $0x10,%esp
  801a0d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801a10:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801a14:	74 19                	je     801a2f <_main+0x341>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the SHARED area limit and the corresponding error is not returned!!");}
  801a16:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1d:	83 ec 08             	sub    $0x8,%esp
  801a20:	68 28 53 80 00       	push   $0x805328
  801a25:	6a 0c                	push   $0xc
  801a27:	e8 d4 06 00 00       	call   802100 <cprintf_colored>
  801a2c:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801a2f:	e8 7c 1e 00 00       	call   8038b0 <sys_calculate_free_frames>
  801a34:	89 c2                	mov    %eax,%edx
  801a36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a39:	39 c2                	cmp    %eax,%edx
  801a3b:	74 19                	je     801a56 <_main+0x368>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the SHARED area limit");}
  801a3d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a44:	83 ec 08             	sub    $0x8,%esp
  801a47:	68 9c 53 80 00       	push   $0x80539c
  801a4c:	6a 0c                	push   $0xc
  801a4e:	e8 ad 06 00 00       	call   802100 <cprintf_colored>
  801a53:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a56:	e8 a0 1e 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  801a5b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a5e:	74 19                	je     801a79 <_main+0x38b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801a60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a67:	83 ec 08             	sub    $0x8,%esp
  801a6a:	68 a8 51 80 00       	push   $0x8051a8
  801a6f:	6a 0c                	push   $0xc
  801a71:	e8 8a 06 00 00       	call   802100 <cprintf_colored>
  801a76:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801a79:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a7d:	74 04                	je     801a83 <_main+0x395>
  801a7f:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
  801a83:	83 ec 08             	sub    $0x8,%esp
  801a86:	68 10 54 80 00       	push   $0x805410
  801a8b:	6a 03                	push   $0x3
  801a8d:	e8 6e 06 00 00       	call   802100 <cprintf_colored>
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
  801aaf:	e8 4d 12 00 00       	call   802d01 <ltostr>
  801ab4:	83 c4 10             	add    $0x10,%esp
			y = smalloc(name, 4, 1);
  801ab7:	83 ec 04             	sub    $0x4,%esp
  801aba:	6a 01                	push   $0x1
  801abc:	6a 04                	push   $0x4
  801abe:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801ac1:	50                   	push   %eax
  801ac2:	e8 5e 1b 00 00       	call   803625 <smalloc>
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
  801ad6:	a1 38 62 94 00       	mov    0x946238,%eax
  801adb:	8b 80 2c 0f 00 00    	mov    0xf2c(%eax),%eax
  801ae1:	83 ec 08             	sub    $0x8,%esp
  801ae4:	50                   	push   %eax
  801ae5:	68 5a 54 80 00       	push   $0x80545a
  801aea:	e8 e4 05 00 00       	call   8020d3 <cprintf>
  801aef:	83 c4 10             	add    $0x10,%esp
		freeFrames = sys_calculate_free_frames() ;
  801af2:	e8 b9 1d 00 00       	call   8038b0 <sys_calculate_free_frames>
  801af7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801afa:	e8 fc 1d 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  801aff:	89 45 dc             	mov    %eax,-0x24(%ebp)
		y = smalloc("ExtraVar", 5, 1);
  801b02:	83 ec 04             	sub    $0x4,%esp
  801b05:	6a 01                	push   $0x1
  801b07:	6a 05                	push   $0x5
  801b09:	68 73 54 80 00       	push   $0x805473
  801b0e:	e8 12 1b 00 00       	call   803625 <smalloc>
  801b13:	83 c4 10             	add    $0x10,%esp
  801b16:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801b19:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801b1d:	74 19                	je     801b38 <_main+0x44a>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the number of allowed share handles!!");}
  801b1f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b26:	83 ec 08             	sub    $0x8,%esp
  801b29:	68 7c 54 80 00       	push   $0x80547c
  801b2e:	6a 0c                	push   $0xc
  801b30:	e8 cb 05 00 00       	call   802100 <cprintf_colored>
  801b35:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801b38:	e8 73 1d 00 00       	call   8038b0 <sys_calculate_free_frames>
  801b3d:	89 c2                	mov    %eax,%edx
  801b3f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b42:	39 c2                	cmp    %eax,%edx
  801b44:	74 19                	je     801b5f <_main+0x471>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the # share handles");}
  801b46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b4d:	83 ec 08             	sub    $0x8,%esp
  801b50:	68 d4 54 80 00       	push   $0x8054d4
  801b55:	6a 0c                	push   $0xc
  801b57:	e8 a4 05 00 00       	call   802100 <cprintf_colored>
  801b5c:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801b5f:	e8 97 1d 00 00       	call   8038fb <sys_pf_calculate_allocated_pages>
  801b64:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b67:	74 19                	je     801b82 <_main+0x494>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801b69:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b70:	83 ec 08             	sub    $0x8,%esp
  801b73:	68 a8 51 80 00       	push   $0x8051a8
  801b78:	6a 0c                	push   $0xc
  801b7a:	e8 81 05 00 00       	call   802100 <cprintf_colored>
  801b7f:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801b82:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b86:	74 04                	je     801b8c <_main+0x49e>
  801b88:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest of Shared Variables [Create & Get: Special Cases] completed. Eval = %d%%\n\n", eval);
  801b8c:	83 ec 04             	sub    $0x4,%esp
  801b8f:	ff 75 f4             	pushl  -0xc(%ebp)
  801b92:	68 48 55 80 00       	push   $0x805548
  801b97:	6a 0a                	push   $0xa
  801b99:	e8 62 05 00 00       	call   802100 <cprintf_colored>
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
  801bb0:	e8 c3 1e 00 00       	call   803a78 <sys_getenvindex>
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
  801bcf:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801bd4:	a1 38 62 94 00       	mov    0x946238,%eax
  801bd9:	8a 40 18             	mov    0x18(%eax),%al
  801bdc:	84 c0                	test   %al,%al
  801bde:	74 0d                	je     801bed <libmain+0x49>
		binaryname = myEnv->prog_name;
  801be0:	a1 38 62 94 00       	mov    0x946238,%eax
  801be5:	83 c0 18             	add    $0x18,%eax
  801be8:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801bed:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bf1:	7e 0a                	jle    801bfd <libmain+0x59>
		binaryname = argv[0];
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	8b 00                	mov    (%eax),%eax
  801bf8:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801bfd:	83 ec 08             	sub    $0x8,%esp
  801c00:	ff 75 0c             	pushl  0xc(%ebp)
  801c03:	ff 75 08             	pushl  0x8(%ebp)
  801c06:	e8 e3 fa ff ff       	call   8016ee <_main>
  801c0b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801c0e:	a1 00 60 80 00       	mov    0x806000,%eax
  801c13:	85 c0                	test   %eax,%eax
  801c15:	0f 84 b8 01 00 00    	je     801dd3 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801c1b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c21:	bb d8 56 80 00       	mov    $0x8056d8,%ebx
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
  801c59:	e8 1a 20 00 00       	call   803c78 <sys_utilities>
  801c5e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801c61:	e8 9a 1b 00 00       	call   803800 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801c66:	83 ec 0c             	sub    $0xc,%esp
  801c69:	68 b4 55 80 00       	push   $0x8055b4
  801c6e:	e8 60 04 00 00       	call   8020d3 <cprintf>
  801c73:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801c76:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c79:	85 c0                	test   %eax,%eax
  801c7b:	74 58                	je     801cd5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801c7d:	e8 14 20 00 00       	call   803c96 <sys_get_optimal_num_faults>
  801c82:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801c85:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801c8b:	bb 3c 57 80 00       	mov    $0x80573c,%ebx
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
  801cb8:	e8 bb 1f 00 00       	call   803c78 <sys_utilities>
  801cbd:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801cc0:	83 ec 08             	sub    $0x8,%esp
  801cc3:	ff 75 dc             	pushl  -0x24(%ebp)
  801cc6:	68 dc 55 80 00       	push   $0x8055dc
  801ccb:	e8 03 04 00 00       	call   8020d3 <cprintf>
  801cd0:	83 c4 10             	add    $0x10,%esp
  801cd3:	eb 59                	jmp    801d2e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801cd5:	a1 38 62 94 00       	mov    0x946238,%eax
  801cda:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801ce0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801ceb:	83 ec 04             	sub    $0x4,%esp
  801cee:	52                   	push   %edx
  801cef:	50                   	push   %eax
  801cf0:	68 00 56 80 00       	push   $0x805600
  801cf5:	e8 d9 03 00 00       	call   8020d3 <cprintf>
  801cfa:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801cfd:	a1 38 62 94 00       	mov    0x946238,%eax
  801d02:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801d08:	a1 38 62 94 00       	mov    0x946238,%eax
  801d0d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801d13:	a1 38 62 94 00       	mov    0x946238,%eax
  801d18:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801d1e:	51                   	push   %ecx
  801d1f:	52                   	push   %edx
  801d20:	50                   	push   %eax
  801d21:	68 28 56 80 00       	push   $0x805628
  801d26:	e8 a8 03 00 00       	call   8020d3 <cprintf>
  801d2b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801d2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801d33:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801d39:	83 ec 08             	sub    $0x8,%esp
  801d3c:	50                   	push   %eax
  801d3d:	68 80 56 80 00       	push   $0x805680
  801d42:	e8 8c 03 00 00       	call   8020d3 <cprintf>
  801d47:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801d4a:	83 ec 0c             	sub    $0xc,%esp
  801d4d:	68 94 56 80 00       	push   $0x805694
  801d52:	e8 7c 03 00 00       	call   8020d3 <cprintf>
  801d57:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d5a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801d61:	eb 29                	jmp    801d8c <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801d63:	a1 38 62 94 00       	mov    0x946238,%eax
  801d68:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d6b:	81 c2 74 04 00 00    	add    $0x474,%edx
  801d71:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801d75:	83 ec 04             	sub    $0x4,%esp
  801d78:	50                   	push   %eax
  801d79:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d7c:	68 ab 56 80 00       	push   $0x8056ab
  801d81:	e8 4d 03 00 00       	call   8020d3 <cprintf>
  801d86:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d89:	ff 45 e4             	incl   -0x1c(%ebp)
  801d8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d90:	7e d1                	jle    801d63 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801d92:	83 ec 0c             	sub    $0xc,%esp
  801d95:	68 ba 56 80 00       	push   $0x8056ba
  801d9a:	e8 34 03 00 00       	call   8020d3 <cprintf>
  801d9f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801da2:	a1 38 62 94 00       	mov    0x946238,%eax
  801da7:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801dad:	83 ec 08             	sub    $0x8,%esp
  801db0:	50                   	push   %eax
  801db1:	68 be 56 80 00       	push   $0x8056be
  801db6:	e8 18 03 00 00       	call   8020d3 <cprintf>
  801dbb:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801dbe:	83 ec 0c             	sub    $0xc,%esp
  801dc1:	68 b4 55 80 00       	push   $0x8055b4
  801dc6:	e8 08 03 00 00       	call   8020d3 <cprintf>
  801dcb:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801dce:	e8 47 1a 00 00       	call   80381a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801dd3:	e8 1f 00 00 00       	call   801df7 <exit>
}
  801dd8:	90                   	nop
  801dd9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ddc:	5b                   	pop    %ebx
  801ddd:	5e                   	pop    %esi
  801dde:	5f                   	pop    %edi
  801ddf:	5d                   	pop    %ebp
  801de0:	c3                   	ret    

00801de1 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801de1:	55                   	push   %ebp
  801de2:	89 e5                	mov    %esp,%ebp
  801de4:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801de7:	83 ec 0c             	sub    $0xc,%esp
  801dea:	6a 00                	push   $0x0
  801dec:	e8 53 1c 00 00       	call   803a44 <sys_destroy_env>
  801df1:	83 c4 10             	add    $0x10,%esp
}
  801df4:	90                   	nop
  801df5:	c9                   	leave  
  801df6:	c3                   	ret    

00801df7 <exit>:

void
exit(void)
{
  801df7:	55                   	push   %ebp
  801df8:	89 e5                	mov    %esp,%ebp
  801dfa:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801dfd:	e8 a8 1c 00 00       	call   803aaa <sys_exit_env>
}
  801e02:	90                   	nop
  801e03:	c9                   	leave  
  801e04:	c3                   	ret    

00801e05 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801e05:	55                   	push   %ebp
  801e06:	89 e5                	mov    %esp,%ebp
  801e08:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801e0b:	8d 45 10             	lea    0x10(%ebp),%eax
  801e0e:	83 c0 04             	add    $0x4,%eax
  801e11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801e14:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801e19:	85 c0                	test   %eax,%eax
  801e1b:	74 16                	je     801e33 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801e1d:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801e22:	83 ec 08             	sub    $0x8,%esp
  801e25:	50                   	push   %eax
  801e26:	68 a0 57 80 00       	push   $0x8057a0
  801e2b:	e8 a3 02 00 00       	call   8020d3 <cprintf>
  801e30:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801e33:	a1 04 60 80 00       	mov    0x806004,%eax
  801e38:	83 ec 0c             	sub    $0xc,%esp
  801e3b:	ff 75 0c             	pushl  0xc(%ebp)
  801e3e:	ff 75 08             	pushl  0x8(%ebp)
  801e41:	50                   	push   %eax
  801e42:	68 a8 57 80 00       	push   $0x8057a8
  801e47:	6a 74                	push   $0x74
  801e49:	e8 b2 02 00 00       	call   802100 <cprintf_colored>
  801e4e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801e51:	8b 45 10             	mov    0x10(%ebp),%eax
  801e54:	83 ec 08             	sub    $0x8,%esp
  801e57:	ff 75 f4             	pushl  -0xc(%ebp)
  801e5a:	50                   	push   %eax
  801e5b:	e8 04 02 00 00       	call   802064 <vcprintf>
  801e60:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801e63:	83 ec 08             	sub    $0x8,%esp
  801e66:	6a 00                	push   $0x0
  801e68:	68 d0 57 80 00       	push   $0x8057d0
  801e6d:	e8 f2 01 00 00       	call   802064 <vcprintf>
  801e72:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801e75:	e8 7d ff ff ff       	call   801df7 <exit>

	// should not return here
	while (1) ;
  801e7a:	eb fe                	jmp    801e7a <_panic+0x75>

00801e7c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801e7c:	55                   	push   %ebp
  801e7d:	89 e5                	mov    %esp,%ebp
  801e7f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801e82:	a1 38 62 94 00       	mov    0x946238,%eax
  801e87:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e90:	39 c2                	cmp    %eax,%edx
  801e92:	74 14                	je     801ea8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801e94:	83 ec 04             	sub    $0x4,%esp
  801e97:	68 d4 57 80 00       	push   $0x8057d4
  801e9c:	6a 26                	push   $0x26
  801e9e:	68 20 58 80 00       	push   $0x805820
  801ea3:	e8 5d ff ff ff       	call   801e05 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ea8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801eaf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801eb6:	e9 c5 00 00 00       	jmp    801f80 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ebb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ebe:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec8:	01 d0                	add    %edx,%eax
  801eca:	8b 00                	mov    (%eax),%eax
  801ecc:	85 c0                	test   %eax,%eax
  801ece:	75 08                	jne    801ed8 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801ed0:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801ed3:	e9 a5 00 00 00       	jmp    801f7d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ed8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801edf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801ee6:	eb 69                	jmp    801f51 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801ee8:	a1 38 62 94 00       	mov    0x946238,%eax
  801eed:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ef3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ef6:	89 d0                	mov    %edx,%eax
  801ef8:	01 c0                	add    %eax,%eax
  801efa:	01 d0                	add    %edx,%eax
  801efc:	c1 e0 03             	shl    $0x3,%eax
  801eff:	01 c8                	add    %ecx,%eax
  801f01:	8a 40 04             	mov    0x4(%eax),%al
  801f04:	84 c0                	test   %al,%al
  801f06:	75 46                	jne    801f4e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f08:	a1 38 62 94 00       	mov    0x946238,%eax
  801f0d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801f13:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f16:	89 d0                	mov    %edx,%eax
  801f18:	01 c0                	add    %eax,%eax
  801f1a:	01 d0                	add    %edx,%eax
  801f1c:	c1 e0 03             	shl    $0x3,%eax
  801f1f:	01 c8                	add    %ecx,%eax
  801f21:	8b 00                	mov    (%eax),%eax
  801f23:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801f26:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f29:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f2e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801f30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f33:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3d:	01 c8                	add    %ecx,%eax
  801f3f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f41:	39 c2                	cmp    %eax,%edx
  801f43:	75 09                	jne    801f4e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801f45:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801f4c:	eb 15                	jmp    801f63 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f4e:	ff 45 e8             	incl   -0x18(%ebp)
  801f51:	a1 38 62 94 00       	mov    0x946238,%eax
  801f56:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801f5c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5f:	39 c2                	cmp    %eax,%edx
  801f61:	77 85                	ja     801ee8 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801f63:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f67:	75 14                	jne    801f7d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801f69:	83 ec 04             	sub    $0x4,%esp
  801f6c:	68 2c 58 80 00       	push   $0x80582c
  801f71:	6a 3a                	push   $0x3a
  801f73:	68 20 58 80 00       	push   $0x805820
  801f78:	e8 88 fe ff ff       	call   801e05 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801f7d:	ff 45 f0             	incl   -0x10(%ebp)
  801f80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f83:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801f86:	0f 8c 2f ff ff ff    	jl     801ebb <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801f8c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f93:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801f9a:	eb 26                	jmp    801fc2 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801f9c:	a1 38 62 94 00       	mov    0x946238,%eax
  801fa1:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801fa7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801faa:	89 d0                	mov    %edx,%eax
  801fac:	01 c0                	add    %eax,%eax
  801fae:	01 d0                	add    %edx,%eax
  801fb0:	c1 e0 03             	shl    $0x3,%eax
  801fb3:	01 c8                	add    %ecx,%eax
  801fb5:	8a 40 04             	mov    0x4(%eax),%al
  801fb8:	3c 01                	cmp    $0x1,%al
  801fba:	75 03                	jne    801fbf <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801fbc:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fbf:	ff 45 e0             	incl   -0x20(%ebp)
  801fc2:	a1 38 62 94 00       	mov    0x946238,%eax
  801fc7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801fcd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd0:	39 c2                	cmp    %eax,%edx
  801fd2:	77 c8                	ja     801f9c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801fd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd7:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801fda:	74 14                	je     801ff0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801fdc:	83 ec 04             	sub    $0x4,%esp
  801fdf:	68 80 58 80 00       	push   $0x805880
  801fe4:	6a 44                	push   $0x44
  801fe6:	68 20 58 80 00       	push   $0x805820
  801feb:	e8 15 fe ff ff       	call   801e05 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801ff0:	90                   	nop
  801ff1:	c9                   	leave  
  801ff2:	c3                   	ret    

00801ff3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801ff3:	55                   	push   %ebp
  801ff4:	89 e5                	mov    %esp,%ebp
  801ff6:	53                   	push   %ebx
  801ff7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801ffa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ffd:	8b 00                	mov    (%eax),%eax
  801fff:	8d 48 01             	lea    0x1(%eax),%ecx
  802002:	8b 55 0c             	mov    0xc(%ebp),%edx
  802005:	89 0a                	mov    %ecx,(%edx)
  802007:	8b 55 08             	mov    0x8(%ebp),%edx
  80200a:	88 d1                	mov    %dl,%cl
  80200c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80200f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  802013:	8b 45 0c             	mov    0xc(%ebp),%eax
  802016:	8b 00                	mov    (%eax),%eax
  802018:	3d ff 00 00 00       	cmp    $0xff,%eax
  80201d:	75 30                	jne    80204f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80201f:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  802025:	a0 40 62 94 00       	mov    0x946240,%al
  80202a:	0f b6 c0             	movzbl %al,%eax
  80202d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802030:	8b 09                	mov    (%ecx),%ecx
  802032:	89 cb                	mov    %ecx,%ebx
  802034:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802037:	83 c1 08             	add    $0x8,%ecx
  80203a:	52                   	push   %edx
  80203b:	50                   	push   %eax
  80203c:	53                   	push   %ebx
  80203d:	51                   	push   %ecx
  80203e:	e8 79 17 00 00       	call   8037bc <sys_cputs>
  802043:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802046:	8b 45 0c             	mov    0xc(%ebp),%eax
  802049:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80204f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802052:	8b 40 04             	mov    0x4(%eax),%eax
  802055:	8d 50 01             	lea    0x1(%eax),%edx
  802058:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80205e:	90                   	nop
  80205f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802062:	c9                   	leave  
  802063:	c3                   	ret    

00802064 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802064:	55                   	push   %ebp
  802065:	89 e5                	mov    %esp,%ebp
  802067:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80206d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802074:	00 00 00 
	b.cnt = 0;
  802077:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80207e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802081:	ff 75 0c             	pushl  0xc(%ebp)
  802084:	ff 75 08             	pushl  0x8(%ebp)
  802087:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80208d:	50                   	push   %eax
  80208e:	68 f3 1f 80 00       	push   $0x801ff3
  802093:	e8 5a 02 00 00       	call   8022f2 <vprintfmt>
  802098:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80209b:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  8020a1:	a0 40 62 94 00       	mov    0x946240,%al
  8020a6:	0f b6 c0             	movzbl %al,%eax
  8020a9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8020af:	52                   	push   %edx
  8020b0:	50                   	push   %eax
  8020b1:	51                   	push   %ecx
  8020b2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020b8:	83 c0 08             	add    $0x8,%eax
  8020bb:	50                   	push   %eax
  8020bc:	e8 fb 16 00 00       	call   8037bc <sys_cputs>
  8020c1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8020c4:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  8020cb:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8020d1:	c9                   	leave  
  8020d2:	c3                   	ret    

008020d3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8020d3:	55                   	push   %ebp
  8020d4:	89 e5                	mov    %esp,%ebp
  8020d6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8020d9:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8020e0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8020e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8020e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e9:	83 ec 08             	sub    $0x8,%esp
  8020ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8020ef:	50                   	push   %eax
  8020f0:	e8 6f ff ff ff       	call   802064 <vcprintf>
  8020f5:	83 c4 10             	add    $0x10,%esp
  8020f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8020fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8020fe:	c9                   	leave  
  8020ff:	c3                   	ret    

00802100 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802100:	55                   	push   %ebp
  802101:	89 e5                	mov    %esp,%ebp
  802103:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802106:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  80210d:	8b 45 08             	mov    0x8(%ebp),%eax
  802110:	c1 e0 08             	shl    $0x8,%eax
  802113:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  802118:	8d 45 0c             	lea    0xc(%ebp),%eax
  80211b:	83 c0 04             	add    $0x4,%eax
  80211e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802121:	8b 45 0c             	mov    0xc(%ebp),%eax
  802124:	83 ec 08             	sub    $0x8,%esp
  802127:	ff 75 f4             	pushl  -0xc(%ebp)
  80212a:	50                   	push   %eax
  80212b:	e8 34 ff ff ff       	call   802064 <vcprintf>
  802130:	83 c4 10             	add    $0x10,%esp
  802133:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802136:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  80213d:	07 00 00 

	return cnt;
  802140:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802143:	c9                   	leave  
  802144:	c3                   	ret    

00802145 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802145:	55                   	push   %ebp
  802146:	89 e5                	mov    %esp,%ebp
  802148:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80214b:	e8 b0 16 00 00       	call   803800 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802150:	8d 45 0c             	lea    0xc(%ebp),%eax
  802153:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802156:	8b 45 08             	mov    0x8(%ebp),%eax
  802159:	83 ec 08             	sub    $0x8,%esp
  80215c:	ff 75 f4             	pushl  -0xc(%ebp)
  80215f:	50                   	push   %eax
  802160:	e8 ff fe ff ff       	call   802064 <vcprintf>
  802165:	83 c4 10             	add    $0x10,%esp
  802168:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80216b:	e8 aa 16 00 00       	call   80381a <sys_unlock_cons>
	return cnt;
  802170:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802173:	c9                   	leave  
  802174:	c3                   	ret    

00802175 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802175:	55                   	push   %ebp
  802176:	89 e5                	mov    %esp,%ebp
  802178:	53                   	push   %ebx
  802179:	83 ec 14             	sub    $0x14,%esp
  80217c:	8b 45 10             	mov    0x10(%ebp),%eax
  80217f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802182:	8b 45 14             	mov    0x14(%ebp),%eax
  802185:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802188:	8b 45 18             	mov    0x18(%ebp),%eax
  80218b:	ba 00 00 00 00       	mov    $0x0,%edx
  802190:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802193:	77 55                	ja     8021ea <printnum+0x75>
  802195:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802198:	72 05                	jb     80219f <printnum+0x2a>
  80219a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80219d:	77 4b                	ja     8021ea <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80219f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8021a2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8021a5:	8b 45 18             	mov    0x18(%ebp),%eax
  8021a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8021ad:	52                   	push   %edx
  8021ae:	50                   	push   %eax
  8021af:	ff 75 f4             	pushl  -0xc(%ebp)
  8021b2:	ff 75 f0             	pushl  -0x10(%ebp)
  8021b5:	e8 f6 22 00 00       	call   8044b0 <__udivdi3>
  8021ba:	83 c4 10             	add    $0x10,%esp
  8021bd:	83 ec 04             	sub    $0x4,%esp
  8021c0:	ff 75 20             	pushl  0x20(%ebp)
  8021c3:	53                   	push   %ebx
  8021c4:	ff 75 18             	pushl  0x18(%ebp)
  8021c7:	52                   	push   %edx
  8021c8:	50                   	push   %eax
  8021c9:	ff 75 0c             	pushl  0xc(%ebp)
  8021cc:	ff 75 08             	pushl  0x8(%ebp)
  8021cf:	e8 a1 ff ff ff       	call   802175 <printnum>
  8021d4:	83 c4 20             	add    $0x20,%esp
  8021d7:	eb 1a                	jmp    8021f3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8021d9:	83 ec 08             	sub    $0x8,%esp
  8021dc:	ff 75 0c             	pushl  0xc(%ebp)
  8021df:	ff 75 20             	pushl  0x20(%ebp)
  8021e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e5:	ff d0                	call   *%eax
  8021e7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8021ea:	ff 4d 1c             	decl   0x1c(%ebp)
  8021ed:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8021f1:	7f e6                	jg     8021d9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8021f3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8021f6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8021fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802201:	53                   	push   %ebx
  802202:	51                   	push   %ecx
  802203:	52                   	push   %edx
  802204:	50                   	push   %eax
  802205:	e8 b6 23 00 00       	call   8045c0 <__umoddi3>
  80220a:	83 c4 10             	add    $0x10,%esp
  80220d:	05 f4 5a 80 00       	add    $0x805af4,%eax
  802212:	8a 00                	mov    (%eax),%al
  802214:	0f be c0             	movsbl %al,%eax
  802217:	83 ec 08             	sub    $0x8,%esp
  80221a:	ff 75 0c             	pushl  0xc(%ebp)
  80221d:	50                   	push   %eax
  80221e:	8b 45 08             	mov    0x8(%ebp),%eax
  802221:	ff d0                	call   *%eax
  802223:	83 c4 10             	add    $0x10,%esp
}
  802226:	90                   	nop
  802227:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80222a:	c9                   	leave  
  80222b:	c3                   	ret    

0080222c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80222c:	55                   	push   %ebp
  80222d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80222f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802233:	7e 1c                	jle    802251 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802235:	8b 45 08             	mov    0x8(%ebp),%eax
  802238:	8b 00                	mov    (%eax),%eax
  80223a:	8d 50 08             	lea    0x8(%eax),%edx
  80223d:	8b 45 08             	mov    0x8(%ebp),%eax
  802240:	89 10                	mov    %edx,(%eax)
  802242:	8b 45 08             	mov    0x8(%ebp),%eax
  802245:	8b 00                	mov    (%eax),%eax
  802247:	83 e8 08             	sub    $0x8,%eax
  80224a:	8b 50 04             	mov    0x4(%eax),%edx
  80224d:	8b 00                	mov    (%eax),%eax
  80224f:	eb 40                	jmp    802291 <getuint+0x65>
	else if (lflag)
  802251:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802255:	74 1e                	je     802275 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802257:	8b 45 08             	mov    0x8(%ebp),%eax
  80225a:	8b 00                	mov    (%eax),%eax
  80225c:	8d 50 04             	lea    0x4(%eax),%edx
  80225f:	8b 45 08             	mov    0x8(%ebp),%eax
  802262:	89 10                	mov    %edx,(%eax)
  802264:	8b 45 08             	mov    0x8(%ebp),%eax
  802267:	8b 00                	mov    (%eax),%eax
  802269:	83 e8 04             	sub    $0x4,%eax
  80226c:	8b 00                	mov    (%eax),%eax
  80226e:	ba 00 00 00 00       	mov    $0x0,%edx
  802273:	eb 1c                	jmp    802291 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802275:	8b 45 08             	mov    0x8(%ebp),%eax
  802278:	8b 00                	mov    (%eax),%eax
  80227a:	8d 50 04             	lea    0x4(%eax),%edx
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	89 10                	mov    %edx,(%eax)
  802282:	8b 45 08             	mov    0x8(%ebp),%eax
  802285:	8b 00                	mov    (%eax),%eax
  802287:	83 e8 04             	sub    $0x4,%eax
  80228a:	8b 00                	mov    (%eax),%eax
  80228c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802291:	5d                   	pop    %ebp
  802292:	c3                   	ret    

00802293 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802293:	55                   	push   %ebp
  802294:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802296:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80229a:	7e 1c                	jle    8022b8 <getint+0x25>
		return va_arg(*ap, long long);
  80229c:	8b 45 08             	mov    0x8(%ebp),%eax
  80229f:	8b 00                	mov    (%eax),%eax
  8022a1:	8d 50 08             	lea    0x8(%eax),%edx
  8022a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a7:	89 10                	mov    %edx,(%eax)
  8022a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ac:	8b 00                	mov    (%eax),%eax
  8022ae:	83 e8 08             	sub    $0x8,%eax
  8022b1:	8b 50 04             	mov    0x4(%eax),%edx
  8022b4:	8b 00                	mov    (%eax),%eax
  8022b6:	eb 38                	jmp    8022f0 <getint+0x5d>
	else if (lflag)
  8022b8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022bc:	74 1a                	je     8022d8 <getint+0x45>
		return va_arg(*ap, long);
  8022be:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c1:	8b 00                	mov    (%eax),%eax
  8022c3:	8d 50 04             	lea    0x4(%eax),%edx
  8022c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c9:	89 10                	mov    %edx,(%eax)
  8022cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ce:	8b 00                	mov    (%eax),%eax
  8022d0:	83 e8 04             	sub    $0x4,%eax
  8022d3:	8b 00                	mov    (%eax),%eax
  8022d5:	99                   	cltd   
  8022d6:	eb 18                	jmp    8022f0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8022d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022db:	8b 00                	mov    (%eax),%eax
  8022dd:	8d 50 04             	lea    0x4(%eax),%edx
  8022e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e3:	89 10                	mov    %edx,(%eax)
  8022e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e8:	8b 00                	mov    (%eax),%eax
  8022ea:	83 e8 04             	sub    $0x4,%eax
  8022ed:	8b 00                	mov    (%eax),%eax
  8022ef:	99                   	cltd   
}
  8022f0:	5d                   	pop    %ebp
  8022f1:	c3                   	ret    

008022f2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8022f2:	55                   	push   %ebp
  8022f3:	89 e5                	mov    %esp,%ebp
  8022f5:	56                   	push   %esi
  8022f6:	53                   	push   %ebx
  8022f7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8022fa:	eb 17                	jmp    802313 <vprintfmt+0x21>
			if (ch == '\0')
  8022fc:	85 db                	test   %ebx,%ebx
  8022fe:	0f 84 c1 03 00 00    	je     8026c5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802304:	83 ec 08             	sub    $0x8,%esp
  802307:	ff 75 0c             	pushl  0xc(%ebp)
  80230a:	53                   	push   %ebx
  80230b:	8b 45 08             	mov    0x8(%ebp),%eax
  80230e:	ff d0                	call   *%eax
  802310:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802313:	8b 45 10             	mov    0x10(%ebp),%eax
  802316:	8d 50 01             	lea    0x1(%eax),%edx
  802319:	89 55 10             	mov    %edx,0x10(%ebp)
  80231c:	8a 00                	mov    (%eax),%al
  80231e:	0f b6 d8             	movzbl %al,%ebx
  802321:	83 fb 25             	cmp    $0x25,%ebx
  802324:	75 d6                	jne    8022fc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802326:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80232a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802331:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802338:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80233f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802346:	8b 45 10             	mov    0x10(%ebp),%eax
  802349:	8d 50 01             	lea    0x1(%eax),%edx
  80234c:	89 55 10             	mov    %edx,0x10(%ebp)
  80234f:	8a 00                	mov    (%eax),%al
  802351:	0f b6 d8             	movzbl %al,%ebx
  802354:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802357:	83 f8 5b             	cmp    $0x5b,%eax
  80235a:	0f 87 3d 03 00 00    	ja     80269d <vprintfmt+0x3ab>
  802360:	8b 04 85 18 5b 80 00 	mov    0x805b18(,%eax,4),%eax
  802367:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802369:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80236d:	eb d7                	jmp    802346 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80236f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802373:	eb d1                	jmp    802346 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802375:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80237c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80237f:	89 d0                	mov    %edx,%eax
  802381:	c1 e0 02             	shl    $0x2,%eax
  802384:	01 d0                	add    %edx,%eax
  802386:	01 c0                	add    %eax,%eax
  802388:	01 d8                	add    %ebx,%eax
  80238a:	83 e8 30             	sub    $0x30,%eax
  80238d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802390:	8b 45 10             	mov    0x10(%ebp),%eax
  802393:	8a 00                	mov    (%eax),%al
  802395:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802398:	83 fb 2f             	cmp    $0x2f,%ebx
  80239b:	7e 3e                	jle    8023db <vprintfmt+0xe9>
  80239d:	83 fb 39             	cmp    $0x39,%ebx
  8023a0:	7f 39                	jg     8023db <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8023a2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8023a5:	eb d5                	jmp    80237c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8023a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8023aa:	83 c0 04             	add    $0x4,%eax
  8023ad:	89 45 14             	mov    %eax,0x14(%ebp)
  8023b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8023b3:	83 e8 04             	sub    $0x4,%eax
  8023b6:	8b 00                	mov    (%eax),%eax
  8023b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8023bb:	eb 1f                	jmp    8023dc <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8023bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023c1:	79 83                	jns    802346 <vprintfmt+0x54>
				width = 0;
  8023c3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8023ca:	e9 77 ff ff ff       	jmp    802346 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8023cf:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8023d6:	e9 6b ff ff ff       	jmp    802346 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8023db:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8023dc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023e0:	0f 89 60 ff ff ff    	jns    802346 <vprintfmt+0x54>
				width = precision, precision = -1;
  8023e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023ec:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8023f3:	e9 4e ff ff ff       	jmp    802346 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8023f8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8023fb:	e9 46 ff ff ff       	jmp    802346 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802400:	8b 45 14             	mov    0x14(%ebp),%eax
  802403:	83 c0 04             	add    $0x4,%eax
  802406:	89 45 14             	mov    %eax,0x14(%ebp)
  802409:	8b 45 14             	mov    0x14(%ebp),%eax
  80240c:	83 e8 04             	sub    $0x4,%eax
  80240f:	8b 00                	mov    (%eax),%eax
  802411:	83 ec 08             	sub    $0x8,%esp
  802414:	ff 75 0c             	pushl  0xc(%ebp)
  802417:	50                   	push   %eax
  802418:	8b 45 08             	mov    0x8(%ebp),%eax
  80241b:	ff d0                	call   *%eax
  80241d:	83 c4 10             	add    $0x10,%esp
			break;
  802420:	e9 9b 02 00 00       	jmp    8026c0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802425:	8b 45 14             	mov    0x14(%ebp),%eax
  802428:	83 c0 04             	add    $0x4,%eax
  80242b:	89 45 14             	mov    %eax,0x14(%ebp)
  80242e:	8b 45 14             	mov    0x14(%ebp),%eax
  802431:	83 e8 04             	sub    $0x4,%eax
  802434:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802436:	85 db                	test   %ebx,%ebx
  802438:	79 02                	jns    80243c <vprintfmt+0x14a>
				err = -err;
  80243a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80243c:	83 fb 64             	cmp    $0x64,%ebx
  80243f:	7f 0b                	jg     80244c <vprintfmt+0x15a>
  802441:	8b 34 9d 60 59 80 00 	mov    0x805960(,%ebx,4),%esi
  802448:	85 f6                	test   %esi,%esi
  80244a:	75 19                	jne    802465 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80244c:	53                   	push   %ebx
  80244d:	68 05 5b 80 00       	push   $0x805b05
  802452:	ff 75 0c             	pushl  0xc(%ebp)
  802455:	ff 75 08             	pushl  0x8(%ebp)
  802458:	e8 70 02 00 00       	call   8026cd <printfmt>
  80245d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802460:	e9 5b 02 00 00       	jmp    8026c0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802465:	56                   	push   %esi
  802466:	68 0e 5b 80 00       	push   $0x805b0e
  80246b:	ff 75 0c             	pushl  0xc(%ebp)
  80246e:	ff 75 08             	pushl  0x8(%ebp)
  802471:	e8 57 02 00 00       	call   8026cd <printfmt>
  802476:	83 c4 10             	add    $0x10,%esp
			break;
  802479:	e9 42 02 00 00       	jmp    8026c0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80247e:	8b 45 14             	mov    0x14(%ebp),%eax
  802481:	83 c0 04             	add    $0x4,%eax
  802484:	89 45 14             	mov    %eax,0x14(%ebp)
  802487:	8b 45 14             	mov    0x14(%ebp),%eax
  80248a:	83 e8 04             	sub    $0x4,%eax
  80248d:	8b 30                	mov    (%eax),%esi
  80248f:	85 f6                	test   %esi,%esi
  802491:	75 05                	jne    802498 <vprintfmt+0x1a6>
				p = "(null)";
  802493:	be 11 5b 80 00       	mov    $0x805b11,%esi
			if (width > 0 && padc != '-')
  802498:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80249c:	7e 6d                	jle    80250b <vprintfmt+0x219>
  80249e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8024a2:	74 67                	je     80250b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8024a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024a7:	83 ec 08             	sub    $0x8,%esp
  8024aa:	50                   	push   %eax
  8024ab:	56                   	push   %esi
  8024ac:	e8 1e 03 00 00       	call   8027cf <strnlen>
  8024b1:	83 c4 10             	add    $0x10,%esp
  8024b4:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8024b7:	eb 16                	jmp    8024cf <vprintfmt+0x1dd>
					putch(padc, putdat);
  8024b9:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8024bd:	83 ec 08             	sub    $0x8,%esp
  8024c0:	ff 75 0c             	pushl  0xc(%ebp)
  8024c3:	50                   	push   %eax
  8024c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c7:	ff d0                	call   *%eax
  8024c9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8024cc:	ff 4d e4             	decl   -0x1c(%ebp)
  8024cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024d3:	7f e4                	jg     8024b9 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8024d5:	eb 34                	jmp    80250b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8024d7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024db:	74 1c                	je     8024f9 <vprintfmt+0x207>
  8024dd:	83 fb 1f             	cmp    $0x1f,%ebx
  8024e0:	7e 05                	jle    8024e7 <vprintfmt+0x1f5>
  8024e2:	83 fb 7e             	cmp    $0x7e,%ebx
  8024e5:	7e 12                	jle    8024f9 <vprintfmt+0x207>
					putch('?', putdat);
  8024e7:	83 ec 08             	sub    $0x8,%esp
  8024ea:	ff 75 0c             	pushl  0xc(%ebp)
  8024ed:	6a 3f                	push   $0x3f
  8024ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f2:	ff d0                	call   *%eax
  8024f4:	83 c4 10             	add    $0x10,%esp
  8024f7:	eb 0f                	jmp    802508 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8024f9:	83 ec 08             	sub    $0x8,%esp
  8024fc:	ff 75 0c             	pushl  0xc(%ebp)
  8024ff:	53                   	push   %ebx
  802500:	8b 45 08             	mov    0x8(%ebp),%eax
  802503:	ff d0                	call   *%eax
  802505:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802508:	ff 4d e4             	decl   -0x1c(%ebp)
  80250b:	89 f0                	mov    %esi,%eax
  80250d:	8d 70 01             	lea    0x1(%eax),%esi
  802510:	8a 00                	mov    (%eax),%al
  802512:	0f be d8             	movsbl %al,%ebx
  802515:	85 db                	test   %ebx,%ebx
  802517:	74 24                	je     80253d <vprintfmt+0x24b>
  802519:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80251d:	78 b8                	js     8024d7 <vprintfmt+0x1e5>
  80251f:	ff 4d e0             	decl   -0x20(%ebp)
  802522:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802526:	79 af                	jns    8024d7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802528:	eb 13                	jmp    80253d <vprintfmt+0x24b>
				putch(' ', putdat);
  80252a:	83 ec 08             	sub    $0x8,%esp
  80252d:	ff 75 0c             	pushl  0xc(%ebp)
  802530:	6a 20                	push   $0x20
  802532:	8b 45 08             	mov    0x8(%ebp),%eax
  802535:	ff d0                	call   *%eax
  802537:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80253a:	ff 4d e4             	decl   -0x1c(%ebp)
  80253d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802541:	7f e7                	jg     80252a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802543:	e9 78 01 00 00       	jmp    8026c0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802548:	83 ec 08             	sub    $0x8,%esp
  80254b:	ff 75 e8             	pushl  -0x18(%ebp)
  80254e:	8d 45 14             	lea    0x14(%ebp),%eax
  802551:	50                   	push   %eax
  802552:	e8 3c fd ff ff       	call   802293 <getint>
  802557:	83 c4 10             	add    $0x10,%esp
  80255a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80255d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802560:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802563:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802566:	85 d2                	test   %edx,%edx
  802568:	79 23                	jns    80258d <vprintfmt+0x29b>
				putch('-', putdat);
  80256a:	83 ec 08             	sub    $0x8,%esp
  80256d:	ff 75 0c             	pushl  0xc(%ebp)
  802570:	6a 2d                	push   $0x2d
  802572:	8b 45 08             	mov    0x8(%ebp),%eax
  802575:	ff d0                	call   *%eax
  802577:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80257a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802580:	f7 d8                	neg    %eax
  802582:	83 d2 00             	adc    $0x0,%edx
  802585:	f7 da                	neg    %edx
  802587:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80258a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80258d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802594:	e9 bc 00 00 00       	jmp    802655 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802599:	83 ec 08             	sub    $0x8,%esp
  80259c:	ff 75 e8             	pushl  -0x18(%ebp)
  80259f:	8d 45 14             	lea    0x14(%ebp),%eax
  8025a2:	50                   	push   %eax
  8025a3:	e8 84 fc ff ff       	call   80222c <getuint>
  8025a8:	83 c4 10             	add    $0x10,%esp
  8025ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8025b1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025b8:	e9 98 00 00 00       	jmp    802655 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8025bd:	83 ec 08             	sub    $0x8,%esp
  8025c0:	ff 75 0c             	pushl  0xc(%ebp)
  8025c3:	6a 58                	push   $0x58
  8025c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c8:	ff d0                	call   *%eax
  8025ca:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025cd:	83 ec 08             	sub    $0x8,%esp
  8025d0:	ff 75 0c             	pushl  0xc(%ebp)
  8025d3:	6a 58                	push   $0x58
  8025d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d8:	ff d0                	call   *%eax
  8025da:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025dd:	83 ec 08             	sub    $0x8,%esp
  8025e0:	ff 75 0c             	pushl  0xc(%ebp)
  8025e3:	6a 58                	push   $0x58
  8025e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e8:	ff d0                	call   *%eax
  8025ea:	83 c4 10             	add    $0x10,%esp
			break;
  8025ed:	e9 ce 00 00 00       	jmp    8026c0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8025f2:	83 ec 08             	sub    $0x8,%esp
  8025f5:	ff 75 0c             	pushl  0xc(%ebp)
  8025f8:	6a 30                	push   $0x30
  8025fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fd:	ff d0                	call   *%eax
  8025ff:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802602:	83 ec 08             	sub    $0x8,%esp
  802605:	ff 75 0c             	pushl  0xc(%ebp)
  802608:	6a 78                	push   $0x78
  80260a:	8b 45 08             	mov    0x8(%ebp),%eax
  80260d:	ff d0                	call   *%eax
  80260f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802612:	8b 45 14             	mov    0x14(%ebp),%eax
  802615:	83 c0 04             	add    $0x4,%eax
  802618:	89 45 14             	mov    %eax,0x14(%ebp)
  80261b:	8b 45 14             	mov    0x14(%ebp),%eax
  80261e:	83 e8 04             	sub    $0x4,%eax
  802621:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802623:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802626:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80262d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802634:	eb 1f                	jmp    802655 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802636:	83 ec 08             	sub    $0x8,%esp
  802639:	ff 75 e8             	pushl  -0x18(%ebp)
  80263c:	8d 45 14             	lea    0x14(%ebp),%eax
  80263f:	50                   	push   %eax
  802640:	e8 e7 fb ff ff       	call   80222c <getuint>
  802645:	83 c4 10             	add    $0x10,%esp
  802648:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80264b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80264e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802655:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802659:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80265c:	83 ec 04             	sub    $0x4,%esp
  80265f:	52                   	push   %edx
  802660:	ff 75 e4             	pushl  -0x1c(%ebp)
  802663:	50                   	push   %eax
  802664:	ff 75 f4             	pushl  -0xc(%ebp)
  802667:	ff 75 f0             	pushl  -0x10(%ebp)
  80266a:	ff 75 0c             	pushl  0xc(%ebp)
  80266d:	ff 75 08             	pushl  0x8(%ebp)
  802670:	e8 00 fb ff ff       	call   802175 <printnum>
  802675:	83 c4 20             	add    $0x20,%esp
			break;
  802678:	eb 46                	jmp    8026c0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80267a:	83 ec 08             	sub    $0x8,%esp
  80267d:	ff 75 0c             	pushl  0xc(%ebp)
  802680:	53                   	push   %ebx
  802681:	8b 45 08             	mov    0x8(%ebp),%eax
  802684:	ff d0                	call   *%eax
  802686:	83 c4 10             	add    $0x10,%esp
			break;
  802689:	eb 35                	jmp    8026c0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80268b:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802692:	eb 2c                	jmp    8026c0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802694:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80269b:	eb 23                	jmp    8026c0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80269d:	83 ec 08             	sub    $0x8,%esp
  8026a0:	ff 75 0c             	pushl  0xc(%ebp)
  8026a3:	6a 25                	push   $0x25
  8026a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a8:	ff d0                	call   *%eax
  8026aa:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8026ad:	ff 4d 10             	decl   0x10(%ebp)
  8026b0:	eb 03                	jmp    8026b5 <vprintfmt+0x3c3>
  8026b2:	ff 4d 10             	decl   0x10(%ebp)
  8026b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8026b8:	48                   	dec    %eax
  8026b9:	8a 00                	mov    (%eax),%al
  8026bb:	3c 25                	cmp    $0x25,%al
  8026bd:	75 f3                	jne    8026b2 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8026bf:	90                   	nop
		}
	}
  8026c0:	e9 35 fc ff ff       	jmp    8022fa <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8026c5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8026c6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026c9:	5b                   	pop    %ebx
  8026ca:	5e                   	pop    %esi
  8026cb:	5d                   	pop    %ebp
  8026cc:	c3                   	ret    

008026cd <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8026cd:	55                   	push   %ebp
  8026ce:	89 e5                	mov    %esp,%ebp
  8026d0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8026d3:	8d 45 10             	lea    0x10(%ebp),%eax
  8026d6:	83 c0 04             	add    $0x4,%eax
  8026d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8026dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8026df:	ff 75 f4             	pushl  -0xc(%ebp)
  8026e2:	50                   	push   %eax
  8026e3:	ff 75 0c             	pushl  0xc(%ebp)
  8026e6:	ff 75 08             	pushl  0x8(%ebp)
  8026e9:	e8 04 fc ff ff       	call   8022f2 <vprintfmt>
  8026ee:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8026f1:	90                   	nop
  8026f2:	c9                   	leave  
  8026f3:	c3                   	ret    

008026f4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8026f4:	55                   	push   %ebp
  8026f5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8026f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026fa:	8b 40 08             	mov    0x8(%eax),%eax
  8026fd:	8d 50 01             	lea    0x1(%eax),%edx
  802700:	8b 45 0c             	mov    0xc(%ebp),%eax
  802703:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802706:	8b 45 0c             	mov    0xc(%ebp),%eax
  802709:	8b 10                	mov    (%eax),%edx
  80270b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80270e:	8b 40 04             	mov    0x4(%eax),%eax
  802711:	39 c2                	cmp    %eax,%edx
  802713:	73 12                	jae    802727 <sprintputch+0x33>
		*b->buf++ = ch;
  802715:	8b 45 0c             	mov    0xc(%ebp),%eax
  802718:	8b 00                	mov    (%eax),%eax
  80271a:	8d 48 01             	lea    0x1(%eax),%ecx
  80271d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802720:	89 0a                	mov    %ecx,(%edx)
  802722:	8b 55 08             	mov    0x8(%ebp),%edx
  802725:	88 10                	mov    %dl,(%eax)
}
  802727:	90                   	nop
  802728:	5d                   	pop    %ebp
  802729:	c3                   	ret    

0080272a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80272a:	55                   	push   %ebp
  80272b:	89 e5                	mov    %esp,%ebp
  80272d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802730:	8b 45 08             	mov    0x8(%ebp),%eax
  802733:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802736:	8b 45 0c             	mov    0xc(%ebp),%eax
  802739:	8d 50 ff             	lea    -0x1(%eax),%edx
  80273c:	8b 45 08             	mov    0x8(%ebp),%eax
  80273f:	01 d0                	add    %edx,%eax
  802741:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802744:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80274b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80274f:	74 06                	je     802757 <vsnprintf+0x2d>
  802751:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802755:	7f 07                	jg     80275e <vsnprintf+0x34>
		return -E_INVAL;
  802757:	b8 03 00 00 00       	mov    $0x3,%eax
  80275c:	eb 20                	jmp    80277e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80275e:	ff 75 14             	pushl  0x14(%ebp)
  802761:	ff 75 10             	pushl  0x10(%ebp)
  802764:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802767:	50                   	push   %eax
  802768:	68 f4 26 80 00       	push   $0x8026f4
  80276d:	e8 80 fb ff ff       	call   8022f2 <vprintfmt>
  802772:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802775:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802778:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80277b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80277e:	c9                   	leave  
  80277f:	c3                   	ret    

00802780 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802780:	55                   	push   %ebp
  802781:	89 e5                	mov    %esp,%ebp
  802783:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802786:	8d 45 10             	lea    0x10(%ebp),%eax
  802789:	83 c0 04             	add    $0x4,%eax
  80278c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80278f:	8b 45 10             	mov    0x10(%ebp),%eax
  802792:	ff 75 f4             	pushl  -0xc(%ebp)
  802795:	50                   	push   %eax
  802796:	ff 75 0c             	pushl  0xc(%ebp)
  802799:	ff 75 08             	pushl  0x8(%ebp)
  80279c:	e8 89 ff ff ff       	call   80272a <vsnprintf>
  8027a1:	83 c4 10             	add    $0x10,%esp
  8027a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8027a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027aa:	c9                   	leave  
  8027ab:	c3                   	ret    

008027ac <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8027ac:	55                   	push   %ebp
  8027ad:	89 e5                	mov    %esp,%ebp
  8027af:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8027b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027b9:	eb 06                	jmp    8027c1 <strlen+0x15>
		n++;
  8027bb:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8027be:	ff 45 08             	incl   0x8(%ebp)
  8027c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c4:	8a 00                	mov    (%eax),%al
  8027c6:	84 c0                	test   %al,%al
  8027c8:	75 f1                	jne    8027bb <strlen+0xf>
		n++;
	return n;
  8027ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027cd:	c9                   	leave  
  8027ce:	c3                   	ret    

008027cf <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8027cf:	55                   	push   %ebp
  8027d0:	89 e5                	mov    %esp,%ebp
  8027d2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027dc:	eb 09                	jmp    8027e7 <strnlen+0x18>
		n++;
  8027de:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027e1:	ff 45 08             	incl   0x8(%ebp)
  8027e4:	ff 4d 0c             	decl   0xc(%ebp)
  8027e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8027eb:	74 09                	je     8027f6 <strnlen+0x27>
  8027ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f0:	8a 00                	mov    (%eax),%al
  8027f2:	84 c0                	test   %al,%al
  8027f4:	75 e8                	jne    8027de <strnlen+0xf>
		n++;
	return n;
  8027f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027f9:	c9                   	leave  
  8027fa:	c3                   	ret    

008027fb <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8027fb:	55                   	push   %ebp
  8027fc:	89 e5                	mov    %esp,%ebp
  8027fe:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802801:	8b 45 08             	mov    0x8(%ebp),%eax
  802804:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802807:	90                   	nop
  802808:	8b 45 08             	mov    0x8(%ebp),%eax
  80280b:	8d 50 01             	lea    0x1(%eax),%edx
  80280e:	89 55 08             	mov    %edx,0x8(%ebp)
  802811:	8b 55 0c             	mov    0xc(%ebp),%edx
  802814:	8d 4a 01             	lea    0x1(%edx),%ecx
  802817:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80281a:	8a 12                	mov    (%edx),%dl
  80281c:	88 10                	mov    %dl,(%eax)
  80281e:	8a 00                	mov    (%eax),%al
  802820:	84 c0                	test   %al,%al
  802822:	75 e4                	jne    802808 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802824:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802827:	c9                   	leave  
  802828:	c3                   	ret    

00802829 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802829:	55                   	push   %ebp
  80282a:	89 e5                	mov    %esp,%ebp
  80282c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80282f:	8b 45 08             	mov    0x8(%ebp),%eax
  802832:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802835:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80283c:	eb 1f                	jmp    80285d <strncpy+0x34>
		*dst++ = *src;
  80283e:	8b 45 08             	mov    0x8(%ebp),%eax
  802841:	8d 50 01             	lea    0x1(%eax),%edx
  802844:	89 55 08             	mov    %edx,0x8(%ebp)
  802847:	8b 55 0c             	mov    0xc(%ebp),%edx
  80284a:	8a 12                	mov    (%edx),%dl
  80284c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80284e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802851:	8a 00                	mov    (%eax),%al
  802853:	84 c0                	test   %al,%al
  802855:	74 03                	je     80285a <strncpy+0x31>
			src++;
  802857:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80285a:	ff 45 fc             	incl   -0x4(%ebp)
  80285d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802860:	3b 45 10             	cmp    0x10(%ebp),%eax
  802863:	72 d9                	jb     80283e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802865:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802868:	c9                   	leave  
  802869:	c3                   	ret    

0080286a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80286a:	55                   	push   %ebp
  80286b:	89 e5                	mov    %esp,%ebp
  80286d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802870:	8b 45 08             	mov    0x8(%ebp),%eax
  802873:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802876:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80287a:	74 30                	je     8028ac <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80287c:	eb 16                	jmp    802894 <strlcpy+0x2a>
			*dst++ = *src++;
  80287e:	8b 45 08             	mov    0x8(%ebp),%eax
  802881:	8d 50 01             	lea    0x1(%eax),%edx
  802884:	89 55 08             	mov    %edx,0x8(%ebp)
  802887:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80288d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802890:	8a 12                	mov    (%edx),%dl
  802892:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802894:	ff 4d 10             	decl   0x10(%ebp)
  802897:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80289b:	74 09                	je     8028a6 <strlcpy+0x3c>
  80289d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028a0:	8a 00                	mov    (%eax),%al
  8028a2:	84 c0                	test   %al,%al
  8028a4:	75 d8                	jne    80287e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8028a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a9:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8028ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8028af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028b2:	29 c2                	sub    %eax,%edx
  8028b4:	89 d0                	mov    %edx,%eax
}
  8028b6:	c9                   	leave  
  8028b7:	c3                   	ret    

008028b8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8028b8:	55                   	push   %ebp
  8028b9:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8028bb:	eb 06                	jmp    8028c3 <strcmp+0xb>
		p++, q++;
  8028bd:	ff 45 08             	incl   0x8(%ebp)
  8028c0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8028c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c6:	8a 00                	mov    (%eax),%al
  8028c8:	84 c0                	test   %al,%al
  8028ca:	74 0e                	je     8028da <strcmp+0x22>
  8028cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cf:	8a 10                	mov    (%eax),%dl
  8028d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d4:	8a 00                	mov    (%eax),%al
  8028d6:	38 c2                	cmp    %al,%dl
  8028d8:	74 e3                	je     8028bd <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8028da:	8b 45 08             	mov    0x8(%ebp),%eax
  8028dd:	8a 00                	mov    (%eax),%al
  8028df:	0f b6 d0             	movzbl %al,%edx
  8028e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e5:	8a 00                	mov    (%eax),%al
  8028e7:	0f b6 c0             	movzbl %al,%eax
  8028ea:	29 c2                	sub    %eax,%edx
  8028ec:	89 d0                	mov    %edx,%eax
}
  8028ee:	5d                   	pop    %ebp
  8028ef:	c3                   	ret    

008028f0 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8028f0:	55                   	push   %ebp
  8028f1:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8028f3:	eb 09                	jmp    8028fe <strncmp+0xe>
		n--, p++, q++;
  8028f5:	ff 4d 10             	decl   0x10(%ebp)
  8028f8:	ff 45 08             	incl   0x8(%ebp)
  8028fb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8028fe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802902:	74 17                	je     80291b <strncmp+0x2b>
  802904:	8b 45 08             	mov    0x8(%ebp),%eax
  802907:	8a 00                	mov    (%eax),%al
  802909:	84 c0                	test   %al,%al
  80290b:	74 0e                	je     80291b <strncmp+0x2b>
  80290d:	8b 45 08             	mov    0x8(%ebp),%eax
  802910:	8a 10                	mov    (%eax),%dl
  802912:	8b 45 0c             	mov    0xc(%ebp),%eax
  802915:	8a 00                	mov    (%eax),%al
  802917:	38 c2                	cmp    %al,%dl
  802919:	74 da                	je     8028f5 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80291b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80291f:	75 07                	jne    802928 <strncmp+0x38>
		return 0;
  802921:	b8 00 00 00 00       	mov    $0x0,%eax
  802926:	eb 14                	jmp    80293c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802928:	8b 45 08             	mov    0x8(%ebp),%eax
  80292b:	8a 00                	mov    (%eax),%al
  80292d:	0f b6 d0             	movzbl %al,%edx
  802930:	8b 45 0c             	mov    0xc(%ebp),%eax
  802933:	8a 00                	mov    (%eax),%al
  802935:	0f b6 c0             	movzbl %al,%eax
  802938:	29 c2                	sub    %eax,%edx
  80293a:	89 d0                	mov    %edx,%eax
}
  80293c:	5d                   	pop    %ebp
  80293d:	c3                   	ret    

0080293e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80293e:	55                   	push   %ebp
  80293f:	89 e5                	mov    %esp,%ebp
  802941:	83 ec 04             	sub    $0x4,%esp
  802944:	8b 45 0c             	mov    0xc(%ebp),%eax
  802947:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80294a:	eb 12                	jmp    80295e <strchr+0x20>
		if (*s == c)
  80294c:	8b 45 08             	mov    0x8(%ebp),%eax
  80294f:	8a 00                	mov    (%eax),%al
  802951:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802954:	75 05                	jne    80295b <strchr+0x1d>
			return (char *) s;
  802956:	8b 45 08             	mov    0x8(%ebp),%eax
  802959:	eb 11                	jmp    80296c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80295b:	ff 45 08             	incl   0x8(%ebp)
  80295e:	8b 45 08             	mov    0x8(%ebp),%eax
  802961:	8a 00                	mov    (%eax),%al
  802963:	84 c0                	test   %al,%al
  802965:	75 e5                	jne    80294c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802967:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80296c:	c9                   	leave  
  80296d:	c3                   	ret    

0080296e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80296e:	55                   	push   %ebp
  80296f:	89 e5                	mov    %esp,%ebp
  802971:	83 ec 04             	sub    $0x4,%esp
  802974:	8b 45 0c             	mov    0xc(%ebp),%eax
  802977:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80297a:	eb 0d                	jmp    802989 <strfind+0x1b>
		if (*s == c)
  80297c:	8b 45 08             	mov    0x8(%ebp),%eax
  80297f:	8a 00                	mov    (%eax),%al
  802981:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802984:	74 0e                	je     802994 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802986:	ff 45 08             	incl   0x8(%ebp)
  802989:	8b 45 08             	mov    0x8(%ebp),%eax
  80298c:	8a 00                	mov    (%eax),%al
  80298e:	84 c0                	test   %al,%al
  802990:	75 ea                	jne    80297c <strfind+0xe>
  802992:	eb 01                	jmp    802995 <strfind+0x27>
		if (*s == c)
			break;
  802994:	90                   	nop
	return (char *) s;
  802995:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802998:	c9                   	leave  
  802999:	c3                   	ret    

0080299a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80299a:	55                   	push   %ebp
  80299b:	89 e5                	mov    %esp,%ebp
  80299d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8029a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8029a6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029aa:	76 63                	jbe    802a0f <memset+0x75>
		uint64 data_block = c;
  8029ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029af:	99                   	cltd   
  8029b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029b3:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8029b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029bc:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8029c0:	c1 e0 08             	shl    $0x8,%eax
  8029c3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029c6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8029c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029cf:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8029d3:	c1 e0 10             	shl    $0x10,%eax
  8029d6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029d9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8029dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029e2:	89 c2                	mov    %eax,%edx
  8029e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8029e9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029ec:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8029ef:	eb 18                	jmp    802a09 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8029f1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8029f4:	8d 41 08             	lea    0x8(%ecx),%eax
  8029f7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a00:	89 01                	mov    %eax,(%ecx)
  802a02:	89 51 04             	mov    %edx,0x4(%ecx)
  802a05:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802a09:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a0d:	77 e2                	ja     8029f1 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802a0f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a13:	74 23                	je     802a38 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802a15:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a18:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a1b:	eb 0e                	jmp    802a2b <memset+0x91>
			*p8++ = (uint8)c;
  802a1d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a20:	8d 50 01             	lea    0x1(%eax),%edx
  802a23:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a26:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a29:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802a2b:	8b 45 10             	mov    0x10(%ebp),%eax
  802a2e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a31:	89 55 10             	mov    %edx,0x10(%ebp)
  802a34:	85 c0                	test   %eax,%eax
  802a36:	75 e5                	jne    802a1d <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802a38:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a3b:	c9                   	leave  
  802a3c:	c3                   	ret    

00802a3d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802a3d:	55                   	push   %ebp
  802a3e:	89 e5                	mov    %esp,%ebp
  802a40:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802a43:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a46:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802a49:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802a4f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a53:	76 24                	jbe    802a79 <memcpy+0x3c>
		while(n >= 8){
  802a55:	eb 1c                	jmp    802a73 <memcpy+0x36>
			*d64 = *s64;
  802a57:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a5a:	8b 50 04             	mov    0x4(%eax),%edx
  802a5d:	8b 00                	mov    (%eax),%eax
  802a5f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802a62:	89 01                	mov    %eax,(%ecx)
  802a64:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802a67:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802a6b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802a6f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802a73:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a77:	77 de                	ja     802a57 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802a79:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a7d:	74 31                	je     802ab0 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802a7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a82:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802a85:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a88:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802a8b:	eb 16                	jmp    802aa3 <memcpy+0x66>
			*d8++ = *s8++;
  802a8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a90:	8d 50 01             	lea    0x1(%eax),%edx
  802a93:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802a96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a99:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a9c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802a9f:	8a 12                	mov    (%edx),%dl
  802aa1:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802aa3:	8b 45 10             	mov    0x10(%ebp),%eax
  802aa6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802aa9:	89 55 10             	mov    %edx,0x10(%ebp)
  802aac:	85 c0                	test   %eax,%eax
  802aae:	75 dd                	jne    802a8d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802ab0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ab3:	c9                   	leave  
  802ab4:	c3                   	ret    

00802ab5 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802ab5:	55                   	push   %ebp
  802ab6:	89 e5                	mov    %esp,%ebp
  802ab8:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802abb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802abe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ac7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802aca:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802acd:	73 50                	jae    802b1f <memmove+0x6a>
  802acf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ad2:	8b 45 10             	mov    0x10(%ebp),%eax
  802ad5:	01 d0                	add    %edx,%eax
  802ad7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ada:	76 43                	jbe    802b1f <memmove+0x6a>
		s += n;
  802adc:	8b 45 10             	mov    0x10(%ebp),%eax
  802adf:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802ae2:	8b 45 10             	mov    0x10(%ebp),%eax
  802ae5:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802ae8:	eb 10                	jmp    802afa <memmove+0x45>
			*--d = *--s;
  802aea:	ff 4d f8             	decl   -0x8(%ebp)
  802aed:	ff 4d fc             	decl   -0x4(%ebp)
  802af0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802af3:	8a 10                	mov    (%eax),%dl
  802af5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802af8:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802afa:	8b 45 10             	mov    0x10(%ebp),%eax
  802afd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b00:	89 55 10             	mov    %edx,0x10(%ebp)
  802b03:	85 c0                	test   %eax,%eax
  802b05:	75 e3                	jne    802aea <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802b07:	eb 23                	jmp    802b2c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802b09:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b0c:	8d 50 01             	lea    0x1(%eax),%edx
  802b0f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b12:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b15:	8d 4a 01             	lea    0x1(%edx),%ecx
  802b18:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802b1b:	8a 12                	mov    (%edx),%dl
  802b1d:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802b1f:	8b 45 10             	mov    0x10(%ebp),%eax
  802b22:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b25:	89 55 10             	mov    %edx,0x10(%ebp)
  802b28:	85 c0                	test   %eax,%eax
  802b2a:	75 dd                	jne    802b09 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802b2c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b2f:	c9                   	leave  
  802b30:	c3                   	ret    

00802b31 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802b31:	55                   	push   %ebp
  802b32:	89 e5                	mov    %esp,%ebp
  802b34:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802b37:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802b3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b40:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802b43:	eb 2a                	jmp    802b6f <memcmp+0x3e>
		if (*s1 != *s2)
  802b45:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b48:	8a 10                	mov    (%eax),%dl
  802b4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b4d:	8a 00                	mov    (%eax),%al
  802b4f:	38 c2                	cmp    %al,%dl
  802b51:	74 16                	je     802b69 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802b53:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b56:	8a 00                	mov    (%eax),%al
  802b58:	0f b6 d0             	movzbl %al,%edx
  802b5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5e:	8a 00                	mov    (%eax),%al
  802b60:	0f b6 c0             	movzbl %al,%eax
  802b63:	29 c2                	sub    %eax,%edx
  802b65:	89 d0                	mov    %edx,%eax
  802b67:	eb 18                	jmp    802b81 <memcmp+0x50>
		s1++, s2++;
  802b69:	ff 45 fc             	incl   -0x4(%ebp)
  802b6c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802b6f:	8b 45 10             	mov    0x10(%ebp),%eax
  802b72:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b75:	89 55 10             	mov    %edx,0x10(%ebp)
  802b78:	85 c0                	test   %eax,%eax
  802b7a:	75 c9                	jne    802b45 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802b7c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b81:	c9                   	leave  
  802b82:	c3                   	ret    

00802b83 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802b83:	55                   	push   %ebp
  802b84:	89 e5                	mov    %esp,%ebp
  802b86:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802b89:	8b 55 08             	mov    0x8(%ebp),%edx
  802b8c:	8b 45 10             	mov    0x10(%ebp),%eax
  802b8f:	01 d0                	add    %edx,%eax
  802b91:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802b94:	eb 15                	jmp    802bab <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802b96:	8b 45 08             	mov    0x8(%ebp),%eax
  802b99:	8a 00                	mov    (%eax),%al
  802b9b:	0f b6 d0             	movzbl %al,%edx
  802b9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba1:	0f b6 c0             	movzbl %al,%eax
  802ba4:	39 c2                	cmp    %eax,%edx
  802ba6:	74 0d                	je     802bb5 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802ba8:	ff 45 08             	incl   0x8(%ebp)
  802bab:	8b 45 08             	mov    0x8(%ebp),%eax
  802bae:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802bb1:	72 e3                	jb     802b96 <memfind+0x13>
  802bb3:	eb 01                	jmp    802bb6 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802bb5:	90                   	nop
	return (void *) s;
  802bb6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bb9:	c9                   	leave  
  802bba:	c3                   	ret    

00802bbb <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802bbb:	55                   	push   %ebp
  802bbc:	89 e5                	mov    %esp,%ebp
  802bbe:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802bc1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802bc8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bcf:	eb 03                	jmp    802bd4 <strtol+0x19>
		s++;
  802bd1:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd7:	8a 00                	mov    (%eax),%al
  802bd9:	3c 20                	cmp    $0x20,%al
  802bdb:	74 f4                	je     802bd1 <strtol+0x16>
  802bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  802be0:	8a 00                	mov    (%eax),%al
  802be2:	3c 09                	cmp    $0x9,%al
  802be4:	74 eb                	je     802bd1 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802be6:	8b 45 08             	mov    0x8(%ebp),%eax
  802be9:	8a 00                	mov    (%eax),%al
  802beb:	3c 2b                	cmp    $0x2b,%al
  802bed:	75 05                	jne    802bf4 <strtol+0x39>
		s++;
  802bef:	ff 45 08             	incl   0x8(%ebp)
  802bf2:	eb 13                	jmp    802c07 <strtol+0x4c>
	else if (*s == '-')
  802bf4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf7:	8a 00                	mov    (%eax),%al
  802bf9:	3c 2d                	cmp    $0x2d,%al
  802bfb:	75 0a                	jne    802c07 <strtol+0x4c>
		s++, neg = 1;
  802bfd:	ff 45 08             	incl   0x8(%ebp)
  802c00:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802c07:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c0b:	74 06                	je     802c13 <strtol+0x58>
  802c0d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802c11:	75 20                	jne    802c33 <strtol+0x78>
  802c13:	8b 45 08             	mov    0x8(%ebp),%eax
  802c16:	8a 00                	mov    (%eax),%al
  802c18:	3c 30                	cmp    $0x30,%al
  802c1a:	75 17                	jne    802c33 <strtol+0x78>
  802c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c1f:	40                   	inc    %eax
  802c20:	8a 00                	mov    (%eax),%al
  802c22:	3c 78                	cmp    $0x78,%al
  802c24:	75 0d                	jne    802c33 <strtol+0x78>
		s += 2, base = 16;
  802c26:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802c2a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802c31:	eb 28                	jmp    802c5b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802c33:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c37:	75 15                	jne    802c4e <strtol+0x93>
  802c39:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3c:	8a 00                	mov    (%eax),%al
  802c3e:	3c 30                	cmp    $0x30,%al
  802c40:	75 0c                	jne    802c4e <strtol+0x93>
		s++, base = 8;
  802c42:	ff 45 08             	incl   0x8(%ebp)
  802c45:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802c4c:	eb 0d                	jmp    802c5b <strtol+0xa0>
	else if (base == 0)
  802c4e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c52:	75 07                	jne    802c5b <strtol+0xa0>
		base = 10;
  802c54:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5e:	8a 00                	mov    (%eax),%al
  802c60:	3c 2f                	cmp    $0x2f,%al
  802c62:	7e 19                	jle    802c7d <strtol+0xc2>
  802c64:	8b 45 08             	mov    0x8(%ebp),%eax
  802c67:	8a 00                	mov    (%eax),%al
  802c69:	3c 39                	cmp    $0x39,%al
  802c6b:	7f 10                	jg     802c7d <strtol+0xc2>
			dig = *s - '0';
  802c6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c70:	8a 00                	mov    (%eax),%al
  802c72:	0f be c0             	movsbl %al,%eax
  802c75:	83 e8 30             	sub    $0x30,%eax
  802c78:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c7b:	eb 42                	jmp    802cbf <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c80:	8a 00                	mov    (%eax),%al
  802c82:	3c 60                	cmp    $0x60,%al
  802c84:	7e 19                	jle    802c9f <strtol+0xe4>
  802c86:	8b 45 08             	mov    0x8(%ebp),%eax
  802c89:	8a 00                	mov    (%eax),%al
  802c8b:	3c 7a                	cmp    $0x7a,%al
  802c8d:	7f 10                	jg     802c9f <strtol+0xe4>
			dig = *s - 'a' + 10;
  802c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c92:	8a 00                	mov    (%eax),%al
  802c94:	0f be c0             	movsbl %al,%eax
  802c97:	83 e8 57             	sub    $0x57,%eax
  802c9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c9d:	eb 20                	jmp    802cbf <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca2:	8a 00                	mov    (%eax),%al
  802ca4:	3c 40                	cmp    $0x40,%al
  802ca6:	7e 39                	jle    802ce1 <strtol+0x126>
  802ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cab:	8a 00                	mov    (%eax),%al
  802cad:	3c 5a                	cmp    $0x5a,%al
  802caf:	7f 30                	jg     802ce1 <strtol+0x126>
			dig = *s - 'A' + 10;
  802cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb4:	8a 00                	mov    (%eax),%al
  802cb6:	0f be c0             	movsbl %al,%eax
  802cb9:	83 e8 37             	sub    $0x37,%eax
  802cbc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802cbf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc2:	3b 45 10             	cmp    0x10(%ebp),%eax
  802cc5:	7d 19                	jge    802ce0 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802cc7:	ff 45 08             	incl   0x8(%ebp)
  802cca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ccd:	0f af 45 10          	imul   0x10(%ebp),%eax
  802cd1:	89 c2                	mov    %eax,%edx
  802cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd6:	01 d0                	add    %edx,%eax
  802cd8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802cdb:	e9 7b ff ff ff       	jmp    802c5b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802ce0:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ce1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ce5:	74 08                	je     802cef <strtol+0x134>
		*endptr = (char *) s;
  802ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cea:	8b 55 08             	mov    0x8(%ebp),%edx
  802ced:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802cef:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802cf3:	74 07                	je     802cfc <strtol+0x141>
  802cf5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cf8:	f7 d8                	neg    %eax
  802cfa:	eb 03                	jmp    802cff <strtol+0x144>
  802cfc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cff:	c9                   	leave  
  802d00:	c3                   	ret    

00802d01 <ltostr>:

void
ltostr(long value, char *str)
{
  802d01:	55                   	push   %ebp
  802d02:	89 e5                	mov    %esp,%ebp
  802d04:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802d07:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802d0e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802d15:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d19:	79 13                	jns    802d2e <ltostr+0x2d>
	{
		neg = 1;
  802d1b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802d22:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d25:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802d28:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802d2b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d31:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802d36:	99                   	cltd   
  802d37:	f7 f9                	idiv   %ecx
  802d39:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802d3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3f:	8d 50 01             	lea    0x1(%eax),%edx
  802d42:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802d45:	89 c2                	mov    %eax,%edx
  802d47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d4a:	01 d0                	add    %edx,%eax
  802d4c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d4f:	83 c2 30             	add    $0x30,%edx
  802d52:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802d54:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802d57:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802d5c:	f7 e9                	imul   %ecx
  802d5e:	c1 fa 02             	sar    $0x2,%edx
  802d61:	89 c8                	mov    %ecx,%eax
  802d63:	c1 f8 1f             	sar    $0x1f,%eax
  802d66:	29 c2                	sub    %eax,%edx
  802d68:	89 d0                	mov    %edx,%eax
  802d6a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802d6d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d71:	75 bb                	jne    802d2e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802d73:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802d7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d7d:	48                   	dec    %eax
  802d7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802d81:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d85:	74 3d                	je     802dc4 <ltostr+0xc3>
		start = 1 ;
  802d87:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802d8e:	eb 34                	jmp    802dc4 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802d90:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d93:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d96:	01 d0                	add    %edx,%eax
  802d98:	8a 00                	mov    (%eax),%al
  802d9a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802d9d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802da0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802da3:	01 c2                	add    %eax,%edx
  802da5:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dab:	01 c8                	add    %ecx,%eax
  802dad:	8a 00                	mov    (%eax),%al
  802daf:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802db1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802db4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802db7:	01 c2                	add    %eax,%edx
  802db9:	8a 45 eb             	mov    -0x15(%ebp),%al
  802dbc:	88 02                	mov    %al,(%edx)
		start++ ;
  802dbe:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802dc1:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802dc4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802dca:	7c c4                	jl     802d90 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802dcc:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802dcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd2:	01 d0                	add    %edx,%eax
  802dd4:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802dd7:	90                   	nop
  802dd8:	c9                   	leave  
  802dd9:	c3                   	ret    

00802dda <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802dda:	55                   	push   %ebp
  802ddb:	89 e5                	mov    %esp,%ebp
  802ddd:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802de0:	ff 75 08             	pushl  0x8(%ebp)
  802de3:	e8 c4 f9 ff ff       	call   8027ac <strlen>
  802de8:	83 c4 04             	add    $0x4,%esp
  802deb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802dee:	ff 75 0c             	pushl  0xc(%ebp)
  802df1:	e8 b6 f9 ff ff       	call   8027ac <strlen>
  802df6:	83 c4 04             	add    $0x4,%esp
  802df9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802dfc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802e03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e0a:	eb 17                	jmp    802e23 <strcconcat+0x49>
		final[s] = str1[s] ;
  802e0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e0f:	8b 45 10             	mov    0x10(%ebp),%eax
  802e12:	01 c2                	add    %eax,%edx
  802e14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e17:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1a:	01 c8                	add    %ecx,%eax
  802e1c:	8a 00                	mov    (%eax),%al
  802e1e:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802e20:	ff 45 fc             	incl   -0x4(%ebp)
  802e23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e26:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e29:	7c e1                	jl     802e0c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802e2b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802e32:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802e39:	eb 1f                	jmp    802e5a <strcconcat+0x80>
		final[s++] = str2[i] ;
  802e3b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e3e:	8d 50 01             	lea    0x1(%eax),%edx
  802e41:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802e44:	89 c2                	mov    %eax,%edx
  802e46:	8b 45 10             	mov    0x10(%ebp),%eax
  802e49:	01 c2                	add    %eax,%edx
  802e4b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e51:	01 c8                	add    %ecx,%eax
  802e53:	8a 00                	mov    (%eax),%al
  802e55:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802e57:	ff 45 f8             	incl   -0x8(%ebp)
  802e5a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e5d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802e60:	7c d9                	jl     802e3b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802e62:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e65:	8b 45 10             	mov    0x10(%ebp),%eax
  802e68:	01 d0                	add    %edx,%eax
  802e6a:	c6 00 00             	movb   $0x0,(%eax)
}
  802e6d:	90                   	nop
  802e6e:	c9                   	leave  
  802e6f:	c3                   	ret    

00802e70 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802e70:	55                   	push   %ebp
  802e71:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802e73:	8b 45 14             	mov    0x14(%ebp),%eax
  802e76:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802e7c:	8b 45 14             	mov    0x14(%ebp),%eax
  802e7f:	8b 00                	mov    (%eax),%eax
  802e81:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e88:	8b 45 10             	mov    0x10(%ebp),%eax
  802e8b:	01 d0                	add    %edx,%eax
  802e8d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802e93:	eb 0c                	jmp    802ea1 <strsplit+0x31>
			*string++ = 0;
  802e95:	8b 45 08             	mov    0x8(%ebp),%eax
  802e98:	8d 50 01             	lea    0x1(%eax),%edx
  802e9b:	89 55 08             	mov    %edx,0x8(%ebp)
  802e9e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea4:	8a 00                	mov    (%eax),%al
  802ea6:	84 c0                	test   %al,%al
  802ea8:	74 18                	je     802ec2 <strsplit+0x52>
  802eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  802ead:	8a 00                	mov    (%eax),%al
  802eaf:	0f be c0             	movsbl %al,%eax
  802eb2:	50                   	push   %eax
  802eb3:	ff 75 0c             	pushl  0xc(%ebp)
  802eb6:	e8 83 fa ff ff       	call   80293e <strchr>
  802ebb:	83 c4 08             	add    $0x8,%esp
  802ebe:	85 c0                	test   %eax,%eax
  802ec0:	75 d3                	jne    802e95 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec5:	8a 00                	mov    (%eax),%al
  802ec7:	84 c0                	test   %al,%al
  802ec9:	74 5a                	je     802f25 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ecb:	8b 45 14             	mov    0x14(%ebp),%eax
  802ece:	8b 00                	mov    (%eax),%eax
  802ed0:	83 f8 0f             	cmp    $0xf,%eax
  802ed3:	75 07                	jne    802edc <strsplit+0x6c>
		{
			return 0;
  802ed5:	b8 00 00 00 00       	mov    $0x0,%eax
  802eda:	eb 66                	jmp    802f42 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802edc:	8b 45 14             	mov    0x14(%ebp),%eax
  802edf:	8b 00                	mov    (%eax),%eax
  802ee1:	8d 48 01             	lea    0x1(%eax),%ecx
  802ee4:	8b 55 14             	mov    0x14(%ebp),%edx
  802ee7:	89 0a                	mov    %ecx,(%edx)
  802ee9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ef0:	8b 45 10             	mov    0x10(%ebp),%eax
  802ef3:	01 c2                	add    %eax,%edx
  802ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef8:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802efa:	eb 03                	jmp    802eff <strsplit+0x8f>
			string++;
  802efc:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802eff:	8b 45 08             	mov    0x8(%ebp),%eax
  802f02:	8a 00                	mov    (%eax),%al
  802f04:	84 c0                	test   %al,%al
  802f06:	74 8b                	je     802e93 <strsplit+0x23>
  802f08:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0b:	8a 00                	mov    (%eax),%al
  802f0d:	0f be c0             	movsbl %al,%eax
  802f10:	50                   	push   %eax
  802f11:	ff 75 0c             	pushl  0xc(%ebp)
  802f14:	e8 25 fa ff ff       	call   80293e <strchr>
  802f19:	83 c4 08             	add    $0x8,%esp
  802f1c:	85 c0                	test   %eax,%eax
  802f1e:	74 dc                	je     802efc <strsplit+0x8c>
			string++;
	}
  802f20:	e9 6e ff ff ff       	jmp    802e93 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802f25:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802f26:	8b 45 14             	mov    0x14(%ebp),%eax
  802f29:	8b 00                	mov    (%eax),%eax
  802f2b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f32:	8b 45 10             	mov    0x10(%ebp),%eax
  802f35:	01 d0                	add    %edx,%eax
  802f37:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802f3d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f42:	c9                   	leave  
  802f43:	c3                   	ret    

00802f44 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802f44:	55                   	push   %ebp
  802f45:	89 e5                	mov    %esp,%ebp
  802f47:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f4d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802f50:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f57:	eb 4a                	jmp    802fa3 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802f59:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f5f:	01 c2                	add    %eax,%edx
  802f61:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f64:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f67:	01 c8                	add    %ecx,%eax
  802f69:	8a 00                	mov    (%eax),%al
  802f6b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802f6d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f70:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f73:	01 d0                	add    %edx,%eax
  802f75:	8a 00                	mov    (%eax),%al
  802f77:	3c 40                	cmp    $0x40,%al
  802f79:	7e 25                	jle    802fa0 <str2lower+0x5c>
  802f7b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f81:	01 d0                	add    %edx,%eax
  802f83:	8a 00                	mov    (%eax),%al
  802f85:	3c 5a                	cmp    $0x5a,%al
  802f87:	7f 17                	jg     802fa0 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802f89:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f8f:	01 d0                	add    %edx,%eax
  802f91:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f94:	8b 55 08             	mov    0x8(%ebp),%edx
  802f97:	01 ca                	add    %ecx,%edx
  802f99:	8a 12                	mov    (%edx),%dl
  802f9b:	83 c2 20             	add    $0x20,%edx
  802f9e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802fa0:	ff 45 fc             	incl   -0x4(%ebp)
  802fa3:	ff 75 0c             	pushl  0xc(%ebp)
  802fa6:	e8 01 f8 ff ff       	call   8027ac <strlen>
  802fab:	83 c4 04             	add    $0x4,%esp
  802fae:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802fb1:	7f a6                	jg     802f59 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802fb3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802fb6:	c9                   	leave  
  802fb7:	c3                   	ret    

00802fb8 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802fb8:	55                   	push   %ebp
  802fb9:	89 e5                	mov    %esp,%ebp
  802fbb:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802fbe:	a1 10 60 80 00       	mov    0x806010,%eax
  802fc3:	85 c0                	test   %eax,%eax
  802fc5:	74 2d                	je     802ff4 <uheap_init+0x3c>
	{
		buddy_init();
  802fc7:	e8 38 0d 00 00       	call   803d04 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802fcc:	e8 e2 0b 00 00       	call   803bb3 <sys_get_uheap_strategy>
  802fd1:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802fd6:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802fdd:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802fe0:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802fe7:	00 00 80 
		__firstTimeFlag = 0;
  802fea:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802ff1:	00 00 00 
	}
}
  802ff4:	90                   	nop
  802ff5:	c9                   	leave  
  802ff6:	c3                   	ret    

00802ff7 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802ff7:	55                   	push   %ebp
  802ff8:	89 e5                	mov    %esp,%ebp
  802ffa:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802ffd:	8b 45 08             	mov    0x8(%ebp),%eax
  803000:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  803003:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803006:	05 00 00 00 80       	add    $0x80000000,%eax
  80300b:	c1 e8 0c             	shr    $0xc,%eax
  80300e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  803011:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803014:	c9                   	leave  
  803015:	c3                   	ret    

00803016 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  803016:	55                   	push   %ebp
  803017:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  803019:	8b 45 08             	mov    0x8(%ebp),%eax
  80301c:	05 00 00 08 00       	add    $0x80000,%eax
  803021:	c1 e0 0c             	shl    $0xc,%eax
}
  803024:	5d                   	pop    %ebp
  803025:	c3                   	ret    

00803026 <uremgap>:

void uremgap(uint32 curgap)
{
  803026:	55                   	push   %ebp
  803027:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  803029:	8b 45 08             	mov    0x8(%ebp),%eax
  80302c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803033:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803038:	74 1d                	je     803057 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80303a:	8b 45 08             	mov    0x8(%ebp),%eax
  80303d:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803044:	8b 55 08             	mov    0x8(%ebp),%edx
  803047:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  80304e:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  803055:	eb 0f                	jmp    803066 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803057:	8b 45 08             	mov    0x8(%ebp),%eax
  80305a:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803061:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  803066:	8b 45 08             	mov    0x8(%ebp),%eax
  803069:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803070:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803075:	74 1d                	je     803094 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803077:	8b 45 08             	mov    0x8(%ebp),%eax
  80307a:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803081:	8b 55 08             	mov    0x8(%ebp),%edx
  803084:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  80308b:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  803092:	eb 0f                	jmp    8030a3 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803094:	8b 45 08             	mov    0x8(%ebp),%eax
  803097:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80309e:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  8030a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a6:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  8030ad:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8030b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b4:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  8030bb:	00 00 00 a0 
}
  8030bf:	90                   	nop
  8030c0:	5d                   	pop    %ebp
  8030c1:	c3                   	ret    

008030c2 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8030c2:	55                   	push   %ebp
  8030c3:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8030c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8030cb:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  8030d2:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8030d9:	75 1a                	jne    8030f5 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8030db:	8b 15 08 60 80 00    	mov    0x806008,%edx
  8030e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030e4:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  8030eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030ee:	a3 08 60 80 00       	mov    %eax,0x806008
  8030f3:	eb 21                	jmp    803116 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8030f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f8:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  8030ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  803102:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  803109:	8b 45 08             	mov    0x8(%ebp),%eax
  80310c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80310f:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  803116:	8b 45 0c             	mov    0xc(%ebp),%eax
  803119:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803120:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803125:	74 16                	je     80313d <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803127:	8b 45 0c             	mov    0xc(%ebp),%eax
  80312a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803131:	8b 55 0c             	mov    0xc(%ebp),%edx
  803134:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80313b:	eb 08                	jmp    803145 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80313d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803140:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  803145:	90                   	nop
  803146:	5d                   	pop    %ebp
  803147:	c3                   	ret    

00803148 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803148:	55                   	push   %ebp
  803149:	89 e5                	mov    %esp,%ebp
  80314b:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80314e:	83 ec 0c             	sub    $0xc,%esp
  803151:	68 00 10 00 00       	push   $0x1000
  803156:	e8 6a 00 00 00       	call   8031c5 <malloc>
  80315b:	83 c4 10             	add    $0x10,%esp
  80315e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803161:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803165:	75 07                	jne    80316e <create_buddy_space+0x26>
  803167:	b8 00 00 00 00       	mov    $0x0,%eax
  80316c:	eb 22                	jmp    803190 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80316e:	83 ec 0c             	sub    $0xc,%esp
  803171:	ff 75 f4             	pushl  -0xc(%ebp)
  803174:	e8 7e fe ff ff       	call   802ff7 <ugetindex>
  803179:	83 c4 10             	add    $0x10,%esp
  80317c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80317f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803182:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  803189:	01 00 00 00 
	return va;
  80318d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803190:	c9                   	leave  
  803191:	c3                   	ret    

00803192 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803192:	55                   	push   %ebp
  803193:	89 e5                	mov    %esp,%ebp
  803195:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803198:	ff 75 08             	pushl  0x8(%ebp)
  80319b:	e8 57 fe ff ff       	call   802ff7 <ugetindex>
  8031a0:	83 c4 04             	add    $0x4,%esp
  8031a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8031a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a9:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  8031b0:	00 00 00 00 
	free(va);
  8031b4:	83 ec 0c             	sub    $0xc,%esp
  8031b7:	ff 75 08             	pushl  0x8(%ebp)
  8031ba:	e8 4c 02 00 00       	call   80340b <free>
  8031bf:	83 c4 10             	add    $0x10,%esp
}
  8031c2:	90                   	nop
  8031c3:	c9                   	leave  
  8031c4:	c3                   	ret    

008031c5 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8031c5:	55                   	push   %ebp
  8031c6:	89 e5                	mov    %esp,%ebp
  8031c8:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8031cb:	e8 e8 fd ff ff       	call   802fb8 <uheap_init>
	if (size == 0) return NULL ;
  8031d0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031d4:	75 0a                	jne    8031e0 <malloc+0x1b>
  8031d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8031db:	e9 29 02 00 00       	jmp    803409 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8031e0:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8031e7:	77 13                	ja     8031fc <malloc+0x37>
  8031e9:	83 ec 0c             	sub    $0xc,%esp
  8031ec:	ff 75 08             	pushl  0x8(%ebp)
  8031ef:	e8 ca 0b 00 00       	call   803dbe <alloc_block>
  8031f4:	83 c4 10             	add    $0x10,%esp
  8031f7:	e9 0d 02 00 00       	jmp    803409 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8031fc:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803203:	76 0a                	jbe    80320f <malloc+0x4a>
  803205:	b8 00 00 00 00       	mov    $0x0,%eax
  80320a:	e9 fa 01 00 00       	jmp    803409 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80320f:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  803216:	8b 55 08             	mov    0x8(%ebp),%edx
  803219:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80321c:	01 d0                	add    %edx,%eax
  80321e:	48                   	dec    %eax
  80321f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803222:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803225:	ba 00 00 00 00       	mov    $0x0,%edx
  80322a:	f7 75 ec             	divl   -0x14(%ebp)
  80322d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803230:	29 d0                	sub    %edx,%eax
  803232:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  803235:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80323c:	a1 08 60 80 00       	mov    0x806008,%eax
  803241:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803244:	eb 4b                	jmp    803291 <malloc+0xcc>
	{
		if(usz[cur] == size){
  803246:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803249:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803250:	3b 45 08             	cmp    0x8(%ebp),%eax
  803253:	75 08                	jne    80325d <malloc+0x98>
			mx = cur;
  803255:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803258:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80325b:	eb 3d                	jmp    80329a <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80325d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803264:	74 18                	je     80327e <malloc+0xb9>
  803266:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803269:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803270:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803273:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80327a:	39 c2                	cmp    %eax,%edx
  80327c:	73 06                	jae    803284 <malloc+0xbf>
  80327e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803281:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803284:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803287:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80328e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803291:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803298:	75 ac                	jne    803246 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80329a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8032a1:	0f 84 a3 00 00 00    	je     80334a <malloc+0x185>
  8032a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032aa:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032b1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032b4:	0f 86 90 00 00 00    	jbe    80334a <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8032ba:	83 ec 0c             	sub    $0xc,%esp
  8032bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8032c0:	e8 51 fd ff ff       	call   803016 <ugetaddr>
  8032c5:	83 c4 10             	add    $0x10,%esp
  8032c8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8032cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ce:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032d5:	2b 45 08             	sub    0x8(%ebp),%eax
  8032d8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8032db:	8b 45 08             	mov    0x8(%ebp),%eax
  8032de:	c1 e8 0c             	shr    $0xc,%eax
  8032e1:	89 c2                	mov    %eax,%edx
  8032e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e6:	01 d0                	add    %edx,%eax
  8032e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8032eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ee:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8032f5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8032f8:	83 ec 0c             	sub    $0xc,%esp
  8032fb:	ff 75 f0             	pushl  -0x10(%ebp)
  8032fe:	e8 23 fd ff ff       	call   803026 <uremgap>
  803303:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803306:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803309:	8b 55 08             	mov    0x8(%ebp),%edx
  80330c:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  803313:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803316:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803319:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803320:	83 ec 08             	sub    $0x8,%esp
  803323:	ff 75 dc             	pushl  -0x24(%ebp)
  803326:	ff 75 d8             	pushl  -0x28(%ebp)
  803329:	e8 94 fd ff ff       	call   8030c2 <uaddgap>
  80332e:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803331:	83 ec 08             	sub    $0x8,%esp
  803334:	ff 75 08             	pushl  0x8(%ebp)
  803337:	ff 75 e4             	pushl  -0x1c(%ebp)
  80333a:	e8 a9 09 00 00       	call   803ce8 <sys_allocate_user_mem>
  80333f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803342:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803345:	e9 bf 00 00 00       	jmp    803409 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80334a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803351:	74 51                	je     8033a4 <malloc+0x1df>
  803353:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803356:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80335d:	3b 45 08             	cmp    0x8(%ebp),%eax
  803360:	75 42                	jne    8033a4 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803362:	83 ec 0c             	sub    $0xc,%esp
  803365:	ff 75 f0             	pushl  -0x10(%ebp)
  803368:	e8 a9 fc ff ff       	call   803016 <ugetaddr>
  80336d:	83 c4 10             	add    $0x10,%esp
  803370:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803373:	83 ec 0c             	sub    $0xc,%esp
  803376:	ff 75 f0             	pushl  -0x10(%ebp)
  803379:	e8 a8 fc ff ff       	call   803026 <uremgap>
  80337e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803381:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803384:	8b 55 08             	mov    0x8(%ebp),%edx
  803387:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80338e:	83 ec 08             	sub    $0x8,%esp
  803391:	ff 75 08             	pushl  0x8(%ebp)
  803394:	ff 75 d4             	pushl  -0x2c(%ebp)
  803397:	e8 4c 09 00 00       	call   803ce8 <sys_allocate_user_mem>
  80339c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80339f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033a2:	eb 65                	jmp    803409 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8033a4:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8033a9:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8033ae:	29 c2                	sub    %eax,%edx
  8033b0:	89 d0                	mov    %edx,%eax
  8033b2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033b5:	73 07                	jae    8033be <malloc+0x1f9>
  8033b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8033bc:	eb 4b                	jmp    803409 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8033be:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8033c3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8033c6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033c9:	83 ec 0c             	sub    $0xc,%esp
  8033cc:	50                   	push   %eax
  8033cd:	e8 25 fc ff ff       	call   802ff7 <ugetindex>
  8033d2:	83 c4 10             	add    $0x10,%esp
  8033d5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8033d8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033db:	8b 55 08             	mov    0x8(%ebp),%edx
  8033de:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8033e5:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8033eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8033ee:	01 d0                	add    %edx,%eax
  8033f0:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8033f5:	83 ec 08             	sub    $0x8,%esp
  8033f8:	ff 75 08             	pushl  0x8(%ebp)
  8033fb:	ff 75 d0             	pushl  -0x30(%ebp)
  8033fe:	e8 e5 08 00 00       	call   803ce8 <sys_allocate_user_mem>
  803403:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803406:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803409:	c9                   	leave  
  80340a:	c3                   	ret    

0080340b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80340b:	55                   	push   %ebp
  80340c:	89 e5                	mov    %esp,%ebp
  80340e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803411:	8b 45 08             	mov    0x8(%ebp),%eax
  803414:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803417:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80341a:	85 c0                	test   %eax,%eax
  80341c:	0f 89 fd 01 00 00    	jns    80361f <free+0x214>
  803422:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803427:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80342a:	0f 83 ef 01 00 00    	jae    80361f <free+0x214>
  803430:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803434:	0f 84 e5 01 00 00    	je     80361f <free+0x214>
	uint32 index = ugetindex((void*)va);
  80343a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80343d:	50                   	push   %eax
  80343e:	e8 b4 fb ff ff       	call   802ff7 <ugetindex>
  803443:	83 c4 04             	add    $0x4,%esp
  803446:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803449:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80344c:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803453:	85 c0                	test   %eax,%eax
  803455:	74 13                	je     80346a <free+0x5f>
		free_block(virtual_address);
  803457:	83 ec 0c             	sub    $0xc,%esp
  80345a:	ff 75 08             	pushl  0x8(%ebp)
  80345d:	e8 12 0e 00 00       	call   804274 <free_block>
  803462:	83 c4 10             	add    $0x10,%esp
		return;
  803465:	e9 b9 01 00 00       	jmp    803623 <free+0x218>
	}
	uint32 size = usz[index];
  80346a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80346d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803474:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803477:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80347a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80347d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803484:	a1 08 60 80 00       	mov    0x806008,%eax
  803489:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80348c:	eb 1b                	jmp    8034a9 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80348e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803491:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803494:	73 1e                	jae    8034b4 <free+0xa9>
  803496:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803499:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80349c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80349f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8034a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8034a9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8034b0:	75 dc                	jne    80348e <free+0x83>
  8034b2:	eb 01                	jmp    8034b5 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8034b4:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8034b5:	83 ec 08             	sub    $0x8,%esp
  8034b8:	ff 75 e0             	pushl  -0x20(%ebp)
  8034bb:	ff 75 f0             	pushl  -0x10(%ebp)
  8034be:	e8 ff fb ff ff       	call   8030c2 <uaddgap>
  8034c3:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8034c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034c9:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8034d0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8034d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034d6:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8034dd:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8034e0:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8034e7:	74 55                	je     80353e <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8034e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034ec:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8034f3:	c1 e8 0c             	shr    $0xc,%eax
  8034f6:	89 c2                	mov    %eax,%edx
  8034f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034fb:	01 d0                	add    %edx,%eax
  8034fd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803500:	75 3c                	jne    80353e <free+0x133>
			usz[cur] += usz[nxt];
  803502:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803505:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80350c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80350f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803516:	01 c2                	add    %eax,%edx
  803518:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80351b:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803522:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803525:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80352c:	00 00 00 00 
			uremgap(nxt);
  803530:	83 ec 0c             	sub    $0xc,%esp
  803533:	ff 75 dc             	pushl  -0x24(%ebp)
  803536:	e8 eb fa ff ff       	call   803026 <uremgap>
  80353b:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80353e:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803545:	74 5b                	je     8035a2 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803547:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80354a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803551:	c1 e8 0c             	shr    $0xc,%eax
  803554:	89 c2                	mov    %eax,%edx
  803556:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803559:	01 d0                	add    %edx,%eax
  80355b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80355e:	75 42                	jne    8035a2 <free+0x197>
			usz[prv] += usz[cur];
  803560:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803563:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80356a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80356d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803574:	01 c2                	add    %eax,%edx
  803576:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803579:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803580:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803583:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80358a:	00 00 00 00 
			uremgap(cur);
  80358e:	83 ec 0c             	sub    $0xc,%esp
  803591:	ff 75 e0             	pushl  -0x20(%ebp)
  803594:	e8 8d fa ff ff       	call   803026 <uremgap>
  803599:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80359c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80359f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8035a2:	83 ec 08             	sub    $0x8,%esp
  8035a5:	ff 75 e4             	pushl  -0x1c(%ebp)
  8035a8:	ff 75 ec             	pushl  -0x14(%ebp)
  8035ab:	e8 1c 07 00 00       	call   803ccc <sys_free_user_mem>
  8035b0:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8035b3:	eb 5c                	jmp    803611 <free+0x206>
		uint32 tmp = ULastGap;
  8035b5:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8035ba:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8035bd:	83 ec 0c             	sub    $0xc,%esp
  8035c0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035c3:	e8 4e fa ff ff       	call   803016 <ugetaddr>
  8035c8:	83 c4 10             	add    $0x10,%esp
  8035cb:	89 c2                	mov    %eax,%edx
  8035cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035d0:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8035d7:	01 c2                	add    %eax,%edx
  8035d9:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8035de:	39 c2                	cmp    %eax,%edx
  8035e0:	75 40                	jne    803622 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8035e2:	83 ec 0c             	sub    $0xc,%esp
  8035e5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035e8:	e8 29 fa ff ff       	call   803016 <ugetaddr>
  8035ed:	83 c4 10             	add    $0x10,%esp
  8035f0:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8035f5:	83 ec 0c             	sub    $0xc,%esp
  8035f8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035fb:	e8 26 fa ff ff       	call   803026 <uremgap>
  803600:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803603:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803606:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80360d:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803611:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803616:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80361b:	75 98                	jne    8035b5 <free+0x1aa>
  80361d:	eb 04                	jmp    803623 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80361f:	90                   	nop
  803620:	eb 01                	jmp    803623 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803622:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803623:	c9                   	leave  
  803624:	c3                   	ret    

00803625 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803625:	55                   	push   %ebp
  803626:	89 e5                	mov    %esp,%ebp
  803628:	83 ec 38             	sub    $0x38,%esp
  80362b:	8b 45 10             	mov    0x10(%ebp),%eax
  80362e:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803631:	e8 82 f9 ff ff       	call   802fb8 <uheap_init>
	if (size == 0) return NULL ;
  803636:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80363a:	75 0a                	jne    803646 <smalloc+0x21>
  80363c:	b8 00 00 00 00       	mov    $0x0,%eax
  803641:	e9 87 00 00 00       	jmp    8036cd <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803646:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80364d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803650:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803653:	01 d0                	add    %edx,%eax
  803655:	48                   	dec    %eax
  803656:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803659:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80365c:	ba 00 00 00 00       	mov    $0x0,%edx
  803661:	f7 75 f4             	divl   -0xc(%ebp)
  803664:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803667:	29 d0                	sub    %edx,%eax
  803669:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80366c:	83 ec 0c             	sub    $0xc,%esp
  80366f:	ff 75 ec             	pushl  -0x14(%ebp)
  803672:	e8 4e fb ff ff       	call   8031c5 <malloc>
  803677:	83 c4 10             	add    $0x10,%esp
  80367a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80367d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803681:	75 07                	jne    80368a <smalloc+0x65>
  803683:	b8 00 00 00 00       	mov    $0x0,%eax
  803688:	eb 43                	jmp    8036cd <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80368a:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80368e:	ff 75 e8             	pushl  -0x18(%ebp)
  803691:	50                   	push   %eax
  803692:	ff 75 0c             	pushl  0xc(%ebp)
  803695:	ff 75 08             	pushl  0x8(%ebp)
  803698:	e8 eb 02 00 00       	call   803988 <sys_create_shared_object>
  80369d:	83 c4 10             	add    $0x10,%esp
  8036a0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8036a3:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8036a7:	74 0c                	je     8036b5 <smalloc+0x90>
  8036a9:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8036ad:	74 06                	je     8036b5 <smalloc+0x90>
  8036af:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8036b3:	75 15                	jne    8036ca <smalloc+0xa5>
		free(va);
  8036b5:	83 ec 0c             	sub    $0xc,%esp
  8036b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8036bb:	e8 4b fd ff ff       	call   80340b <free>
  8036c0:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8036c3:	b8 00 00 00 00       	mov    $0x0,%eax
  8036c8:	eb 03                	jmp    8036cd <smalloc+0xa8>
	}
	return va;
  8036ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8036cd:	c9                   	leave  
  8036ce:	c3                   	ret    

008036cf <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8036cf:	55                   	push   %ebp
  8036d0:	89 e5                	mov    %esp,%ebp
  8036d2:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8036d5:	e8 de f8 ff ff       	call   802fb8 <uheap_init>
	//==============================================================
	int size = 0;
  8036da:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8036e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8036e4:	83 ec 04             	sub    $0x4,%esp
  8036e7:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8036ea:	52                   	push   %edx
  8036eb:	ff 75 0c             	pushl  0xc(%ebp)
  8036ee:	50                   	push   %eax
  8036ef:	e8 be 02 00 00       	call   8039b2 <sys_get_share_info>
  8036f4:	83 c4 10             	add    $0x10,%esp
  8036f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8036fa:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8036fe:	75 07                	jne    803707 <sget+0x38>
  803700:	b8 00 00 00 00       	mov    $0x0,%eax
  803705:	eb 6b                	jmp    803772 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  803707:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80370e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803711:	89 c2                	mov    %eax,%edx
  803713:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803716:	01 d0                	add    %edx,%eax
  803718:	48                   	dec    %eax
  803719:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80371c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80371f:	ba 00 00 00 00       	mov    $0x0,%edx
  803724:	f7 75 f0             	divl   -0x10(%ebp)
  803727:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80372a:	29 d0                	sub    %edx,%eax
  80372c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80372f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803732:	83 ec 0c             	sub    $0xc,%esp
  803735:	50                   	push   %eax
  803736:	e8 8a fa ff ff       	call   8031c5 <malloc>
  80373b:	83 c4 10             	add    $0x10,%esp
  80373e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803741:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803745:	75 07                	jne    80374e <sget+0x7f>
  803747:	b8 00 00 00 00       	mov    $0x0,%eax
  80374c:	eb 24                	jmp    803772 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80374e:	83 ec 08             	sub    $0x8,%esp
  803751:	ff 75 e8             	pushl  -0x18(%ebp)
  803754:	ff 75 f4             	pushl  -0xc(%ebp)
  803757:	e8 74 02 00 00       	call   8039d0 <sys_get_shared_object>
  80375c:	83 c4 10             	add    $0x10,%esp
  80375f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803762:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803766:	75 05                	jne    80376d <sget+0x9e>
  803768:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80376b:	eb 05                	jmp    803772 <sget+0xa3>
	else return NULL;
  80376d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803772:	c9                   	leave  
  803773:	c3                   	ret    

00803774 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803774:	55                   	push   %ebp
  803775:	89 e5                	mov    %esp,%ebp
  803777:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80377a:	83 ec 04             	sub    $0x4,%esp
  80377d:	68 88 5c 80 00       	push   $0x805c88
  803782:	68 0b 01 00 00       	push   $0x10b
  803787:	68 ac 5c 80 00       	push   $0x805cac
  80378c:	e8 74 e6 ff ff       	call   801e05 <_panic>

00803791 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803791:	55                   	push   %ebp
  803792:	89 e5                	mov    %esp,%ebp
  803794:	57                   	push   %edi
  803795:	56                   	push   %esi
  803796:	53                   	push   %ebx
  803797:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80379a:	8b 45 08             	mov    0x8(%ebp),%eax
  80379d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037a0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8037a3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8037a6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8037a9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8037ac:	cd 30                	int    $0x30
  8037ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8037b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8037b4:	83 c4 10             	add    $0x10,%esp
  8037b7:	5b                   	pop    %ebx
  8037b8:	5e                   	pop    %esi
  8037b9:	5f                   	pop    %edi
  8037ba:	5d                   	pop    %ebp
  8037bb:	c3                   	ret    

008037bc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8037bc:	55                   	push   %ebp
  8037bd:	89 e5                	mov    %esp,%ebp
  8037bf:	83 ec 04             	sub    $0x4,%esp
  8037c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8037c5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8037c8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8037cb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8037cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8037d2:	6a 00                	push   $0x0
  8037d4:	51                   	push   %ecx
  8037d5:	52                   	push   %edx
  8037d6:	ff 75 0c             	pushl  0xc(%ebp)
  8037d9:	50                   	push   %eax
  8037da:	6a 00                	push   $0x0
  8037dc:	e8 b0 ff ff ff       	call   803791 <syscall>
  8037e1:	83 c4 18             	add    $0x18,%esp
}
  8037e4:	90                   	nop
  8037e5:	c9                   	leave  
  8037e6:	c3                   	ret    

008037e7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8037e7:	55                   	push   %ebp
  8037e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8037ea:	6a 00                	push   $0x0
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	6a 00                	push   $0x0
  8037f2:	6a 00                	push   $0x0
  8037f4:	6a 02                	push   $0x2
  8037f6:	e8 96 ff ff ff       	call   803791 <syscall>
  8037fb:	83 c4 18             	add    $0x18,%esp
}
  8037fe:	c9                   	leave  
  8037ff:	c3                   	ret    

00803800 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803800:	55                   	push   %ebp
  803801:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803803:	6a 00                	push   $0x0
  803805:	6a 00                	push   $0x0
  803807:	6a 00                	push   $0x0
  803809:	6a 00                	push   $0x0
  80380b:	6a 00                	push   $0x0
  80380d:	6a 03                	push   $0x3
  80380f:	e8 7d ff ff ff       	call   803791 <syscall>
  803814:	83 c4 18             	add    $0x18,%esp
}
  803817:	90                   	nop
  803818:	c9                   	leave  
  803819:	c3                   	ret    

0080381a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80381a:	55                   	push   %ebp
  80381b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80381d:	6a 00                	push   $0x0
  80381f:	6a 00                	push   $0x0
  803821:	6a 00                	push   $0x0
  803823:	6a 00                	push   $0x0
  803825:	6a 00                	push   $0x0
  803827:	6a 04                	push   $0x4
  803829:	e8 63 ff ff ff       	call   803791 <syscall>
  80382e:	83 c4 18             	add    $0x18,%esp
}
  803831:	90                   	nop
  803832:	c9                   	leave  
  803833:	c3                   	ret    

00803834 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803834:	55                   	push   %ebp
  803835:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803837:	8b 55 0c             	mov    0xc(%ebp),%edx
  80383a:	8b 45 08             	mov    0x8(%ebp),%eax
  80383d:	6a 00                	push   $0x0
  80383f:	6a 00                	push   $0x0
  803841:	6a 00                	push   $0x0
  803843:	52                   	push   %edx
  803844:	50                   	push   %eax
  803845:	6a 08                	push   $0x8
  803847:	e8 45 ff ff ff       	call   803791 <syscall>
  80384c:	83 c4 18             	add    $0x18,%esp
}
  80384f:	c9                   	leave  
  803850:	c3                   	ret    

00803851 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803851:	55                   	push   %ebp
  803852:	89 e5                	mov    %esp,%ebp
  803854:	56                   	push   %esi
  803855:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803856:	8b 75 18             	mov    0x18(%ebp),%esi
  803859:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80385c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80385f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803862:	8b 45 08             	mov    0x8(%ebp),%eax
  803865:	56                   	push   %esi
  803866:	53                   	push   %ebx
  803867:	51                   	push   %ecx
  803868:	52                   	push   %edx
  803869:	50                   	push   %eax
  80386a:	6a 09                	push   $0x9
  80386c:	e8 20 ff ff ff       	call   803791 <syscall>
  803871:	83 c4 18             	add    $0x18,%esp
}
  803874:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803877:	5b                   	pop    %ebx
  803878:	5e                   	pop    %esi
  803879:	5d                   	pop    %ebp
  80387a:	c3                   	ret    

0080387b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80387b:	55                   	push   %ebp
  80387c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80387e:	6a 00                	push   $0x0
  803880:	6a 00                	push   $0x0
  803882:	6a 00                	push   $0x0
  803884:	6a 00                	push   $0x0
  803886:	ff 75 08             	pushl  0x8(%ebp)
  803889:	6a 0a                	push   $0xa
  80388b:	e8 01 ff ff ff       	call   803791 <syscall>
  803890:	83 c4 18             	add    $0x18,%esp
}
  803893:	c9                   	leave  
  803894:	c3                   	ret    

00803895 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803895:	55                   	push   %ebp
  803896:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 00                	push   $0x0
  80389e:	ff 75 0c             	pushl  0xc(%ebp)
  8038a1:	ff 75 08             	pushl  0x8(%ebp)
  8038a4:	6a 0b                	push   $0xb
  8038a6:	e8 e6 fe ff ff       	call   803791 <syscall>
  8038ab:	83 c4 18             	add    $0x18,%esp
}
  8038ae:	c9                   	leave  
  8038af:	c3                   	ret    

008038b0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8038b0:	55                   	push   %ebp
  8038b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8038b3:	6a 00                	push   $0x0
  8038b5:	6a 00                	push   $0x0
  8038b7:	6a 00                	push   $0x0
  8038b9:	6a 00                	push   $0x0
  8038bb:	6a 00                	push   $0x0
  8038bd:	6a 0c                	push   $0xc
  8038bf:	e8 cd fe ff ff       	call   803791 <syscall>
  8038c4:	83 c4 18             	add    $0x18,%esp
}
  8038c7:	c9                   	leave  
  8038c8:	c3                   	ret    

008038c9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8038c9:	55                   	push   %ebp
  8038ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8038cc:	6a 00                	push   $0x0
  8038ce:	6a 00                	push   $0x0
  8038d0:	6a 00                	push   $0x0
  8038d2:	6a 00                	push   $0x0
  8038d4:	6a 00                	push   $0x0
  8038d6:	6a 0d                	push   $0xd
  8038d8:	e8 b4 fe ff ff       	call   803791 <syscall>
  8038dd:	83 c4 18             	add    $0x18,%esp
}
  8038e0:	c9                   	leave  
  8038e1:	c3                   	ret    

008038e2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8038e2:	55                   	push   %ebp
  8038e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8038e5:	6a 00                	push   $0x0
  8038e7:	6a 00                	push   $0x0
  8038e9:	6a 00                	push   $0x0
  8038eb:	6a 00                	push   $0x0
  8038ed:	6a 00                	push   $0x0
  8038ef:	6a 0e                	push   $0xe
  8038f1:	e8 9b fe ff ff       	call   803791 <syscall>
  8038f6:	83 c4 18             	add    $0x18,%esp
}
  8038f9:	c9                   	leave  
  8038fa:	c3                   	ret    

008038fb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8038fb:	55                   	push   %ebp
  8038fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8038fe:	6a 00                	push   $0x0
  803900:	6a 00                	push   $0x0
  803902:	6a 00                	push   $0x0
  803904:	6a 00                	push   $0x0
  803906:	6a 00                	push   $0x0
  803908:	6a 0f                	push   $0xf
  80390a:	e8 82 fe ff ff       	call   803791 <syscall>
  80390f:	83 c4 18             	add    $0x18,%esp
}
  803912:	c9                   	leave  
  803913:	c3                   	ret    

00803914 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803914:	55                   	push   %ebp
  803915:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803917:	6a 00                	push   $0x0
  803919:	6a 00                	push   $0x0
  80391b:	6a 00                	push   $0x0
  80391d:	6a 00                	push   $0x0
  80391f:	ff 75 08             	pushl  0x8(%ebp)
  803922:	6a 10                	push   $0x10
  803924:	e8 68 fe ff ff       	call   803791 <syscall>
  803929:	83 c4 18             	add    $0x18,%esp
}
  80392c:	c9                   	leave  
  80392d:	c3                   	ret    

0080392e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80392e:	55                   	push   %ebp
  80392f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803931:	6a 00                	push   $0x0
  803933:	6a 00                	push   $0x0
  803935:	6a 00                	push   $0x0
  803937:	6a 00                	push   $0x0
  803939:	6a 00                	push   $0x0
  80393b:	6a 11                	push   $0x11
  80393d:	e8 4f fe ff ff       	call   803791 <syscall>
  803942:	83 c4 18             	add    $0x18,%esp
}
  803945:	90                   	nop
  803946:	c9                   	leave  
  803947:	c3                   	ret    

00803948 <sys_cputc>:

void
sys_cputc(const char c)
{
  803948:	55                   	push   %ebp
  803949:	89 e5                	mov    %esp,%ebp
  80394b:	83 ec 04             	sub    $0x4,%esp
  80394e:	8b 45 08             	mov    0x8(%ebp),%eax
  803951:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803954:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803958:	6a 00                	push   $0x0
  80395a:	6a 00                	push   $0x0
  80395c:	6a 00                	push   $0x0
  80395e:	6a 00                	push   $0x0
  803960:	50                   	push   %eax
  803961:	6a 01                	push   $0x1
  803963:	e8 29 fe ff ff       	call   803791 <syscall>
  803968:	83 c4 18             	add    $0x18,%esp
}
  80396b:	90                   	nop
  80396c:	c9                   	leave  
  80396d:	c3                   	ret    

0080396e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80396e:	55                   	push   %ebp
  80396f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803971:	6a 00                	push   $0x0
  803973:	6a 00                	push   $0x0
  803975:	6a 00                	push   $0x0
  803977:	6a 00                	push   $0x0
  803979:	6a 00                	push   $0x0
  80397b:	6a 14                	push   $0x14
  80397d:	e8 0f fe ff ff       	call   803791 <syscall>
  803982:	83 c4 18             	add    $0x18,%esp
}
  803985:	90                   	nop
  803986:	c9                   	leave  
  803987:	c3                   	ret    

00803988 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803988:	55                   	push   %ebp
  803989:	89 e5                	mov    %esp,%ebp
  80398b:	83 ec 04             	sub    $0x4,%esp
  80398e:	8b 45 10             	mov    0x10(%ebp),%eax
  803991:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803994:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803997:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80399b:	8b 45 08             	mov    0x8(%ebp),%eax
  80399e:	6a 00                	push   $0x0
  8039a0:	51                   	push   %ecx
  8039a1:	52                   	push   %edx
  8039a2:	ff 75 0c             	pushl  0xc(%ebp)
  8039a5:	50                   	push   %eax
  8039a6:	6a 15                	push   $0x15
  8039a8:	e8 e4 fd ff ff       	call   803791 <syscall>
  8039ad:	83 c4 18             	add    $0x18,%esp
}
  8039b0:	c9                   	leave  
  8039b1:	c3                   	ret    

008039b2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8039b2:	55                   	push   %ebp
  8039b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8039b5:	8b 55 10             	mov    0x10(%ebp),%edx
  8039b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8039bb:	6a 00                	push   $0x0
  8039bd:	6a 00                	push   $0x0
  8039bf:	52                   	push   %edx
  8039c0:	50                   	push   %eax
  8039c1:	ff 75 08             	pushl  0x8(%ebp)
  8039c4:	6a 16                	push   $0x16
  8039c6:	e8 c6 fd ff ff       	call   803791 <syscall>
  8039cb:	83 c4 18             	add    $0x18,%esp
}
  8039ce:	c9                   	leave  
  8039cf:	c3                   	ret    

008039d0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8039d0:	55                   	push   %ebp
  8039d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d9:	6a 00                	push   $0x0
  8039db:	6a 00                	push   $0x0
  8039dd:	6a 00                	push   $0x0
  8039df:	52                   	push   %edx
  8039e0:	50                   	push   %eax
  8039e1:	6a 17                	push   $0x17
  8039e3:	e8 a9 fd ff ff       	call   803791 <syscall>
  8039e8:	83 c4 18             	add    $0x18,%esp
}
  8039eb:	c9                   	leave  
  8039ec:	c3                   	ret    

008039ed <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8039ed:	55                   	push   %ebp
  8039ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f6:	6a 00                	push   $0x0
  8039f8:	6a 00                	push   $0x0
  8039fa:	6a 00                	push   $0x0
  8039fc:	52                   	push   %edx
  8039fd:	50                   	push   %eax
  8039fe:	6a 18                	push   $0x18
  803a00:	e8 8c fd ff ff       	call   803791 <syscall>
  803a05:	83 c4 18             	add    $0x18,%esp
}
  803a08:	c9                   	leave  
  803a09:	c3                   	ret    

00803a0a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803a0a:	55                   	push   %ebp
  803a0b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803a0d:	8b 45 08             	mov    0x8(%ebp),%eax
  803a10:	6a 00                	push   $0x0
  803a12:	ff 75 14             	pushl  0x14(%ebp)
  803a15:	ff 75 10             	pushl  0x10(%ebp)
  803a18:	ff 75 0c             	pushl  0xc(%ebp)
  803a1b:	50                   	push   %eax
  803a1c:	6a 19                	push   $0x19
  803a1e:	e8 6e fd ff ff       	call   803791 <syscall>
  803a23:	83 c4 18             	add    $0x18,%esp
}
  803a26:	c9                   	leave  
  803a27:	c3                   	ret    

00803a28 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803a28:	55                   	push   %ebp
  803a29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2e:	6a 00                	push   $0x0
  803a30:	6a 00                	push   $0x0
  803a32:	6a 00                	push   $0x0
  803a34:	6a 00                	push   $0x0
  803a36:	50                   	push   %eax
  803a37:	6a 1a                	push   $0x1a
  803a39:	e8 53 fd ff ff       	call   803791 <syscall>
  803a3e:	83 c4 18             	add    $0x18,%esp
}
  803a41:	90                   	nop
  803a42:	c9                   	leave  
  803a43:	c3                   	ret    

00803a44 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803a44:	55                   	push   %ebp
  803a45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803a47:	8b 45 08             	mov    0x8(%ebp),%eax
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	6a 00                	push   $0x0
  803a50:	6a 00                	push   $0x0
  803a52:	50                   	push   %eax
  803a53:	6a 1b                	push   $0x1b
  803a55:	e8 37 fd ff ff       	call   803791 <syscall>
  803a5a:	83 c4 18             	add    $0x18,%esp
}
  803a5d:	c9                   	leave  
  803a5e:	c3                   	ret    

00803a5f <sys_getenvid>:

int32 sys_getenvid(void)
{
  803a5f:	55                   	push   %ebp
  803a60:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803a62:	6a 00                	push   $0x0
  803a64:	6a 00                	push   $0x0
  803a66:	6a 00                	push   $0x0
  803a68:	6a 00                	push   $0x0
  803a6a:	6a 00                	push   $0x0
  803a6c:	6a 05                	push   $0x5
  803a6e:	e8 1e fd ff ff       	call   803791 <syscall>
  803a73:	83 c4 18             	add    $0x18,%esp
}
  803a76:	c9                   	leave  
  803a77:	c3                   	ret    

00803a78 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803a78:	55                   	push   %ebp
  803a79:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803a7b:	6a 00                	push   $0x0
  803a7d:	6a 00                	push   $0x0
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 00                	push   $0x0
  803a83:	6a 00                	push   $0x0
  803a85:	6a 06                	push   $0x6
  803a87:	e8 05 fd ff ff       	call   803791 <syscall>
  803a8c:	83 c4 18             	add    $0x18,%esp
}
  803a8f:	c9                   	leave  
  803a90:	c3                   	ret    

00803a91 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803a91:	55                   	push   %ebp
  803a92:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803a94:	6a 00                	push   $0x0
  803a96:	6a 00                	push   $0x0
  803a98:	6a 00                	push   $0x0
  803a9a:	6a 00                	push   $0x0
  803a9c:	6a 00                	push   $0x0
  803a9e:	6a 07                	push   $0x7
  803aa0:	e8 ec fc ff ff       	call   803791 <syscall>
  803aa5:	83 c4 18             	add    $0x18,%esp
}
  803aa8:	c9                   	leave  
  803aa9:	c3                   	ret    

00803aaa <sys_exit_env>:


void sys_exit_env(void)
{
  803aaa:	55                   	push   %ebp
  803aab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803aad:	6a 00                	push   $0x0
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 00                	push   $0x0
  803ab5:	6a 00                	push   $0x0
  803ab7:	6a 1c                	push   $0x1c
  803ab9:	e8 d3 fc ff ff       	call   803791 <syscall>
  803abe:	83 c4 18             	add    $0x18,%esp
}
  803ac1:	90                   	nop
  803ac2:	c9                   	leave  
  803ac3:	c3                   	ret    

00803ac4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803ac4:	55                   	push   %ebp
  803ac5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803ac7:	6a 00                	push   $0x0
  803ac9:	6a 00                	push   $0x0
  803acb:	ff 75 10             	pushl  0x10(%ebp)
  803ace:	ff 75 0c             	pushl  0xc(%ebp)
  803ad1:	ff 75 08             	pushl  0x8(%ebp)
  803ad4:	6a 13                	push   $0x13
  803ad6:	e8 b6 fc ff ff       	call   803791 <syscall>
  803adb:	83 c4 18             	add    $0x18,%esp
	return ;
  803ade:	90                   	nop
}
  803adf:	c9                   	leave  
  803ae0:	c3                   	ret    

00803ae1 <sys_rcr2>:
uint32 sys_rcr2()
{
  803ae1:	55                   	push   %ebp
  803ae2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803ae4:	6a 00                	push   $0x0
  803ae6:	6a 00                	push   $0x0
  803ae8:	6a 00                	push   $0x0
  803aea:	6a 00                	push   $0x0
  803aec:	6a 00                	push   $0x0
  803aee:	6a 1e                	push   $0x1e
  803af0:	e8 9c fc ff ff       	call   803791 <syscall>
  803af5:	83 c4 18             	add    $0x18,%esp
}
  803af8:	c9                   	leave  
  803af9:	c3                   	ret    

00803afa <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803afa:	55                   	push   %ebp
  803afb:	89 e5                	mov    %esp,%ebp
  803afd:	83 ec 04             	sub    $0x4,%esp
  803b00:	8b 45 08             	mov    0x8(%ebp),%eax
  803b03:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803b06:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803b0a:	6a 00                	push   $0x0
  803b0c:	6a 00                	push   $0x0
  803b0e:	6a 00                	push   $0x0
  803b10:	6a 00                	push   $0x0
  803b12:	50                   	push   %eax
  803b13:	6a 1f                	push   $0x1f
  803b15:	e8 77 fc ff ff       	call   803791 <syscall>
  803b1a:	83 c4 18             	add    $0x18,%esp
	return ;
  803b1d:	90                   	nop
}
  803b1e:	c9                   	leave  
  803b1f:	c3                   	ret    

00803b20 <rsttst>:
void rsttst()
{
  803b20:	55                   	push   %ebp
  803b21:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803b23:	6a 00                	push   $0x0
  803b25:	6a 00                	push   $0x0
  803b27:	6a 00                	push   $0x0
  803b29:	6a 00                	push   $0x0
  803b2b:	6a 00                	push   $0x0
  803b2d:	6a 21                	push   $0x21
  803b2f:	e8 5d fc ff ff       	call   803791 <syscall>
  803b34:	83 c4 18             	add    $0x18,%esp
	return ;
  803b37:	90                   	nop
}
  803b38:	c9                   	leave  
  803b39:	c3                   	ret    

00803b3a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803b3a:	55                   	push   %ebp
  803b3b:	89 e5                	mov    %esp,%ebp
  803b3d:	83 ec 04             	sub    $0x4,%esp
  803b40:	8b 45 14             	mov    0x14(%ebp),%eax
  803b43:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803b46:	8b 55 18             	mov    0x18(%ebp),%edx
  803b49:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b4d:	52                   	push   %edx
  803b4e:	50                   	push   %eax
  803b4f:	ff 75 10             	pushl  0x10(%ebp)
  803b52:	ff 75 0c             	pushl  0xc(%ebp)
  803b55:	ff 75 08             	pushl  0x8(%ebp)
  803b58:	6a 20                	push   $0x20
  803b5a:	e8 32 fc ff ff       	call   803791 <syscall>
  803b5f:	83 c4 18             	add    $0x18,%esp
	return ;
  803b62:	90                   	nop
}
  803b63:	c9                   	leave  
  803b64:	c3                   	ret    

00803b65 <chktst>:
void chktst(uint32 n)
{
  803b65:	55                   	push   %ebp
  803b66:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803b68:	6a 00                	push   $0x0
  803b6a:	6a 00                	push   $0x0
  803b6c:	6a 00                	push   $0x0
  803b6e:	6a 00                	push   $0x0
  803b70:	ff 75 08             	pushl  0x8(%ebp)
  803b73:	6a 22                	push   $0x22
  803b75:	e8 17 fc ff ff       	call   803791 <syscall>
  803b7a:	83 c4 18             	add    $0x18,%esp
	return ;
  803b7d:	90                   	nop
}
  803b7e:	c9                   	leave  
  803b7f:	c3                   	ret    

00803b80 <inctst>:

void inctst()
{
  803b80:	55                   	push   %ebp
  803b81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803b83:	6a 00                	push   $0x0
  803b85:	6a 00                	push   $0x0
  803b87:	6a 00                	push   $0x0
  803b89:	6a 00                	push   $0x0
  803b8b:	6a 00                	push   $0x0
  803b8d:	6a 23                	push   $0x23
  803b8f:	e8 fd fb ff ff       	call   803791 <syscall>
  803b94:	83 c4 18             	add    $0x18,%esp
	return ;
  803b97:	90                   	nop
}
  803b98:	c9                   	leave  
  803b99:	c3                   	ret    

00803b9a <gettst>:
uint32 gettst()
{
  803b9a:	55                   	push   %ebp
  803b9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803b9d:	6a 00                	push   $0x0
  803b9f:	6a 00                	push   $0x0
  803ba1:	6a 00                	push   $0x0
  803ba3:	6a 00                	push   $0x0
  803ba5:	6a 00                	push   $0x0
  803ba7:	6a 24                	push   $0x24
  803ba9:	e8 e3 fb ff ff       	call   803791 <syscall>
  803bae:	83 c4 18             	add    $0x18,%esp
}
  803bb1:	c9                   	leave  
  803bb2:	c3                   	ret    

00803bb3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803bb3:	55                   	push   %ebp
  803bb4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803bb6:	6a 00                	push   $0x0
  803bb8:	6a 00                	push   $0x0
  803bba:	6a 00                	push   $0x0
  803bbc:	6a 00                	push   $0x0
  803bbe:	6a 00                	push   $0x0
  803bc0:	6a 25                	push   $0x25
  803bc2:	e8 ca fb ff ff       	call   803791 <syscall>
  803bc7:	83 c4 18             	add    $0x18,%esp
  803bca:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803bcf:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803bd4:	c9                   	leave  
  803bd5:	c3                   	ret    

00803bd6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803bd6:	55                   	push   %ebp
  803bd7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  803bdc:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803be1:	6a 00                	push   $0x0
  803be3:	6a 00                	push   $0x0
  803be5:	6a 00                	push   $0x0
  803be7:	6a 00                	push   $0x0
  803be9:	ff 75 08             	pushl  0x8(%ebp)
  803bec:	6a 26                	push   $0x26
  803bee:	e8 9e fb ff ff       	call   803791 <syscall>
  803bf3:	83 c4 18             	add    $0x18,%esp
	return ;
  803bf6:	90                   	nop
}
  803bf7:	c9                   	leave  
  803bf8:	c3                   	ret    

00803bf9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803bf9:	55                   	push   %ebp
  803bfa:	89 e5                	mov    %esp,%ebp
  803bfc:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803bfd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803c00:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c03:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c06:	8b 45 08             	mov    0x8(%ebp),%eax
  803c09:	6a 00                	push   $0x0
  803c0b:	53                   	push   %ebx
  803c0c:	51                   	push   %ecx
  803c0d:	52                   	push   %edx
  803c0e:	50                   	push   %eax
  803c0f:	6a 27                	push   $0x27
  803c11:	e8 7b fb ff ff       	call   803791 <syscall>
  803c16:	83 c4 18             	add    $0x18,%esp
}
  803c19:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803c1c:	c9                   	leave  
  803c1d:	c3                   	ret    

00803c1e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803c1e:	55                   	push   %ebp
  803c1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803c21:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c24:	8b 45 08             	mov    0x8(%ebp),%eax
  803c27:	6a 00                	push   $0x0
  803c29:	6a 00                	push   $0x0
  803c2b:	6a 00                	push   $0x0
  803c2d:	52                   	push   %edx
  803c2e:	50                   	push   %eax
  803c2f:	6a 28                	push   $0x28
  803c31:	e8 5b fb ff ff       	call   803791 <syscall>
  803c36:	83 c4 18             	add    $0x18,%esp
}
  803c39:	c9                   	leave  
  803c3a:	c3                   	ret    

00803c3b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803c3b:	55                   	push   %ebp
  803c3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803c3e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c41:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c44:	8b 45 08             	mov    0x8(%ebp),%eax
  803c47:	6a 00                	push   $0x0
  803c49:	51                   	push   %ecx
  803c4a:	ff 75 10             	pushl  0x10(%ebp)
  803c4d:	52                   	push   %edx
  803c4e:	50                   	push   %eax
  803c4f:	6a 29                	push   $0x29
  803c51:	e8 3b fb ff ff       	call   803791 <syscall>
  803c56:	83 c4 18             	add    $0x18,%esp
}
  803c59:	c9                   	leave  
  803c5a:	c3                   	ret    

00803c5b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803c5b:	55                   	push   %ebp
  803c5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803c5e:	6a 00                	push   $0x0
  803c60:	6a 00                	push   $0x0
  803c62:	ff 75 10             	pushl  0x10(%ebp)
  803c65:	ff 75 0c             	pushl  0xc(%ebp)
  803c68:	ff 75 08             	pushl  0x8(%ebp)
  803c6b:	6a 12                	push   $0x12
  803c6d:	e8 1f fb ff ff       	call   803791 <syscall>
  803c72:	83 c4 18             	add    $0x18,%esp
	return ;
  803c75:	90                   	nop
}
  803c76:	c9                   	leave  
  803c77:	c3                   	ret    

00803c78 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803c78:	55                   	push   %ebp
  803c79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803c7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  803c81:	6a 00                	push   $0x0
  803c83:	6a 00                	push   $0x0
  803c85:	6a 00                	push   $0x0
  803c87:	52                   	push   %edx
  803c88:	50                   	push   %eax
  803c89:	6a 2a                	push   $0x2a
  803c8b:	e8 01 fb ff ff       	call   803791 <syscall>
  803c90:	83 c4 18             	add    $0x18,%esp
	return;
  803c93:	90                   	nop
}
  803c94:	c9                   	leave  
  803c95:	c3                   	ret    

00803c96 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803c96:	55                   	push   %ebp
  803c97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803c99:	6a 00                	push   $0x0
  803c9b:	6a 00                	push   $0x0
  803c9d:	6a 00                	push   $0x0
  803c9f:	6a 00                	push   $0x0
  803ca1:	6a 00                	push   $0x0
  803ca3:	6a 2b                	push   $0x2b
  803ca5:	e8 e7 fa ff ff       	call   803791 <syscall>
  803caa:	83 c4 18             	add    $0x18,%esp
}
  803cad:	c9                   	leave  
  803cae:	c3                   	ret    

00803caf <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803caf:	55                   	push   %ebp
  803cb0:	89 e5                	mov    %esp,%ebp
  803cb2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803cb5:	83 ec 04             	sub    $0x4,%esp
  803cb8:	68 b8 5c 80 00       	push   $0x805cb8
  803cbd:	68 0a 01 00 00       	push   $0x10a
  803cc2:	68 c8 5c 80 00       	push   $0x805cc8
  803cc7:	e8 39 e1 ff ff       	call   801e05 <_panic>

00803ccc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803ccc:	55                   	push   %ebp
  803ccd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803ccf:	6a 00                	push   $0x0
  803cd1:	6a 00                	push   $0x0
  803cd3:	6a 00                	push   $0x0
  803cd5:	ff 75 0c             	pushl  0xc(%ebp)
  803cd8:	ff 75 08             	pushl  0x8(%ebp)
  803cdb:	6a 33                	push   $0x33
  803cdd:	e8 af fa ff ff       	call   803791 <syscall>
  803ce2:	83 c4 18             	add    $0x18,%esp
	return;
  803ce5:	90                   	nop
}
  803ce6:	c9                   	leave  
  803ce7:	c3                   	ret    

00803ce8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803ce8:	55                   	push   %ebp
  803ce9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803ceb:	6a 00                	push   $0x0
  803ced:	6a 00                	push   $0x0
  803cef:	6a 00                	push   $0x0
  803cf1:	ff 75 0c             	pushl  0xc(%ebp)
  803cf4:	ff 75 08             	pushl  0x8(%ebp)
  803cf7:	6a 34                	push   $0x34
  803cf9:	e8 93 fa ff ff       	call   803791 <syscall>
  803cfe:	83 c4 18             	add    $0x18,%esp
	return ;
  803d01:	90                   	nop
}
  803d02:	c9                   	leave  
  803d03:	c3                   	ret    

00803d04 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803d04:	55                   	push   %ebp
  803d05:	89 e5                	mov    %esp,%ebp
  803d07:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803d0a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803d11:	eb 36                	jmp    803d49 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803d13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d16:	c1 e0 04             	shl    $0x4,%eax
  803d19:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803d24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d27:	c1 e0 04             	shl    $0x4,%eax
  803d2a:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803d2f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803d35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d38:	c1 e0 04             	shl    $0x4,%eax
  803d3b:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d40:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803d46:	ff 45 fc             	incl   -0x4(%ebp)
  803d49:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803d4d:	7e c4                	jle    803d13 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803d4f:	90                   	nop
  803d50:	c9                   	leave  
  803d51:	c3                   	ret    

00803d52 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803d52:	55                   	push   %ebp
  803d53:	89 e5                	mov    %esp,%ebp
  803d55:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d58:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803d5f:	eb 24                	jmp    803d85 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803d61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d64:	c1 e0 04             	shl    $0x4,%eax
  803d67:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d6c:	8b 00                	mov    (%eax),%eax
  803d6e:	83 ec 04             	sub    $0x4,%esp
  803d71:	50                   	push   %eax
  803d72:	ff 75 f4             	pushl  -0xc(%ebp)
  803d75:	68 d8 5c 80 00       	push   $0x805cd8
  803d7a:	e8 54 e3 ff ff       	call   8020d3 <cprintf>
  803d7f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d82:	ff 45 f4             	incl   -0xc(%ebp)
  803d85:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803d89:	7e d6                	jle    803d61 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803d8b:	90                   	nop
  803d8c:	c9                   	leave  
  803d8d:	c3                   	ret    

00803d8e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803d8e:	55                   	push   %ebp
  803d8f:	89 e5                	mov    %esp,%ebp
  803d91:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803d94:	8b 45 08             	mov    0x8(%ebp),%eax
  803d97:	83 e8 0a             	sub    $0xa,%eax
  803d9a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803d9d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803da0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803da3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803da6:	8a 00                	mov    (%eax),%al
  803da8:	0f b6 c0             	movzbl %al,%eax
  803dab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803dae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803db1:	ba 01 00 00 00       	mov    $0x1,%edx
  803db6:	88 c1                	mov    %al,%cl
  803db8:	d3 e2                	shl    %cl,%edx
  803dba:	89 d0                	mov    %edx,%eax

}
  803dbc:	c9                   	leave  
  803dbd:	c3                   	ret    

00803dbe <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803dbe:	55                   	push   %ebp
  803dbf:	89 e5                	mov    %esp,%ebp
  803dc1:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803dc4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803dc8:	75 0a                	jne    803dd4 <alloc_block+0x16>
  803dca:	b8 00 00 00 00       	mov    $0x0,%eax
  803dcf:	e9 9e 04 00 00       	jmp    804272 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  803dd7:	83 c0 0a             	add    $0xa,%eax
  803dda:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ddd:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803de4:	eb 1e                	jmp    803e04 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803de6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803de9:	ba 01 00 00 00       	mov    $0x1,%edx
  803dee:	88 c1                	mov    %al,%cl
  803df0:	d3 e2                	shl    %cl,%edx
  803df2:	89 d0                	mov    %edx,%eax
  803df4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803df7:	72 08                	jb     803e01 <alloc_block+0x43>
			level=i;
  803df9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803dff:	eb 09                	jmp    803e0a <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803e01:	ff 45 f0             	incl   -0x10(%ebp)
  803e04:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803e08:	7e dc                	jle    803de6 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803e0a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803e11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e14:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803e17:	eb 23                	jmp    803e3c <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803e19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e1c:	c1 e0 04             	shl    $0x4,%eax
  803e1f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e24:	8b 00                	mov    (%eax),%eax
  803e26:	85 c0                	test   %eax,%eax
  803e28:	74 0f                	je     803e39 <alloc_block+0x7b>
			found = 1;
  803e2a:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803e31:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e34:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803e37:	eb 09                	jmp    803e42 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803e39:	ff 45 e4             	incl   -0x1c(%ebp)
  803e3c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803e40:	7e d7                	jle    803e19 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803e42:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803e46:	0f 85 4e 03 00 00    	jne    80419a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803e4c:	e8 f7 f2 ff ff       	call   803148 <create_buddy_space>
  803e51:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803e54:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803e58:	75 0a                	jne    803e64 <alloc_block+0xa6>
  803e5a:	b8 00 00 00 00       	mov    $0x0,%eax
  803e5f:	e9 0e 04 00 00       	jmp    804272 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803e64:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e67:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803e6a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e6d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803e70:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803e73:	05 00 08 00 00       	add    $0x800,%eax
  803e78:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803e7b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803e7e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803e81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e84:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803e88:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e8b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803e8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e91:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803e95:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e98:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803e9b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803e9f:	75 14                	jne    803eb5 <alloc_block+0xf7>
  803ea1:	83 ec 04             	sub    $0x4,%esp
  803ea4:	68 e8 5c 80 00       	push   $0x805ce8
  803ea9:	6a 5a                	push   $0x5a
  803eab:	68 0b 5d 80 00       	push   $0x805d0b
  803eb0:	e8 50 df ff ff       	call   801e05 <_panic>
  803eb5:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803ebb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ebe:	89 50 02             	mov    %edx,0x2(%eax)
  803ec1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ec4:	8b 40 02             	mov    0x2(%eax),%eax
  803ec7:	85 c0                	test   %eax,%eax
  803ec9:	74 0d                	je     803ed8 <alloc_block+0x11a>
  803ecb:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803ed0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803ed3:	89 50 06             	mov    %edx,0x6(%eax)
  803ed6:	eb 08                	jmp    803ee0 <alloc_block+0x122>
  803ed8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803edb:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803ee0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ee3:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803ee8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803eeb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ef2:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803ef7:	40                   	inc    %eax
  803ef8:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803efd:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803f01:	75 14                	jne    803f17 <alloc_block+0x159>
  803f03:	83 ec 04             	sub    $0x4,%esp
  803f06:	68 e8 5c 80 00       	push   $0x805ce8
  803f0b:	6a 5b                	push   $0x5b
  803f0d:	68 0b 5d 80 00       	push   $0x805d0b
  803f12:	e8 ee de ff ff       	call   801e05 <_panic>
  803f17:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803f1d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f20:	89 50 02             	mov    %edx,0x2(%eax)
  803f23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f26:	8b 40 02             	mov    0x2(%eax),%eax
  803f29:	85 c0                	test   %eax,%eax
  803f2b:	74 0d                	je     803f3a <alloc_block+0x17c>
  803f2d:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803f32:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803f35:	89 50 06             	mov    %edx,0x6(%eax)
  803f38:	eb 08                	jmp    803f42 <alloc_block+0x184>
  803f3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f3d:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803f42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f45:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803f4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f4d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f54:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803f59:	40                   	inc    %eax
  803f5a:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803f5f:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803f66:	e9 2f 02 00 00       	jmp    80419a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803f6b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f6e:	c1 e0 04             	shl    $0x4,%eax
  803f71:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f76:	8b 00                	mov    (%eax),%eax
  803f78:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803f7b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f7f:	75 14                	jne    803f95 <alloc_block+0x1d7>
  803f81:	83 ec 04             	sub    $0x4,%esp
  803f84:	68 23 5d 80 00       	push   $0x805d23
  803f89:	6a 62                	push   $0x62
  803f8b:	68 0b 5d 80 00       	push   $0x805d0b
  803f90:	e8 70 de ff ff       	call   801e05 <_panic>
  803f95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f98:	8b 40 02             	mov    0x2(%eax),%eax
  803f9b:	85 c0                	test   %eax,%eax
  803f9d:	74 11                	je     803fb0 <alloc_block+0x1f2>
  803f9f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fa2:	8b 40 02             	mov    0x2(%eax),%eax
  803fa5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fa8:	8b 52 06             	mov    0x6(%edx),%edx
  803fab:	89 50 06             	mov    %edx,0x6(%eax)
  803fae:	eb 14                	jmp    803fc4 <alloc_block+0x206>
  803fb0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fb3:	8b 40 06             	mov    0x6(%eax),%eax
  803fb6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803fb9:	c1 e2 04             	shl    $0x4,%edx
  803fbc:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803fc2:	89 02                	mov    %eax,(%edx)
  803fc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fc7:	8b 40 06             	mov    0x6(%eax),%eax
  803fca:	85 c0                	test   %eax,%eax
  803fcc:	74 11                	je     803fdf <alloc_block+0x221>
  803fce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fd1:	8b 40 06             	mov    0x6(%eax),%eax
  803fd4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fd7:	8b 52 02             	mov    0x2(%edx),%edx
  803fda:	89 50 02             	mov    %edx,0x2(%eax)
  803fdd:	eb 14                	jmp    803ff3 <alloc_block+0x235>
  803fdf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fe2:	8b 40 02             	mov    0x2(%eax),%eax
  803fe5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803fe8:	c1 e2 04             	shl    $0x4,%edx
  803feb:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803ff1:	89 02                	mov    %eax,(%edx)
  803ff3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ff6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803ffd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804000:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804007:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80400a:	c1 e0 04             	shl    $0x4,%eax
  80400d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804012:	8b 00                	mov    (%eax),%eax
  804014:	8d 50 ff             	lea    -0x1(%eax),%edx
  804017:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80401a:	c1 e0 04             	shl    $0x4,%eax
  80401d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804022:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  804024:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804027:	48                   	dec    %eax
  804028:	ba 01 00 00 00       	mov    $0x1,%edx
  80402d:	88 c1                	mov    %al,%cl
  80402f:	d3 e2                	shl    %cl,%edx
  804031:	89 d0                	mov    %edx,%eax
  804033:	89 c2                	mov    %eax,%edx
  804035:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804038:	31 d0                	xor    %edx,%eax
  80403a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80403d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804040:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804043:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804046:	8d 50 ff             	lea    -0x1(%eax),%edx
  804049:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80404c:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80404e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804051:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804055:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804058:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80405c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80405f:	8d 50 ff             	lea    -0x1(%eax),%edx
  804062:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804065:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804067:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80406b:	75 14                	jne    804081 <alloc_block+0x2c3>
  80406d:	83 ec 04             	sub    $0x4,%esp
  804070:	68 e8 5c 80 00       	push   $0x805ce8
  804075:	6a 69                	push   $0x69
  804077:	68 0b 5d 80 00       	push   $0x805d0b
  80407c:	e8 84 dd ff ff       	call   801e05 <_panic>
  804081:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804084:	48                   	dec    %eax
  804085:	c1 e0 04             	shl    $0x4,%eax
  804088:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80408d:	8b 10                	mov    (%eax),%edx
  80408f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804092:	89 50 02             	mov    %edx,0x2(%eax)
  804095:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804098:	8b 40 02             	mov    0x2(%eax),%eax
  80409b:	85 c0                	test   %eax,%eax
  80409d:	74 16                	je     8040b5 <alloc_block+0x2f7>
  80409f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040a2:	48                   	dec    %eax
  8040a3:	c1 e0 04             	shl    $0x4,%eax
  8040a6:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040ab:	8b 00                	mov    (%eax),%eax
  8040ad:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8040b0:	89 50 06             	mov    %edx,0x6(%eax)
  8040b3:	eb 12                	jmp    8040c7 <alloc_block+0x309>
  8040b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040b8:	48                   	dec    %eax
  8040b9:	c1 e0 04             	shl    $0x4,%eax
  8040bc:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8040c2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040c5:	89 02                	mov    %eax,(%edx)
  8040c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040ca:	48                   	dec    %eax
  8040cb:	c1 e0 04             	shl    $0x4,%eax
  8040ce:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  8040d4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040d7:	89 02                	mov    %eax,(%edx)
  8040d9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040dc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040e6:	48                   	dec    %eax
  8040e7:	89 c2                	mov    %eax,%edx
  8040e9:	c1 e2 04             	shl    $0x4,%edx
  8040ec:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8040f2:	8b 12                	mov    (%edx),%edx
  8040f4:	42                   	inc    %edx
  8040f5:	c1 e0 04             	shl    $0x4,%eax
  8040f8:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040fd:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8040ff:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804103:	75 14                	jne    804119 <alloc_block+0x35b>
  804105:	83 ec 04             	sub    $0x4,%esp
  804108:	68 e8 5c 80 00       	push   $0x805ce8
  80410d:	6a 6a                	push   $0x6a
  80410f:	68 0b 5d 80 00       	push   $0x805d0b
  804114:	e8 ec dc ff ff       	call   801e05 <_panic>
  804119:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80411c:	48                   	dec    %eax
  80411d:	c1 e0 04             	shl    $0x4,%eax
  804120:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804125:	8b 10                	mov    (%eax),%edx
  804127:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80412a:	89 50 02             	mov    %edx,0x2(%eax)
  80412d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804130:	8b 40 02             	mov    0x2(%eax),%eax
  804133:	85 c0                	test   %eax,%eax
  804135:	74 16                	je     80414d <alloc_block+0x38f>
  804137:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80413a:	48                   	dec    %eax
  80413b:	c1 e0 04             	shl    $0x4,%eax
  80413e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804143:	8b 00                	mov    (%eax),%eax
  804145:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804148:	89 50 06             	mov    %edx,0x6(%eax)
  80414b:	eb 12                	jmp    80415f <alloc_block+0x3a1>
  80414d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804150:	48                   	dec    %eax
  804151:	c1 e0 04             	shl    $0x4,%eax
  804154:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80415a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80415d:	89 02                	mov    %eax,(%edx)
  80415f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804162:	48                   	dec    %eax
  804163:	c1 e0 04             	shl    $0x4,%eax
  804166:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80416c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80416f:	89 02                	mov    %eax,(%edx)
  804171:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804174:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80417b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80417e:	48                   	dec    %eax
  80417f:	89 c2                	mov    %eax,%edx
  804181:	c1 e2 04             	shl    $0x4,%edx
  804184:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80418a:	8b 12                	mov    (%edx),%edx
  80418c:	42                   	inc    %edx
  80418d:	c1 e0 04             	shl    $0x4,%eax
  804190:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804195:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804197:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80419a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80419d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8041a0:	0f 87 c5 fd ff ff    	ja     803f6b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8041a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041a9:	c1 e0 04             	shl    $0x4,%eax
  8041ac:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041b1:	8b 00                	mov    (%eax),%eax
  8041b3:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8041b6:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8041ba:	75 14                	jne    8041d0 <alloc_block+0x412>
  8041bc:	83 ec 04             	sub    $0x4,%esp
  8041bf:	68 23 5d 80 00       	push   $0x805d23
  8041c4:	6a 6e                	push   $0x6e
  8041c6:	68 0b 5d 80 00       	push   $0x805d0b
  8041cb:	e8 35 dc ff ff       	call   801e05 <_panic>
  8041d0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041d3:	8b 40 02             	mov    0x2(%eax),%eax
  8041d6:	85 c0                	test   %eax,%eax
  8041d8:	74 11                	je     8041eb <alloc_block+0x42d>
  8041da:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041dd:	8b 40 02             	mov    0x2(%eax),%eax
  8041e0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8041e3:	8b 52 06             	mov    0x6(%edx),%edx
  8041e6:	89 50 06             	mov    %edx,0x6(%eax)
  8041e9:	eb 14                	jmp    8041ff <alloc_block+0x441>
  8041eb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041ee:	8b 40 06             	mov    0x6(%eax),%eax
  8041f1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8041f4:	c1 e2 04             	shl    $0x4,%edx
  8041f7:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8041fd:	89 02                	mov    %eax,(%edx)
  8041ff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804202:	8b 40 06             	mov    0x6(%eax),%eax
  804205:	85 c0                	test   %eax,%eax
  804207:	74 11                	je     80421a <alloc_block+0x45c>
  804209:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80420c:	8b 40 06             	mov    0x6(%eax),%eax
  80420f:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804212:	8b 52 02             	mov    0x2(%edx),%edx
  804215:	89 50 02             	mov    %edx,0x2(%eax)
  804218:	eb 14                	jmp    80422e <alloc_block+0x470>
  80421a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80421d:	8b 40 02             	mov    0x2(%eax),%eax
  804220:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804223:	c1 e2 04             	shl    $0x4,%edx
  804226:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80422c:	89 02                	mov    %eax,(%edx)
  80422e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804231:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804238:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80423b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804242:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804245:	c1 e0 04             	shl    $0x4,%eax
  804248:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80424d:	8b 00                	mov    (%eax),%eax
  80424f:	8d 50 ff             	lea    -0x1(%eax),%edx
  804252:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804255:	c1 e0 04             	shl    $0x4,%eax
  804258:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80425d:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80425f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804262:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804266:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804269:	83 c0 0a             	add    $0xa,%eax
  80426c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80426f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804272:	c9                   	leave  
  804273:	c3                   	ret    

00804274 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804274:	55                   	push   %ebp
  804275:	89 e5                	mov    %esp,%ebp
  804277:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80427a:	8b 45 08             	mov    0x8(%ebp),%eax
  80427d:	83 e8 0a             	sub    $0xa,%eax
  804280:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804283:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804286:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804289:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80428c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804290:	e9 1a 01 00 00       	jmp    8043af <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804295:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804298:	83 c0 0a             	add    $0xa,%eax
  80429b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80429e:	ff 75 ec             	pushl  -0x14(%ebp)
  8042a1:	e8 e8 fa ff ff       	call   803d8e <get_block_size>
  8042a6:	83 c4 04             	add    $0x4,%esp
  8042a9:	33 45 f4             	xor    -0xc(%ebp),%eax
  8042ac:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8042af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042b2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8042b5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042b8:	8a 40 01             	mov    0x1(%eax),%al
  8042bb:	3c 01                	cmp    $0x1,%al
  8042bd:	0f 85 f9 00 00 00    	jne    8043bc <free_block+0x148>
  8042c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042c6:	8a 10                	mov    (%eax),%dl
  8042c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042cb:	8a 00                	mov    (%eax),%al
  8042cd:	38 c2                	cmp    %al,%dl
  8042cf:	0f 85 e7 00 00 00    	jne    8043bc <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8042d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042d8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042db:	73 06                	jae    8042e3 <free_block+0x6f>
  8042dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8042e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8042e7:	75 17                	jne    804300 <free_block+0x8c>
  8042e9:	83 ec 04             	sub    $0x4,%esp
  8042ec:	68 23 5d 80 00       	push   $0x805d23
  8042f1:	68 83 00 00 00       	push   $0x83
  8042f6:	68 0b 5d 80 00       	push   $0x805d0b
  8042fb:	e8 05 db ff ff       	call   801e05 <_panic>
  804300:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804303:	8b 40 02             	mov    0x2(%eax),%eax
  804306:	85 c0                	test   %eax,%eax
  804308:	74 11                	je     80431b <free_block+0xa7>
  80430a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80430d:	8b 40 02             	mov    0x2(%eax),%eax
  804310:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804313:	8b 52 06             	mov    0x6(%edx),%edx
  804316:	89 50 06             	mov    %edx,0x6(%eax)
  804319:	eb 19                	jmp    804334 <free_block+0xc0>
  80431b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80431e:	8a 00                	mov    (%eax),%al
  804320:	0f b6 d0             	movzbl %al,%edx
  804323:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804326:	8b 40 06             	mov    0x6(%eax),%eax
  804329:	c1 e2 04             	shl    $0x4,%edx
  80432c:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804332:	89 02                	mov    %eax,(%edx)
  804334:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804337:	8b 40 06             	mov    0x6(%eax),%eax
  80433a:	85 c0                	test   %eax,%eax
  80433c:	74 11                	je     80434f <free_block+0xdb>
  80433e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804341:	8b 40 06             	mov    0x6(%eax),%eax
  804344:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804347:	8b 52 02             	mov    0x2(%edx),%edx
  80434a:	89 50 02             	mov    %edx,0x2(%eax)
  80434d:	eb 19                	jmp    804368 <free_block+0xf4>
  80434f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804352:	8a 00                	mov    (%eax),%al
  804354:	0f b6 d0             	movzbl %al,%edx
  804357:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80435a:	8b 40 02             	mov    0x2(%eax),%eax
  80435d:	c1 e2 04             	shl    $0x4,%edx
  804360:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804366:	89 02                	mov    %eax,(%edx)
  804368:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80436b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804372:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804375:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80437c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80437f:	8a 00                	mov    (%eax),%al
  804381:	0f b6 c0             	movzbl %al,%eax
  804384:	89 c2                	mov    %eax,%edx
  804386:	c1 e2 04             	shl    $0x4,%edx
  804389:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80438f:	8b 12                	mov    (%edx),%edx
  804391:	4a                   	dec    %edx
  804392:	c1 e0 04             	shl    $0x4,%eax
  804395:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80439a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80439c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80439f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8043a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043a5:	8a 00                	mov    (%eax),%al
  8043a7:	8d 50 01             	lea    0x1(%eax),%edx
  8043aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043ad:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8043af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043b2:	8a 00                	mov    (%eax),%al
  8043b4:	3c 0b                	cmp    $0xb,%al
  8043b6:	0f 86 d9 fe ff ff    	jbe    804295 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8043bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043bf:	8a 00                	mov    (%eax),%al
  8043c1:	3c 0b                	cmp    $0xb,%al
  8043c3:	76 1c                	jbe    8043e1 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8043c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043c8:	83 c0 0a             	add    $0xa,%eax
  8043cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8043ce:	83 ec 0c             	sub    $0xc,%esp
  8043d1:	ff 75 e0             	pushl  -0x20(%ebp)
  8043d4:	e8 b9 ed ff ff       	call   803192 <delete_buddy_space>
  8043d9:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8043dc:	e9 af 00 00 00       	jmp    804490 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8043e1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8043e5:	75 17                	jne    8043fe <free_block+0x18a>
  8043e7:	83 ec 04             	sub    $0x4,%esp
  8043ea:	68 e8 5c 80 00       	push   $0x805ce8
  8043ef:	68 8d 00 00 00       	push   $0x8d
  8043f4:	68 0b 5d 80 00       	push   $0x805d0b
  8043f9:	e8 07 da ff ff       	call   801e05 <_panic>
  8043fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804401:	8a 00                	mov    (%eax),%al
  804403:	0f b6 c0             	movzbl %al,%eax
  804406:	c1 e0 04             	shl    $0x4,%eax
  804409:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80440e:	8b 10                	mov    (%eax),%edx
  804410:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804413:	89 50 02             	mov    %edx,0x2(%eax)
  804416:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804419:	8b 40 02             	mov    0x2(%eax),%eax
  80441c:	85 c0                	test   %eax,%eax
  80441e:	74 1a                	je     80443a <free_block+0x1c6>
  804420:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804423:	8a 00                	mov    (%eax),%al
  804425:	0f b6 c0             	movzbl %al,%eax
  804428:	c1 e0 04             	shl    $0x4,%eax
  80442b:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804430:	8b 00                	mov    (%eax),%eax
  804432:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804435:	89 50 06             	mov    %edx,0x6(%eax)
  804438:	eb 16                	jmp    804450 <free_block+0x1dc>
  80443a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80443d:	8a 00                	mov    (%eax),%al
  80443f:	0f b6 c0             	movzbl %al,%eax
  804442:	c1 e0 04             	shl    $0x4,%eax
  804445:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80444b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80444e:	89 02                	mov    %eax,(%edx)
  804450:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804453:	8a 00                	mov    (%eax),%al
  804455:	0f b6 c0             	movzbl %al,%eax
  804458:	c1 e0 04             	shl    $0x4,%eax
  80445b:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804461:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804464:	89 02                	mov    %eax,(%edx)
  804466:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804469:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804470:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804473:	8a 00                	mov    (%eax),%al
  804475:	0f b6 c0             	movzbl %al,%eax
  804478:	89 c2                	mov    %eax,%edx
  80447a:	c1 e2 04             	shl    $0x4,%edx
  80447d:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804483:	8b 12                	mov    (%edx),%edx
  804485:	42                   	inc    %edx
  804486:	c1 e0 04             	shl    $0x4,%eax
  804489:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80448e:	89 10                	mov    %edx,(%eax)
}
  804490:	90                   	nop
  804491:	c9                   	leave  
  804492:	c3                   	ret    

00804493 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804493:	55                   	push   %ebp
  804494:	89 e5                	mov    %esp,%ebp
  804496:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804499:	83 ec 04             	sub    $0x4,%esp
  80449c:	68 44 5d 80 00       	push   $0x805d44
  8044a1:	68 9c 00 00 00       	push   $0x9c
  8044a6:	68 0b 5d 80 00       	push   $0x805d0b
  8044ab:	e8 55 d9 ff ff       	call   801e05 <_panic>

008044b0 <__udivdi3>:
  8044b0:	55                   	push   %ebp
  8044b1:	57                   	push   %edi
  8044b2:	56                   	push   %esi
  8044b3:	53                   	push   %ebx
  8044b4:	83 ec 1c             	sub    $0x1c,%esp
  8044b7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8044bb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8044bf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8044c3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8044c7:	89 ca                	mov    %ecx,%edx
  8044c9:	89 f8                	mov    %edi,%eax
  8044cb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8044cf:	85 f6                	test   %esi,%esi
  8044d1:	75 2d                	jne    804500 <__udivdi3+0x50>
  8044d3:	39 cf                	cmp    %ecx,%edi
  8044d5:	77 65                	ja     80453c <__udivdi3+0x8c>
  8044d7:	89 fd                	mov    %edi,%ebp
  8044d9:	85 ff                	test   %edi,%edi
  8044db:	75 0b                	jne    8044e8 <__udivdi3+0x38>
  8044dd:	b8 01 00 00 00       	mov    $0x1,%eax
  8044e2:	31 d2                	xor    %edx,%edx
  8044e4:	f7 f7                	div    %edi
  8044e6:	89 c5                	mov    %eax,%ebp
  8044e8:	31 d2                	xor    %edx,%edx
  8044ea:	89 c8                	mov    %ecx,%eax
  8044ec:	f7 f5                	div    %ebp
  8044ee:	89 c1                	mov    %eax,%ecx
  8044f0:	89 d8                	mov    %ebx,%eax
  8044f2:	f7 f5                	div    %ebp
  8044f4:	89 cf                	mov    %ecx,%edi
  8044f6:	89 fa                	mov    %edi,%edx
  8044f8:	83 c4 1c             	add    $0x1c,%esp
  8044fb:	5b                   	pop    %ebx
  8044fc:	5e                   	pop    %esi
  8044fd:	5f                   	pop    %edi
  8044fe:	5d                   	pop    %ebp
  8044ff:	c3                   	ret    
  804500:	39 ce                	cmp    %ecx,%esi
  804502:	77 28                	ja     80452c <__udivdi3+0x7c>
  804504:	0f bd fe             	bsr    %esi,%edi
  804507:	83 f7 1f             	xor    $0x1f,%edi
  80450a:	75 40                	jne    80454c <__udivdi3+0x9c>
  80450c:	39 ce                	cmp    %ecx,%esi
  80450e:	72 0a                	jb     80451a <__udivdi3+0x6a>
  804510:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804514:	0f 87 9e 00 00 00    	ja     8045b8 <__udivdi3+0x108>
  80451a:	b8 01 00 00 00       	mov    $0x1,%eax
  80451f:	89 fa                	mov    %edi,%edx
  804521:	83 c4 1c             	add    $0x1c,%esp
  804524:	5b                   	pop    %ebx
  804525:	5e                   	pop    %esi
  804526:	5f                   	pop    %edi
  804527:	5d                   	pop    %ebp
  804528:	c3                   	ret    
  804529:	8d 76 00             	lea    0x0(%esi),%esi
  80452c:	31 ff                	xor    %edi,%edi
  80452e:	31 c0                	xor    %eax,%eax
  804530:	89 fa                	mov    %edi,%edx
  804532:	83 c4 1c             	add    $0x1c,%esp
  804535:	5b                   	pop    %ebx
  804536:	5e                   	pop    %esi
  804537:	5f                   	pop    %edi
  804538:	5d                   	pop    %ebp
  804539:	c3                   	ret    
  80453a:	66 90                	xchg   %ax,%ax
  80453c:	89 d8                	mov    %ebx,%eax
  80453e:	f7 f7                	div    %edi
  804540:	31 ff                	xor    %edi,%edi
  804542:	89 fa                	mov    %edi,%edx
  804544:	83 c4 1c             	add    $0x1c,%esp
  804547:	5b                   	pop    %ebx
  804548:	5e                   	pop    %esi
  804549:	5f                   	pop    %edi
  80454a:	5d                   	pop    %ebp
  80454b:	c3                   	ret    
  80454c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804551:	89 eb                	mov    %ebp,%ebx
  804553:	29 fb                	sub    %edi,%ebx
  804555:	89 f9                	mov    %edi,%ecx
  804557:	d3 e6                	shl    %cl,%esi
  804559:	89 c5                	mov    %eax,%ebp
  80455b:	88 d9                	mov    %bl,%cl
  80455d:	d3 ed                	shr    %cl,%ebp
  80455f:	89 e9                	mov    %ebp,%ecx
  804561:	09 f1                	or     %esi,%ecx
  804563:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804567:	89 f9                	mov    %edi,%ecx
  804569:	d3 e0                	shl    %cl,%eax
  80456b:	89 c5                	mov    %eax,%ebp
  80456d:	89 d6                	mov    %edx,%esi
  80456f:	88 d9                	mov    %bl,%cl
  804571:	d3 ee                	shr    %cl,%esi
  804573:	89 f9                	mov    %edi,%ecx
  804575:	d3 e2                	shl    %cl,%edx
  804577:	8b 44 24 08          	mov    0x8(%esp),%eax
  80457b:	88 d9                	mov    %bl,%cl
  80457d:	d3 e8                	shr    %cl,%eax
  80457f:	09 c2                	or     %eax,%edx
  804581:	89 d0                	mov    %edx,%eax
  804583:	89 f2                	mov    %esi,%edx
  804585:	f7 74 24 0c          	divl   0xc(%esp)
  804589:	89 d6                	mov    %edx,%esi
  80458b:	89 c3                	mov    %eax,%ebx
  80458d:	f7 e5                	mul    %ebp
  80458f:	39 d6                	cmp    %edx,%esi
  804591:	72 19                	jb     8045ac <__udivdi3+0xfc>
  804593:	74 0b                	je     8045a0 <__udivdi3+0xf0>
  804595:	89 d8                	mov    %ebx,%eax
  804597:	31 ff                	xor    %edi,%edi
  804599:	e9 58 ff ff ff       	jmp    8044f6 <__udivdi3+0x46>
  80459e:	66 90                	xchg   %ax,%ax
  8045a0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8045a4:	89 f9                	mov    %edi,%ecx
  8045a6:	d3 e2                	shl    %cl,%edx
  8045a8:	39 c2                	cmp    %eax,%edx
  8045aa:	73 e9                	jae    804595 <__udivdi3+0xe5>
  8045ac:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8045af:	31 ff                	xor    %edi,%edi
  8045b1:	e9 40 ff ff ff       	jmp    8044f6 <__udivdi3+0x46>
  8045b6:	66 90                	xchg   %ax,%ax
  8045b8:	31 c0                	xor    %eax,%eax
  8045ba:	e9 37 ff ff ff       	jmp    8044f6 <__udivdi3+0x46>
  8045bf:	90                   	nop

008045c0 <__umoddi3>:
  8045c0:	55                   	push   %ebp
  8045c1:	57                   	push   %edi
  8045c2:	56                   	push   %esi
  8045c3:	53                   	push   %ebx
  8045c4:	83 ec 1c             	sub    $0x1c,%esp
  8045c7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8045cb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8045cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8045d3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8045d7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8045db:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8045df:	89 f3                	mov    %esi,%ebx
  8045e1:	89 fa                	mov    %edi,%edx
  8045e3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8045e7:	89 34 24             	mov    %esi,(%esp)
  8045ea:	85 c0                	test   %eax,%eax
  8045ec:	75 1a                	jne    804608 <__umoddi3+0x48>
  8045ee:	39 f7                	cmp    %esi,%edi
  8045f0:	0f 86 a2 00 00 00    	jbe    804698 <__umoddi3+0xd8>
  8045f6:	89 c8                	mov    %ecx,%eax
  8045f8:	89 f2                	mov    %esi,%edx
  8045fa:	f7 f7                	div    %edi
  8045fc:	89 d0                	mov    %edx,%eax
  8045fe:	31 d2                	xor    %edx,%edx
  804600:	83 c4 1c             	add    $0x1c,%esp
  804603:	5b                   	pop    %ebx
  804604:	5e                   	pop    %esi
  804605:	5f                   	pop    %edi
  804606:	5d                   	pop    %ebp
  804607:	c3                   	ret    
  804608:	39 f0                	cmp    %esi,%eax
  80460a:	0f 87 ac 00 00 00    	ja     8046bc <__umoddi3+0xfc>
  804610:	0f bd e8             	bsr    %eax,%ebp
  804613:	83 f5 1f             	xor    $0x1f,%ebp
  804616:	0f 84 ac 00 00 00    	je     8046c8 <__umoddi3+0x108>
  80461c:	bf 20 00 00 00       	mov    $0x20,%edi
  804621:	29 ef                	sub    %ebp,%edi
  804623:	89 fe                	mov    %edi,%esi
  804625:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804629:	89 e9                	mov    %ebp,%ecx
  80462b:	d3 e0                	shl    %cl,%eax
  80462d:	89 d7                	mov    %edx,%edi
  80462f:	89 f1                	mov    %esi,%ecx
  804631:	d3 ef                	shr    %cl,%edi
  804633:	09 c7                	or     %eax,%edi
  804635:	89 e9                	mov    %ebp,%ecx
  804637:	d3 e2                	shl    %cl,%edx
  804639:	89 14 24             	mov    %edx,(%esp)
  80463c:	89 d8                	mov    %ebx,%eax
  80463e:	d3 e0                	shl    %cl,%eax
  804640:	89 c2                	mov    %eax,%edx
  804642:	8b 44 24 08          	mov    0x8(%esp),%eax
  804646:	d3 e0                	shl    %cl,%eax
  804648:	89 44 24 04          	mov    %eax,0x4(%esp)
  80464c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804650:	89 f1                	mov    %esi,%ecx
  804652:	d3 e8                	shr    %cl,%eax
  804654:	09 d0                	or     %edx,%eax
  804656:	d3 eb                	shr    %cl,%ebx
  804658:	89 da                	mov    %ebx,%edx
  80465a:	f7 f7                	div    %edi
  80465c:	89 d3                	mov    %edx,%ebx
  80465e:	f7 24 24             	mull   (%esp)
  804661:	89 c6                	mov    %eax,%esi
  804663:	89 d1                	mov    %edx,%ecx
  804665:	39 d3                	cmp    %edx,%ebx
  804667:	0f 82 87 00 00 00    	jb     8046f4 <__umoddi3+0x134>
  80466d:	0f 84 91 00 00 00    	je     804704 <__umoddi3+0x144>
  804673:	8b 54 24 04          	mov    0x4(%esp),%edx
  804677:	29 f2                	sub    %esi,%edx
  804679:	19 cb                	sbb    %ecx,%ebx
  80467b:	89 d8                	mov    %ebx,%eax
  80467d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804681:	d3 e0                	shl    %cl,%eax
  804683:	89 e9                	mov    %ebp,%ecx
  804685:	d3 ea                	shr    %cl,%edx
  804687:	09 d0                	or     %edx,%eax
  804689:	89 e9                	mov    %ebp,%ecx
  80468b:	d3 eb                	shr    %cl,%ebx
  80468d:	89 da                	mov    %ebx,%edx
  80468f:	83 c4 1c             	add    $0x1c,%esp
  804692:	5b                   	pop    %ebx
  804693:	5e                   	pop    %esi
  804694:	5f                   	pop    %edi
  804695:	5d                   	pop    %ebp
  804696:	c3                   	ret    
  804697:	90                   	nop
  804698:	89 fd                	mov    %edi,%ebp
  80469a:	85 ff                	test   %edi,%edi
  80469c:	75 0b                	jne    8046a9 <__umoddi3+0xe9>
  80469e:	b8 01 00 00 00       	mov    $0x1,%eax
  8046a3:	31 d2                	xor    %edx,%edx
  8046a5:	f7 f7                	div    %edi
  8046a7:	89 c5                	mov    %eax,%ebp
  8046a9:	89 f0                	mov    %esi,%eax
  8046ab:	31 d2                	xor    %edx,%edx
  8046ad:	f7 f5                	div    %ebp
  8046af:	89 c8                	mov    %ecx,%eax
  8046b1:	f7 f5                	div    %ebp
  8046b3:	89 d0                	mov    %edx,%eax
  8046b5:	e9 44 ff ff ff       	jmp    8045fe <__umoddi3+0x3e>
  8046ba:	66 90                	xchg   %ax,%ax
  8046bc:	89 c8                	mov    %ecx,%eax
  8046be:	89 f2                	mov    %esi,%edx
  8046c0:	83 c4 1c             	add    $0x1c,%esp
  8046c3:	5b                   	pop    %ebx
  8046c4:	5e                   	pop    %esi
  8046c5:	5f                   	pop    %edi
  8046c6:	5d                   	pop    %ebp
  8046c7:	c3                   	ret    
  8046c8:	3b 04 24             	cmp    (%esp),%eax
  8046cb:	72 06                	jb     8046d3 <__umoddi3+0x113>
  8046cd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8046d1:	77 0f                	ja     8046e2 <__umoddi3+0x122>
  8046d3:	89 f2                	mov    %esi,%edx
  8046d5:	29 f9                	sub    %edi,%ecx
  8046d7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8046db:	89 14 24             	mov    %edx,(%esp)
  8046de:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8046e2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8046e6:	8b 14 24             	mov    (%esp),%edx
  8046e9:	83 c4 1c             	add    $0x1c,%esp
  8046ec:	5b                   	pop    %ebx
  8046ed:	5e                   	pop    %esi
  8046ee:	5f                   	pop    %edi
  8046ef:	5d                   	pop    %ebp
  8046f0:	c3                   	ret    
  8046f1:	8d 76 00             	lea    0x0(%esi),%esi
  8046f4:	2b 04 24             	sub    (%esp),%eax
  8046f7:	19 fa                	sbb    %edi,%edx
  8046f9:	89 d1                	mov    %edx,%ecx
  8046fb:	89 c6                	mov    %eax,%esi
  8046fd:	e9 71 ff ff ff       	jmp    804673 <__umoddi3+0xb3>
  804702:	66 90                	xchg   %ax,%ax
  804704:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804708:	72 ea                	jb     8046f4 <__umoddi3+0x134>
  80470a:	89 d9                	mov    %ebx,%ecx
  80470c:	e9 62 ff ff ff       	jmp    804673 <__umoddi3+0xb3>
