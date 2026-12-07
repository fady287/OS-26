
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
  800067:	e8 37 38 00 00       	call   8038a3 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 7a 38 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 51 30 00 00       	call   803118 <malloc>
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
  8000df:	e8 bf 37 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  800125:	68 c0 4a 80 00       	push   $0x804ac0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 11 1f 00 00       	call   802042 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 b5 37 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 3c 4b 80 00       	push   $0x804b3c
  800150:	6a 0c                	push   $0xc
  800152:	e8 eb 1e 00 00       	call   802042 <cprintf_colored>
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
  800174:	e8 2a 37 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  8001b9:	e8 e5 36 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  8001f8:	68 b4 4b 80 00       	push   $0x804bb4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 3e 1e 00 00       	call   802042 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 e2 36 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 40 4c 80 00       	push   $0x804c40
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 11 1e 00 00       	call   802042 <cprintf_colored>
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
  800270:	e8 b9 39 00 00       	call   803c2e <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 b8 4c 80 00       	push   $0x804cb8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 ac 1d 00 00       	call   802042 <cprintf_colored>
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
  8002ae:	e8 f0 35 00 00       	call   8038a3 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 33 36 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 91 30 00 00       	call   803362 <free>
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
  8002fc:	e8 ed 35 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 f0 4c 80 00       	push   $0x804cf0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 23 1d 00 00       	call   802042 <cprintf_colored>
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
  8003b4:	68 3c 4d 80 00       	push   $0x804d3c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 82 1c 00 00       	call   802042 <cprintf_colored>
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
  8003d8:	e8 51 38 00 00       	call   803c2e <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 78 4d 80 00       	push   $0x804d78
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 44 1c 00 00       	call   802042 <cprintf_colored>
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
  800414:	68 b0 4d 80 00       	push   $0x804db0
  800419:	6a 03                	push   $0x3
  80041b:	e8 22 1c 00 00       	call   802042 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 eb 2c 00 00       	call   803118 <malloc>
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
  800479:	68 fc 4d 80 00       	push   $0x804dfc
  80047e:	6a 03                	push   $0x3
  800480:	e8 bd 1b 00 00       	call   802042 <cprintf_colored>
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
  800542:	68 2c 4e 80 00       	push   $0x804e2c
  800547:	6a 0c                	push   $0xc
  800549:	e8 f4 1a 00 00       	call   802042 <cprintf_colored>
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
  80061c:	68 2c 4e 80 00       	push   $0x804e2c
  800621:	6a 0c                	push   $0xc
  800623:	e8 1a 1a 00 00       	call   802042 <cprintf_colored>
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
  8006f6:	68 2c 4e 80 00       	push   $0x804e2c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 40 19 00 00       	call   802042 <cprintf_colored>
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
  8007d0:	68 2c 4e 80 00       	push   $0x804e2c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 66 18 00 00       	call   802042 <cprintf_colored>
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
  8008aa:	68 2c 4e 80 00       	push   $0x804e2c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 8c 17 00 00       	call   802042 <cprintf_colored>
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
  800984:	68 2c 4e 80 00       	push   $0x804e2c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 b2 16 00 00       	call   802042 <cprintf_colored>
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
  800a82:	68 2c 4e 80 00       	push   $0x804e2c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 b4 15 00 00       	call   802042 <cprintf_colored>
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
  800b80:	68 2c 4e 80 00       	push   $0x804e2c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 b6 14 00 00       	call   802042 <cprintf_colored>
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
  800c7e:	68 2c 4e 80 00       	push   $0x804e2c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 b8 13 00 00       	call   802042 <cprintf_colored>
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
  800d7c:	68 2c 4e 80 00       	push   $0x804e2c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 ba 12 00 00       	call   802042 <cprintf_colored>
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
  800e69:	68 2c 4e 80 00       	push   $0x804e2c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 cd 11 00 00       	call   802042 <cprintf_colored>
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
  800f56:	68 2c 4e 80 00       	push   $0x804e2c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 e0 10 00 00       	call   802042 <cprintf_colored>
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
  801043:	68 2c 4e 80 00       	push   $0x804e2c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 f3 0f 00 00       	call   802042 <cprintf_colored>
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
  801066:	68 7e 4e 80 00       	push   $0x804e7e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 d0 0f 00 00       	call   802042 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 18 28 00 00       	call   8038a3 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 58 28 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 52 20 00 00       	call   803118 <malloc>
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
  8010f0:	68 9c 4e 80 00       	push   $0x804e9c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 46 0f 00 00       	call   802042 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 ea 27 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 d8 4e 80 00       	push   $0x804ed8
  801121:	6a 0c                	push   $0xc
  801123:	e8 1a 0f 00 00       	call   802042 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 73 27 00 00       	call   8038a3 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 48 4f 80 00       	push   $0x804f48
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 ee 0e 00 00       	call   802042 <cprintf_colored>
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
  80117e:	e8 95 1f 00 00       	call   803118 <malloc>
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
  801225:	68 90 4f 80 00       	push   $0x804f90
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 11 0e 00 00       	call   802042 <cprintf_colored>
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
  801256:	e8 d3 29 00 00       	call   803c2e <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 f0 4f 80 00       	push   $0x804ff0
  801275:	6a 0c                	push   $0xc
  801277:	e8 c6 0d 00 00       	call   802042 <cprintf_colored>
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
  801297:	e8 40 16 00 00       	call   8028dc <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 e7 25 00 00       	call   8038a3 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 2a 26 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 34 50 80 00       	push   $0x805034
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 50 0d 00 00       	call   802042 <cprintf_colored>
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
  801339:	68 6c 50 80 00       	push   $0x80506c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 8b 50 80 00       	push   $0x80508b
  801348:	e8 fa 09 00 00       	call   801d47 <_panic>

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
  801391:	68 a8 50 80 00       	push   $0x8050a8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 8b 50 80 00       	push   $0x80508b
  8013a0:	e8 a2 09 00 00       	call   801d47 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 c8 50 80 00       	push   $0x8050c8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 8e 0c 00 00       	call   802042 <cprintf_colored>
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
  8013e3:	68 20 51 80 00       	push   $0x805120
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 53 0c 00 00       	call   802042 <cprintf_colored>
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
  801420:	68 6c 51 80 00       	push   $0x80516c
  801425:	6a 03                	push   $0x3
  801427:	e8 16 0c 00 00       	call   802042 <cprintf_colored>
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
  80149f:	68 ac 51 80 00       	push   $0x8051ac
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 97 0b 00 00       	call   802042 <cprintf_colored>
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
  80155a:	68 04 52 80 00       	push   $0x805204
  80155f:	6a 03                	push   $0x3
  801561:	e8 dc 0a 00 00       	call   802042 <cprintf_colored>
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
  8015fe:	68 2b 52 80 00       	push   $0x80522b
  801603:	6a 0c                	push   $0xc
  801605:	e8 38 0a 00 00       	call   802042 <cprintf_colored>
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
  80162b:	68 40 52 80 00       	push   $0x805240
  801630:	6a 03                	push   $0x3
  801632:	e8 0b 0a 00 00       	call   802042 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 a1 22 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 6c 52 80 00       	push   $0x80526c
  801667:	6a 0c                	push   $0xc
  801669:	e8 d4 09 00 00       	call   802042 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 2a 22 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  8016cd:	68 d8 52 80 00       	push   $0x8052d8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 69 09 00 00       	call   802042 <cprintf_colored>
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
  801713:	68 30 53 80 00       	push   $0x805330
  801718:	6a 0f                	push   $0xf
  80171a:	68 5d 53 80 00       	push   $0x80535d
  80171f:	e8 23 06 00 00       	call   801d47 <_panic>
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
  801732:	e8 4d 23 00 00       	call   803a84 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	//GET: z then y then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 b4 20 00 00       	call   8037f3 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 5f 21 00 00       	call   8038a3 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 a2 21 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 78 53 80 00       	push   $0x805378
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 d3 1e 00 00       	call   803632 <sget>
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
  80177c:	68 7c 53 80 00       	push   $0x80537c
  801781:	6a 25                	push   $0x25
  801783:	68 5d 53 80 00       	push   $0x80535d
  801788:	e8 ba 05 00 00       	call   801d47 <_panic>
		expected = 1 ; /*1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 07 21 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  8017ca:	e8 d4 20 00 00       	call   8038a3 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 f8 53 80 00       	push   $0x8053f8
  8017e0:	6a 29                	push   $0x29
  8017e2:	68 5d 53 80 00       	push   $0x80535d
  8017e7:	e8 5b 05 00 00       	call   801d47 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 fd 20 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 96 54 80 00       	push   $0x805496
  8017fe:	6a 2a                	push   $0x2a
  801800:	68 5d 53 80 00       	push   $0x80535d
  801805:	e8 3d 05 00 00       	call   801d47 <_panic>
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
  801835:	e8 d3 1f 00 00       	call   80380d <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 b4 1f 00 00       	call   8037f3 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 5f 20 00 00       	call   8038a3 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 a2 20 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		y = sget(parentenvID,"y");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 b3 54 80 00       	push   $0x8054b3
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 d3 1d 00 00       	call   803632 <sget>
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
  801881:	68 7c 53 80 00       	push   $0x80537c
  801886:	6a 37                	push   $0x37
  801888:	68 5d 53 80 00       	push   $0x80535d
  80188d:	e8 b5 04 00 00       	call   801d47 <_panic>
		expected = 0 ;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 02 20 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  8018c9:	e8 d5 1f 00 00       	call   8038a3 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 b8 54 80 00       	push   $0x8054b8
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 5d 53 80 00       	push   $0x80535d
  8018e5:	e8 5d 04 00 00       	call   801d47 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 ff 1f 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 96 54 80 00       	push   $0x805496
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 5d 53 80 00       	push   $0x80535d
  801903:	e8 3f 04 00 00       	call   801d47 <_panic>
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
  801933:	e8 d5 1e 00 00       	call   80380d <sys_unlock_cons>

	if (*y != 20) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 14             	cmp    $0x14,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 50 55 80 00       	push   $0x805550
  80194a:	6a 43                	push   $0x43
  80194c:	68 5d 53 80 00       	push   $0x80535d
  801951:	e8 f1 03 00 00       	call   801d47 <_panic>

	sys_lock_cons();
  801956:	e8 98 1e 00 00       	call   8037f3 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80195b:	e8 43 1f 00 00       	call   8038a3 <sys_calculate_free_frames>
  801960:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801963:	e8 86 1f 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  801968:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80196b:	83 ec 08             	sub    $0x8,%esp
  80196e:	68 87 55 80 00       	push   $0x805587
  801973:	ff 75 ec             	pushl  -0x14(%ebp)
  801976:	e8 b7 1c 00 00       	call   803632 <sget>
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
  80199d:	68 7c 53 80 00       	push   $0x80537c
  8019a2:	6a 4b                	push   $0x4b
  8019a4:	68 5d 53 80 00       	push   $0x80535d
  8019a9:	e8 99 03 00 00       	call   801d47 <_panic>
		expected = 0 ;
  8019ae:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  8019b5:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8019b8:	e8 e6 1e 00 00       	call   8038a3 <sys_calculate_free_frames>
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
  8019e5:	e8 b9 1e 00 00       	call   8038a3 <sys_calculate_free_frames>
  8019ea:	29 c3                	sub    %eax,%ebx
  8019ec:	89 d8                	mov    %ebx,%eax
  8019ee:	83 ec 0c             	sub    $0xc,%esp
  8019f1:	ff 75 d8             	pushl  -0x28(%ebp)
  8019f4:	50                   	push   %eax
  8019f5:	68 b8 54 80 00       	push   $0x8054b8
  8019fa:	6a 4f                	push   $0x4f
  8019fc:	68 5d 53 80 00       	push   $0x80535d
  801a01:	e8 41 03 00 00       	call   801d47 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  801a06:	e8 e3 1e 00 00       	call   8038ee <sys_pf_calculate_allocated_pages>
  801a0b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a0e:	74 14                	je     801a24 <_main+0x336>
  801a10:	83 ec 04             	sub    $0x4,%esp
  801a13:	68 96 54 80 00       	push   $0x805496
  801a18:	6a 50                	push   $0x50
  801a1a:	68 5d 53 80 00       	push   $0x80535d
  801a1f:	e8 23 03 00 00       	call   801d47 <_panic>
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
  801a4f:	e8 b9 1d 00 00       	call   80380d <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801a54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a57:	8b 00                	mov    (%eax),%eax
  801a59:	83 f8 0a             	cmp    $0xa,%eax
  801a5c:	74 14                	je     801a72 <_main+0x384>
  801a5e:	83 ec 04             	sub    $0x4,%esp
  801a61:	68 50 55 80 00       	push   $0x805550
  801a66:	6a 56                	push   $0x56
  801a68:	68 5d 53 80 00       	push   $0x80535d
  801a6d:	e8 d5 02 00 00       	call   801d47 <_panic>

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
  801a90:	68 50 55 80 00       	push   $0x805550
  801a95:	6a 59                	push   $0x59
  801a97:	68 5d 53 80 00       	push   $0x80535d
  801a9c:	e8 a6 02 00 00       	call   801d47 <_panic>

	//To indicate that it's completed successfully
	inctst();
  801aa1:	e8 cd 20 00 00       	call   803b73 <inctst>

	cprintf_colored(TEXT_green, "Slave1 completed.\n");
  801aa6:	83 ec 08             	sub    $0x8,%esp
  801aa9:	68 89 55 80 00       	push   $0x805589
  801aae:	6a 02                	push   $0x2
  801ab0:	e8 8d 05 00 00       	call   802042 <cprintf_colored>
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
  801ad6:	e8 90 1f 00 00       	call   803a6b <sys_getenvindex>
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
  801b3b:	0f 84 d4 01 00 00    	je     801d15 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801b41:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b47:	bb 17 57 80 00       	mov    $0x805717,%ebx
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
  801b7f:	e8 e7 20 00 00       	call   803c6b <sys_utilities>
  801b84:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b87:	e8 67 1c 00 00       	call   8037f3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b8c:	83 ec 0c             	sub    $0xc,%esp
  801b8f:	68 b4 55 80 00       	push   $0x8055b4
  801b94:	e8 7c 04 00 00       	call   802015 <cprintf>
  801b99:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b9c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9f:	85 c0                	test   %eax,%eax
  801ba1:	74 58                	je     801bfb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ba3:	e8 e1 20 00 00       	call   803c89 <sys_get_optimal_num_faults>
  801ba8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801bab:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801bb1:	bb 7b 57 80 00       	mov    $0x80577b,%ebx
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
  801bde:	e8 88 20 00 00       	call   803c6b <sys_utilities>
  801be3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801be6:	83 ec 08             	sub    $0x8,%esp
  801be9:	ff 75 dc             	pushl  -0x24(%ebp)
  801bec:	68 dc 55 80 00       	push   $0x8055dc
  801bf1:	e8 1f 04 00 00       	call   802015 <cprintf>
  801bf6:	83 c4 10             	add    $0x10,%esp
  801bf9:	eb 59                	jmp    801c54 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bfb:	a1 38 62 94 00       	mov    0x946238,%eax
  801c00:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801c06:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801c11:	83 ec 04             	sub    $0x4,%esp
  801c14:	52                   	push   %edx
  801c15:	50                   	push   %eax
  801c16:	68 00 56 80 00       	push   $0x805600
  801c1b:	e8 f5 03 00 00       	call   802015 <cprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801c23:	a1 38 62 94 00       	mov    0x946238,%eax
  801c28:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801c2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801c33:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801c39:	a1 38 62 94 00       	mov    0x946238,%eax
  801c3e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801c44:	51                   	push   %ecx
  801c45:	52                   	push   %edx
  801c46:	50                   	push   %eax
  801c47:	68 2c 56 80 00       	push   $0x80562c
  801c4c:	e8 c4 03 00 00       	call   802015 <cprintf>
  801c51:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801c54:	a1 38 62 94 00       	mov    0x946238,%eax
  801c59:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801c5f:	83 ec 08             	sub    $0x8,%esp
  801c62:	50                   	push   %eax
  801c63:	68 89 56 80 00       	push   $0x805689
  801c68:	e8 a8 03 00 00       	call   802015 <cprintf>
  801c6d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	68 a2 56 80 00       	push   $0x8056a2
  801c78:	e8 98 03 00 00       	call   802015 <cprintf>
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
  801ca2:	68 be 56 80 00       	push   $0x8056be
  801ca7:	e8 69 03 00 00       	call   802015 <cprintf>
  801cac:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801caf:	ff 45 e4             	incl   -0x1c(%ebp)
  801cb2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801cb6:	7e d1                	jle    801c89 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801cb8:	83 ec 0c             	sub    $0xc,%esp
  801cbb:	68 cd 56 80 00       	push   $0x8056cd
  801cc0:	e8 50 03 00 00       	call   802015 <cprintf>
  801cc5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801cc8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ccd:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801cd3:	83 ec 08             	sub    $0x8,%esp
  801cd6:	50                   	push   %eax
  801cd7:	68 d4 56 80 00       	push   $0x8056d4
  801cdc:	e8 34 03 00 00       	call   802015 <cprintf>
  801ce1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801ce4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801cef:	83 ec 08             	sub    $0x8,%esp
  801cf2:	50                   	push   %eax
  801cf3:	68 f4 56 80 00       	push   $0x8056f4
  801cf8:	e8 18 03 00 00       	call   802015 <cprintf>
  801cfd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801d00:	83 ec 0c             	sub    $0xc,%esp
  801d03:	68 b4 55 80 00       	push   $0x8055b4
  801d08:	e8 08 03 00 00       	call   802015 <cprintf>
  801d0d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801d10:	e8 f8 1a 00 00       	call   80380d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801d15:	e8 1f 00 00 00       	call   801d39 <exit>
}
  801d1a:	90                   	nop
  801d1b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801d1e:	5b                   	pop    %ebx
  801d1f:	5e                   	pop    %esi
  801d20:	5f                   	pop    %edi
  801d21:	5d                   	pop    %ebp
  801d22:	c3                   	ret    

00801d23 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801d23:	55                   	push   %ebp
  801d24:	89 e5                	mov    %esp,%ebp
  801d26:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801d29:	83 ec 0c             	sub    $0xc,%esp
  801d2c:	6a 00                	push   $0x0
  801d2e:	e8 04 1d 00 00       	call   803a37 <sys_destroy_env>
  801d33:	83 c4 10             	add    $0x10,%esp
}
  801d36:	90                   	nop
  801d37:	c9                   	leave  
  801d38:	c3                   	ret    

00801d39 <exit>:

void
exit(void)
{
  801d39:	55                   	push   %ebp
  801d3a:	89 e5                	mov    %esp,%ebp
  801d3c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801d3f:	e8 59 1d 00 00       	call   803a9d <sys_exit_env>
}
  801d44:	90                   	nop
  801d45:	c9                   	leave  
  801d46:	c3                   	ret    

00801d47 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801d47:	55                   	push   %ebp
  801d48:	89 e5                	mov    %esp,%ebp
  801d4a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801d4d:	8d 45 10             	lea    0x10(%ebp),%eax
  801d50:	83 c0 04             	add    $0x4,%eax
  801d53:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801d56:	a1 28 63 94 00       	mov    0x946328,%eax
  801d5b:	85 c0                	test   %eax,%eax
  801d5d:	74 16                	je     801d75 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801d5f:	a1 28 63 94 00       	mov    0x946328,%eax
  801d64:	83 ec 08             	sub    $0x8,%esp
  801d67:	50                   	push   %eax
  801d68:	68 e0 57 80 00       	push   $0x8057e0
  801d6d:	e8 a3 02 00 00       	call   802015 <cprintf>
  801d72:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d75:	a1 04 60 80 00       	mov    0x806004,%eax
  801d7a:	83 ec 0c             	sub    $0xc,%esp
  801d7d:	ff 75 0c             	pushl  0xc(%ebp)
  801d80:	ff 75 08             	pushl  0x8(%ebp)
  801d83:	50                   	push   %eax
  801d84:	68 e8 57 80 00       	push   $0x8057e8
  801d89:	6a 74                	push   $0x74
  801d8b:	e8 b2 02 00 00       	call   802042 <cprintf_colored>
  801d90:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d93:	8b 45 10             	mov    0x10(%ebp),%eax
  801d96:	83 ec 08             	sub    $0x8,%esp
  801d99:	ff 75 f4             	pushl  -0xc(%ebp)
  801d9c:	50                   	push   %eax
  801d9d:	e8 04 02 00 00       	call   801fa6 <vcprintf>
  801da2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801da5:	83 ec 08             	sub    $0x8,%esp
  801da8:	6a 00                	push   $0x0
  801daa:	68 10 58 80 00       	push   $0x805810
  801daf:	e8 f2 01 00 00       	call   801fa6 <vcprintf>
  801db4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801db7:	e8 7d ff ff ff       	call   801d39 <exit>

	// should not return here
	while (1) ;
  801dbc:	eb fe                	jmp    801dbc <_panic+0x75>

00801dbe <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801dbe:	55                   	push   %ebp
  801dbf:	89 e5                	mov    %esp,%ebp
  801dc1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801dc4:	a1 38 62 94 00       	mov    0x946238,%eax
  801dc9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801dcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd2:	39 c2                	cmp    %eax,%edx
  801dd4:	74 14                	je     801dea <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801dd6:	83 ec 04             	sub    $0x4,%esp
  801dd9:	68 14 58 80 00       	push   $0x805814
  801dde:	6a 26                	push   $0x26
  801de0:	68 60 58 80 00       	push   $0x805860
  801de5:	e8 5d ff ff ff       	call   801d47 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801dea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801df1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801df8:	e9 c5 00 00 00       	jmp    801ec2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801dfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e00:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801e07:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0a:	01 d0                	add    %edx,%eax
  801e0c:	8b 00                	mov    (%eax),%eax
  801e0e:	85 c0                	test   %eax,%eax
  801e10:	75 08                	jne    801e1a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801e12:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801e15:	e9 a5 00 00 00       	jmp    801ebf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801e1a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e21:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801e28:	eb 69                	jmp    801e93 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801e2a:	a1 38 62 94 00       	mov    0x946238,%eax
  801e2f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e35:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e38:	89 d0                	mov    %edx,%eax
  801e3a:	01 c0                	add    %eax,%eax
  801e3c:	01 d0                	add    %edx,%eax
  801e3e:	c1 e0 03             	shl    $0x3,%eax
  801e41:	01 c8                	add    %ecx,%eax
  801e43:	8a 40 04             	mov    0x4(%eax),%al
  801e46:	84 c0                	test   %al,%al
  801e48:	75 46                	jne    801e90 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e4a:	a1 38 62 94 00       	mov    0x946238,%eax
  801e4f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e55:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e58:	89 d0                	mov    %edx,%eax
  801e5a:	01 c0                	add    %eax,%eax
  801e5c:	01 d0                	add    %edx,%eax
  801e5e:	c1 e0 03             	shl    $0x3,%eax
  801e61:	01 c8                	add    %ecx,%eax
  801e63:	8b 00                	mov    (%eax),%eax
  801e65:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e68:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e6b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e70:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e75:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7f:	01 c8                	add    %ecx,%eax
  801e81:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e83:	39 c2                	cmp    %eax,%edx
  801e85:	75 09                	jne    801e90 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e87:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e8e:	eb 15                	jmp    801ea5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e90:	ff 45 e8             	incl   -0x18(%ebp)
  801e93:	a1 38 62 94 00       	mov    0x946238,%eax
  801e98:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea1:	39 c2                	cmp    %eax,%edx
  801ea3:	77 85                	ja     801e2a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801ea5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ea9:	75 14                	jne    801ebf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801eab:	83 ec 04             	sub    $0x4,%esp
  801eae:	68 6c 58 80 00       	push   $0x80586c
  801eb3:	6a 3a                	push   $0x3a
  801eb5:	68 60 58 80 00       	push   $0x805860
  801eba:	e8 88 fe ff ff       	call   801d47 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801ebf:	ff 45 f0             	incl   -0x10(%ebp)
  801ec2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801ec8:	0f 8c 2f ff ff ff    	jl     801dfd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801ece:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ed5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801edc:	eb 26                	jmp    801f04 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801ede:	a1 38 62 94 00       	mov    0x946238,%eax
  801ee3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ee9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801eec:	89 d0                	mov    %edx,%eax
  801eee:	01 c0                	add    %eax,%eax
  801ef0:	01 d0                	add    %edx,%eax
  801ef2:	c1 e0 03             	shl    $0x3,%eax
  801ef5:	01 c8                	add    %ecx,%eax
  801ef7:	8a 40 04             	mov    0x4(%eax),%al
  801efa:	3c 01                	cmp    $0x1,%al
  801efc:	75 03                	jne    801f01 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801efe:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f01:	ff 45 e0             	incl   -0x20(%ebp)
  801f04:	a1 38 62 94 00       	mov    0x946238,%eax
  801f09:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801f0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f12:	39 c2                	cmp    %eax,%edx
  801f14:	77 c8                	ja     801ede <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801f16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f19:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801f1c:	74 14                	je     801f32 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801f1e:	83 ec 04             	sub    $0x4,%esp
  801f21:	68 c0 58 80 00       	push   $0x8058c0
  801f26:	6a 44                	push   $0x44
  801f28:	68 60 58 80 00       	push   $0x805860
  801f2d:	e8 15 fe ff ff       	call   801d47 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801f32:	90                   	nop
  801f33:	c9                   	leave  
  801f34:	c3                   	ret    

00801f35 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801f35:	55                   	push   %ebp
  801f36:	89 e5                	mov    %esp,%ebp
  801f38:	53                   	push   %ebx
  801f39:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801f3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f3f:	8b 00                	mov    (%eax),%eax
  801f41:	8d 48 01             	lea    0x1(%eax),%ecx
  801f44:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f47:	89 0a                	mov    %ecx,(%edx)
  801f49:	8b 55 08             	mov    0x8(%ebp),%edx
  801f4c:	88 d1                	mov    %dl,%cl
  801f4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f51:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801f55:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f58:	8b 00                	mov    (%eax),%eax
  801f5a:	3d ff 00 00 00       	cmp    $0xff,%eax
  801f5f:	75 30                	jne    801f91 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801f61:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801f67:	a0 40 62 94 00       	mov    0x946240,%al
  801f6c:	0f b6 c0             	movzbl %al,%eax
  801f6f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f72:	8b 09                	mov    (%ecx),%ecx
  801f74:	89 cb                	mov    %ecx,%ebx
  801f76:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f79:	83 c1 08             	add    $0x8,%ecx
  801f7c:	52                   	push   %edx
  801f7d:	50                   	push   %eax
  801f7e:	53                   	push   %ebx
  801f7f:	51                   	push   %ecx
  801f80:	e8 2a 18 00 00       	call   8037af <sys_cputs>
  801f85:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f88:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f94:	8b 40 04             	mov    0x4(%eax),%eax
  801f97:	8d 50 01             	lea    0x1(%eax),%edx
  801f9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f9d:	89 50 04             	mov    %edx,0x4(%eax)
}
  801fa0:	90                   	nop
  801fa1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fa4:	c9                   	leave  
  801fa5:	c3                   	ret    

00801fa6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801fa6:	55                   	push   %ebp
  801fa7:	89 e5                	mov    %esp,%ebp
  801fa9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801faf:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801fb6:	00 00 00 
	b.cnt = 0;
  801fb9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801fc0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801fc3:	ff 75 0c             	pushl  0xc(%ebp)
  801fc6:	ff 75 08             	pushl  0x8(%ebp)
  801fc9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fcf:	50                   	push   %eax
  801fd0:	68 35 1f 80 00       	push   $0x801f35
  801fd5:	e8 5a 02 00 00       	call   802234 <vprintfmt>
  801fda:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801fdd:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801fe3:	a0 40 62 94 00       	mov    0x946240,%al
  801fe8:	0f b6 c0             	movzbl %al,%eax
  801feb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801ff1:	52                   	push   %edx
  801ff2:	50                   	push   %eax
  801ff3:	51                   	push   %ecx
  801ff4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801ffa:	83 c0 08             	add    $0x8,%eax
  801ffd:	50                   	push   %eax
  801ffe:	e8 ac 17 00 00       	call   8037af <sys_cputs>
  802003:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802006:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  80200d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802013:	c9                   	leave  
  802014:	c3                   	ret    

00802015 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802015:	55                   	push   %ebp
  802016:	89 e5                	mov    %esp,%ebp
  802018:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80201b:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  802022:	8d 45 0c             	lea    0xc(%ebp),%eax
  802025:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802028:	8b 45 08             	mov    0x8(%ebp),%eax
  80202b:	83 ec 08             	sub    $0x8,%esp
  80202e:	ff 75 f4             	pushl  -0xc(%ebp)
  802031:	50                   	push   %eax
  802032:	e8 6f ff ff ff       	call   801fa6 <vcprintf>
  802037:	83 c4 10             	add    $0x10,%esp
  80203a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80203d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802040:	c9                   	leave  
  802041:	c3                   	ret    

00802042 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802042:	55                   	push   %ebp
  802043:	89 e5                	mov    %esp,%ebp
  802045:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802048:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  80204f:	8b 45 08             	mov    0x8(%ebp),%eax
  802052:	c1 e0 08             	shl    $0x8,%eax
  802055:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  80205a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80205d:	83 c0 04             	add    $0x4,%eax
  802060:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802063:	8b 45 0c             	mov    0xc(%ebp),%eax
  802066:	83 ec 08             	sub    $0x8,%esp
  802069:	ff 75 f4             	pushl  -0xc(%ebp)
  80206c:	50                   	push   %eax
  80206d:	e8 34 ff ff ff       	call   801fa6 <vcprintf>
  802072:	83 c4 10             	add    $0x10,%esp
  802075:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802078:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  80207f:	07 00 00 

	return cnt;
  802082:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802085:	c9                   	leave  
  802086:	c3                   	ret    

00802087 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802087:	55                   	push   %ebp
  802088:	89 e5                	mov    %esp,%ebp
  80208a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80208d:	e8 61 17 00 00       	call   8037f3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802092:	8d 45 0c             	lea    0xc(%ebp),%eax
  802095:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802098:	8b 45 08             	mov    0x8(%ebp),%eax
  80209b:	83 ec 08             	sub    $0x8,%esp
  80209e:	ff 75 f4             	pushl  -0xc(%ebp)
  8020a1:	50                   	push   %eax
  8020a2:	e8 ff fe ff ff       	call   801fa6 <vcprintf>
  8020a7:	83 c4 10             	add    $0x10,%esp
  8020aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8020ad:	e8 5b 17 00 00       	call   80380d <sys_unlock_cons>
	return cnt;
  8020b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8020b5:	c9                   	leave  
  8020b6:	c3                   	ret    

008020b7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8020b7:	55                   	push   %ebp
  8020b8:	89 e5                	mov    %esp,%ebp
  8020ba:	53                   	push   %ebx
  8020bb:	83 ec 14             	sub    $0x14,%esp
  8020be:	8b 45 10             	mov    0x10(%ebp),%eax
  8020c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8020c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8020ca:	8b 45 18             	mov    0x18(%ebp),%eax
  8020cd:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020d5:	77 55                	ja     80212c <printnum+0x75>
  8020d7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020da:	72 05                	jb     8020e1 <printnum+0x2a>
  8020dc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020df:	77 4b                	ja     80212c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8020e1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8020e4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8020e7:	8b 45 18             	mov    0x18(%ebp),%eax
  8020ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8020ef:	52                   	push   %edx
  8020f0:	50                   	push   %eax
  8020f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8020f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8020f7:	e8 54 27 00 00       	call   804850 <__udivdi3>
  8020fc:	83 c4 10             	add    $0x10,%esp
  8020ff:	83 ec 04             	sub    $0x4,%esp
  802102:	ff 75 20             	pushl  0x20(%ebp)
  802105:	53                   	push   %ebx
  802106:	ff 75 18             	pushl  0x18(%ebp)
  802109:	52                   	push   %edx
  80210a:	50                   	push   %eax
  80210b:	ff 75 0c             	pushl  0xc(%ebp)
  80210e:	ff 75 08             	pushl  0x8(%ebp)
  802111:	e8 a1 ff ff ff       	call   8020b7 <printnum>
  802116:	83 c4 20             	add    $0x20,%esp
  802119:	eb 1a                	jmp    802135 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80211b:	83 ec 08             	sub    $0x8,%esp
  80211e:	ff 75 0c             	pushl  0xc(%ebp)
  802121:	ff 75 20             	pushl  0x20(%ebp)
  802124:	8b 45 08             	mov    0x8(%ebp),%eax
  802127:	ff d0                	call   *%eax
  802129:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80212c:	ff 4d 1c             	decl   0x1c(%ebp)
  80212f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802133:	7f e6                	jg     80211b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802135:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802138:	bb 00 00 00 00       	mov    $0x0,%ebx
  80213d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802140:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802143:	53                   	push   %ebx
  802144:	51                   	push   %ecx
  802145:	52                   	push   %edx
  802146:	50                   	push   %eax
  802147:	e8 14 28 00 00       	call   804960 <__umoddi3>
  80214c:	83 c4 10             	add    $0x10,%esp
  80214f:	05 34 5b 80 00       	add    $0x805b34,%eax
  802154:	8a 00                	mov    (%eax),%al
  802156:	0f be c0             	movsbl %al,%eax
  802159:	83 ec 08             	sub    $0x8,%esp
  80215c:	ff 75 0c             	pushl  0xc(%ebp)
  80215f:	50                   	push   %eax
  802160:	8b 45 08             	mov    0x8(%ebp),%eax
  802163:	ff d0                	call   *%eax
  802165:	83 c4 10             	add    $0x10,%esp
}
  802168:	90                   	nop
  802169:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80216c:	c9                   	leave  
  80216d:	c3                   	ret    

0080216e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80216e:	55                   	push   %ebp
  80216f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802171:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802175:	7e 1c                	jle    802193 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802177:	8b 45 08             	mov    0x8(%ebp),%eax
  80217a:	8b 00                	mov    (%eax),%eax
  80217c:	8d 50 08             	lea    0x8(%eax),%edx
  80217f:	8b 45 08             	mov    0x8(%ebp),%eax
  802182:	89 10                	mov    %edx,(%eax)
  802184:	8b 45 08             	mov    0x8(%ebp),%eax
  802187:	8b 00                	mov    (%eax),%eax
  802189:	83 e8 08             	sub    $0x8,%eax
  80218c:	8b 50 04             	mov    0x4(%eax),%edx
  80218f:	8b 00                	mov    (%eax),%eax
  802191:	eb 40                	jmp    8021d3 <getuint+0x65>
	else if (lflag)
  802193:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802197:	74 1e                	je     8021b7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802199:	8b 45 08             	mov    0x8(%ebp),%eax
  80219c:	8b 00                	mov    (%eax),%eax
  80219e:	8d 50 04             	lea    0x4(%eax),%edx
  8021a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a4:	89 10                	mov    %edx,(%eax)
  8021a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a9:	8b 00                	mov    (%eax),%eax
  8021ab:	83 e8 04             	sub    $0x4,%eax
  8021ae:	8b 00                	mov    (%eax),%eax
  8021b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8021b5:	eb 1c                	jmp    8021d3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8021b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ba:	8b 00                	mov    (%eax),%eax
  8021bc:	8d 50 04             	lea    0x4(%eax),%edx
  8021bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c2:	89 10                	mov    %edx,(%eax)
  8021c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c7:	8b 00                	mov    (%eax),%eax
  8021c9:	83 e8 04             	sub    $0x4,%eax
  8021cc:	8b 00                	mov    (%eax),%eax
  8021ce:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8021d3:	5d                   	pop    %ebp
  8021d4:	c3                   	ret    

008021d5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8021d5:	55                   	push   %ebp
  8021d6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8021d8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8021dc:	7e 1c                	jle    8021fa <getint+0x25>
		return va_arg(*ap, long long);
  8021de:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e1:	8b 00                	mov    (%eax),%eax
  8021e3:	8d 50 08             	lea    0x8(%eax),%edx
  8021e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e9:	89 10                	mov    %edx,(%eax)
  8021eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ee:	8b 00                	mov    (%eax),%eax
  8021f0:	83 e8 08             	sub    $0x8,%eax
  8021f3:	8b 50 04             	mov    0x4(%eax),%edx
  8021f6:	8b 00                	mov    (%eax),%eax
  8021f8:	eb 38                	jmp    802232 <getint+0x5d>
	else if (lflag)
  8021fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021fe:	74 1a                	je     80221a <getint+0x45>
		return va_arg(*ap, long);
  802200:	8b 45 08             	mov    0x8(%ebp),%eax
  802203:	8b 00                	mov    (%eax),%eax
  802205:	8d 50 04             	lea    0x4(%eax),%edx
  802208:	8b 45 08             	mov    0x8(%ebp),%eax
  80220b:	89 10                	mov    %edx,(%eax)
  80220d:	8b 45 08             	mov    0x8(%ebp),%eax
  802210:	8b 00                	mov    (%eax),%eax
  802212:	83 e8 04             	sub    $0x4,%eax
  802215:	8b 00                	mov    (%eax),%eax
  802217:	99                   	cltd   
  802218:	eb 18                	jmp    802232 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80221a:	8b 45 08             	mov    0x8(%ebp),%eax
  80221d:	8b 00                	mov    (%eax),%eax
  80221f:	8d 50 04             	lea    0x4(%eax),%edx
  802222:	8b 45 08             	mov    0x8(%ebp),%eax
  802225:	89 10                	mov    %edx,(%eax)
  802227:	8b 45 08             	mov    0x8(%ebp),%eax
  80222a:	8b 00                	mov    (%eax),%eax
  80222c:	83 e8 04             	sub    $0x4,%eax
  80222f:	8b 00                	mov    (%eax),%eax
  802231:	99                   	cltd   
}
  802232:	5d                   	pop    %ebp
  802233:	c3                   	ret    

00802234 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802234:	55                   	push   %ebp
  802235:	89 e5                	mov    %esp,%ebp
  802237:	56                   	push   %esi
  802238:	53                   	push   %ebx
  802239:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80223c:	eb 17                	jmp    802255 <vprintfmt+0x21>
			if (ch == '\0')
  80223e:	85 db                	test   %ebx,%ebx
  802240:	0f 84 c1 03 00 00    	je     802607 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802246:	83 ec 08             	sub    $0x8,%esp
  802249:	ff 75 0c             	pushl  0xc(%ebp)
  80224c:	53                   	push   %ebx
  80224d:	8b 45 08             	mov    0x8(%ebp),%eax
  802250:	ff d0                	call   *%eax
  802252:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802255:	8b 45 10             	mov    0x10(%ebp),%eax
  802258:	8d 50 01             	lea    0x1(%eax),%edx
  80225b:	89 55 10             	mov    %edx,0x10(%ebp)
  80225e:	8a 00                	mov    (%eax),%al
  802260:	0f b6 d8             	movzbl %al,%ebx
  802263:	83 fb 25             	cmp    $0x25,%ebx
  802266:	75 d6                	jne    80223e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802268:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80226c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802273:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80227a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802281:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802288:	8b 45 10             	mov    0x10(%ebp),%eax
  80228b:	8d 50 01             	lea    0x1(%eax),%edx
  80228e:	89 55 10             	mov    %edx,0x10(%ebp)
  802291:	8a 00                	mov    (%eax),%al
  802293:	0f b6 d8             	movzbl %al,%ebx
  802296:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802299:	83 f8 5b             	cmp    $0x5b,%eax
  80229c:	0f 87 3d 03 00 00    	ja     8025df <vprintfmt+0x3ab>
  8022a2:	8b 04 85 58 5b 80 00 	mov    0x805b58(,%eax,4),%eax
  8022a9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8022ab:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8022af:	eb d7                	jmp    802288 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8022b1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8022b5:	eb d1                	jmp    802288 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8022b7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8022be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022c1:	89 d0                	mov    %edx,%eax
  8022c3:	c1 e0 02             	shl    $0x2,%eax
  8022c6:	01 d0                	add    %edx,%eax
  8022c8:	01 c0                	add    %eax,%eax
  8022ca:	01 d8                	add    %ebx,%eax
  8022cc:	83 e8 30             	sub    $0x30,%eax
  8022cf:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8022d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8022d5:	8a 00                	mov    (%eax),%al
  8022d7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8022da:	83 fb 2f             	cmp    $0x2f,%ebx
  8022dd:	7e 3e                	jle    80231d <vprintfmt+0xe9>
  8022df:	83 fb 39             	cmp    $0x39,%ebx
  8022e2:	7f 39                	jg     80231d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8022e4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8022e7:	eb d5                	jmp    8022be <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8022e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8022ec:	83 c0 04             	add    $0x4,%eax
  8022ef:	89 45 14             	mov    %eax,0x14(%ebp)
  8022f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f5:	83 e8 04             	sub    $0x4,%eax
  8022f8:	8b 00                	mov    (%eax),%eax
  8022fa:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8022fd:	eb 1f                	jmp    80231e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8022ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802303:	79 83                	jns    802288 <vprintfmt+0x54>
				width = 0;
  802305:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80230c:	e9 77 ff ff ff       	jmp    802288 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802311:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802318:	e9 6b ff ff ff       	jmp    802288 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80231d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80231e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802322:	0f 89 60 ff ff ff    	jns    802288 <vprintfmt+0x54>
				width = precision, precision = -1;
  802328:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80232b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80232e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802335:	e9 4e ff ff ff       	jmp    802288 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80233a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80233d:	e9 46 ff ff ff       	jmp    802288 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802342:	8b 45 14             	mov    0x14(%ebp),%eax
  802345:	83 c0 04             	add    $0x4,%eax
  802348:	89 45 14             	mov    %eax,0x14(%ebp)
  80234b:	8b 45 14             	mov    0x14(%ebp),%eax
  80234e:	83 e8 04             	sub    $0x4,%eax
  802351:	8b 00                	mov    (%eax),%eax
  802353:	83 ec 08             	sub    $0x8,%esp
  802356:	ff 75 0c             	pushl  0xc(%ebp)
  802359:	50                   	push   %eax
  80235a:	8b 45 08             	mov    0x8(%ebp),%eax
  80235d:	ff d0                	call   *%eax
  80235f:	83 c4 10             	add    $0x10,%esp
			break;
  802362:	e9 9b 02 00 00       	jmp    802602 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802367:	8b 45 14             	mov    0x14(%ebp),%eax
  80236a:	83 c0 04             	add    $0x4,%eax
  80236d:	89 45 14             	mov    %eax,0x14(%ebp)
  802370:	8b 45 14             	mov    0x14(%ebp),%eax
  802373:	83 e8 04             	sub    $0x4,%eax
  802376:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802378:	85 db                	test   %ebx,%ebx
  80237a:	79 02                	jns    80237e <vprintfmt+0x14a>
				err = -err;
  80237c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80237e:	83 fb 64             	cmp    $0x64,%ebx
  802381:	7f 0b                	jg     80238e <vprintfmt+0x15a>
  802383:	8b 34 9d a0 59 80 00 	mov    0x8059a0(,%ebx,4),%esi
  80238a:	85 f6                	test   %esi,%esi
  80238c:	75 19                	jne    8023a7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80238e:	53                   	push   %ebx
  80238f:	68 45 5b 80 00       	push   $0x805b45
  802394:	ff 75 0c             	pushl  0xc(%ebp)
  802397:	ff 75 08             	pushl  0x8(%ebp)
  80239a:	e8 70 02 00 00       	call   80260f <printfmt>
  80239f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8023a2:	e9 5b 02 00 00       	jmp    802602 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8023a7:	56                   	push   %esi
  8023a8:	68 4e 5b 80 00       	push   $0x805b4e
  8023ad:	ff 75 0c             	pushl  0xc(%ebp)
  8023b0:	ff 75 08             	pushl  0x8(%ebp)
  8023b3:	e8 57 02 00 00       	call   80260f <printfmt>
  8023b8:	83 c4 10             	add    $0x10,%esp
			break;
  8023bb:	e9 42 02 00 00       	jmp    802602 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8023c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c3:	83 c0 04             	add    $0x4,%eax
  8023c6:	89 45 14             	mov    %eax,0x14(%ebp)
  8023c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cc:	83 e8 04             	sub    $0x4,%eax
  8023cf:	8b 30                	mov    (%eax),%esi
  8023d1:	85 f6                	test   %esi,%esi
  8023d3:	75 05                	jne    8023da <vprintfmt+0x1a6>
				p = "(null)";
  8023d5:	be 51 5b 80 00       	mov    $0x805b51,%esi
			if (width > 0 && padc != '-')
  8023da:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023de:	7e 6d                	jle    80244d <vprintfmt+0x219>
  8023e0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8023e4:	74 67                	je     80244d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8023e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e9:	83 ec 08             	sub    $0x8,%esp
  8023ec:	50                   	push   %eax
  8023ed:	56                   	push   %esi
  8023ee:	e8 1e 03 00 00       	call   802711 <strnlen>
  8023f3:	83 c4 10             	add    $0x10,%esp
  8023f6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8023f9:	eb 16                	jmp    802411 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8023fb:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8023ff:	83 ec 08             	sub    $0x8,%esp
  802402:	ff 75 0c             	pushl  0xc(%ebp)
  802405:	50                   	push   %eax
  802406:	8b 45 08             	mov    0x8(%ebp),%eax
  802409:	ff d0                	call   *%eax
  80240b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80240e:	ff 4d e4             	decl   -0x1c(%ebp)
  802411:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802415:	7f e4                	jg     8023fb <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802417:	eb 34                	jmp    80244d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802419:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80241d:	74 1c                	je     80243b <vprintfmt+0x207>
  80241f:	83 fb 1f             	cmp    $0x1f,%ebx
  802422:	7e 05                	jle    802429 <vprintfmt+0x1f5>
  802424:	83 fb 7e             	cmp    $0x7e,%ebx
  802427:	7e 12                	jle    80243b <vprintfmt+0x207>
					putch('?', putdat);
  802429:	83 ec 08             	sub    $0x8,%esp
  80242c:	ff 75 0c             	pushl  0xc(%ebp)
  80242f:	6a 3f                	push   $0x3f
  802431:	8b 45 08             	mov    0x8(%ebp),%eax
  802434:	ff d0                	call   *%eax
  802436:	83 c4 10             	add    $0x10,%esp
  802439:	eb 0f                	jmp    80244a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80243b:	83 ec 08             	sub    $0x8,%esp
  80243e:	ff 75 0c             	pushl  0xc(%ebp)
  802441:	53                   	push   %ebx
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	ff d0                	call   *%eax
  802447:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80244a:	ff 4d e4             	decl   -0x1c(%ebp)
  80244d:	89 f0                	mov    %esi,%eax
  80244f:	8d 70 01             	lea    0x1(%eax),%esi
  802452:	8a 00                	mov    (%eax),%al
  802454:	0f be d8             	movsbl %al,%ebx
  802457:	85 db                	test   %ebx,%ebx
  802459:	74 24                	je     80247f <vprintfmt+0x24b>
  80245b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80245f:	78 b8                	js     802419 <vprintfmt+0x1e5>
  802461:	ff 4d e0             	decl   -0x20(%ebp)
  802464:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802468:	79 af                	jns    802419 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80246a:	eb 13                	jmp    80247f <vprintfmt+0x24b>
				putch(' ', putdat);
  80246c:	83 ec 08             	sub    $0x8,%esp
  80246f:	ff 75 0c             	pushl  0xc(%ebp)
  802472:	6a 20                	push   $0x20
  802474:	8b 45 08             	mov    0x8(%ebp),%eax
  802477:	ff d0                	call   *%eax
  802479:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80247c:	ff 4d e4             	decl   -0x1c(%ebp)
  80247f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802483:	7f e7                	jg     80246c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802485:	e9 78 01 00 00       	jmp    802602 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80248a:	83 ec 08             	sub    $0x8,%esp
  80248d:	ff 75 e8             	pushl  -0x18(%ebp)
  802490:	8d 45 14             	lea    0x14(%ebp),%eax
  802493:	50                   	push   %eax
  802494:	e8 3c fd ff ff       	call   8021d5 <getint>
  802499:	83 c4 10             	add    $0x10,%esp
  80249c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80249f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8024a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024a8:	85 d2                	test   %edx,%edx
  8024aa:	79 23                	jns    8024cf <vprintfmt+0x29b>
				putch('-', putdat);
  8024ac:	83 ec 08             	sub    $0x8,%esp
  8024af:	ff 75 0c             	pushl  0xc(%ebp)
  8024b2:	6a 2d                	push   $0x2d
  8024b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b7:	ff d0                	call   *%eax
  8024b9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8024bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024c2:	f7 d8                	neg    %eax
  8024c4:	83 d2 00             	adc    $0x0,%edx
  8024c7:	f7 da                	neg    %edx
  8024c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8024cf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024d6:	e9 bc 00 00 00       	jmp    802597 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8024db:	83 ec 08             	sub    $0x8,%esp
  8024de:	ff 75 e8             	pushl  -0x18(%ebp)
  8024e1:	8d 45 14             	lea    0x14(%ebp),%eax
  8024e4:	50                   	push   %eax
  8024e5:	e8 84 fc ff ff       	call   80216e <getuint>
  8024ea:	83 c4 10             	add    $0x10,%esp
  8024ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8024f3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024fa:	e9 98 00 00 00       	jmp    802597 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8024ff:	83 ec 08             	sub    $0x8,%esp
  802502:	ff 75 0c             	pushl  0xc(%ebp)
  802505:	6a 58                	push   $0x58
  802507:	8b 45 08             	mov    0x8(%ebp),%eax
  80250a:	ff d0                	call   *%eax
  80250c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80250f:	83 ec 08             	sub    $0x8,%esp
  802512:	ff 75 0c             	pushl  0xc(%ebp)
  802515:	6a 58                	push   $0x58
  802517:	8b 45 08             	mov    0x8(%ebp),%eax
  80251a:	ff d0                	call   *%eax
  80251c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80251f:	83 ec 08             	sub    $0x8,%esp
  802522:	ff 75 0c             	pushl  0xc(%ebp)
  802525:	6a 58                	push   $0x58
  802527:	8b 45 08             	mov    0x8(%ebp),%eax
  80252a:	ff d0                	call   *%eax
  80252c:	83 c4 10             	add    $0x10,%esp
			break;
  80252f:	e9 ce 00 00 00       	jmp    802602 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802534:	83 ec 08             	sub    $0x8,%esp
  802537:	ff 75 0c             	pushl  0xc(%ebp)
  80253a:	6a 30                	push   $0x30
  80253c:	8b 45 08             	mov    0x8(%ebp),%eax
  80253f:	ff d0                	call   *%eax
  802541:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802544:	83 ec 08             	sub    $0x8,%esp
  802547:	ff 75 0c             	pushl  0xc(%ebp)
  80254a:	6a 78                	push   $0x78
  80254c:	8b 45 08             	mov    0x8(%ebp),%eax
  80254f:	ff d0                	call   *%eax
  802551:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802554:	8b 45 14             	mov    0x14(%ebp),%eax
  802557:	83 c0 04             	add    $0x4,%eax
  80255a:	89 45 14             	mov    %eax,0x14(%ebp)
  80255d:	8b 45 14             	mov    0x14(%ebp),%eax
  802560:	83 e8 04             	sub    $0x4,%eax
  802563:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802565:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802568:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80256f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802576:	eb 1f                	jmp    802597 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802578:	83 ec 08             	sub    $0x8,%esp
  80257b:	ff 75 e8             	pushl  -0x18(%ebp)
  80257e:	8d 45 14             	lea    0x14(%ebp),%eax
  802581:	50                   	push   %eax
  802582:	e8 e7 fb ff ff       	call   80216e <getuint>
  802587:	83 c4 10             	add    $0x10,%esp
  80258a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80258d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802590:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802597:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80259b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80259e:	83 ec 04             	sub    $0x4,%esp
  8025a1:	52                   	push   %edx
  8025a2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8025a5:	50                   	push   %eax
  8025a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8025a9:	ff 75 f0             	pushl  -0x10(%ebp)
  8025ac:	ff 75 0c             	pushl  0xc(%ebp)
  8025af:	ff 75 08             	pushl  0x8(%ebp)
  8025b2:	e8 00 fb ff ff       	call   8020b7 <printnum>
  8025b7:	83 c4 20             	add    $0x20,%esp
			break;
  8025ba:	eb 46                	jmp    802602 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8025bc:	83 ec 08             	sub    $0x8,%esp
  8025bf:	ff 75 0c             	pushl  0xc(%ebp)
  8025c2:	53                   	push   %ebx
  8025c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c6:	ff d0                	call   *%eax
  8025c8:	83 c4 10             	add    $0x10,%esp
			break;
  8025cb:	eb 35                	jmp    802602 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8025cd:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8025d4:	eb 2c                	jmp    802602 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8025d6:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8025dd:	eb 23                	jmp    802602 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8025df:	83 ec 08             	sub    $0x8,%esp
  8025e2:	ff 75 0c             	pushl  0xc(%ebp)
  8025e5:	6a 25                	push   $0x25
  8025e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ea:	ff d0                	call   *%eax
  8025ec:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8025ef:	ff 4d 10             	decl   0x10(%ebp)
  8025f2:	eb 03                	jmp    8025f7 <vprintfmt+0x3c3>
  8025f4:	ff 4d 10             	decl   0x10(%ebp)
  8025f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8025fa:	48                   	dec    %eax
  8025fb:	8a 00                	mov    (%eax),%al
  8025fd:	3c 25                	cmp    $0x25,%al
  8025ff:	75 f3                	jne    8025f4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802601:	90                   	nop
		}
	}
  802602:	e9 35 fc ff ff       	jmp    80223c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802607:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802608:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80260b:	5b                   	pop    %ebx
  80260c:	5e                   	pop    %esi
  80260d:	5d                   	pop    %ebp
  80260e:	c3                   	ret    

0080260f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80260f:	55                   	push   %ebp
  802610:	89 e5                	mov    %esp,%ebp
  802612:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802615:	8d 45 10             	lea    0x10(%ebp),%eax
  802618:	83 c0 04             	add    $0x4,%eax
  80261b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80261e:	8b 45 10             	mov    0x10(%ebp),%eax
  802621:	ff 75 f4             	pushl  -0xc(%ebp)
  802624:	50                   	push   %eax
  802625:	ff 75 0c             	pushl  0xc(%ebp)
  802628:	ff 75 08             	pushl  0x8(%ebp)
  80262b:	e8 04 fc ff ff       	call   802234 <vprintfmt>
  802630:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802633:	90                   	nop
  802634:	c9                   	leave  
  802635:	c3                   	ret    

00802636 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802636:	55                   	push   %ebp
  802637:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263c:	8b 40 08             	mov    0x8(%eax),%eax
  80263f:	8d 50 01             	lea    0x1(%eax),%edx
  802642:	8b 45 0c             	mov    0xc(%ebp),%eax
  802645:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802648:	8b 45 0c             	mov    0xc(%ebp),%eax
  80264b:	8b 10                	mov    (%eax),%edx
  80264d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802650:	8b 40 04             	mov    0x4(%eax),%eax
  802653:	39 c2                	cmp    %eax,%edx
  802655:	73 12                	jae    802669 <sprintputch+0x33>
		*b->buf++ = ch;
  802657:	8b 45 0c             	mov    0xc(%ebp),%eax
  80265a:	8b 00                	mov    (%eax),%eax
  80265c:	8d 48 01             	lea    0x1(%eax),%ecx
  80265f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802662:	89 0a                	mov    %ecx,(%edx)
  802664:	8b 55 08             	mov    0x8(%ebp),%edx
  802667:	88 10                	mov    %dl,(%eax)
}
  802669:	90                   	nop
  80266a:	5d                   	pop    %ebp
  80266b:	c3                   	ret    

0080266c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80266c:	55                   	push   %ebp
  80266d:	89 e5                	mov    %esp,%ebp
  80266f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802672:	8b 45 08             	mov    0x8(%ebp),%eax
  802675:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802678:	8b 45 0c             	mov    0xc(%ebp),%eax
  80267b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80267e:	8b 45 08             	mov    0x8(%ebp),%eax
  802681:	01 d0                	add    %edx,%eax
  802683:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802686:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80268d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802691:	74 06                	je     802699 <vsnprintf+0x2d>
  802693:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802697:	7f 07                	jg     8026a0 <vsnprintf+0x34>
		return -E_INVAL;
  802699:	b8 03 00 00 00       	mov    $0x3,%eax
  80269e:	eb 20                	jmp    8026c0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8026a0:	ff 75 14             	pushl  0x14(%ebp)
  8026a3:	ff 75 10             	pushl  0x10(%ebp)
  8026a6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8026a9:	50                   	push   %eax
  8026aa:	68 36 26 80 00       	push   $0x802636
  8026af:	e8 80 fb ff ff       	call   802234 <vprintfmt>
  8026b4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8026b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ba:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8026bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8026c0:	c9                   	leave  
  8026c1:	c3                   	ret    

008026c2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8026c2:	55                   	push   %ebp
  8026c3:	89 e5                	mov    %esp,%ebp
  8026c5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8026c8:	8d 45 10             	lea    0x10(%ebp),%eax
  8026cb:	83 c0 04             	add    $0x4,%eax
  8026ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8026d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8026d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8026d7:	50                   	push   %eax
  8026d8:	ff 75 0c             	pushl  0xc(%ebp)
  8026db:	ff 75 08             	pushl  0x8(%ebp)
  8026de:	e8 89 ff ff ff       	call   80266c <vsnprintf>
  8026e3:	83 c4 10             	add    $0x10,%esp
  8026e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8026e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026ec:	c9                   	leave  
  8026ed:	c3                   	ret    

008026ee <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8026ee:	55                   	push   %ebp
  8026ef:	89 e5                	mov    %esp,%ebp
  8026f1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8026f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026fb:	eb 06                	jmp    802703 <strlen+0x15>
		n++;
  8026fd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802700:	ff 45 08             	incl   0x8(%ebp)
  802703:	8b 45 08             	mov    0x8(%ebp),%eax
  802706:	8a 00                	mov    (%eax),%al
  802708:	84 c0                	test   %al,%al
  80270a:	75 f1                	jne    8026fd <strlen+0xf>
		n++;
	return n;
  80270c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80270f:	c9                   	leave  
  802710:	c3                   	ret    

00802711 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802711:	55                   	push   %ebp
  802712:	89 e5                	mov    %esp,%ebp
  802714:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802717:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80271e:	eb 09                	jmp    802729 <strnlen+0x18>
		n++;
  802720:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802723:	ff 45 08             	incl   0x8(%ebp)
  802726:	ff 4d 0c             	decl   0xc(%ebp)
  802729:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80272d:	74 09                	je     802738 <strnlen+0x27>
  80272f:	8b 45 08             	mov    0x8(%ebp),%eax
  802732:	8a 00                	mov    (%eax),%al
  802734:	84 c0                	test   %al,%al
  802736:	75 e8                	jne    802720 <strnlen+0xf>
		n++;
	return n;
  802738:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
  802740:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802743:	8b 45 08             	mov    0x8(%ebp),%eax
  802746:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802749:	90                   	nop
  80274a:	8b 45 08             	mov    0x8(%ebp),%eax
  80274d:	8d 50 01             	lea    0x1(%eax),%edx
  802750:	89 55 08             	mov    %edx,0x8(%ebp)
  802753:	8b 55 0c             	mov    0xc(%ebp),%edx
  802756:	8d 4a 01             	lea    0x1(%edx),%ecx
  802759:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80275c:	8a 12                	mov    (%edx),%dl
  80275e:	88 10                	mov    %dl,(%eax)
  802760:	8a 00                	mov    (%eax),%al
  802762:	84 c0                	test   %al,%al
  802764:	75 e4                	jne    80274a <strcpy+0xd>
		/* do nothing */;
	return ret;
  802766:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802769:	c9                   	leave  
  80276a:	c3                   	ret    

0080276b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80276b:	55                   	push   %ebp
  80276c:	89 e5                	mov    %esp,%ebp
  80276e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802771:	8b 45 08             	mov    0x8(%ebp),%eax
  802774:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802777:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80277e:	eb 1f                	jmp    80279f <strncpy+0x34>
		*dst++ = *src;
  802780:	8b 45 08             	mov    0x8(%ebp),%eax
  802783:	8d 50 01             	lea    0x1(%eax),%edx
  802786:	89 55 08             	mov    %edx,0x8(%ebp)
  802789:	8b 55 0c             	mov    0xc(%ebp),%edx
  80278c:	8a 12                	mov    (%edx),%dl
  80278e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802790:	8b 45 0c             	mov    0xc(%ebp),%eax
  802793:	8a 00                	mov    (%eax),%al
  802795:	84 c0                	test   %al,%al
  802797:	74 03                	je     80279c <strncpy+0x31>
			src++;
  802799:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80279c:	ff 45 fc             	incl   -0x4(%ebp)
  80279f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027a2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8027a5:	72 d9                	jb     802780 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8027a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8027aa:	c9                   	leave  
  8027ab:	c3                   	ret    

008027ac <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8027ac:	55                   	push   %ebp
  8027ad:	89 e5                	mov    %esp,%ebp
  8027af:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8027b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8027b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027bc:	74 30                	je     8027ee <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8027be:	eb 16                	jmp    8027d6 <strlcpy+0x2a>
			*dst++ = *src++;
  8027c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c3:	8d 50 01             	lea    0x1(%eax),%edx
  8027c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8027c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027cc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027cf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8027d2:	8a 12                	mov    (%edx),%dl
  8027d4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8027d6:	ff 4d 10             	decl   0x10(%ebp)
  8027d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027dd:	74 09                	je     8027e8 <strlcpy+0x3c>
  8027df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027e2:	8a 00                	mov    (%eax),%al
  8027e4:	84 c0                	test   %al,%al
  8027e6:	75 d8                	jne    8027c0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8027e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027eb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8027ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8027f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f4:	29 c2                	sub    %eax,%edx
  8027f6:	89 d0                	mov    %edx,%eax
}
  8027f8:	c9                   	leave  
  8027f9:	c3                   	ret    

008027fa <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8027fa:	55                   	push   %ebp
  8027fb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8027fd:	eb 06                	jmp    802805 <strcmp+0xb>
		p++, q++;
  8027ff:	ff 45 08             	incl   0x8(%ebp)
  802802:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802805:	8b 45 08             	mov    0x8(%ebp),%eax
  802808:	8a 00                	mov    (%eax),%al
  80280a:	84 c0                	test   %al,%al
  80280c:	74 0e                	je     80281c <strcmp+0x22>
  80280e:	8b 45 08             	mov    0x8(%ebp),%eax
  802811:	8a 10                	mov    (%eax),%dl
  802813:	8b 45 0c             	mov    0xc(%ebp),%eax
  802816:	8a 00                	mov    (%eax),%al
  802818:	38 c2                	cmp    %al,%dl
  80281a:	74 e3                	je     8027ff <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80281c:	8b 45 08             	mov    0x8(%ebp),%eax
  80281f:	8a 00                	mov    (%eax),%al
  802821:	0f b6 d0             	movzbl %al,%edx
  802824:	8b 45 0c             	mov    0xc(%ebp),%eax
  802827:	8a 00                	mov    (%eax),%al
  802829:	0f b6 c0             	movzbl %al,%eax
  80282c:	29 c2                	sub    %eax,%edx
  80282e:	89 d0                	mov    %edx,%eax
}
  802830:	5d                   	pop    %ebp
  802831:	c3                   	ret    

00802832 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802832:	55                   	push   %ebp
  802833:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802835:	eb 09                	jmp    802840 <strncmp+0xe>
		n--, p++, q++;
  802837:	ff 4d 10             	decl   0x10(%ebp)
  80283a:	ff 45 08             	incl   0x8(%ebp)
  80283d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802840:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802844:	74 17                	je     80285d <strncmp+0x2b>
  802846:	8b 45 08             	mov    0x8(%ebp),%eax
  802849:	8a 00                	mov    (%eax),%al
  80284b:	84 c0                	test   %al,%al
  80284d:	74 0e                	je     80285d <strncmp+0x2b>
  80284f:	8b 45 08             	mov    0x8(%ebp),%eax
  802852:	8a 10                	mov    (%eax),%dl
  802854:	8b 45 0c             	mov    0xc(%ebp),%eax
  802857:	8a 00                	mov    (%eax),%al
  802859:	38 c2                	cmp    %al,%dl
  80285b:	74 da                	je     802837 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80285d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802861:	75 07                	jne    80286a <strncmp+0x38>
		return 0;
  802863:	b8 00 00 00 00       	mov    $0x0,%eax
  802868:	eb 14                	jmp    80287e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80286a:	8b 45 08             	mov    0x8(%ebp),%eax
  80286d:	8a 00                	mov    (%eax),%al
  80286f:	0f b6 d0             	movzbl %al,%edx
  802872:	8b 45 0c             	mov    0xc(%ebp),%eax
  802875:	8a 00                	mov    (%eax),%al
  802877:	0f b6 c0             	movzbl %al,%eax
  80287a:	29 c2                	sub    %eax,%edx
  80287c:	89 d0                	mov    %edx,%eax
}
  80287e:	5d                   	pop    %ebp
  80287f:	c3                   	ret    

00802880 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802880:	55                   	push   %ebp
  802881:	89 e5                	mov    %esp,%ebp
  802883:	83 ec 04             	sub    $0x4,%esp
  802886:	8b 45 0c             	mov    0xc(%ebp),%eax
  802889:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80288c:	eb 12                	jmp    8028a0 <strchr+0x20>
		if (*s == c)
  80288e:	8b 45 08             	mov    0x8(%ebp),%eax
  802891:	8a 00                	mov    (%eax),%al
  802893:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802896:	75 05                	jne    80289d <strchr+0x1d>
			return (char *) s;
  802898:	8b 45 08             	mov    0x8(%ebp),%eax
  80289b:	eb 11                	jmp    8028ae <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80289d:	ff 45 08             	incl   0x8(%ebp)
  8028a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a3:	8a 00                	mov    (%eax),%al
  8028a5:	84 c0                	test   %al,%al
  8028a7:	75 e5                	jne    80288e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8028a9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8028ae:	c9                   	leave  
  8028af:	c3                   	ret    

008028b0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8028b0:	55                   	push   %ebp
  8028b1:	89 e5                	mov    %esp,%ebp
  8028b3:	83 ec 04             	sub    $0x4,%esp
  8028b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8028bc:	eb 0d                	jmp    8028cb <strfind+0x1b>
		if (*s == c)
  8028be:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c1:	8a 00                	mov    (%eax),%al
  8028c3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8028c6:	74 0e                	je     8028d6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8028c8:	ff 45 08             	incl   0x8(%ebp)
  8028cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ce:	8a 00                	mov    (%eax),%al
  8028d0:	84 c0                	test   %al,%al
  8028d2:	75 ea                	jne    8028be <strfind+0xe>
  8028d4:	eb 01                	jmp    8028d7 <strfind+0x27>
		if (*s == c)
			break;
  8028d6:	90                   	nop
	return (char *) s;
  8028d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028da:	c9                   	leave  
  8028db:	c3                   	ret    

008028dc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8028dc:	55                   	push   %ebp
  8028dd:	89 e5                	mov    %esp,%ebp
  8028df:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8028e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8028e8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028ec:	76 63                	jbe    802951 <memset+0x75>
		uint64 data_block = c;
  8028ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028f1:	99                   	cltd   
  8028f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028f5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8028f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028fe:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802902:	c1 e0 08             	shl    $0x8,%eax
  802905:	09 45 f0             	or     %eax,-0x10(%ebp)
  802908:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80290b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80290e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802911:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802915:	c1 e0 10             	shl    $0x10,%eax
  802918:	09 45 f0             	or     %eax,-0x10(%ebp)
  80291b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80291e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802921:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802924:	89 c2                	mov    %eax,%edx
  802926:	b8 00 00 00 00       	mov    $0x0,%eax
  80292b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80292e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802931:	eb 18                	jmp    80294b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802933:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802936:	8d 41 08             	lea    0x8(%ecx),%eax
  802939:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80293c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802942:	89 01                	mov    %eax,(%ecx)
  802944:	89 51 04             	mov    %edx,0x4(%ecx)
  802947:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80294b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80294f:	77 e2                	ja     802933 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802951:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802955:	74 23                	je     80297a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802957:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80295a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80295d:	eb 0e                	jmp    80296d <memset+0x91>
			*p8++ = (uint8)c;
  80295f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802962:	8d 50 01             	lea    0x1(%eax),%edx
  802965:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802968:	8b 55 0c             	mov    0xc(%ebp),%edx
  80296b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80296d:	8b 45 10             	mov    0x10(%ebp),%eax
  802970:	8d 50 ff             	lea    -0x1(%eax),%edx
  802973:	89 55 10             	mov    %edx,0x10(%ebp)
  802976:	85 c0                	test   %eax,%eax
  802978:	75 e5                	jne    80295f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80297a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80297d:	c9                   	leave  
  80297e:	c3                   	ret    

0080297f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80297f:	55                   	push   %ebp
  802980:	89 e5                	mov    %esp,%ebp
  802982:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802985:	8b 45 0c             	mov    0xc(%ebp),%eax
  802988:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80298b:	8b 45 08             	mov    0x8(%ebp),%eax
  80298e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802991:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802995:	76 24                	jbe    8029bb <memcpy+0x3c>
		while(n >= 8){
  802997:	eb 1c                	jmp    8029b5 <memcpy+0x36>
			*d64 = *s64;
  802999:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299c:	8b 50 04             	mov    0x4(%eax),%edx
  80299f:	8b 00                	mov    (%eax),%eax
  8029a1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8029a4:	89 01                	mov    %eax,(%ecx)
  8029a6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8029a9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8029ad:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8029b1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8029b5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029b9:	77 de                	ja     802999 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8029bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029bf:	74 31                	je     8029f2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8029c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8029c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8029cd:	eb 16                	jmp    8029e5 <memcpy+0x66>
			*d8++ = *s8++;
  8029cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d2:	8d 50 01             	lea    0x1(%eax),%edx
  8029d5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8029d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029de:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8029e1:	8a 12                	mov    (%edx),%dl
  8029e3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8029e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8029e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8029ee:	85 c0                	test   %eax,%eax
  8029f0:	75 dd                	jne    8029cf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8029f2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029f5:	c9                   	leave  
  8029f6:	c3                   	ret    

008029f7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8029f7:	55                   	push   %ebp
  8029f8:	89 e5                	mov    %esp,%ebp
  8029fa:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8029fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a00:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802a03:	8b 45 08             	mov    0x8(%ebp),%eax
  802a06:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802a09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a0c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a0f:	73 50                	jae    802a61 <memmove+0x6a>
  802a11:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a14:	8b 45 10             	mov    0x10(%ebp),%eax
  802a17:	01 d0                	add    %edx,%eax
  802a19:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a1c:	76 43                	jbe    802a61 <memmove+0x6a>
		s += n;
  802a1e:	8b 45 10             	mov    0x10(%ebp),%eax
  802a21:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802a24:	8b 45 10             	mov    0x10(%ebp),%eax
  802a27:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a2a:	eb 10                	jmp    802a3c <memmove+0x45>
			*--d = *--s;
  802a2c:	ff 4d f8             	decl   -0x8(%ebp)
  802a2f:	ff 4d fc             	decl   -0x4(%ebp)
  802a32:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a35:	8a 10                	mov    (%eax),%dl
  802a37:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a3a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802a3c:	8b 45 10             	mov    0x10(%ebp),%eax
  802a3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a42:	89 55 10             	mov    %edx,0x10(%ebp)
  802a45:	85 c0                	test   %eax,%eax
  802a47:	75 e3                	jne    802a2c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802a49:	eb 23                	jmp    802a6e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802a4b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a4e:	8d 50 01             	lea    0x1(%eax),%edx
  802a51:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a54:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a57:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a5a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802a5d:	8a 12                	mov    (%edx),%dl
  802a5f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802a61:	8b 45 10             	mov    0x10(%ebp),%eax
  802a64:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a67:	89 55 10             	mov    %edx,0x10(%ebp)
  802a6a:	85 c0                	test   %eax,%eax
  802a6c:	75 dd                	jne    802a4b <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a6e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a71:	c9                   	leave  
  802a72:	c3                   	ret    

00802a73 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a73:	55                   	push   %ebp
  802a74:	89 e5                	mov    %esp,%ebp
  802a76:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a79:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a82:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a85:	eb 2a                	jmp    802ab1 <memcmp+0x3e>
		if (*s1 != *s2)
  802a87:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a8a:	8a 10                	mov    (%eax),%dl
  802a8c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a8f:	8a 00                	mov    (%eax),%al
  802a91:	38 c2                	cmp    %al,%dl
  802a93:	74 16                	je     802aab <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a95:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a98:	8a 00                	mov    (%eax),%al
  802a9a:	0f b6 d0             	movzbl %al,%edx
  802a9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa0:	8a 00                	mov    (%eax),%al
  802aa2:	0f b6 c0             	movzbl %al,%eax
  802aa5:	29 c2                	sub    %eax,%edx
  802aa7:	89 d0                	mov    %edx,%eax
  802aa9:	eb 18                	jmp    802ac3 <memcmp+0x50>
		s1++, s2++;
  802aab:	ff 45 fc             	incl   -0x4(%ebp)
  802aae:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802ab1:	8b 45 10             	mov    0x10(%ebp),%eax
  802ab4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ab7:	89 55 10             	mov    %edx,0x10(%ebp)
  802aba:	85 c0                	test   %eax,%eax
  802abc:	75 c9                	jne    802a87 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802abe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802ac3:	c9                   	leave  
  802ac4:	c3                   	ret    

00802ac5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802ac5:	55                   	push   %ebp
  802ac6:	89 e5                	mov    %esp,%ebp
  802ac8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802acb:	8b 55 08             	mov    0x8(%ebp),%edx
  802ace:	8b 45 10             	mov    0x10(%ebp),%eax
  802ad1:	01 d0                	add    %edx,%eax
  802ad3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802ad6:	eb 15                	jmp    802aed <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802ad8:	8b 45 08             	mov    0x8(%ebp),%eax
  802adb:	8a 00                	mov    (%eax),%al
  802add:	0f b6 d0             	movzbl %al,%edx
  802ae0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae3:	0f b6 c0             	movzbl %al,%eax
  802ae6:	39 c2                	cmp    %eax,%edx
  802ae8:	74 0d                	je     802af7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802aea:	ff 45 08             	incl   0x8(%ebp)
  802aed:	8b 45 08             	mov    0x8(%ebp),%eax
  802af0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802af3:	72 e3                	jb     802ad8 <memfind+0x13>
  802af5:	eb 01                	jmp    802af8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802af7:	90                   	nop
	return (void *) s;
  802af8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802afb:	c9                   	leave  
  802afc:	c3                   	ret    

00802afd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802afd:	55                   	push   %ebp
  802afe:	89 e5                	mov    %esp,%ebp
  802b00:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802b03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802b0a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802b11:	eb 03                	jmp    802b16 <strtol+0x19>
		s++;
  802b13:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802b16:	8b 45 08             	mov    0x8(%ebp),%eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	3c 20                	cmp    $0x20,%al
  802b1d:	74 f4                	je     802b13 <strtol+0x16>
  802b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b22:	8a 00                	mov    (%eax),%al
  802b24:	3c 09                	cmp    $0x9,%al
  802b26:	74 eb                	je     802b13 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802b28:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2b:	8a 00                	mov    (%eax),%al
  802b2d:	3c 2b                	cmp    $0x2b,%al
  802b2f:	75 05                	jne    802b36 <strtol+0x39>
		s++;
  802b31:	ff 45 08             	incl   0x8(%ebp)
  802b34:	eb 13                	jmp    802b49 <strtol+0x4c>
	else if (*s == '-')
  802b36:	8b 45 08             	mov    0x8(%ebp),%eax
  802b39:	8a 00                	mov    (%eax),%al
  802b3b:	3c 2d                	cmp    $0x2d,%al
  802b3d:	75 0a                	jne    802b49 <strtol+0x4c>
		s++, neg = 1;
  802b3f:	ff 45 08             	incl   0x8(%ebp)
  802b42:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802b49:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b4d:	74 06                	je     802b55 <strtol+0x58>
  802b4f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802b53:	75 20                	jne    802b75 <strtol+0x78>
  802b55:	8b 45 08             	mov    0x8(%ebp),%eax
  802b58:	8a 00                	mov    (%eax),%al
  802b5a:	3c 30                	cmp    $0x30,%al
  802b5c:	75 17                	jne    802b75 <strtol+0x78>
  802b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b61:	40                   	inc    %eax
  802b62:	8a 00                	mov    (%eax),%al
  802b64:	3c 78                	cmp    $0x78,%al
  802b66:	75 0d                	jne    802b75 <strtol+0x78>
		s += 2, base = 16;
  802b68:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b6c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b73:	eb 28                	jmp    802b9d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b75:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b79:	75 15                	jne    802b90 <strtol+0x93>
  802b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7e:	8a 00                	mov    (%eax),%al
  802b80:	3c 30                	cmp    $0x30,%al
  802b82:	75 0c                	jne    802b90 <strtol+0x93>
		s++, base = 8;
  802b84:	ff 45 08             	incl   0x8(%ebp)
  802b87:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b8e:	eb 0d                	jmp    802b9d <strtol+0xa0>
	else if (base == 0)
  802b90:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b94:	75 07                	jne    802b9d <strtol+0xa0>
		base = 10;
  802b96:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba0:	8a 00                	mov    (%eax),%al
  802ba2:	3c 2f                	cmp    $0x2f,%al
  802ba4:	7e 19                	jle    802bbf <strtol+0xc2>
  802ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba9:	8a 00                	mov    (%eax),%al
  802bab:	3c 39                	cmp    $0x39,%al
  802bad:	7f 10                	jg     802bbf <strtol+0xc2>
			dig = *s - '0';
  802baf:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb2:	8a 00                	mov    (%eax),%al
  802bb4:	0f be c0             	movsbl %al,%eax
  802bb7:	83 e8 30             	sub    $0x30,%eax
  802bba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802bbd:	eb 42                	jmp    802c01 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc2:	8a 00                	mov    (%eax),%al
  802bc4:	3c 60                	cmp    $0x60,%al
  802bc6:	7e 19                	jle    802be1 <strtol+0xe4>
  802bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bcb:	8a 00                	mov    (%eax),%al
  802bcd:	3c 7a                	cmp    $0x7a,%al
  802bcf:	7f 10                	jg     802be1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd4:	8a 00                	mov    (%eax),%al
  802bd6:	0f be c0             	movsbl %al,%eax
  802bd9:	83 e8 57             	sub    $0x57,%eax
  802bdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802bdf:	eb 20                	jmp    802c01 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802be1:	8b 45 08             	mov    0x8(%ebp),%eax
  802be4:	8a 00                	mov    (%eax),%al
  802be6:	3c 40                	cmp    $0x40,%al
  802be8:	7e 39                	jle    802c23 <strtol+0x126>
  802bea:	8b 45 08             	mov    0x8(%ebp),%eax
  802bed:	8a 00                	mov    (%eax),%al
  802bef:	3c 5a                	cmp    $0x5a,%al
  802bf1:	7f 30                	jg     802c23 <strtol+0x126>
			dig = *s - 'A' + 10;
  802bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf6:	8a 00                	mov    (%eax),%al
  802bf8:	0f be c0             	movsbl %al,%eax
  802bfb:	83 e8 37             	sub    $0x37,%eax
  802bfe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802c01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c04:	3b 45 10             	cmp    0x10(%ebp),%eax
  802c07:	7d 19                	jge    802c22 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802c09:	ff 45 08             	incl   0x8(%ebp)
  802c0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c0f:	0f af 45 10          	imul   0x10(%ebp),%eax
  802c13:	89 c2                	mov    %eax,%edx
  802c15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c18:	01 d0                	add    %edx,%eax
  802c1a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802c1d:	e9 7b ff ff ff       	jmp    802b9d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802c22:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802c23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c27:	74 08                	je     802c31 <strtol+0x134>
		*endptr = (char *) s;
  802c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c2c:	8b 55 08             	mov    0x8(%ebp),%edx
  802c2f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802c31:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c35:	74 07                	je     802c3e <strtol+0x141>
  802c37:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c3a:	f7 d8                	neg    %eax
  802c3c:	eb 03                	jmp    802c41 <strtol+0x144>
  802c3e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c41:	c9                   	leave  
  802c42:	c3                   	ret    

00802c43 <ltostr>:

void
ltostr(long value, char *str)
{
  802c43:	55                   	push   %ebp
  802c44:	89 e5                	mov    %esp,%ebp
  802c46:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802c49:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802c50:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802c57:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c5b:	79 13                	jns    802c70 <ltostr+0x2d>
	{
		neg = 1;
  802c5d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c64:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c67:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c6a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c6d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c70:	8b 45 08             	mov    0x8(%ebp),%eax
  802c73:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c78:	99                   	cltd   
  802c79:	f7 f9                	idiv   %ecx
  802c7b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c81:	8d 50 01             	lea    0x1(%eax),%edx
  802c84:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c87:	89 c2                	mov    %eax,%edx
  802c89:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c8c:	01 d0                	add    %edx,%eax
  802c8e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c91:	83 c2 30             	add    $0x30,%edx
  802c94:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c96:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c99:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c9e:	f7 e9                	imul   %ecx
  802ca0:	c1 fa 02             	sar    $0x2,%edx
  802ca3:	89 c8                	mov    %ecx,%eax
  802ca5:	c1 f8 1f             	sar    $0x1f,%eax
  802ca8:	29 c2                	sub    %eax,%edx
  802caa:	89 d0                	mov    %edx,%eax
  802cac:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802caf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802cb3:	75 bb                	jne    802c70 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802cb5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802cbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cbf:	48                   	dec    %eax
  802cc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802cc3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802cc7:	74 3d                	je     802d06 <ltostr+0xc3>
		start = 1 ;
  802cc9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802cd0:	eb 34                	jmp    802d06 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802cd2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cd8:	01 d0                	add    %edx,%eax
  802cda:	8a 00                	mov    (%eax),%al
  802cdc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802cdf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ce2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ce5:	01 c2                	add    %eax,%edx
  802ce7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802cea:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ced:	01 c8                	add    %ecx,%eax
  802cef:	8a 00                	mov    (%eax),%al
  802cf1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802cf3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf9:	01 c2                	add    %eax,%edx
  802cfb:	8a 45 eb             	mov    -0x15(%ebp),%al
  802cfe:	88 02                	mov    %al,(%edx)
		start++ ;
  802d00:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802d03:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802d06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d09:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d0c:	7c c4                	jl     802cd2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802d0e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d14:	01 d0                	add    %edx,%eax
  802d16:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802d19:	90                   	nop
  802d1a:	c9                   	leave  
  802d1b:	c3                   	ret    

00802d1c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802d1c:	55                   	push   %ebp
  802d1d:	89 e5                	mov    %esp,%ebp
  802d1f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802d22:	ff 75 08             	pushl  0x8(%ebp)
  802d25:	e8 c4 f9 ff ff       	call   8026ee <strlen>
  802d2a:	83 c4 04             	add    $0x4,%esp
  802d2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802d30:	ff 75 0c             	pushl  0xc(%ebp)
  802d33:	e8 b6 f9 ff ff       	call   8026ee <strlen>
  802d38:	83 c4 04             	add    $0x4,%esp
  802d3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802d3e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802d45:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d4c:	eb 17                	jmp    802d65 <strcconcat+0x49>
		final[s] = str1[s] ;
  802d4e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d51:	8b 45 10             	mov    0x10(%ebp),%eax
  802d54:	01 c2                	add    %eax,%edx
  802d56:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d59:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5c:	01 c8                	add    %ecx,%eax
  802d5e:	8a 00                	mov    (%eax),%al
  802d60:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802d62:	ff 45 fc             	incl   -0x4(%ebp)
  802d65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d68:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d6b:	7c e1                	jl     802d4e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d6d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d74:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d7b:	eb 1f                	jmp    802d9c <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d7d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d80:	8d 50 01             	lea    0x1(%eax),%edx
  802d83:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d86:	89 c2                	mov    %eax,%edx
  802d88:	8b 45 10             	mov    0x10(%ebp),%eax
  802d8b:	01 c2                	add    %eax,%edx
  802d8d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d90:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d93:	01 c8                	add    %ecx,%eax
  802d95:	8a 00                	mov    (%eax),%al
  802d97:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d99:	ff 45 f8             	incl   -0x8(%ebp)
  802d9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d9f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802da2:	7c d9                	jl     802d7d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802da4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802da7:	8b 45 10             	mov    0x10(%ebp),%eax
  802daa:	01 d0                	add    %edx,%eax
  802dac:	c6 00 00             	movb   $0x0,(%eax)
}
  802daf:	90                   	nop
  802db0:	c9                   	leave  
  802db1:	c3                   	ret    

00802db2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802db2:	55                   	push   %ebp
  802db3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802db5:	8b 45 14             	mov    0x14(%ebp),%eax
  802db8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802dbe:	8b 45 14             	mov    0x14(%ebp),%eax
  802dc1:	8b 00                	mov    (%eax),%eax
  802dc3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dca:	8b 45 10             	mov    0x10(%ebp),%eax
  802dcd:	01 d0                	add    %edx,%eax
  802dcf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802dd5:	eb 0c                	jmp    802de3 <strsplit+0x31>
			*string++ = 0;
  802dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dda:	8d 50 01             	lea    0x1(%eax),%edx
  802ddd:	89 55 08             	mov    %edx,0x8(%ebp)
  802de0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802de3:	8b 45 08             	mov    0x8(%ebp),%eax
  802de6:	8a 00                	mov    (%eax),%al
  802de8:	84 c0                	test   %al,%al
  802dea:	74 18                	je     802e04 <strsplit+0x52>
  802dec:	8b 45 08             	mov    0x8(%ebp),%eax
  802def:	8a 00                	mov    (%eax),%al
  802df1:	0f be c0             	movsbl %al,%eax
  802df4:	50                   	push   %eax
  802df5:	ff 75 0c             	pushl  0xc(%ebp)
  802df8:	e8 83 fa ff ff       	call   802880 <strchr>
  802dfd:	83 c4 08             	add    $0x8,%esp
  802e00:	85 c0                	test   %eax,%eax
  802e02:	75 d3                	jne    802dd7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802e04:	8b 45 08             	mov    0x8(%ebp),%eax
  802e07:	8a 00                	mov    (%eax),%al
  802e09:	84 c0                	test   %al,%al
  802e0b:	74 5a                	je     802e67 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802e0d:	8b 45 14             	mov    0x14(%ebp),%eax
  802e10:	8b 00                	mov    (%eax),%eax
  802e12:	83 f8 0f             	cmp    $0xf,%eax
  802e15:	75 07                	jne    802e1e <strsplit+0x6c>
		{
			return 0;
  802e17:	b8 00 00 00 00       	mov    $0x0,%eax
  802e1c:	eb 66                	jmp    802e84 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802e1e:	8b 45 14             	mov    0x14(%ebp),%eax
  802e21:	8b 00                	mov    (%eax),%eax
  802e23:	8d 48 01             	lea    0x1(%eax),%ecx
  802e26:	8b 55 14             	mov    0x14(%ebp),%edx
  802e29:	89 0a                	mov    %ecx,(%edx)
  802e2b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e32:	8b 45 10             	mov    0x10(%ebp),%eax
  802e35:	01 c2                	add    %eax,%edx
  802e37:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e3c:	eb 03                	jmp    802e41 <strsplit+0x8f>
			string++;
  802e3e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e41:	8b 45 08             	mov    0x8(%ebp),%eax
  802e44:	8a 00                	mov    (%eax),%al
  802e46:	84 c0                	test   %al,%al
  802e48:	74 8b                	je     802dd5 <strsplit+0x23>
  802e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4d:	8a 00                	mov    (%eax),%al
  802e4f:	0f be c0             	movsbl %al,%eax
  802e52:	50                   	push   %eax
  802e53:	ff 75 0c             	pushl  0xc(%ebp)
  802e56:	e8 25 fa ff ff       	call   802880 <strchr>
  802e5b:	83 c4 08             	add    $0x8,%esp
  802e5e:	85 c0                	test   %eax,%eax
  802e60:	74 dc                	je     802e3e <strsplit+0x8c>
			string++;
	}
  802e62:	e9 6e ff ff ff       	jmp    802dd5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e67:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e68:	8b 45 14             	mov    0x14(%ebp),%eax
  802e6b:	8b 00                	mov    (%eax),%eax
  802e6d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e74:	8b 45 10             	mov    0x10(%ebp),%eax
  802e77:	01 d0                	add    %edx,%eax
  802e79:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e7f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e84:	c9                   	leave  
  802e85:	c3                   	ret    

00802e86 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e86:	55                   	push   %ebp
  802e87:	89 e5                	mov    %esp,%ebp
  802e89:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e8f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e92:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e99:	eb 4a                	jmp    802ee5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e9b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea1:	01 c2                	add    %eax,%edx
  802ea3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ea6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ea9:	01 c8                	add    %ecx,%eax
  802eab:	8a 00                	mov    (%eax),%al
  802ead:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802eaf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802eb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb5:	01 d0                	add    %edx,%eax
  802eb7:	8a 00                	mov    (%eax),%al
  802eb9:	3c 40                	cmp    $0x40,%al
  802ebb:	7e 25                	jle    802ee2 <str2lower+0x5c>
  802ebd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ec0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ec3:	01 d0                	add    %edx,%eax
  802ec5:	8a 00                	mov    (%eax),%al
  802ec7:	3c 5a                	cmp    $0x5a,%al
  802ec9:	7f 17                	jg     802ee2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802ecb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ece:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed1:	01 d0                	add    %edx,%eax
  802ed3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ed6:	8b 55 08             	mov    0x8(%ebp),%edx
  802ed9:	01 ca                	add    %ecx,%edx
  802edb:	8a 12                	mov    (%edx),%dl
  802edd:	83 c2 20             	add    $0x20,%edx
  802ee0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802ee2:	ff 45 fc             	incl   -0x4(%ebp)
  802ee5:	ff 75 0c             	pushl  0xc(%ebp)
  802ee8:	e8 01 f8 ff ff       	call   8026ee <strlen>
  802eed:	83 c4 04             	add    $0x4,%esp
  802ef0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802ef3:	7f a6                	jg     802e9b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802ef5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ef8:	c9                   	leave  
  802ef9:	c3                   	ret    

00802efa <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802efa:	55                   	push   %ebp
  802efb:	89 e5                	mov    %esp,%ebp
  802efd:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802f00:	a1 10 60 80 00       	mov    0x806010,%eax
  802f05:	85 c0                	test   %eax,%eax
  802f07:	74 2d                	je     802f36 <uheap_init+0x3c>
	{
		buddy_init();
  802f09:	e8 e9 0d 00 00       	call   803cf7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802f0e:	e8 93 0c 00 00       	call   803ba6 <sys_get_uheap_strategy>
  802f13:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802f18:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802f1f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802f22:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802f29:	00 00 80 
		__firstTimeFlag = 0;
  802f2c:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802f33:	00 00 00 
	}
}
  802f36:	90                   	nop
  802f37:	c9                   	leave  
  802f38:	c3                   	ret    

00802f39 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802f39:	55                   	push   %ebp
  802f3a:	89 e5                	mov    %esp,%ebp
  802f3c:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802f45:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f48:	05 00 00 00 80       	add    $0x80000000,%eax
  802f4d:	c1 e8 0c             	shr    $0xc,%eax
  802f50:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802f53:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802f56:	c9                   	leave  
  802f57:	c3                   	ret    

00802f58 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802f58:	55                   	push   %ebp
  802f59:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f5e:	05 00 00 08 00       	add    $0x80000,%eax
  802f63:	c1 e0 0c             	shl    $0xc,%eax
}
  802f66:	5d                   	pop    %ebp
  802f67:	c3                   	ret    

00802f68 <uremgap>:

void uremgap(uint32 curgap)
{
  802f68:	55                   	push   %ebp
  802f69:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f6e:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802f75:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f7a:	74 1d                	je     802f99 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f7f:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802f86:	8b 55 08             	mov    0x8(%ebp),%edx
  802f89:	8b 14 95 a0 63 ac 00 	mov    0xac63a0(,%edx,4),%edx
  802f90:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
  802f97:	eb 0f                	jmp    802fa8 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802f99:	8b 45 08             	mov    0x8(%ebp),%eax
  802f9c:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802fa3:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fab:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802fb2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802fb7:	74 1d                	je     802fd6 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbc:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  802fc3:	8b 55 08             	mov    0x8(%ebp),%edx
  802fc6:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802fcd:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802fd4:	eb 0f                	jmp    802fe5 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd9:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802fe0:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe8:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802fef:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ff6:	c7 04 85 a0 63 ac 00 	movl   $0xa0000000,0xac63a0(,%eax,4)
  802ffd:	00 00 00 a0 
}
  803001:	90                   	nop
  803002:	5d                   	pop    %ebp
  803003:	c3                   	ret    

00803004 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  803004:	55                   	push   %ebp
  803005:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  803007:	8b 45 0c             	mov    0xc(%ebp),%eax
  80300a:	8b 55 08             	mov    0x8(%ebp),%edx
  80300d:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)

    if (idxafter == UMAXXING)
  803014:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80301b:	75 1a                	jne    803037 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80301d:	8b 15 08 60 80 00    	mov    0x806008,%edx
  803023:	8b 45 0c             	mov    0xc(%ebp),%eax
  803026:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        UFirstGap = curgap;
  80302d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803030:	a3 08 60 80 00       	mov    %eax,0x806008
  803035:	eb 21                	jmp    803058 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  803037:	8b 45 08             	mov    0x8(%ebp),%eax
  80303a:	8b 14 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%edx
  803041:	8b 45 0c             	mov    0xc(%ebp),%eax
  803044:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
        unext[idxafter] = curgap;
  80304b:	8b 45 08             	mov    0x8(%ebp),%eax
  80304e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803051:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  803058:	8b 45 0c             	mov    0xc(%ebp),%eax
  80305b:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803062:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803067:	74 16                	je     80307f <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803069:	8b 45 0c             	mov    0xc(%ebp),%eax
  80306c:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803073:	8b 55 0c             	mov    0xc(%ebp),%edx
  803076:	89 14 85 a0 63 ac 00 	mov    %edx,0xac63a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80307d:	eb 08                	jmp    803087 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80307f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803082:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  803087:	90                   	nop
  803088:	5d                   	pop    %ebp
  803089:	c3                   	ret    

0080308a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80308a:	55                   	push   %ebp
  80308b:	89 e5                	mov    %esp,%ebp
  80308d:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803090:	83 ec 0c             	sub    $0xc,%esp
  803093:	68 00 10 00 00       	push   $0x1000
  803098:	e8 7b 00 00 00       	call   803118 <malloc>
  80309d:	83 c4 10             	add    $0x10,%esp
  8030a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8030a3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8030a7:	75 07                	jne    8030b0 <create_buddy_space+0x26>
  8030a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8030ae:	eb 22                	jmp    8030d2 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8030b0:	83 ec 0c             	sub    $0xc,%esp
  8030b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8030b6:	e8 7e fe ff ff       	call   802f39 <ugetindex>
  8030bb:	83 c4 10             	add    $0x10,%esp
  8030be:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8030c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c4:	c7 04 85 c0 63 b4 00 	movl   $0x1,0xb463c0(,%eax,4)
  8030cb:	01 00 00 00 
	return va;
  8030cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8030d2:	c9                   	leave  
  8030d3:	c3                   	ret    

008030d4 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8030d4:	55                   	push   %ebp
  8030d5:	89 e5                	mov    %esp,%ebp
  8030d7:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  8030da:	8b 45 08             	mov    0x8(%ebp),%eax
  8030dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8030e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8030e8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8030eb:	ff 75 08             	pushl  0x8(%ebp)
  8030ee:	e8 46 fe ff ff       	call   802f39 <ugetindex>
  8030f3:	83 c4 04             	add    $0x4,%esp
  8030f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8030f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fc:	c7 04 85 c0 63 b4 00 	movl   $0x0,0xb463c0(,%eax,4)
  803103:	00 00 00 00 
	free(va);
  803107:	83 ec 0c             	sub    $0xc,%esp
  80310a:	ff 75 08             	pushl  0x8(%ebp)
  80310d:	e8 50 02 00 00       	call   803362 <free>
  803112:	83 c4 10             	add    $0x10,%esp
}
  803115:	90                   	nop
  803116:	c9                   	leave  
  803117:	c3                   	ret    

00803118 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803118:	55                   	push   %ebp
  803119:	89 e5                	mov    %esp,%ebp
  80311b:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80311e:	e8 d7 fd ff ff       	call   802efa <uheap_init>
	if (size == 0) return NULL ;
  803123:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803127:	75 0a                	jne    803133 <malloc+0x1b>
  803129:	b8 00 00 00 00       	mov    $0x0,%eax
  80312e:	e9 2d 02 00 00       	jmp    803360 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803133:	8b 45 08             	mov    0x8(%ebp),%eax
  803136:	83 c0 0a             	add    $0xa,%eax
  803139:	3d 00 08 00 00       	cmp    $0x800,%eax
  80313e:	77 13                	ja     803153 <malloc+0x3b>
  803140:	83 ec 0c             	sub    $0xc,%esp
  803143:	ff 75 08             	pushl  0x8(%ebp)
  803146:	e8 66 0c 00 00       	call   803db1 <alloc_block>
  80314b:	83 c4 10             	add    $0x10,%esp
  80314e:	e9 0d 02 00 00       	jmp    803360 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  803153:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80315a:	8b 55 08             	mov    0x8(%ebp),%edx
  80315d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803160:	01 d0                	add    %edx,%eax
  803162:	48                   	dec    %eax
  803163:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803166:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803169:	ba 00 00 00 00       	mov    $0x0,%edx
  80316e:	f7 75 ec             	divl   -0x14(%ebp)
  803171:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803174:	29 d0                	sub    %edx,%eax
  803176:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803179:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803180:	76 0a                	jbe    80318c <malloc+0x74>
  803182:	b8 00 00 00 00       	mov    $0x0,%eax
  803187:	e9 d4 01 00 00       	jmp    803360 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80318c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803193:	a1 08 60 80 00       	mov    0x806008,%eax
  803198:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80319b:	eb 4b                	jmp    8031e8 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80319d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a0:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031a7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031aa:	75 08                	jne    8031b4 <malloc+0x9c>
			mx = cur;
  8031ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031af:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8031b2:	eb 3d                	jmp    8031f1 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8031b4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031bb:	74 18                	je     8031d5 <malloc+0xbd>
  8031bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c0:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  8031c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ca:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031d1:	39 c2                	cmp    %eax,%edx
  8031d3:	73 06                	jae    8031db <malloc+0xc3>
  8031d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8031db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031de:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8031e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031e8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8031ef:	75 ac                	jne    80319d <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8031f1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031f8:	0f 84 a3 00 00 00    	je     8032a1 <malloc+0x189>
  8031fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803201:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803208:	3b 45 08             	cmp    0x8(%ebp),%eax
  80320b:	0f 86 90 00 00 00    	jbe    8032a1 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  803211:	83 ec 0c             	sub    $0xc,%esp
  803214:	ff 75 f0             	pushl  -0x10(%ebp)
  803217:	e8 3c fd ff ff       	call   802f58 <ugetaddr>
  80321c:	83 c4 10             	add    $0x10,%esp
  80321f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803225:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80322c:	2b 45 08             	sub    0x8(%ebp),%eax
  80322f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803232:	8b 45 08             	mov    0x8(%ebp),%eax
  803235:	c1 e8 0c             	shr    $0xc,%eax
  803238:	89 c2                	mov    %eax,%edx
  80323a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80323d:	01 d0                	add    %edx,%eax
  80323f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803242:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803245:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  80324c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80324f:	83 ec 0c             	sub    $0xc,%esp
  803252:	ff 75 f0             	pushl  -0x10(%ebp)
  803255:	e8 0e fd ff ff       	call   802f68 <uremgap>
  80325a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80325d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803260:	8b 55 08             	mov    0x8(%ebp),%edx
  803263:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		usz[newadd] = newsz;
  80326a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80326d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803270:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uaddgap(prv, newadd);
  803277:	83 ec 08             	sub    $0x8,%esp
  80327a:	ff 75 dc             	pushl  -0x24(%ebp)
  80327d:	ff 75 d8             	pushl  -0x28(%ebp)
  803280:	e8 7f fd ff ff       	call   803004 <uaddgap>
  803285:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803288:	83 ec 08             	sub    $0x8,%esp
  80328b:	ff 75 08             	pushl  0x8(%ebp)
  80328e:	ff 75 e4             	pushl  -0x1c(%ebp)
  803291:	e8 45 0a 00 00       	call   803cdb <sys_allocate_user_mem>
  803296:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803299:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80329c:	e9 bf 00 00 00       	jmp    803360 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8032a1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8032a8:	74 51                	je     8032fb <malloc+0x1e3>
  8032aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ad:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8032b4:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032b7:	75 42                	jne    8032fb <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  8032b9:	83 ec 0c             	sub    $0xc,%esp
  8032bc:	ff 75 f0             	pushl  -0x10(%ebp)
  8032bf:	e8 94 fc ff ff       	call   802f58 <ugetaddr>
  8032c4:	83 c4 10             	add    $0x10,%esp
  8032c7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8032ca:	83 ec 0c             	sub    $0xc,%esp
  8032cd:	ff 75 f0             	pushl  -0x10(%ebp)
  8032d0:	e8 93 fc ff ff       	call   802f68 <uremgap>
  8032d5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8032d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032db:	8b 55 08             	mov    0x8(%ebp),%edx
  8032de:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8032e5:	83 ec 08             	sub    $0x8,%esp
  8032e8:	ff 75 08             	pushl  0x8(%ebp)
  8032eb:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032ee:	e8 e8 09 00 00       	call   803cdb <sys_allocate_user_mem>
  8032f3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8032f6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032f9:	eb 65                	jmp    803360 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8032fb:	a1 54 62 94 00       	mov    0x946254,%eax
  803300:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803305:	29 c2                	sub    %eax,%edx
  803307:	89 d0                	mov    %edx,%eax
  803309:	3b 45 08             	cmp    0x8(%ebp),%eax
  80330c:	73 07                	jae    803315 <malloc+0x1fd>
  80330e:	b8 00 00 00 00       	mov    $0x0,%eax
  803313:	eb 4b                	jmp    803360 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  803315:	a1 54 62 94 00       	mov    0x946254,%eax
  80331a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80331d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803320:	83 ec 0c             	sub    $0xc,%esp
  803323:	50                   	push   %eax
  803324:	e8 10 fc ff ff       	call   802f39 <ugetindex>
  803329:	83 c4 10             	add    $0x10,%esp
  80332c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80332f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803332:	8b 55 08             	mov    0x8(%ebp),%edx
  803335:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
		uheapPageAllocBreak += size;
  80333c:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803342:	8b 45 08             	mov    0x8(%ebp),%eax
  803345:	01 d0                	add    %edx,%eax
  803347:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  80334c:	83 ec 08             	sub    $0x8,%esp
  80334f:	ff 75 08             	pushl  0x8(%ebp)
  803352:	ff 75 d0             	pushl  -0x30(%ebp)
  803355:	e8 81 09 00 00       	call   803cdb <sys_allocate_user_mem>
  80335a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80335d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803360:	c9                   	leave  
  803361:	c3                   	ret    

00803362 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803362:	55                   	push   %ebp
  803363:	89 e5                	mov    %esp,%ebp
  803365:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803368:	8b 45 08             	mov    0x8(%ebp),%eax
  80336b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80336e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803371:	85 c0                	test   %eax,%eax
  803373:	0f 89 fd 01 00 00    	jns    803576 <free+0x214>
  803379:	a1 54 62 94 00       	mov    0x946254,%eax
  80337e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803381:	0f 83 ef 01 00 00    	jae    803576 <free+0x214>
  803387:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80338b:	0f 84 e5 01 00 00    	je     803576 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803391:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803394:	50                   	push   %eax
  803395:	e8 9f fb ff ff       	call   802f39 <ugetindex>
  80339a:	83 c4 04             	add    $0x4,%esp
  80339d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8033a0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a3:	8b 04 85 c0 63 b4 00 	mov    0xb463c0(,%eax,4),%eax
  8033aa:	85 c0                	test   %eax,%eax
  8033ac:	74 13                	je     8033c1 <free+0x5f>
		free_block(virtual_address);
  8033ae:	83 ec 0c             	sub    $0xc,%esp
  8033b1:	ff 75 08             	pushl  0x8(%ebp)
  8033b4:	e8 ae 0e 00 00       	call   804267 <free_block>
  8033b9:	83 c4 10             	add    $0x10,%esp
		return;
  8033bc:	e9 b9 01 00 00       	jmp    80357a <free+0x218>
	}
	uint32 size = usz[index];
  8033c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033c4:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8033cb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8033ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8033d4:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033db:	a1 08 60 80 00       	mov    0x806008,%eax
  8033e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033e3:	eb 1b                	jmp    803400 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8033e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033e8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033eb:	73 1e                	jae    80340b <free+0xa9>
  8033ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8033f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033f6:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8033fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803400:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803407:	75 dc                	jne    8033e5 <free+0x83>
  803409:	eb 01                	jmp    80340c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80340b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80340c:	83 ec 08             	sub    $0x8,%esp
  80340f:	ff 75 e0             	pushl  -0x20(%ebp)
  803412:	ff 75 f0             	pushl  -0x10(%ebp)
  803415:	e8 ea fb ff ff       	call   803004 <uaddgap>
  80341a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80341d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803420:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803427:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80342a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80342d:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  803434:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803437:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80343e:	74 55                	je     803495 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803440:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803443:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80344a:	c1 e8 0c             	shr    $0xc,%eax
  80344d:	89 c2                	mov    %eax,%edx
  80344f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803452:	01 d0                	add    %edx,%eax
  803454:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803457:	75 3c                	jne    803495 <free+0x133>
			usz[cur] += usz[nxt];
  803459:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80345c:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  803463:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803466:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80346d:	01 c2                	add    %eax,%edx
  80346f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803472:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[nxt] = 0;
  803479:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80347c:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803483:	00 00 00 00 
			uremgap(nxt);
  803487:	83 ec 0c             	sub    $0xc,%esp
  80348a:	ff 75 dc             	pushl  -0x24(%ebp)
  80348d:	e8 d6 fa ff ff       	call   802f68 <uremgap>
  803492:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803495:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80349c:	74 5b                	je     8034f9 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80349e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034a1:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8034a8:	c1 e8 0c             	shr    $0xc,%eax
  8034ab:	89 c2                	mov    %eax,%edx
  8034ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034b0:	01 d0                	add    %edx,%eax
  8034b2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8034b5:	75 42                	jne    8034f9 <free+0x197>
			usz[prv] += usz[cur];
  8034b7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034ba:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  8034c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034c4:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8034cb:	01 c2                	add    %eax,%edx
  8034cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034d0:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
			usz[cur] = 0;
  8034d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034da:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  8034e1:	00 00 00 00 
			uremgap(cur);
  8034e5:	83 ec 0c             	sub    $0xc,%esp
  8034e8:	ff 75 e0             	pushl  -0x20(%ebp)
  8034eb:	e8 78 fa ff ff       	call   802f68 <uremgap>
  8034f0:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8034f3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8034f9:	83 ec 08             	sub    $0x8,%esp
  8034fc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034ff:	ff 75 ec             	pushl  -0x14(%ebp)
  803502:	e8 b8 07 00 00       	call   803cbf <sys_free_user_mem>
  803507:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80350a:	eb 5c                	jmp    803568 <free+0x206>
		uint32 tmp = ULastGap;
  80350c:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803511:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803514:	83 ec 0c             	sub    $0xc,%esp
  803517:	ff 75 d4             	pushl  -0x2c(%ebp)
  80351a:	e8 39 fa ff ff       	call   802f58 <ugetaddr>
  80351f:	83 c4 10             	add    $0x10,%esp
  803522:	89 c2                	mov    %eax,%edx
  803524:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803527:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80352e:	01 c2                	add    %eax,%edx
  803530:	a1 54 62 94 00       	mov    0x946254,%eax
  803535:	39 c2                	cmp    %eax,%edx
  803537:	75 40                	jne    803579 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803539:	83 ec 0c             	sub    $0xc,%esp
  80353c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80353f:	e8 14 fa ff ff       	call   802f58 <ugetaddr>
  803544:	83 c4 10             	add    $0x10,%esp
  803547:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  80354c:	83 ec 0c             	sub    $0xc,%esp
  80354f:	ff 75 d4             	pushl  -0x2c(%ebp)
  803552:	e8 11 fa ff ff       	call   802f68 <uremgap>
  803557:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80355a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80355d:	c7 04 85 60 63 9c 00 	movl   $0x0,0x9c6360(,%eax,4)
  803564:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803568:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80356d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803572:	75 98                	jne    80350c <free+0x1aa>
  803574:	eb 04                	jmp    80357a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803576:	90                   	nop
  803577:	eb 01                	jmp    80357a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803579:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80357a:	c9                   	leave  
  80357b:	c3                   	ret    

0080357c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80357c:	55                   	push   %ebp
  80357d:	89 e5                	mov    %esp,%ebp
  80357f:	83 ec 38             	sub    $0x38,%esp
  803582:	8b 45 10             	mov    0x10(%ebp),%eax
  803585:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803588:	e8 6d f9 ff ff       	call   802efa <uheap_init>
	if (size == 0) return NULL ;
  80358d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803591:	75 0a                	jne    80359d <smalloc+0x21>
  803593:	b8 00 00 00 00       	mov    $0x0,%eax
  803598:	e9 93 00 00 00       	jmp    803630 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80359d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8035a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035aa:	01 d0                	add    %edx,%eax
  8035ac:	48                   	dec    %eax
  8035ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8035b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035b3:	ba 00 00 00 00       	mov    $0x0,%edx
  8035b8:	f7 75 f4             	divl   -0xc(%ebp)
  8035bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035be:	29 d0                	sub    %edx,%eax
  8035c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8035c3:	83 ec 0c             	sub    $0xc,%esp
  8035c6:	ff 75 ec             	pushl  -0x14(%ebp)
  8035c9:	e8 4a fb ff ff       	call   803118 <malloc>
  8035ce:	83 c4 10             	add    $0x10,%esp
  8035d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8035d4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8035d8:	75 07                	jne    8035e1 <smalloc+0x65>
  8035da:	b8 00 00 00 00       	mov    $0x0,%eax
  8035df:	eb 4f                	jmp    803630 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8035e1:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8035e5:	ff 75 e8             	pushl  -0x18(%ebp)
  8035e8:	50                   	push   %eax
  8035e9:	ff 75 0c             	pushl  0xc(%ebp)
  8035ec:	ff 75 08             	pushl  0x8(%ebp)
  8035ef:	e8 87 03 00 00       	call   80397b <sys_create_shared_object>
  8035f4:	83 c4 10             	add    $0x10,%esp
  8035f7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8035fa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8035fe:	7f 15                	jg     803615 <smalloc+0x99>
		free(va);
  803600:	83 ec 0c             	sub    $0xc,%esp
  803603:	ff 75 e8             	pushl  -0x18(%ebp)
  803606:	e8 57 fd ff ff       	call   803362 <free>
  80360b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80360e:	b8 00 00 00 00       	mov    $0x0,%eax
  803613:	eb 1b                	jmp    803630 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  803615:	83 ec 0c             	sub    $0xc,%esp
  803618:	ff 75 e8             	pushl  -0x18(%ebp)
  80361b:	e8 19 f9 ff ff       	call   802f39 <ugetindex>
  803620:	83 c4 10             	add    $0x10,%esp
  803623:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803626:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  80362d:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803630:	c9                   	leave  
  803631:	c3                   	ret    

00803632 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803632:	55                   	push   %ebp
  803633:	89 e5                	mov    %esp,%ebp
  803635:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803638:	e8 bd f8 ff ff       	call   802efa <uheap_init>
	//==============================================================
	int size = 0;
  80363d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803644:	8b 45 08             	mov    0x8(%ebp),%eax
  803647:	83 ec 04             	sub    $0x4,%esp
  80364a:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80364d:	52                   	push   %edx
  80364e:	ff 75 0c             	pushl  0xc(%ebp)
  803651:	50                   	push   %eax
  803652:	e8 4e 03 00 00       	call   8039a5 <sys_get_share_info>
  803657:	83 c4 10             	add    $0x10,%esp
  80365a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80365d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803661:	7f 0a                	jg     80366d <sget+0x3b>
  803663:	b8 00 00 00 00       	mov    $0x0,%eax
  803668:	e9 91 00 00 00       	jmp    8036fe <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80366d:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803674:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803677:	89 c2                	mov    %eax,%edx
  803679:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80367c:	01 d0                	add    %edx,%eax
  80367e:	48                   	dec    %eax
  80367f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803682:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803685:	ba 00 00 00 00       	mov    $0x0,%edx
  80368a:	f7 75 f0             	divl   -0x10(%ebp)
  80368d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803690:	29 d0                	sub    %edx,%eax
  803692:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803695:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803698:	83 ec 0c             	sub    $0xc,%esp
  80369b:	50                   	push   %eax
  80369c:	e8 77 fa ff ff       	call   803118 <malloc>
  8036a1:	83 c4 10             	add    $0x10,%esp
  8036a4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8036a7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8036ab:	75 07                	jne    8036b4 <sget+0x82>
  8036ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8036b2:	eb 4a                	jmp    8036fe <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8036b4:	83 ec 08             	sub    $0x8,%esp
  8036b7:	ff 75 e8             	pushl  -0x18(%ebp)
  8036ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8036bd:	e8 01 03 00 00       	call   8039c3 <sys_get_shared_object>
  8036c2:	83 c4 10             	add    $0x10,%esp
  8036c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8036c8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8036cc:	74 15                	je     8036e3 <sget+0xb1>
		free(va);
  8036ce:	83 ec 0c             	sub    $0xc,%esp
  8036d1:	ff 75 e8             	pushl  -0x18(%ebp)
  8036d4:	e8 89 fc ff ff       	call   803362 <free>
  8036d9:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8036dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8036e1:	eb 1b                	jmp    8036fe <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8036e3:	83 ec 0c             	sub    $0xc,%esp
  8036e6:	ff 75 e8             	pushl  -0x18(%ebp)
  8036e9:	e8 4b f8 ff ff       	call   802f39 <ugetindex>
  8036ee:	83 c4 10             	add    $0x10,%esp
  8036f1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8036f4:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
	return va;
  8036fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8036fe:	c9                   	leave  
  8036ff:	c3                   	ret    

00803700 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803700:	55                   	push   %ebp
  803701:	89 e5                	mov    %esp,%ebp
  803703:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  803706:	8b 45 08             	mov    0x8(%ebp),%eax
  803709:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80370c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80370f:	85 c0                	test   %eax,%eax
  803711:	79 6b                	jns    80377e <sfree+0x7e>
  803713:	a1 54 62 94 00       	mov    0x946254,%eax
  803718:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80371b:	73 61                	jae    80377e <sfree+0x7e>
  80371d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803720:	25 ff 0f 00 00       	and    $0xfff,%eax
  803725:	85 c0                	test   %eax,%eax
  803727:	75 55                	jne    80377e <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  803729:	ff 75 08             	pushl  0x8(%ebp)
  80372c:	e8 08 f8 ff ff       	call   802f39 <ugetindex>
  803731:	83 c4 04             	add    $0x4,%esp
  803734:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  803737:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80373a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803741:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803744:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803748:	74 37                	je     803781 <sfree+0x81>
  80374a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80374d:	83 ec 08             	sub    $0x8,%esp
  803750:	ff 75 08             	pushl  0x8(%ebp)
  803753:	50                   	push   %eax
  803754:	e8 87 02 00 00       	call   8039e0 <sys_delete_shared_object>
  803759:	83 c4 10             	add    $0x10,%esp
  80375c:	85 c0                	test   %eax,%eax
  80375e:	75 21                	jne    803781 <sfree+0x81>
	Shared_ID[i]=0;
  803760:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803763:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80376a:	00 00 00 00 
	free(virtual_address);
  80376e:	83 ec 0c             	sub    $0xc,%esp
  803771:	ff 75 08             	pushl  0x8(%ebp)
  803774:	e8 e9 fb ff ff       	call   803362 <free>
  803779:	83 c4 10             	add    $0x10,%esp
  80377c:	eb 04                	jmp    803782 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80377e:	90                   	nop
  80377f:	eb 01                	jmp    803782 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803781:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  803782:	c9                   	leave  
  803783:	c3                   	ret    

00803784 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803784:	55                   	push   %ebp
  803785:	89 e5                	mov    %esp,%ebp
  803787:	57                   	push   %edi
  803788:	56                   	push   %esi
  803789:	53                   	push   %ebx
  80378a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80378d:	8b 45 08             	mov    0x8(%ebp),%eax
  803790:	8b 55 0c             	mov    0xc(%ebp),%edx
  803793:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803796:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803799:	8b 7d 18             	mov    0x18(%ebp),%edi
  80379c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80379f:	cd 30                	int    $0x30
  8037a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8037a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8037a7:	83 c4 10             	add    $0x10,%esp
  8037aa:	5b                   	pop    %ebx
  8037ab:	5e                   	pop    %esi
  8037ac:	5f                   	pop    %edi
  8037ad:	5d                   	pop    %ebp
  8037ae:	c3                   	ret    

008037af <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8037af:	55                   	push   %ebp
  8037b0:	89 e5                	mov    %esp,%ebp
  8037b2:	83 ec 04             	sub    $0x4,%esp
  8037b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8037b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8037bb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8037be:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8037c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8037c5:	6a 00                	push   $0x0
  8037c7:	51                   	push   %ecx
  8037c8:	52                   	push   %edx
  8037c9:	ff 75 0c             	pushl  0xc(%ebp)
  8037cc:	50                   	push   %eax
  8037cd:	6a 00                	push   $0x0
  8037cf:	e8 b0 ff ff ff       	call   803784 <syscall>
  8037d4:	83 c4 18             	add    $0x18,%esp
}
  8037d7:	90                   	nop
  8037d8:	c9                   	leave  
  8037d9:	c3                   	ret    

008037da <sys_cgetc>:

int
sys_cgetc(void)
{
  8037da:	55                   	push   %ebp
  8037db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 00                	push   $0x0
  8037e1:	6a 00                	push   $0x0
  8037e3:	6a 00                	push   $0x0
  8037e5:	6a 00                	push   $0x0
  8037e7:	6a 02                	push   $0x2
  8037e9:	e8 96 ff ff ff       	call   803784 <syscall>
  8037ee:	83 c4 18             	add    $0x18,%esp
}
  8037f1:	c9                   	leave  
  8037f2:	c3                   	ret    

008037f3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8037f3:	55                   	push   %ebp
  8037f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8037f6:	6a 00                	push   $0x0
  8037f8:	6a 00                	push   $0x0
  8037fa:	6a 00                	push   $0x0
  8037fc:	6a 00                	push   $0x0
  8037fe:	6a 00                	push   $0x0
  803800:	6a 03                	push   $0x3
  803802:	e8 7d ff ff ff       	call   803784 <syscall>
  803807:	83 c4 18             	add    $0x18,%esp
}
  80380a:	90                   	nop
  80380b:	c9                   	leave  
  80380c:	c3                   	ret    

0080380d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80380d:	55                   	push   %ebp
  80380e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803810:	6a 00                	push   $0x0
  803812:	6a 00                	push   $0x0
  803814:	6a 00                	push   $0x0
  803816:	6a 00                	push   $0x0
  803818:	6a 00                	push   $0x0
  80381a:	6a 04                	push   $0x4
  80381c:	e8 63 ff ff ff       	call   803784 <syscall>
  803821:	83 c4 18             	add    $0x18,%esp
}
  803824:	90                   	nop
  803825:	c9                   	leave  
  803826:	c3                   	ret    

00803827 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803827:	55                   	push   %ebp
  803828:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80382a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80382d:	8b 45 08             	mov    0x8(%ebp),%eax
  803830:	6a 00                	push   $0x0
  803832:	6a 00                	push   $0x0
  803834:	6a 00                	push   $0x0
  803836:	52                   	push   %edx
  803837:	50                   	push   %eax
  803838:	6a 08                	push   $0x8
  80383a:	e8 45 ff ff ff       	call   803784 <syscall>
  80383f:	83 c4 18             	add    $0x18,%esp
}
  803842:	c9                   	leave  
  803843:	c3                   	ret    

00803844 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803844:	55                   	push   %ebp
  803845:	89 e5                	mov    %esp,%ebp
  803847:	56                   	push   %esi
  803848:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803849:	8b 75 18             	mov    0x18(%ebp),%esi
  80384c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80384f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803852:	8b 55 0c             	mov    0xc(%ebp),%edx
  803855:	8b 45 08             	mov    0x8(%ebp),%eax
  803858:	56                   	push   %esi
  803859:	53                   	push   %ebx
  80385a:	51                   	push   %ecx
  80385b:	52                   	push   %edx
  80385c:	50                   	push   %eax
  80385d:	6a 09                	push   $0x9
  80385f:	e8 20 ff ff ff       	call   803784 <syscall>
  803864:	83 c4 18             	add    $0x18,%esp
}
  803867:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80386a:	5b                   	pop    %ebx
  80386b:	5e                   	pop    %esi
  80386c:	5d                   	pop    %ebp
  80386d:	c3                   	ret    

0080386e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80386e:	55                   	push   %ebp
  80386f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803871:	6a 00                	push   $0x0
  803873:	6a 00                	push   $0x0
  803875:	6a 00                	push   $0x0
  803877:	6a 00                	push   $0x0
  803879:	ff 75 08             	pushl  0x8(%ebp)
  80387c:	6a 0a                	push   $0xa
  80387e:	e8 01 ff ff ff       	call   803784 <syscall>
  803883:	83 c4 18             	add    $0x18,%esp
}
  803886:	c9                   	leave  
  803887:	c3                   	ret    

00803888 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803888:	55                   	push   %ebp
  803889:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80388b:	6a 00                	push   $0x0
  80388d:	6a 00                	push   $0x0
  80388f:	6a 00                	push   $0x0
  803891:	ff 75 0c             	pushl  0xc(%ebp)
  803894:	ff 75 08             	pushl  0x8(%ebp)
  803897:	6a 0b                	push   $0xb
  803899:	e8 e6 fe ff ff       	call   803784 <syscall>
  80389e:	83 c4 18             	add    $0x18,%esp
}
  8038a1:	c9                   	leave  
  8038a2:	c3                   	ret    

008038a3 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8038a3:	55                   	push   %ebp
  8038a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8038a6:	6a 00                	push   $0x0
  8038a8:	6a 00                	push   $0x0
  8038aa:	6a 00                	push   $0x0
  8038ac:	6a 00                	push   $0x0
  8038ae:	6a 00                	push   $0x0
  8038b0:	6a 0c                	push   $0xc
  8038b2:	e8 cd fe ff ff       	call   803784 <syscall>
  8038b7:	83 c4 18             	add    $0x18,%esp
}
  8038ba:	c9                   	leave  
  8038bb:	c3                   	ret    

008038bc <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8038bc:	55                   	push   %ebp
  8038bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8038bf:	6a 00                	push   $0x0
  8038c1:	6a 00                	push   $0x0
  8038c3:	6a 00                	push   $0x0
  8038c5:	6a 00                	push   $0x0
  8038c7:	6a 00                	push   $0x0
  8038c9:	6a 0d                	push   $0xd
  8038cb:	e8 b4 fe ff ff       	call   803784 <syscall>
  8038d0:	83 c4 18             	add    $0x18,%esp
}
  8038d3:	c9                   	leave  
  8038d4:	c3                   	ret    

008038d5 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8038d5:	55                   	push   %ebp
  8038d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8038d8:	6a 00                	push   $0x0
  8038da:	6a 00                	push   $0x0
  8038dc:	6a 00                	push   $0x0
  8038de:	6a 00                	push   $0x0
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 0e                	push   $0xe
  8038e4:	e8 9b fe ff ff       	call   803784 <syscall>
  8038e9:	83 c4 18             	add    $0x18,%esp
}
  8038ec:	c9                   	leave  
  8038ed:	c3                   	ret    

008038ee <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8038ee:	55                   	push   %ebp
  8038ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8038f1:	6a 00                	push   $0x0
  8038f3:	6a 00                	push   $0x0
  8038f5:	6a 00                	push   $0x0
  8038f7:	6a 00                	push   $0x0
  8038f9:	6a 00                	push   $0x0
  8038fb:	6a 0f                	push   $0xf
  8038fd:	e8 82 fe ff ff       	call   803784 <syscall>
  803902:	83 c4 18             	add    $0x18,%esp
}
  803905:	c9                   	leave  
  803906:	c3                   	ret    

00803907 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803907:	55                   	push   %ebp
  803908:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80390a:	6a 00                	push   $0x0
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	6a 00                	push   $0x0
  803912:	ff 75 08             	pushl  0x8(%ebp)
  803915:	6a 10                	push   $0x10
  803917:	e8 68 fe ff ff       	call   803784 <syscall>
  80391c:	83 c4 18             	add    $0x18,%esp
}
  80391f:	c9                   	leave  
  803920:	c3                   	ret    

00803921 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803921:	55                   	push   %ebp
  803922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803924:	6a 00                	push   $0x0
  803926:	6a 00                	push   $0x0
  803928:	6a 00                	push   $0x0
  80392a:	6a 00                	push   $0x0
  80392c:	6a 00                	push   $0x0
  80392e:	6a 11                	push   $0x11
  803930:	e8 4f fe ff ff       	call   803784 <syscall>
  803935:	83 c4 18             	add    $0x18,%esp
}
  803938:	90                   	nop
  803939:	c9                   	leave  
  80393a:	c3                   	ret    

0080393b <sys_cputc>:

void
sys_cputc(const char c)
{
  80393b:	55                   	push   %ebp
  80393c:	89 e5                	mov    %esp,%ebp
  80393e:	83 ec 04             	sub    $0x4,%esp
  803941:	8b 45 08             	mov    0x8(%ebp),%eax
  803944:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803947:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80394b:	6a 00                	push   $0x0
  80394d:	6a 00                	push   $0x0
  80394f:	6a 00                	push   $0x0
  803951:	6a 00                	push   $0x0
  803953:	50                   	push   %eax
  803954:	6a 01                	push   $0x1
  803956:	e8 29 fe ff ff       	call   803784 <syscall>
  80395b:	83 c4 18             	add    $0x18,%esp
}
  80395e:	90                   	nop
  80395f:	c9                   	leave  
  803960:	c3                   	ret    

00803961 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803961:	55                   	push   %ebp
  803962:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803964:	6a 00                	push   $0x0
  803966:	6a 00                	push   $0x0
  803968:	6a 00                	push   $0x0
  80396a:	6a 00                	push   $0x0
  80396c:	6a 00                	push   $0x0
  80396e:	6a 14                	push   $0x14
  803970:	e8 0f fe ff ff       	call   803784 <syscall>
  803975:	83 c4 18             	add    $0x18,%esp
}
  803978:	90                   	nop
  803979:	c9                   	leave  
  80397a:	c3                   	ret    

0080397b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80397b:	55                   	push   %ebp
  80397c:	89 e5                	mov    %esp,%ebp
  80397e:	83 ec 04             	sub    $0x4,%esp
  803981:	8b 45 10             	mov    0x10(%ebp),%eax
  803984:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803987:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80398a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80398e:	8b 45 08             	mov    0x8(%ebp),%eax
  803991:	6a 00                	push   $0x0
  803993:	51                   	push   %ecx
  803994:	52                   	push   %edx
  803995:	ff 75 0c             	pushl  0xc(%ebp)
  803998:	50                   	push   %eax
  803999:	6a 15                	push   $0x15
  80399b:	e8 e4 fd ff ff       	call   803784 <syscall>
  8039a0:	83 c4 18             	add    $0x18,%esp
}
  8039a3:	c9                   	leave  
  8039a4:	c3                   	ret    

008039a5 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8039a5:	55                   	push   %ebp
  8039a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8039a8:	8b 55 10             	mov    0x10(%ebp),%edx
  8039ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8039ae:	6a 00                	push   $0x0
  8039b0:	6a 00                	push   $0x0
  8039b2:	52                   	push   %edx
  8039b3:	50                   	push   %eax
  8039b4:	ff 75 08             	pushl  0x8(%ebp)
  8039b7:	6a 16                	push   $0x16
  8039b9:	e8 c6 fd ff ff       	call   803784 <syscall>
  8039be:	83 c4 18             	add    $0x18,%esp
}
  8039c1:	c9                   	leave  
  8039c2:	c3                   	ret    

008039c3 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8039c3:	55                   	push   %ebp
  8039c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8039cc:	6a 00                	push   $0x0
  8039ce:	6a 00                	push   $0x0
  8039d0:	6a 00                	push   $0x0
  8039d2:	52                   	push   %edx
  8039d3:	50                   	push   %eax
  8039d4:	6a 17                	push   $0x17
  8039d6:	e8 a9 fd ff ff       	call   803784 <syscall>
  8039db:	83 c4 18             	add    $0x18,%esp
}
  8039de:	c9                   	leave  
  8039df:	c3                   	ret    

008039e0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8039e0:	55                   	push   %ebp
  8039e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8039e9:	6a 00                	push   $0x0
  8039eb:	6a 00                	push   $0x0
  8039ed:	6a 00                	push   $0x0
  8039ef:	52                   	push   %edx
  8039f0:	50                   	push   %eax
  8039f1:	6a 18                	push   $0x18
  8039f3:	e8 8c fd ff ff       	call   803784 <syscall>
  8039f8:	83 c4 18             	add    $0x18,%esp
}
  8039fb:	c9                   	leave  
  8039fc:	c3                   	ret    

008039fd <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8039fd:	55                   	push   %ebp
  8039fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803a00:	8b 45 08             	mov    0x8(%ebp),%eax
  803a03:	6a 00                	push   $0x0
  803a05:	ff 75 14             	pushl  0x14(%ebp)
  803a08:	ff 75 10             	pushl  0x10(%ebp)
  803a0b:	ff 75 0c             	pushl  0xc(%ebp)
  803a0e:	50                   	push   %eax
  803a0f:	6a 19                	push   $0x19
  803a11:	e8 6e fd ff ff       	call   803784 <syscall>
  803a16:	83 c4 18             	add    $0x18,%esp
}
  803a19:	c9                   	leave  
  803a1a:	c3                   	ret    

00803a1b <sys_run_env>:

void sys_run_env(int32 envId)
{
  803a1b:	55                   	push   %ebp
  803a1c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  803a21:	6a 00                	push   $0x0
  803a23:	6a 00                	push   $0x0
  803a25:	6a 00                	push   $0x0
  803a27:	6a 00                	push   $0x0
  803a29:	50                   	push   %eax
  803a2a:	6a 1a                	push   $0x1a
  803a2c:	e8 53 fd ff ff       	call   803784 <syscall>
  803a31:	83 c4 18             	add    $0x18,%esp
}
  803a34:	90                   	nop
  803a35:	c9                   	leave  
  803a36:	c3                   	ret    

00803a37 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803a37:	55                   	push   %ebp
  803a38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  803a3d:	6a 00                	push   $0x0
  803a3f:	6a 00                	push   $0x0
  803a41:	6a 00                	push   $0x0
  803a43:	6a 00                	push   $0x0
  803a45:	50                   	push   %eax
  803a46:	6a 1b                	push   $0x1b
  803a48:	e8 37 fd ff ff       	call   803784 <syscall>
  803a4d:	83 c4 18             	add    $0x18,%esp
}
  803a50:	c9                   	leave  
  803a51:	c3                   	ret    

00803a52 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803a52:	55                   	push   %ebp
  803a53:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803a55:	6a 00                	push   $0x0
  803a57:	6a 00                	push   $0x0
  803a59:	6a 00                	push   $0x0
  803a5b:	6a 00                	push   $0x0
  803a5d:	6a 00                	push   $0x0
  803a5f:	6a 05                	push   $0x5
  803a61:	e8 1e fd ff ff       	call   803784 <syscall>
  803a66:	83 c4 18             	add    $0x18,%esp
}
  803a69:	c9                   	leave  
  803a6a:	c3                   	ret    

00803a6b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803a6b:	55                   	push   %ebp
  803a6c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803a6e:	6a 00                	push   $0x0
  803a70:	6a 00                	push   $0x0
  803a72:	6a 00                	push   $0x0
  803a74:	6a 00                	push   $0x0
  803a76:	6a 00                	push   $0x0
  803a78:	6a 06                	push   $0x6
  803a7a:	e8 05 fd ff ff       	call   803784 <syscall>
  803a7f:	83 c4 18             	add    $0x18,%esp
}
  803a82:	c9                   	leave  
  803a83:	c3                   	ret    

00803a84 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803a84:	55                   	push   %ebp
  803a85:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803a87:	6a 00                	push   $0x0
  803a89:	6a 00                	push   $0x0
  803a8b:	6a 00                	push   $0x0
  803a8d:	6a 00                	push   $0x0
  803a8f:	6a 00                	push   $0x0
  803a91:	6a 07                	push   $0x7
  803a93:	e8 ec fc ff ff       	call   803784 <syscall>
  803a98:	83 c4 18             	add    $0x18,%esp
}
  803a9b:	c9                   	leave  
  803a9c:	c3                   	ret    

00803a9d <sys_exit_env>:


void sys_exit_env(void)
{
  803a9d:	55                   	push   %ebp
  803a9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803aa0:	6a 00                	push   $0x0
  803aa2:	6a 00                	push   $0x0
  803aa4:	6a 00                	push   $0x0
  803aa6:	6a 00                	push   $0x0
  803aa8:	6a 00                	push   $0x0
  803aaa:	6a 1c                	push   $0x1c
  803aac:	e8 d3 fc ff ff       	call   803784 <syscall>
  803ab1:	83 c4 18             	add    $0x18,%esp
}
  803ab4:	90                   	nop
  803ab5:	c9                   	leave  
  803ab6:	c3                   	ret    

00803ab7 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803ab7:	55                   	push   %ebp
  803ab8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803aba:	6a 00                	push   $0x0
  803abc:	6a 00                	push   $0x0
  803abe:	ff 75 10             	pushl  0x10(%ebp)
  803ac1:	ff 75 0c             	pushl  0xc(%ebp)
  803ac4:	ff 75 08             	pushl  0x8(%ebp)
  803ac7:	6a 13                	push   $0x13
  803ac9:	e8 b6 fc ff ff       	call   803784 <syscall>
  803ace:	83 c4 18             	add    $0x18,%esp
	return ;
  803ad1:	90                   	nop
}
  803ad2:	c9                   	leave  
  803ad3:	c3                   	ret    

00803ad4 <sys_rcr2>:
uint32 sys_rcr2()
{
  803ad4:	55                   	push   %ebp
  803ad5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803ad7:	6a 00                	push   $0x0
  803ad9:	6a 00                	push   $0x0
  803adb:	6a 00                	push   $0x0
  803add:	6a 00                	push   $0x0
  803adf:	6a 00                	push   $0x0
  803ae1:	6a 1e                	push   $0x1e
  803ae3:	e8 9c fc ff ff       	call   803784 <syscall>
  803ae8:	83 c4 18             	add    $0x18,%esp
}
  803aeb:	c9                   	leave  
  803aec:	c3                   	ret    

00803aed <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803aed:	55                   	push   %ebp
  803aee:	89 e5                	mov    %esp,%ebp
  803af0:	83 ec 04             	sub    $0x4,%esp
  803af3:	8b 45 08             	mov    0x8(%ebp),%eax
  803af6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803af9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803afd:	6a 00                	push   $0x0
  803aff:	6a 00                	push   $0x0
  803b01:	6a 00                	push   $0x0
  803b03:	6a 00                	push   $0x0
  803b05:	50                   	push   %eax
  803b06:	6a 1f                	push   $0x1f
  803b08:	e8 77 fc ff ff       	call   803784 <syscall>
  803b0d:	83 c4 18             	add    $0x18,%esp
	return ;
  803b10:	90                   	nop
}
  803b11:	c9                   	leave  
  803b12:	c3                   	ret    

00803b13 <rsttst>:
void rsttst()
{
  803b13:	55                   	push   %ebp
  803b14:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803b16:	6a 00                	push   $0x0
  803b18:	6a 00                	push   $0x0
  803b1a:	6a 00                	push   $0x0
  803b1c:	6a 00                	push   $0x0
  803b1e:	6a 00                	push   $0x0
  803b20:	6a 21                	push   $0x21
  803b22:	e8 5d fc ff ff       	call   803784 <syscall>
  803b27:	83 c4 18             	add    $0x18,%esp
	return ;
  803b2a:	90                   	nop
}
  803b2b:	c9                   	leave  
  803b2c:	c3                   	ret    

00803b2d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803b2d:	55                   	push   %ebp
  803b2e:	89 e5                	mov    %esp,%ebp
  803b30:	83 ec 04             	sub    $0x4,%esp
  803b33:	8b 45 14             	mov    0x14(%ebp),%eax
  803b36:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803b39:	8b 55 18             	mov    0x18(%ebp),%edx
  803b3c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b40:	52                   	push   %edx
  803b41:	50                   	push   %eax
  803b42:	ff 75 10             	pushl  0x10(%ebp)
  803b45:	ff 75 0c             	pushl  0xc(%ebp)
  803b48:	ff 75 08             	pushl  0x8(%ebp)
  803b4b:	6a 20                	push   $0x20
  803b4d:	e8 32 fc ff ff       	call   803784 <syscall>
  803b52:	83 c4 18             	add    $0x18,%esp
	return ;
  803b55:	90                   	nop
}
  803b56:	c9                   	leave  
  803b57:	c3                   	ret    

00803b58 <chktst>:
void chktst(uint32 n)
{
  803b58:	55                   	push   %ebp
  803b59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803b5b:	6a 00                	push   $0x0
  803b5d:	6a 00                	push   $0x0
  803b5f:	6a 00                	push   $0x0
  803b61:	6a 00                	push   $0x0
  803b63:	ff 75 08             	pushl  0x8(%ebp)
  803b66:	6a 22                	push   $0x22
  803b68:	e8 17 fc ff ff       	call   803784 <syscall>
  803b6d:	83 c4 18             	add    $0x18,%esp
	return ;
  803b70:	90                   	nop
}
  803b71:	c9                   	leave  
  803b72:	c3                   	ret    

00803b73 <inctst>:

void inctst()
{
  803b73:	55                   	push   %ebp
  803b74:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803b76:	6a 00                	push   $0x0
  803b78:	6a 00                	push   $0x0
  803b7a:	6a 00                	push   $0x0
  803b7c:	6a 00                	push   $0x0
  803b7e:	6a 00                	push   $0x0
  803b80:	6a 23                	push   $0x23
  803b82:	e8 fd fb ff ff       	call   803784 <syscall>
  803b87:	83 c4 18             	add    $0x18,%esp
	return ;
  803b8a:	90                   	nop
}
  803b8b:	c9                   	leave  
  803b8c:	c3                   	ret    

00803b8d <gettst>:
uint32 gettst()
{
  803b8d:	55                   	push   %ebp
  803b8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803b90:	6a 00                	push   $0x0
  803b92:	6a 00                	push   $0x0
  803b94:	6a 00                	push   $0x0
  803b96:	6a 00                	push   $0x0
  803b98:	6a 00                	push   $0x0
  803b9a:	6a 24                	push   $0x24
  803b9c:	e8 e3 fb ff ff       	call   803784 <syscall>
  803ba1:	83 c4 18             	add    $0x18,%esp
}
  803ba4:	c9                   	leave  
  803ba5:	c3                   	ret    

00803ba6 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803ba6:	55                   	push   %ebp
  803ba7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803ba9:	6a 00                	push   $0x0
  803bab:	6a 00                	push   $0x0
  803bad:	6a 00                	push   $0x0
  803baf:	6a 00                	push   $0x0
  803bb1:	6a 00                	push   $0x0
  803bb3:	6a 25                	push   $0x25
  803bb5:	e8 ca fb ff ff       	call   803784 <syscall>
  803bba:	83 c4 18             	add    $0x18,%esp
  803bbd:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803bc2:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803bc7:	c9                   	leave  
  803bc8:	c3                   	ret    

00803bc9 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803bc9:	55                   	push   %ebp
  803bca:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  803bcf:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803bd4:	6a 00                	push   $0x0
  803bd6:	6a 00                	push   $0x0
  803bd8:	6a 00                	push   $0x0
  803bda:	6a 00                	push   $0x0
  803bdc:	ff 75 08             	pushl  0x8(%ebp)
  803bdf:	6a 26                	push   $0x26
  803be1:	e8 9e fb ff ff       	call   803784 <syscall>
  803be6:	83 c4 18             	add    $0x18,%esp
	return ;
  803be9:	90                   	nop
}
  803bea:	c9                   	leave  
  803beb:	c3                   	ret    

00803bec <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803bec:	55                   	push   %ebp
  803bed:	89 e5                	mov    %esp,%ebp
  803bef:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803bf0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803bf3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803bf6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  803bfc:	6a 00                	push   $0x0
  803bfe:	53                   	push   %ebx
  803bff:	51                   	push   %ecx
  803c00:	52                   	push   %edx
  803c01:	50                   	push   %eax
  803c02:	6a 27                	push   $0x27
  803c04:	e8 7b fb ff ff       	call   803784 <syscall>
  803c09:	83 c4 18             	add    $0x18,%esp
}
  803c0c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803c0f:	c9                   	leave  
  803c10:	c3                   	ret    

00803c11 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803c11:	55                   	push   %ebp
  803c12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803c14:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c17:	8b 45 08             	mov    0x8(%ebp),%eax
  803c1a:	6a 00                	push   $0x0
  803c1c:	6a 00                	push   $0x0
  803c1e:	6a 00                	push   $0x0
  803c20:	52                   	push   %edx
  803c21:	50                   	push   %eax
  803c22:	6a 28                	push   $0x28
  803c24:	e8 5b fb ff ff       	call   803784 <syscall>
  803c29:	83 c4 18             	add    $0x18,%esp
}
  803c2c:	c9                   	leave  
  803c2d:	c3                   	ret    

00803c2e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803c2e:	55                   	push   %ebp
  803c2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803c31:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c34:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c37:	8b 45 08             	mov    0x8(%ebp),%eax
  803c3a:	6a 00                	push   $0x0
  803c3c:	51                   	push   %ecx
  803c3d:	ff 75 10             	pushl  0x10(%ebp)
  803c40:	52                   	push   %edx
  803c41:	50                   	push   %eax
  803c42:	6a 29                	push   $0x29
  803c44:	e8 3b fb ff ff       	call   803784 <syscall>
  803c49:	83 c4 18             	add    $0x18,%esp
}
  803c4c:	c9                   	leave  
  803c4d:	c3                   	ret    

00803c4e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803c4e:	55                   	push   %ebp
  803c4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803c51:	6a 00                	push   $0x0
  803c53:	6a 00                	push   $0x0
  803c55:	ff 75 10             	pushl  0x10(%ebp)
  803c58:	ff 75 0c             	pushl  0xc(%ebp)
  803c5b:	ff 75 08             	pushl  0x8(%ebp)
  803c5e:	6a 12                	push   $0x12
  803c60:	e8 1f fb ff ff       	call   803784 <syscall>
  803c65:	83 c4 18             	add    $0x18,%esp
	return ;
  803c68:	90                   	nop
}
  803c69:	c9                   	leave  
  803c6a:	c3                   	ret    

00803c6b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803c6b:	55                   	push   %ebp
  803c6c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803c6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c71:	8b 45 08             	mov    0x8(%ebp),%eax
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	6a 00                	push   $0x0
  803c7a:	52                   	push   %edx
  803c7b:	50                   	push   %eax
  803c7c:	6a 2a                	push   $0x2a
  803c7e:	e8 01 fb ff ff       	call   803784 <syscall>
  803c83:	83 c4 18             	add    $0x18,%esp
	return;
  803c86:	90                   	nop
}
  803c87:	c9                   	leave  
  803c88:	c3                   	ret    

00803c89 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803c89:	55                   	push   %ebp
  803c8a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803c8c:	6a 00                	push   $0x0
  803c8e:	6a 00                	push   $0x0
  803c90:	6a 00                	push   $0x0
  803c92:	6a 00                	push   $0x0
  803c94:	6a 00                	push   $0x0
  803c96:	6a 2b                	push   $0x2b
  803c98:	e8 e7 fa ff ff       	call   803784 <syscall>
  803c9d:	83 c4 18             	add    $0x18,%esp
}
  803ca0:	c9                   	leave  
  803ca1:	c3                   	ret    

00803ca2 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803ca2:	55                   	push   %ebp
  803ca3:	89 e5                	mov    %esp,%ebp
  803ca5:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803ca8:	83 ec 04             	sub    $0x4,%esp
  803cab:	68 c8 5c 80 00       	push   $0x805cc8
  803cb0:	68 0a 01 00 00       	push   $0x10a
  803cb5:	68 d8 5c 80 00       	push   $0x805cd8
  803cba:	e8 88 e0 ff ff       	call   801d47 <_panic>

00803cbf <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803cbf:	55                   	push   %ebp
  803cc0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803cc2:	6a 00                	push   $0x0
  803cc4:	6a 00                	push   $0x0
  803cc6:	6a 00                	push   $0x0
  803cc8:	ff 75 0c             	pushl  0xc(%ebp)
  803ccb:	ff 75 08             	pushl  0x8(%ebp)
  803cce:	6a 33                	push   $0x33
  803cd0:	e8 af fa ff ff       	call   803784 <syscall>
  803cd5:	83 c4 18             	add    $0x18,%esp
	return;
  803cd8:	90                   	nop
}
  803cd9:	c9                   	leave  
  803cda:	c3                   	ret    

00803cdb <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803cdb:	55                   	push   %ebp
  803cdc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803cde:	6a 00                	push   $0x0
  803ce0:	6a 00                	push   $0x0
  803ce2:	6a 00                	push   $0x0
  803ce4:	ff 75 0c             	pushl  0xc(%ebp)
  803ce7:	ff 75 08             	pushl  0x8(%ebp)
  803cea:	6a 34                	push   $0x34
  803cec:	e8 93 fa ff ff       	call   803784 <syscall>
  803cf1:	83 c4 18             	add    $0x18,%esp
	return ;
  803cf4:	90                   	nop
}
  803cf5:	c9                   	leave  
  803cf6:	c3                   	ret    

00803cf7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803cf7:	55                   	push   %ebp
  803cf8:	89 e5                	mov    %esp,%ebp
  803cfa:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803cfd:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803d04:	eb 36                	jmp    803d3c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803d06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d09:	c1 e0 04             	shl    $0x4,%eax
  803d0c:	05 60 62 94 00       	add    $0x946260,%eax
  803d11:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803d17:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d1a:	c1 e0 04             	shl    $0x4,%eax
  803d1d:	05 64 62 94 00       	add    $0x946264,%eax
  803d22:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803d28:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d2b:	c1 e0 04             	shl    $0x4,%eax
  803d2e:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d33:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803d39:	ff 45 fc             	incl   -0x4(%ebp)
  803d3c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803d40:	7e c4                	jle    803d06 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803d42:	90                   	nop
  803d43:	c9                   	leave  
  803d44:	c3                   	ret    

00803d45 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803d45:	55                   	push   %ebp
  803d46:	89 e5                	mov    %esp,%ebp
  803d48:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d4b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803d52:	eb 24                	jmp    803d78 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803d54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d57:	c1 e0 04             	shl    $0x4,%eax
  803d5a:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d5f:	8b 00                	mov    (%eax),%eax
  803d61:	83 ec 04             	sub    $0x4,%esp
  803d64:	50                   	push   %eax
  803d65:	ff 75 f4             	pushl  -0xc(%ebp)
  803d68:	68 e8 5c 80 00       	push   $0x805ce8
  803d6d:	e8 a3 e2 ff ff       	call   802015 <cprintf>
  803d72:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d75:	ff 45 f4             	incl   -0xc(%ebp)
  803d78:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803d7c:	7e d6                	jle    803d54 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803d7e:	90                   	nop
  803d7f:	c9                   	leave  
  803d80:	c3                   	ret    

00803d81 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803d81:	55                   	push   %ebp
  803d82:	89 e5                	mov    %esp,%ebp
  803d84:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803d87:	8b 45 08             	mov    0x8(%ebp),%eax
  803d8a:	83 e8 0a             	sub    $0xa,%eax
  803d8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803d90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d93:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803d96:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803d99:	8a 00                	mov    (%eax),%al
  803d9b:	0f b6 c0             	movzbl %al,%eax
  803d9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803da1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803da4:	ba 01 00 00 00       	mov    $0x1,%edx
  803da9:	88 c1                	mov    %al,%cl
  803dab:	d3 e2                	shl    %cl,%edx
  803dad:	89 d0                	mov    %edx,%eax

}
  803daf:	c9                   	leave  
  803db0:	c3                   	ret    

00803db1 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803db1:	55                   	push   %ebp
  803db2:	89 e5                	mov    %esp,%ebp
  803db4:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803db7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803dbb:	75 0a                	jne    803dc7 <alloc_block+0x16>
  803dbd:	b8 00 00 00 00       	mov    $0x0,%eax
  803dc2:	e9 9e 04 00 00       	jmp    804265 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  803dca:	83 c0 0a             	add    $0xa,%eax
  803dcd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803dd0:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803dd7:	eb 1e                	jmp    803df7 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803dd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ddc:	ba 01 00 00 00       	mov    $0x1,%edx
  803de1:	88 c1                	mov    %al,%cl
  803de3:	d3 e2                	shl    %cl,%edx
  803de5:	89 d0                	mov    %edx,%eax
  803de7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803dea:	72 08                	jb     803df4 <alloc_block+0x43>
			level=i;
  803dec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803def:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803df2:	eb 09                	jmp    803dfd <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803df4:	ff 45 f0             	incl   -0x10(%ebp)
  803df7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803dfb:	7e dc                	jle    803dd9 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803dfd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803e04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e07:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803e0a:	eb 23                	jmp    803e2f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803e0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e0f:	c1 e0 04             	shl    $0x4,%eax
  803e12:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e17:	8b 00                	mov    (%eax),%eax
  803e19:	85 c0                	test   %eax,%eax
  803e1b:	74 0f                	je     803e2c <alloc_block+0x7b>
			found = 1;
  803e1d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803e24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e27:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803e2a:	eb 09                	jmp    803e35 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803e2c:	ff 45 e4             	incl   -0x1c(%ebp)
  803e2f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803e33:	7e d7                	jle    803e0c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803e35:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803e39:	0f 85 4e 03 00 00    	jne    80418d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803e3f:	e8 46 f2 ff ff       	call   80308a <create_buddy_space>
  803e44:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803e47:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803e4b:	75 0a                	jne    803e57 <alloc_block+0xa6>
  803e4d:	b8 00 00 00 00       	mov    $0x0,%eax
  803e52:	e9 0e 04 00 00       	jmp    804265 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803e57:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e5a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803e5d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e60:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803e63:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803e66:	05 00 08 00 00       	add    $0x800,%eax
  803e6b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803e6e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803e71:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803e74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e77:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803e7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e7e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803e81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e84:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803e88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e8b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803e8e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803e92:	75 14                	jne    803ea8 <alloc_block+0xf7>
  803e94:	83 ec 04             	sub    $0x4,%esp
  803e97:	68 f8 5c 80 00       	push   $0x805cf8
  803e9c:	6a 5a                	push   $0x5a
  803e9e:	68 1b 5d 80 00       	push   $0x805d1b
  803ea3:	e8 9f de ff ff       	call   801d47 <_panic>
  803ea8:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803eae:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803eb1:	89 50 02             	mov    %edx,0x2(%eax)
  803eb4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803eb7:	8b 40 02             	mov    0x2(%eax),%eax
  803eba:	85 c0                	test   %eax,%eax
  803ebc:	74 0d                	je     803ecb <alloc_block+0x11a>
  803ebe:	a1 10 63 94 00       	mov    0x946310,%eax
  803ec3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803ec6:	89 50 06             	mov    %edx,0x6(%eax)
  803ec9:	eb 08                	jmp    803ed3 <alloc_block+0x122>
  803ecb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ece:	a3 14 63 94 00       	mov    %eax,0x946314
  803ed3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ed6:	a3 10 63 94 00       	mov    %eax,0x946310
  803edb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ede:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ee5:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803eea:	40                   	inc    %eax
  803eeb:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803ef0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803ef4:	75 14                	jne    803f0a <alloc_block+0x159>
  803ef6:	83 ec 04             	sub    $0x4,%esp
  803ef9:	68 f8 5c 80 00       	push   $0x805cf8
  803efe:	6a 5b                	push   $0x5b
  803f00:	68 1b 5d 80 00       	push   $0x805d1b
  803f05:	e8 3d de ff ff       	call   801d47 <_panic>
  803f0a:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803f10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f13:	89 50 02             	mov    %edx,0x2(%eax)
  803f16:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f19:	8b 40 02             	mov    0x2(%eax),%eax
  803f1c:	85 c0                	test   %eax,%eax
  803f1e:	74 0d                	je     803f2d <alloc_block+0x17c>
  803f20:	a1 10 63 94 00       	mov    0x946310,%eax
  803f25:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803f28:	89 50 06             	mov    %edx,0x6(%eax)
  803f2b:	eb 08                	jmp    803f35 <alloc_block+0x184>
  803f2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f30:	a3 14 63 94 00       	mov    %eax,0x946314
  803f35:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f38:	a3 10 63 94 00       	mov    %eax,0x946310
  803f3d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f40:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f47:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803f4c:	40                   	inc    %eax
  803f4d:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803f52:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803f59:	e9 2f 02 00 00       	jmp    80418d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803f5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f61:	c1 e0 04             	shl    $0x4,%eax
  803f64:	05 60 62 94 00       	add    $0x946260,%eax
  803f69:	8b 00                	mov    (%eax),%eax
  803f6b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803f6e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f72:	75 14                	jne    803f88 <alloc_block+0x1d7>
  803f74:	83 ec 04             	sub    $0x4,%esp
  803f77:	68 33 5d 80 00       	push   $0x805d33
  803f7c:	6a 62                	push   $0x62
  803f7e:	68 1b 5d 80 00       	push   $0x805d1b
  803f83:	e8 bf dd ff ff       	call   801d47 <_panic>
  803f88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f8b:	8b 40 02             	mov    0x2(%eax),%eax
  803f8e:	85 c0                	test   %eax,%eax
  803f90:	74 11                	je     803fa3 <alloc_block+0x1f2>
  803f92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f95:	8b 40 02             	mov    0x2(%eax),%eax
  803f98:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803f9b:	8b 52 06             	mov    0x6(%edx),%edx
  803f9e:	89 50 06             	mov    %edx,0x6(%eax)
  803fa1:	eb 14                	jmp    803fb7 <alloc_block+0x206>
  803fa3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fa6:	8b 40 06             	mov    0x6(%eax),%eax
  803fa9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803fac:	c1 e2 04             	shl    $0x4,%edx
  803faf:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803fb5:	89 02                	mov    %eax,(%edx)
  803fb7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fba:	8b 40 06             	mov    0x6(%eax),%eax
  803fbd:	85 c0                	test   %eax,%eax
  803fbf:	74 11                	je     803fd2 <alloc_block+0x221>
  803fc1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fc4:	8b 40 06             	mov    0x6(%eax),%eax
  803fc7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fca:	8b 52 02             	mov    0x2(%edx),%edx
  803fcd:	89 50 02             	mov    %edx,0x2(%eax)
  803fd0:	eb 14                	jmp    803fe6 <alloc_block+0x235>
  803fd2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fd5:	8b 40 02             	mov    0x2(%eax),%eax
  803fd8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803fdb:	c1 e2 04             	shl    $0x4,%edx
  803fde:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803fe4:	89 02                	mov    %eax,(%edx)
  803fe6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fe9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803ff0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ff3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ffa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ffd:	c1 e0 04             	shl    $0x4,%eax
  804000:	05 6c 62 94 00       	add    $0x94626c,%eax
  804005:	8b 00                	mov    (%eax),%eax
  804007:	8d 50 ff             	lea    -0x1(%eax),%edx
  80400a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80400d:	c1 e0 04             	shl    $0x4,%eax
  804010:	05 6c 62 94 00       	add    $0x94626c,%eax
  804015:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  804017:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80401a:	48                   	dec    %eax
  80401b:	ba 01 00 00 00       	mov    $0x1,%edx
  804020:	88 c1                	mov    %al,%cl
  804022:	d3 e2                	shl    %cl,%edx
  804024:	89 d0                	mov    %edx,%eax
  804026:	89 c2                	mov    %eax,%edx
  804028:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80402b:	31 d0                	xor    %edx,%eax
  80402d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  804030:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804033:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804036:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804039:	8d 50 ff             	lea    -0x1(%eax),%edx
  80403c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80403f:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804041:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804044:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804048:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80404b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80404f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804052:	8d 50 ff             	lea    -0x1(%eax),%edx
  804055:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804058:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80405a:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80405e:	75 14                	jne    804074 <alloc_block+0x2c3>
  804060:	83 ec 04             	sub    $0x4,%esp
  804063:	68 f8 5c 80 00       	push   $0x805cf8
  804068:	6a 69                	push   $0x69
  80406a:	68 1b 5d 80 00       	push   $0x805d1b
  80406f:	e8 d3 dc ff ff       	call   801d47 <_panic>
  804074:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804077:	48                   	dec    %eax
  804078:	c1 e0 04             	shl    $0x4,%eax
  80407b:	05 60 62 94 00       	add    $0x946260,%eax
  804080:	8b 10                	mov    (%eax),%edx
  804082:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804085:	89 50 02             	mov    %edx,0x2(%eax)
  804088:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80408b:	8b 40 02             	mov    0x2(%eax),%eax
  80408e:	85 c0                	test   %eax,%eax
  804090:	74 16                	je     8040a8 <alloc_block+0x2f7>
  804092:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804095:	48                   	dec    %eax
  804096:	c1 e0 04             	shl    $0x4,%eax
  804099:	05 60 62 94 00       	add    $0x946260,%eax
  80409e:	8b 00                	mov    (%eax),%eax
  8040a0:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8040a3:	89 50 06             	mov    %edx,0x6(%eax)
  8040a6:	eb 12                	jmp    8040ba <alloc_block+0x309>
  8040a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040ab:	48                   	dec    %eax
  8040ac:	c1 e0 04             	shl    $0x4,%eax
  8040af:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8040b5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040b8:	89 02                	mov    %eax,(%edx)
  8040ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040bd:	48                   	dec    %eax
  8040be:	c1 e0 04             	shl    $0x4,%eax
  8040c1:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8040c7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040ca:	89 02                	mov    %eax,(%edx)
  8040cc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040d6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040d9:	48                   	dec    %eax
  8040da:	89 c2                	mov    %eax,%edx
  8040dc:	c1 e2 04             	shl    $0x4,%edx
  8040df:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8040e5:	8b 12                	mov    (%edx),%edx
  8040e7:	42                   	inc    %edx
  8040e8:	c1 e0 04             	shl    $0x4,%eax
  8040eb:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040f0:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8040f2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8040f6:	75 14                	jne    80410c <alloc_block+0x35b>
  8040f8:	83 ec 04             	sub    $0x4,%esp
  8040fb:	68 f8 5c 80 00       	push   $0x805cf8
  804100:	6a 6a                	push   $0x6a
  804102:	68 1b 5d 80 00       	push   $0x805d1b
  804107:	e8 3b dc ff ff       	call   801d47 <_panic>
  80410c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80410f:	48                   	dec    %eax
  804110:	c1 e0 04             	shl    $0x4,%eax
  804113:	05 60 62 94 00       	add    $0x946260,%eax
  804118:	8b 10                	mov    (%eax),%edx
  80411a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80411d:	89 50 02             	mov    %edx,0x2(%eax)
  804120:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804123:	8b 40 02             	mov    0x2(%eax),%eax
  804126:	85 c0                	test   %eax,%eax
  804128:	74 16                	je     804140 <alloc_block+0x38f>
  80412a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80412d:	48                   	dec    %eax
  80412e:	c1 e0 04             	shl    $0x4,%eax
  804131:	05 60 62 94 00       	add    $0x946260,%eax
  804136:	8b 00                	mov    (%eax),%eax
  804138:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80413b:	89 50 06             	mov    %edx,0x6(%eax)
  80413e:	eb 12                	jmp    804152 <alloc_block+0x3a1>
  804140:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804143:	48                   	dec    %eax
  804144:	c1 e0 04             	shl    $0x4,%eax
  804147:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80414d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804150:	89 02                	mov    %eax,(%edx)
  804152:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804155:	48                   	dec    %eax
  804156:	c1 e0 04             	shl    $0x4,%eax
  804159:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80415f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804162:	89 02                	mov    %eax,(%edx)
  804164:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804167:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80416e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804171:	48                   	dec    %eax
  804172:	89 c2                	mov    %eax,%edx
  804174:	c1 e2 04             	shl    $0x4,%edx
  804177:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80417d:	8b 12                	mov    (%edx),%edx
  80417f:	42                   	inc    %edx
  804180:	c1 e0 04             	shl    $0x4,%eax
  804183:	05 6c 62 94 00       	add    $0x94626c,%eax
  804188:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80418a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80418d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804190:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804193:	0f 87 c5 fd ff ff    	ja     803f5e <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804199:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80419c:	c1 e0 04             	shl    $0x4,%eax
  80419f:	05 60 62 94 00       	add    $0x946260,%eax
  8041a4:	8b 00                	mov    (%eax),%eax
  8041a6:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8041a9:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8041ad:	75 14                	jne    8041c3 <alloc_block+0x412>
  8041af:	83 ec 04             	sub    $0x4,%esp
  8041b2:	68 33 5d 80 00       	push   $0x805d33
  8041b7:	6a 6e                	push   $0x6e
  8041b9:	68 1b 5d 80 00       	push   $0x805d1b
  8041be:	e8 84 db ff ff       	call   801d47 <_panic>
  8041c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041c6:	8b 40 02             	mov    0x2(%eax),%eax
  8041c9:	85 c0                	test   %eax,%eax
  8041cb:	74 11                	je     8041de <alloc_block+0x42d>
  8041cd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041d0:	8b 40 02             	mov    0x2(%eax),%eax
  8041d3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8041d6:	8b 52 06             	mov    0x6(%edx),%edx
  8041d9:	89 50 06             	mov    %edx,0x6(%eax)
  8041dc:	eb 14                	jmp    8041f2 <alloc_block+0x441>
  8041de:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041e1:	8b 40 06             	mov    0x6(%eax),%eax
  8041e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8041e7:	c1 e2 04             	shl    $0x4,%edx
  8041ea:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8041f0:	89 02                	mov    %eax,(%edx)
  8041f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041f5:	8b 40 06             	mov    0x6(%eax),%eax
  8041f8:	85 c0                	test   %eax,%eax
  8041fa:	74 11                	je     80420d <alloc_block+0x45c>
  8041fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041ff:	8b 40 06             	mov    0x6(%eax),%eax
  804202:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804205:	8b 52 02             	mov    0x2(%edx),%edx
  804208:	89 50 02             	mov    %edx,0x2(%eax)
  80420b:	eb 14                	jmp    804221 <alloc_block+0x470>
  80420d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804210:	8b 40 02             	mov    0x2(%eax),%eax
  804213:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804216:	c1 e2 04             	shl    $0x4,%edx
  804219:	81 c2 60 62 94 00    	add    $0x946260,%edx
  80421f:	89 02                	mov    %eax,(%edx)
  804221:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804224:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80422b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80422e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804235:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804238:	c1 e0 04             	shl    $0x4,%eax
  80423b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804240:	8b 00                	mov    (%eax),%eax
  804242:	8d 50 ff             	lea    -0x1(%eax),%edx
  804245:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804248:	c1 e0 04             	shl    $0x4,%eax
  80424b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804250:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804252:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804255:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804259:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80425c:	83 c0 0a             	add    $0xa,%eax
  80425f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804262:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804265:	c9                   	leave  
  804266:	c3                   	ret    

00804267 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804267:	55                   	push   %ebp
  804268:	89 e5                	mov    %esp,%ebp
  80426a:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80426d:	8b 45 08             	mov    0x8(%ebp),%eax
  804270:	83 e8 0a             	sub    $0xa,%eax
  804273:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804276:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804279:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80427c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80427f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804283:	e9 1a 01 00 00       	jmp    8043a2 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804288:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80428b:	83 c0 0a             	add    $0xa,%eax
  80428e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804291:	ff 75 ec             	pushl  -0x14(%ebp)
  804294:	e8 e8 fa ff ff       	call   803d81 <get_block_size>
  804299:	83 c4 04             	add    $0x4,%esp
  80429c:	33 45 f4             	xor    -0xc(%ebp),%eax
  80429f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8042a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042a5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8042a8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042ab:	8a 40 01             	mov    0x1(%eax),%al
  8042ae:	3c 01                	cmp    $0x1,%al
  8042b0:	0f 85 f9 00 00 00    	jne    8043af <free_block+0x148>
  8042b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042b9:	8a 10                	mov    (%eax),%dl
  8042bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042be:	8a 00                	mov    (%eax),%al
  8042c0:	38 c2                	cmp    %al,%dl
  8042c2:	0f 85 e7 00 00 00    	jne    8043af <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8042c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042cb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042ce:	73 06                	jae    8042d6 <free_block+0x6f>
  8042d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8042d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8042da:	75 17                	jne    8042f3 <free_block+0x8c>
  8042dc:	83 ec 04             	sub    $0x4,%esp
  8042df:	68 33 5d 80 00       	push   $0x805d33
  8042e4:	68 83 00 00 00       	push   $0x83
  8042e9:	68 1b 5d 80 00       	push   $0x805d1b
  8042ee:	e8 54 da ff ff       	call   801d47 <_panic>
  8042f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042f6:	8b 40 02             	mov    0x2(%eax),%eax
  8042f9:	85 c0                	test   %eax,%eax
  8042fb:	74 11                	je     80430e <free_block+0xa7>
  8042fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804300:	8b 40 02             	mov    0x2(%eax),%eax
  804303:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804306:	8b 52 06             	mov    0x6(%edx),%edx
  804309:	89 50 06             	mov    %edx,0x6(%eax)
  80430c:	eb 19                	jmp    804327 <free_block+0xc0>
  80430e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804311:	8a 00                	mov    (%eax),%al
  804313:	0f b6 d0             	movzbl %al,%edx
  804316:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804319:	8b 40 06             	mov    0x6(%eax),%eax
  80431c:	c1 e2 04             	shl    $0x4,%edx
  80431f:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804325:	89 02                	mov    %eax,(%edx)
  804327:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80432a:	8b 40 06             	mov    0x6(%eax),%eax
  80432d:	85 c0                	test   %eax,%eax
  80432f:	74 11                	je     804342 <free_block+0xdb>
  804331:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804334:	8b 40 06             	mov    0x6(%eax),%eax
  804337:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80433a:	8b 52 02             	mov    0x2(%edx),%edx
  80433d:	89 50 02             	mov    %edx,0x2(%eax)
  804340:	eb 19                	jmp    80435b <free_block+0xf4>
  804342:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804345:	8a 00                	mov    (%eax),%al
  804347:	0f b6 d0             	movzbl %al,%edx
  80434a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80434d:	8b 40 02             	mov    0x2(%eax),%eax
  804350:	c1 e2 04             	shl    $0x4,%edx
  804353:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804359:	89 02                	mov    %eax,(%edx)
  80435b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80435e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804365:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804368:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80436f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804372:	8a 00                	mov    (%eax),%al
  804374:	0f b6 c0             	movzbl %al,%eax
  804377:	89 c2                	mov    %eax,%edx
  804379:	c1 e2 04             	shl    $0x4,%edx
  80437c:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804382:	8b 12                	mov    (%edx),%edx
  804384:	4a                   	dec    %edx
  804385:	c1 e0 04             	shl    $0x4,%eax
  804388:	05 6c 62 94 00       	add    $0x94626c,%eax
  80438d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80438f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804392:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804395:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804398:	8a 00                	mov    (%eax),%al
  80439a:	8d 50 01             	lea    0x1(%eax),%edx
  80439d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043a0:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8043a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043a5:	8a 00                	mov    (%eax),%al
  8043a7:	3c 0b                	cmp    $0xb,%al
  8043a9:	0f 86 d9 fe ff ff    	jbe    804288 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8043af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043b2:	8a 00                	mov    (%eax),%al
  8043b4:	3c 0b                	cmp    $0xb,%al
  8043b6:	76 1c                	jbe    8043d4 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8043b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043bb:	83 c0 0a             	add    $0xa,%eax
  8043be:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8043c1:	83 ec 0c             	sub    $0xc,%esp
  8043c4:	ff 75 e0             	pushl  -0x20(%ebp)
  8043c7:	e8 08 ed ff ff       	call   8030d4 <delete_buddy_space>
  8043cc:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8043cf:	e9 af 00 00 00       	jmp    804483 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8043d4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8043d8:	75 17                	jne    8043f1 <free_block+0x18a>
  8043da:	83 ec 04             	sub    $0x4,%esp
  8043dd:	68 f8 5c 80 00       	push   $0x805cf8
  8043e2:	68 8d 00 00 00       	push   $0x8d
  8043e7:	68 1b 5d 80 00       	push   $0x805d1b
  8043ec:	e8 56 d9 ff ff       	call   801d47 <_panic>
  8043f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043f4:	8a 00                	mov    (%eax),%al
  8043f6:	0f b6 c0             	movzbl %al,%eax
  8043f9:	c1 e0 04             	shl    $0x4,%eax
  8043fc:	05 60 62 94 00       	add    $0x946260,%eax
  804401:	8b 10                	mov    (%eax),%edx
  804403:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804406:	89 50 02             	mov    %edx,0x2(%eax)
  804409:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80440c:	8b 40 02             	mov    0x2(%eax),%eax
  80440f:	85 c0                	test   %eax,%eax
  804411:	74 1a                	je     80442d <free_block+0x1c6>
  804413:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804416:	8a 00                	mov    (%eax),%al
  804418:	0f b6 c0             	movzbl %al,%eax
  80441b:	c1 e0 04             	shl    $0x4,%eax
  80441e:	05 60 62 94 00       	add    $0x946260,%eax
  804423:	8b 00                	mov    (%eax),%eax
  804425:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804428:	89 50 06             	mov    %edx,0x6(%eax)
  80442b:	eb 16                	jmp    804443 <free_block+0x1dc>
  80442d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804430:	8a 00                	mov    (%eax),%al
  804432:	0f b6 c0             	movzbl %al,%eax
  804435:	c1 e0 04             	shl    $0x4,%eax
  804438:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80443e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804441:	89 02                	mov    %eax,(%edx)
  804443:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804446:	8a 00                	mov    (%eax),%al
  804448:	0f b6 c0             	movzbl %al,%eax
  80444b:	c1 e0 04             	shl    $0x4,%eax
  80444e:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804454:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804457:	89 02                	mov    %eax,(%edx)
  804459:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80445c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804463:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804466:	8a 00                	mov    (%eax),%al
  804468:	0f b6 c0             	movzbl %al,%eax
  80446b:	89 c2                	mov    %eax,%edx
  80446d:	c1 e2 04             	shl    $0x4,%edx
  804470:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804476:	8b 12                	mov    (%edx),%edx
  804478:	42                   	inc    %edx
  804479:	c1 e0 04             	shl    $0x4,%eax
  80447c:	05 6c 62 94 00       	add    $0x94626c,%eax
  804481:	89 10                	mov    %edx,(%eax)
}
  804483:	90                   	nop
  804484:	c9                   	leave  
  804485:	c3                   	ret    

00804486 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804486:	55                   	push   %ebp
  804487:	89 e5                	mov    %esp,%ebp
  804489:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80448c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804490:	75 13                	jne    8044a5 <realloc_block+0x1f>
  804492:	83 ec 0c             	sub    $0xc,%esp
  804495:	ff 75 0c             	pushl  0xc(%ebp)
  804498:	e8 14 f9 ff ff       	call   803db1 <alloc_block>
  80449d:	83 c4 10             	add    $0x10,%esp
  8044a0:	e9 a7 03 00 00       	jmp    80484c <realloc_block+0x3c6>
	if(newSize==0){
  8044a5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8044a9:	75 18                	jne    8044c3 <realloc_block+0x3d>
		free_block(va);
  8044ab:	83 ec 0c             	sub    $0xc,%esp
  8044ae:	ff 75 08             	pushl  0x8(%ebp)
  8044b1:	e8 b1 fd ff ff       	call   804267 <free_block>
  8044b6:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8044b9:	b8 00 00 00 00       	mov    $0x0,%eax
  8044be:	e9 89 03 00 00       	jmp    80484c <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8044c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8044c6:	83 e8 0a             	sub    $0xa,%eax
  8044c9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8044cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044cf:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8044d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8044d5:	83 c0 0a             	add    $0xa,%eax
  8044d8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8044db:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8044e2:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8044e9:	eb 1e                	jmp    804509 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8044eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044ee:	ba 01 00 00 00       	mov    $0x1,%edx
  8044f3:	88 c1                	mov    %al,%cl
  8044f5:	d3 e2                	shl    %cl,%edx
  8044f7:	89 d0                	mov    %edx,%eax
  8044f9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8044fc:	72 08                	jb     804506 <realloc_block+0x80>
			needed_level=i;
  8044fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804501:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  804504:	eb 09                	jmp    80450f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  804506:	ff 45 f0             	incl   -0x10(%ebp)
  804509:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80450d:	7e dc                	jle    8044eb <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80450f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  804513:	75 0a                	jne    80451f <realloc_block+0x99>
  804515:	b8 00 00 00 00       	mov    $0x0,%eax
  80451a:	e9 2d 03 00 00       	jmp    80484c <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80451f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804522:	8a 00                	mov    (%eax),%al
  804524:	0f b6 c0             	movzbl %al,%eax
  804527:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80452a:	0f 8c 0b 01 00 00    	jl     80463b <realloc_block+0x1b5>
		while(cur->level>needed_level){
  804530:	e9 ed 00 00 00       	jmp    804622 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  804535:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804538:	8a 00                	mov    (%eax),%al
  80453a:	0f b6 c0             	movzbl %al,%eax
  80453d:	48                   	dec    %eax
  80453e:	ba 01 00 00 00       	mov    $0x1,%edx
  804543:	88 c1                	mov    %al,%cl
  804545:	d3 e2                	shl    %cl,%edx
  804547:	89 d0                	mov    %edx,%eax
  804549:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80454c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80454f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804552:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  804555:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804558:	8a 00                	mov    (%eax),%al
  80455a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80455d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804560:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  804562:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804565:	8a 10                	mov    (%eax),%dl
  804567:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80456a:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80456c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80456f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  804573:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804577:	75 17                	jne    804590 <realloc_block+0x10a>
  804579:	83 ec 04             	sub    $0x4,%esp
  80457c:	68 f8 5c 80 00       	push   $0x805cf8
  804581:	68 b4 00 00 00       	push   $0xb4
  804586:	68 1b 5d 80 00       	push   $0x805d1b
  80458b:	e8 b7 d7 ff ff       	call   801d47 <_panic>
  804590:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804593:	8a 00                	mov    (%eax),%al
  804595:	0f b6 c0             	movzbl %al,%eax
  804598:	c1 e0 04             	shl    $0x4,%eax
  80459b:	05 60 62 94 00       	add    $0x946260,%eax
  8045a0:	8b 10                	mov    (%eax),%edx
  8045a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045a5:	89 50 02             	mov    %edx,0x2(%eax)
  8045a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045ab:	8b 40 02             	mov    0x2(%eax),%eax
  8045ae:	85 c0                	test   %eax,%eax
  8045b0:	74 1a                	je     8045cc <realloc_block+0x146>
  8045b2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045b5:	8a 00                	mov    (%eax),%al
  8045b7:	0f b6 c0             	movzbl %al,%eax
  8045ba:	c1 e0 04             	shl    $0x4,%eax
  8045bd:	05 60 62 94 00       	add    $0x946260,%eax
  8045c2:	8b 00                	mov    (%eax),%eax
  8045c4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8045c7:	89 50 06             	mov    %edx,0x6(%eax)
  8045ca:	eb 16                	jmp    8045e2 <realloc_block+0x15c>
  8045cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045cf:	8a 00                	mov    (%eax),%al
  8045d1:	0f b6 c0             	movzbl %al,%eax
  8045d4:	c1 e0 04             	shl    $0x4,%eax
  8045d7:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8045dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045e0:	89 02                	mov    %eax,(%edx)
  8045e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045e5:	8a 00                	mov    (%eax),%al
  8045e7:	0f b6 c0             	movzbl %al,%eax
  8045ea:	c1 e0 04             	shl    $0x4,%eax
  8045ed:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8045f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045f6:	89 02                	mov    %eax,(%edx)
  8045f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045fb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804602:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804605:	8a 00                	mov    (%eax),%al
  804607:	0f b6 c0             	movzbl %al,%eax
  80460a:	89 c2                	mov    %eax,%edx
  80460c:	c1 e2 04             	shl    $0x4,%edx
  80460f:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804615:	8b 12                	mov    (%edx),%edx
  804617:	42                   	inc    %edx
  804618:	c1 e0 04             	shl    $0x4,%eax
  80461b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804620:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  804622:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804625:	8a 00                	mov    (%eax),%al
  804627:	0f b6 c0             	movzbl %al,%eax
  80462a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80462d:	0f 8f 02 ff ff ff    	jg     804535 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  804633:	8b 45 08             	mov    0x8(%ebp),%eax
  804636:	e9 11 02 00 00       	jmp    80484c <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80463b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80463e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  804641:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804644:	8a 00                	mov    (%eax),%al
  804646:	0f b6 c0             	movzbl %al,%eax
  804649:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80464c:	eb 42                	jmp    804690 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80464e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804651:	ba 01 00 00 00       	mov    $0x1,%edx
  804656:	88 c1                	mov    %al,%cl
  804658:	d3 e2                	shl    %cl,%edx
  80465a:	89 d0                	mov    %edx,%eax
  80465c:	33 45 ec             	xor    -0x14(%ebp),%eax
  80465f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804662:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804665:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804668:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80466b:	8a 40 01             	mov    0x1(%eax),%al
  80466e:	3c 01                	cmp    $0x1,%al
  804670:	75 26                	jne    804698 <realloc_block+0x212>
  804672:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804675:	8a 00                	mov    (%eax),%al
  804677:	0f b6 c0             	movzbl %al,%eax
  80467a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80467d:	75 19                	jne    804698 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80467f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804682:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804685:	73 06                	jae    80468d <realloc_block+0x207>
  804687:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80468a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80468d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804690:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804693:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804696:	7c b6                	jl     80464e <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804698:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80469b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80469e:	0f 85 56 01 00 00    	jne    8047fa <realloc_block+0x374>
		check_address=address;
  8046a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8046a7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8046aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8046ad:	8a 00                	mov    (%eax),%al
  8046af:	0f b6 c0             	movzbl %al,%eax
  8046b2:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8046b5:	e9 e4 00 00 00       	jmp    80479e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8046ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8046bd:	ba 01 00 00 00       	mov    $0x1,%edx
  8046c2:	88 c1                	mov    %al,%cl
  8046c4:	d3 e2                	shl    %cl,%edx
  8046c6:	89 d0                	mov    %edx,%eax
  8046c8:	33 45 ec             	xor    -0x14(%ebp),%eax
  8046cb:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8046ce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8046d1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8046d4:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8046d8:	75 17                	jne    8046f1 <realloc_block+0x26b>
  8046da:	83 ec 04             	sub    $0x4,%esp
  8046dd:	68 33 5d 80 00       	push   $0x805d33
  8046e2:	68 ca 00 00 00       	push   $0xca
  8046e7:	68 1b 5d 80 00       	push   $0x805d1b
  8046ec:	e8 56 d6 ff ff       	call   801d47 <_panic>
  8046f1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046f4:	8b 40 02             	mov    0x2(%eax),%eax
  8046f7:	85 c0                	test   %eax,%eax
  8046f9:	74 11                	je     80470c <realloc_block+0x286>
  8046fb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046fe:	8b 40 02             	mov    0x2(%eax),%eax
  804701:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804704:	8b 52 06             	mov    0x6(%edx),%edx
  804707:	89 50 06             	mov    %edx,0x6(%eax)
  80470a:	eb 19                	jmp    804725 <realloc_block+0x29f>
  80470c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80470f:	8a 00                	mov    (%eax),%al
  804711:	0f b6 d0             	movzbl %al,%edx
  804714:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804717:	8b 40 06             	mov    0x6(%eax),%eax
  80471a:	c1 e2 04             	shl    $0x4,%edx
  80471d:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804723:	89 02                	mov    %eax,(%edx)
  804725:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804728:	8b 40 06             	mov    0x6(%eax),%eax
  80472b:	85 c0                	test   %eax,%eax
  80472d:	74 11                	je     804740 <realloc_block+0x2ba>
  80472f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804732:	8b 40 06             	mov    0x6(%eax),%eax
  804735:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804738:	8b 52 02             	mov    0x2(%edx),%edx
  80473b:	89 50 02             	mov    %edx,0x2(%eax)
  80473e:	eb 19                	jmp    804759 <realloc_block+0x2d3>
  804740:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804743:	8a 00                	mov    (%eax),%al
  804745:	0f b6 d0             	movzbl %al,%edx
  804748:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80474b:	8b 40 02             	mov    0x2(%eax),%eax
  80474e:	c1 e2 04             	shl    $0x4,%edx
  804751:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804757:	89 02                	mov    %eax,(%edx)
  804759:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80475c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804763:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804766:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80476d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804770:	8a 00                	mov    (%eax),%al
  804772:	0f b6 c0             	movzbl %al,%eax
  804775:	89 c2                	mov    %eax,%edx
  804777:	c1 e2 04             	shl    $0x4,%edx
  80477a:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804780:	8b 12                	mov    (%edx),%edx
  804782:	4a                   	dec    %edx
  804783:	c1 e0 04             	shl    $0x4,%eax
  804786:	05 6c 62 94 00       	add    $0x94626c,%eax
  80478b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80478d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804790:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804793:	73 06                	jae    80479b <realloc_block+0x315>
  804795:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804798:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80479b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80479e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8047a1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8047a4:	0f 8c 10 ff ff ff    	jl     8046ba <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8047aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8047ad:	83 c0 0a             	add    $0xa,%eax
  8047b0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8047b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8047b6:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8047b9:	74 23                	je     8047de <realloc_block+0x358>
  8047bb:	83 ec 0c             	sub    $0xc,%esp
  8047be:	ff 75 08             	pushl  0x8(%ebp)
  8047c1:	e8 bb f5 ff ff       	call   803d81 <get_block_size>
  8047c6:	83 c4 10             	add    $0x10,%esp
  8047c9:	83 e8 0a             	sub    $0xa,%eax
  8047cc:	83 ec 04             	sub    $0x4,%esp
  8047cf:	50                   	push   %eax
  8047d0:	ff 75 08             	pushl  0x8(%ebp)
  8047d3:	ff 75 c0             	pushl  -0x40(%ebp)
  8047d6:	e8 1c e2 ff ff       	call   8029f7 <memmove>
  8047db:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8047de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8047e1:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8047e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047e7:	88 c2                	mov    %al,%dl
  8047e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8047ec:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8047ee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8047f1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8047f5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8047f8:	eb 52                	jmp    80484c <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8047fa:	83 ec 0c             	sub    $0xc,%esp
  8047fd:	ff 75 0c             	pushl  0xc(%ebp)
  804800:	e8 ac f5 ff ff       	call   803db1 <alloc_block>
  804805:	83 c4 10             	add    $0x10,%esp
  804808:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80480b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80480f:	74 36                	je     804847 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804811:	83 ec 0c             	sub    $0xc,%esp
  804814:	ff 75 08             	pushl  0x8(%ebp)
  804817:	e8 65 f5 ff ff       	call   803d81 <get_block_size>
  80481c:	83 c4 10             	add    $0x10,%esp
  80481f:	83 e8 0a             	sub    $0xa,%eax
  804822:	83 ec 04             	sub    $0x4,%esp
  804825:	50                   	push   %eax
  804826:	ff 75 08             	pushl  0x8(%ebp)
  804829:	ff 75 b8             	pushl  -0x48(%ebp)
  80482c:	e8 4e e1 ff ff       	call   80297f <memcpy>
  804831:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804834:	83 ec 0c             	sub    $0xc,%esp
  804837:	ff 75 08             	pushl  0x8(%ebp)
  80483a:	e8 28 fa ff ff       	call   804267 <free_block>
  80483f:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804842:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804845:	eb 05                	jmp    80484c <realloc_block+0x3c6>
	}
	return NULL;
  804847:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80484c:	c9                   	leave  
  80484d:	c3                   	ret    
  80484e:	66 90                	xchg   %ax,%ax

00804850 <__udivdi3>:
  804850:	55                   	push   %ebp
  804851:	57                   	push   %edi
  804852:	56                   	push   %esi
  804853:	53                   	push   %ebx
  804854:	83 ec 1c             	sub    $0x1c,%esp
  804857:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80485b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80485f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804863:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804867:	89 ca                	mov    %ecx,%edx
  804869:	89 f8                	mov    %edi,%eax
  80486b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80486f:	85 f6                	test   %esi,%esi
  804871:	75 2d                	jne    8048a0 <__udivdi3+0x50>
  804873:	39 cf                	cmp    %ecx,%edi
  804875:	77 65                	ja     8048dc <__udivdi3+0x8c>
  804877:	89 fd                	mov    %edi,%ebp
  804879:	85 ff                	test   %edi,%edi
  80487b:	75 0b                	jne    804888 <__udivdi3+0x38>
  80487d:	b8 01 00 00 00       	mov    $0x1,%eax
  804882:	31 d2                	xor    %edx,%edx
  804884:	f7 f7                	div    %edi
  804886:	89 c5                	mov    %eax,%ebp
  804888:	31 d2                	xor    %edx,%edx
  80488a:	89 c8                	mov    %ecx,%eax
  80488c:	f7 f5                	div    %ebp
  80488e:	89 c1                	mov    %eax,%ecx
  804890:	89 d8                	mov    %ebx,%eax
  804892:	f7 f5                	div    %ebp
  804894:	89 cf                	mov    %ecx,%edi
  804896:	89 fa                	mov    %edi,%edx
  804898:	83 c4 1c             	add    $0x1c,%esp
  80489b:	5b                   	pop    %ebx
  80489c:	5e                   	pop    %esi
  80489d:	5f                   	pop    %edi
  80489e:	5d                   	pop    %ebp
  80489f:	c3                   	ret    
  8048a0:	39 ce                	cmp    %ecx,%esi
  8048a2:	77 28                	ja     8048cc <__udivdi3+0x7c>
  8048a4:	0f bd fe             	bsr    %esi,%edi
  8048a7:	83 f7 1f             	xor    $0x1f,%edi
  8048aa:	75 40                	jne    8048ec <__udivdi3+0x9c>
  8048ac:	39 ce                	cmp    %ecx,%esi
  8048ae:	72 0a                	jb     8048ba <__udivdi3+0x6a>
  8048b0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8048b4:	0f 87 9e 00 00 00    	ja     804958 <__udivdi3+0x108>
  8048ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8048bf:	89 fa                	mov    %edi,%edx
  8048c1:	83 c4 1c             	add    $0x1c,%esp
  8048c4:	5b                   	pop    %ebx
  8048c5:	5e                   	pop    %esi
  8048c6:	5f                   	pop    %edi
  8048c7:	5d                   	pop    %ebp
  8048c8:	c3                   	ret    
  8048c9:	8d 76 00             	lea    0x0(%esi),%esi
  8048cc:	31 ff                	xor    %edi,%edi
  8048ce:	31 c0                	xor    %eax,%eax
  8048d0:	89 fa                	mov    %edi,%edx
  8048d2:	83 c4 1c             	add    $0x1c,%esp
  8048d5:	5b                   	pop    %ebx
  8048d6:	5e                   	pop    %esi
  8048d7:	5f                   	pop    %edi
  8048d8:	5d                   	pop    %ebp
  8048d9:	c3                   	ret    
  8048da:	66 90                	xchg   %ax,%ax
  8048dc:	89 d8                	mov    %ebx,%eax
  8048de:	f7 f7                	div    %edi
  8048e0:	31 ff                	xor    %edi,%edi
  8048e2:	89 fa                	mov    %edi,%edx
  8048e4:	83 c4 1c             	add    $0x1c,%esp
  8048e7:	5b                   	pop    %ebx
  8048e8:	5e                   	pop    %esi
  8048e9:	5f                   	pop    %edi
  8048ea:	5d                   	pop    %ebp
  8048eb:	c3                   	ret    
  8048ec:	bd 20 00 00 00       	mov    $0x20,%ebp
  8048f1:	89 eb                	mov    %ebp,%ebx
  8048f3:	29 fb                	sub    %edi,%ebx
  8048f5:	89 f9                	mov    %edi,%ecx
  8048f7:	d3 e6                	shl    %cl,%esi
  8048f9:	89 c5                	mov    %eax,%ebp
  8048fb:	88 d9                	mov    %bl,%cl
  8048fd:	d3 ed                	shr    %cl,%ebp
  8048ff:	89 e9                	mov    %ebp,%ecx
  804901:	09 f1                	or     %esi,%ecx
  804903:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804907:	89 f9                	mov    %edi,%ecx
  804909:	d3 e0                	shl    %cl,%eax
  80490b:	89 c5                	mov    %eax,%ebp
  80490d:	89 d6                	mov    %edx,%esi
  80490f:	88 d9                	mov    %bl,%cl
  804911:	d3 ee                	shr    %cl,%esi
  804913:	89 f9                	mov    %edi,%ecx
  804915:	d3 e2                	shl    %cl,%edx
  804917:	8b 44 24 08          	mov    0x8(%esp),%eax
  80491b:	88 d9                	mov    %bl,%cl
  80491d:	d3 e8                	shr    %cl,%eax
  80491f:	09 c2                	or     %eax,%edx
  804921:	89 d0                	mov    %edx,%eax
  804923:	89 f2                	mov    %esi,%edx
  804925:	f7 74 24 0c          	divl   0xc(%esp)
  804929:	89 d6                	mov    %edx,%esi
  80492b:	89 c3                	mov    %eax,%ebx
  80492d:	f7 e5                	mul    %ebp
  80492f:	39 d6                	cmp    %edx,%esi
  804931:	72 19                	jb     80494c <__udivdi3+0xfc>
  804933:	74 0b                	je     804940 <__udivdi3+0xf0>
  804935:	89 d8                	mov    %ebx,%eax
  804937:	31 ff                	xor    %edi,%edi
  804939:	e9 58 ff ff ff       	jmp    804896 <__udivdi3+0x46>
  80493e:	66 90                	xchg   %ax,%ax
  804940:	8b 54 24 08          	mov    0x8(%esp),%edx
  804944:	89 f9                	mov    %edi,%ecx
  804946:	d3 e2                	shl    %cl,%edx
  804948:	39 c2                	cmp    %eax,%edx
  80494a:	73 e9                	jae    804935 <__udivdi3+0xe5>
  80494c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80494f:	31 ff                	xor    %edi,%edi
  804951:	e9 40 ff ff ff       	jmp    804896 <__udivdi3+0x46>
  804956:	66 90                	xchg   %ax,%ax
  804958:	31 c0                	xor    %eax,%eax
  80495a:	e9 37 ff ff ff       	jmp    804896 <__udivdi3+0x46>
  80495f:	90                   	nop

00804960 <__umoddi3>:
  804960:	55                   	push   %ebp
  804961:	57                   	push   %edi
  804962:	56                   	push   %esi
  804963:	53                   	push   %ebx
  804964:	83 ec 1c             	sub    $0x1c,%esp
  804967:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80496b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80496f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804973:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804977:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80497b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80497f:	89 f3                	mov    %esi,%ebx
  804981:	89 fa                	mov    %edi,%edx
  804983:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804987:	89 34 24             	mov    %esi,(%esp)
  80498a:	85 c0                	test   %eax,%eax
  80498c:	75 1a                	jne    8049a8 <__umoddi3+0x48>
  80498e:	39 f7                	cmp    %esi,%edi
  804990:	0f 86 a2 00 00 00    	jbe    804a38 <__umoddi3+0xd8>
  804996:	89 c8                	mov    %ecx,%eax
  804998:	89 f2                	mov    %esi,%edx
  80499a:	f7 f7                	div    %edi
  80499c:	89 d0                	mov    %edx,%eax
  80499e:	31 d2                	xor    %edx,%edx
  8049a0:	83 c4 1c             	add    $0x1c,%esp
  8049a3:	5b                   	pop    %ebx
  8049a4:	5e                   	pop    %esi
  8049a5:	5f                   	pop    %edi
  8049a6:	5d                   	pop    %ebp
  8049a7:	c3                   	ret    
  8049a8:	39 f0                	cmp    %esi,%eax
  8049aa:	0f 87 ac 00 00 00    	ja     804a5c <__umoddi3+0xfc>
  8049b0:	0f bd e8             	bsr    %eax,%ebp
  8049b3:	83 f5 1f             	xor    $0x1f,%ebp
  8049b6:	0f 84 ac 00 00 00    	je     804a68 <__umoddi3+0x108>
  8049bc:	bf 20 00 00 00       	mov    $0x20,%edi
  8049c1:	29 ef                	sub    %ebp,%edi
  8049c3:	89 fe                	mov    %edi,%esi
  8049c5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8049c9:	89 e9                	mov    %ebp,%ecx
  8049cb:	d3 e0                	shl    %cl,%eax
  8049cd:	89 d7                	mov    %edx,%edi
  8049cf:	89 f1                	mov    %esi,%ecx
  8049d1:	d3 ef                	shr    %cl,%edi
  8049d3:	09 c7                	or     %eax,%edi
  8049d5:	89 e9                	mov    %ebp,%ecx
  8049d7:	d3 e2                	shl    %cl,%edx
  8049d9:	89 14 24             	mov    %edx,(%esp)
  8049dc:	89 d8                	mov    %ebx,%eax
  8049de:	d3 e0                	shl    %cl,%eax
  8049e0:	89 c2                	mov    %eax,%edx
  8049e2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8049e6:	d3 e0                	shl    %cl,%eax
  8049e8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8049ec:	8b 44 24 08          	mov    0x8(%esp),%eax
  8049f0:	89 f1                	mov    %esi,%ecx
  8049f2:	d3 e8                	shr    %cl,%eax
  8049f4:	09 d0                	or     %edx,%eax
  8049f6:	d3 eb                	shr    %cl,%ebx
  8049f8:	89 da                	mov    %ebx,%edx
  8049fa:	f7 f7                	div    %edi
  8049fc:	89 d3                	mov    %edx,%ebx
  8049fe:	f7 24 24             	mull   (%esp)
  804a01:	89 c6                	mov    %eax,%esi
  804a03:	89 d1                	mov    %edx,%ecx
  804a05:	39 d3                	cmp    %edx,%ebx
  804a07:	0f 82 87 00 00 00    	jb     804a94 <__umoddi3+0x134>
  804a0d:	0f 84 91 00 00 00    	je     804aa4 <__umoddi3+0x144>
  804a13:	8b 54 24 04          	mov    0x4(%esp),%edx
  804a17:	29 f2                	sub    %esi,%edx
  804a19:	19 cb                	sbb    %ecx,%ebx
  804a1b:	89 d8                	mov    %ebx,%eax
  804a1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804a21:	d3 e0                	shl    %cl,%eax
  804a23:	89 e9                	mov    %ebp,%ecx
  804a25:	d3 ea                	shr    %cl,%edx
  804a27:	09 d0                	or     %edx,%eax
  804a29:	89 e9                	mov    %ebp,%ecx
  804a2b:	d3 eb                	shr    %cl,%ebx
  804a2d:	89 da                	mov    %ebx,%edx
  804a2f:	83 c4 1c             	add    $0x1c,%esp
  804a32:	5b                   	pop    %ebx
  804a33:	5e                   	pop    %esi
  804a34:	5f                   	pop    %edi
  804a35:	5d                   	pop    %ebp
  804a36:	c3                   	ret    
  804a37:	90                   	nop
  804a38:	89 fd                	mov    %edi,%ebp
  804a3a:	85 ff                	test   %edi,%edi
  804a3c:	75 0b                	jne    804a49 <__umoddi3+0xe9>
  804a3e:	b8 01 00 00 00       	mov    $0x1,%eax
  804a43:	31 d2                	xor    %edx,%edx
  804a45:	f7 f7                	div    %edi
  804a47:	89 c5                	mov    %eax,%ebp
  804a49:	89 f0                	mov    %esi,%eax
  804a4b:	31 d2                	xor    %edx,%edx
  804a4d:	f7 f5                	div    %ebp
  804a4f:	89 c8                	mov    %ecx,%eax
  804a51:	f7 f5                	div    %ebp
  804a53:	89 d0                	mov    %edx,%eax
  804a55:	e9 44 ff ff ff       	jmp    80499e <__umoddi3+0x3e>
  804a5a:	66 90                	xchg   %ax,%ax
  804a5c:	89 c8                	mov    %ecx,%eax
  804a5e:	89 f2                	mov    %esi,%edx
  804a60:	83 c4 1c             	add    $0x1c,%esp
  804a63:	5b                   	pop    %ebx
  804a64:	5e                   	pop    %esi
  804a65:	5f                   	pop    %edi
  804a66:	5d                   	pop    %ebp
  804a67:	c3                   	ret    
  804a68:	3b 04 24             	cmp    (%esp),%eax
  804a6b:	72 06                	jb     804a73 <__umoddi3+0x113>
  804a6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804a71:	77 0f                	ja     804a82 <__umoddi3+0x122>
  804a73:	89 f2                	mov    %esi,%edx
  804a75:	29 f9                	sub    %edi,%ecx
  804a77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804a7b:	89 14 24             	mov    %edx,(%esp)
  804a7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804a82:	8b 44 24 04          	mov    0x4(%esp),%eax
  804a86:	8b 14 24             	mov    (%esp),%edx
  804a89:	83 c4 1c             	add    $0x1c,%esp
  804a8c:	5b                   	pop    %ebx
  804a8d:	5e                   	pop    %esi
  804a8e:	5f                   	pop    %edi
  804a8f:	5d                   	pop    %ebp
  804a90:	c3                   	ret    
  804a91:	8d 76 00             	lea    0x0(%esi),%esi
  804a94:	2b 04 24             	sub    (%esp),%eax
  804a97:	19 fa                	sbb    %edi,%edx
  804a99:	89 d1                	mov    %edx,%ecx
  804a9b:	89 c6                	mov    %eax,%esi
  804a9d:	e9 71 ff ff ff       	jmp    804a13 <__umoddi3+0xb3>
  804aa2:	66 90                	xchg   %ax,%ax
  804aa4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804aa8:	72 ea                	jb     804a94 <__umoddi3+0x134>
  804aaa:	89 d9                	mov    %ebx,%ecx
  804aac:	e9 62 ff ff ff       	jmp    804a13 <__umoddi3+0xb3>
