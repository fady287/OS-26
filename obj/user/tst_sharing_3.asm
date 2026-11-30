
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
  800031:	e8 6c 1b 00 00       	call   801ba2 <libmain>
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
  800067:	e8 41 38 00 00       	call   8038ad <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 84 38 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 fb 30 00 00       	call   8031c2 <malloc>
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
  8000df:	e8 c9 37 00 00       	call   8038ad <sys_calculate_free_frames>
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
  80012c:	e8 cc 1f 00 00       	call   8020fd <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 bf 37 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 47 80 00       	push   $0x80479c
  800150:	6a 0c                	push   $0xc
  800152:	e8 a6 1f 00 00       	call   8020fd <cprintf_colored>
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
  800174:	e8 34 37 00 00       	call   8038ad <sys_calculate_free_frames>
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
  8001b9:	e8 ef 36 00 00       	call   8038ad <sys_calculate_free_frames>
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
  8001ff:	e8 f9 1e 00 00       	call   8020fd <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 ec 36 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 48 80 00       	push   $0x8048a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 cc 1e 00 00       	call   8020fd <cprintf_colored>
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
  800270:	e8 c3 39 00 00       	call   803c38 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 49 80 00       	push   $0x804918
  80028f:	6a 0c                	push   $0xc
  800291:	e8 67 1e 00 00       	call   8020fd <cprintf_colored>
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
  8002ae:	e8 fa 35 00 00       	call   8038ad <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 3d 36 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 37 31 00 00       	call   803408 <free>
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
  8002fc:	e8 f7 35 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 49 80 00       	push   $0x804950
  800318:	6a 0c                	push   $0xc
  80031a:	e8 de 1d 00 00       	call   8020fd <cprintf_colored>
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
  8003bb:	e8 3d 1d 00 00       	call   8020fd <cprintf_colored>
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
  8003d8:	e8 5b 38 00 00       	call   803c38 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 49 80 00       	push   $0x8049d8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 ff 1c 00 00       	call   8020fd <cprintf_colored>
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
  80041b:	e8 dd 1c 00 00       	call   8020fd <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 95 2d 00 00       	call   8031c2 <malloc>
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
  800480:	e8 78 1c 00 00       	call   8020fd <cprintf_colored>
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
  800549:	e8 af 1b 00 00       	call   8020fd <cprintf_colored>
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
  800623:	e8 d5 1a 00 00       	call   8020fd <cprintf_colored>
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
  8006fd:	e8 fb 19 00 00       	call   8020fd <cprintf_colored>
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
  8007d7:	e8 21 19 00 00       	call   8020fd <cprintf_colored>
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
  8008b1:	e8 47 18 00 00       	call   8020fd <cprintf_colored>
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
  80098b:	e8 6d 17 00 00       	call   8020fd <cprintf_colored>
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
  800a89:	e8 6f 16 00 00       	call   8020fd <cprintf_colored>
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
  800b87:	e8 71 15 00 00       	call   8020fd <cprintf_colored>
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
  800c85:	e8 73 14 00 00       	call   8020fd <cprintf_colored>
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
  800d83:	e8 75 13 00 00       	call   8020fd <cprintf_colored>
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
  800e70:	e8 88 12 00 00       	call   8020fd <cprintf_colored>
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
  800f5d:	e8 9b 11 00 00       	call   8020fd <cprintf_colored>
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
  80104a:	e8 ae 10 00 00       	call   8020fd <cprintf_colored>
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
  80106d:	e8 8b 10 00 00       	call   8020fd <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 22 28 00 00       	call   8038ad <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 62 28 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 fc 20 00 00       	call   8031c2 <malloc>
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
  8010f7:	e8 01 10 00 00       	call   8020fd <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 f4 27 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 4b 80 00       	push   $0x804b38
  801121:	6a 0c                	push   $0xc
  801123:	e8 d5 0f 00 00       	call   8020fd <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 7d 27 00 00       	call   8038ad <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 4b 80 00       	push   $0x804ba8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 a9 0f 00 00       	call   8020fd <cprintf_colored>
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
  80117e:	e8 3f 20 00 00       	call   8031c2 <malloc>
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
  80122c:	e8 cc 0e 00 00       	call   8020fd <cprintf_colored>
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
  801256:	e8 dd 29 00 00       	call   803c38 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 4c 80 00       	push   $0x804c50
  801275:	6a 0c                	push   $0xc
  801277:	e8 81 0e 00 00       	call   8020fd <cprintf_colored>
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
  801297:	e8 fb 16 00 00       	call   802997 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 f1 25 00 00       	call   8038ad <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 34 26 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 0b 0e 00 00       	call   8020fd <cprintf_colored>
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
  801348:	e8 b5 0a 00 00       	call   801e02 <_panic>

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
  8013a0:	e8 5d 0a 00 00       	call   801e02 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 4d 80 00       	push   $0x804d28
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 49 0d 00 00       	call   8020fd <cprintf_colored>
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
  8013ea:	e8 0e 0d 00 00       	call   8020fd <cprintf_colored>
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
  801427:	e8 d1 0c 00 00       	call   8020fd <cprintf_colored>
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
  8014a6:	e8 52 0c 00 00       	call   8020fd <cprintf_colored>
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
  801561:	e8 97 0b 00 00       	call   8020fd <cprintf_colored>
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
  801605:	e8 f3 0a 00 00       	call   8020fd <cprintf_colored>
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
  801632:	e8 c6 0a 00 00       	call   8020fd <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 ab 22 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 4e 80 00       	push   $0x804ecc
  801667:	6a 0c                	push   $0xc
  801669:	e8 8f 0a 00 00       	call   8020fd <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 34 22 00 00       	call   8038ad <sys_calculate_free_frames>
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
  8016d4:	e8 24 0a 00 00       	call   8020fd <cprintf_colored>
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
  801706:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80170c:	a1 38 62 94 00       	mov    0x946238,%eax
  801711:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801717:	39 c2                	cmp    %eax,%edx
  801719:	72 14                	jb     80172f <_main+0x41>
			panic("InitialWSError1: Please increase the WS size");
  80171b:	83 ec 04             	sub    $0x4,%esp
  80171e:	68 90 4f 80 00       	push   $0x804f90
  801723:	6a 11                	push   $0x11
  801725:	68 bd 4f 80 00       	push   $0x804fbd
  80172a:	e8 d3 06 00 00       	call   801e02 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  80172f:	83 ec 08             	sub    $0x8,%esp
  801732:	68 d4 4f 80 00       	push   $0x804fd4
  801737:	6a 0e                	push   $0xe
  801739:	e8 bf 09 00 00       	call   8020fd <cprintf_colored>
  80173e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801741:	83 ec 08             	sub    $0x8,%esp
  801744:	68 08 50 80 00       	push   $0x805008
  801749:	6a 0e                	push   $0xe
  80174b:	e8 ad 09 00 00       	call   8020fd <cprintf_colored>
  801750:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 64 50 80 00       	push   $0x805064
  80175b:	6a 0e                	push   $0xe
  80175d:	e8 9b 09 00 00       	call   8020fd <cprintf_colored>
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
  80177d:	e8 7b 09 00 00       	call   8020fd <cprintf_colored>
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
  80179b:	e8 82 1e 00 00       	call   803622 <smalloc>
  8017a0:	83 c4 10             	add    $0x10,%esp
  8017a3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8017a6:	e8 02 21 00 00       	call   8038ad <sys_calculate_free_frames>
  8017ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017ae:	e8 45 21 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  8017b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017b6:	83 ec 04             	sub    $0x4,%esp
  8017b9:	6a 01                	push   $0x1
  8017bb:	68 00 10 00 00       	push   $0x1000
  8017c0:	68 ed 50 80 00       	push   $0x8050ed
  8017c5:	e8 58 1e 00 00       	call   803622 <smalloc>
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
  8017e7:	e8 11 09 00 00       	call   8020fd <cprintf_colored>
  8017ec:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8017ef:	e8 b9 20 00 00       	call   8038ad <sys_calculate_free_frames>
  8017f4:	89 c2                	mov    %eax,%edx
  8017f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017f9:	39 c2                	cmp    %eax,%edx
  8017fb:	74 19                	je     801816 <_main+0x128>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exists");}
  8017fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801804:	83 ec 08             	sub    $0x8,%esp
  801807:	68 48 51 80 00       	push   $0x805148
  80180c:	6a 0c                	push   $0xc
  80180e:	e8 ea 08 00 00       	call   8020fd <cprintf_colored>
  801813:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801816:	e8 dd 20 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  80181b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80181e:	74 19                	je     801839 <_main+0x14b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801820:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801827:	83 ec 08             	sub    $0x8,%esp
  80182a:	68 a8 51 80 00       	push   $0x8051a8
  80182f:	6a 0c                	push   $0xc
  801831:	e8 c7 08 00 00       	call   8020fd <cprintf_colored>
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
  80184d:	e8 ab 08 00 00       	call   8020fd <cprintf_colored>
  801852:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801855:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		x = sget(myEnv->env_id, "xx");
  80185c:	a1 38 62 94 00       	mov    0x946238,%eax
  801861:	8b 00                	mov    (%eax),%eax
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	68 10 52 80 00       	push   $0x805210
  80186b:	50                   	push   %eax
  80186c:	e8 5b 1e 00 00       	call   8036cc <sget>
  801871:	83 c4 10             	add    $0x10,%esp
  801874:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801877:	e8 31 20 00 00       	call   8038ad <sys_calculate_free_frames>
  80187c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  80187f:	e8 74 20 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  801884:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != NULL)
  801887:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80188b:	74 19                	je     8018a6 <_main+0x1b8>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  80188d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801894:	83 ec 08             	sub    $0x8,%esp
  801897:	68 14 52 80 00       	push   $0x805214
  80189c:	6a 0c                	push   $0xc
  80189e:	e8 5a 08 00 00       	call   8020fd <cprintf_colored>
  8018a3:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8018a6:	e8 02 20 00 00       	call   8038ad <sys_calculate_free_frames>
  8018ab:	89 c2                	mov    %eax,%edx
  8018ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b0:	39 c2                	cmp    %eax,%edx
  8018b2:	74 19                	je     8018cd <_main+0x1df>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  8018b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bb:	83 ec 08             	sub    $0x8,%esp
  8018be:	68 68 52 80 00       	push   $0x805268
  8018c3:	6a 0c                	push   $0xc
  8018c5:	e8 33 08 00 00       	call   8020fd <cprintf_colored>
  8018ca:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  8018cd:	e8 26 20 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  8018d2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018d5:	74 19                	je     8018f0 <_main+0x202>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8018d7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018de:	83 ec 08             	sub    $0x8,%esp
  8018e1:	68 a8 51 80 00       	push   $0x8051a8
  8018e6:	6a 0c                	push   $0xc
  8018e8:	e8 10 08 00 00       	call   8020fd <cprintf_colored>
  8018ed:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8018f0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018f4:	74 04                	je     8018fa <_main+0x20c>
  8018f6:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		is_correct = 1;
  8018fa:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		int size;
		int xID = sys_get_share_info(myEnv->env_id, "x", &size);
  801901:	a1 38 62 94 00       	mov    0x946238,%eax
  801906:	8b 00                	mov    (%eax),%eax
  801908:	89 c2                	mov    %eax,%edx
  80190a:	83 ec 04             	sub    $0x4,%esp
  80190d:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  801910:	50                   	push   %eax
  801911:	68 ed 50 80 00       	push   $0x8050ed
  801916:	52                   	push   %edx
  801917:	e8 93 20 00 00       	call   8039af <sys_get_share_info>
  80191c:	83 c4 10             	add    $0x10,%esp
  80191f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int wrongID = xID & 0xfffffff1 ;
  801922:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801925:	83 e0 f1             	and    $0xfffffff1,%eax
  801928:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		ret = sys_get_shared_object(wrongID, (void*)x);
  80192b:	83 ec 08             	sub    $0x8,%esp
  80192e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801931:	ff 75 d4             	pushl  -0x2c(%ebp)
  801934:	e8 94 20 00 00       	call   8039cd <sys_get_shared_object>
  801939:	83 c4 10             	add    $0x10,%esp
  80193c:	89 45 d0             	mov    %eax,-0x30(%ebp)

		freeFrames = sys_calculate_free_frames() ;
  80193f:	e8 69 1f 00 00       	call   8038ad <sys_calculate_free_frames>
  801944:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801947:	e8 ac 1f 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  80194c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_SHARED_MEM_NOT_EXISTS)
  80194f:	83 7d d0 ef          	cmpl   $0xffffffef,-0x30(%ebp)
  801953:	74 19                	je     80196e <_main+0x280>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  801955:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80195c:	83 ec 08             	sub    $0x8,%esp
  80195f:	68 14 52 80 00       	push   $0x805214
  801964:	6a 0c                	push   $0xc
  801966:	e8 92 07 00 00       	call   8020fd <cprintf_colored>
  80196b:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  80196e:	e8 3a 1f 00 00       	call   8038ad <sys_calculate_free_frames>
  801973:	89 c2                	mov    %eax,%edx
  801975:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801978:	39 c2                	cmp    %eax,%edx
  80197a:	74 19                	je     801995 <_main+0x2a7>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  80197c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801983:	83 ec 08             	sub    $0x8,%esp
  801986:	68 68 52 80 00       	push   $0x805268
  80198b:	6a 0c                	push   $0xc
  80198d:	e8 6b 07 00 00       	call   8020fd <cprintf_colored>
  801992:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801995:	e8 5e 1f 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  80199a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80199d:	74 19                	je     8019b8 <_main+0x2ca>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  80199f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019a6:	83 ec 08             	sub    $0x8,%esp
  8019a9:	68 a8 51 80 00       	push   $0x8051a8
  8019ae:	6a 0c                	push   $0xc
  8019b0:	e8 48 07 00 00       	call   8020fd <cprintf_colored>
  8019b5:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8019b8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019bc:	74 04                	je     8019c2 <_main+0x2d4>
  8019be:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking the creation of shared object that exceeds the SHARED area limit... [20%]\n\n");
  8019c2:	83 ec 08             	sub    $0x8,%esp
  8019c5:	68 c4 52 80 00       	push   $0x8052c4
  8019ca:	6a 03                	push   $0x3
  8019cc:	e8 2c 07 00 00       	call   8020fd <cprintf_colored>
  8019d1:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  8019d4:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		freeFrames = sys_calculate_free_frames() ;
  8019db:	e8 cd 1e 00 00       	call   8038ad <sys_calculate_free_frames>
  8019e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019e3:	e8 10 1f 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  8019e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 size = USER_HEAP_MAX - pagealloc_start - PAGE_SIZE + 1;
  8019eb:	b8 01 f0 ff 9f       	mov    $0x9ffff001,%eax
  8019f0:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8019f3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		y = smalloc("y", size, 1);
  8019f6:	83 ec 04             	sub    $0x4,%esp
  8019f9:	6a 01                	push   $0x1
  8019fb:	ff 75 cc             	pushl  -0x34(%ebp)
  8019fe:	68 24 53 80 00       	push   $0x805324
  801a03:	e8 1a 1c 00 00       	call   803622 <smalloc>
  801a08:	83 c4 10             	add    $0x10,%esp
  801a0b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801a0e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801a12:	74 19                	je     801a2d <_main+0x33f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the SHARED area limit and the corresponding error is not returned!!");}
  801a14:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1b:	83 ec 08             	sub    $0x8,%esp
  801a1e:	68 28 53 80 00       	push   $0x805328
  801a23:	6a 0c                	push   $0xc
  801a25:	e8 d3 06 00 00       	call   8020fd <cprintf_colored>
  801a2a:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801a2d:	e8 7b 1e 00 00       	call   8038ad <sys_calculate_free_frames>
  801a32:	89 c2                	mov    %eax,%edx
  801a34:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a37:	39 c2                	cmp    %eax,%edx
  801a39:	74 19                	je     801a54 <_main+0x366>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the SHARED area limit");}
  801a3b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a42:	83 ec 08             	sub    $0x8,%esp
  801a45:	68 9c 53 80 00       	push   $0x80539c
  801a4a:	6a 0c                	push   $0xc
  801a4c:	e8 ac 06 00 00       	call   8020fd <cprintf_colored>
  801a51:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a54:	e8 9f 1e 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  801a59:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a5c:	74 19                	je     801a77 <_main+0x389>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801a5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a65:	83 ec 08             	sub    $0x8,%esp
  801a68:	68 a8 51 80 00       	push   $0x8051a8
  801a6d:	6a 0c                	push   $0xc
  801a6f:	e8 89 06 00 00       	call   8020fd <cprintf_colored>
  801a74:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801a77:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a7b:	74 04                	je     801a81 <_main+0x393>
  801a7d:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
  801a81:	83 ec 08             	sub    $0x8,%esp
  801a84:	68 10 54 80 00       	push   $0x805410
  801a89:	6a 03                	push   $0x3
  801a8b:	e8 6d 06 00 00       	call   8020fd <cprintf_colored>
  801a90:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801a93:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801a9a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa1:	eb 2b                	jmp    801ace <_main+0x3e0>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
  801aa3:	83 ec 08             	sub    $0x8,%esp
  801aa6:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801aa9:	50                   	push   %eax
  801aaa:	ff 75 ec             	pushl  -0x14(%ebp)
  801aad:	e8 4c 12 00 00       	call   802cfe <ltostr>
  801ab2:	83 c4 10             	add    $0x10,%esp
			y = smalloc(name, 4, 1);
  801ab5:	83 ec 04             	sub    $0x4,%esp
  801ab8:	6a 01                	push   $0x1
  801aba:	6a 04                	push   $0x4
  801abc:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801abf:	50                   	push   %eax
  801ac0:	e8 5d 1b 00 00       	call   803622 <smalloc>
  801ac5:	83 c4 10             	add    $0x10,%esp
  801ac8:	89 45 c8             	mov    %eax,-0x38(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
	is_correct = 1;
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801acb:	ff 45 ec             	incl   -0x14(%ebp)
  801ace:	83 7d ec 1e          	cmpl   $0x1e,-0x14(%ebp)
  801ad2:	7e cf                	jle    801aa3 <_main+0x3b5>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
			y = smalloc(name, 4, 1);
		}
		cprintf("free share handles = %d\n", LIST_SIZE(&(myEnv->shareHandles.share_handles_list)));
  801ad4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ad9:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801adf:	83 ec 08             	sub    $0x8,%esp
  801ae2:	50                   	push   %eax
  801ae3:	68 5a 54 80 00       	push   $0x80545a
  801ae8:	e8 e3 05 00 00       	call   8020d0 <cprintf>
  801aed:	83 c4 10             	add    $0x10,%esp
		freeFrames = sys_calculate_free_frames() ;
  801af0:	e8 b8 1d 00 00       	call   8038ad <sys_calculate_free_frames>
  801af5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801af8:	e8 fb 1d 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  801afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		y = smalloc("ExtraVar", 5, 1);
  801b00:	83 ec 04             	sub    $0x4,%esp
  801b03:	6a 01                	push   $0x1
  801b05:	6a 05                	push   $0x5
  801b07:	68 73 54 80 00       	push   $0x805473
  801b0c:	e8 11 1b 00 00       	call   803622 <smalloc>
  801b11:	83 c4 10             	add    $0x10,%esp
  801b14:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801b17:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801b1b:	74 19                	je     801b36 <_main+0x448>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the number of allowed share handles!!");}
  801b1d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b24:	83 ec 08             	sub    $0x8,%esp
  801b27:	68 7c 54 80 00       	push   $0x80547c
  801b2c:	6a 0c                	push   $0xc
  801b2e:	e8 ca 05 00 00       	call   8020fd <cprintf_colored>
  801b33:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801b36:	e8 72 1d 00 00       	call   8038ad <sys_calculate_free_frames>
  801b3b:	89 c2                	mov    %eax,%edx
  801b3d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b40:	39 c2                	cmp    %eax,%edx
  801b42:	74 19                	je     801b5d <_main+0x46f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the # share handles");}
  801b44:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b4b:	83 ec 08             	sub    $0x8,%esp
  801b4e:	68 d4 54 80 00       	push   $0x8054d4
  801b53:	6a 0c                	push   $0xc
  801b55:	e8 a3 05 00 00       	call   8020fd <cprintf_colored>
  801b5a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801b5d:	e8 96 1d 00 00       	call   8038f8 <sys_pf_calculate_allocated_pages>
  801b62:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b65:	74 19                	je     801b80 <_main+0x492>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801b67:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b6e:	83 ec 08             	sub    $0x8,%esp
  801b71:	68 a8 51 80 00       	push   $0x8051a8
  801b76:	6a 0c                	push   $0xc
  801b78:	e8 80 05 00 00       	call   8020fd <cprintf_colored>
  801b7d:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801b80:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b84:	74 04                	je     801b8a <_main+0x49c>
  801b86:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest of Shared Variables [Create & Get: Special Cases] completed. Eval = %d%%\n\n", eval);
  801b8a:	83 ec 04             	sub    $0x4,%esp
  801b8d:	ff 75 f4             	pushl  -0xc(%ebp)
  801b90:	68 48 55 80 00       	push   $0x805548
  801b95:	6a 0a                	push   $0xa
  801b97:	e8 61 05 00 00       	call   8020fd <cprintf_colored>
  801b9c:	83 c4 10             	add    $0x10,%esp

}
  801b9f:	90                   	nop
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
  801ba5:	57                   	push   %edi
  801ba6:	56                   	push   %esi
  801ba7:	53                   	push   %ebx
  801ba8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801bae:	e8 c2 1e 00 00       	call   803a75 <sys_getenvindex>
  801bb3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801bb6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bb9:	89 d0                	mov    %edx,%eax
  801bbb:	c1 e0 03             	shl    $0x3,%eax
  801bbe:	01 d0                	add    %edx,%eax
  801bc0:	c1 e0 07             	shl    $0x7,%eax
  801bc3:	29 d0                	sub    %edx,%eax
  801bc5:	c1 e0 02             	shl    $0x2,%eax
  801bc8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801bcd:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801bd2:	a1 38 62 94 00       	mov    0x946238,%eax
  801bd7:	8a 40 10             	mov    0x10(%eax),%al
  801bda:	84 c0                	test   %al,%al
  801bdc:	74 0d                	je     801beb <libmain+0x49>
		binaryname = myEnv->prog_name;
  801bde:	a1 38 62 94 00       	mov    0x946238,%eax
  801be3:	83 c0 10             	add    $0x10,%eax
  801be6:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801beb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bef:	7e 0a                	jle    801bfb <libmain+0x59>
		binaryname = argv[0];
  801bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf4:	8b 00                	mov    (%eax),%eax
  801bf6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801bfb:	83 ec 08             	sub    $0x8,%esp
  801bfe:	ff 75 0c             	pushl  0xc(%ebp)
  801c01:	ff 75 08             	pushl  0x8(%ebp)
  801c04:	e8 e5 fa ff ff       	call   8016ee <_main>
  801c09:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801c0c:	a1 00 60 80 00       	mov    0x806000,%eax
  801c11:	85 c0                	test   %eax,%eax
  801c13:	0f 84 b7 01 00 00    	je     801dd0 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801c19:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c1f:	bb d8 56 80 00       	mov    $0x8056d8,%ebx
  801c24:	ba 0e 00 00 00       	mov    $0xe,%edx
  801c29:	89 c7                	mov    %eax,%edi
  801c2b:	89 de                	mov    %ebx,%esi
  801c2d:	89 d1                	mov    %edx,%ecx
  801c2f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c31:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801c37:	b9 56 00 00 00       	mov    $0x56,%ecx
  801c3c:	b0 00                	mov    $0x0,%al
  801c3e:	89 d7                	mov    %edx,%edi
  801c40:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801c42:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801c49:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801c4c:	83 ec 08             	sub    $0x8,%esp
  801c4f:	50                   	push   %eax
  801c50:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c56:	50                   	push   %eax
  801c57:	e8 19 20 00 00       	call   803c75 <sys_utilities>
  801c5c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801c5f:	e8 99 1b 00 00       	call   8037fd <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801c64:	83 ec 0c             	sub    $0xc,%esp
  801c67:	68 b4 55 80 00       	push   $0x8055b4
  801c6c:	e8 5f 04 00 00       	call   8020d0 <cprintf>
  801c71:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801c74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c77:	85 c0                	test   %eax,%eax
  801c79:	74 58                	je     801cd3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801c7b:	e8 13 20 00 00       	call   803c93 <sys_get_optimal_num_faults>
  801c80:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801c83:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801c89:	bb 3c 57 80 00       	mov    $0x80573c,%ebx
  801c8e:	ba 11 00 00 00       	mov    $0x11,%edx
  801c93:	89 c7                	mov    %eax,%edi
  801c95:	89 de                	mov    %ebx,%esi
  801c97:	89 d1                	mov    %edx,%ecx
  801c99:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c9b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801c9e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801ca3:	b0 00                	mov    $0x0,%al
  801ca5:	89 d7                	mov    %edx,%edi
  801ca7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	ff 75 dc             	pushl  -0x24(%ebp)
  801caf:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801cb5:	50                   	push   %eax
  801cb6:	e8 ba 1f 00 00       	call   803c75 <sys_utilities>
  801cbb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801cbe:	83 ec 08             	sub    $0x8,%esp
  801cc1:	ff 75 dc             	pushl  -0x24(%ebp)
  801cc4:	68 dc 55 80 00       	push   $0x8055dc
  801cc9:	e8 02 04 00 00       	call   8020d0 <cprintf>
  801cce:	83 c4 10             	add    $0x10,%esp
  801cd1:	eb 59                	jmp    801d2c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801cd3:	a1 38 62 94 00       	mov    0x946238,%eax
  801cd8:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801cde:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce3:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801ce9:	83 ec 04             	sub    $0x4,%esp
  801cec:	52                   	push   %edx
  801ced:	50                   	push   %eax
  801cee:	68 00 56 80 00       	push   $0x805600
  801cf3:	e8 d8 03 00 00       	call   8020d0 <cprintf>
  801cf8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801cfb:	a1 38 62 94 00       	mov    0x946238,%eax
  801d00:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801d06:	a1 38 62 94 00       	mov    0x946238,%eax
  801d0b:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801d11:	a1 38 62 94 00       	mov    0x946238,%eax
  801d16:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801d1c:	51                   	push   %ecx
  801d1d:	52                   	push   %edx
  801d1e:	50                   	push   %eax
  801d1f:	68 28 56 80 00       	push   $0x805628
  801d24:	e8 a7 03 00 00       	call   8020d0 <cprintf>
  801d29:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801d2c:	a1 38 62 94 00       	mov    0x946238,%eax
  801d31:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801d37:	83 ec 08             	sub    $0x8,%esp
  801d3a:	50                   	push   %eax
  801d3b:	68 80 56 80 00       	push   $0x805680
  801d40:	e8 8b 03 00 00       	call   8020d0 <cprintf>
  801d45:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801d48:	83 ec 0c             	sub    $0xc,%esp
  801d4b:	68 94 56 80 00       	push   $0x805694
  801d50:	e8 7b 03 00 00       	call   8020d0 <cprintf>
  801d55:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d58:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801d5f:	eb 28                	jmp    801d89 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801d61:	a1 38 62 94 00       	mov    0x946238,%eax
  801d66:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d69:	81 c2 74 04 00 00    	add    $0x474,%edx
  801d6f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801d72:	83 ec 04             	sub    $0x4,%esp
  801d75:	50                   	push   %eax
  801d76:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d79:	68 ab 56 80 00       	push   $0x8056ab
  801d7e:	e8 4d 03 00 00       	call   8020d0 <cprintf>
  801d83:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d86:	ff 45 e4             	incl   -0x1c(%ebp)
  801d89:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d8d:	7e d2                	jle    801d61 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801d8f:	83 ec 0c             	sub    $0xc,%esp
  801d92:	68 ba 56 80 00       	push   $0x8056ba
  801d97:	e8 34 03 00 00       	call   8020d0 <cprintf>
  801d9c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801d9f:	a1 38 62 94 00       	mov    0x946238,%eax
  801da4:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801daa:	83 ec 08             	sub    $0x8,%esp
  801dad:	50                   	push   %eax
  801dae:	68 be 56 80 00       	push   $0x8056be
  801db3:	e8 18 03 00 00       	call   8020d0 <cprintf>
  801db8:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801dbb:	83 ec 0c             	sub    $0xc,%esp
  801dbe:	68 b4 55 80 00       	push   $0x8055b4
  801dc3:	e8 08 03 00 00       	call   8020d0 <cprintf>
  801dc8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801dcb:	e8 47 1a 00 00       	call   803817 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801dd0:	e8 1f 00 00 00       	call   801df4 <exit>
}
  801dd5:	90                   	nop
  801dd6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801dd9:	5b                   	pop    %ebx
  801dda:	5e                   	pop    %esi
  801ddb:	5f                   	pop    %edi
  801ddc:	5d                   	pop    %ebp
  801ddd:	c3                   	ret    

00801dde <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801dde:	55                   	push   %ebp
  801ddf:	89 e5                	mov    %esp,%ebp
  801de1:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801de4:	83 ec 0c             	sub    $0xc,%esp
  801de7:	6a 00                	push   $0x0
  801de9:	e8 53 1c 00 00       	call   803a41 <sys_destroy_env>
  801dee:	83 c4 10             	add    $0x10,%esp
}
  801df1:	90                   	nop
  801df2:	c9                   	leave  
  801df3:	c3                   	ret    

00801df4 <exit>:

void
exit(void)
{
  801df4:	55                   	push   %ebp
  801df5:	89 e5                	mov    %esp,%ebp
  801df7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801dfa:	e8 a8 1c 00 00       	call   803aa7 <sys_exit_env>
}
  801dff:	90                   	nop
  801e00:	c9                   	leave  
  801e01:	c3                   	ret    

00801e02 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801e02:	55                   	push   %ebp
  801e03:	89 e5                	mov    %esp,%ebp
  801e05:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801e08:	8d 45 10             	lea    0x10(%ebp),%eax
  801e0b:	83 c0 04             	add    $0x4,%eax
  801e0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801e11:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801e16:	85 c0                	test   %eax,%eax
  801e18:	74 16                	je     801e30 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801e1a:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801e1f:	83 ec 08             	sub    $0x8,%esp
  801e22:	50                   	push   %eax
  801e23:	68 a0 57 80 00       	push   $0x8057a0
  801e28:	e8 a3 02 00 00       	call   8020d0 <cprintf>
  801e2d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801e30:	a1 04 60 80 00       	mov    0x806004,%eax
  801e35:	83 ec 0c             	sub    $0xc,%esp
  801e38:	ff 75 0c             	pushl  0xc(%ebp)
  801e3b:	ff 75 08             	pushl  0x8(%ebp)
  801e3e:	50                   	push   %eax
  801e3f:	68 a8 57 80 00       	push   $0x8057a8
  801e44:	6a 74                	push   $0x74
  801e46:	e8 b2 02 00 00       	call   8020fd <cprintf_colored>
  801e4b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801e4e:	8b 45 10             	mov    0x10(%ebp),%eax
  801e51:	83 ec 08             	sub    $0x8,%esp
  801e54:	ff 75 f4             	pushl  -0xc(%ebp)
  801e57:	50                   	push   %eax
  801e58:	e8 04 02 00 00       	call   802061 <vcprintf>
  801e5d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801e60:	83 ec 08             	sub    $0x8,%esp
  801e63:	6a 00                	push   $0x0
  801e65:	68 d0 57 80 00       	push   $0x8057d0
  801e6a:	e8 f2 01 00 00       	call   802061 <vcprintf>
  801e6f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801e72:	e8 7d ff ff ff       	call   801df4 <exit>

	// should not return here
	while (1) ;
  801e77:	eb fe                	jmp    801e77 <_panic+0x75>

00801e79 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801e79:	55                   	push   %ebp
  801e7a:	89 e5                	mov    %esp,%ebp
  801e7c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801e7f:	a1 38 62 94 00       	mov    0x946238,%eax
  801e84:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e8d:	39 c2                	cmp    %eax,%edx
  801e8f:	74 14                	je     801ea5 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801e91:	83 ec 04             	sub    $0x4,%esp
  801e94:	68 d4 57 80 00       	push   $0x8057d4
  801e99:	6a 26                	push   $0x26
  801e9b:	68 20 58 80 00       	push   $0x805820
  801ea0:	e8 5d ff ff ff       	call   801e02 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ea5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801eac:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801eb3:	e9 c5 00 00 00       	jmp    801f7d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801eb8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ebb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec5:	01 d0                	add    %edx,%eax
  801ec7:	8b 00                	mov    (%eax),%eax
  801ec9:	85 c0                	test   %eax,%eax
  801ecb:	75 08                	jne    801ed5 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801ecd:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801ed0:	e9 a5 00 00 00       	jmp    801f7a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ed5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801edc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801ee3:	eb 69                	jmp    801f4e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801ee5:	a1 38 62 94 00       	mov    0x946238,%eax
  801eea:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ef0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ef3:	89 d0                	mov    %edx,%eax
  801ef5:	01 c0                	add    %eax,%eax
  801ef7:	01 d0                	add    %edx,%eax
  801ef9:	c1 e0 03             	shl    $0x3,%eax
  801efc:	01 c8                	add    %ecx,%eax
  801efe:	8a 40 04             	mov    0x4(%eax),%al
  801f01:	84 c0                	test   %al,%al
  801f03:	75 46                	jne    801f4b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f05:	a1 38 62 94 00       	mov    0x946238,%eax
  801f0a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801f10:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f13:	89 d0                	mov    %edx,%eax
  801f15:	01 c0                	add    %eax,%eax
  801f17:	01 d0                	add    %edx,%eax
  801f19:	c1 e0 03             	shl    $0x3,%eax
  801f1c:	01 c8                	add    %ecx,%eax
  801f1e:	8b 00                	mov    (%eax),%eax
  801f20:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801f23:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f26:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f2b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801f2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f30:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801f37:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3a:	01 c8                	add    %ecx,%eax
  801f3c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f3e:	39 c2                	cmp    %eax,%edx
  801f40:	75 09                	jne    801f4b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801f42:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801f49:	eb 15                	jmp    801f60 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f4b:	ff 45 e8             	incl   -0x18(%ebp)
  801f4e:	a1 38 62 94 00       	mov    0x946238,%eax
  801f53:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801f59:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5c:	39 c2                	cmp    %eax,%edx
  801f5e:	77 85                	ja     801ee5 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801f60:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f64:	75 14                	jne    801f7a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801f66:	83 ec 04             	sub    $0x4,%esp
  801f69:	68 2c 58 80 00       	push   $0x80582c
  801f6e:	6a 3a                	push   $0x3a
  801f70:	68 20 58 80 00       	push   $0x805820
  801f75:	e8 88 fe ff ff       	call   801e02 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801f7a:	ff 45 f0             	incl   -0x10(%ebp)
  801f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f80:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801f83:	0f 8c 2f ff ff ff    	jl     801eb8 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801f89:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f90:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801f97:	eb 26                	jmp    801fbf <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801f99:	a1 38 62 94 00       	mov    0x946238,%eax
  801f9e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801fa4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fa7:	89 d0                	mov    %edx,%eax
  801fa9:	01 c0                	add    %eax,%eax
  801fab:	01 d0                	add    %edx,%eax
  801fad:	c1 e0 03             	shl    $0x3,%eax
  801fb0:	01 c8                	add    %ecx,%eax
  801fb2:	8a 40 04             	mov    0x4(%eax),%al
  801fb5:	3c 01                	cmp    $0x1,%al
  801fb7:	75 03                	jne    801fbc <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801fb9:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fbc:	ff 45 e0             	incl   -0x20(%ebp)
  801fbf:	a1 38 62 94 00       	mov    0x946238,%eax
  801fc4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801fca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fcd:	39 c2                	cmp    %eax,%edx
  801fcf:	77 c8                	ja     801f99 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801fd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd4:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801fd7:	74 14                	je     801fed <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801fd9:	83 ec 04             	sub    $0x4,%esp
  801fdc:	68 80 58 80 00       	push   $0x805880
  801fe1:	6a 44                	push   $0x44
  801fe3:	68 20 58 80 00       	push   $0x805820
  801fe8:	e8 15 fe ff ff       	call   801e02 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801fed:	90                   	nop
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
  801ff3:	53                   	push   %ebx
  801ff4:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801ff7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ffa:	8b 00                	mov    (%eax),%eax
  801ffc:	8d 48 01             	lea    0x1(%eax),%ecx
  801fff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802002:	89 0a                	mov    %ecx,(%edx)
  802004:	8b 55 08             	mov    0x8(%ebp),%edx
  802007:	88 d1                	mov    %dl,%cl
  802009:	8b 55 0c             	mov    0xc(%ebp),%edx
  80200c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  802010:	8b 45 0c             	mov    0xc(%ebp),%eax
  802013:	8b 00                	mov    (%eax),%eax
  802015:	3d ff 00 00 00       	cmp    $0xff,%eax
  80201a:	75 30                	jne    80204c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80201c:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  802022:	a0 40 62 94 00       	mov    0x946240,%al
  802027:	0f b6 c0             	movzbl %al,%eax
  80202a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80202d:	8b 09                	mov    (%ecx),%ecx
  80202f:	89 cb                	mov    %ecx,%ebx
  802031:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802034:	83 c1 08             	add    $0x8,%ecx
  802037:	52                   	push   %edx
  802038:	50                   	push   %eax
  802039:	53                   	push   %ebx
  80203a:	51                   	push   %ecx
  80203b:	e8 79 17 00 00       	call   8037b9 <sys_cputs>
  802040:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802043:	8b 45 0c             	mov    0xc(%ebp),%eax
  802046:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80204c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80204f:	8b 40 04             	mov    0x4(%eax),%eax
  802052:	8d 50 01             	lea    0x1(%eax),%edx
  802055:	8b 45 0c             	mov    0xc(%ebp),%eax
  802058:	89 50 04             	mov    %edx,0x4(%eax)
}
  80205b:	90                   	nop
  80205c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80205f:	c9                   	leave  
  802060:	c3                   	ret    

00802061 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802061:	55                   	push   %ebp
  802062:	89 e5                	mov    %esp,%ebp
  802064:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80206a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802071:	00 00 00 
	b.cnt = 0;
  802074:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80207b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80207e:	ff 75 0c             	pushl  0xc(%ebp)
  802081:	ff 75 08             	pushl  0x8(%ebp)
  802084:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80208a:	50                   	push   %eax
  80208b:	68 f0 1f 80 00       	push   $0x801ff0
  802090:	e8 5a 02 00 00       	call   8022ef <vprintfmt>
  802095:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802098:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  80209e:	a0 40 62 94 00       	mov    0x946240,%al
  8020a3:	0f b6 c0             	movzbl %al,%eax
  8020a6:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8020ac:	52                   	push   %edx
  8020ad:	50                   	push   %eax
  8020ae:	51                   	push   %ecx
  8020af:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020b5:	83 c0 08             	add    $0x8,%eax
  8020b8:	50                   	push   %eax
  8020b9:	e8 fb 16 00 00       	call   8037b9 <sys_cputs>
  8020be:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8020c1:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  8020c8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8020ce:	c9                   	leave  
  8020cf:	c3                   	ret    

008020d0 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8020d0:	55                   	push   %ebp
  8020d1:	89 e5                	mov    %esp,%ebp
  8020d3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8020d6:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8020dd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8020e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8020e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e6:	83 ec 08             	sub    $0x8,%esp
  8020e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8020ec:	50                   	push   %eax
  8020ed:	e8 6f ff ff ff       	call   802061 <vcprintf>
  8020f2:	83 c4 10             	add    $0x10,%esp
  8020f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8020f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8020fb:	c9                   	leave  
  8020fc:	c3                   	ret    

008020fd <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8020fd:	55                   	push   %ebp
  8020fe:	89 e5                	mov    %esp,%ebp
  802100:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802103:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  80210a:	8b 45 08             	mov    0x8(%ebp),%eax
  80210d:	c1 e0 08             	shl    $0x8,%eax
  802110:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  802115:	8d 45 0c             	lea    0xc(%ebp),%eax
  802118:	83 c0 04             	add    $0x4,%eax
  80211b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80211e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802121:	83 ec 08             	sub    $0x8,%esp
  802124:	ff 75 f4             	pushl  -0xc(%ebp)
  802127:	50                   	push   %eax
  802128:	e8 34 ff ff ff       	call   802061 <vcprintf>
  80212d:	83 c4 10             	add    $0x10,%esp
  802130:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802133:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  80213a:	07 00 00 

	return cnt;
  80213d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802140:	c9                   	leave  
  802141:	c3                   	ret    

00802142 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802142:	55                   	push   %ebp
  802143:	89 e5                	mov    %esp,%ebp
  802145:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802148:	e8 b0 16 00 00       	call   8037fd <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80214d:	8d 45 0c             	lea    0xc(%ebp),%eax
  802150:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802153:	8b 45 08             	mov    0x8(%ebp),%eax
  802156:	83 ec 08             	sub    $0x8,%esp
  802159:	ff 75 f4             	pushl  -0xc(%ebp)
  80215c:	50                   	push   %eax
  80215d:	e8 ff fe ff ff       	call   802061 <vcprintf>
  802162:	83 c4 10             	add    $0x10,%esp
  802165:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802168:	e8 aa 16 00 00       	call   803817 <sys_unlock_cons>
	return cnt;
  80216d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802170:	c9                   	leave  
  802171:	c3                   	ret    

00802172 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802172:	55                   	push   %ebp
  802173:	89 e5                	mov    %esp,%ebp
  802175:	53                   	push   %ebx
  802176:	83 ec 14             	sub    $0x14,%esp
  802179:	8b 45 10             	mov    0x10(%ebp),%eax
  80217c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80217f:	8b 45 14             	mov    0x14(%ebp),%eax
  802182:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802185:	8b 45 18             	mov    0x18(%ebp),%eax
  802188:	ba 00 00 00 00       	mov    $0x0,%edx
  80218d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802190:	77 55                	ja     8021e7 <printnum+0x75>
  802192:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802195:	72 05                	jb     80219c <printnum+0x2a>
  802197:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80219a:	77 4b                	ja     8021e7 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80219c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80219f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8021a2:	8b 45 18             	mov    0x18(%ebp),%eax
  8021a5:	ba 00 00 00 00       	mov    $0x0,%edx
  8021aa:	52                   	push   %edx
  8021ab:	50                   	push   %eax
  8021ac:	ff 75 f4             	pushl  -0xc(%ebp)
  8021af:	ff 75 f0             	pushl  -0x10(%ebp)
  8021b2:	e8 f9 22 00 00       	call   8044b0 <__udivdi3>
  8021b7:	83 c4 10             	add    $0x10,%esp
  8021ba:	83 ec 04             	sub    $0x4,%esp
  8021bd:	ff 75 20             	pushl  0x20(%ebp)
  8021c0:	53                   	push   %ebx
  8021c1:	ff 75 18             	pushl  0x18(%ebp)
  8021c4:	52                   	push   %edx
  8021c5:	50                   	push   %eax
  8021c6:	ff 75 0c             	pushl  0xc(%ebp)
  8021c9:	ff 75 08             	pushl  0x8(%ebp)
  8021cc:	e8 a1 ff ff ff       	call   802172 <printnum>
  8021d1:	83 c4 20             	add    $0x20,%esp
  8021d4:	eb 1a                	jmp    8021f0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8021d6:	83 ec 08             	sub    $0x8,%esp
  8021d9:	ff 75 0c             	pushl  0xc(%ebp)
  8021dc:	ff 75 20             	pushl  0x20(%ebp)
  8021df:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e2:	ff d0                	call   *%eax
  8021e4:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8021e7:	ff 4d 1c             	decl   0x1c(%ebp)
  8021ea:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8021ee:	7f e6                	jg     8021d6 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8021f0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8021f3:	bb 00 00 00 00       	mov    $0x0,%ebx
  8021f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021fe:	53                   	push   %ebx
  8021ff:	51                   	push   %ecx
  802200:	52                   	push   %edx
  802201:	50                   	push   %eax
  802202:	e8 b9 23 00 00       	call   8045c0 <__umoddi3>
  802207:	83 c4 10             	add    $0x10,%esp
  80220a:	05 f4 5a 80 00       	add    $0x805af4,%eax
  80220f:	8a 00                	mov    (%eax),%al
  802211:	0f be c0             	movsbl %al,%eax
  802214:	83 ec 08             	sub    $0x8,%esp
  802217:	ff 75 0c             	pushl  0xc(%ebp)
  80221a:	50                   	push   %eax
  80221b:	8b 45 08             	mov    0x8(%ebp),%eax
  80221e:	ff d0                	call   *%eax
  802220:	83 c4 10             	add    $0x10,%esp
}
  802223:	90                   	nop
  802224:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802227:	c9                   	leave  
  802228:	c3                   	ret    

00802229 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802229:	55                   	push   %ebp
  80222a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80222c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802230:	7e 1c                	jle    80224e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802232:	8b 45 08             	mov    0x8(%ebp),%eax
  802235:	8b 00                	mov    (%eax),%eax
  802237:	8d 50 08             	lea    0x8(%eax),%edx
  80223a:	8b 45 08             	mov    0x8(%ebp),%eax
  80223d:	89 10                	mov    %edx,(%eax)
  80223f:	8b 45 08             	mov    0x8(%ebp),%eax
  802242:	8b 00                	mov    (%eax),%eax
  802244:	83 e8 08             	sub    $0x8,%eax
  802247:	8b 50 04             	mov    0x4(%eax),%edx
  80224a:	8b 00                	mov    (%eax),%eax
  80224c:	eb 40                	jmp    80228e <getuint+0x65>
	else if (lflag)
  80224e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802252:	74 1e                	je     802272 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802254:	8b 45 08             	mov    0x8(%ebp),%eax
  802257:	8b 00                	mov    (%eax),%eax
  802259:	8d 50 04             	lea    0x4(%eax),%edx
  80225c:	8b 45 08             	mov    0x8(%ebp),%eax
  80225f:	89 10                	mov    %edx,(%eax)
  802261:	8b 45 08             	mov    0x8(%ebp),%eax
  802264:	8b 00                	mov    (%eax),%eax
  802266:	83 e8 04             	sub    $0x4,%eax
  802269:	8b 00                	mov    (%eax),%eax
  80226b:	ba 00 00 00 00       	mov    $0x0,%edx
  802270:	eb 1c                	jmp    80228e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802272:	8b 45 08             	mov    0x8(%ebp),%eax
  802275:	8b 00                	mov    (%eax),%eax
  802277:	8d 50 04             	lea    0x4(%eax),%edx
  80227a:	8b 45 08             	mov    0x8(%ebp),%eax
  80227d:	89 10                	mov    %edx,(%eax)
  80227f:	8b 45 08             	mov    0x8(%ebp),%eax
  802282:	8b 00                	mov    (%eax),%eax
  802284:	83 e8 04             	sub    $0x4,%eax
  802287:	8b 00                	mov    (%eax),%eax
  802289:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80228e:	5d                   	pop    %ebp
  80228f:	c3                   	ret    

00802290 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802290:	55                   	push   %ebp
  802291:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802293:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802297:	7e 1c                	jle    8022b5 <getint+0x25>
		return va_arg(*ap, long long);
  802299:	8b 45 08             	mov    0x8(%ebp),%eax
  80229c:	8b 00                	mov    (%eax),%eax
  80229e:	8d 50 08             	lea    0x8(%eax),%edx
  8022a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a4:	89 10                	mov    %edx,(%eax)
  8022a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a9:	8b 00                	mov    (%eax),%eax
  8022ab:	83 e8 08             	sub    $0x8,%eax
  8022ae:	8b 50 04             	mov    0x4(%eax),%edx
  8022b1:	8b 00                	mov    (%eax),%eax
  8022b3:	eb 38                	jmp    8022ed <getint+0x5d>
	else if (lflag)
  8022b5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022b9:	74 1a                	je     8022d5 <getint+0x45>
		return va_arg(*ap, long);
  8022bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022be:	8b 00                	mov    (%eax),%eax
  8022c0:	8d 50 04             	lea    0x4(%eax),%edx
  8022c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c6:	89 10                	mov    %edx,(%eax)
  8022c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cb:	8b 00                	mov    (%eax),%eax
  8022cd:	83 e8 04             	sub    $0x4,%eax
  8022d0:	8b 00                	mov    (%eax),%eax
  8022d2:	99                   	cltd   
  8022d3:	eb 18                	jmp    8022ed <getint+0x5d>
	else
		return va_arg(*ap, int);
  8022d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d8:	8b 00                	mov    (%eax),%eax
  8022da:	8d 50 04             	lea    0x4(%eax),%edx
  8022dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e0:	89 10                	mov    %edx,(%eax)
  8022e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e5:	8b 00                	mov    (%eax),%eax
  8022e7:	83 e8 04             	sub    $0x4,%eax
  8022ea:	8b 00                	mov    (%eax),%eax
  8022ec:	99                   	cltd   
}
  8022ed:	5d                   	pop    %ebp
  8022ee:	c3                   	ret    

008022ef <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8022ef:	55                   	push   %ebp
  8022f0:	89 e5                	mov    %esp,%ebp
  8022f2:	56                   	push   %esi
  8022f3:	53                   	push   %ebx
  8022f4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8022f7:	eb 17                	jmp    802310 <vprintfmt+0x21>
			if (ch == '\0')
  8022f9:	85 db                	test   %ebx,%ebx
  8022fb:	0f 84 c1 03 00 00    	je     8026c2 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802301:	83 ec 08             	sub    $0x8,%esp
  802304:	ff 75 0c             	pushl  0xc(%ebp)
  802307:	53                   	push   %ebx
  802308:	8b 45 08             	mov    0x8(%ebp),%eax
  80230b:	ff d0                	call   *%eax
  80230d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802310:	8b 45 10             	mov    0x10(%ebp),%eax
  802313:	8d 50 01             	lea    0x1(%eax),%edx
  802316:	89 55 10             	mov    %edx,0x10(%ebp)
  802319:	8a 00                	mov    (%eax),%al
  80231b:	0f b6 d8             	movzbl %al,%ebx
  80231e:	83 fb 25             	cmp    $0x25,%ebx
  802321:	75 d6                	jne    8022f9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802323:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802327:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80232e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802335:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80233c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802343:	8b 45 10             	mov    0x10(%ebp),%eax
  802346:	8d 50 01             	lea    0x1(%eax),%edx
  802349:	89 55 10             	mov    %edx,0x10(%ebp)
  80234c:	8a 00                	mov    (%eax),%al
  80234e:	0f b6 d8             	movzbl %al,%ebx
  802351:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802354:	83 f8 5b             	cmp    $0x5b,%eax
  802357:	0f 87 3d 03 00 00    	ja     80269a <vprintfmt+0x3ab>
  80235d:	8b 04 85 18 5b 80 00 	mov    0x805b18(,%eax,4),%eax
  802364:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802366:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80236a:	eb d7                	jmp    802343 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80236c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802370:	eb d1                	jmp    802343 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802372:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802379:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80237c:	89 d0                	mov    %edx,%eax
  80237e:	c1 e0 02             	shl    $0x2,%eax
  802381:	01 d0                	add    %edx,%eax
  802383:	01 c0                	add    %eax,%eax
  802385:	01 d8                	add    %ebx,%eax
  802387:	83 e8 30             	sub    $0x30,%eax
  80238a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80238d:	8b 45 10             	mov    0x10(%ebp),%eax
  802390:	8a 00                	mov    (%eax),%al
  802392:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802395:	83 fb 2f             	cmp    $0x2f,%ebx
  802398:	7e 3e                	jle    8023d8 <vprintfmt+0xe9>
  80239a:	83 fb 39             	cmp    $0x39,%ebx
  80239d:	7f 39                	jg     8023d8 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80239f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8023a2:	eb d5                	jmp    802379 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8023a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8023a7:	83 c0 04             	add    $0x4,%eax
  8023aa:	89 45 14             	mov    %eax,0x14(%ebp)
  8023ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8023b0:	83 e8 04             	sub    $0x4,%eax
  8023b3:	8b 00                	mov    (%eax),%eax
  8023b5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8023b8:	eb 1f                	jmp    8023d9 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8023ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023be:	79 83                	jns    802343 <vprintfmt+0x54>
				width = 0;
  8023c0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8023c7:	e9 77 ff ff ff       	jmp    802343 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8023cc:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8023d3:	e9 6b ff ff ff       	jmp    802343 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8023d8:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8023d9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023dd:	0f 89 60 ff ff ff    	jns    802343 <vprintfmt+0x54>
				width = precision, precision = -1;
  8023e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023e9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8023f0:	e9 4e ff ff ff       	jmp    802343 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8023f5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8023f8:	e9 46 ff ff ff       	jmp    802343 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8023fd:	8b 45 14             	mov    0x14(%ebp),%eax
  802400:	83 c0 04             	add    $0x4,%eax
  802403:	89 45 14             	mov    %eax,0x14(%ebp)
  802406:	8b 45 14             	mov    0x14(%ebp),%eax
  802409:	83 e8 04             	sub    $0x4,%eax
  80240c:	8b 00                	mov    (%eax),%eax
  80240e:	83 ec 08             	sub    $0x8,%esp
  802411:	ff 75 0c             	pushl  0xc(%ebp)
  802414:	50                   	push   %eax
  802415:	8b 45 08             	mov    0x8(%ebp),%eax
  802418:	ff d0                	call   *%eax
  80241a:	83 c4 10             	add    $0x10,%esp
			break;
  80241d:	e9 9b 02 00 00       	jmp    8026bd <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802422:	8b 45 14             	mov    0x14(%ebp),%eax
  802425:	83 c0 04             	add    $0x4,%eax
  802428:	89 45 14             	mov    %eax,0x14(%ebp)
  80242b:	8b 45 14             	mov    0x14(%ebp),%eax
  80242e:	83 e8 04             	sub    $0x4,%eax
  802431:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802433:	85 db                	test   %ebx,%ebx
  802435:	79 02                	jns    802439 <vprintfmt+0x14a>
				err = -err;
  802437:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802439:	83 fb 64             	cmp    $0x64,%ebx
  80243c:	7f 0b                	jg     802449 <vprintfmt+0x15a>
  80243e:	8b 34 9d 60 59 80 00 	mov    0x805960(,%ebx,4),%esi
  802445:	85 f6                	test   %esi,%esi
  802447:	75 19                	jne    802462 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802449:	53                   	push   %ebx
  80244a:	68 05 5b 80 00       	push   $0x805b05
  80244f:	ff 75 0c             	pushl  0xc(%ebp)
  802452:	ff 75 08             	pushl  0x8(%ebp)
  802455:	e8 70 02 00 00       	call   8026ca <printfmt>
  80245a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80245d:	e9 5b 02 00 00       	jmp    8026bd <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802462:	56                   	push   %esi
  802463:	68 0e 5b 80 00       	push   $0x805b0e
  802468:	ff 75 0c             	pushl  0xc(%ebp)
  80246b:	ff 75 08             	pushl  0x8(%ebp)
  80246e:	e8 57 02 00 00       	call   8026ca <printfmt>
  802473:	83 c4 10             	add    $0x10,%esp
			break;
  802476:	e9 42 02 00 00       	jmp    8026bd <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80247b:	8b 45 14             	mov    0x14(%ebp),%eax
  80247e:	83 c0 04             	add    $0x4,%eax
  802481:	89 45 14             	mov    %eax,0x14(%ebp)
  802484:	8b 45 14             	mov    0x14(%ebp),%eax
  802487:	83 e8 04             	sub    $0x4,%eax
  80248a:	8b 30                	mov    (%eax),%esi
  80248c:	85 f6                	test   %esi,%esi
  80248e:	75 05                	jne    802495 <vprintfmt+0x1a6>
				p = "(null)";
  802490:	be 11 5b 80 00       	mov    $0x805b11,%esi
			if (width > 0 && padc != '-')
  802495:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802499:	7e 6d                	jle    802508 <vprintfmt+0x219>
  80249b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80249f:	74 67                	je     802508 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8024a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024a4:	83 ec 08             	sub    $0x8,%esp
  8024a7:	50                   	push   %eax
  8024a8:	56                   	push   %esi
  8024a9:	e8 1e 03 00 00       	call   8027cc <strnlen>
  8024ae:	83 c4 10             	add    $0x10,%esp
  8024b1:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8024b4:	eb 16                	jmp    8024cc <vprintfmt+0x1dd>
					putch(padc, putdat);
  8024b6:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8024ba:	83 ec 08             	sub    $0x8,%esp
  8024bd:	ff 75 0c             	pushl  0xc(%ebp)
  8024c0:	50                   	push   %eax
  8024c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c4:	ff d0                	call   *%eax
  8024c6:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8024c9:	ff 4d e4             	decl   -0x1c(%ebp)
  8024cc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024d0:	7f e4                	jg     8024b6 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8024d2:	eb 34                	jmp    802508 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8024d4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024d8:	74 1c                	je     8024f6 <vprintfmt+0x207>
  8024da:	83 fb 1f             	cmp    $0x1f,%ebx
  8024dd:	7e 05                	jle    8024e4 <vprintfmt+0x1f5>
  8024df:	83 fb 7e             	cmp    $0x7e,%ebx
  8024e2:	7e 12                	jle    8024f6 <vprintfmt+0x207>
					putch('?', putdat);
  8024e4:	83 ec 08             	sub    $0x8,%esp
  8024e7:	ff 75 0c             	pushl  0xc(%ebp)
  8024ea:	6a 3f                	push   $0x3f
  8024ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ef:	ff d0                	call   *%eax
  8024f1:	83 c4 10             	add    $0x10,%esp
  8024f4:	eb 0f                	jmp    802505 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8024f6:	83 ec 08             	sub    $0x8,%esp
  8024f9:	ff 75 0c             	pushl  0xc(%ebp)
  8024fc:	53                   	push   %ebx
  8024fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802500:	ff d0                	call   *%eax
  802502:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802505:	ff 4d e4             	decl   -0x1c(%ebp)
  802508:	89 f0                	mov    %esi,%eax
  80250a:	8d 70 01             	lea    0x1(%eax),%esi
  80250d:	8a 00                	mov    (%eax),%al
  80250f:	0f be d8             	movsbl %al,%ebx
  802512:	85 db                	test   %ebx,%ebx
  802514:	74 24                	je     80253a <vprintfmt+0x24b>
  802516:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80251a:	78 b8                	js     8024d4 <vprintfmt+0x1e5>
  80251c:	ff 4d e0             	decl   -0x20(%ebp)
  80251f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802523:	79 af                	jns    8024d4 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802525:	eb 13                	jmp    80253a <vprintfmt+0x24b>
				putch(' ', putdat);
  802527:	83 ec 08             	sub    $0x8,%esp
  80252a:	ff 75 0c             	pushl  0xc(%ebp)
  80252d:	6a 20                	push   $0x20
  80252f:	8b 45 08             	mov    0x8(%ebp),%eax
  802532:	ff d0                	call   *%eax
  802534:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802537:	ff 4d e4             	decl   -0x1c(%ebp)
  80253a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80253e:	7f e7                	jg     802527 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802540:	e9 78 01 00 00       	jmp    8026bd <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802545:	83 ec 08             	sub    $0x8,%esp
  802548:	ff 75 e8             	pushl  -0x18(%ebp)
  80254b:	8d 45 14             	lea    0x14(%ebp),%eax
  80254e:	50                   	push   %eax
  80254f:	e8 3c fd ff ff       	call   802290 <getint>
  802554:	83 c4 10             	add    $0x10,%esp
  802557:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80255a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80255d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802560:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802563:	85 d2                	test   %edx,%edx
  802565:	79 23                	jns    80258a <vprintfmt+0x29b>
				putch('-', putdat);
  802567:	83 ec 08             	sub    $0x8,%esp
  80256a:	ff 75 0c             	pushl  0xc(%ebp)
  80256d:	6a 2d                	push   $0x2d
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	ff d0                	call   *%eax
  802574:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802577:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80257d:	f7 d8                	neg    %eax
  80257f:	83 d2 00             	adc    $0x0,%edx
  802582:	f7 da                	neg    %edx
  802584:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802587:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80258a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802591:	e9 bc 00 00 00       	jmp    802652 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802596:	83 ec 08             	sub    $0x8,%esp
  802599:	ff 75 e8             	pushl  -0x18(%ebp)
  80259c:	8d 45 14             	lea    0x14(%ebp),%eax
  80259f:	50                   	push   %eax
  8025a0:	e8 84 fc ff ff       	call   802229 <getuint>
  8025a5:	83 c4 10             	add    $0x10,%esp
  8025a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025ab:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8025ae:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025b5:	e9 98 00 00 00       	jmp    802652 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8025ba:	83 ec 08             	sub    $0x8,%esp
  8025bd:	ff 75 0c             	pushl  0xc(%ebp)
  8025c0:	6a 58                	push   $0x58
  8025c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c5:	ff d0                	call   *%eax
  8025c7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025ca:	83 ec 08             	sub    $0x8,%esp
  8025cd:	ff 75 0c             	pushl  0xc(%ebp)
  8025d0:	6a 58                	push   $0x58
  8025d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d5:	ff d0                	call   *%eax
  8025d7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025da:	83 ec 08             	sub    $0x8,%esp
  8025dd:	ff 75 0c             	pushl  0xc(%ebp)
  8025e0:	6a 58                	push   $0x58
  8025e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e5:	ff d0                	call   *%eax
  8025e7:	83 c4 10             	add    $0x10,%esp
			break;
  8025ea:	e9 ce 00 00 00       	jmp    8026bd <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8025ef:	83 ec 08             	sub    $0x8,%esp
  8025f2:	ff 75 0c             	pushl  0xc(%ebp)
  8025f5:	6a 30                	push   $0x30
  8025f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fa:	ff d0                	call   *%eax
  8025fc:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8025ff:	83 ec 08             	sub    $0x8,%esp
  802602:	ff 75 0c             	pushl  0xc(%ebp)
  802605:	6a 78                	push   $0x78
  802607:	8b 45 08             	mov    0x8(%ebp),%eax
  80260a:	ff d0                	call   *%eax
  80260c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80260f:	8b 45 14             	mov    0x14(%ebp),%eax
  802612:	83 c0 04             	add    $0x4,%eax
  802615:	89 45 14             	mov    %eax,0x14(%ebp)
  802618:	8b 45 14             	mov    0x14(%ebp),%eax
  80261b:	83 e8 04             	sub    $0x4,%eax
  80261e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802620:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802623:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80262a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802631:	eb 1f                	jmp    802652 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802633:	83 ec 08             	sub    $0x8,%esp
  802636:	ff 75 e8             	pushl  -0x18(%ebp)
  802639:	8d 45 14             	lea    0x14(%ebp),%eax
  80263c:	50                   	push   %eax
  80263d:	e8 e7 fb ff ff       	call   802229 <getuint>
  802642:	83 c4 10             	add    $0x10,%esp
  802645:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802648:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80264b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802652:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802656:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802659:	83 ec 04             	sub    $0x4,%esp
  80265c:	52                   	push   %edx
  80265d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802660:	50                   	push   %eax
  802661:	ff 75 f4             	pushl  -0xc(%ebp)
  802664:	ff 75 f0             	pushl  -0x10(%ebp)
  802667:	ff 75 0c             	pushl  0xc(%ebp)
  80266a:	ff 75 08             	pushl  0x8(%ebp)
  80266d:	e8 00 fb ff ff       	call   802172 <printnum>
  802672:	83 c4 20             	add    $0x20,%esp
			break;
  802675:	eb 46                	jmp    8026bd <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802677:	83 ec 08             	sub    $0x8,%esp
  80267a:	ff 75 0c             	pushl  0xc(%ebp)
  80267d:	53                   	push   %ebx
  80267e:	8b 45 08             	mov    0x8(%ebp),%eax
  802681:	ff d0                	call   *%eax
  802683:	83 c4 10             	add    $0x10,%esp
			break;
  802686:	eb 35                	jmp    8026bd <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802688:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80268f:	eb 2c                	jmp    8026bd <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802691:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802698:	eb 23                	jmp    8026bd <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80269a:	83 ec 08             	sub    $0x8,%esp
  80269d:	ff 75 0c             	pushl  0xc(%ebp)
  8026a0:	6a 25                	push   $0x25
  8026a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a5:	ff d0                	call   *%eax
  8026a7:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8026aa:	ff 4d 10             	decl   0x10(%ebp)
  8026ad:	eb 03                	jmp    8026b2 <vprintfmt+0x3c3>
  8026af:	ff 4d 10             	decl   0x10(%ebp)
  8026b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8026b5:	48                   	dec    %eax
  8026b6:	8a 00                	mov    (%eax),%al
  8026b8:	3c 25                	cmp    $0x25,%al
  8026ba:	75 f3                	jne    8026af <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8026bc:	90                   	nop
		}
	}
  8026bd:	e9 35 fc ff ff       	jmp    8022f7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8026c2:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8026c3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026c6:	5b                   	pop    %ebx
  8026c7:	5e                   	pop    %esi
  8026c8:	5d                   	pop    %ebp
  8026c9:	c3                   	ret    

008026ca <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8026ca:	55                   	push   %ebp
  8026cb:	89 e5                	mov    %esp,%ebp
  8026cd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8026d0:	8d 45 10             	lea    0x10(%ebp),%eax
  8026d3:	83 c0 04             	add    $0x4,%eax
  8026d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8026d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8026dc:	ff 75 f4             	pushl  -0xc(%ebp)
  8026df:	50                   	push   %eax
  8026e0:	ff 75 0c             	pushl  0xc(%ebp)
  8026e3:	ff 75 08             	pushl  0x8(%ebp)
  8026e6:	e8 04 fc ff ff       	call   8022ef <vprintfmt>
  8026eb:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8026ee:	90                   	nop
  8026ef:	c9                   	leave  
  8026f0:	c3                   	ret    

008026f1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8026f1:	55                   	push   %ebp
  8026f2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8026f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026f7:	8b 40 08             	mov    0x8(%eax),%eax
  8026fa:	8d 50 01             	lea    0x1(%eax),%edx
  8026fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802700:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802703:	8b 45 0c             	mov    0xc(%ebp),%eax
  802706:	8b 10                	mov    (%eax),%edx
  802708:	8b 45 0c             	mov    0xc(%ebp),%eax
  80270b:	8b 40 04             	mov    0x4(%eax),%eax
  80270e:	39 c2                	cmp    %eax,%edx
  802710:	73 12                	jae    802724 <sprintputch+0x33>
		*b->buf++ = ch;
  802712:	8b 45 0c             	mov    0xc(%ebp),%eax
  802715:	8b 00                	mov    (%eax),%eax
  802717:	8d 48 01             	lea    0x1(%eax),%ecx
  80271a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80271d:	89 0a                	mov    %ecx,(%edx)
  80271f:	8b 55 08             	mov    0x8(%ebp),%edx
  802722:	88 10                	mov    %dl,(%eax)
}
  802724:	90                   	nop
  802725:	5d                   	pop    %ebp
  802726:	c3                   	ret    

00802727 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802727:	55                   	push   %ebp
  802728:	89 e5                	mov    %esp,%ebp
  80272a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80272d:	8b 45 08             	mov    0x8(%ebp),%eax
  802730:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802733:	8b 45 0c             	mov    0xc(%ebp),%eax
  802736:	8d 50 ff             	lea    -0x1(%eax),%edx
  802739:	8b 45 08             	mov    0x8(%ebp),%eax
  80273c:	01 d0                	add    %edx,%eax
  80273e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802741:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802748:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80274c:	74 06                	je     802754 <vsnprintf+0x2d>
  80274e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802752:	7f 07                	jg     80275b <vsnprintf+0x34>
		return -E_INVAL;
  802754:	b8 03 00 00 00       	mov    $0x3,%eax
  802759:	eb 20                	jmp    80277b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80275b:	ff 75 14             	pushl  0x14(%ebp)
  80275e:	ff 75 10             	pushl  0x10(%ebp)
  802761:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802764:	50                   	push   %eax
  802765:	68 f1 26 80 00       	push   $0x8026f1
  80276a:	e8 80 fb ff ff       	call   8022ef <vprintfmt>
  80276f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802772:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802775:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802778:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80277b:	c9                   	leave  
  80277c:	c3                   	ret    

0080277d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80277d:	55                   	push   %ebp
  80277e:	89 e5                	mov    %esp,%ebp
  802780:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802783:	8d 45 10             	lea    0x10(%ebp),%eax
  802786:	83 c0 04             	add    $0x4,%eax
  802789:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80278c:	8b 45 10             	mov    0x10(%ebp),%eax
  80278f:	ff 75 f4             	pushl  -0xc(%ebp)
  802792:	50                   	push   %eax
  802793:	ff 75 0c             	pushl  0xc(%ebp)
  802796:	ff 75 08             	pushl  0x8(%ebp)
  802799:	e8 89 ff ff ff       	call   802727 <vsnprintf>
  80279e:	83 c4 10             	add    $0x10,%esp
  8027a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8027a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027a7:	c9                   	leave  
  8027a8:	c3                   	ret    

008027a9 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8027a9:	55                   	push   %ebp
  8027aa:	89 e5                	mov    %esp,%ebp
  8027ac:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8027af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027b6:	eb 06                	jmp    8027be <strlen+0x15>
		n++;
  8027b8:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8027bb:	ff 45 08             	incl   0x8(%ebp)
  8027be:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c1:	8a 00                	mov    (%eax),%al
  8027c3:	84 c0                	test   %al,%al
  8027c5:	75 f1                	jne    8027b8 <strlen+0xf>
		n++;
	return n;
  8027c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027ca:	c9                   	leave  
  8027cb:	c3                   	ret    

008027cc <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8027cc:	55                   	push   %ebp
  8027cd:	89 e5                	mov    %esp,%ebp
  8027cf:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027d2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027d9:	eb 09                	jmp    8027e4 <strnlen+0x18>
		n++;
  8027db:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027de:	ff 45 08             	incl   0x8(%ebp)
  8027e1:	ff 4d 0c             	decl   0xc(%ebp)
  8027e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8027e8:	74 09                	je     8027f3 <strnlen+0x27>
  8027ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ed:	8a 00                	mov    (%eax),%al
  8027ef:	84 c0                	test   %al,%al
  8027f1:	75 e8                	jne    8027db <strnlen+0xf>
		n++;
	return n;
  8027f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027f6:	c9                   	leave  
  8027f7:	c3                   	ret    

008027f8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8027f8:	55                   	push   %ebp
  8027f9:	89 e5                	mov    %esp,%ebp
  8027fb:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8027fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802801:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802804:	90                   	nop
  802805:	8b 45 08             	mov    0x8(%ebp),%eax
  802808:	8d 50 01             	lea    0x1(%eax),%edx
  80280b:	89 55 08             	mov    %edx,0x8(%ebp)
  80280e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802811:	8d 4a 01             	lea    0x1(%edx),%ecx
  802814:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802817:	8a 12                	mov    (%edx),%dl
  802819:	88 10                	mov    %dl,(%eax)
  80281b:	8a 00                	mov    (%eax),%al
  80281d:	84 c0                	test   %al,%al
  80281f:	75 e4                	jne    802805 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802821:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802824:	c9                   	leave  
  802825:	c3                   	ret    

00802826 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802826:	55                   	push   %ebp
  802827:	89 e5                	mov    %esp,%ebp
  802829:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80282c:	8b 45 08             	mov    0x8(%ebp),%eax
  80282f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802832:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802839:	eb 1f                	jmp    80285a <strncpy+0x34>
		*dst++ = *src;
  80283b:	8b 45 08             	mov    0x8(%ebp),%eax
  80283e:	8d 50 01             	lea    0x1(%eax),%edx
  802841:	89 55 08             	mov    %edx,0x8(%ebp)
  802844:	8b 55 0c             	mov    0xc(%ebp),%edx
  802847:	8a 12                	mov    (%edx),%dl
  802849:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80284b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80284e:	8a 00                	mov    (%eax),%al
  802850:	84 c0                	test   %al,%al
  802852:	74 03                	je     802857 <strncpy+0x31>
			src++;
  802854:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802857:	ff 45 fc             	incl   -0x4(%ebp)
  80285a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80285d:	3b 45 10             	cmp    0x10(%ebp),%eax
  802860:	72 d9                	jb     80283b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802862:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802865:	c9                   	leave  
  802866:	c3                   	ret    

00802867 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802867:	55                   	push   %ebp
  802868:	89 e5                	mov    %esp,%ebp
  80286a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80286d:	8b 45 08             	mov    0x8(%ebp),%eax
  802870:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802873:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802877:	74 30                	je     8028a9 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802879:	eb 16                	jmp    802891 <strlcpy+0x2a>
			*dst++ = *src++;
  80287b:	8b 45 08             	mov    0x8(%ebp),%eax
  80287e:	8d 50 01             	lea    0x1(%eax),%edx
  802881:	89 55 08             	mov    %edx,0x8(%ebp)
  802884:	8b 55 0c             	mov    0xc(%ebp),%edx
  802887:	8d 4a 01             	lea    0x1(%edx),%ecx
  80288a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80288d:	8a 12                	mov    (%edx),%dl
  80288f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802891:	ff 4d 10             	decl   0x10(%ebp)
  802894:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802898:	74 09                	je     8028a3 <strlcpy+0x3c>
  80289a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289d:	8a 00                	mov    (%eax),%al
  80289f:	84 c0                	test   %al,%al
  8028a1:	75 d8                	jne    80287b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8028a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a6:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8028a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8028ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028af:	29 c2                	sub    %eax,%edx
  8028b1:	89 d0                	mov    %edx,%eax
}
  8028b3:	c9                   	leave  
  8028b4:	c3                   	ret    

008028b5 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8028b5:	55                   	push   %ebp
  8028b6:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8028b8:	eb 06                	jmp    8028c0 <strcmp+0xb>
		p++, q++;
  8028ba:	ff 45 08             	incl   0x8(%ebp)
  8028bd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8028c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c3:	8a 00                	mov    (%eax),%al
  8028c5:	84 c0                	test   %al,%al
  8028c7:	74 0e                	je     8028d7 <strcmp+0x22>
  8028c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cc:	8a 10                	mov    (%eax),%dl
  8028ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d1:	8a 00                	mov    (%eax),%al
  8028d3:	38 c2                	cmp    %al,%dl
  8028d5:	74 e3                	je     8028ba <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8028d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028da:	8a 00                	mov    (%eax),%al
  8028dc:	0f b6 d0             	movzbl %al,%edx
  8028df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e2:	8a 00                	mov    (%eax),%al
  8028e4:	0f b6 c0             	movzbl %al,%eax
  8028e7:	29 c2                	sub    %eax,%edx
  8028e9:	89 d0                	mov    %edx,%eax
}
  8028eb:	5d                   	pop    %ebp
  8028ec:	c3                   	ret    

008028ed <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8028ed:	55                   	push   %ebp
  8028ee:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8028f0:	eb 09                	jmp    8028fb <strncmp+0xe>
		n--, p++, q++;
  8028f2:	ff 4d 10             	decl   0x10(%ebp)
  8028f5:	ff 45 08             	incl   0x8(%ebp)
  8028f8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8028fb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028ff:	74 17                	je     802918 <strncmp+0x2b>
  802901:	8b 45 08             	mov    0x8(%ebp),%eax
  802904:	8a 00                	mov    (%eax),%al
  802906:	84 c0                	test   %al,%al
  802908:	74 0e                	je     802918 <strncmp+0x2b>
  80290a:	8b 45 08             	mov    0x8(%ebp),%eax
  80290d:	8a 10                	mov    (%eax),%dl
  80290f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802912:	8a 00                	mov    (%eax),%al
  802914:	38 c2                	cmp    %al,%dl
  802916:	74 da                	je     8028f2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802918:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80291c:	75 07                	jne    802925 <strncmp+0x38>
		return 0;
  80291e:	b8 00 00 00 00       	mov    $0x0,%eax
  802923:	eb 14                	jmp    802939 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802925:	8b 45 08             	mov    0x8(%ebp),%eax
  802928:	8a 00                	mov    (%eax),%al
  80292a:	0f b6 d0             	movzbl %al,%edx
  80292d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802930:	8a 00                	mov    (%eax),%al
  802932:	0f b6 c0             	movzbl %al,%eax
  802935:	29 c2                	sub    %eax,%edx
  802937:	89 d0                	mov    %edx,%eax
}
  802939:	5d                   	pop    %ebp
  80293a:	c3                   	ret    

0080293b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80293b:	55                   	push   %ebp
  80293c:	89 e5                	mov    %esp,%ebp
  80293e:	83 ec 04             	sub    $0x4,%esp
  802941:	8b 45 0c             	mov    0xc(%ebp),%eax
  802944:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802947:	eb 12                	jmp    80295b <strchr+0x20>
		if (*s == c)
  802949:	8b 45 08             	mov    0x8(%ebp),%eax
  80294c:	8a 00                	mov    (%eax),%al
  80294e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802951:	75 05                	jne    802958 <strchr+0x1d>
			return (char *) s;
  802953:	8b 45 08             	mov    0x8(%ebp),%eax
  802956:	eb 11                	jmp    802969 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802958:	ff 45 08             	incl   0x8(%ebp)
  80295b:	8b 45 08             	mov    0x8(%ebp),%eax
  80295e:	8a 00                	mov    (%eax),%al
  802960:	84 c0                	test   %al,%al
  802962:	75 e5                	jne    802949 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802964:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802969:	c9                   	leave  
  80296a:	c3                   	ret    

0080296b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80296b:	55                   	push   %ebp
  80296c:	89 e5                	mov    %esp,%ebp
  80296e:	83 ec 04             	sub    $0x4,%esp
  802971:	8b 45 0c             	mov    0xc(%ebp),%eax
  802974:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802977:	eb 0d                	jmp    802986 <strfind+0x1b>
		if (*s == c)
  802979:	8b 45 08             	mov    0x8(%ebp),%eax
  80297c:	8a 00                	mov    (%eax),%al
  80297e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802981:	74 0e                	je     802991 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802983:	ff 45 08             	incl   0x8(%ebp)
  802986:	8b 45 08             	mov    0x8(%ebp),%eax
  802989:	8a 00                	mov    (%eax),%al
  80298b:	84 c0                	test   %al,%al
  80298d:	75 ea                	jne    802979 <strfind+0xe>
  80298f:	eb 01                	jmp    802992 <strfind+0x27>
		if (*s == c)
			break;
  802991:	90                   	nop
	return (char *) s;
  802992:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802995:	c9                   	leave  
  802996:	c3                   	ret    

00802997 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802997:	55                   	push   %ebp
  802998:	89 e5                	mov    %esp,%ebp
  80299a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80299d:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8029a3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029a7:	76 63                	jbe    802a0c <memset+0x75>
		uint64 data_block = c;
  8029a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029ac:	99                   	cltd   
  8029ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8029b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029b9:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8029bd:	c1 e0 08             	shl    $0x8,%eax
  8029c0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029c3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8029c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029cc:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8029d0:	c1 e0 10             	shl    $0x10,%eax
  8029d3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029d6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8029d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029df:	89 c2                	mov    %eax,%edx
  8029e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8029e6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029e9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8029ec:	eb 18                	jmp    802a06 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8029ee:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8029f1:	8d 41 08             	lea    0x8(%ecx),%eax
  8029f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8029f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029fd:	89 01                	mov    %eax,(%ecx)
  8029ff:	89 51 04             	mov    %edx,0x4(%ecx)
  802a02:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802a06:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a0a:	77 e2                	ja     8029ee <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802a0c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a10:	74 23                	je     802a35 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802a12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a15:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a18:	eb 0e                	jmp    802a28 <memset+0x91>
			*p8++ = (uint8)c;
  802a1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1d:	8d 50 01             	lea    0x1(%eax),%edx
  802a20:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a23:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a26:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802a28:	8b 45 10             	mov    0x10(%ebp),%eax
  802a2b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a2e:	89 55 10             	mov    %edx,0x10(%ebp)
  802a31:	85 c0                	test   %eax,%eax
  802a33:	75 e5                	jne    802a1a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802a35:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a38:	c9                   	leave  
  802a39:	c3                   	ret    

00802a3a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802a3a:	55                   	push   %ebp
  802a3b:	89 e5                	mov    %esp,%ebp
  802a3d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802a40:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a43:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802a46:	8b 45 08             	mov    0x8(%ebp),%eax
  802a49:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802a4c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a50:	76 24                	jbe    802a76 <memcpy+0x3c>
		while(n >= 8){
  802a52:	eb 1c                	jmp    802a70 <memcpy+0x36>
			*d64 = *s64;
  802a54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a57:	8b 50 04             	mov    0x4(%eax),%edx
  802a5a:	8b 00                	mov    (%eax),%eax
  802a5c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802a5f:	89 01                	mov    %eax,(%ecx)
  802a61:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802a64:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802a68:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802a6c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802a70:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a74:	77 de                	ja     802a54 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802a76:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a7a:	74 31                	je     802aad <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802a7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802a82:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a85:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802a88:	eb 16                	jmp    802aa0 <memcpy+0x66>
			*d8++ = *s8++;
  802a8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8d:	8d 50 01             	lea    0x1(%eax),%edx
  802a90:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802a93:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a96:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a99:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802a9c:	8a 12                	mov    (%edx),%dl
  802a9e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802aa0:	8b 45 10             	mov    0x10(%ebp),%eax
  802aa3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802aa6:	89 55 10             	mov    %edx,0x10(%ebp)
  802aa9:	85 c0                	test   %eax,%eax
  802aab:	75 dd                	jne    802a8a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802aad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ab0:	c9                   	leave  
  802ab1:	c3                   	ret    

00802ab2 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802ab2:	55                   	push   %ebp
  802ab3:	89 e5                	mov    %esp,%ebp
  802ab5:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802ab8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802abb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802abe:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ac4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ac7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802aca:	73 50                	jae    802b1c <memmove+0x6a>
  802acc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802acf:	8b 45 10             	mov    0x10(%ebp),%eax
  802ad2:	01 d0                	add    %edx,%eax
  802ad4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ad7:	76 43                	jbe    802b1c <memmove+0x6a>
		s += n;
  802ad9:	8b 45 10             	mov    0x10(%ebp),%eax
  802adc:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802adf:	8b 45 10             	mov    0x10(%ebp),%eax
  802ae2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802ae5:	eb 10                	jmp    802af7 <memmove+0x45>
			*--d = *--s;
  802ae7:	ff 4d f8             	decl   -0x8(%ebp)
  802aea:	ff 4d fc             	decl   -0x4(%ebp)
  802aed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802af0:	8a 10                	mov    (%eax),%dl
  802af2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802af5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802af7:	8b 45 10             	mov    0x10(%ebp),%eax
  802afa:	8d 50 ff             	lea    -0x1(%eax),%edx
  802afd:	89 55 10             	mov    %edx,0x10(%ebp)
  802b00:	85 c0                	test   %eax,%eax
  802b02:	75 e3                	jne    802ae7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802b04:	eb 23                	jmp    802b29 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802b06:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b09:	8d 50 01             	lea    0x1(%eax),%edx
  802b0c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b0f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b12:	8d 4a 01             	lea    0x1(%edx),%ecx
  802b15:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802b18:	8a 12                	mov    (%edx),%dl
  802b1a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802b1c:	8b 45 10             	mov    0x10(%ebp),%eax
  802b1f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b22:	89 55 10             	mov    %edx,0x10(%ebp)
  802b25:	85 c0                	test   %eax,%eax
  802b27:	75 dd                	jne    802b06 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802b29:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b2c:	c9                   	leave  
  802b2d:	c3                   	ret    

00802b2e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802b2e:	55                   	push   %ebp
  802b2f:	89 e5                	mov    %esp,%ebp
  802b31:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802b34:	8b 45 08             	mov    0x8(%ebp),%eax
  802b37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802b3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b3d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802b40:	eb 2a                	jmp    802b6c <memcmp+0x3e>
		if (*s1 != *s2)
  802b42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b45:	8a 10                	mov    (%eax),%dl
  802b47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b4a:	8a 00                	mov    (%eax),%al
  802b4c:	38 c2                	cmp    %al,%dl
  802b4e:	74 16                	je     802b66 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802b50:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b53:	8a 00                	mov    (%eax),%al
  802b55:	0f b6 d0             	movzbl %al,%edx
  802b58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5b:	8a 00                	mov    (%eax),%al
  802b5d:	0f b6 c0             	movzbl %al,%eax
  802b60:	29 c2                	sub    %eax,%edx
  802b62:	89 d0                	mov    %edx,%eax
  802b64:	eb 18                	jmp    802b7e <memcmp+0x50>
		s1++, s2++;
  802b66:	ff 45 fc             	incl   -0x4(%ebp)
  802b69:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802b6c:	8b 45 10             	mov    0x10(%ebp),%eax
  802b6f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b72:	89 55 10             	mov    %edx,0x10(%ebp)
  802b75:	85 c0                	test   %eax,%eax
  802b77:	75 c9                	jne    802b42 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802b79:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b7e:	c9                   	leave  
  802b7f:	c3                   	ret    

00802b80 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802b80:	55                   	push   %ebp
  802b81:	89 e5                	mov    %esp,%ebp
  802b83:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802b86:	8b 55 08             	mov    0x8(%ebp),%edx
  802b89:	8b 45 10             	mov    0x10(%ebp),%eax
  802b8c:	01 d0                	add    %edx,%eax
  802b8e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802b91:	eb 15                	jmp    802ba8 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802b93:	8b 45 08             	mov    0x8(%ebp),%eax
  802b96:	8a 00                	mov    (%eax),%al
  802b98:	0f b6 d0             	movzbl %al,%edx
  802b9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b9e:	0f b6 c0             	movzbl %al,%eax
  802ba1:	39 c2                	cmp    %eax,%edx
  802ba3:	74 0d                	je     802bb2 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802ba5:	ff 45 08             	incl   0x8(%ebp)
  802ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bab:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802bae:	72 e3                	jb     802b93 <memfind+0x13>
  802bb0:	eb 01                	jmp    802bb3 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802bb2:	90                   	nop
	return (void *) s;
  802bb3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bb6:	c9                   	leave  
  802bb7:	c3                   	ret    

00802bb8 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802bb8:	55                   	push   %ebp
  802bb9:	89 e5                	mov    %esp,%ebp
  802bbb:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802bbe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802bc5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bcc:	eb 03                	jmp    802bd1 <strtol+0x19>
		s++;
  802bce:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd4:	8a 00                	mov    (%eax),%al
  802bd6:	3c 20                	cmp    $0x20,%al
  802bd8:	74 f4                	je     802bce <strtol+0x16>
  802bda:	8b 45 08             	mov    0x8(%ebp),%eax
  802bdd:	8a 00                	mov    (%eax),%al
  802bdf:	3c 09                	cmp    $0x9,%al
  802be1:	74 eb                	je     802bce <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802be3:	8b 45 08             	mov    0x8(%ebp),%eax
  802be6:	8a 00                	mov    (%eax),%al
  802be8:	3c 2b                	cmp    $0x2b,%al
  802bea:	75 05                	jne    802bf1 <strtol+0x39>
		s++;
  802bec:	ff 45 08             	incl   0x8(%ebp)
  802bef:	eb 13                	jmp    802c04 <strtol+0x4c>
	else if (*s == '-')
  802bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf4:	8a 00                	mov    (%eax),%al
  802bf6:	3c 2d                	cmp    $0x2d,%al
  802bf8:	75 0a                	jne    802c04 <strtol+0x4c>
		s++, neg = 1;
  802bfa:	ff 45 08             	incl   0x8(%ebp)
  802bfd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802c04:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c08:	74 06                	je     802c10 <strtol+0x58>
  802c0a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802c0e:	75 20                	jne    802c30 <strtol+0x78>
  802c10:	8b 45 08             	mov    0x8(%ebp),%eax
  802c13:	8a 00                	mov    (%eax),%al
  802c15:	3c 30                	cmp    $0x30,%al
  802c17:	75 17                	jne    802c30 <strtol+0x78>
  802c19:	8b 45 08             	mov    0x8(%ebp),%eax
  802c1c:	40                   	inc    %eax
  802c1d:	8a 00                	mov    (%eax),%al
  802c1f:	3c 78                	cmp    $0x78,%al
  802c21:	75 0d                	jne    802c30 <strtol+0x78>
		s += 2, base = 16;
  802c23:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802c27:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802c2e:	eb 28                	jmp    802c58 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802c30:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c34:	75 15                	jne    802c4b <strtol+0x93>
  802c36:	8b 45 08             	mov    0x8(%ebp),%eax
  802c39:	8a 00                	mov    (%eax),%al
  802c3b:	3c 30                	cmp    $0x30,%al
  802c3d:	75 0c                	jne    802c4b <strtol+0x93>
		s++, base = 8;
  802c3f:	ff 45 08             	incl   0x8(%ebp)
  802c42:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802c49:	eb 0d                	jmp    802c58 <strtol+0xa0>
	else if (base == 0)
  802c4b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c4f:	75 07                	jne    802c58 <strtol+0xa0>
		base = 10;
  802c51:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802c58:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5b:	8a 00                	mov    (%eax),%al
  802c5d:	3c 2f                	cmp    $0x2f,%al
  802c5f:	7e 19                	jle    802c7a <strtol+0xc2>
  802c61:	8b 45 08             	mov    0x8(%ebp),%eax
  802c64:	8a 00                	mov    (%eax),%al
  802c66:	3c 39                	cmp    $0x39,%al
  802c68:	7f 10                	jg     802c7a <strtol+0xc2>
			dig = *s - '0';
  802c6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6d:	8a 00                	mov    (%eax),%al
  802c6f:	0f be c0             	movsbl %al,%eax
  802c72:	83 e8 30             	sub    $0x30,%eax
  802c75:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c78:	eb 42                	jmp    802cbc <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7d:	8a 00                	mov    (%eax),%al
  802c7f:	3c 60                	cmp    $0x60,%al
  802c81:	7e 19                	jle    802c9c <strtol+0xe4>
  802c83:	8b 45 08             	mov    0x8(%ebp),%eax
  802c86:	8a 00                	mov    (%eax),%al
  802c88:	3c 7a                	cmp    $0x7a,%al
  802c8a:	7f 10                	jg     802c9c <strtol+0xe4>
			dig = *s - 'a' + 10;
  802c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8f:	8a 00                	mov    (%eax),%al
  802c91:	0f be c0             	movsbl %al,%eax
  802c94:	83 e8 57             	sub    $0x57,%eax
  802c97:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c9a:	eb 20                	jmp    802cbc <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c9f:	8a 00                	mov    (%eax),%al
  802ca1:	3c 40                	cmp    $0x40,%al
  802ca3:	7e 39                	jle    802cde <strtol+0x126>
  802ca5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca8:	8a 00                	mov    (%eax),%al
  802caa:	3c 5a                	cmp    $0x5a,%al
  802cac:	7f 30                	jg     802cde <strtol+0x126>
			dig = *s - 'A' + 10;
  802cae:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb1:	8a 00                	mov    (%eax),%al
  802cb3:	0f be c0             	movsbl %al,%eax
  802cb6:	83 e8 37             	sub    $0x37,%eax
  802cb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802cbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cbf:	3b 45 10             	cmp    0x10(%ebp),%eax
  802cc2:	7d 19                	jge    802cdd <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802cc4:	ff 45 08             	incl   0x8(%ebp)
  802cc7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cca:	0f af 45 10          	imul   0x10(%ebp),%eax
  802cce:	89 c2                	mov    %eax,%edx
  802cd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd3:	01 d0                	add    %edx,%eax
  802cd5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802cd8:	e9 7b ff ff ff       	jmp    802c58 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802cdd:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802cde:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ce2:	74 08                	je     802cec <strtol+0x134>
		*endptr = (char *) s;
  802ce4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ce7:	8b 55 08             	mov    0x8(%ebp),%edx
  802cea:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802cec:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802cf0:	74 07                	je     802cf9 <strtol+0x141>
  802cf2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cf5:	f7 d8                	neg    %eax
  802cf7:	eb 03                	jmp    802cfc <strtol+0x144>
  802cf9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cfc:	c9                   	leave  
  802cfd:	c3                   	ret    

00802cfe <ltostr>:

void
ltostr(long value, char *str)
{
  802cfe:	55                   	push   %ebp
  802cff:	89 e5                	mov    %esp,%ebp
  802d01:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802d04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802d0b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802d12:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d16:	79 13                	jns    802d2b <ltostr+0x2d>
	{
		neg = 1;
  802d18:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802d1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d22:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802d25:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802d28:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802d33:	99                   	cltd   
  802d34:	f7 f9                	idiv   %ecx
  802d36:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802d39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3c:	8d 50 01             	lea    0x1(%eax),%edx
  802d3f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802d42:	89 c2                	mov    %eax,%edx
  802d44:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d47:	01 d0                	add    %edx,%eax
  802d49:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d4c:	83 c2 30             	add    $0x30,%edx
  802d4f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802d51:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802d54:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802d59:	f7 e9                	imul   %ecx
  802d5b:	c1 fa 02             	sar    $0x2,%edx
  802d5e:	89 c8                	mov    %ecx,%eax
  802d60:	c1 f8 1f             	sar    $0x1f,%eax
  802d63:	29 c2                	sub    %eax,%edx
  802d65:	89 d0                	mov    %edx,%eax
  802d67:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802d6a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d6e:	75 bb                	jne    802d2b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802d70:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802d77:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d7a:	48                   	dec    %eax
  802d7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802d7e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d82:	74 3d                	je     802dc1 <ltostr+0xc3>
		start = 1 ;
  802d84:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802d8b:	eb 34                	jmp    802dc1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802d8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d90:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d93:	01 d0                	add    %edx,%eax
  802d95:	8a 00                	mov    (%eax),%al
  802d97:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802d9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802da0:	01 c2                	add    %eax,%edx
  802da2:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802da5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802da8:	01 c8                	add    %ecx,%eax
  802daa:	8a 00                	mov    (%eax),%al
  802dac:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802dae:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802db1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802db4:	01 c2                	add    %eax,%edx
  802db6:	8a 45 eb             	mov    -0x15(%ebp),%al
  802db9:	88 02                	mov    %al,(%edx)
		start++ ;
  802dbb:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802dbe:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802dc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802dc7:	7c c4                	jl     802d8d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802dc9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802dcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dcf:	01 d0                	add    %edx,%eax
  802dd1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802dd4:	90                   	nop
  802dd5:	c9                   	leave  
  802dd6:	c3                   	ret    

00802dd7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802dd7:	55                   	push   %ebp
  802dd8:	89 e5                	mov    %esp,%ebp
  802dda:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ddd:	ff 75 08             	pushl  0x8(%ebp)
  802de0:	e8 c4 f9 ff ff       	call   8027a9 <strlen>
  802de5:	83 c4 04             	add    $0x4,%esp
  802de8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802deb:	ff 75 0c             	pushl  0xc(%ebp)
  802dee:	e8 b6 f9 ff ff       	call   8027a9 <strlen>
  802df3:	83 c4 04             	add    $0x4,%esp
  802df6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802df9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802e00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e07:	eb 17                	jmp    802e20 <strcconcat+0x49>
		final[s] = str1[s] ;
  802e09:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e0c:	8b 45 10             	mov    0x10(%ebp),%eax
  802e0f:	01 c2                	add    %eax,%edx
  802e11:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e14:	8b 45 08             	mov    0x8(%ebp),%eax
  802e17:	01 c8                	add    %ecx,%eax
  802e19:	8a 00                	mov    (%eax),%al
  802e1b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802e1d:	ff 45 fc             	incl   -0x4(%ebp)
  802e20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e23:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e26:	7c e1                	jl     802e09 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802e28:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802e2f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802e36:	eb 1f                	jmp    802e57 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802e38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e3b:	8d 50 01             	lea    0x1(%eax),%edx
  802e3e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802e41:	89 c2                	mov    %eax,%edx
  802e43:	8b 45 10             	mov    0x10(%ebp),%eax
  802e46:	01 c2                	add    %eax,%edx
  802e48:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802e4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e4e:	01 c8                	add    %ecx,%eax
  802e50:	8a 00                	mov    (%eax),%al
  802e52:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802e54:	ff 45 f8             	incl   -0x8(%ebp)
  802e57:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e5a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802e5d:	7c d9                	jl     802e38 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802e5f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e62:	8b 45 10             	mov    0x10(%ebp),%eax
  802e65:	01 d0                	add    %edx,%eax
  802e67:	c6 00 00             	movb   $0x0,(%eax)
}
  802e6a:	90                   	nop
  802e6b:	c9                   	leave  
  802e6c:	c3                   	ret    

00802e6d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802e6d:	55                   	push   %ebp
  802e6e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802e70:	8b 45 14             	mov    0x14(%ebp),%eax
  802e73:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802e79:	8b 45 14             	mov    0x14(%ebp),%eax
  802e7c:	8b 00                	mov    (%eax),%eax
  802e7e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e85:	8b 45 10             	mov    0x10(%ebp),%eax
  802e88:	01 d0                	add    %edx,%eax
  802e8a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802e90:	eb 0c                	jmp    802e9e <strsplit+0x31>
			*string++ = 0;
  802e92:	8b 45 08             	mov    0x8(%ebp),%eax
  802e95:	8d 50 01             	lea    0x1(%eax),%edx
  802e98:	89 55 08             	mov    %edx,0x8(%ebp)
  802e9b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea1:	8a 00                	mov    (%eax),%al
  802ea3:	84 c0                	test   %al,%al
  802ea5:	74 18                	je     802ebf <strsplit+0x52>
  802ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  802eaa:	8a 00                	mov    (%eax),%al
  802eac:	0f be c0             	movsbl %al,%eax
  802eaf:	50                   	push   %eax
  802eb0:	ff 75 0c             	pushl  0xc(%ebp)
  802eb3:	e8 83 fa ff ff       	call   80293b <strchr>
  802eb8:	83 c4 08             	add    $0x8,%esp
  802ebb:	85 c0                	test   %eax,%eax
  802ebd:	75 d3                	jne    802e92 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec2:	8a 00                	mov    (%eax),%al
  802ec4:	84 c0                	test   %al,%al
  802ec6:	74 5a                	je     802f22 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ec8:	8b 45 14             	mov    0x14(%ebp),%eax
  802ecb:	8b 00                	mov    (%eax),%eax
  802ecd:	83 f8 0f             	cmp    $0xf,%eax
  802ed0:	75 07                	jne    802ed9 <strsplit+0x6c>
		{
			return 0;
  802ed2:	b8 00 00 00 00       	mov    $0x0,%eax
  802ed7:	eb 66                	jmp    802f3f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802ed9:	8b 45 14             	mov    0x14(%ebp),%eax
  802edc:	8b 00                	mov    (%eax),%eax
  802ede:	8d 48 01             	lea    0x1(%eax),%ecx
  802ee1:	8b 55 14             	mov    0x14(%ebp),%edx
  802ee4:	89 0a                	mov    %ecx,(%edx)
  802ee6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802eed:	8b 45 10             	mov    0x10(%ebp),%eax
  802ef0:	01 c2                	add    %eax,%edx
  802ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802ef7:	eb 03                	jmp    802efc <strsplit+0x8f>
			string++;
  802ef9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802efc:	8b 45 08             	mov    0x8(%ebp),%eax
  802eff:	8a 00                	mov    (%eax),%al
  802f01:	84 c0                	test   %al,%al
  802f03:	74 8b                	je     802e90 <strsplit+0x23>
  802f05:	8b 45 08             	mov    0x8(%ebp),%eax
  802f08:	8a 00                	mov    (%eax),%al
  802f0a:	0f be c0             	movsbl %al,%eax
  802f0d:	50                   	push   %eax
  802f0e:	ff 75 0c             	pushl  0xc(%ebp)
  802f11:	e8 25 fa ff ff       	call   80293b <strchr>
  802f16:	83 c4 08             	add    $0x8,%esp
  802f19:	85 c0                	test   %eax,%eax
  802f1b:	74 dc                	je     802ef9 <strsplit+0x8c>
			string++;
	}
  802f1d:	e9 6e ff ff ff       	jmp    802e90 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802f22:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802f23:	8b 45 14             	mov    0x14(%ebp),%eax
  802f26:	8b 00                	mov    (%eax),%eax
  802f28:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f2f:	8b 45 10             	mov    0x10(%ebp),%eax
  802f32:	01 d0                	add    %edx,%eax
  802f34:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802f3a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f3f:	c9                   	leave  
  802f40:	c3                   	ret    

00802f41 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802f41:	55                   	push   %ebp
  802f42:	89 e5                	mov    %esp,%ebp
  802f44:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802f47:	8b 45 08             	mov    0x8(%ebp),%eax
  802f4a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802f4d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f54:	eb 4a                	jmp    802fa0 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802f56:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f59:	8b 45 08             	mov    0x8(%ebp),%eax
  802f5c:	01 c2                	add    %eax,%edx
  802f5e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f61:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f64:	01 c8                	add    %ecx,%eax
  802f66:	8a 00                	mov    (%eax),%al
  802f68:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802f6a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f70:	01 d0                	add    %edx,%eax
  802f72:	8a 00                	mov    (%eax),%al
  802f74:	3c 40                	cmp    $0x40,%al
  802f76:	7e 25                	jle    802f9d <str2lower+0x5c>
  802f78:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f7e:	01 d0                	add    %edx,%eax
  802f80:	8a 00                	mov    (%eax),%al
  802f82:	3c 5a                	cmp    $0x5a,%al
  802f84:	7f 17                	jg     802f9d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802f86:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f89:	8b 45 08             	mov    0x8(%ebp),%eax
  802f8c:	01 d0                	add    %edx,%eax
  802f8e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f91:	8b 55 08             	mov    0x8(%ebp),%edx
  802f94:	01 ca                	add    %ecx,%edx
  802f96:	8a 12                	mov    (%edx),%dl
  802f98:	83 c2 20             	add    $0x20,%edx
  802f9b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802f9d:	ff 45 fc             	incl   -0x4(%ebp)
  802fa0:	ff 75 0c             	pushl  0xc(%ebp)
  802fa3:	e8 01 f8 ff ff       	call   8027a9 <strlen>
  802fa8:	83 c4 04             	add    $0x4,%esp
  802fab:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802fae:	7f a6                	jg     802f56 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802fb0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802fb3:	c9                   	leave  
  802fb4:	c3                   	ret    

00802fb5 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802fb5:	55                   	push   %ebp
  802fb6:	89 e5                	mov    %esp,%ebp
  802fb8:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802fbb:	a1 10 60 80 00       	mov    0x806010,%eax
  802fc0:	85 c0                	test   %eax,%eax
  802fc2:	74 2d                	je     802ff1 <uheap_init+0x3c>
	{
		buddy_init();
  802fc4:	e8 38 0d 00 00       	call   803d01 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802fc9:	e8 e2 0b 00 00       	call   803bb0 <sys_get_uheap_strategy>
  802fce:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802fd3:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802fda:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802fdd:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802fe4:	00 00 80 
		__firstTimeFlag = 0;
  802fe7:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802fee:	00 00 00 
	}
}
  802ff1:	90                   	nop
  802ff2:	c9                   	leave  
  802ff3:	c3                   	ret    

00802ff4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802ff4:	55                   	push   %ebp
  802ff5:	89 e5                	mov    %esp,%ebp
  802ff7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  802ffd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  803000:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803003:	05 00 00 00 80       	add    $0x80000000,%eax
  803008:	c1 e8 0c             	shr    $0xc,%eax
  80300b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80300e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803011:	c9                   	leave  
  803012:	c3                   	ret    

00803013 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  803013:	55                   	push   %ebp
  803014:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  803016:	8b 45 08             	mov    0x8(%ebp),%eax
  803019:	05 00 00 08 00       	add    $0x80000,%eax
  80301e:	c1 e0 0c             	shl    $0xc,%eax
}
  803021:	5d                   	pop    %ebp
  803022:	c3                   	ret    

00803023 <uremgap>:

void uremgap(uint32 curgap)
{
  803023:	55                   	push   %ebp
  803024:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  803026:	8b 45 08             	mov    0x8(%ebp),%eax
  803029:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803030:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803035:	74 1d                	je     803054 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  803037:	8b 45 08             	mov    0x8(%ebp),%eax
  80303a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803041:	8b 55 08             	mov    0x8(%ebp),%edx
  803044:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  80304b:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  803052:	eb 0f                	jmp    803063 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803054:	8b 45 08             	mov    0x8(%ebp),%eax
  803057:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80305e:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  803063:	8b 45 08             	mov    0x8(%ebp),%eax
  803066:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80306d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803072:	74 1d                	je     803091 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803074:	8b 45 08             	mov    0x8(%ebp),%eax
  803077:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80307e:	8b 55 08             	mov    0x8(%ebp),%edx
  803081:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  803088:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  80308f:	eb 0f                	jmp    8030a0 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803091:	8b 45 08             	mov    0x8(%ebp),%eax
  803094:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80309b:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  8030a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a3:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  8030aa:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8030ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b1:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  8030b8:	00 00 00 a0 
}
  8030bc:	90                   	nop
  8030bd:	5d                   	pop    %ebp
  8030be:	c3                   	ret    

008030bf <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8030bf:	55                   	push   %ebp
  8030c0:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8030c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8030c8:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  8030cf:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8030d6:	75 1a                	jne    8030f2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8030d8:	8b 15 08 60 80 00    	mov    0x806008,%edx
  8030de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030e1:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  8030e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030eb:	a3 08 60 80 00       	mov    %eax,0x806008
  8030f0:	eb 21                	jmp    803113 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8030f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f5:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  8030fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030ff:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  803106:	8b 45 08             	mov    0x8(%ebp),%eax
  803109:	8b 55 0c             	mov    0xc(%ebp),%edx
  80310c:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  803113:	8b 45 0c             	mov    0xc(%ebp),%eax
  803116:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80311d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803122:	74 16                	je     80313a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803124:	8b 45 0c             	mov    0xc(%ebp),%eax
  803127:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80312e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803131:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803138:	eb 08                	jmp    803142 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80313a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80313d:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  803142:	90                   	nop
  803143:	5d                   	pop    %ebp
  803144:	c3                   	ret    

00803145 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803145:	55                   	push   %ebp
  803146:	89 e5                	mov    %esp,%ebp
  803148:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80314b:	83 ec 0c             	sub    $0xc,%esp
  80314e:	68 00 10 00 00       	push   $0x1000
  803153:	e8 6a 00 00 00       	call   8031c2 <malloc>
  803158:	83 c4 10             	add    $0x10,%esp
  80315b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80315e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803162:	75 07                	jne    80316b <create_buddy_space+0x26>
  803164:	b8 00 00 00 00       	mov    $0x0,%eax
  803169:	eb 22                	jmp    80318d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80316b:	83 ec 0c             	sub    $0xc,%esp
  80316e:	ff 75 f4             	pushl  -0xc(%ebp)
  803171:	e8 7e fe ff ff       	call   802ff4 <ugetindex>
  803176:	83 c4 10             	add    $0x10,%esp
  803179:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80317c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80317f:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  803186:	01 00 00 00 
	return va;
  80318a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80318d:	c9                   	leave  
  80318e:	c3                   	ret    

0080318f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80318f:	55                   	push   %ebp
  803190:	89 e5                	mov    %esp,%ebp
  803192:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803195:	ff 75 08             	pushl  0x8(%ebp)
  803198:	e8 57 fe ff ff       	call   802ff4 <ugetindex>
  80319d:	83 c4 04             	add    $0x4,%esp
  8031a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8031a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a6:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  8031ad:	00 00 00 00 
	free(va);
  8031b1:	83 ec 0c             	sub    $0xc,%esp
  8031b4:	ff 75 08             	pushl  0x8(%ebp)
  8031b7:	e8 4c 02 00 00       	call   803408 <free>
  8031bc:	83 c4 10             	add    $0x10,%esp
}
  8031bf:	90                   	nop
  8031c0:	c9                   	leave  
  8031c1:	c3                   	ret    

008031c2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8031c2:	55                   	push   %ebp
  8031c3:	89 e5                	mov    %esp,%ebp
  8031c5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8031c8:	e8 e8 fd ff ff       	call   802fb5 <uheap_init>
	if (size == 0) return NULL ;
  8031cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031d1:	75 0a                	jne    8031dd <malloc+0x1b>
  8031d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8031d8:	e9 29 02 00 00       	jmp    803406 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8031dd:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8031e4:	77 13                	ja     8031f9 <malloc+0x37>
  8031e6:	83 ec 0c             	sub    $0xc,%esp
  8031e9:	ff 75 08             	pushl  0x8(%ebp)
  8031ec:	e8 ca 0b 00 00       	call   803dbb <alloc_block>
  8031f1:	83 c4 10             	add    $0x10,%esp
  8031f4:	e9 0d 02 00 00       	jmp    803406 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8031f9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803200:	76 0a                	jbe    80320c <malloc+0x4a>
  803202:	b8 00 00 00 00       	mov    $0x0,%eax
  803207:	e9 fa 01 00 00       	jmp    803406 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80320c:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  803213:	8b 55 08             	mov    0x8(%ebp),%edx
  803216:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803219:	01 d0                	add    %edx,%eax
  80321b:	48                   	dec    %eax
  80321c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80321f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803222:	ba 00 00 00 00       	mov    $0x0,%edx
  803227:	f7 75 ec             	divl   -0x14(%ebp)
  80322a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80322d:	29 d0                	sub    %edx,%eax
  80322f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  803232:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803239:	a1 08 60 80 00       	mov    0x806008,%eax
  80323e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803241:	eb 4b                	jmp    80328e <malloc+0xcc>
	{
		if(usz[cur] == size){
  803243:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803246:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80324d:	3b 45 08             	cmp    0x8(%ebp),%eax
  803250:	75 08                	jne    80325a <malloc+0x98>
			mx = cur;
  803252:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803255:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803258:	eb 3d                	jmp    803297 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80325a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803261:	74 18                	je     80327b <malloc+0xb9>
  803263:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803266:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80326d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803270:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803277:	39 c2                	cmp    %eax,%edx
  803279:	73 06                	jae    803281 <malloc+0xbf>
  80327b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80327e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803281:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803284:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80328b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80328e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803295:	75 ac                	jne    803243 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803297:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80329e:	0f 84 a3 00 00 00    	je     803347 <malloc+0x185>
  8032a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a7:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032ae:	3b 45 08             	cmp    0x8(%ebp),%eax
  8032b1:	0f 86 90 00 00 00    	jbe    803347 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8032b7:	83 ec 0c             	sub    $0xc,%esp
  8032ba:	ff 75 f0             	pushl  -0x10(%ebp)
  8032bd:	e8 51 fd ff ff       	call   803013 <ugetaddr>
  8032c2:	83 c4 10             	add    $0x10,%esp
  8032c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8032c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032cb:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032d2:	2b 45 08             	sub    0x8(%ebp),%eax
  8032d5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8032d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8032db:	c1 e8 0c             	shr    $0xc,%eax
  8032de:	89 c2                	mov    %eax,%edx
  8032e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e3:	01 d0                	add    %edx,%eax
  8032e5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8032e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032eb:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8032f2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8032f5:	83 ec 0c             	sub    $0xc,%esp
  8032f8:	ff 75 f0             	pushl  -0x10(%ebp)
  8032fb:	e8 23 fd ff ff       	call   803023 <uremgap>
  803300:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803303:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803306:	8b 55 08             	mov    0x8(%ebp),%edx
  803309:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  803310:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803313:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803316:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  80331d:	83 ec 08             	sub    $0x8,%esp
  803320:	ff 75 dc             	pushl  -0x24(%ebp)
  803323:	ff 75 d8             	pushl  -0x28(%ebp)
  803326:	e8 94 fd ff ff       	call   8030bf <uaddgap>
  80332b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80332e:	83 ec 08             	sub    $0x8,%esp
  803331:	ff 75 08             	pushl  0x8(%ebp)
  803334:	ff 75 e4             	pushl  -0x1c(%ebp)
  803337:	e8 a9 09 00 00       	call   803ce5 <sys_allocate_user_mem>
  80333c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80333f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803342:	e9 bf 00 00 00       	jmp    803406 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803347:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80334e:	74 51                	je     8033a1 <malloc+0x1df>
  803350:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803353:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80335a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80335d:	75 42                	jne    8033a1 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80335f:	83 ec 0c             	sub    $0xc,%esp
  803362:	ff 75 f0             	pushl  -0x10(%ebp)
  803365:	e8 a9 fc ff ff       	call   803013 <ugetaddr>
  80336a:	83 c4 10             	add    $0x10,%esp
  80336d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803370:	83 ec 0c             	sub    $0xc,%esp
  803373:	ff 75 f0             	pushl  -0x10(%ebp)
  803376:	e8 a8 fc ff ff       	call   803023 <uremgap>
  80337b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80337e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803381:	8b 55 08             	mov    0x8(%ebp),%edx
  803384:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80338b:	83 ec 08             	sub    $0x8,%esp
  80338e:	ff 75 08             	pushl  0x8(%ebp)
  803391:	ff 75 d4             	pushl  -0x2c(%ebp)
  803394:	e8 4c 09 00 00       	call   803ce5 <sys_allocate_user_mem>
  803399:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80339c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80339f:	eb 65                	jmp    803406 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8033a1:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8033a6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8033ab:	29 c2                	sub    %eax,%edx
  8033ad:	89 d0                	mov    %edx,%eax
  8033af:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033b2:	73 07                	jae    8033bb <malloc+0x1f9>
  8033b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8033b9:	eb 4b                	jmp    803406 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8033bb:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8033c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8033c3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033c6:	83 ec 0c             	sub    $0xc,%esp
  8033c9:	50                   	push   %eax
  8033ca:	e8 25 fc ff ff       	call   802ff4 <ugetindex>
  8033cf:	83 c4 10             	add    $0x10,%esp
  8033d2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8033d5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8033db:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8033e2:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8033e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8033eb:	01 d0                	add    %edx,%eax
  8033ed:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8033f2:	83 ec 08             	sub    $0x8,%esp
  8033f5:	ff 75 08             	pushl  0x8(%ebp)
  8033f8:	ff 75 d0             	pushl  -0x30(%ebp)
  8033fb:	e8 e5 08 00 00       	call   803ce5 <sys_allocate_user_mem>
  803400:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803403:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803406:	c9                   	leave  
  803407:	c3                   	ret    

00803408 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803408:	55                   	push   %ebp
  803409:	89 e5                	mov    %esp,%ebp
  80340b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80340e:	8b 45 08             	mov    0x8(%ebp),%eax
  803411:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803414:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803417:	85 c0                	test   %eax,%eax
  803419:	0f 89 fd 01 00 00    	jns    80361c <free+0x214>
  80341f:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803424:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803427:	0f 83 ef 01 00 00    	jae    80361c <free+0x214>
  80342d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803431:	0f 84 e5 01 00 00    	je     80361c <free+0x214>
	uint32 index = ugetindex((void*)va);
  803437:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80343a:	50                   	push   %eax
  80343b:	e8 b4 fb ff ff       	call   802ff4 <ugetindex>
  803440:	83 c4 04             	add    $0x4,%esp
  803443:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803446:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803449:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803450:	85 c0                	test   %eax,%eax
  803452:	74 13                	je     803467 <free+0x5f>
		free_block(virtual_address);
  803454:	83 ec 0c             	sub    $0xc,%esp
  803457:	ff 75 08             	pushl  0x8(%ebp)
  80345a:	e8 12 0e 00 00       	call   804271 <free_block>
  80345f:	83 c4 10             	add    $0x10,%esp
		return;
  803462:	e9 b9 01 00 00       	jmp    803620 <free+0x218>
	}
	uint32 size = usz[index];
  803467:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80346a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803471:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803474:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803477:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80347a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803481:	a1 08 60 80 00       	mov    0x806008,%eax
  803486:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803489:	eb 1b                	jmp    8034a6 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80348b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80348e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803491:	73 1e                	jae    8034b1 <free+0xa9>
  803493:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803496:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803499:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80349c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8034a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8034a6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8034ad:	75 dc                	jne    80348b <free+0x83>
  8034af:	eb 01                	jmp    8034b2 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8034b1:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8034b2:	83 ec 08             	sub    $0x8,%esp
  8034b5:	ff 75 e0             	pushl  -0x20(%ebp)
  8034b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8034bb:	e8 ff fb ff ff       	call   8030bf <uaddgap>
  8034c0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8034c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034c6:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8034cd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8034d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034d3:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8034da:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8034dd:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8034e4:	74 55                	je     80353b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8034e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034e9:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8034f0:	c1 e8 0c             	shr    $0xc,%eax
  8034f3:	89 c2                	mov    %eax,%edx
  8034f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034f8:	01 d0                	add    %edx,%eax
  8034fa:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8034fd:	75 3c                	jne    80353b <free+0x133>
			usz[cur] += usz[nxt];
  8034ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803502:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803509:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80350c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803513:	01 c2                	add    %eax,%edx
  803515:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803518:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  80351f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803522:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803529:	00 00 00 00 
			uremgap(nxt);
  80352d:	83 ec 0c             	sub    $0xc,%esp
  803530:	ff 75 dc             	pushl  -0x24(%ebp)
  803533:	e8 eb fa ff ff       	call   803023 <uremgap>
  803538:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80353b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803542:	74 5b                	je     80359f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803544:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803547:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80354e:	c1 e8 0c             	shr    $0xc,%eax
  803551:	89 c2                	mov    %eax,%edx
  803553:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803556:	01 d0                	add    %edx,%eax
  803558:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80355b:	75 42                	jne    80359f <free+0x197>
			usz[prv] += usz[cur];
  80355d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803560:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803567:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80356a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803571:	01 c2                	add    %eax,%edx
  803573:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803576:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  80357d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803580:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803587:	00 00 00 00 
			uremgap(cur);
  80358b:	83 ec 0c             	sub    $0xc,%esp
  80358e:	ff 75 e0             	pushl  -0x20(%ebp)
  803591:	e8 8d fa ff ff       	call   803023 <uremgap>
  803596:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803599:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80359c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80359f:	83 ec 08             	sub    $0x8,%esp
  8035a2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8035a5:	ff 75 ec             	pushl  -0x14(%ebp)
  8035a8:	e8 1c 07 00 00       	call   803cc9 <sys_free_user_mem>
  8035ad:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8035b0:	eb 5c                	jmp    80360e <free+0x206>
		uint32 tmp = ULastGap;
  8035b2:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8035b7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8035ba:	83 ec 0c             	sub    $0xc,%esp
  8035bd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035c0:	e8 4e fa ff ff       	call   803013 <ugetaddr>
  8035c5:	83 c4 10             	add    $0x10,%esp
  8035c8:	89 c2                	mov    %eax,%edx
  8035ca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035cd:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8035d4:	01 c2                	add    %eax,%edx
  8035d6:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8035db:	39 c2                	cmp    %eax,%edx
  8035dd:	75 40                	jne    80361f <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8035df:	83 ec 0c             	sub    $0xc,%esp
  8035e2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035e5:	e8 29 fa ff ff       	call   803013 <ugetaddr>
  8035ea:	83 c4 10             	add    $0x10,%esp
  8035ed:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8035f2:	83 ec 0c             	sub    $0xc,%esp
  8035f5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035f8:	e8 26 fa ff ff       	call   803023 <uremgap>
  8035fd:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803600:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803603:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80360a:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80360e:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803613:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803618:	75 98                	jne    8035b2 <free+0x1aa>
  80361a:	eb 04                	jmp    803620 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80361c:	90                   	nop
  80361d:	eb 01                	jmp    803620 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80361f:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803620:	c9                   	leave  
  803621:	c3                   	ret    

00803622 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803622:	55                   	push   %ebp
  803623:	89 e5                	mov    %esp,%ebp
  803625:	83 ec 38             	sub    $0x38,%esp
  803628:	8b 45 10             	mov    0x10(%ebp),%eax
  80362b:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80362e:	e8 82 f9 ff ff       	call   802fb5 <uheap_init>
	if (size == 0) return NULL ;
  803633:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803637:	75 0a                	jne    803643 <smalloc+0x21>
  803639:	b8 00 00 00 00       	mov    $0x0,%eax
  80363e:	e9 87 00 00 00       	jmp    8036ca <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803643:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80364a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80364d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803650:	01 d0                	add    %edx,%eax
  803652:	48                   	dec    %eax
  803653:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803656:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803659:	ba 00 00 00 00       	mov    $0x0,%edx
  80365e:	f7 75 f4             	divl   -0xc(%ebp)
  803661:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803664:	29 d0                	sub    %edx,%eax
  803666:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803669:	83 ec 0c             	sub    $0xc,%esp
  80366c:	ff 75 ec             	pushl  -0x14(%ebp)
  80366f:	e8 4e fb ff ff       	call   8031c2 <malloc>
  803674:	83 c4 10             	add    $0x10,%esp
  803677:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80367a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80367e:	75 07                	jne    803687 <smalloc+0x65>
  803680:	b8 00 00 00 00       	mov    $0x0,%eax
  803685:	eb 43                	jmp    8036ca <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803687:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80368b:	ff 75 e8             	pushl  -0x18(%ebp)
  80368e:	50                   	push   %eax
  80368f:	ff 75 0c             	pushl  0xc(%ebp)
  803692:	ff 75 08             	pushl  0x8(%ebp)
  803695:	e8 eb 02 00 00       	call   803985 <sys_create_shared_object>
  80369a:	83 c4 10             	add    $0x10,%esp
  80369d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8036a0:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8036a4:	74 0c                	je     8036b2 <smalloc+0x90>
  8036a6:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8036aa:	74 06                	je     8036b2 <smalloc+0x90>
  8036ac:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8036b0:	75 15                	jne    8036c7 <smalloc+0xa5>
		free(va);
  8036b2:	83 ec 0c             	sub    $0xc,%esp
  8036b5:	ff 75 e8             	pushl  -0x18(%ebp)
  8036b8:	e8 4b fd ff ff       	call   803408 <free>
  8036bd:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8036c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8036c5:	eb 03                	jmp    8036ca <smalloc+0xa8>
	}
	return va;
  8036c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8036ca:	c9                   	leave  
  8036cb:	c3                   	ret    

008036cc <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8036cc:	55                   	push   %ebp
  8036cd:	89 e5                	mov    %esp,%ebp
  8036cf:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8036d2:	e8 de f8 ff ff       	call   802fb5 <uheap_init>
	//==============================================================
	int size = 0;
  8036d7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8036de:	8b 45 08             	mov    0x8(%ebp),%eax
  8036e1:	83 ec 04             	sub    $0x4,%esp
  8036e4:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8036e7:	52                   	push   %edx
  8036e8:	ff 75 0c             	pushl  0xc(%ebp)
  8036eb:	50                   	push   %eax
  8036ec:	e8 be 02 00 00       	call   8039af <sys_get_share_info>
  8036f1:	83 c4 10             	add    $0x10,%esp
  8036f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8036f7:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8036fb:	75 07                	jne    803704 <sget+0x38>
  8036fd:	b8 00 00 00 00       	mov    $0x0,%eax
  803702:	eb 6b                	jmp    80376f <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  803704:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80370b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80370e:	89 c2                	mov    %eax,%edx
  803710:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803713:	01 d0                	add    %edx,%eax
  803715:	48                   	dec    %eax
  803716:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803719:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80371c:	ba 00 00 00 00       	mov    $0x0,%edx
  803721:	f7 75 f0             	divl   -0x10(%ebp)
  803724:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803727:	29 d0                	sub    %edx,%eax
  803729:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80372c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80372f:	83 ec 0c             	sub    $0xc,%esp
  803732:	50                   	push   %eax
  803733:	e8 8a fa ff ff       	call   8031c2 <malloc>
  803738:	83 c4 10             	add    $0x10,%esp
  80373b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80373e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803742:	75 07                	jne    80374b <sget+0x7f>
  803744:	b8 00 00 00 00       	mov    $0x0,%eax
  803749:	eb 24                	jmp    80376f <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80374b:	83 ec 08             	sub    $0x8,%esp
  80374e:	ff 75 e8             	pushl  -0x18(%ebp)
  803751:	ff 75 f4             	pushl  -0xc(%ebp)
  803754:	e8 74 02 00 00       	call   8039cd <sys_get_shared_object>
  803759:	83 c4 10             	add    $0x10,%esp
  80375c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80375f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803763:	75 05                	jne    80376a <sget+0x9e>
  803765:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803768:	eb 05                	jmp    80376f <sget+0xa3>
	else return NULL;
  80376a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80376f:	c9                   	leave  
  803770:	c3                   	ret    

00803771 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803771:	55                   	push   %ebp
  803772:	89 e5                	mov    %esp,%ebp
  803774:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803777:	83 ec 04             	sub    $0x4,%esp
  80377a:	68 88 5c 80 00       	push   $0x805c88
  80377f:	68 0b 01 00 00       	push   $0x10b
  803784:	68 ac 5c 80 00       	push   $0x805cac
  803789:	e8 74 e6 ff ff       	call   801e02 <_panic>

0080378e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80378e:	55                   	push   %ebp
  80378f:	89 e5                	mov    %esp,%ebp
  803791:	57                   	push   %edi
  803792:	56                   	push   %esi
  803793:	53                   	push   %ebx
  803794:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803797:	8b 45 08             	mov    0x8(%ebp),%eax
  80379a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80379d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8037a0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8037a3:	8b 7d 18             	mov    0x18(%ebp),%edi
  8037a6:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8037a9:	cd 30                	int    $0x30
  8037ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8037ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8037b1:	83 c4 10             	add    $0x10,%esp
  8037b4:	5b                   	pop    %ebx
  8037b5:	5e                   	pop    %esi
  8037b6:	5f                   	pop    %edi
  8037b7:	5d                   	pop    %ebp
  8037b8:	c3                   	ret    

008037b9 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8037b9:	55                   	push   %ebp
  8037ba:	89 e5                	mov    %esp,%ebp
  8037bc:	83 ec 04             	sub    $0x4,%esp
  8037bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8037c2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8037c5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8037c8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8037cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8037cf:	6a 00                	push   $0x0
  8037d1:	51                   	push   %ecx
  8037d2:	52                   	push   %edx
  8037d3:	ff 75 0c             	pushl  0xc(%ebp)
  8037d6:	50                   	push   %eax
  8037d7:	6a 00                	push   $0x0
  8037d9:	e8 b0 ff ff ff       	call   80378e <syscall>
  8037de:	83 c4 18             	add    $0x18,%esp
}
  8037e1:	90                   	nop
  8037e2:	c9                   	leave  
  8037e3:	c3                   	ret    

008037e4 <sys_cgetc>:

int
sys_cgetc(void)
{
  8037e4:	55                   	push   %ebp
  8037e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8037e7:	6a 00                	push   $0x0
  8037e9:	6a 00                	push   $0x0
  8037eb:	6a 00                	push   $0x0
  8037ed:	6a 00                	push   $0x0
  8037ef:	6a 00                	push   $0x0
  8037f1:	6a 02                	push   $0x2
  8037f3:	e8 96 ff ff ff       	call   80378e <syscall>
  8037f8:	83 c4 18             	add    $0x18,%esp
}
  8037fb:	c9                   	leave  
  8037fc:	c3                   	ret    

008037fd <sys_lock_cons>:

void sys_lock_cons(void)
{
  8037fd:	55                   	push   %ebp
  8037fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803800:	6a 00                	push   $0x0
  803802:	6a 00                	push   $0x0
  803804:	6a 00                	push   $0x0
  803806:	6a 00                	push   $0x0
  803808:	6a 00                	push   $0x0
  80380a:	6a 03                	push   $0x3
  80380c:	e8 7d ff ff ff       	call   80378e <syscall>
  803811:	83 c4 18             	add    $0x18,%esp
}
  803814:	90                   	nop
  803815:	c9                   	leave  
  803816:	c3                   	ret    

00803817 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803817:	55                   	push   %ebp
  803818:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80381a:	6a 00                	push   $0x0
  80381c:	6a 00                	push   $0x0
  80381e:	6a 00                	push   $0x0
  803820:	6a 00                	push   $0x0
  803822:	6a 00                	push   $0x0
  803824:	6a 04                	push   $0x4
  803826:	e8 63 ff ff ff       	call   80378e <syscall>
  80382b:	83 c4 18             	add    $0x18,%esp
}
  80382e:	90                   	nop
  80382f:	c9                   	leave  
  803830:	c3                   	ret    

00803831 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803831:	55                   	push   %ebp
  803832:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803834:	8b 55 0c             	mov    0xc(%ebp),%edx
  803837:	8b 45 08             	mov    0x8(%ebp),%eax
  80383a:	6a 00                	push   $0x0
  80383c:	6a 00                	push   $0x0
  80383e:	6a 00                	push   $0x0
  803840:	52                   	push   %edx
  803841:	50                   	push   %eax
  803842:	6a 08                	push   $0x8
  803844:	e8 45 ff ff ff       	call   80378e <syscall>
  803849:	83 c4 18             	add    $0x18,%esp
}
  80384c:	c9                   	leave  
  80384d:	c3                   	ret    

0080384e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80384e:	55                   	push   %ebp
  80384f:	89 e5                	mov    %esp,%ebp
  803851:	56                   	push   %esi
  803852:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803853:	8b 75 18             	mov    0x18(%ebp),%esi
  803856:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803859:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80385c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80385f:	8b 45 08             	mov    0x8(%ebp),%eax
  803862:	56                   	push   %esi
  803863:	53                   	push   %ebx
  803864:	51                   	push   %ecx
  803865:	52                   	push   %edx
  803866:	50                   	push   %eax
  803867:	6a 09                	push   $0x9
  803869:	e8 20 ff ff ff       	call   80378e <syscall>
  80386e:	83 c4 18             	add    $0x18,%esp
}
  803871:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803874:	5b                   	pop    %ebx
  803875:	5e                   	pop    %esi
  803876:	5d                   	pop    %ebp
  803877:	c3                   	ret    

00803878 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803878:	55                   	push   %ebp
  803879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80387b:	6a 00                	push   $0x0
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	ff 75 08             	pushl  0x8(%ebp)
  803886:	6a 0a                	push   $0xa
  803888:	e8 01 ff ff ff       	call   80378e <syscall>
  80388d:	83 c4 18             	add    $0x18,%esp
}
  803890:	c9                   	leave  
  803891:	c3                   	ret    

00803892 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803892:	55                   	push   %ebp
  803893:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803895:	6a 00                	push   $0x0
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	ff 75 0c             	pushl  0xc(%ebp)
  80389e:	ff 75 08             	pushl  0x8(%ebp)
  8038a1:	6a 0b                	push   $0xb
  8038a3:	e8 e6 fe ff ff       	call   80378e <syscall>
  8038a8:	83 c4 18             	add    $0x18,%esp
}
  8038ab:	c9                   	leave  
  8038ac:	c3                   	ret    

008038ad <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8038ad:	55                   	push   %ebp
  8038ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8038b0:	6a 00                	push   $0x0
  8038b2:	6a 00                	push   $0x0
  8038b4:	6a 00                	push   $0x0
  8038b6:	6a 00                	push   $0x0
  8038b8:	6a 00                	push   $0x0
  8038ba:	6a 0c                	push   $0xc
  8038bc:	e8 cd fe ff ff       	call   80378e <syscall>
  8038c1:	83 c4 18             	add    $0x18,%esp
}
  8038c4:	c9                   	leave  
  8038c5:	c3                   	ret    

008038c6 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8038c6:	55                   	push   %ebp
  8038c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8038c9:	6a 00                	push   $0x0
  8038cb:	6a 00                	push   $0x0
  8038cd:	6a 00                	push   $0x0
  8038cf:	6a 00                	push   $0x0
  8038d1:	6a 00                	push   $0x0
  8038d3:	6a 0d                	push   $0xd
  8038d5:	e8 b4 fe ff ff       	call   80378e <syscall>
  8038da:	83 c4 18             	add    $0x18,%esp
}
  8038dd:	c9                   	leave  
  8038de:	c3                   	ret    

008038df <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8038df:	55                   	push   %ebp
  8038e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8038e2:	6a 00                	push   $0x0
  8038e4:	6a 00                	push   $0x0
  8038e6:	6a 00                	push   $0x0
  8038e8:	6a 00                	push   $0x0
  8038ea:	6a 00                	push   $0x0
  8038ec:	6a 0e                	push   $0xe
  8038ee:	e8 9b fe ff ff       	call   80378e <syscall>
  8038f3:	83 c4 18             	add    $0x18,%esp
}
  8038f6:	c9                   	leave  
  8038f7:	c3                   	ret    

008038f8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8038f8:	55                   	push   %ebp
  8038f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8038fb:	6a 00                	push   $0x0
  8038fd:	6a 00                	push   $0x0
  8038ff:	6a 00                	push   $0x0
  803901:	6a 00                	push   $0x0
  803903:	6a 00                	push   $0x0
  803905:	6a 0f                	push   $0xf
  803907:	e8 82 fe ff ff       	call   80378e <syscall>
  80390c:	83 c4 18             	add    $0x18,%esp
}
  80390f:	c9                   	leave  
  803910:	c3                   	ret    

00803911 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803911:	55                   	push   %ebp
  803912:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803914:	6a 00                	push   $0x0
  803916:	6a 00                	push   $0x0
  803918:	6a 00                	push   $0x0
  80391a:	6a 00                	push   $0x0
  80391c:	ff 75 08             	pushl  0x8(%ebp)
  80391f:	6a 10                	push   $0x10
  803921:	e8 68 fe ff ff       	call   80378e <syscall>
  803926:	83 c4 18             	add    $0x18,%esp
}
  803929:	c9                   	leave  
  80392a:	c3                   	ret    

0080392b <sys_scarce_memory>:

void sys_scarce_memory()
{
  80392b:	55                   	push   %ebp
  80392c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80392e:	6a 00                	push   $0x0
  803930:	6a 00                	push   $0x0
  803932:	6a 00                	push   $0x0
  803934:	6a 00                	push   $0x0
  803936:	6a 00                	push   $0x0
  803938:	6a 11                	push   $0x11
  80393a:	e8 4f fe ff ff       	call   80378e <syscall>
  80393f:	83 c4 18             	add    $0x18,%esp
}
  803942:	90                   	nop
  803943:	c9                   	leave  
  803944:	c3                   	ret    

00803945 <sys_cputc>:

void
sys_cputc(const char c)
{
  803945:	55                   	push   %ebp
  803946:	89 e5                	mov    %esp,%ebp
  803948:	83 ec 04             	sub    $0x4,%esp
  80394b:	8b 45 08             	mov    0x8(%ebp),%eax
  80394e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803951:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803955:	6a 00                	push   $0x0
  803957:	6a 00                	push   $0x0
  803959:	6a 00                	push   $0x0
  80395b:	6a 00                	push   $0x0
  80395d:	50                   	push   %eax
  80395e:	6a 01                	push   $0x1
  803960:	e8 29 fe ff ff       	call   80378e <syscall>
  803965:	83 c4 18             	add    $0x18,%esp
}
  803968:	90                   	nop
  803969:	c9                   	leave  
  80396a:	c3                   	ret    

0080396b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80396b:	55                   	push   %ebp
  80396c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80396e:	6a 00                	push   $0x0
  803970:	6a 00                	push   $0x0
  803972:	6a 00                	push   $0x0
  803974:	6a 00                	push   $0x0
  803976:	6a 00                	push   $0x0
  803978:	6a 14                	push   $0x14
  80397a:	e8 0f fe ff ff       	call   80378e <syscall>
  80397f:	83 c4 18             	add    $0x18,%esp
}
  803982:	90                   	nop
  803983:	c9                   	leave  
  803984:	c3                   	ret    

00803985 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803985:	55                   	push   %ebp
  803986:	89 e5                	mov    %esp,%ebp
  803988:	83 ec 04             	sub    $0x4,%esp
  80398b:	8b 45 10             	mov    0x10(%ebp),%eax
  80398e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803991:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803994:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803998:	8b 45 08             	mov    0x8(%ebp),%eax
  80399b:	6a 00                	push   $0x0
  80399d:	51                   	push   %ecx
  80399e:	52                   	push   %edx
  80399f:	ff 75 0c             	pushl  0xc(%ebp)
  8039a2:	50                   	push   %eax
  8039a3:	6a 15                	push   $0x15
  8039a5:	e8 e4 fd ff ff       	call   80378e <syscall>
  8039aa:	83 c4 18             	add    $0x18,%esp
}
  8039ad:	c9                   	leave  
  8039ae:	c3                   	ret    

008039af <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8039af:	55                   	push   %ebp
  8039b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8039b2:	8b 55 10             	mov    0x10(%ebp),%edx
  8039b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8039b8:	6a 00                	push   $0x0
  8039ba:	6a 00                	push   $0x0
  8039bc:	52                   	push   %edx
  8039bd:	50                   	push   %eax
  8039be:	ff 75 08             	pushl  0x8(%ebp)
  8039c1:	6a 16                	push   $0x16
  8039c3:	e8 c6 fd ff ff       	call   80378e <syscall>
  8039c8:	83 c4 18             	add    $0x18,%esp
}
  8039cb:	c9                   	leave  
  8039cc:	c3                   	ret    

008039cd <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8039cd:	55                   	push   %ebp
  8039ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d6:	6a 00                	push   $0x0
  8039d8:	6a 00                	push   $0x0
  8039da:	6a 00                	push   $0x0
  8039dc:	52                   	push   %edx
  8039dd:	50                   	push   %eax
  8039de:	6a 17                	push   $0x17
  8039e0:	e8 a9 fd ff ff       	call   80378e <syscall>
  8039e5:	83 c4 18             	add    $0x18,%esp
}
  8039e8:	c9                   	leave  
  8039e9:	c3                   	ret    

008039ea <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8039ea:	55                   	push   %ebp
  8039eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f3:	6a 00                	push   $0x0
  8039f5:	6a 00                	push   $0x0
  8039f7:	6a 00                	push   $0x0
  8039f9:	52                   	push   %edx
  8039fa:	50                   	push   %eax
  8039fb:	6a 18                	push   $0x18
  8039fd:	e8 8c fd ff ff       	call   80378e <syscall>
  803a02:	83 c4 18             	add    $0x18,%esp
}
  803a05:	c9                   	leave  
  803a06:	c3                   	ret    

00803a07 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803a07:	55                   	push   %ebp
  803a08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  803a0d:	6a 00                	push   $0x0
  803a0f:	ff 75 14             	pushl  0x14(%ebp)
  803a12:	ff 75 10             	pushl  0x10(%ebp)
  803a15:	ff 75 0c             	pushl  0xc(%ebp)
  803a18:	50                   	push   %eax
  803a19:	6a 19                	push   $0x19
  803a1b:	e8 6e fd ff ff       	call   80378e <syscall>
  803a20:	83 c4 18             	add    $0x18,%esp
}
  803a23:	c9                   	leave  
  803a24:	c3                   	ret    

00803a25 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803a25:	55                   	push   %ebp
  803a26:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803a28:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2b:	6a 00                	push   $0x0
  803a2d:	6a 00                	push   $0x0
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	50                   	push   %eax
  803a34:	6a 1a                	push   $0x1a
  803a36:	e8 53 fd ff ff       	call   80378e <syscall>
  803a3b:	83 c4 18             	add    $0x18,%esp
}
  803a3e:	90                   	nop
  803a3f:	c9                   	leave  
  803a40:	c3                   	ret    

00803a41 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803a41:	55                   	push   %ebp
  803a42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803a44:	8b 45 08             	mov    0x8(%ebp),%eax
  803a47:	6a 00                	push   $0x0
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	50                   	push   %eax
  803a50:	6a 1b                	push   $0x1b
  803a52:	e8 37 fd ff ff       	call   80378e <syscall>
  803a57:	83 c4 18             	add    $0x18,%esp
}
  803a5a:	c9                   	leave  
  803a5b:	c3                   	ret    

00803a5c <sys_getenvid>:

int32 sys_getenvid(void)
{
  803a5c:	55                   	push   %ebp
  803a5d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803a5f:	6a 00                	push   $0x0
  803a61:	6a 00                	push   $0x0
  803a63:	6a 00                	push   $0x0
  803a65:	6a 00                	push   $0x0
  803a67:	6a 00                	push   $0x0
  803a69:	6a 05                	push   $0x5
  803a6b:	e8 1e fd ff ff       	call   80378e <syscall>
  803a70:	83 c4 18             	add    $0x18,%esp
}
  803a73:	c9                   	leave  
  803a74:	c3                   	ret    

00803a75 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803a75:	55                   	push   %ebp
  803a76:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803a78:	6a 00                	push   $0x0
  803a7a:	6a 00                	push   $0x0
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 00                	push   $0x0
  803a82:	6a 06                	push   $0x6
  803a84:	e8 05 fd ff ff       	call   80378e <syscall>
  803a89:	83 c4 18             	add    $0x18,%esp
}
  803a8c:	c9                   	leave  
  803a8d:	c3                   	ret    

00803a8e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803a8e:	55                   	push   %ebp
  803a8f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803a91:	6a 00                	push   $0x0
  803a93:	6a 00                	push   $0x0
  803a95:	6a 00                	push   $0x0
  803a97:	6a 00                	push   $0x0
  803a99:	6a 00                	push   $0x0
  803a9b:	6a 07                	push   $0x7
  803a9d:	e8 ec fc ff ff       	call   80378e <syscall>
  803aa2:	83 c4 18             	add    $0x18,%esp
}
  803aa5:	c9                   	leave  
  803aa6:	c3                   	ret    

00803aa7 <sys_exit_env>:


void sys_exit_env(void)
{
  803aa7:	55                   	push   %ebp
  803aa8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803aaa:	6a 00                	push   $0x0
  803aac:	6a 00                	push   $0x0
  803aae:	6a 00                	push   $0x0
  803ab0:	6a 00                	push   $0x0
  803ab2:	6a 00                	push   $0x0
  803ab4:	6a 1c                	push   $0x1c
  803ab6:	e8 d3 fc ff ff       	call   80378e <syscall>
  803abb:	83 c4 18             	add    $0x18,%esp
}
  803abe:	90                   	nop
  803abf:	c9                   	leave  
  803ac0:	c3                   	ret    

00803ac1 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803ac1:	55                   	push   %ebp
  803ac2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803ac4:	6a 00                	push   $0x0
  803ac6:	6a 00                	push   $0x0
  803ac8:	ff 75 10             	pushl  0x10(%ebp)
  803acb:	ff 75 0c             	pushl  0xc(%ebp)
  803ace:	ff 75 08             	pushl  0x8(%ebp)
  803ad1:	6a 13                	push   $0x13
  803ad3:	e8 b6 fc ff ff       	call   80378e <syscall>
  803ad8:	83 c4 18             	add    $0x18,%esp
	return ;
  803adb:	90                   	nop
}
  803adc:	c9                   	leave  
  803add:	c3                   	ret    

00803ade <sys_rcr2>:
uint32 sys_rcr2()
{
  803ade:	55                   	push   %ebp
  803adf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803ae1:	6a 00                	push   $0x0
  803ae3:	6a 00                	push   $0x0
  803ae5:	6a 00                	push   $0x0
  803ae7:	6a 00                	push   $0x0
  803ae9:	6a 00                	push   $0x0
  803aeb:	6a 1e                	push   $0x1e
  803aed:	e8 9c fc ff ff       	call   80378e <syscall>
  803af2:	83 c4 18             	add    $0x18,%esp
}
  803af5:	c9                   	leave  
  803af6:	c3                   	ret    

00803af7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803af7:	55                   	push   %ebp
  803af8:	89 e5                	mov    %esp,%ebp
  803afa:	83 ec 04             	sub    $0x4,%esp
  803afd:	8b 45 08             	mov    0x8(%ebp),%eax
  803b00:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803b03:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803b07:	6a 00                	push   $0x0
  803b09:	6a 00                	push   $0x0
  803b0b:	6a 00                	push   $0x0
  803b0d:	6a 00                	push   $0x0
  803b0f:	50                   	push   %eax
  803b10:	6a 1f                	push   $0x1f
  803b12:	e8 77 fc ff ff       	call   80378e <syscall>
  803b17:	83 c4 18             	add    $0x18,%esp
	return ;
  803b1a:	90                   	nop
}
  803b1b:	c9                   	leave  
  803b1c:	c3                   	ret    

00803b1d <rsttst>:
void rsttst()
{
  803b1d:	55                   	push   %ebp
  803b1e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803b20:	6a 00                	push   $0x0
  803b22:	6a 00                	push   $0x0
  803b24:	6a 00                	push   $0x0
  803b26:	6a 00                	push   $0x0
  803b28:	6a 00                	push   $0x0
  803b2a:	6a 21                	push   $0x21
  803b2c:	e8 5d fc ff ff       	call   80378e <syscall>
  803b31:	83 c4 18             	add    $0x18,%esp
	return ;
  803b34:	90                   	nop
}
  803b35:	c9                   	leave  
  803b36:	c3                   	ret    

00803b37 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803b37:	55                   	push   %ebp
  803b38:	89 e5                	mov    %esp,%ebp
  803b3a:	83 ec 04             	sub    $0x4,%esp
  803b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  803b40:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803b43:	8b 55 18             	mov    0x18(%ebp),%edx
  803b46:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b4a:	52                   	push   %edx
  803b4b:	50                   	push   %eax
  803b4c:	ff 75 10             	pushl  0x10(%ebp)
  803b4f:	ff 75 0c             	pushl  0xc(%ebp)
  803b52:	ff 75 08             	pushl  0x8(%ebp)
  803b55:	6a 20                	push   $0x20
  803b57:	e8 32 fc ff ff       	call   80378e <syscall>
  803b5c:	83 c4 18             	add    $0x18,%esp
	return ;
  803b5f:	90                   	nop
}
  803b60:	c9                   	leave  
  803b61:	c3                   	ret    

00803b62 <chktst>:
void chktst(uint32 n)
{
  803b62:	55                   	push   %ebp
  803b63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803b65:	6a 00                	push   $0x0
  803b67:	6a 00                	push   $0x0
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 00                	push   $0x0
  803b6d:	ff 75 08             	pushl  0x8(%ebp)
  803b70:	6a 22                	push   $0x22
  803b72:	e8 17 fc ff ff       	call   80378e <syscall>
  803b77:	83 c4 18             	add    $0x18,%esp
	return ;
  803b7a:	90                   	nop
}
  803b7b:	c9                   	leave  
  803b7c:	c3                   	ret    

00803b7d <inctst>:

void inctst()
{
  803b7d:	55                   	push   %ebp
  803b7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803b80:	6a 00                	push   $0x0
  803b82:	6a 00                	push   $0x0
  803b84:	6a 00                	push   $0x0
  803b86:	6a 00                	push   $0x0
  803b88:	6a 00                	push   $0x0
  803b8a:	6a 23                	push   $0x23
  803b8c:	e8 fd fb ff ff       	call   80378e <syscall>
  803b91:	83 c4 18             	add    $0x18,%esp
	return ;
  803b94:	90                   	nop
}
  803b95:	c9                   	leave  
  803b96:	c3                   	ret    

00803b97 <gettst>:
uint32 gettst()
{
  803b97:	55                   	push   %ebp
  803b98:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803b9a:	6a 00                	push   $0x0
  803b9c:	6a 00                	push   $0x0
  803b9e:	6a 00                	push   $0x0
  803ba0:	6a 00                	push   $0x0
  803ba2:	6a 00                	push   $0x0
  803ba4:	6a 24                	push   $0x24
  803ba6:	e8 e3 fb ff ff       	call   80378e <syscall>
  803bab:	83 c4 18             	add    $0x18,%esp
}
  803bae:	c9                   	leave  
  803baf:	c3                   	ret    

00803bb0 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803bb0:	55                   	push   %ebp
  803bb1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803bb3:	6a 00                	push   $0x0
  803bb5:	6a 00                	push   $0x0
  803bb7:	6a 00                	push   $0x0
  803bb9:	6a 00                	push   $0x0
  803bbb:	6a 00                	push   $0x0
  803bbd:	6a 25                	push   $0x25
  803bbf:	e8 ca fb ff ff       	call   80378e <syscall>
  803bc4:	83 c4 18             	add    $0x18,%esp
  803bc7:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803bcc:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803bd1:	c9                   	leave  
  803bd2:	c3                   	ret    

00803bd3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803bd3:	55                   	push   %ebp
  803bd4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803bd6:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd9:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803bde:	6a 00                	push   $0x0
  803be0:	6a 00                	push   $0x0
  803be2:	6a 00                	push   $0x0
  803be4:	6a 00                	push   $0x0
  803be6:	ff 75 08             	pushl  0x8(%ebp)
  803be9:	6a 26                	push   $0x26
  803beb:	e8 9e fb ff ff       	call   80378e <syscall>
  803bf0:	83 c4 18             	add    $0x18,%esp
	return ;
  803bf3:	90                   	nop
}
  803bf4:	c9                   	leave  
  803bf5:	c3                   	ret    

00803bf6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803bf6:	55                   	push   %ebp
  803bf7:	89 e5                	mov    %esp,%ebp
  803bf9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803bfa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803bfd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c00:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c03:	8b 45 08             	mov    0x8(%ebp),%eax
  803c06:	6a 00                	push   $0x0
  803c08:	53                   	push   %ebx
  803c09:	51                   	push   %ecx
  803c0a:	52                   	push   %edx
  803c0b:	50                   	push   %eax
  803c0c:	6a 27                	push   $0x27
  803c0e:	e8 7b fb ff ff       	call   80378e <syscall>
  803c13:	83 c4 18             	add    $0x18,%esp
}
  803c16:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803c19:	c9                   	leave  
  803c1a:	c3                   	ret    

00803c1b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803c1b:	55                   	push   %ebp
  803c1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803c1e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c21:	8b 45 08             	mov    0x8(%ebp),%eax
  803c24:	6a 00                	push   $0x0
  803c26:	6a 00                	push   $0x0
  803c28:	6a 00                	push   $0x0
  803c2a:	52                   	push   %edx
  803c2b:	50                   	push   %eax
  803c2c:	6a 28                	push   $0x28
  803c2e:	e8 5b fb ff ff       	call   80378e <syscall>
  803c33:	83 c4 18             	add    $0x18,%esp
}
  803c36:	c9                   	leave  
  803c37:	c3                   	ret    

00803c38 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803c38:	55                   	push   %ebp
  803c39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803c3b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c41:	8b 45 08             	mov    0x8(%ebp),%eax
  803c44:	6a 00                	push   $0x0
  803c46:	51                   	push   %ecx
  803c47:	ff 75 10             	pushl  0x10(%ebp)
  803c4a:	52                   	push   %edx
  803c4b:	50                   	push   %eax
  803c4c:	6a 29                	push   $0x29
  803c4e:	e8 3b fb ff ff       	call   80378e <syscall>
  803c53:	83 c4 18             	add    $0x18,%esp
}
  803c56:	c9                   	leave  
  803c57:	c3                   	ret    

00803c58 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803c58:	55                   	push   %ebp
  803c59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803c5b:	6a 00                	push   $0x0
  803c5d:	6a 00                	push   $0x0
  803c5f:	ff 75 10             	pushl  0x10(%ebp)
  803c62:	ff 75 0c             	pushl  0xc(%ebp)
  803c65:	ff 75 08             	pushl  0x8(%ebp)
  803c68:	6a 12                	push   $0x12
  803c6a:	e8 1f fb ff ff       	call   80378e <syscall>
  803c6f:	83 c4 18             	add    $0x18,%esp
	return ;
  803c72:	90                   	nop
}
  803c73:	c9                   	leave  
  803c74:	c3                   	ret    

00803c75 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803c75:	55                   	push   %ebp
  803c76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803c78:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c7b:	8b 45 08             	mov    0x8(%ebp),%eax
  803c7e:	6a 00                	push   $0x0
  803c80:	6a 00                	push   $0x0
  803c82:	6a 00                	push   $0x0
  803c84:	52                   	push   %edx
  803c85:	50                   	push   %eax
  803c86:	6a 2a                	push   $0x2a
  803c88:	e8 01 fb ff ff       	call   80378e <syscall>
  803c8d:	83 c4 18             	add    $0x18,%esp
	return;
  803c90:	90                   	nop
}
  803c91:	c9                   	leave  
  803c92:	c3                   	ret    

00803c93 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803c93:	55                   	push   %ebp
  803c94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803c96:	6a 00                	push   $0x0
  803c98:	6a 00                	push   $0x0
  803c9a:	6a 00                	push   $0x0
  803c9c:	6a 00                	push   $0x0
  803c9e:	6a 00                	push   $0x0
  803ca0:	6a 2b                	push   $0x2b
  803ca2:	e8 e7 fa ff ff       	call   80378e <syscall>
  803ca7:	83 c4 18             	add    $0x18,%esp
}
  803caa:	c9                   	leave  
  803cab:	c3                   	ret    

00803cac <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803cac:	55                   	push   %ebp
  803cad:	89 e5                	mov    %esp,%ebp
  803caf:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803cb2:	83 ec 04             	sub    $0x4,%esp
  803cb5:	68 b8 5c 80 00       	push   $0x805cb8
  803cba:	68 0a 01 00 00       	push   $0x10a
  803cbf:	68 c8 5c 80 00       	push   $0x805cc8
  803cc4:	e8 39 e1 ff ff       	call   801e02 <_panic>

00803cc9 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803cc9:	55                   	push   %ebp
  803cca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803ccc:	6a 00                	push   $0x0
  803cce:	6a 00                	push   $0x0
  803cd0:	6a 00                	push   $0x0
  803cd2:	ff 75 0c             	pushl  0xc(%ebp)
  803cd5:	ff 75 08             	pushl  0x8(%ebp)
  803cd8:	6a 33                	push   $0x33
  803cda:	e8 af fa ff ff       	call   80378e <syscall>
  803cdf:	83 c4 18             	add    $0x18,%esp
	return;
  803ce2:	90                   	nop
}
  803ce3:	c9                   	leave  
  803ce4:	c3                   	ret    

00803ce5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803ce5:	55                   	push   %ebp
  803ce6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803ce8:	6a 00                	push   $0x0
  803cea:	6a 00                	push   $0x0
  803cec:	6a 00                	push   $0x0
  803cee:	ff 75 0c             	pushl  0xc(%ebp)
  803cf1:	ff 75 08             	pushl  0x8(%ebp)
  803cf4:	6a 34                	push   $0x34
  803cf6:	e8 93 fa ff ff       	call   80378e <syscall>
  803cfb:	83 c4 18             	add    $0x18,%esp
	return ;
  803cfe:	90                   	nop
}
  803cff:	c9                   	leave  
  803d00:	c3                   	ret    

00803d01 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803d01:	55                   	push   %ebp
  803d02:	89 e5                	mov    %esp,%ebp
  803d04:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803d07:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803d0e:	eb 36                	jmp    803d46 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803d10:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d13:	c1 e0 04             	shl    $0x4,%eax
  803d16:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d1b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803d21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d24:	c1 e0 04             	shl    $0x4,%eax
  803d27:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803d2c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803d32:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d35:	c1 e0 04             	shl    $0x4,%eax
  803d38:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d3d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803d43:	ff 45 fc             	incl   -0x4(%ebp)
  803d46:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803d4a:	7e c4                	jle    803d10 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803d4c:	90                   	nop
  803d4d:	c9                   	leave  
  803d4e:	c3                   	ret    

00803d4f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803d4f:	55                   	push   %ebp
  803d50:	89 e5                	mov    %esp,%ebp
  803d52:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d55:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803d5c:	eb 24                	jmp    803d82 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803d5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d61:	c1 e0 04             	shl    $0x4,%eax
  803d64:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d69:	8b 00                	mov    (%eax),%eax
  803d6b:	83 ec 04             	sub    $0x4,%esp
  803d6e:	50                   	push   %eax
  803d6f:	ff 75 f4             	pushl  -0xc(%ebp)
  803d72:	68 d8 5c 80 00       	push   $0x805cd8
  803d77:	e8 54 e3 ff ff       	call   8020d0 <cprintf>
  803d7c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d7f:	ff 45 f4             	incl   -0xc(%ebp)
  803d82:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803d86:	7e d6                	jle    803d5e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803d88:	90                   	nop
  803d89:	c9                   	leave  
  803d8a:	c3                   	ret    

00803d8b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803d8b:	55                   	push   %ebp
  803d8c:	89 e5                	mov    %esp,%ebp
  803d8e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803d91:	8b 45 08             	mov    0x8(%ebp),%eax
  803d94:	83 e8 0a             	sub    $0xa,%eax
  803d97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803d9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d9d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803da0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803da3:	8a 00                	mov    (%eax),%al
  803da5:	0f b6 c0             	movzbl %al,%eax
  803da8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803dab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dae:	ba 01 00 00 00       	mov    $0x1,%edx
  803db3:	88 c1                	mov    %al,%cl
  803db5:	d3 e2                	shl    %cl,%edx
  803db7:	89 d0                	mov    %edx,%eax

}
  803db9:	c9                   	leave  
  803dba:	c3                   	ret    

00803dbb <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803dbb:	55                   	push   %ebp
  803dbc:	89 e5                	mov    %esp,%ebp
  803dbe:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803dc1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803dc5:	75 0a                	jne    803dd1 <alloc_block+0x16>
  803dc7:	b8 00 00 00 00       	mov    $0x0,%eax
  803dcc:	e9 9e 04 00 00       	jmp    80426f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  803dd4:	83 c0 0a             	add    $0xa,%eax
  803dd7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803dda:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803de1:	eb 1e                	jmp    803e01 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803de6:	ba 01 00 00 00       	mov    $0x1,%edx
  803deb:	88 c1                	mov    %al,%cl
  803ded:	d3 e2                	shl    %cl,%edx
  803def:	89 d0                	mov    %edx,%eax
  803df1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803df4:	72 08                	jb     803dfe <alloc_block+0x43>
			level=i;
  803df6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803df9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803dfc:	eb 09                	jmp    803e07 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803dfe:	ff 45 f0             	incl   -0x10(%ebp)
  803e01:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803e05:	7e dc                	jle    803de3 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803e07:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803e0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e11:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803e14:	eb 23                	jmp    803e39 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803e16:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e19:	c1 e0 04             	shl    $0x4,%eax
  803e1c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e21:	8b 00                	mov    (%eax),%eax
  803e23:	85 c0                	test   %eax,%eax
  803e25:	74 0f                	je     803e36 <alloc_block+0x7b>
			found = 1;
  803e27:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803e2e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e31:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803e34:	eb 09                	jmp    803e3f <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803e36:	ff 45 e4             	incl   -0x1c(%ebp)
  803e39:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803e3d:	7e d7                	jle    803e16 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803e3f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803e43:	0f 85 4e 03 00 00    	jne    804197 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803e49:	e8 f7 f2 ff ff       	call   803145 <create_buddy_space>
  803e4e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803e51:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803e55:	75 0a                	jne    803e61 <alloc_block+0xa6>
  803e57:	b8 00 00 00 00       	mov    $0x0,%eax
  803e5c:	e9 0e 04 00 00       	jmp    80426f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803e61:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e64:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803e67:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e6a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803e6d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803e70:	05 00 08 00 00       	add    $0x800,%eax
  803e75:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803e78:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803e7b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803e7e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e81:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803e85:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e88:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803e8b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e8e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803e92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803e95:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803e98:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803e9c:	75 14                	jne    803eb2 <alloc_block+0xf7>
  803e9e:	83 ec 04             	sub    $0x4,%esp
  803ea1:	68 e8 5c 80 00       	push   $0x805ce8
  803ea6:	6a 5a                	push   $0x5a
  803ea8:	68 0b 5d 80 00       	push   $0x805d0b
  803ead:	e8 50 df ff ff       	call   801e02 <_panic>
  803eb2:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803eb8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ebb:	89 50 02             	mov    %edx,0x2(%eax)
  803ebe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ec1:	8b 40 02             	mov    0x2(%eax),%eax
  803ec4:	85 c0                	test   %eax,%eax
  803ec6:	74 0d                	je     803ed5 <alloc_block+0x11a>
  803ec8:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803ecd:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803ed0:	89 50 06             	mov    %edx,0x6(%eax)
  803ed3:	eb 08                	jmp    803edd <alloc_block+0x122>
  803ed5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ed8:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803edd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ee0:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803ee5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ee8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803eef:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803ef4:	40                   	inc    %eax
  803ef5:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803efa:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803efe:	75 14                	jne    803f14 <alloc_block+0x159>
  803f00:	83 ec 04             	sub    $0x4,%esp
  803f03:	68 e8 5c 80 00       	push   $0x805ce8
  803f08:	6a 5b                	push   $0x5b
  803f0a:	68 0b 5d 80 00       	push   $0x805d0b
  803f0f:	e8 ee de ff ff       	call   801e02 <_panic>
  803f14:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803f1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f1d:	89 50 02             	mov    %edx,0x2(%eax)
  803f20:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f23:	8b 40 02             	mov    0x2(%eax),%eax
  803f26:	85 c0                	test   %eax,%eax
  803f28:	74 0d                	je     803f37 <alloc_block+0x17c>
  803f2a:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803f2f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803f32:	89 50 06             	mov    %edx,0x6(%eax)
  803f35:	eb 08                	jmp    803f3f <alloc_block+0x184>
  803f37:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f3a:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803f3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f42:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803f47:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f4a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f51:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803f56:	40                   	inc    %eax
  803f57:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803f5c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803f63:	e9 2f 02 00 00       	jmp    804197 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803f68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f6b:	c1 e0 04             	shl    $0x4,%eax
  803f6e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f73:	8b 00                	mov    (%eax),%eax
  803f75:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803f78:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f7c:	75 14                	jne    803f92 <alloc_block+0x1d7>
  803f7e:	83 ec 04             	sub    $0x4,%esp
  803f81:	68 23 5d 80 00       	push   $0x805d23
  803f86:	6a 62                	push   $0x62
  803f88:	68 0b 5d 80 00       	push   $0x805d0b
  803f8d:	e8 70 de ff ff       	call   801e02 <_panic>
  803f92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f95:	8b 40 02             	mov    0x2(%eax),%eax
  803f98:	85 c0                	test   %eax,%eax
  803f9a:	74 11                	je     803fad <alloc_block+0x1f2>
  803f9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f9f:	8b 40 02             	mov    0x2(%eax),%eax
  803fa2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fa5:	8b 52 06             	mov    0x6(%edx),%edx
  803fa8:	89 50 06             	mov    %edx,0x6(%eax)
  803fab:	eb 14                	jmp    803fc1 <alloc_block+0x206>
  803fad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fb0:	8b 40 06             	mov    0x6(%eax),%eax
  803fb3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803fb6:	c1 e2 04             	shl    $0x4,%edx
  803fb9:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803fbf:	89 02                	mov    %eax,(%edx)
  803fc1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fc4:	8b 40 06             	mov    0x6(%eax),%eax
  803fc7:	85 c0                	test   %eax,%eax
  803fc9:	74 11                	je     803fdc <alloc_block+0x221>
  803fcb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fce:	8b 40 06             	mov    0x6(%eax),%eax
  803fd1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fd4:	8b 52 02             	mov    0x2(%edx),%edx
  803fd7:	89 50 02             	mov    %edx,0x2(%eax)
  803fda:	eb 14                	jmp    803ff0 <alloc_block+0x235>
  803fdc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fdf:	8b 40 02             	mov    0x2(%eax),%eax
  803fe2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803fe5:	c1 e2 04             	shl    $0x4,%edx
  803fe8:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803fee:	89 02                	mov    %eax,(%edx)
  803ff0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ff3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803ffa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ffd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804004:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804007:	c1 e0 04             	shl    $0x4,%eax
  80400a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80400f:	8b 00                	mov    (%eax),%eax
  804011:	8d 50 ff             	lea    -0x1(%eax),%edx
  804014:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804017:	c1 e0 04             	shl    $0x4,%eax
  80401a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80401f:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  804021:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804024:	48                   	dec    %eax
  804025:	ba 01 00 00 00       	mov    $0x1,%edx
  80402a:	88 c1                	mov    %al,%cl
  80402c:	d3 e2                	shl    %cl,%edx
  80402e:	89 d0                	mov    %edx,%eax
  804030:	89 c2                	mov    %eax,%edx
  804032:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804035:	31 d0                	xor    %edx,%eax
  804037:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80403a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80403d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804040:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804043:	8d 50 ff             	lea    -0x1(%eax),%edx
  804046:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804049:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80404b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80404e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804052:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804055:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804059:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80405c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80405f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804062:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804064:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804068:	75 14                	jne    80407e <alloc_block+0x2c3>
  80406a:	83 ec 04             	sub    $0x4,%esp
  80406d:	68 e8 5c 80 00       	push   $0x805ce8
  804072:	6a 69                	push   $0x69
  804074:	68 0b 5d 80 00       	push   $0x805d0b
  804079:	e8 84 dd ff ff       	call   801e02 <_panic>
  80407e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804081:	48                   	dec    %eax
  804082:	c1 e0 04             	shl    $0x4,%eax
  804085:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80408a:	8b 10                	mov    (%eax),%edx
  80408c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80408f:	89 50 02             	mov    %edx,0x2(%eax)
  804092:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804095:	8b 40 02             	mov    0x2(%eax),%eax
  804098:	85 c0                	test   %eax,%eax
  80409a:	74 16                	je     8040b2 <alloc_block+0x2f7>
  80409c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80409f:	48                   	dec    %eax
  8040a0:	c1 e0 04             	shl    $0x4,%eax
  8040a3:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040a8:	8b 00                	mov    (%eax),%eax
  8040aa:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8040ad:	89 50 06             	mov    %edx,0x6(%eax)
  8040b0:	eb 12                	jmp    8040c4 <alloc_block+0x309>
  8040b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040b5:	48                   	dec    %eax
  8040b6:	c1 e0 04             	shl    $0x4,%eax
  8040b9:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8040bf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040c2:	89 02                	mov    %eax,(%edx)
  8040c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040c7:	48                   	dec    %eax
  8040c8:	c1 e0 04             	shl    $0x4,%eax
  8040cb:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  8040d1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040d4:	89 02                	mov    %eax,(%edx)
  8040d6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8040d9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040e3:	48                   	dec    %eax
  8040e4:	89 c2                	mov    %eax,%edx
  8040e6:	c1 e2 04             	shl    $0x4,%edx
  8040e9:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8040ef:	8b 12                	mov    (%edx),%edx
  8040f1:	42                   	inc    %edx
  8040f2:	c1 e0 04             	shl    $0x4,%eax
  8040f5:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040fa:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8040fc:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804100:	75 14                	jne    804116 <alloc_block+0x35b>
  804102:	83 ec 04             	sub    $0x4,%esp
  804105:	68 e8 5c 80 00       	push   $0x805ce8
  80410a:	6a 6a                	push   $0x6a
  80410c:	68 0b 5d 80 00       	push   $0x805d0b
  804111:	e8 ec dc ff ff       	call   801e02 <_panic>
  804116:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804119:	48                   	dec    %eax
  80411a:	c1 e0 04             	shl    $0x4,%eax
  80411d:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804122:	8b 10                	mov    (%eax),%edx
  804124:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804127:	89 50 02             	mov    %edx,0x2(%eax)
  80412a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80412d:	8b 40 02             	mov    0x2(%eax),%eax
  804130:	85 c0                	test   %eax,%eax
  804132:	74 16                	je     80414a <alloc_block+0x38f>
  804134:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804137:	48                   	dec    %eax
  804138:	c1 e0 04             	shl    $0x4,%eax
  80413b:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804140:	8b 00                	mov    (%eax),%eax
  804142:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804145:	89 50 06             	mov    %edx,0x6(%eax)
  804148:	eb 12                	jmp    80415c <alloc_block+0x3a1>
  80414a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80414d:	48                   	dec    %eax
  80414e:	c1 e0 04             	shl    $0x4,%eax
  804151:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804157:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80415a:	89 02                	mov    %eax,(%edx)
  80415c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80415f:	48                   	dec    %eax
  804160:	c1 e0 04             	shl    $0x4,%eax
  804163:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804169:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80416c:	89 02                	mov    %eax,(%edx)
  80416e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804171:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804178:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80417b:	48                   	dec    %eax
  80417c:	89 c2                	mov    %eax,%edx
  80417e:	c1 e2 04             	shl    $0x4,%edx
  804181:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804187:	8b 12                	mov    (%edx),%edx
  804189:	42                   	inc    %edx
  80418a:	c1 e0 04             	shl    $0x4,%eax
  80418d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804192:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804194:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804197:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80419a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80419d:	0f 87 c5 fd ff ff    	ja     803f68 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8041a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041a6:	c1 e0 04             	shl    $0x4,%eax
  8041a9:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041ae:	8b 00                	mov    (%eax),%eax
  8041b0:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8041b3:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8041b7:	75 14                	jne    8041cd <alloc_block+0x412>
  8041b9:	83 ec 04             	sub    $0x4,%esp
  8041bc:	68 23 5d 80 00       	push   $0x805d23
  8041c1:	6a 6e                	push   $0x6e
  8041c3:	68 0b 5d 80 00       	push   $0x805d0b
  8041c8:	e8 35 dc ff ff       	call   801e02 <_panic>
  8041cd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041d0:	8b 40 02             	mov    0x2(%eax),%eax
  8041d3:	85 c0                	test   %eax,%eax
  8041d5:	74 11                	je     8041e8 <alloc_block+0x42d>
  8041d7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041da:	8b 40 02             	mov    0x2(%eax),%eax
  8041dd:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8041e0:	8b 52 06             	mov    0x6(%edx),%edx
  8041e3:	89 50 06             	mov    %edx,0x6(%eax)
  8041e6:	eb 14                	jmp    8041fc <alloc_block+0x441>
  8041e8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041eb:	8b 40 06             	mov    0x6(%eax),%eax
  8041ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8041f1:	c1 e2 04             	shl    $0x4,%edx
  8041f4:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8041fa:	89 02                	mov    %eax,(%edx)
  8041fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8041ff:	8b 40 06             	mov    0x6(%eax),%eax
  804202:	85 c0                	test   %eax,%eax
  804204:	74 11                	je     804217 <alloc_block+0x45c>
  804206:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804209:	8b 40 06             	mov    0x6(%eax),%eax
  80420c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80420f:	8b 52 02             	mov    0x2(%edx),%edx
  804212:	89 50 02             	mov    %edx,0x2(%eax)
  804215:	eb 14                	jmp    80422b <alloc_block+0x470>
  804217:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80421a:	8b 40 02             	mov    0x2(%eax),%eax
  80421d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804220:	c1 e2 04             	shl    $0x4,%edx
  804223:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804229:	89 02                	mov    %eax,(%edx)
  80422b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80422e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804235:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804238:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80423f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804242:	c1 e0 04             	shl    $0x4,%eax
  804245:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80424a:	8b 00                	mov    (%eax),%eax
  80424c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80424f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804252:	c1 e0 04             	shl    $0x4,%eax
  804255:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80425a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80425c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80425f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804263:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804266:	83 c0 0a             	add    $0xa,%eax
  804269:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80426c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80426f:	c9                   	leave  
  804270:	c3                   	ret    

00804271 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804271:	55                   	push   %ebp
  804272:	89 e5                	mov    %esp,%ebp
  804274:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804277:	8b 45 08             	mov    0x8(%ebp),%eax
  80427a:	83 e8 0a             	sub    $0xa,%eax
  80427d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804280:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804283:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804286:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804289:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80428d:	e9 1a 01 00 00       	jmp    8043ac <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804292:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804295:	83 c0 0a             	add    $0xa,%eax
  804298:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80429b:	ff 75 ec             	pushl  -0x14(%ebp)
  80429e:	e8 e8 fa ff ff       	call   803d8b <get_block_size>
  8042a3:	83 c4 04             	add    $0x4,%esp
  8042a6:	33 45 f4             	xor    -0xc(%ebp),%eax
  8042a9:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8042ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8042b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042b5:	8a 40 01             	mov    0x1(%eax),%al
  8042b8:	3c 01                	cmp    $0x1,%al
  8042ba:	0f 85 f9 00 00 00    	jne    8043b9 <free_block+0x148>
  8042c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042c3:	8a 10                	mov    (%eax),%dl
  8042c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042c8:	8a 00                	mov    (%eax),%al
  8042ca:	38 c2                	cmp    %al,%dl
  8042cc:	0f 85 e7 00 00 00    	jne    8043b9 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8042d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042d5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042d8:	73 06                	jae    8042e0 <free_block+0x6f>
  8042da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8042e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8042e4:	75 17                	jne    8042fd <free_block+0x8c>
  8042e6:	83 ec 04             	sub    $0x4,%esp
  8042e9:	68 23 5d 80 00       	push   $0x805d23
  8042ee:	68 83 00 00 00       	push   $0x83
  8042f3:	68 0b 5d 80 00       	push   $0x805d0b
  8042f8:	e8 05 db ff ff       	call   801e02 <_panic>
  8042fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804300:	8b 40 02             	mov    0x2(%eax),%eax
  804303:	85 c0                	test   %eax,%eax
  804305:	74 11                	je     804318 <free_block+0xa7>
  804307:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80430a:	8b 40 02             	mov    0x2(%eax),%eax
  80430d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804310:	8b 52 06             	mov    0x6(%edx),%edx
  804313:	89 50 06             	mov    %edx,0x6(%eax)
  804316:	eb 19                	jmp    804331 <free_block+0xc0>
  804318:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80431b:	8a 00                	mov    (%eax),%al
  80431d:	0f b6 d0             	movzbl %al,%edx
  804320:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804323:	8b 40 06             	mov    0x6(%eax),%eax
  804326:	c1 e2 04             	shl    $0x4,%edx
  804329:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  80432f:	89 02                	mov    %eax,(%edx)
  804331:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804334:	8b 40 06             	mov    0x6(%eax),%eax
  804337:	85 c0                	test   %eax,%eax
  804339:	74 11                	je     80434c <free_block+0xdb>
  80433b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80433e:	8b 40 06             	mov    0x6(%eax),%eax
  804341:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804344:	8b 52 02             	mov    0x2(%edx),%edx
  804347:	89 50 02             	mov    %edx,0x2(%eax)
  80434a:	eb 19                	jmp    804365 <free_block+0xf4>
  80434c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80434f:	8a 00                	mov    (%eax),%al
  804351:	0f b6 d0             	movzbl %al,%edx
  804354:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804357:	8b 40 02             	mov    0x2(%eax),%eax
  80435a:	c1 e2 04             	shl    $0x4,%edx
  80435d:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804363:	89 02                	mov    %eax,(%edx)
  804365:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804368:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80436f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804372:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804379:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80437c:	8a 00                	mov    (%eax),%al
  80437e:	0f b6 c0             	movzbl %al,%eax
  804381:	89 c2                	mov    %eax,%edx
  804383:	c1 e2 04             	shl    $0x4,%edx
  804386:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80438c:	8b 12                	mov    (%edx),%edx
  80438e:	4a                   	dec    %edx
  80438f:	c1 e0 04             	shl    $0x4,%eax
  804392:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804397:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804399:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80439c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80439f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043a2:	8a 00                	mov    (%eax),%al
  8043a4:	8d 50 01             	lea    0x1(%eax),%edx
  8043a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043aa:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8043ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043af:	8a 00                	mov    (%eax),%al
  8043b1:	3c 0b                	cmp    $0xb,%al
  8043b3:	0f 86 d9 fe ff ff    	jbe    804292 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8043b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043bc:	8a 00                	mov    (%eax),%al
  8043be:	3c 0b                	cmp    $0xb,%al
  8043c0:	76 1c                	jbe    8043de <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8043c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043c5:	83 c0 0a             	add    $0xa,%eax
  8043c8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8043cb:	83 ec 0c             	sub    $0xc,%esp
  8043ce:	ff 75 e0             	pushl  -0x20(%ebp)
  8043d1:	e8 b9 ed ff ff       	call   80318f <delete_buddy_space>
  8043d6:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8043d9:	e9 af 00 00 00       	jmp    80448d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8043de:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8043e2:	75 17                	jne    8043fb <free_block+0x18a>
  8043e4:	83 ec 04             	sub    $0x4,%esp
  8043e7:	68 e8 5c 80 00       	push   $0x805ce8
  8043ec:	68 8d 00 00 00       	push   $0x8d
  8043f1:	68 0b 5d 80 00       	push   $0x805d0b
  8043f6:	e8 07 da ff ff       	call   801e02 <_panic>
  8043fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043fe:	8a 00                	mov    (%eax),%al
  804400:	0f b6 c0             	movzbl %al,%eax
  804403:	c1 e0 04             	shl    $0x4,%eax
  804406:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80440b:	8b 10                	mov    (%eax),%edx
  80440d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804410:	89 50 02             	mov    %edx,0x2(%eax)
  804413:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804416:	8b 40 02             	mov    0x2(%eax),%eax
  804419:	85 c0                	test   %eax,%eax
  80441b:	74 1a                	je     804437 <free_block+0x1c6>
  80441d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804420:	8a 00                	mov    (%eax),%al
  804422:	0f b6 c0             	movzbl %al,%eax
  804425:	c1 e0 04             	shl    $0x4,%eax
  804428:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80442d:	8b 00                	mov    (%eax),%eax
  80442f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804432:	89 50 06             	mov    %edx,0x6(%eax)
  804435:	eb 16                	jmp    80444d <free_block+0x1dc>
  804437:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80443a:	8a 00                	mov    (%eax),%al
  80443c:	0f b6 c0             	movzbl %al,%eax
  80443f:	c1 e0 04             	shl    $0x4,%eax
  804442:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804448:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80444b:	89 02                	mov    %eax,(%edx)
  80444d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804450:	8a 00                	mov    (%eax),%al
  804452:	0f b6 c0             	movzbl %al,%eax
  804455:	c1 e0 04             	shl    $0x4,%eax
  804458:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80445e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804461:	89 02                	mov    %eax,(%edx)
  804463:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804466:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80446d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804470:	8a 00                	mov    (%eax),%al
  804472:	0f b6 c0             	movzbl %al,%eax
  804475:	89 c2                	mov    %eax,%edx
  804477:	c1 e2 04             	shl    $0x4,%edx
  80447a:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804480:	8b 12                	mov    (%edx),%edx
  804482:	42                   	inc    %edx
  804483:	c1 e0 04             	shl    $0x4,%eax
  804486:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80448b:	89 10                	mov    %edx,(%eax)
}
  80448d:	90                   	nop
  80448e:	c9                   	leave  
  80448f:	c3                   	ret    

00804490 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804490:	55                   	push   %ebp
  804491:	89 e5                	mov    %esp,%ebp
  804493:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804496:	83 ec 04             	sub    $0x4,%esp
  804499:	68 44 5d 80 00       	push   $0x805d44
  80449e:	68 9c 00 00 00       	push   $0x9c
  8044a3:	68 0b 5d 80 00       	push   $0x805d0b
  8044a8:	e8 55 d9 ff ff       	call   801e02 <_panic>
  8044ad:	66 90                	xchg   %ax,%ax
  8044af:	90                   	nop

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
