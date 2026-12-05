
obj/user/tst_free_1_slave2:     file format elf32-i386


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
  800031:	e8 4c 18 00 00       	call   801882 <libmain>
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
  800067:	e8 3e 35 00 00       	call   8035aa <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 81 35 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 f8 2d 00 00       	call   802ebf <malloc>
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
  8000df:	e8 c6 34 00 00       	call   8035aa <sys_calculate_free_frames>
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
  800125:	68 80 47 80 00       	push   $0x804780
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 c9 1c 00 00       	call   801dfa <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 bc 34 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 fc 47 80 00       	push   $0x8047fc
  800150:	6a 0c                	push   $0xc
  800152:	e8 a3 1c 00 00       	call   801dfa <cprintf_colored>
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
  800174:	e8 31 34 00 00       	call   8035aa <sys_calculate_free_frames>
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
  8001b9:	e8 ec 33 00 00       	call   8035aa <sys_calculate_free_frames>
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
  8001f8:	68 74 48 80 00       	push   $0x804874
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 f6 1b 00 00       	call   801dfa <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 e9 33 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 00 49 80 00       	push   $0x804900
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 c9 1b 00 00       	call   801dfa <cprintf_colored>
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
  800270:	e8 c0 36 00 00       	call   803935 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 78 49 80 00       	push   $0x804978
  80028f:	6a 0c                	push   $0xc
  800291:	e8 64 1b 00 00       	call   801dfa <cprintf_colored>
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
  8002ae:	e8 f7 32 00 00       	call   8035aa <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 3a 33 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 34 2e 00 00       	call   803105 <free>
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
  8002fc:	e8 f4 32 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 b0 49 80 00       	push   $0x8049b0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 db 1a 00 00       	call   801dfa <cprintf_colored>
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
  8003b4:	68 fc 49 80 00       	push   $0x8049fc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 3a 1a 00 00       	call   801dfa <cprintf_colored>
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
  8003d8:	e8 58 35 00 00       	call   803935 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 38 4a 80 00       	push   $0x804a38
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 fc 19 00 00       	call   801dfa <cprintf_colored>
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
  800414:	68 70 4a 80 00       	push   $0x804a70
  800419:	6a 03                	push   $0x3
  80041b:	e8 da 19 00 00       	call   801dfa <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 92 2a 00 00       	call   802ebf <malloc>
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
  800479:	68 bc 4a 80 00       	push   $0x804abc
  80047e:	6a 03                	push   $0x3
  800480:	e8 75 19 00 00       	call   801dfa <cprintf_colored>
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
  800542:	68 ec 4a 80 00       	push   $0x804aec
  800547:	6a 0c                	push   $0xc
  800549:	e8 ac 18 00 00       	call   801dfa <cprintf_colored>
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
  80061c:	68 ec 4a 80 00       	push   $0x804aec
  800621:	6a 0c                	push   $0xc
  800623:	e8 d2 17 00 00       	call   801dfa <cprintf_colored>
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
  8006f6:	68 ec 4a 80 00       	push   $0x804aec
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 f8 16 00 00       	call   801dfa <cprintf_colored>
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
  8007d0:	68 ec 4a 80 00       	push   $0x804aec
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 1e 16 00 00       	call   801dfa <cprintf_colored>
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
  8008aa:	68 ec 4a 80 00       	push   $0x804aec
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 44 15 00 00       	call   801dfa <cprintf_colored>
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
  800984:	68 ec 4a 80 00       	push   $0x804aec
  800989:	6a 0c                	push   $0xc
  80098b:	e8 6a 14 00 00       	call   801dfa <cprintf_colored>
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
  800a82:	68 ec 4a 80 00       	push   $0x804aec
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 6c 13 00 00       	call   801dfa <cprintf_colored>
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
  800b80:	68 ec 4a 80 00       	push   $0x804aec
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 6e 12 00 00       	call   801dfa <cprintf_colored>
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
  800c7e:	68 ec 4a 80 00       	push   $0x804aec
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 70 11 00 00       	call   801dfa <cprintf_colored>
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
  800d7c:	68 ec 4a 80 00       	push   $0x804aec
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 72 10 00 00       	call   801dfa <cprintf_colored>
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
  800e69:	68 ec 4a 80 00       	push   $0x804aec
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 85 0f 00 00       	call   801dfa <cprintf_colored>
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
  800f56:	68 ec 4a 80 00       	push   $0x804aec
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 98 0e 00 00       	call   801dfa <cprintf_colored>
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
  801043:	68 ec 4a 80 00       	push   $0x804aec
  801048:	6a 0c                	push   $0xc
  80104a:	e8 ab 0d 00 00       	call   801dfa <cprintf_colored>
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
  801066:	68 3e 4b 80 00       	push   $0x804b3e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 88 0d 00 00       	call   801dfa <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 1f 25 00 00       	call   8035aa <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 5f 25 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 f9 1d 00 00       	call   802ebf <malloc>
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
  8010f0:	68 5c 4b 80 00       	push   $0x804b5c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 fe 0c 00 00       	call   801dfa <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 f1 24 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 98 4b 80 00       	push   $0x804b98
  801121:	6a 0c                	push   $0xc
  801123:	e8 d2 0c 00 00       	call   801dfa <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 7a 24 00 00       	call   8035aa <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 08 4c 80 00       	push   $0x804c08
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 a6 0c 00 00       	call   801dfa <cprintf_colored>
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
  80117e:	e8 3c 1d 00 00       	call   802ebf <malloc>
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
  801225:	68 50 4c 80 00       	push   $0x804c50
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 c9 0b 00 00       	call   801dfa <cprintf_colored>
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
  801256:	e8 da 26 00 00       	call   803935 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 b0 4c 80 00       	push   $0x804cb0
  801275:	6a 0c                	push   $0xc
  801277:	e8 7e 0b 00 00       	call   801dfa <cprintf_colored>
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
  801297:	e8 f8 13 00 00       	call   802694 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 ee 22 00 00       	call   8035aa <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 31 23 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 f4 4c 80 00       	push   $0x804cf4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 08 0b 00 00       	call   801dfa <cprintf_colored>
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
  801339:	68 2c 4d 80 00       	push   $0x804d2c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 4b 4d 80 00       	push   $0x804d4b
  801348:	e8 b2 07 00 00       	call   801aff <_panic>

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
  801391:	68 68 4d 80 00       	push   $0x804d68
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 4b 4d 80 00       	push   $0x804d4b
  8013a0:	e8 5a 07 00 00       	call   801aff <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 88 4d 80 00       	push   $0x804d88
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 46 0a 00 00       	call   801dfa <cprintf_colored>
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
  8013e3:	68 e0 4d 80 00       	push   $0x804de0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 0b 0a 00 00       	call   801dfa <cprintf_colored>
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
  801420:	68 2c 4e 80 00       	push   $0x804e2c
  801425:	6a 03                	push   $0x3
  801427:	e8 ce 09 00 00       	call   801dfa <cprintf_colored>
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
  80149f:	68 6c 4e 80 00       	push   $0x804e6c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 4f 09 00 00       	call   801dfa <cprintf_colored>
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
  80155a:	68 c4 4e 80 00       	push   $0x804ec4
  80155f:	6a 03                	push   $0x3
  801561:	e8 94 08 00 00       	call   801dfa <cprintf_colored>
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
  8015fe:	68 eb 4e 80 00       	push   $0x804eeb
  801603:	6a 0c                	push   $0xc
  801605:	e8 f0 07 00 00       	call   801dfa <cprintf_colored>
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
  80162b:	68 00 4f 80 00       	push   $0x804f00
  801630:	6a 03                	push   $0x3
  801632:	e8 c3 07 00 00       	call   801dfa <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 a8 1f 00 00       	call   8035f5 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 2c 4f 80 00       	push   $0x804f2c
  801667:	6a 0c                	push   $0xc
  801669:	e8 8c 07 00 00       	call   801dfa <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 31 1f 00 00       	call   8035aa <sys_calculate_free_frames>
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
  8016cd:	68 98 4f 80 00       	push   $0x804f98
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 21 07 00 00       	call   801dfa <cprintf_colored>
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
  801715:	68 f0 4f 80 00       	push   $0x804ff0
  80171a:	6a 13                	push   $0x13
  80171c:	68 1d 50 80 00       	push   $0x80501d
  801721:	e8 d9 03 00 00       	call   801aff <_panic>
	}
	//	/*Dummy malloc to enforce the UHEAP initializations*/
	//	malloc(0);
	/*=================================================*/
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
  801817:	68 ec 4a 80 00       	push   $0x804aec
  80181c:	6a 0c                	push   $0xc
  80181e:	e8 d7 05 00 00       	call   801dfa <cprintf_colored>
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
  80183c:	74 3e                	je     80187c <_main+0x18e>
	{
		return;
	}

	inctst(); //to ensure that it reached here
  80183e:	e8 37 20 00 00       	call   80387a <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 4b 20 00 00       	call   803894 <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 50 62 94 00       	mov    0x946250,%eax
  801853:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[0] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801863:	e8 12 20 00 00       	call   80387a <inctst>
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
  801868:	83 ec 04             	sub    $0x4,%esp
  80186b:	68 38 50 80 00       	push   $0x805038
  801870:	6a 4c                	push   $0x4c
  801872:	68 1d 50 80 00       	push   $0x80501d
  801877:	e8 83 02 00 00       	call   801aff <_panic>
			correct = freeSpaceInPageAlloc(0, 1);
		}
	}
	if (!correct)
	{
		return;
  80187c:	90                   	nop
		inctst();
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
	}

	return;
}
  80187d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801880:	c9                   	leave  
  801881:	c3                   	ret    

00801882 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801882:	55                   	push   %ebp
  801883:	89 e5                	mov    %esp,%ebp
  801885:	57                   	push   %edi
  801886:	56                   	push   %esi
  801887:	53                   	push   %ebx
  801888:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80188e:	e8 df 1e 00 00       	call   803772 <sys_getenvindex>
  801893:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801896:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801899:	89 d0                	mov    %edx,%eax
  80189b:	c1 e0 03             	shl    $0x3,%eax
  80189e:	01 d0                	add    %edx,%eax
  8018a0:	c1 e0 07             	shl    $0x7,%eax
  8018a3:	01 d0                	add    %edx,%eax
  8018a5:	c1 e0 02             	shl    $0x2,%eax
  8018a8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8018ad:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8018b2:	a1 38 62 94 00       	mov    0x946238,%eax
  8018b7:	8a 40 18             	mov    0x18(%eax),%al
  8018ba:	84 c0                	test   %al,%al
  8018bc:	74 0d                	je     8018cb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8018be:	a1 38 62 94 00       	mov    0x946238,%eax
  8018c3:	83 c0 18             	add    $0x18,%eax
  8018c6:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8018cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cf:	7e 0a                	jle    8018db <libmain+0x59>
		binaryname = argv[0];
  8018d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d4:	8b 00                	mov    (%eax),%eax
  8018d6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8018db:	83 ec 08             	sub    $0x8,%esp
  8018de:	ff 75 0c             	pushl  0xc(%ebp)
  8018e1:	ff 75 08             	pushl  0x8(%ebp)
  8018e4:	e8 05 fe ff ff       	call   8016ee <_main>
  8018e9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8018ec:	a1 00 60 80 00       	mov    0x806000,%eax
  8018f1:	85 c0                	test   %eax,%eax
  8018f3:	0f 84 d4 01 00 00    	je     801acd <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018f9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8018ff:	bb ff 51 80 00       	mov    $0x8051ff,%ebx
  801904:	ba 0e 00 00 00       	mov    $0xe,%edx
  801909:	89 c7                	mov    %eax,%edi
  80190b:	89 de                	mov    %ebx,%esi
  80190d:	89 d1                	mov    %edx,%ecx
  80190f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801911:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801917:	b9 56 00 00 00       	mov    $0x56,%ecx
  80191c:	b0 00                	mov    $0x0,%al
  80191e:	89 d7                	mov    %edx,%edi
  801920:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801922:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801929:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80192c:	83 ec 08             	sub    $0x8,%esp
  80192f:	50                   	push   %eax
  801930:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801936:	50                   	push   %eax
  801937:	e8 36 20 00 00       	call   803972 <sys_utilities>
  80193c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80193f:	e8 b6 1b 00 00       	call   8034fa <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801944:	83 ec 0c             	sub    $0xc,%esp
  801947:	68 9c 50 80 00       	push   $0x80509c
  80194c:	e8 7c 04 00 00       	call   801dcd <cprintf>
  801951:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801954:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801957:	85 c0                	test   %eax,%eax
  801959:	74 58                	je     8019b3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80195b:	e8 30 20 00 00       	call   803990 <sys_get_optimal_num_faults>
  801960:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801963:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801969:	bb 63 52 80 00       	mov    $0x805263,%ebx
  80196e:	ba 11 00 00 00       	mov    $0x11,%edx
  801973:	89 c7                	mov    %eax,%edi
  801975:	89 de                	mov    %ebx,%esi
  801977:	89 d1                	mov    %edx,%ecx
  801979:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80197b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80197e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801983:	b0 00                	mov    $0x0,%al
  801985:	89 d7                	mov    %edx,%edi
  801987:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801989:	83 ec 08             	sub    $0x8,%esp
  80198c:	ff 75 dc             	pushl  -0x24(%ebp)
  80198f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801995:	50                   	push   %eax
  801996:	e8 d7 1f 00 00       	call   803972 <sys_utilities>
  80199b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80199e:	83 ec 08             	sub    $0x8,%esp
  8019a1:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a4:	68 c4 50 80 00       	push   $0x8050c4
  8019a9:	e8 1f 04 00 00       	call   801dcd <cprintf>
  8019ae:	83 c4 10             	add    $0x10,%esp
  8019b1:	eb 59                	jmp    801a0c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019b8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8019be:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8019c9:	83 ec 04             	sub    $0x4,%esp
  8019cc:	52                   	push   %edx
  8019cd:	50                   	push   %eax
  8019ce:	68 e8 50 80 00       	push   $0x8050e8
  8019d3:	e8 f5 03 00 00       	call   801dcd <cprintf>
  8019d8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019db:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8019e6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019eb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8019f1:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8019fc:	51                   	push   %ecx
  8019fd:	52                   	push   %edx
  8019fe:	50                   	push   %eax
  8019ff:	68 14 51 80 00       	push   $0x805114
  801a04:	e8 c4 03 00 00       	call   801dcd <cprintf>
  801a09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801a0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801a11:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801a17:	83 ec 08             	sub    $0x8,%esp
  801a1a:	50                   	push   %eax
  801a1b:	68 71 51 80 00       	push   $0x805171
  801a20:	e8 a8 03 00 00       	call   801dcd <cprintf>
  801a25:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801a28:	83 ec 0c             	sub    $0xc,%esp
  801a2b:	68 8a 51 80 00       	push   $0x80518a
  801a30:	e8 98 03 00 00       	call   801dcd <cprintf>
  801a35:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a38:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801a3f:	eb 29                	jmp    801a6a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801a41:	a1 38 62 94 00       	mov    0x946238,%eax
  801a46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a49:	81 c2 74 04 00 00    	add    $0x474,%edx
  801a4f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801a53:	83 ec 04             	sub    $0x4,%esp
  801a56:	50                   	push   %eax
  801a57:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a5a:	68 a6 51 80 00       	push   $0x8051a6
  801a5f:	e8 69 03 00 00       	call   801dcd <cprintf>
  801a64:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a67:	ff 45 e4             	incl   -0x1c(%ebp)
  801a6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a6e:	7e d1                	jle    801a41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a70:	83 ec 0c             	sub    $0xc,%esp
  801a73:	68 b5 51 80 00       	push   $0x8051b5
  801a78:	e8 50 03 00 00       	call   801dcd <cprintf>
  801a7d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801a80:	a1 38 62 94 00       	mov    0x946238,%eax
  801a85:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801a8b:	83 ec 08             	sub    $0x8,%esp
  801a8e:	50                   	push   %eax
  801a8f:	68 bc 51 80 00       	push   $0x8051bc
  801a94:	e8 34 03 00 00       	call   801dcd <cprintf>
  801a99:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801a9c:	a1 38 62 94 00       	mov    0x946238,%eax
  801aa1:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801aa7:	83 ec 08             	sub    $0x8,%esp
  801aaa:	50                   	push   %eax
  801aab:	68 dc 51 80 00       	push   $0x8051dc
  801ab0:	e8 18 03 00 00       	call   801dcd <cprintf>
  801ab5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ab8:	83 ec 0c             	sub    $0xc,%esp
  801abb:	68 9c 50 80 00       	push   $0x80509c
  801ac0:	e8 08 03 00 00       	call   801dcd <cprintf>
  801ac5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ac8:	e8 47 1a 00 00       	call   803514 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801acd:	e8 1f 00 00 00       	call   801af1 <exit>
}
  801ad2:	90                   	nop
  801ad3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ad6:	5b                   	pop    %ebx
  801ad7:	5e                   	pop    %esi
  801ad8:	5f                   	pop    %edi
  801ad9:	5d                   	pop    %ebp
  801ada:	c3                   	ret    

00801adb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801adb:	55                   	push   %ebp
  801adc:	89 e5                	mov    %esp,%ebp
  801ade:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ae1:	83 ec 0c             	sub    $0xc,%esp
  801ae4:	6a 00                	push   $0x0
  801ae6:	e8 53 1c 00 00       	call   80373e <sys_destroy_env>
  801aeb:	83 c4 10             	add    $0x10,%esp
}
  801aee:	90                   	nop
  801aef:	c9                   	leave  
  801af0:	c3                   	ret    

00801af1 <exit>:

void
exit(void)
{
  801af1:	55                   	push   %ebp
  801af2:	89 e5                	mov    %esp,%ebp
  801af4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801af7:	e8 a8 1c 00 00       	call   8037a4 <sys_exit_env>
}
  801afc:	90                   	nop
  801afd:	c9                   	leave  
  801afe:	c3                   	ret    

00801aff <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801aff:	55                   	push   %ebp
  801b00:	89 e5                	mov    %esp,%ebp
  801b02:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b05:	8d 45 10             	lea    0x10(%ebp),%eax
  801b08:	83 c0 04             	add    $0x4,%eax
  801b0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b0e:	a1 28 63 94 00       	mov    0x946328,%eax
  801b13:	85 c0                	test   %eax,%eax
  801b15:	74 16                	je     801b2d <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b17:	a1 28 63 94 00       	mov    0x946328,%eax
  801b1c:	83 ec 08             	sub    $0x8,%esp
  801b1f:	50                   	push   %eax
  801b20:	68 c8 52 80 00       	push   $0x8052c8
  801b25:	e8 a3 02 00 00       	call   801dcd <cprintf>
  801b2a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b2d:	a1 04 60 80 00       	mov    0x806004,%eax
  801b32:	83 ec 0c             	sub    $0xc,%esp
  801b35:	ff 75 0c             	pushl  0xc(%ebp)
  801b38:	ff 75 08             	pushl  0x8(%ebp)
  801b3b:	50                   	push   %eax
  801b3c:	68 d0 52 80 00       	push   $0x8052d0
  801b41:	6a 74                	push   $0x74
  801b43:	e8 b2 02 00 00       	call   801dfa <cprintf_colored>
  801b48:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b4b:	8b 45 10             	mov    0x10(%ebp),%eax
  801b4e:	83 ec 08             	sub    $0x8,%esp
  801b51:	ff 75 f4             	pushl  -0xc(%ebp)
  801b54:	50                   	push   %eax
  801b55:	e8 04 02 00 00       	call   801d5e <vcprintf>
  801b5a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b5d:	83 ec 08             	sub    $0x8,%esp
  801b60:	6a 00                	push   $0x0
  801b62:	68 f8 52 80 00       	push   $0x8052f8
  801b67:	e8 f2 01 00 00       	call   801d5e <vcprintf>
  801b6c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b6f:	e8 7d ff ff ff       	call   801af1 <exit>

	// should not return here
	while (1) ;
  801b74:	eb fe                	jmp    801b74 <_panic+0x75>

00801b76 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b76:	55                   	push   %ebp
  801b77:	89 e5                	mov    %esp,%ebp
  801b79:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b7c:	a1 38 62 94 00       	mov    0x946238,%eax
  801b81:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b87:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8a:	39 c2                	cmp    %eax,%edx
  801b8c:	74 14                	je     801ba2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b8e:	83 ec 04             	sub    $0x4,%esp
  801b91:	68 fc 52 80 00       	push   $0x8052fc
  801b96:	6a 26                	push   $0x26
  801b98:	68 48 53 80 00       	push   $0x805348
  801b9d:	e8 5d ff ff ff       	call   801aff <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ba2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801ba9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bb0:	e9 c5 00 00 00       	jmp    801c7a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bb8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc2:	01 d0                	add    %edx,%eax
  801bc4:	8b 00                	mov    (%eax),%eax
  801bc6:	85 c0                	test   %eax,%eax
  801bc8:	75 08                	jne    801bd2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bca:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bcd:	e9 a5 00 00 00       	jmp    801c77 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bd2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bd9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801be0:	eb 69                	jmp    801c4b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801be2:	a1 38 62 94 00       	mov    0x946238,%eax
  801be7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bed:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf0:	89 d0                	mov    %edx,%eax
  801bf2:	01 c0                	add    %eax,%eax
  801bf4:	01 d0                	add    %edx,%eax
  801bf6:	c1 e0 03             	shl    $0x3,%eax
  801bf9:	01 c8                	add    %ecx,%eax
  801bfb:	8a 40 04             	mov    0x4(%eax),%al
  801bfe:	84 c0                	test   %al,%al
  801c00:	75 46                	jne    801c48 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c02:	a1 38 62 94 00       	mov    0x946238,%eax
  801c07:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c0d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c10:	89 d0                	mov    %edx,%eax
  801c12:	01 c0                	add    %eax,%eax
  801c14:	01 d0                	add    %edx,%eax
  801c16:	c1 e0 03             	shl    $0x3,%eax
  801c19:	01 c8                	add    %ecx,%eax
  801c1b:	8b 00                	mov    (%eax),%eax
  801c1d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c20:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c23:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c28:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c2d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c34:	8b 45 08             	mov    0x8(%ebp),%eax
  801c37:	01 c8                	add    %ecx,%eax
  801c39:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c3b:	39 c2                	cmp    %eax,%edx
  801c3d:	75 09                	jne    801c48 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c3f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c46:	eb 15                	jmp    801c5d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c48:	ff 45 e8             	incl   -0x18(%ebp)
  801c4b:	a1 38 62 94 00       	mov    0x946238,%eax
  801c50:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c56:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c59:	39 c2                	cmp    %eax,%edx
  801c5b:	77 85                	ja     801be2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c5d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c61:	75 14                	jne    801c77 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c63:	83 ec 04             	sub    $0x4,%esp
  801c66:	68 54 53 80 00       	push   $0x805354
  801c6b:	6a 3a                	push   $0x3a
  801c6d:	68 48 53 80 00       	push   $0x805348
  801c72:	e8 88 fe ff ff       	call   801aff <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c77:	ff 45 f0             	incl   -0x10(%ebp)
  801c7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c7d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c80:	0f 8c 2f ff ff ff    	jl     801bb5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c86:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c8d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c94:	eb 26                	jmp    801cbc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c96:	a1 38 62 94 00       	mov    0x946238,%eax
  801c9b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ca1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ca4:	89 d0                	mov    %edx,%eax
  801ca6:	01 c0                	add    %eax,%eax
  801ca8:	01 d0                	add    %edx,%eax
  801caa:	c1 e0 03             	shl    $0x3,%eax
  801cad:	01 c8                	add    %ecx,%eax
  801caf:	8a 40 04             	mov    0x4(%eax),%al
  801cb2:	3c 01                	cmp    $0x1,%al
  801cb4:	75 03                	jne    801cb9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cb6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cb9:	ff 45 e0             	incl   -0x20(%ebp)
  801cbc:	a1 38 62 94 00       	mov    0x946238,%eax
  801cc1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cc7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cca:	39 c2                	cmp    %eax,%edx
  801ccc:	77 c8                	ja     801c96 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cd4:	74 14                	je     801cea <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cd6:	83 ec 04             	sub    $0x4,%esp
  801cd9:	68 a8 53 80 00       	push   $0x8053a8
  801cde:	6a 44                	push   $0x44
  801ce0:	68 48 53 80 00       	push   $0x805348
  801ce5:	e8 15 fe ff ff       	call   801aff <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cea:	90                   	nop
  801ceb:	c9                   	leave  
  801cec:	c3                   	ret    

00801ced <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801ced:	55                   	push   %ebp
  801cee:	89 e5                	mov    %esp,%ebp
  801cf0:	53                   	push   %ebx
  801cf1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf7:	8b 00                	mov    (%eax),%eax
  801cf9:	8d 48 01             	lea    0x1(%eax),%ecx
  801cfc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cff:	89 0a                	mov    %ecx,(%edx)
  801d01:	8b 55 08             	mov    0x8(%ebp),%edx
  801d04:	88 d1                	mov    %dl,%cl
  801d06:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d09:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801d0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d10:	8b 00                	mov    (%eax),%eax
  801d12:	3d ff 00 00 00       	cmp    $0xff,%eax
  801d17:	75 30                	jne    801d49 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801d19:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801d1f:	a0 40 62 94 00       	mov    0x946240,%al
  801d24:	0f b6 c0             	movzbl %al,%eax
  801d27:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d2a:	8b 09                	mov    (%ecx),%ecx
  801d2c:	89 cb                	mov    %ecx,%ebx
  801d2e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d31:	83 c1 08             	add    $0x8,%ecx
  801d34:	52                   	push   %edx
  801d35:	50                   	push   %eax
  801d36:	53                   	push   %ebx
  801d37:	51                   	push   %ecx
  801d38:	e8 79 17 00 00       	call   8034b6 <sys_cputs>
  801d3d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d40:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d43:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4c:	8b 40 04             	mov    0x4(%eax),%eax
  801d4f:	8d 50 01             	lea    0x1(%eax),%edx
  801d52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d55:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d58:	90                   	nop
  801d59:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
  801d61:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d67:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d6e:	00 00 00 
	b.cnt = 0;
  801d71:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d78:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d7b:	ff 75 0c             	pushl  0xc(%ebp)
  801d7e:	ff 75 08             	pushl  0x8(%ebp)
  801d81:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d87:	50                   	push   %eax
  801d88:	68 ed 1c 80 00       	push   $0x801ced
  801d8d:	e8 5a 02 00 00       	call   801fec <vprintfmt>
  801d92:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d95:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801d9b:	a0 40 62 94 00       	mov    0x946240,%al
  801da0:	0f b6 c0             	movzbl %al,%eax
  801da3:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801da9:	52                   	push   %edx
  801daa:	50                   	push   %eax
  801dab:	51                   	push   %ecx
  801dac:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801db2:	83 c0 08             	add    $0x8,%eax
  801db5:	50                   	push   %eax
  801db6:	e8 fb 16 00 00       	call   8034b6 <sys_cputs>
  801dbb:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801dbe:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801dc5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801dcb:	c9                   	leave  
  801dcc:	c3                   	ret    

00801dcd <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801dcd:	55                   	push   %ebp
  801dce:	89 e5                	mov    %esp,%ebp
  801dd0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dd3:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801dda:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ddd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801de0:	8b 45 08             	mov    0x8(%ebp),%eax
  801de3:	83 ec 08             	sub    $0x8,%esp
  801de6:	ff 75 f4             	pushl  -0xc(%ebp)
  801de9:	50                   	push   %eax
  801dea:	e8 6f ff ff ff       	call   801d5e <vcprintf>
  801def:	83 c4 10             	add    $0x10,%esp
  801df2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801df5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801e00:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801e07:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0a:	c1 e0 08             	shl    $0x8,%eax
  801e0d:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801e12:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e15:	83 c0 04             	add    $0x4,%eax
  801e18:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1e:	83 ec 08             	sub    $0x8,%esp
  801e21:	ff 75 f4             	pushl  -0xc(%ebp)
  801e24:	50                   	push   %eax
  801e25:	e8 34 ff ff ff       	call   801d5e <vcprintf>
  801e2a:	83 c4 10             	add    $0x10,%esp
  801e2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e30:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801e37:	07 00 00 

	return cnt;
  801e3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e3d:	c9                   	leave  
  801e3e:	c3                   	ret    

00801e3f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e3f:	55                   	push   %ebp
  801e40:	89 e5                	mov    %esp,%ebp
  801e42:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e45:	e8 b0 16 00 00       	call   8034fa <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e4a:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e50:	8b 45 08             	mov    0x8(%ebp),%eax
  801e53:	83 ec 08             	sub    $0x8,%esp
  801e56:	ff 75 f4             	pushl  -0xc(%ebp)
  801e59:	50                   	push   %eax
  801e5a:	e8 ff fe ff ff       	call   801d5e <vcprintf>
  801e5f:	83 c4 10             	add    $0x10,%esp
  801e62:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e65:	e8 aa 16 00 00       	call   803514 <sys_unlock_cons>
	return cnt;
  801e6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e6d:	c9                   	leave  
  801e6e:	c3                   	ret    

00801e6f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e6f:	55                   	push   %ebp
  801e70:	89 e5                	mov    %esp,%ebp
  801e72:	53                   	push   %ebx
  801e73:	83 ec 14             	sub    $0x14,%esp
  801e76:	8b 45 10             	mov    0x10(%ebp),%eax
  801e79:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e7c:	8b 45 14             	mov    0x14(%ebp),%eax
  801e7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e82:	8b 45 18             	mov    0x18(%ebp),%eax
  801e85:	ba 00 00 00 00       	mov    $0x0,%edx
  801e8a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e8d:	77 55                	ja     801ee4 <printnum+0x75>
  801e8f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e92:	72 05                	jb     801e99 <printnum+0x2a>
  801e94:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e97:	77 4b                	ja     801ee4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e99:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801e9c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801e9f:	8b 45 18             	mov    0x18(%ebp),%eax
  801ea2:	ba 00 00 00 00       	mov    $0x0,%edx
  801ea7:	52                   	push   %edx
  801ea8:	50                   	push   %eax
  801ea9:	ff 75 f4             	pushl  -0xc(%ebp)
  801eac:	ff 75 f0             	pushl  -0x10(%ebp)
  801eaf:	e8 54 26 00 00       	call   804508 <__udivdi3>
  801eb4:	83 c4 10             	add    $0x10,%esp
  801eb7:	83 ec 04             	sub    $0x4,%esp
  801eba:	ff 75 20             	pushl  0x20(%ebp)
  801ebd:	53                   	push   %ebx
  801ebe:	ff 75 18             	pushl  0x18(%ebp)
  801ec1:	52                   	push   %edx
  801ec2:	50                   	push   %eax
  801ec3:	ff 75 0c             	pushl  0xc(%ebp)
  801ec6:	ff 75 08             	pushl  0x8(%ebp)
  801ec9:	e8 a1 ff ff ff       	call   801e6f <printnum>
  801ece:	83 c4 20             	add    $0x20,%esp
  801ed1:	eb 1a                	jmp    801eed <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801ed3:	83 ec 08             	sub    $0x8,%esp
  801ed6:	ff 75 0c             	pushl  0xc(%ebp)
  801ed9:	ff 75 20             	pushl  0x20(%ebp)
  801edc:	8b 45 08             	mov    0x8(%ebp),%eax
  801edf:	ff d0                	call   *%eax
  801ee1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ee4:	ff 4d 1c             	decl   0x1c(%ebp)
  801ee7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801eeb:	7f e6                	jg     801ed3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801eed:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ef0:	bb 00 00 00 00       	mov    $0x0,%ebx
  801ef5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801efb:	53                   	push   %ebx
  801efc:	51                   	push   %ecx
  801efd:	52                   	push   %edx
  801efe:	50                   	push   %eax
  801eff:	e8 14 27 00 00       	call   804618 <__umoddi3>
  801f04:	83 c4 10             	add    $0x10,%esp
  801f07:	05 14 56 80 00       	add    $0x805614,%eax
  801f0c:	8a 00                	mov    (%eax),%al
  801f0e:	0f be c0             	movsbl %al,%eax
  801f11:	83 ec 08             	sub    $0x8,%esp
  801f14:	ff 75 0c             	pushl  0xc(%ebp)
  801f17:	50                   	push   %eax
  801f18:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1b:	ff d0                	call   *%eax
  801f1d:	83 c4 10             	add    $0x10,%esp
}
  801f20:	90                   	nop
  801f21:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f24:	c9                   	leave  
  801f25:	c3                   	ret    

00801f26 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f26:	55                   	push   %ebp
  801f27:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f29:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f2d:	7e 1c                	jle    801f4b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f32:	8b 00                	mov    (%eax),%eax
  801f34:	8d 50 08             	lea    0x8(%eax),%edx
  801f37:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3a:	89 10                	mov    %edx,(%eax)
  801f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3f:	8b 00                	mov    (%eax),%eax
  801f41:	83 e8 08             	sub    $0x8,%eax
  801f44:	8b 50 04             	mov    0x4(%eax),%edx
  801f47:	8b 00                	mov    (%eax),%eax
  801f49:	eb 40                	jmp    801f8b <getuint+0x65>
	else if (lflag)
  801f4b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f4f:	74 1e                	je     801f6f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f51:	8b 45 08             	mov    0x8(%ebp),%eax
  801f54:	8b 00                	mov    (%eax),%eax
  801f56:	8d 50 04             	lea    0x4(%eax),%edx
  801f59:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5c:	89 10                	mov    %edx,(%eax)
  801f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f61:	8b 00                	mov    (%eax),%eax
  801f63:	83 e8 04             	sub    $0x4,%eax
  801f66:	8b 00                	mov    (%eax),%eax
  801f68:	ba 00 00 00 00       	mov    $0x0,%edx
  801f6d:	eb 1c                	jmp    801f8b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f72:	8b 00                	mov    (%eax),%eax
  801f74:	8d 50 04             	lea    0x4(%eax),%edx
  801f77:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7a:	89 10                	mov    %edx,(%eax)
  801f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7f:	8b 00                	mov    (%eax),%eax
  801f81:	83 e8 04             	sub    $0x4,%eax
  801f84:	8b 00                	mov    (%eax),%eax
  801f86:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f8b:	5d                   	pop    %ebp
  801f8c:	c3                   	ret    

00801f8d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f8d:	55                   	push   %ebp
  801f8e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f90:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f94:	7e 1c                	jle    801fb2 <getint+0x25>
		return va_arg(*ap, long long);
  801f96:	8b 45 08             	mov    0x8(%ebp),%eax
  801f99:	8b 00                	mov    (%eax),%eax
  801f9b:	8d 50 08             	lea    0x8(%eax),%edx
  801f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa1:	89 10                	mov    %edx,(%eax)
  801fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa6:	8b 00                	mov    (%eax),%eax
  801fa8:	83 e8 08             	sub    $0x8,%eax
  801fab:	8b 50 04             	mov    0x4(%eax),%edx
  801fae:	8b 00                	mov    (%eax),%eax
  801fb0:	eb 38                	jmp    801fea <getint+0x5d>
	else if (lflag)
  801fb2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801fb6:	74 1a                	je     801fd2 <getint+0x45>
		return va_arg(*ap, long);
  801fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbb:	8b 00                	mov    (%eax),%eax
  801fbd:	8d 50 04             	lea    0x4(%eax),%edx
  801fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc3:	89 10                	mov    %edx,(%eax)
  801fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc8:	8b 00                	mov    (%eax),%eax
  801fca:	83 e8 04             	sub    $0x4,%eax
  801fcd:	8b 00                	mov    (%eax),%eax
  801fcf:	99                   	cltd   
  801fd0:	eb 18                	jmp    801fea <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd5:	8b 00                	mov    (%eax),%eax
  801fd7:	8d 50 04             	lea    0x4(%eax),%edx
  801fda:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdd:	89 10                	mov    %edx,(%eax)
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	8b 00                	mov    (%eax),%eax
  801fe4:	83 e8 04             	sub    $0x4,%eax
  801fe7:	8b 00                	mov    (%eax),%eax
  801fe9:	99                   	cltd   
}
  801fea:	5d                   	pop    %ebp
  801feb:	c3                   	ret    

00801fec <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801fec:	55                   	push   %ebp
  801fed:	89 e5                	mov    %esp,%ebp
  801fef:	56                   	push   %esi
  801ff0:	53                   	push   %ebx
  801ff1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff4:	eb 17                	jmp    80200d <vprintfmt+0x21>
			if (ch == '\0')
  801ff6:	85 db                	test   %ebx,%ebx
  801ff8:	0f 84 c1 03 00 00    	je     8023bf <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801ffe:	83 ec 08             	sub    $0x8,%esp
  802001:	ff 75 0c             	pushl  0xc(%ebp)
  802004:	53                   	push   %ebx
  802005:	8b 45 08             	mov    0x8(%ebp),%eax
  802008:	ff d0                	call   *%eax
  80200a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80200d:	8b 45 10             	mov    0x10(%ebp),%eax
  802010:	8d 50 01             	lea    0x1(%eax),%edx
  802013:	89 55 10             	mov    %edx,0x10(%ebp)
  802016:	8a 00                	mov    (%eax),%al
  802018:	0f b6 d8             	movzbl %al,%ebx
  80201b:	83 fb 25             	cmp    $0x25,%ebx
  80201e:	75 d6                	jne    801ff6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802020:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802024:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80202b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802032:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802039:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802040:	8b 45 10             	mov    0x10(%ebp),%eax
  802043:	8d 50 01             	lea    0x1(%eax),%edx
  802046:	89 55 10             	mov    %edx,0x10(%ebp)
  802049:	8a 00                	mov    (%eax),%al
  80204b:	0f b6 d8             	movzbl %al,%ebx
  80204e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802051:	83 f8 5b             	cmp    $0x5b,%eax
  802054:	0f 87 3d 03 00 00    	ja     802397 <vprintfmt+0x3ab>
  80205a:	8b 04 85 38 56 80 00 	mov    0x805638(,%eax,4),%eax
  802061:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802063:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802067:	eb d7                	jmp    802040 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802069:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80206d:	eb d1                	jmp    802040 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80206f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802076:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802079:	89 d0                	mov    %edx,%eax
  80207b:	c1 e0 02             	shl    $0x2,%eax
  80207e:	01 d0                	add    %edx,%eax
  802080:	01 c0                	add    %eax,%eax
  802082:	01 d8                	add    %ebx,%eax
  802084:	83 e8 30             	sub    $0x30,%eax
  802087:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80208a:	8b 45 10             	mov    0x10(%ebp),%eax
  80208d:	8a 00                	mov    (%eax),%al
  80208f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802092:	83 fb 2f             	cmp    $0x2f,%ebx
  802095:	7e 3e                	jle    8020d5 <vprintfmt+0xe9>
  802097:	83 fb 39             	cmp    $0x39,%ebx
  80209a:	7f 39                	jg     8020d5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80209c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80209f:	eb d5                	jmp    802076 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8020a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8020a4:	83 c0 04             	add    $0x4,%eax
  8020a7:	89 45 14             	mov    %eax,0x14(%ebp)
  8020aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ad:	83 e8 04             	sub    $0x4,%eax
  8020b0:	8b 00                	mov    (%eax),%eax
  8020b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8020b5:	eb 1f                	jmp    8020d6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8020b7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020bb:	79 83                	jns    802040 <vprintfmt+0x54>
				width = 0;
  8020bd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020c4:	e9 77 ff ff ff       	jmp    802040 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020c9:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020d0:	e9 6b ff ff ff       	jmp    802040 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020d5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020da:	0f 89 60 ff ff ff    	jns    802040 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020e6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020ed:	e9 4e ff ff ff       	jmp    802040 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020f2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020f5:	e9 46 ff ff ff       	jmp    802040 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8020fd:	83 c0 04             	add    $0x4,%eax
  802100:	89 45 14             	mov    %eax,0x14(%ebp)
  802103:	8b 45 14             	mov    0x14(%ebp),%eax
  802106:	83 e8 04             	sub    $0x4,%eax
  802109:	8b 00                	mov    (%eax),%eax
  80210b:	83 ec 08             	sub    $0x8,%esp
  80210e:	ff 75 0c             	pushl  0xc(%ebp)
  802111:	50                   	push   %eax
  802112:	8b 45 08             	mov    0x8(%ebp),%eax
  802115:	ff d0                	call   *%eax
  802117:	83 c4 10             	add    $0x10,%esp
			break;
  80211a:	e9 9b 02 00 00       	jmp    8023ba <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80211f:	8b 45 14             	mov    0x14(%ebp),%eax
  802122:	83 c0 04             	add    $0x4,%eax
  802125:	89 45 14             	mov    %eax,0x14(%ebp)
  802128:	8b 45 14             	mov    0x14(%ebp),%eax
  80212b:	83 e8 04             	sub    $0x4,%eax
  80212e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802130:	85 db                	test   %ebx,%ebx
  802132:	79 02                	jns    802136 <vprintfmt+0x14a>
				err = -err;
  802134:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802136:	83 fb 64             	cmp    $0x64,%ebx
  802139:	7f 0b                	jg     802146 <vprintfmt+0x15a>
  80213b:	8b 34 9d 80 54 80 00 	mov    0x805480(,%ebx,4),%esi
  802142:	85 f6                	test   %esi,%esi
  802144:	75 19                	jne    80215f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802146:	53                   	push   %ebx
  802147:	68 25 56 80 00       	push   $0x805625
  80214c:	ff 75 0c             	pushl  0xc(%ebp)
  80214f:	ff 75 08             	pushl  0x8(%ebp)
  802152:	e8 70 02 00 00       	call   8023c7 <printfmt>
  802157:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80215a:	e9 5b 02 00 00       	jmp    8023ba <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80215f:	56                   	push   %esi
  802160:	68 2e 56 80 00       	push   $0x80562e
  802165:	ff 75 0c             	pushl  0xc(%ebp)
  802168:	ff 75 08             	pushl  0x8(%ebp)
  80216b:	e8 57 02 00 00       	call   8023c7 <printfmt>
  802170:	83 c4 10             	add    $0x10,%esp
			break;
  802173:	e9 42 02 00 00       	jmp    8023ba <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802178:	8b 45 14             	mov    0x14(%ebp),%eax
  80217b:	83 c0 04             	add    $0x4,%eax
  80217e:	89 45 14             	mov    %eax,0x14(%ebp)
  802181:	8b 45 14             	mov    0x14(%ebp),%eax
  802184:	83 e8 04             	sub    $0x4,%eax
  802187:	8b 30                	mov    (%eax),%esi
  802189:	85 f6                	test   %esi,%esi
  80218b:	75 05                	jne    802192 <vprintfmt+0x1a6>
				p = "(null)";
  80218d:	be 31 56 80 00       	mov    $0x805631,%esi
			if (width > 0 && padc != '-')
  802192:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802196:	7e 6d                	jle    802205 <vprintfmt+0x219>
  802198:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80219c:	74 67                	je     802205 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80219e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a1:	83 ec 08             	sub    $0x8,%esp
  8021a4:	50                   	push   %eax
  8021a5:	56                   	push   %esi
  8021a6:	e8 1e 03 00 00       	call   8024c9 <strnlen>
  8021ab:	83 c4 10             	add    $0x10,%esp
  8021ae:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8021b1:	eb 16                	jmp    8021c9 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8021b3:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8021b7:	83 ec 08             	sub    $0x8,%esp
  8021ba:	ff 75 0c             	pushl  0xc(%ebp)
  8021bd:	50                   	push   %eax
  8021be:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c1:	ff d0                	call   *%eax
  8021c3:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021c6:	ff 4d e4             	decl   -0x1c(%ebp)
  8021c9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021cd:	7f e4                	jg     8021b3 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021cf:	eb 34                	jmp    802205 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021d1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021d5:	74 1c                	je     8021f3 <vprintfmt+0x207>
  8021d7:	83 fb 1f             	cmp    $0x1f,%ebx
  8021da:	7e 05                	jle    8021e1 <vprintfmt+0x1f5>
  8021dc:	83 fb 7e             	cmp    $0x7e,%ebx
  8021df:	7e 12                	jle    8021f3 <vprintfmt+0x207>
					putch('?', putdat);
  8021e1:	83 ec 08             	sub    $0x8,%esp
  8021e4:	ff 75 0c             	pushl  0xc(%ebp)
  8021e7:	6a 3f                	push   $0x3f
  8021e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ec:	ff d0                	call   *%eax
  8021ee:	83 c4 10             	add    $0x10,%esp
  8021f1:	eb 0f                	jmp    802202 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021f3:	83 ec 08             	sub    $0x8,%esp
  8021f6:	ff 75 0c             	pushl  0xc(%ebp)
  8021f9:	53                   	push   %ebx
  8021fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fd:	ff d0                	call   *%eax
  8021ff:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802202:	ff 4d e4             	decl   -0x1c(%ebp)
  802205:	89 f0                	mov    %esi,%eax
  802207:	8d 70 01             	lea    0x1(%eax),%esi
  80220a:	8a 00                	mov    (%eax),%al
  80220c:	0f be d8             	movsbl %al,%ebx
  80220f:	85 db                	test   %ebx,%ebx
  802211:	74 24                	je     802237 <vprintfmt+0x24b>
  802213:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802217:	78 b8                	js     8021d1 <vprintfmt+0x1e5>
  802219:	ff 4d e0             	decl   -0x20(%ebp)
  80221c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802220:	79 af                	jns    8021d1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802222:	eb 13                	jmp    802237 <vprintfmt+0x24b>
				putch(' ', putdat);
  802224:	83 ec 08             	sub    $0x8,%esp
  802227:	ff 75 0c             	pushl  0xc(%ebp)
  80222a:	6a 20                	push   $0x20
  80222c:	8b 45 08             	mov    0x8(%ebp),%eax
  80222f:	ff d0                	call   *%eax
  802231:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802234:	ff 4d e4             	decl   -0x1c(%ebp)
  802237:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80223b:	7f e7                	jg     802224 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80223d:	e9 78 01 00 00       	jmp    8023ba <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802242:	83 ec 08             	sub    $0x8,%esp
  802245:	ff 75 e8             	pushl  -0x18(%ebp)
  802248:	8d 45 14             	lea    0x14(%ebp),%eax
  80224b:	50                   	push   %eax
  80224c:	e8 3c fd ff ff       	call   801f8d <getint>
  802251:	83 c4 10             	add    $0x10,%esp
  802254:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802257:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80225a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802260:	85 d2                	test   %edx,%edx
  802262:	79 23                	jns    802287 <vprintfmt+0x29b>
				putch('-', putdat);
  802264:	83 ec 08             	sub    $0x8,%esp
  802267:	ff 75 0c             	pushl  0xc(%ebp)
  80226a:	6a 2d                	push   $0x2d
  80226c:	8b 45 08             	mov    0x8(%ebp),%eax
  80226f:	ff d0                	call   *%eax
  802271:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802274:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802277:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80227a:	f7 d8                	neg    %eax
  80227c:	83 d2 00             	adc    $0x0,%edx
  80227f:	f7 da                	neg    %edx
  802281:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802284:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802287:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80228e:	e9 bc 00 00 00       	jmp    80234f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802293:	83 ec 08             	sub    $0x8,%esp
  802296:	ff 75 e8             	pushl  -0x18(%ebp)
  802299:	8d 45 14             	lea    0x14(%ebp),%eax
  80229c:	50                   	push   %eax
  80229d:	e8 84 fc ff ff       	call   801f26 <getuint>
  8022a2:	83 c4 10             	add    $0x10,%esp
  8022a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022a8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8022ab:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8022b2:	e9 98 00 00 00       	jmp    80234f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8022b7:	83 ec 08             	sub    $0x8,%esp
  8022ba:	ff 75 0c             	pushl  0xc(%ebp)
  8022bd:	6a 58                	push   $0x58
  8022bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c2:	ff d0                	call   *%eax
  8022c4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022c7:	83 ec 08             	sub    $0x8,%esp
  8022ca:	ff 75 0c             	pushl  0xc(%ebp)
  8022cd:	6a 58                	push   $0x58
  8022cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d2:	ff d0                	call   *%eax
  8022d4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022d7:	83 ec 08             	sub    $0x8,%esp
  8022da:	ff 75 0c             	pushl  0xc(%ebp)
  8022dd:	6a 58                	push   $0x58
  8022df:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e2:	ff d0                	call   *%eax
  8022e4:	83 c4 10             	add    $0x10,%esp
			break;
  8022e7:	e9 ce 00 00 00       	jmp    8023ba <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022ec:	83 ec 08             	sub    $0x8,%esp
  8022ef:	ff 75 0c             	pushl  0xc(%ebp)
  8022f2:	6a 30                	push   $0x30
  8022f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f7:	ff d0                	call   *%eax
  8022f9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8022fc:	83 ec 08             	sub    $0x8,%esp
  8022ff:	ff 75 0c             	pushl  0xc(%ebp)
  802302:	6a 78                	push   $0x78
  802304:	8b 45 08             	mov    0x8(%ebp),%eax
  802307:	ff d0                	call   *%eax
  802309:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80230c:	8b 45 14             	mov    0x14(%ebp),%eax
  80230f:	83 c0 04             	add    $0x4,%eax
  802312:	89 45 14             	mov    %eax,0x14(%ebp)
  802315:	8b 45 14             	mov    0x14(%ebp),%eax
  802318:	83 e8 04             	sub    $0x4,%eax
  80231b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80231d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802320:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802327:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80232e:	eb 1f                	jmp    80234f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802330:	83 ec 08             	sub    $0x8,%esp
  802333:	ff 75 e8             	pushl  -0x18(%ebp)
  802336:	8d 45 14             	lea    0x14(%ebp),%eax
  802339:	50                   	push   %eax
  80233a:	e8 e7 fb ff ff       	call   801f26 <getuint>
  80233f:	83 c4 10             	add    $0x10,%esp
  802342:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802345:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802348:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80234f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802353:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802356:	83 ec 04             	sub    $0x4,%esp
  802359:	52                   	push   %edx
  80235a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80235d:	50                   	push   %eax
  80235e:	ff 75 f4             	pushl  -0xc(%ebp)
  802361:	ff 75 f0             	pushl  -0x10(%ebp)
  802364:	ff 75 0c             	pushl  0xc(%ebp)
  802367:	ff 75 08             	pushl  0x8(%ebp)
  80236a:	e8 00 fb ff ff       	call   801e6f <printnum>
  80236f:	83 c4 20             	add    $0x20,%esp
			break;
  802372:	eb 46                	jmp    8023ba <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802374:	83 ec 08             	sub    $0x8,%esp
  802377:	ff 75 0c             	pushl  0xc(%ebp)
  80237a:	53                   	push   %ebx
  80237b:	8b 45 08             	mov    0x8(%ebp),%eax
  80237e:	ff d0                	call   *%eax
  802380:	83 c4 10             	add    $0x10,%esp
			break;
  802383:	eb 35                	jmp    8023ba <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802385:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80238c:	eb 2c                	jmp    8023ba <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80238e:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802395:	eb 23                	jmp    8023ba <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802397:	83 ec 08             	sub    $0x8,%esp
  80239a:	ff 75 0c             	pushl  0xc(%ebp)
  80239d:	6a 25                	push   $0x25
  80239f:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a2:	ff d0                	call   *%eax
  8023a4:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8023a7:	ff 4d 10             	decl   0x10(%ebp)
  8023aa:	eb 03                	jmp    8023af <vprintfmt+0x3c3>
  8023ac:	ff 4d 10             	decl   0x10(%ebp)
  8023af:	8b 45 10             	mov    0x10(%ebp),%eax
  8023b2:	48                   	dec    %eax
  8023b3:	8a 00                	mov    (%eax),%al
  8023b5:	3c 25                	cmp    $0x25,%al
  8023b7:	75 f3                	jne    8023ac <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8023b9:	90                   	nop
		}
	}
  8023ba:	e9 35 fc ff ff       	jmp    801ff4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023bf:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023c0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023c3:	5b                   	pop    %ebx
  8023c4:	5e                   	pop    %esi
  8023c5:	5d                   	pop    %ebp
  8023c6:	c3                   	ret    

008023c7 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023c7:	55                   	push   %ebp
  8023c8:	89 e5                	mov    %esp,%ebp
  8023ca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023cd:	8d 45 10             	lea    0x10(%ebp),%eax
  8023d0:	83 c0 04             	add    $0x4,%eax
  8023d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8023d9:	ff 75 f4             	pushl  -0xc(%ebp)
  8023dc:	50                   	push   %eax
  8023dd:	ff 75 0c             	pushl  0xc(%ebp)
  8023e0:	ff 75 08             	pushl  0x8(%ebp)
  8023e3:	e8 04 fc ff ff       	call   801fec <vprintfmt>
  8023e8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023eb:	90                   	nop
  8023ec:	c9                   	leave  
  8023ed:	c3                   	ret    

008023ee <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023ee:	55                   	push   %ebp
  8023ef:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f4:	8b 40 08             	mov    0x8(%eax),%eax
  8023f7:	8d 50 01             	lea    0x1(%eax),%edx
  8023fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023fd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802400:	8b 45 0c             	mov    0xc(%ebp),%eax
  802403:	8b 10                	mov    (%eax),%edx
  802405:	8b 45 0c             	mov    0xc(%ebp),%eax
  802408:	8b 40 04             	mov    0x4(%eax),%eax
  80240b:	39 c2                	cmp    %eax,%edx
  80240d:	73 12                	jae    802421 <sprintputch+0x33>
		*b->buf++ = ch;
  80240f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802412:	8b 00                	mov    (%eax),%eax
  802414:	8d 48 01             	lea    0x1(%eax),%ecx
  802417:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241a:	89 0a                	mov    %ecx,(%edx)
  80241c:	8b 55 08             	mov    0x8(%ebp),%edx
  80241f:	88 10                	mov    %dl,(%eax)
}
  802421:	90                   	nop
  802422:	5d                   	pop    %ebp
  802423:	c3                   	ret    

00802424 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802424:	55                   	push   %ebp
  802425:	89 e5                	mov    %esp,%ebp
  802427:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80242a:	8b 45 08             	mov    0x8(%ebp),%eax
  80242d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802430:	8b 45 0c             	mov    0xc(%ebp),%eax
  802433:	8d 50 ff             	lea    -0x1(%eax),%edx
  802436:	8b 45 08             	mov    0x8(%ebp),%eax
  802439:	01 d0                	add    %edx,%eax
  80243b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80243e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802445:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802449:	74 06                	je     802451 <vsnprintf+0x2d>
  80244b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80244f:	7f 07                	jg     802458 <vsnprintf+0x34>
		return -E_INVAL;
  802451:	b8 03 00 00 00       	mov    $0x3,%eax
  802456:	eb 20                	jmp    802478 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802458:	ff 75 14             	pushl  0x14(%ebp)
  80245b:	ff 75 10             	pushl  0x10(%ebp)
  80245e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802461:	50                   	push   %eax
  802462:	68 ee 23 80 00       	push   $0x8023ee
  802467:	e8 80 fb ff ff       	call   801fec <vprintfmt>
  80246c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80246f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802472:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802475:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802478:	c9                   	leave  
  802479:	c3                   	ret    

0080247a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80247a:	55                   	push   %ebp
  80247b:	89 e5                	mov    %esp,%ebp
  80247d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802480:	8d 45 10             	lea    0x10(%ebp),%eax
  802483:	83 c0 04             	add    $0x4,%eax
  802486:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802489:	8b 45 10             	mov    0x10(%ebp),%eax
  80248c:	ff 75 f4             	pushl  -0xc(%ebp)
  80248f:	50                   	push   %eax
  802490:	ff 75 0c             	pushl  0xc(%ebp)
  802493:	ff 75 08             	pushl  0x8(%ebp)
  802496:	e8 89 ff ff ff       	call   802424 <vsnprintf>
  80249b:	83 c4 10             	add    $0x10,%esp
  80249e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8024a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024a4:	c9                   	leave  
  8024a5:	c3                   	ret    

008024a6 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8024a6:	55                   	push   %ebp
  8024a7:	89 e5                	mov    %esp,%ebp
  8024a9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8024ac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024b3:	eb 06                	jmp    8024bb <strlen+0x15>
		n++;
  8024b5:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8024b8:	ff 45 08             	incl   0x8(%ebp)
  8024bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024be:	8a 00                	mov    (%eax),%al
  8024c0:	84 c0                	test   %al,%al
  8024c2:	75 f1                	jne    8024b5 <strlen+0xf>
		n++;
	return n;
  8024c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024c7:	c9                   	leave  
  8024c8:	c3                   	ret    

008024c9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024c9:	55                   	push   %ebp
  8024ca:	89 e5                	mov    %esp,%ebp
  8024cc:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024cf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024d6:	eb 09                	jmp    8024e1 <strnlen+0x18>
		n++;
  8024d8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024db:	ff 45 08             	incl   0x8(%ebp)
  8024de:	ff 4d 0c             	decl   0xc(%ebp)
  8024e1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024e5:	74 09                	je     8024f0 <strnlen+0x27>
  8024e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ea:	8a 00                	mov    (%eax),%al
  8024ec:	84 c0                	test   %al,%al
  8024ee:	75 e8                	jne    8024d8 <strnlen+0xf>
		n++;
	return n;
  8024f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024f3:	c9                   	leave  
  8024f4:	c3                   	ret    

008024f5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024f5:	55                   	push   %ebp
  8024f6:	89 e5                	mov    %esp,%ebp
  8024f8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802501:	90                   	nop
  802502:	8b 45 08             	mov    0x8(%ebp),%eax
  802505:	8d 50 01             	lea    0x1(%eax),%edx
  802508:	89 55 08             	mov    %edx,0x8(%ebp)
  80250b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80250e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802511:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802514:	8a 12                	mov    (%edx),%dl
  802516:	88 10                	mov    %dl,(%eax)
  802518:	8a 00                	mov    (%eax),%al
  80251a:	84 c0                	test   %al,%al
  80251c:	75 e4                	jne    802502 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80251e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802521:	c9                   	leave  
  802522:	c3                   	ret    

00802523 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802523:	55                   	push   %ebp
  802524:	89 e5                	mov    %esp,%ebp
  802526:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802529:	8b 45 08             	mov    0x8(%ebp),%eax
  80252c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80252f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802536:	eb 1f                	jmp    802557 <strncpy+0x34>
		*dst++ = *src;
  802538:	8b 45 08             	mov    0x8(%ebp),%eax
  80253b:	8d 50 01             	lea    0x1(%eax),%edx
  80253e:	89 55 08             	mov    %edx,0x8(%ebp)
  802541:	8b 55 0c             	mov    0xc(%ebp),%edx
  802544:	8a 12                	mov    (%edx),%dl
  802546:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80254b:	8a 00                	mov    (%eax),%al
  80254d:	84 c0                	test   %al,%al
  80254f:	74 03                	je     802554 <strncpy+0x31>
			src++;
  802551:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802554:	ff 45 fc             	incl   -0x4(%ebp)
  802557:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80255a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80255d:	72 d9                	jb     802538 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80255f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802562:	c9                   	leave  
  802563:	c3                   	ret    

00802564 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802564:	55                   	push   %ebp
  802565:	89 e5                	mov    %esp,%ebp
  802567:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80256a:	8b 45 08             	mov    0x8(%ebp),%eax
  80256d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802570:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802574:	74 30                	je     8025a6 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802576:	eb 16                	jmp    80258e <strlcpy+0x2a>
			*dst++ = *src++;
  802578:	8b 45 08             	mov    0x8(%ebp),%eax
  80257b:	8d 50 01             	lea    0x1(%eax),%edx
  80257e:	89 55 08             	mov    %edx,0x8(%ebp)
  802581:	8b 55 0c             	mov    0xc(%ebp),%edx
  802584:	8d 4a 01             	lea    0x1(%edx),%ecx
  802587:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80258a:	8a 12                	mov    (%edx),%dl
  80258c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80258e:	ff 4d 10             	decl   0x10(%ebp)
  802591:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802595:	74 09                	je     8025a0 <strlcpy+0x3c>
  802597:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259a:	8a 00                	mov    (%eax),%al
  80259c:	84 c0                	test   %al,%al
  80259e:	75 d8                	jne    802578 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8025a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a3:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8025a6:	8b 55 08             	mov    0x8(%ebp),%edx
  8025a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025ac:	29 c2                	sub    %eax,%edx
  8025ae:	89 d0                	mov    %edx,%eax
}
  8025b0:	c9                   	leave  
  8025b1:	c3                   	ret    

008025b2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8025b2:	55                   	push   %ebp
  8025b3:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8025b5:	eb 06                	jmp    8025bd <strcmp+0xb>
		p++, q++;
  8025b7:	ff 45 08             	incl   0x8(%ebp)
  8025ba:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c0:	8a 00                	mov    (%eax),%al
  8025c2:	84 c0                	test   %al,%al
  8025c4:	74 0e                	je     8025d4 <strcmp+0x22>
  8025c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c9:	8a 10                	mov    (%eax),%dl
  8025cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ce:	8a 00                	mov    (%eax),%al
  8025d0:	38 c2                	cmp    %al,%dl
  8025d2:	74 e3                	je     8025b7 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d7:	8a 00                	mov    (%eax),%al
  8025d9:	0f b6 d0             	movzbl %al,%edx
  8025dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025df:	8a 00                	mov    (%eax),%al
  8025e1:	0f b6 c0             	movzbl %al,%eax
  8025e4:	29 c2                	sub    %eax,%edx
  8025e6:	89 d0                	mov    %edx,%eax
}
  8025e8:	5d                   	pop    %ebp
  8025e9:	c3                   	ret    

008025ea <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025ea:	55                   	push   %ebp
  8025eb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025ed:	eb 09                	jmp    8025f8 <strncmp+0xe>
		n--, p++, q++;
  8025ef:	ff 4d 10             	decl   0x10(%ebp)
  8025f2:	ff 45 08             	incl   0x8(%ebp)
  8025f5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025fc:	74 17                	je     802615 <strncmp+0x2b>
  8025fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802601:	8a 00                	mov    (%eax),%al
  802603:	84 c0                	test   %al,%al
  802605:	74 0e                	je     802615 <strncmp+0x2b>
  802607:	8b 45 08             	mov    0x8(%ebp),%eax
  80260a:	8a 10                	mov    (%eax),%dl
  80260c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80260f:	8a 00                	mov    (%eax),%al
  802611:	38 c2                	cmp    %al,%dl
  802613:	74 da                	je     8025ef <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802615:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802619:	75 07                	jne    802622 <strncmp+0x38>
		return 0;
  80261b:	b8 00 00 00 00       	mov    $0x0,%eax
  802620:	eb 14                	jmp    802636 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802622:	8b 45 08             	mov    0x8(%ebp),%eax
  802625:	8a 00                	mov    (%eax),%al
  802627:	0f b6 d0             	movzbl %al,%edx
  80262a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80262d:	8a 00                	mov    (%eax),%al
  80262f:	0f b6 c0             	movzbl %al,%eax
  802632:	29 c2                	sub    %eax,%edx
  802634:	89 d0                	mov    %edx,%eax
}
  802636:	5d                   	pop    %ebp
  802637:	c3                   	ret    

00802638 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802638:	55                   	push   %ebp
  802639:	89 e5                	mov    %esp,%ebp
  80263b:	83 ec 04             	sub    $0x4,%esp
  80263e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802641:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802644:	eb 12                	jmp    802658 <strchr+0x20>
		if (*s == c)
  802646:	8b 45 08             	mov    0x8(%ebp),%eax
  802649:	8a 00                	mov    (%eax),%al
  80264b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80264e:	75 05                	jne    802655 <strchr+0x1d>
			return (char *) s;
  802650:	8b 45 08             	mov    0x8(%ebp),%eax
  802653:	eb 11                	jmp    802666 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802655:	ff 45 08             	incl   0x8(%ebp)
  802658:	8b 45 08             	mov    0x8(%ebp),%eax
  80265b:	8a 00                	mov    (%eax),%al
  80265d:	84 c0                	test   %al,%al
  80265f:	75 e5                	jne    802646 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802661:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802666:	c9                   	leave  
  802667:	c3                   	ret    

00802668 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802668:	55                   	push   %ebp
  802669:	89 e5                	mov    %esp,%ebp
  80266b:	83 ec 04             	sub    $0x4,%esp
  80266e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802671:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802674:	eb 0d                	jmp    802683 <strfind+0x1b>
		if (*s == c)
  802676:	8b 45 08             	mov    0x8(%ebp),%eax
  802679:	8a 00                	mov    (%eax),%al
  80267b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80267e:	74 0e                	je     80268e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802680:	ff 45 08             	incl   0x8(%ebp)
  802683:	8b 45 08             	mov    0x8(%ebp),%eax
  802686:	8a 00                	mov    (%eax),%al
  802688:	84 c0                	test   %al,%al
  80268a:	75 ea                	jne    802676 <strfind+0xe>
  80268c:	eb 01                	jmp    80268f <strfind+0x27>
		if (*s == c)
			break;
  80268e:	90                   	nop
	return (char *) s;
  80268f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802692:	c9                   	leave  
  802693:	c3                   	ret    

00802694 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802694:	55                   	push   %ebp
  802695:	89 e5                	mov    %esp,%ebp
  802697:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80269a:	8b 45 08             	mov    0x8(%ebp),%eax
  80269d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8026a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026a4:	76 63                	jbe    802709 <memset+0x75>
		uint64 data_block = c;
  8026a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026a9:	99                   	cltd   
  8026aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8026b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026b6:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8026ba:	c1 e0 08             	shl    $0x8,%eax
  8026bd:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026c0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026c9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026cd:	c1 e0 10             	shl    $0x10,%eax
  8026d0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026d3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026dc:	89 c2                	mov    %eax,%edx
  8026de:	b8 00 00 00 00       	mov    $0x0,%eax
  8026e3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026e6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026e9:	eb 18                	jmp    802703 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026eb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026ee:	8d 41 08             	lea    0x8(%ecx),%eax
  8026f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026fa:	89 01                	mov    %eax,(%ecx)
  8026fc:	89 51 04             	mov    %edx,0x4(%ecx)
  8026ff:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802703:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802707:	77 e2                	ja     8026eb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802709:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80270d:	74 23                	je     802732 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80270f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802712:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802715:	eb 0e                	jmp    802725 <memset+0x91>
			*p8++ = (uint8)c;
  802717:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80271a:	8d 50 01             	lea    0x1(%eax),%edx
  80271d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802720:	8b 55 0c             	mov    0xc(%ebp),%edx
  802723:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802725:	8b 45 10             	mov    0x10(%ebp),%eax
  802728:	8d 50 ff             	lea    -0x1(%eax),%edx
  80272b:	89 55 10             	mov    %edx,0x10(%ebp)
  80272e:	85 c0                	test   %eax,%eax
  802730:	75 e5                	jne    802717 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802732:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802735:	c9                   	leave  
  802736:	c3                   	ret    

00802737 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802737:	55                   	push   %ebp
  802738:	89 e5                	mov    %esp,%ebp
  80273a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80273d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802740:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802743:	8b 45 08             	mov    0x8(%ebp),%eax
  802746:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802749:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80274d:	76 24                	jbe    802773 <memcpy+0x3c>
		while(n >= 8){
  80274f:	eb 1c                	jmp    80276d <memcpy+0x36>
			*d64 = *s64;
  802751:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802754:	8b 50 04             	mov    0x4(%eax),%edx
  802757:	8b 00                	mov    (%eax),%eax
  802759:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80275c:	89 01                	mov    %eax,(%ecx)
  80275e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802761:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802765:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802769:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80276d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802771:	77 de                	ja     802751 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802773:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802777:	74 31                	je     8027aa <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802779:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80277f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802782:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802785:	eb 16                	jmp    80279d <memcpy+0x66>
			*d8++ = *s8++;
  802787:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278a:	8d 50 01             	lea    0x1(%eax),%edx
  80278d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802790:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802793:	8d 4a 01             	lea    0x1(%edx),%ecx
  802796:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802799:	8a 12                	mov    (%edx),%dl
  80279b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80279d:	8b 45 10             	mov    0x10(%ebp),%eax
  8027a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8027a6:	85 c0                	test   %eax,%eax
  8027a8:	75 dd                	jne    802787 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8027aa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027ad:	c9                   	leave  
  8027ae:	c3                   	ret    

008027af <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8027af:	55                   	push   %ebp
  8027b0:	89 e5                	mov    %esp,%ebp
  8027b2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8027b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027b8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8027bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027c7:	73 50                	jae    802819 <memmove+0x6a>
  8027c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8027cf:	01 d0                	add    %edx,%eax
  8027d1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027d4:	76 43                	jbe    802819 <memmove+0x6a>
		s += n;
  8027d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8027df:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027e2:	eb 10                	jmp    8027f4 <memmove+0x45>
			*--d = *--s;
  8027e4:	ff 4d f8             	decl   -0x8(%ebp)
  8027e7:	ff 4d fc             	decl   -0x4(%ebp)
  8027ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ed:	8a 10                	mov    (%eax),%dl
  8027ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027f2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8027f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8027fd:	85 c0                	test   %eax,%eax
  8027ff:	75 e3                	jne    8027e4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802801:	eb 23                	jmp    802826 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802803:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802806:	8d 50 01             	lea    0x1(%eax),%edx
  802809:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80280c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80280f:	8d 4a 01             	lea    0x1(%edx),%ecx
  802812:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802815:	8a 12                	mov    (%edx),%dl
  802817:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802819:	8b 45 10             	mov    0x10(%ebp),%eax
  80281c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80281f:	89 55 10             	mov    %edx,0x10(%ebp)
  802822:	85 c0                	test   %eax,%eax
  802824:	75 dd                	jne    802803 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802826:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802829:	c9                   	leave  
  80282a:	c3                   	ret    

0080282b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80282b:	55                   	push   %ebp
  80282c:	89 e5                	mov    %esp,%ebp
  80282e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802831:	8b 45 08             	mov    0x8(%ebp),%eax
  802834:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802837:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80283d:	eb 2a                	jmp    802869 <memcmp+0x3e>
		if (*s1 != *s2)
  80283f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802842:	8a 10                	mov    (%eax),%dl
  802844:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802847:	8a 00                	mov    (%eax),%al
  802849:	38 c2                	cmp    %al,%dl
  80284b:	74 16                	je     802863 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80284d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802850:	8a 00                	mov    (%eax),%al
  802852:	0f b6 d0             	movzbl %al,%edx
  802855:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802858:	8a 00                	mov    (%eax),%al
  80285a:	0f b6 c0             	movzbl %al,%eax
  80285d:	29 c2                	sub    %eax,%edx
  80285f:	89 d0                	mov    %edx,%eax
  802861:	eb 18                	jmp    80287b <memcmp+0x50>
		s1++, s2++;
  802863:	ff 45 fc             	incl   -0x4(%ebp)
  802866:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802869:	8b 45 10             	mov    0x10(%ebp),%eax
  80286c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80286f:	89 55 10             	mov    %edx,0x10(%ebp)
  802872:	85 c0                	test   %eax,%eax
  802874:	75 c9                	jne    80283f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802876:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80287b:	c9                   	leave  
  80287c:	c3                   	ret    

0080287d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
  802880:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802883:	8b 55 08             	mov    0x8(%ebp),%edx
  802886:	8b 45 10             	mov    0x10(%ebp),%eax
  802889:	01 d0                	add    %edx,%eax
  80288b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80288e:	eb 15                	jmp    8028a5 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802890:	8b 45 08             	mov    0x8(%ebp),%eax
  802893:	8a 00                	mov    (%eax),%al
  802895:	0f b6 d0             	movzbl %al,%edx
  802898:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289b:	0f b6 c0             	movzbl %al,%eax
  80289e:	39 c2                	cmp    %eax,%edx
  8028a0:	74 0d                	je     8028af <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8028a2:	ff 45 08             	incl   0x8(%ebp)
  8028a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8028ab:	72 e3                	jb     802890 <memfind+0x13>
  8028ad:	eb 01                	jmp    8028b0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8028af:	90                   	nop
	return (void *) s;
  8028b0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028b3:	c9                   	leave  
  8028b4:	c3                   	ret    

008028b5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8028b5:	55                   	push   %ebp
  8028b6:	89 e5                	mov    %esp,%ebp
  8028b8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8028bb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028c2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028c9:	eb 03                	jmp    8028ce <strtol+0x19>
		s++;
  8028cb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d1:	8a 00                	mov    (%eax),%al
  8028d3:	3c 20                	cmp    $0x20,%al
  8028d5:	74 f4                	je     8028cb <strtol+0x16>
  8028d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028da:	8a 00                	mov    (%eax),%al
  8028dc:	3c 09                	cmp    $0x9,%al
  8028de:	74 eb                	je     8028cb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e3:	8a 00                	mov    (%eax),%al
  8028e5:	3c 2b                	cmp    $0x2b,%al
  8028e7:	75 05                	jne    8028ee <strtol+0x39>
		s++;
  8028e9:	ff 45 08             	incl   0x8(%ebp)
  8028ec:	eb 13                	jmp    802901 <strtol+0x4c>
	else if (*s == '-')
  8028ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f1:	8a 00                	mov    (%eax),%al
  8028f3:	3c 2d                	cmp    $0x2d,%al
  8028f5:	75 0a                	jne    802901 <strtol+0x4c>
		s++, neg = 1;
  8028f7:	ff 45 08             	incl   0x8(%ebp)
  8028fa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802901:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802905:	74 06                	je     80290d <strtol+0x58>
  802907:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80290b:	75 20                	jne    80292d <strtol+0x78>
  80290d:	8b 45 08             	mov    0x8(%ebp),%eax
  802910:	8a 00                	mov    (%eax),%al
  802912:	3c 30                	cmp    $0x30,%al
  802914:	75 17                	jne    80292d <strtol+0x78>
  802916:	8b 45 08             	mov    0x8(%ebp),%eax
  802919:	40                   	inc    %eax
  80291a:	8a 00                	mov    (%eax),%al
  80291c:	3c 78                	cmp    $0x78,%al
  80291e:	75 0d                	jne    80292d <strtol+0x78>
		s += 2, base = 16;
  802920:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802924:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80292b:	eb 28                	jmp    802955 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80292d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802931:	75 15                	jne    802948 <strtol+0x93>
  802933:	8b 45 08             	mov    0x8(%ebp),%eax
  802936:	8a 00                	mov    (%eax),%al
  802938:	3c 30                	cmp    $0x30,%al
  80293a:	75 0c                	jne    802948 <strtol+0x93>
		s++, base = 8;
  80293c:	ff 45 08             	incl   0x8(%ebp)
  80293f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802946:	eb 0d                	jmp    802955 <strtol+0xa0>
	else if (base == 0)
  802948:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80294c:	75 07                	jne    802955 <strtol+0xa0>
		base = 10;
  80294e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802955:	8b 45 08             	mov    0x8(%ebp),%eax
  802958:	8a 00                	mov    (%eax),%al
  80295a:	3c 2f                	cmp    $0x2f,%al
  80295c:	7e 19                	jle    802977 <strtol+0xc2>
  80295e:	8b 45 08             	mov    0x8(%ebp),%eax
  802961:	8a 00                	mov    (%eax),%al
  802963:	3c 39                	cmp    $0x39,%al
  802965:	7f 10                	jg     802977 <strtol+0xc2>
			dig = *s - '0';
  802967:	8b 45 08             	mov    0x8(%ebp),%eax
  80296a:	8a 00                	mov    (%eax),%al
  80296c:	0f be c0             	movsbl %al,%eax
  80296f:	83 e8 30             	sub    $0x30,%eax
  802972:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802975:	eb 42                	jmp    8029b9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	8a 00                	mov    (%eax),%al
  80297c:	3c 60                	cmp    $0x60,%al
  80297e:	7e 19                	jle    802999 <strtol+0xe4>
  802980:	8b 45 08             	mov    0x8(%ebp),%eax
  802983:	8a 00                	mov    (%eax),%al
  802985:	3c 7a                	cmp    $0x7a,%al
  802987:	7f 10                	jg     802999 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802989:	8b 45 08             	mov    0x8(%ebp),%eax
  80298c:	8a 00                	mov    (%eax),%al
  80298e:	0f be c0             	movsbl %al,%eax
  802991:	83 e8 57             	sub    $0x57,%eax
  802994:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802997:	eb 20                	jmp    8029b9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802999:	8b 45 08             	mov    0x8(%ebp),%eax
  80299c:	8a 00                	mov    (%eax),%al
  80299e:	3c 40                	cmp    $0x40,%al
  8029a0:	7e 39                	jle    8029db <strtol+0x126>
  8029a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a5:	8a 00                	mov    (%eax),%al
  8029a7:	3c 5a                	cmp    $0x5a,%al
  8029a9:	7f 30                	jg     8029db <strtol+0x126>
			dig = *s - 'A' + 10;
  8029ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ae:	8a 00                	mov    (%eax),%al
  8029b0:	0f be c0             	movsbl %al,%eax
  8029b3:	83 e8 37             	sub    $0x37,%eax
  8029b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8029b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029bc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029bf:	7d 19                	jge    8029da <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029c1:	ff 45 08             	incl   0x8(%ebp)
  8029c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029c7:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029cb:	89 c2                	mov    %eax,%edx
  8029cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d0:	01 d0                	add    %edx,%eax
  8029d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029d5:	e9 7b ff ff ff       	jmp    802955 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029da:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029df:	74 08                	je     8029e9 <strtol+0x134>
		*endptr = (char *) s;
  8029e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8029e7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029e9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029ed:	74 07                	je     8029f6 <strtol+0x141>
  8029ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f2:	f7 d8                	neg    %eax
  8029f4:	eb 03                	jmp    8029f9 <strtol+0x144>
  8029f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029f9:	c9                   	leave  
  8029fa:	c3                   	ret    

008029fb <ltostr>:

void
ltostr(long value, char *str)
{
  8029fb:	55                   	push   %ebp
  8029fc:	89 e5                	mov    %esp,%ebp
  8029fe:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802a01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802a08:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802a0f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a13:	79 13                	jns    802a28 <ltostr+0x2d>
	{
		neg = 1;
  802a15:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a22:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a25:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a28:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a30:	99                   	cltd   
  802a31:	f7 f9                	idiv   %ecx
  802a33:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a39:	8d 50 01             	lea    0x1(%eax),%edx
  802a3c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a3f:	89 c2                	mov    %eax,%edx
  802a41:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a44:	01 d0                	add    %edx,%eax
  802a46:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a49:	83 c2 30             	add    $0x30,%edx
  802a4c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a4e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a51:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a56:	f7 e9                	imul   %ecx
  802a58:	c1 fa 02             	sar    $0x2,%edx
  802a5b:	89 c8                	mov    %ecx,%eax
  802a5d:	c1 f8 1f             	sar    $0x1f,%eax
  802a60:	29 c2                	sub    %eax,%edx
  802a62:	89 d0                	mov    %edx,%eax
  802a64:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a67:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a6b:	75 bb                	jne    802a28 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a6d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a74:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a77:	48                   	dec    %eax
  802a78:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a7b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a7f:	74 3d                	je     802abe <ltostr+0xc3>
		start = 1 ;
  802a81:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a88:	eb 34                	jmp    802abe <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a90:	01 d0                	add    %edx,%eax
  802a92:	8a 00                	mov    (%eax),%al
  802a94:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9d:	01 c2                	add    %eax,%edx
  802a9f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802aa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa5:	01 c8                	add    %ecx,%eax
  802aa7:	8a 00                	mov    (%eax),%al
  802aa9:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802aab:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802aae:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab1:	01 c2                	add    %eax,%edx
  802ab3:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ab6:	88 02                	mov    %al,(%edx)
		start++ ;
  802ab8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802abb:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802abe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ac4:	7c c4                	jl     802a8a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802ac6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ac9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802acc:	01 d0                	add    %edx,%eax
  802ace:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ad1:	90                   	nop
  802ad2:	c9                   	leave  
  802ad3:	c3                   	ret    

00802ad4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ad4:	55                   	push   %ebp
  802ad5:	89 e5                	mov    %esp,%ebp
  802ad7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ada:	ff 75 08             	pushl  0x8(%ebp)
  802add:	e8 c4 f9 ff ff       	call   8024a6 <strlen>
  802ae2:	83 c4 04             	add    $0x4,%esp
  802ae5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ae8:	ff 75 0c             	pushl  0xc(%ebp)
  802aeb:	e8 b6 f9 ff ff       	call   8024a6 <strlen>
  802af0:	83 c4 04             	add    $0x4,%esp
  802af3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802af6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802afd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802b04:	eb 17                	jmp    802b1d <strcconcat+0x49>
		final[s] = str1[s] ;
  802b06:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b09:	8b 45 10             	mov    0x10(%ebp),%eax
  802b0c:	01 c2                	add    %eax,%edx
  802b0e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b11:	8b 45 08             	mov    0x8(%ebp),%eax
  802b14:	01 c8                	add    %ecx,%eax
  802b16:	8a 00                	mov    (%eax),%al
  802b18:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802b1a:	ff 45 fc             	incl   -0x4(%ebp)
  802b1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b20:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b23:	7c e1                	jl     802b06 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b25:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b2c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b33:	eb 1f                	jmp    802b54 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b38:	8d 50 01             	lea    0x1(%eax),%edx
  802b3b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b3e:	89 c2                	mov    %eax,%edx
  802b40:	8b 45 10             	mov    0x10(%ebp),%eax
  802b43:	01 c2                	add    %eax,%edx
  802b45:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b48:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b4b:	01 c8                	add    %ecx,%eax
  802b4d:	8a 00                	mov    (%eax),%al
  802b4f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b51:	ff 45 f8             	incl   -0x8(%ebp)
  802b54:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b57:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b5a:	7c d9                	jl     802b35 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b5c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b5f:	8b 45 10             	mov    0x10(%ebp),%eax
  802b62:	01 d0                	add    %edx,%eax
  802b64:	c6 00 00             	movb   $0x0,(%eax)
}
  802b67:	90                   	nop
  802b68:	c9                   	leave  
  802b69:	c3                   	ret    

00802b6a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b6a:	55                   	push   %ebp
  802b6b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b6d:	8b 45 14             	mov    0x14(%ebp),%eax
  802b70:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b76:	8b 45 14             	mov    0x14(%ebp),%eax
  802b79:	8b 00                	mov    (%eax),%eax
  802b7b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b82:	8b 45 10             	mov    0x10(%ebp),%eax
  802b85:	01 d0                	add    %edx,%eax
  802b87:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b8d:	eb 0c                	jmp    802b9b <strsplit+0x31>
			*string++ = 0;
  802b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b92:	8d 50 01             	lea    0x1(%eax),%edx
  802b95:	89 55 08             	mov    %edx,0x8(%ebp)
  802b98:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9e:	8a 00                	mov    (%eax),%al
  802ba0:	84 c0                	test   %al,%al
  802ba2:	74 18                	je     802bbc <strsplit+0x52>
  802ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba7:	8a 00                	mov    (%eax),%al
  802ba9:	0f be c0             	movsbl %al,%eax
  802bac:	50                   	push   %eax
  802bad:	ff 75 0c             	pushl  0xc(%ebp)
  802bb0:	e8 83 fa ff ff       	call   802638 <strchr>
  802bb5:	83 c4 08             	add    $0x8,%esp
  802bb8:	85 c0                	test   %eax,%eax
  802bba:	75 d3                	jne    802b8f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802bbc:	8b 45 08             	mov    0x8(%ebp),%eax
  802bbf:	8a 00                	mov    (%eax),%al
  802bc1:	84 c0                	test   %al,%al
  802bc3:	74 5a                	je     802c1f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802bc5:	8b 45 14             	mov    0x14(%ebp),%eax
  802bc8:	8b 00                	mov    (%eax),%eax
  802bca:	83 f8 0f             	cmp    $0xf,%eax
  802bcd:	75 07                	jne    802bd6 <strsplit+0x6c>
		{
			return 0;
  802bcf:	b8 00 00 00 00       	mov    $0x0,%eax
  802bd4:	eb 66                	jmp    802c3c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bd6:	8b 45 14             	mov    0x14(%ebp),%eax
  802bd9:	8b 00                	mov    (%eax),%eax
  802bdb:	8d 48 01             	lea    0x1(%eax),%ecx
  802bde:	8b 55 14             	mov    0x14(%ebp),%edx
  802be1:	89 0a                	mov    %ecx,(%edx)
  802be3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bea:	8b 45 10             	mov    0x10(%ebp),%eax
  802bed:	01 c2                	add    %eax,%edx
  802bef:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bf4:	eb 03                	jmp    802bf9 <strsplit+0x8f>
			string++;
  802bf6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bfc:	8a 00                	mov    (%eax),%al
  802bfe:	84 c0                	test   %al,%al
  802c00:	74 8b                	je     802b8d <strsplit+0x23>
  802c02:	8b 45 08             	mov    0x8(%ebp),%eax
  802c05:	8a 00                	mov    (%eax),%al
  802c07:	0f be c0             	movsbl %al,%eax
  802c0a:	50                   	push   %eax
  802c0b:	ff 75 0c             	pushl  0xc(%ebp)
  802c0e:	e8 25 fa ff ff       	call   802638 <strchr>
  802c13:	83 c4 08             	add    $0x8,%esp
  802c16:	85 c0                	test   %eax,%eax
  802c18:	74 dc                	je     802bf6 <strsplit+0x8c>
			string++;
	}
  802c1a:	e9 6e ff ff ff       	jmp    802b8d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c1f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c20:	8b 45 14             	mov    0x14(%ebp),%eax
  802c23:	8b 00                	mov    (%eax),%eax
  802c25:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c2c:	8b 45 10             	mov    0x10(%ebp),%eax
  802c2f:	01 d0                	add    %edx,%eax
  802c31:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c37:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c3c:	c9                   	leave  
  802c3d:	c3                   	ret    

00802c3e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c3e:	55                   	push   %ebp
  802c3f:	89 e5                	mov    %esp,%ebp
  802c41:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c44:	8b 45 08             	mov    0x8(%ebp),%eax
  802c47:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c4a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c51:	eb 4a                	jmp    802c9d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c53:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c56:	8b 45 08             	mov    0x8(%ebp),%eax
  802c59:	01 c2                	add    %eax,%edx
  802c5b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c61:	01 c8                	add    %ecx,%eax
  802c63:	8a 00                	mov    (%eax),%al
  802c65:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c67:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c6d:	01 d0                	add    %edx,%eax
  802c6f:	8a 00                	mov    (%eax),%al
  802c71:	3c 40                	cmp    $0x40,%al
  802c73:	7e 25                	jle    802c9a <str2lower+0x5c>
  802c75:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c78:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c7b:	01 d0                	add    %edx,%eax
  802c7d:	8a 00                	mov    (%eax),%al
  802c7f:	3c 5a                	cmp    $0x5a,%al
  802c81:	7f 17                	jg     802c9a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c83:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c86:	8b 45 08             	mov    0x8(%ebp),%eax
  802c89:	01 d0                	add    %edx,%eax
  802c8b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c8e:	8b 55 08             	mov    0x8(%ebp),%edx
  802c91:	01 ca                	add    %ecx,%edx
  802c93:	8a 12                	mov    (%edx),%dl
  802c95:	83 c2 20             	add    $0x20,%edx
  802c98:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c9a:	ff 45 fc             	incl   -0x4(%ebp)
  802c9d:	ff 75 0c             	pushl  0xc(%ebp)
  802ca0:	e8 01 f8 ff ff       	call   8024a6 <strlen>
  802ca5:	83 c4 04             	add    $0x4,%esp
  802ca8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802cab:	7f a6                	jg     802c53 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802cad:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cb0:	c9                   	leave  
  802cb1:	c3                   	ret    

00802cb2 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802cb2:	55                   	push   %ebp
  802cb3:	89 e5                	mov    %esp,%ebp
  802cb5:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802cb8:	a1 10 60 80 00       	mov    0x806010,%eax
  802cbd:	85 c0                	test   %eax,%eax
  802cbf:	74 2d                	je     802cee <uheap_init+0x3c>
	{
		buddy_init();
  802cc1:	e8 38 0d 00 00       	call   8039fe <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802cc6:	e8 e2 0b 00 00       	call   8038ad <sys_get_uheap_strategy>
  802ccb:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802cd0:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802cd7:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cda:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802ce1:	00 00 80 
		__firstTimeFlag = 0;
  802ce4:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802ceb:	00 00 00 
	}
}
  802cee:	90                   	nop
  802cef:	c9                   	leave  
  802cf0:	c3                   	ret    

00802cf1 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802cf1:	55                   	push   %ebp
  802cf2:	89 e5                	mov    %esp,%ebp
  802cf4:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802cfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d00:	05 00 00 00 80       	add    $0x80000000,%eax
  802d05:	c1 e8 0c             	shr    $0xc,%eax
  802d08:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802d0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d0e:	c9                   	leave  
  802d0f:	c3                   	ret    

00802d10 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802d10:	55                   	push   %ebp
  802d11:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802d13:	8b 45 08             	mov    0x8(%ebp),%eax
  802d16:	05 00 00 08 00       	add    $0x80000,%eax
  802d1b:	c1 e0 0c             	shl    $0xc,%eax
}
  802d1e:	5d                   	pop    %ebp
  802d1f:	c3                   	ret    

00802d20 <uremgap>:

void uremgap(uint32 curgap)
{
  802d20:	55                   	push   %ebp
  802d21:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802d23:	8b 45 08             	mov    0x8(%ebp),%eax
  802d26:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802d2d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d32:	74 1d                	je     802d51 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802d34:	8b 45 08             	mov    0x8(%ebp),%eax
  802d37:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802d3e:	8b 55 08             	mov    0x8(%ebp),%edx
  802d41:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802d48:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802d4f:	eb 0f                	jmp    802d60 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802d51:	8b 45 08             	mov    0x8(%ebp),%eax
  802d54:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802d5b:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802d60:	8b 45 08             	mov    0x8(%ebp),%eax
  802d63:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802d6a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d6f:	74 1d                	je     802d8e <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802d71:	8b 45 08             	mov    0x8(%ebp),%eax
  802d74:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802d7b:	8b 55 08             	mov    0x8(%ebp),%edx
  802d7e:	8b 14 95 60 63 9c 00 	mov    0x9c6360(,%edx,4),%edx
  802d85:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
  802d8c:	eb 0f                	jmp    802d9d <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802d98:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802d9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802da0:	c7 04 85 60 63 9c 00 	movl   $0xa0000000,0x9c6360(,%eax,4)
  802da7:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802dab:	8b 45 08             	mov    0x8(%ebp),%eax
  802dae:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802db5:	00 00 00 a0 
}
  802db9:	90                   	nop
  802dba:	5d                   	pop    %ebp
  802dbb:	c3                   	ret    

00802dbc <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802dbc:	55                   	push   %ebp
  802dbd:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc2:	8b 55 08             	mov    0x8(%ebp),%edx
  802dc5:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)

    if (idxafter == UMAXXING)
  802dcc:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802dd3:	75 1a                	jne    802def <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802dd5:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802ddb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dde:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
        UFirstGap = curgap;
  802de5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de8:	a3 08 60 80 00       	mov    %eax,0x806008
  802ded:	eb 21                	jmp    802e10 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802def:	8b 45 08             	mov    0x8(%ebp),%eax
  802df2:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  802df9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dfc:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
        unext[idxafter] = curgap;
  802e03:	8b 45 08             	mov    0x8(%ebp),%eax
  802e06:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e09:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e13:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802e1a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e1f:	74 16                	je     802e37 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802e21:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e24:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802e2b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e2e:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    else
        ULastGap = curgap;
}
  802e35:	eb 08                	jmp    802e3f <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802e37:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e3a:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802e3f:	90                   	nop
  802e40:	5d                   	pop    %ebp
  802e41:	c3                   	ret    

00802e42 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e42:	55                   	push   %ebp
  802e43:	89 e5                	mov    %esp,%ebp
  802e45:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802e48:	83 ec 0c             	sub    $0xc,%esp
  802e4b:	68 00 10 00 00       	push   $0x1000
  802e50:	e8 6a 00 00 00       	call   802ebf <malloc>
  802e55:	83 c4 10             	add    $0x10,%esp
  802e58:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802e5b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e5f:	75 07                	jne    802e68 <create_buddy_space+0x26>
  802e61:	b8 00 00 00 00       	mov    $0x0,%eax
  802e66:	eb 22                	jmp    802e8a <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802e68:	83 ec 0c             	sub    $0xc,%esp
  802e6b:	ff 75 f4             	pushl  -0xc(%ebp)
  802e6e:	e8 7e fe ff ff       	call   802cf1 <ugetindex>
  802e73:	83 c4 10             	add    $0x10,%esp
  802e76:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802e79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7c:	c7 04 85 a0 63 ac 00 	movl   $0x1,0xac63a0(,%eax,4)
  802e83:	01 00 00 00 
	return va;
  802e87:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e8a:	c9                   	leave  
  802e8b:	c3                   	ret    

00802e8c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e8c:	55                   	push   %ebp
  802e8d:	89 e5                	mov    %esp,%ebp
  802e8f:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802e92:	ff 75 08             	pushl  0x8(%ebp)
  802e95:	e8 57 fe ff ff       	call   802cf1 <ugetindex>
  802e9a:	83 c4 04             	add    $0x4,%esp
  802e9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802ea0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea3:	c7 04 85 a0 63 ac 00 	movl   $0x0,0xac63a0(,%eax,4)
  802eaa:	00 00 00 00 
	free(va);
  802eae:	83 ec 0c             	sub    $0xc,%esp
  802eb1:	ff 75 08             	pushl  0x8(%ebp)
  802eb4:	e8 4c 02 00 00       	call   803105 <free>
  802eb9:	83 c4 10             	add    $0x10,%esp
}
  802ebc:	90                   	nop
  802ebd:	c9                   	leave  
  802ebe:	c3                   	ret    

00802ebf <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802ebf:	55                   	push   %ebp
  802ec0:	89 e5                	mov    %esp,%ebp
  802ec2:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802ec5:	e8 e8 fd ff ff       	call   802cb2 <uheap_init>
	if (size == 0) return NULL ;
  802eca:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ece:	75 0a                	jne    802eda <malloc+0x1b>
  802ed0:	b8 00 00 00 00       	mov    $0x0,%eax
  802ed5:	e9 29 02 00 00       	jmp    803103 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802eda:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802ee1:	77 13                	ja     802ef6 <malloc+0x37>
  802ee3:	83 ec 0c             	sub    $0xc,%esp
  802ee6:	ff 75 08             	pushl  0x8(%ebp)
  802ee9:	e8 ca 0b 00 00       	call   803ab8 <alloc_block>
  802eee:	83 c4 10             	add    $0x10,%esp
  802ef1:	e9 0d 02 00 00       	jmp    803103 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802ef6:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802efd:	76 0a                	jbe    802f09 <malloc+0x4a>
  802eff:	b8 00 00 00 00       	mov    $0x0,%eax
  802f04:	e9 fa 01 00 00       	jmp    803103 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802f09:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802f10:	8b 55 08             	mov    0x8(%ebp),%edx
  802f13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f16:	01 d0                	add    %edx,%eax
  802f18:	48                   	dec    %eax
  802f19:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f1c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f1f:	ba 00 00 00 00       	mov    $0x0,%edx
  802f24:	f7 75 ec             	divl   -0x14(%ebp)
  802f27:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f2a:	29 d0                	sub    %edx,%eax
  802f2c:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802f2f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f36:	a1 08 60 80 00       	mov    0x806008,%eax
  802f3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f3e:	eb 4b                	jmp    802f8b <malloc+0xcc>
	{
		if(usz[cur] == size){
  802f40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f43:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802f4a:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f4d:	75 08                	jne    802f57 <malloc+0x98>
			mx = cur;
  802f4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f52:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802f55:	eb 3d                	jmp    802f94 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802f57:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f5e:	74 18                	je     802f78 <malloc+0xb9>
  802f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f63:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  802f6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f6d:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802f74:	39 c2                	cmp    %eax,%edx
  802f76:	73 06                	jae    802f7e <malloc+0xbf>
  802f78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f81:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802f88:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f8b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802f92:	75 ac                	jne    802f40 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802f94:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f9b:	0f 84 a3 00 00 00    	je     803044 <malloc+0x185>
  802fa1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa4:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802fab:	3b 45 08             	cmp    0x8(%ebp),%eax
  802fae:	0f 86 90 00 00 00    	jbe    803044 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802fb4:	83 ec 0c             	sub    $0xc,%esp
  802fb7:	ff 75 f0             	pushl  -0x10(%ebp)
  802fba:	e8 51 fd ff ff       	call   802d10 <ugetaddr>
  802fbf:	83 c4 10             	add    $0x10,%esp
  802fc2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc8:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802fcf:	2b 45 08             	sub    0x8(%ebp),%eax
  802fd2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802fd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd8:	c1 e8 0c             	shr    $0xc,%eax
  802fdb:	89 c2                	mov    %eax,%edx
  802fdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe0:	01 d0                	add    %edx,%eax
  802fe2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802fe5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe8:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802fef:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802ff2:	83 ec 0c             	sub    $0xc,%esp
  802ff5:	ff 75 f0             	pushl  -0x10(%ebp)
  802ff8:	e8 23 fd ff ff       	call   802d20 <uremgap>
  802ffd:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803000:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803003:	8b 55 08             	mov    0x8(%ebp),%edx
  803006:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		usz[newadd] = newsz;
  80300d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803010:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803013:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		uaddgap(prv, newadd);
  80301a:	83 ec 08             	sub    $0x8,%esp
  80301d:	ff 75 dc             	pushl  -0x24(%ebp)
  803020:	ff 75 d8             	pushl  -0x28(%ebp)
  803023:	e8 94 fd ff ff       	call   802dbc <uaddgap>
  803028:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80302b:	83 ec 08             	sub    $0x8,%esp
  80302e:	ff 75 08             	pushl  0x8(%ebp)
  803031:	ff 75 e4             	pushl  -0x1c(%ebp)
  803034:	e8 a9 09 00 00       	call   8039e2 <sys_allocate_user_mem>
  803039:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80303c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80303f:	e9 bf 00 00 00       	jmp    803103 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803044:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80304b:	74 51                	je     80309e <malloc+0x1df>
  80304d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803050:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803057:	3b 45 08             	cmp    0x8(%ebp),%eax
  80305a:	75 42                	jne    80309e <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80305c:	83 ec 0c             	sub    $0xc,%esp
  80305f:	ff 75 f0             	pushl  -0x10(%ebp)
  803062:	e8 a9 fc ff ff       	call   802d10 <ugetaddr>
  803067:	83 c4 10             	add    $0x10,%esp
  80306a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80306d:	83 ec 0c             	sub    $0xc,%esp
  803070:	ff 75 f0             	pushl  -0x10(%ebp)
  803073:	e8 a8 fc ff ff       	call   802d20 <uremgap>
  803078:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80307b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307e:	8b 55 08             	mov    0x8(%ebp),%edx
  803081:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803088:	83 ec 08             	sub    $0x8,%esp
  80308b:	ff 75 08             	pushl  0x8(%ebp)
  80308e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803091:	e8 4c 09 00 00       	call   8039e2 <sys_allocate_user_mem>
  803096:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803099:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80309c:	eb 65                	jmp    803103 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80309e:	a1 54 62 94 00       	mov    0x946254,%eax
  8030a3:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8030a8:	29 c2                	sub    %eax,%edx
  8030aa:	89 d0                	mov    %edx,%eax
  8030ac:	3b 45 08             	cmp    0x8(%ebp),%eax
  8030af:	73 07                	jae    8030b8 <malloc+0x1f9>
  8030b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8030b6:	eb 4b                	jmp    803103 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8030b8:	a1 54 62 94 00       	mov    0x946254,%eax
  8030bd:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8030c0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030c3:	83 ec 0c             	sub    $0xc,%esp
  8030c6:	50                   	push   %eax
  8030c7:	e8 25 fc ff ff       	call   802cf1 <ugetindex>
  8030cc:	83 c4 10             	add    $0x10,%esp
  8030cf:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8030d2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8030d8:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		uheapPageAllocBreak += size;
  8030df:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8030e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e8:	01 d0                	add    %edx,%eax
  8030ea:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  8030ef:	83 ec 08             	sub    $0x8,%esp
  8030f2:	ff 75 08             	pushl  0x8(%ebp)
  8030f5:	ff 75 d0             	pushl  -0x30(%ebp)
  8030f8:	e8 e5 08 00 00       	call   8039e2 <sys_allocate_user_mem>
  8030fd:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803100:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803103:	c9                   	leave  
  803104:	c3                   	ret    

00803105 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803105:	55                   	push   %ebp
  803106:	89 e5                	mov    %esp,%ebp
  803108:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80310b:	8b 45 08             	mov    0x8(%ebp),%eax
  80310e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803111:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803114:	85 c0                	test   %eax,%eax
  803116:	0f 89 fd 01 00 00    	jns    803319 <free+0x214>
  80311c:	a1 54 62 94 00       	mov    0x946254,%eax
  803121:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803124:	0f 83 ef 01 00 00    	jae    803319 <free+0x214>
  80312a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80312e:	0f 84 e5 01 00 00    	je     803319 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803134:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803137:	50                   	push   %eax
  803138:	e8 b4 fb ff ff       	call   802cf1 <ugetindex>
  80313d:	83 c4 04             	add    $0x4,%esp
  803140:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803143:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803146:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  80314d:	85 c0                	test   %eax,%eax
  80314f:	74 13                	je     803164 <free+0x5f>
		free_block(virtual_address);
  803151:	83 ec 0c             	sub    $0xc,%esp
  803154:	ff 75 08             	pushl  0x8(%ebp)
  803157:	e8 12 0e 00 00       	call   803f6e <free_block>
  80315c:	83 c4 10             	add    $0x10,%esp
		return;
  80315f:	e9 b9 01 00 00       	jmp    80331d <free+0x218>
	}
	uint32 size = usz[index];
  803164:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803167:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80316e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803171:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803174:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803177:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80317e:	a1 08 60 80 00       	mov    0x806008,%eax
  803183:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803186:	eb 1b                	jmp    8031a3 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803188:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80318b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80318e:	73 1e                	jae    8031ae <free+0xa9>
  803190:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803193:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803196:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803199:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8031a3:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8031aa:	75 dc                	jne    803188 <free+0x83>
  8031ac:	eb 01                	jmp    8031af <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8031ae:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8031af:	83 ec 08             	sub    $0x8,%esp
  8031b2:	ff 75 e0             	pushl  -0x20(%ebp)
  8031b5:	ff 75 f0             	pushl  -0x10(%ebp)
  8031b8:	e8 ff fb ff ff       	call   802dbc <uaddgap>
  8031bd:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8031c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c3:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031ca:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8031cd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031d0:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8031d7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8031da:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8031e1:	74 55                	je     803238 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8031e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e6:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8031ed:	c1 e8 0c             	shr    $0xc,%eax
  8031f0:	89 c2                	mov    %eax,%edx
  8031f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f5:	01 d0                	add    %edx,%eax
  8031f7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031fa:	75 3c                	jne    803238 <free+0x133>
			usz[cur] += usz[nxt];
  8031fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ff:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803206:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803209:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803210:	01 c2                	add    %eax,%edx
  803212:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803215:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			usz[nxt] = 0;
  80321c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80321f:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803226:	00 00 00 00 
			uremgap(nxt);
  80322a:	83 ec 0c             	sub    $0xc,%esp
  80322d:	ff 75 dc             	pushl  -0x24(%ebp)
  803230:	e8 eb fa ff ff       	call   802d20 <uremgap>
  803235:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803238:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80323f:	74 5b                	je     80329c <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803241:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803244:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80324b:	c1 e8 0c             	shr    $0xc,%eax
  80324e:	89 c2                	mov    %eax,%edx
  803250:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803253:	01 d0                	add    %edx,%eax
  803255:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803258:	75 42                	jne    80329c <free+0x197>
			usz[prv] += usz[cur];
  80325a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80325d:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803264:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803267:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80326e:	01 c2                	add    %eax,%edx
  803270:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803273:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			usz[cur] = 0;
  80327a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80327d:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803284:	00 00 00 00 
			uremgap(cur);
  803288:	83 ec 0c             	sub    $0xc,%esp
  80328b:	ff 75 e0             	pushl  -0x20(%ebp)
  80328e:	e8 8d fa ff ff       	call   802d20 <uremgap>
  803293:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803296:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803299:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80329c:	83 ec 08             	sub    $0x8,%esp
  80329f:	ff 75 e4             	pushl  -0x1c(%ebp)
  8032a2:	ff 75 ec             	pushl  -0x14(%ebp)
  8032a5:	e8 1c 07 00 00       	call   8039c6 <sys_free_user_mem>
  8032aa:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8032ad:	eb 5c                	jmp    80330b <free+0x206>
		uint32 tmp = ULastGap;
  8032af:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8032b4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8032b7:	83 ec 0c             	sub    $0xc,%esp
  8032ba:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032bd:	e8 4e fa ff ff       	call   802d10 <ugetaddr>
  8032c2:	83 c4 10             	add    $0x10,%esp
  8032c5:	89 c2                	mov    %eax,%edx
  8032c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ca:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032d1:	01 c2                	add    %eax,%edx
  8032d3:	a1 54 62 94 00       	mov    0x946254,%eax
  8032d8:	39 c2                	cmp    %eax,%edx
  8032da:	75 40                	jne    80331c <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8032dc:	83 ec 0c             	sub    $0xc,%esp
  8032df:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032e2:	e8 29 fa ff ff       	call   802d10 <ugetaddr>
  8032e7:	83 c4 10             	add    $0x10,%esp
  8032ea:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  8032ef:	83 ec 0c             	sub    $0xc,%esp
  8032f2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032f5:	e8 26 fa ff ff       	call   802d20 <uremgap>
  8032fa:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8032fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803300:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803307:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80330b:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803310:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803315:	75 98                	jne    8032af <free+0x1aa>
  803317:	eb 04                	jmp    80331d <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803319:	90                   	nop
  80331a:	eb 01                	jmp    80331d <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80331c:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80331d:	c9                   	leave  
  80331e:	c3                   	ret    

0080331f <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80331f:	55                   	push   %ebp
  803320:	89 e5                	mov    %esp,%ebp
  803322:	83 ec 38             	sub    $0x38,%esp
  803325:	8b 45 10             	mov    0x10(%ebp),%eax
  803328:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80332b:	e8 82 f9 ff ff       	call   802cb2 <uheap_init>
	if (size == 0) return NULL ;
  803330:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803334:	75 0a                	jne    803340 <smalloc+0x21>
  803336:	b8 00 00 00 00       	mov    $0x0,%eax
  80333b:	e9 87 00 00 00       	jmp    8033c7 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803340:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803347:	8b 55 0c             	mov    0xc(%ebp),%edx
  80334a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80334d:	01 d0                	add    %edx,%eax
  80334f:	48                   	dec    %eax
  803350:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803353:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803356:	ba 00 00 00 00       	mov    $0x0,%edx
  80335b:	f7 75 f4             	divl   -0xc(%ebp)
  80335e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803361:	29 d0                	sub    %edx,%eax
  803363:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803366:	83 ec 0c             	sub    $0xc,%esp
  803369:	ff 75 ec             	pushl  -0x14(%ebp)
  80336c:	e8 4e fb ff ff       	call   802ebf <malloc>
  803371:	83 c4 10             	add    $0x10,%esp
  803374:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803377:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80337b:	75 07                	jne    803384 <smalloc+0x65>
  80337d:	b8 00 00 00 00       	mov    $0x0,%eax
  803382:	eb 43                	jmp    8033c7 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803384:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803388:	ff 75 e8             	pushl  -0x18(%ebp)
  80338b:	50                   	push   %eax
  80338c:	ff 75 0c             	pushl  0xc(%ebp)
  80338f:	ff 75 08             	pushl  0x8(%ebp)
  803392:	e8 eb 02 00 00       	call   803682 <sys_create_shared_object>
  803397:	83 c4 10             	add    $0x10,%esp
  80339a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80339d:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8033a1:	74 0c                	je     8033af <smalloc+0x90>
  8033a3:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8033a7:	74 06                	je     8033af <smalloc+0x90>
  8033a9:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8033ad:	75 15                	jne    8033c4 <smalloc+0xa5>
		free(va);
  8033af:	83 ec 0c             	sub    $0xc,%esp
  8033b2:	ff 75 e8             	pushl  -0x18(%ebp)
  8033b5:	e8 4b fd ff ff       	call   803105 <free>
  8033ba:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033bd:	b8 00 00 00 00       	mov    $0x0,%eax
  8033c2:	eb 03                	jmp    8033c7 <smalloc+0xa8>
	}
	return va;
  8033c4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8033c7:	c9                   	leave  
  8033c8:	c3                   	ret    

008033c9 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8033c9:	55                   	push   %ebp
  8033ca:	89 e5                	mov    %esp,%ebp
  8033cc:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033cf:	e8 de f8 ff ff       	call   802cb2 <uheap_init>
	//==============================================================
	int size = 0;
  8033d4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8033db:	8b 45 08             	mov    0x8(%ebp),%eax
  8033de:	83 ec 04             	sub    $0x4,%esp
  8033e1:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8033e4:	52                   	push   %edx
  8033e5:	ff 75 0c             	pushl  0xc(%ebp)
  8033e8:	50                   	push   %eax
  8033e9:	e8 be 02 00 00       	call   8036ac <sys_get_share_info>
  8033ee:	83 c4 10             	add    $0x10,%esp
  8033f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8033f4:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8033f8:	75 07                	jne    803401 <sget+0x38>
  8033fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ff:	eb 6b                	jmp    80346c <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  803401:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803408:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80340b:	89 c2                	mov    %eax,%edx
  80340d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803410:	01 d0                	add    %edx,%eax
  803412:	48                   	dec    %eax
  803413:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803416:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803419:	ba 00 00 00 00       	mov    $0x0,%edx
  80341e:	f7 75 f0             	divl   -0x10(%ebp)
  803421:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803424:	29 d0                	sub    %edx,%eax
  803426:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803429:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80342c:	83 ec 0c             	sub    $0xc,%esp
  80342f:	50                   	push   %eax
  803430:	e8 8a fa ff ff       	call   802ebf <malloc>
  803435:	83 c4 10             	add    $0x10,%esp
  803438:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80343b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80343f:	75 07                	jne    803448 <sget+0x7f>
  803441:	b8 00 00 00 00       	mov    $0x0,%eax
  803446:	eb 24                	jmp    80346c <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803448:	83 ec 08             	sub    $0x8,%esp
  80344b:	ff 75 e8             	pushl  -0x18(%ebp)
  80344e:	ff 75 f4             	pushl  -0xc(%ebp)
  803451:	e8 74 02 00 00       	call   8036ca <sys_get_shared_object>
  803456:	83 c4 10             	add    $0x10,%esp
  803459:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80345c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803460:	75 05                	jne    803467 <sget+0x9e>
  803462:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803465:	eb 05                	jmp    80346c <sget+0xa3>
	else return NULL;
  803467:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80346c:	c9                   	leave  
  80346d:	c3                   	ret    

0080346e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80346e:	55                   	push   %ebp
  80346f:	89 e5                	mov    %esp,%ebp
  803471:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803474:	83 ec 04             	sub    $0x4,%esp
  803477:	68 a8 57 80 00       	push   $0x8057a8
  80347c:	68 0f 01 00 00       	push   $0x10f
  803481:	68 cc 57 80 00       	push   $0x8057cc
  803486:	e8 74 e6 ff ff       	call   801aff <_panic>

0080348b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80348b:	55                   	push   %ebp
  80348c:	89 e5                	mov    %esp,%ebp
  80348e:	57                   	push   %edi
  80348f:	56                   	push   %esi
  803490:	53                   	push   %ebx
  803491:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803494:	8b 45 08             	mov    0x8(%ebp),%eax
  803497:	8b 55 0c             	mov    0xc(%ebp),%edx
  80349a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80349d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8034a0:	8b 7d 18             	mov    0x18(%ebp),%edi
  8034a3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8034a6:	cd 30                	int    $0x30
  8034a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8034ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8034ae:	83 c4 10             	add    $0x10,%esp
  8034b1:	5b                   	pop    %ebx
  8034b2:	5e                   	pop    %esi
  8034b3:	5f                   	pop    %edi
  8034b4:	5d                   	pop    %ebp
  8034b5:	c3                   	ret    

008034b6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8034b6:	55                   	push   %ebp
  8034b7:	89 e5                	mov    %esp,%ebp
  8034b9:	83 ec 04             	sub    $0x4,%esp
  8034bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8034bf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8034c2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8034c5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8034c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8034cc:	6a 00                	push   $0x0
  8034ce:	51                   	push   %ecx
  8034cf:	52                   	push   %edx
  8034d0:	ff 75 0c             	pushl  0xc(%ebp)
  8034d3:	50                   	push   %eax
  8034d4:	6a 00                	push   $0x0
  8034d6:	e8 b0 ff ff ff       	call   80348b <syscall>
  8034db:	83 c4 18             	add    $0x18,%esp
}
  8034de:	90                   	nop
  8034df:	c9                   	leave  
  8034e0:	c3                   	ret    

008034e1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8034e1:	55                   	push   %ebp
  8034e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8034e4:	6a 00                	push   $0x0
  8034e6:	6a 00                	push   $0x0
  8034e8:	6a 00                	push   $0x0
  8034ea:	6a 00                	push   $0x0
  8034ec:	6a 00                	push   $0x0
  8034ee:	6a 02                	push   $0x2
  8034f0:	e8 96 ff ff ff       	call   80348b <syscall>
  8034f5:	83 c4 18             	add    $0x18,%esp
}
  8034f8:	c9                   	leave  
  8034f9:	c3                   	ret    

008034fa <sys_lock_cons>:

void sys_lock_cons(void)
{
  8034fa:	55                   	push   %ebp
  8034fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8034fd:	6a 00                	push   $0x0
  8034ff:	6a 00                	push   $0x0
  803501:	6a 00                	push   $0x0
  803503:	6a 00                	push   $0x0
  803505:	6a 00                	push   $0x0
  803507:	6a 03                	push   $0x3
  803509:	e8 7d ff ff ff       	call   80348b <syscall>
  80350e:	83 c4 18             	add    $0x18,%esp
}
  803511:	90                   	nop
  803512:	c9                   	leave  
  803513:	c3                   	ret    

00803514 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803514:	55                   	push   %ebp
  803515:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803517:	6a 00                	push   $0x0
  803519:	6a 00                	push   $0x0
  80351b:	6a 00                	push   $0x0
  80351d:	6a 00                	push   $0x0
  80351f:	6a 00                	push   $0x0
  803521:	6a 04                	push   $0x4
  803523:	e8 63 ff ff ff       	call   80348b <syscall>
  803528:	83 c4 18             	add    $0x18,%esp
}
  80352b:	90                   	nop
  80352c:	c9                   	leave  
  80352d:	c3                   	ret    

0080352e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80352e:	55                   	push   %ebp
  80352f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803531:	8b 55 0c             	mov    0xc(%ebp),%edx
  803534:	8b 45 08             	mov    0x8(%ebp),%eax
  803537:	6a 00                	push   $0x0
  803539:	6a 00                	push   $0x0
  80353b:	6a 00                	push   $0x0
  80353d:	52                   	push   %edx
  80353e:	50                   	push   %eax
  80353f:	6a 08                	push   $0x8
  803541:	e8 45 ff ff ff       	call   80348b <syscall>
  803546:	83 c4 18             	add    $0x18,%esp
}
  803549:	c9                   	leave  
  80354a:	c3                   	ret    

0080354b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80354b:	55                   	push   %ebp
  80354c:	89 e5                	mov    %esp,%ebp
  80354e:	56                   	push   %esi
  80354f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803550:	8b 75 18             	mov    0x18(%ebp),%esi
  803553:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803556:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803559:	8b 55 0c             	mov    0xc(%ebp),%edx
  80355c:	8b 45 08             	mov    0x8(%ebp),%eax
  80355f:	56                   	push   %esi
  803560:	53                   	push   %ebx
  803561:	51                   	push   %ecx
  803562:	52                   	push   %edx
  803563:	50                   	push   %eax
  803564:	6a 09                	push   $0x9
  803566:	e8 20 ff ff ff       	call   80348b <syscall>
  80356b:	83 c4 18             	add    $0x18,%esp
}
  80356e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803571:	5b                   	pop    %ebx
  803572:	5e                   	pop    %esi
  803573:	5d                   	pop    %ebp
  803574:	c3                   	ret    

00803575 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803575:	55                   	push   %ebp
  803576:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803578:	6a 00                	push   $0x0
  80357a:	6a 00                	push   $0x0
  80357c:	6a 00                	push   $0x0
  80357e:	6a 00                	push   $0x0
  803580:	ff 75 08             	pushl  0x8(%ebp)
  803583:	6a 0a                	push   $0xa
  803585:	e8 01 ff ff ff       	call   80348b <syscall>
  80358a:	83 c4 18             	add    $0x18,%esp
}
  80358d:	c9                   	leave  
  80358e:	c3                   	ret    

0080358f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80358f:	55                   	push   %ebp
  803590:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803592:	6a 00                	push   $0x0
  803594:	6a 00                	push   $0x0
  803596:	6a 00                	push   $0x0
  803598:	ff 75 0c             	pushl  0xc(%ebp)
  80359b:	ff 75 08             	pushl  0x8(%ebp)
  80359e:	6a 0b                	push   $0xb
  8035a0:	e8 e6 fe ff ff       	call   80348b <syscall>
  8035a5:	83 c4 18             	add    $0x18,%esp
}
  8035a8:	c9                   	leave  
  8035a9:	c3                   	ret    

008035aa <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8035aa:	55                   	push   %ebp
  8035ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8035ad:	6a 00                	push   $0x0
  8035af:	6a 00                	push   $0x0
  8035b1:	6a 00                	push   $0x0
  8035b3:	6a 00                	push   $0x0
  8035b5:	6a 00                	push   $0x0
  8035b7:	6a 0c                	push   $0xc
  8035b9:	e8 cd fe ff ff       	call   80348b <syscall>
  8035be:	83 c4 18             	add    $0x18,%esp
}
  8035c1:	c9                   	leave  
  8035c2:	c3                   	ret    

008035c3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8035c3:	55                   	push   %ebp
  8035c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8035c6:	6a 00                	push   $0x0
  8035c8:	6a 00                	push   $0x0
  8035ca:	6a 00                	push   $0x0
  8035cc:	6a 00                	push   $0x0
  8035ce:	6a 00                	push   $0x0
  8035d0:	6a 0d                	push   $0xd
  8035d2:	e8 b4 fe ff ff       	call   80348b <syscall>
  8035d7:	83 c4 18             	add    $0x18,%esp
}
  8035da:	c9                   	leave  
  8035db:	c3                   	ret    

008035dc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8035dc:	55                   	push   %ebp
  8035dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8035df:	6a 00                	push   $0x0
  8035e1:	6a 00                	push   $0x0
  8035e3:	6a 00                	push   $0x0
  8035e5:	6a 00                	push   $0x0
  8035e7:	6a 00                	push   $0x0
  8035e9:	6a 0e                	push   $0xe
  8035eb:	e8 9b fe ff ff       	call   80348b <syscall>
  8035f0:	83 c4 18             	add    $0x18,%esp
}
  8035f3:	c9                   	leave  
  8035f4:	c3                   	ret    

008035f5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8035f5:	55                   	push   %ebp
  8035f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8035f8:	6a 00                	push   $0x0
  8035fa:	6a 00                	push   $0x0
  8035fc:	6a 00                	push   $0x0
  8035fe:	6a 00                	push   $0x0
  803600:	6a 00                	push   $0x0
  803602:	6a 0f                	push   $0xf
  803604:	e8 82 fe ff ff       	call   80348b <syscall>
  803609:	83 c4 18             	add    $0x18,%esp
}
  80360c:	c9                   	leave  
  80360d:	c3                   	ret    

0080360e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80360e:	55                   	push   %ebp
  80360f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803611:	6a 00                	push   $0x0
  803613:	6a 00                	push   $0x0
  803615:	6a 00                	push   $0x0
  803617:	6a 00                	push   $0x0
  803619:	ff 75 08             	pushl  0x8(%ebp)
  80361c:	6a 10                	push   $0x10
  80361e:	e8 68 fe ff ff       	call   80348b <syscall>
  803623:	83 c4 18             	add    $0x18,%esp
}
  803626:	c9                   	leave  
  803627:	c3                   	ret    

00803628 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803628:	55                   	push   %ebp
  803629:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80362b:	6a 00                	push   $0x0
  80362d:	6a 00                	push   $0x0
  80362f:	6a 00                	push   $0x0
  803631:	6a 00                	push   $0x0
  803633:	6a 00                	push   $0x0
  803635:	6a 11                	push   $0x11
  803637:	e8 4f fe ff ff       	call   80348b <syscall>
  80363c:	83 c4 18             	add    $0x18,%esp
}
  80363f:	90                   	nop
  803640:	c9                   	leave  
  803641:	c3                   	ret    

00803642 <sys_cputc>:

void
sys_cputc(const char c)
{
  803642:	55                   	push   %ebp
  803643:	89 e5                	mov    %esp,%ebp
  803645:	83 ec 04             	sub    $0x4,%esp
  803648:	8b 45 08             	mov    0x8(%ebp),%eax
  80364b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80364e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803652:	6a 00                	push   $0x0
  803654:	6a 00                	push   $0x0
  803656:	6a 00                	push   $0x0
  803658:	6a 00                	push   $0x0
  80365a:	50                   	push   %eax
  80365b:	6a 01                	push   $0x1
  80365d:	e8 29 fe ff ff       	call   80348b <syscall>
  803662:	83 c4 18             	add    $0x18,%esp
}
  803665:	90                   	nop
  803666:	c9                   	leave  
  803667:	c3                   	ret    

00803668 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803668:	55                   	push   %ebp
  803669:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80366b:	6a 00                	push   $0x0
  80366d:	6a 00                	push   $0x0
  80366f:	6a 00                	push   $0x0
  803671:	6a 00                	push   $0x0
  803673:	6a 00                	push   $0x0
  803675:	6a 14                	push   $0x14
  803677:	e8 0f fe ff ff       	call   80348b <syscall>
  80367c:	83 c4 18             	add    $0x18,%esp
}
  80367f:	90                   	nop
  803680:	c9                   	leave  
  803681:	c3                   	ret    

00803682 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803682:	55                   	push   %ebp
  803683:	89 e5                	mov    %esp,%ebp
  803685:	83 ec 04             	sub    $0x4,%esp
  803688:	8b 45 10             	mov    0x10(%ebp),%eax
  80368b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80368e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803691:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803695:	8b 45 08             	mov    0x8(%ebp),%eax
  803698:	6a 00                	push   $0x0
  80369a:	51                   	push   %ecx
  80369b:	52                   	push   %edx
  80369c:	ff 75 0c             	pushl  0xc(%ebp)
  80369f:	50                   	push   %eax
  8036a0:	6a 15                	push   $0x15
  8036a2:	e8 e4 fd ff ff       	call   80348b <syscall>
  8036a7:	83 c4 18             	add    $0x18,%esp
}
  8036aa:	c9                   	leave  
  8036ab:	c3                   	ret    

008036ac <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8036ac:	55                   	push   %ebp
  8036ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8036af:	8b 55 10             	mov    0x10(%ebp),%edx
  8036b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036b5:	6a 00                	push   $0x0
  8036b7:	6a 00                	push   $0x0
  8036b9:	52                   	push   %edx
  8036ba:	50                   	push   %eax
  8036bb:	ff 75 08             	pushl  0x8(%ebp)
  8036be:	6a 16                	push   $0x16
  8036c0:	e8 c6 fd ff ff       	call   80348b <syscall>
  8036c5:	83 c4 18             	add    $0x18,%esp
}
  8036c8:	c9                   	leave  
  8036c9:	c3                   	ret    

008036ca <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8036ca:	55                   	push   %ebp
  8036cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8036d3:	6a 00                	push   $0x0
  8036d5:	6a 00                	push   $0x0
  8036d7:	6a 00                	push   $0x0
  8036d9:	52                   	push   %edx
  8036da:	50                   	push   %eax
  8036db:	6a 17                	push   $0x17
  8036dd:	e8 a9 fd ff ff       	call   80348b <syscall>
  8036e2:	83 c4 18             	add    $0x18,%esp
}
  8036e5:	c9                   	leave  
  8036e6:	c3                   	ret    

008036e7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8036e7:	55                   	push   %ebp
  8036e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f0:	6a 00                	push   $0x0
  8036f2:	6a 00                	push   $0x0
  8036f4:	6a 00                	push   $0x0
  8036f6:	52                   	push   %edx
  8036f7:	50                   	push   %eax
  8036f8:	6a 18                	push   $0x18
  8036fa:	e8 8c fd ff ff       	call   80348b <syscall>
  8036ff:	83 c4 18             	add    $0x18,%esp
}
  803702:	c9                   	leave  
  803703:	c3                   	ret    

00803704 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803704:	55                   	push   %ebp
  803705:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803707:	8b 45 08             	mov    0x8(%ebp),%eax
  80370a:	6a 00                	push   $0x0
  80370c:	ff 75 14             	pushl  0x14(%ebp)
  80370f:	ff 75 10             	pushl  0x10(%ebp)
  803712:	ff 75 0c             	pushl  0xc(%ebp)
  803715:	50                   	push   %eax
  803716:	6a 19                	push   $0x19
  803718:	e8 6e fd ff ff       	call   80348b <syscall>
  80371d:	83 c4 18             	add    $0x18,%esp
}
  803720:	c9                   	leave  
  803721:	c3                   	ret    

00803722 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803722:	55                   	push   %ebp
  803723:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803725:	8b 45 08             	mov    0x8(%ebp),%eax
  803728:	6a 00                	push   $0x0
  80372a:	6a 00                	push   $0x0
  80372c:	6a 00                	push   $0x0
  80372e:	6a 00                	push   $0x0
  803730:	50                   	push   %eax
  803731:	6a 1a                	push   $0x1a
  803733:	e8 53 fd ff ff       	call   80348b <syscall>
  803738:	83 c4 18             	add    $0x18,%esp
}
  80373b:	90                   	nop
  80373c:	c9                   	leave  
  80373d:	c3                   	ret    

0080373e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80373e:	55                   	push   %ebp
  80373f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803741:	8b 45 08             	mov    0x8(%ebp),%eax
  803744:	6a 00                	push   $0x0
  803746:	6a 00                	push   $0x0
  803748:	6a 00                	push   $0x0
  80374a:	6a 00                	push   $0x0
  80374c:	50                   	push   %eax
  80374d:	6a 1b                	push   $0x1b
  80374f:	e8 37 fd ff ff       	call   80348b <syscall>
  803754:	83 c4 18             	add    $0x18,%esp
}
  803757:	c9                   	leave  
  803758:	c3                   	ret    

00803759 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803759:	55                   	push   %ebp
  80375a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80375c:	6a 00                	push   $0x0
  80375e:	6a 00                	push   $0x0
  803760:	6a 00                	push   $0x0
  803762:	6a 00                	push   $0x0
  803764:	6a 00                	push   $0x0
  803766:	6a 05                	push   $0x5
  803768:	e8 1e fd ff ff       	call   80348b <syscall>
  80376d:	83 c4 18             	add    $0x18,%esp
}
  803770:	c9                   	leave  
  803771:	c3                   	ret    

00803772 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803772:	55                   	push   %ebp
  803773:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803775:	6a 00                	push   $0x0
  803777:	6a 00                	push   $0x0
  803779:	6a 00                	push   $0x0
  80377b:	6a 00                	push   $0x0
  80377d:	6a 00                	push   $0x0
  80377f:	6a 06                	push   $0x6
  803781:	e8 05 fd ff ff       	call   80348b <syscall>
  803786:	83 c4 18             	add    $0x18,%esp
}
  803789:	c9                   	leave  
  80378a:	c3                   	ret    

0080378b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80378b:	55                   	push   %ebp
  80378c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80378e:	6a 00                	push   $0x0
  803790:	6a 00                	push   $0x0
  803792:	6a 00                	push   $0x0
  803794:	6a 00                	push   $0x0
  803796:	6a 00                	push   $0x0
  803798:	6a 07                	push   $0x7
  80379a:	e8 ec fc ff ff       	call   80348b <syscall>
  80379f:	83 c4 18             	add    $0x18,%esp
}
  8037a2:	c9                   	leave  
  8037a3:	c3                   	ret    

008037a4 <sys_exit_env>:


void sys_exit_env(void)
{
  8037a4:	55                   	push   %ebp
  8037a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8037a7:	6a 00                	push   $0x0
  8037a9:	6a 00                	push   $0x0
  8037ab:	6a 00                	push   $0x0
  8037ad:	6a 00                	push   $0x0
  8037af:	6a 00                	push   $0x0
  8037b1:	6a 1c                	push   $0x1c
  8037b3:	e8 d3 fc ff ff       	call   80348b <syscall>
  8037b8:	83 c4 18             	add    $0x18,%esp
}
  8037bb:	90                   	nop
  8037bc:	c9                   	leave  
  8037bd:	c3                   	ret    

008037be <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8037be:	55                   	push   %ebp
  8037bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8037c1:	6a 00                	push   $0x0
  8037c3:	6a 00                	push   $0x0
  8037c5:	ff 75 10             	pushl  0x10(%ebp)
  8037c8:	ff 75 0c             	pushl  0xc(%ebp)
  8037cb:	ff 75 08             	pushl  0x8(%ebp)
  8037ce:	6a 13                	push   $0x13
  8037d0:	e8 b6 fc ff ff       	call   80348b <syscall>
  8037d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8037d8:	90                   	nop
}
  8037d9:	c9                   	leave  
  8037da:	c3                   	ret    

008037db <sys_rcr2>:
uint32 sys_rcr2()
{
  8037db:	55                   	push   %ebp
  8037dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 00                	push   $0x0
  8037e2:	6a 00                	push   $0x0
  8037e4:	6a 00                	push   $0x0
  8037e6:	6a 00                	push   $0x0
  8037e8:	6a 1e                	push   $0x1e
  8037ea:	e8 9c fc ff ff       	call   80348b <syscall>
  8037ef:	83 c4 18             	add    $0x18,%esp
}
  8037f2:	c9                   	leave  
  8037f3:	c3                   	ret    

008037f4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8037f4:	55                   	push   %ebp
  8037f5:	89 e5                	mov    %esp,%ebp
  8037f7:	83 ec 04             	sub    $0x4,%esp
  8037fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8037fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803800:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803804:	6a 00                	push   $0x0
  803806:	6a 00                	push   $0x0
  803808:	6a 00                	push   $0x0
  80380a:	6a 00                	push   $0x0
  80380c:	50                   	push   %eax
  80380d:	6a 1f                	push   $0x1f
  80380f:	e8 77 fc ff ff       	call   80348b <syscall>
  803814:	83 c4 18             	add    $0x18,%esp
	return ;
  803817:	90                   	nop
}
  803818:	c9                   	leave  
  803819:	c3                   	ret    

0080381a <rsttst>:
void rsttst()
{
  80381a:	55                   	push   %ebp
  80381b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80381d:	6a 00                	push   $0x0
  80381f:	6a 00                	push   $0x0
  803821:	6a 00                	push   $0x0
  803823:	6a 00                	push   $0x0
  803825:	6a 00                	push   $0x0
  803827:	6a 21                	push   $0x21
  803829:	e8 5d fc ff ff       	call   80348b <syscall>
  80382e:	83 c4 18             	add    $0x18,%esp
	return ;
  803831:	90                   	nop
}
  803832:	c9                   	leave  
  803833:	c3                   	ret    

00803834 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803834:	55                   	push   %ebp
  803835:	89 e5                	mov    %esp,%ebp
  803837:	83 ec 04             	sub    $0x4,%esp
  80383a:	8b 45 14             	mov    0x14(%ebp),%eax
  80383d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803840:	8b 55 18             	mov    0x18(%ebp),%edx
  803843:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803847:	52                   	push   %edx
  803848:	50                   	push   %eax
  803849:	ff 75 10             	pushl  0x10(%ebp)
  80384c:	ff 75 0c             	pushl  0xc(%ebp)
  80384f:	ff 75 08             	pushl  0x8(%ebp)
  803852:	6a 20                	push   $0x20
  803854:	e8 32 fc ff ff       	call   80348b <syscall>
  803859:	83 c4 18             	add    $0x18,%esp
	return ;
  80385c:	90                   	nop
}
  80385d:	c9                   	leave  
  80385e:	c3                   	ret    

0080385f <chktst>:
void chktst(uint32 n)
{
  80385f:	55                   	push   %ebp
  803860:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803862:	6a 00                	push   $0x0
  803864:	6a 00                	push   $0x0
  803866:	6a 00                	push   $0x0
  803868:	6a 00                	push   $0x0
  80386a:	ff 75 08             	pushl  0x8(%ebp)
  80386d:	6a 22                	push   $0x22
  80386f:	e8 17 fc ff ff       	call   80348b <syscall>
  803874:	83 c4 18             	add    $0x18,%esp
	return ;
  803877:	90                   	nop
}
  803878:	c9                   	leave  
  803879:	c3                   	ret    

0080387a <inctst>:

void inctst()
{
  80387a:	55                   	push   %ebp
  80387b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	6a 00                	push   $0x0
  803885:	6a 00                	push   $0x0
  803887:	6a 23                	push   $0x23
  803889:	e8 fd fb ff ff       	call   80348b <syscall>
  80388e:	83 c4 18             	add    $0x18,%esp
	return ;
  803891:	90                   	nop
}
  803892:	c9                   	leave  
  803893:	c3                   	ret    

00803894 <gettst>:
uint32 gettst()
{
  803894:	55                   	push   %ebp
  803895:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	6a 00                	push   $0x0
  80389f:	6a 00                	push   $0x0
  8038a1:	6a 24                	push   $0x24
  8038a3:	e8 e3 fb ff ff       	call   80348b <syscall>
  8038a8:	83 c4 18             	add    $0x18,%esp
}
  8038ab:	c9                   	leave  
  8038ac:	c3                   	ret    

008038ad <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8038ad:	55                   	push   %ebp
  8038ae:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8038b0:	6a 00                	push   $0x0
  8038b2:	6a 00                	push   $0x0
  8038b4:	6a 00                	push   $0x0
  8038b6:	6a 00                	push   $0x0
  8038b8:	6a 00                	push   $0x0
  8038ba:	6a 25                	push   $0x25
  8038bc:	e8 ca fb ff ff       	call   80348b <syscall>
  8038c1:	83 c4 18             	add    $0x18,%esp
  8038c4:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  8038c9:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  8038ce:	c9                   	leave  
  8038cf:	c3                   	ret    

008038d0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8038d0:	55                   	push   %ebp
  8038d1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8038d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8038d6:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8038db:	6a 00                	push   $0x0
  8038dd:	6a 00                	push   $0x0
  8038df:	6a 00                	push   $0x0
  8038e1:	6a 00                	push   $0x0
  8038e3:	ff 75 08             	pushl  0x8(%ebp)
  8038e6:	6a 26                	push   $0x26
  8038e8:	e8 9e fb ff ff       	call   80348b <syscall>
  8038ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8038f0:	90                   	nop
}
  8038f1:	c9                   	leave  
  8038f2:	c3                   	ret    

008038f3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8038f3:	55                   	push   %ebp
  8038f4:	89 e5                	mov    %esp,%ebp
  8038f6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8038f7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  803900:	8b 45 08             	mov    0x8(%ebp),%eax
  803903:	6a 00                	push   $0x0
  803905:	53                   	push   %ebx
  803906:	51                   	push   %ecx
  803907:	52                   	push   %edx
  803908:	50                   	push   %eax
  803909:	6a 27                	push   $0x27
  80390b:	e8 7b fb ff ff       	call   80348b <syscall>
  803910:	83 c4 18             	add    $0x18,%esp
}
  803913:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803916:	c9                   	leave  
  803917:	c3                   	ret    

00803918 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803918:	55                   	push   %ebp
  803919:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80391b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80391e:	8b 45 08             	mov    0x8(%ebp),%eax
  803921:	6a 00                	push   $0x0
  803923:	6a 00                	push   $0x0
  803925:	6a 00                	push   $0x0
  803927:	52                   	push   %edx
  803928:	50                   	push   %eax
  803929:	6a 28                	push   $0x28
  80392b:	e8 5b fb ff ff       	call   80348b <syscall>
  803930:	83 c4 18             	add    $0x18,%esp
}
  803933:	c9                   	leave  
  803934:	c3                   	ret    

00803935 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803935:	55                   	push   %ebp
  803936:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803938:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80393b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80393e:	8b 45 08             	mov    0x8(%ebp),%eax
  803941:	6a 00                	push   $0x0
  803943:	51                   	push   %ecx
  803944:	ff 75 10             	pushl  0x10(%ebp)
  803947:	52                   	push   %edx
  803948:	50                   	push   %eax
  803949:	6a 29                	push   $0x29
  80394b:	e8 3b fb ff ff       	call   80348b <syscall>
  803950:	83 c4 18             	add    $0x18,%esp
}
  803953:	c9                   	leave  
  803954:	c3                   	ret    

00803955 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803955:	55                   	push   %ebp
  803956:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803958:	6a 00                	push   $0x0
  80395a:	6a 00                	push   $0x0
  80395c:	ff 75 10             	pushl  0x10(%ebp)
  80395f:	ff 75 0c             	pushl  0xc(%ebp)
  803962:	ff 75 08             	pushl  0x8(%ebp)
  803965:	6a 12                	push   $0x12
  803967:	e8 1f fb ff ff       	call   80348b <syscall>
  80396c:	83 c4 18             	add    $0x18,%esp
	return ;
  80396f:	90                   	nop
}
  803970:	c9                   	leave  
  803971:	c3                   	ret    

00803972 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803972:	55                   	push   %ebp
  803973:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803975:	8b 55 0c             	mov    0xc(%ebp),%edx
  803978:	8b 45 08             	mov    0x8(%ebp),%eax
  80397b:	6a 00                	push   $0x0
  80397d:	6a 00                	push   $0x0
  80397f:	6a 00                	push   $0x0
  803981:	52                   	push   %edx
  803982:	50                   	push   %eax
  803983:	6a 2a                	push   $0x2a
  803985:	e8 01 fb ff ff       	call   80348b <syscall>
  80398a:	83 c4 18             	add    $0x18,%esp
	return;
  80398d:	90                   	nop
}
  80398e:	c9                   	leave  
  80398f:	c3                   	ret    

00803990 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803990:	55                   	push   %ebp
  803991:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803993:	6a 00                	push   $0x0
  803995:	6a 00                	push   $0x0
  803997:	6a 00                	push   $0x0
  803999:	6a 00                	push   $0x0
  80399b:	6a 00                	push   $0x0
  80399d:	6a 2b                	push   $0x2b
  80399f:	e8 e7 fa ff ff       	call   80348b <syscall>
  8039a4:	83 c4 18             	add    $0x18,%esp
}
  8039a7:	c9                   	leave  
  8039a8:	c3                   	ret    

008039a9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8039a9:	55                   	push   %ebp
  8039aa:	89 e5                	mov    %esp,%ebp
  8039ac:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8039af:	83 ec 04             	sub    $0x4,%esp
  8039b2:	68 d8 57 80 00       	push   $0x8057d8
  8039b7:	68 0a 01 00 00       	push   $0x10a
  8039bc:	68 e8 57 80 00       	push   $0x8057e8
  8039c1:	e8 39 e1 ff ff       	call   801aff <_panic>

008039c6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8039c6:	55                   	push   %ebp
  8039c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8039c9:	6a 00                	push   $0x0
  8039cb:	6a 00                	push   $0x0
  8039cd:	6a 00                	push   $0x0
  8039cf:	ff 75 0c             	pushl  0xc(%ebp)
  8039d2:	ff 75 08             	pushl  0x8(%ebp)
  8039d5:	6a 33                	push   $0x33
  8039d7:	e8 af fa ff ff       	call   80348b <syscall>
  8039dc:	83 c4 18             	add    $0x18,%esp
	return;
  8039df:	90                   	nop
}
  8039e0:	c9                   	leave  
  8039e1:	c3                   	ret    

008039e2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8039e2:	55                   	push   %ebp
  8039e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8039e5:	6a 00                	push   $0x0
  8039e7:	6a 00                	push   $0x0
  8039e9:	6a 00                	push   $0x0
  8039eb:	ff 75 0c             	pushl  0xc(%ebp)
  8039ee:	ff 75 08             	pushl  0x8(%ebp)
  8039f1:	6a 34                	push   $0x34
  8039f3:	e8 93 fa ff ff       	call   80348b <syscall>
  8039f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8039fb:	90                   	nop
}
  8039fc:	c9                   	leave  
  8039fd:	c3                   	ret    

008039fe <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8039fe:	55                   	push   %ebp
  8039ff:	89 e5                	mov    %esp,%ebp
  803a01:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803a04:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803a0b:	eb 36                	jmp    803a43 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803a0d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a10:	c1 e0 04             	shl    $0x4,%eax
  803a13:	05 60 62 94 00       	add    $0x946260,%eax
  803a18:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a21:	c1 e0 04             	shl    $0x4,%eax
  803a24:	05 64 62 94 00       	add    $0x946264,%eax
  803a29:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a32:	c1 e0 04             	shl    $0x4,%eax
  803a35:	05 6c 62 94 00       	add    $0x94626c,%eax
  803a3a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803a40:	ff 45 fc             	incl   -0x4(%ebp)
  803a43:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803a47:	7e c4                	jle    803a0d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803a49:	90                   	nop
  803a4a:	c9                   	leave  
  803a4b:	c3                   	ret    

00803a4c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803a4c:	55                   	push   %ebp
  803a4d:	89 e5                	mov    %esp,%ebp
  803a4f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a52:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803a59:	eb 24                	jmp    803a7f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803a5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a5e:	c1 e0 04             	shl    $0x4,%eax
  803a61:	05 6c 62 94 00       	add    $0x94626c,%eax
  803a66:	8b 00                	mov    (%eax),%eax
  803a68:	83 ec 04             	sub    $0x4,%esp
  803a6b:	50                   	push   %eax
  803a6c:	ff 75 f4             	pushl  -0xc(%ebp)
  803a6f:	68 f8 57 80 00       	push   $0x8057f8
  803a74:	e8 54 e3 ff ff       	call   801dcd <cprintf>
  803a79:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a7c:	ff 45 f4             	incl   -0xc(%ebp)
  803a7f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803a83:	7e d6                	jle    803a5b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803a85:	90                   	nop
  803a86:	c9                   	leave  
  803a87:	c3                   	ret    

00803a88 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803a88:	55                   	push   %ebp
  803a89:	89 e5                	mov    %esp,%ebp
  803a8b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803a8e:	8b 45 08             	mov    0x8(%ebp),%eax
  803a91:	83 e8 0a             	sub    $0xa,%eax
  803a94:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803a97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a9a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803a9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803aa0:	8a 00                	mov    (%eax),%al
  803aa2:	0f b6 c0             	movzbl %al,%eax
  803aa5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803aa8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aab:	ba 01 00 00 00       	mov    $0x1,%edx
  803ab0:	88 c1                	mov    %al,%cl
  803ab2:	d3 e2                	shl    %cl,%edx
  803ab4:	89 d0                	mov    %edx,%eax

}
  803ab6:	c9                   	leave  
  803ab7:	c3                   	ret    

00803ab8 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ab8:	55                   	push   %ebp
  803ab9:	89 e5                	mov    %esp,%ebp
  803abb:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803abe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803ac2:	75 0a                	jne    803ace <alloc_block+0x16>
  803ac4:	b8 00 00 00 00       	mov    $0x0,%eax
  803ac9:	e9 9e 04 00 00       	jmp    803f6c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803ace:	8b 45 08             	mov    0x8(%ebp),%eax
  803ad1:	83 c0 0a             	add    $0xa,%eax
  803ad4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ad7:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803ade:	eb 1e                	jmp    803afe <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803ae0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ae3:	ba 01 00 00 00       	mov    $0x1,%edx
  803ae8:	88 c1                	mov    %al,%cl
  803aea:	d3 e2                	shl    %cl,%edx
  803aec:	89 d0                	mov    %edx,%eax
  803aee:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803af1:	72 08                	jb     803afb <alloc_block+0x43>
			level=i;
  803af3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803af6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803af9:	eb 09                	jmp    803b04 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803afb:	ff 45 f0             	incl   -0x10(%ebp)
  803afe:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803b02:	7e dc                	jle    803ae0 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803b04:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803b0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b0e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803b11:	eb 23                	jmp    803b36 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803b13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b16:	c1 e0 04             	shl    $0x4,%eax
  803b19:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b1e:	8b 00                	mov    (%eax),%eax
  803b20:	85 c0                	test   %eax,%eax
  803b22:	74 0f                	je     803b33 <alloc_block+0x7b>
			found = 1;
  803b24:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803b2b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b2e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803b31:	eb 09                	jmp    803b3c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803b33:	ff 45 e4             	incl   -0x1c(%ebp)
  803b36:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803b3a:	7e d7                	jle    803b13 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803b3c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b40:	0f 85 4e 03 00 00    	jne    803e94 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803b46:	e8 f7 f2 ff ff       	call   802e42 <create_buddy_space>
  803b4b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803b4e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803b52:	75 0a                	jne    803b5e <alloc_block+0xa6>
  803b54:	b8 00 00 00 00       	mov    $0x0,%eax
  803b59:	e9 0e 04 00 00       	jmp    803f6c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803b5e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b61:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803b64:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b67:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803b6a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803b6d:	05 00 08 00 00       	add    $0x800,%eax
  803b72:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803b75:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803b78:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803b7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b7e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803b82:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b85:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803b88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b8b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803b8f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b92:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803b95:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803b99:	75 14                	jne    803baf <alloc_block+0xf7>
  803b9b:	83 ec 04             	sub    $0x4,%esp
  803b9e:	68 08 58 80 00       	push   $0x805808
  803ba3:	6a 5a                	push   $0x5a
  803ba5:	68 2b 58 80 00       	push   $0x80582b
  803baa:	e8 50 df ff ff       	call   801aff <_panic>
  803baf:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803bb5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bb8:	89 50 02             	mov    %edx,0x2(%eax)
  803bbb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bbe:	8b 40 02             	mov    0x2(%eax),%eax
  803bc1:	85 c0                	test   %eax,%eax
  803bc3:	74 0d                	je     803bd2 <alloc_block+0x11a>
  803bc5:	a1 10 63 94 00       	mov    0x946310,%eax
  803bca:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803bcd:	89 50 06             	mov    %edx,0x6(%eax)
  803bd0:	eb 08                	jmp    803bda <alloc_block+0x122>
  803bd2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bd5:	a3 14 63 94 00       	mov    %eax,0x946314
  803bda:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bdd:	a3 10 63 94 00       	mov    %eax,0x946310
  803be2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803be5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803bec:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803bf1:	40                   	inc    %eax
  803bf2:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803bf7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803bfb:	75 14                	jne    803c11 <alloc_block+0x159>
  803bfd:	83 ec 04             	sub    $0x4,%esp
  803c00:	68 08 58 80 00       	push   $0x805808
  803c05:	6a 5b                	push   $0x5b
  803c07:	68 2b 58 80 00       	push   $0x80582b
  803c0c:	e8 ee de ff ff       	call   801aff <_panic>
  803c11:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803c17:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c1a:	89 50 02             	mov    %edx,0x2(%eax)
  803c1d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c20:	8b 40 02             	mov    0x2(%eax),%eax
  803c23:	85 c0                	test   %eax,%eax
  803c25:	74 0d                	je     803c34 <alloc_block+0x17c>
  803c27:	a1 10 63 94 00       	mov    0x946310,%eax
  803c2c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c2f:	89 50 06             	mov    %edx,0x6(%eax)
  803c32:	eb 08                	jmp    803c3c <alloc_block+0x184>
  803c34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c37:	a3 14 63 94 00       	mov    %eax,0x946314
  803c3c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c3f:	a3 10 63 94 00       	mov    %eax,0x946310
  803c44:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c47:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c4e:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803c53:	40                   	inc    %eax
  803c54:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803c59:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803c60:	e9 2f 02 00 00       	jmp    803e94 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803c65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c68:	c1 e0 04             	shl    $0x4,%eax
  803c6b:	05 60 62 94 00       	add    $0x946260,%eax
  803c70:	8b 00                	mov    (%eax),%eax
  803c72:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803c75:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803c79:	75 14                	jne    803c8f <alloc_block+0x1d7>
  803c7b:	83 ec 04             	sub    $0x4,%esp
  803c7e:	68 43 58 80 00       	push   $0x805843
  803c83:	6a 62                	push   $0x62
  803c85:	68 2b 58 80 00       	push   $0x80582b
  803c8a:	e8 70 de ff ff       	call   801aff <_panic>
  803c8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c92:	8b 40 02             	mov    0x2(%eax),%eax
  803c95:	85 c0                	test   %eax,%eax
  803c97:	74 11                	je     803caa <alloc_block+0x1f2>
  803c99:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c9c:	8b 40 02             	mov    0x2(%eax),%eax
  803c9f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ca2:	8b 52 06             	mov    0x6(%edx),%edx
  803ca5:	89 50 06             	mov    %edx,0x6(%eax)
  803ca8:	eb 14                	jmp    803cbe <alloc_block+0x206>
  803caa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cad:	8b 40 06             	mov    0x6(%eax),%eax
  803cb0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803cb3:	c1 e2 04             	shl    $0x4,%edx
  803cb6:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803cbc:	89 02                	mov    %eax,(%edx)
  803cbe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cc1:	8b 40 06             	mov    0x6(%eax),%eax
  803cc4:	85 c0                	test   %eax,%eax
  803cc6:	74 11                	je     803cd9 <alloc_block+0x221>
  803cc8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ccb:	8b 40 06             	mov    0x6(%eax),%eax
  803cce:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803cd1:	8b 52 02             	mov    0x2(%edx),%edx
  803cd4:	89 50 02             	mov    %edx,0x2(%eax)
  803cd7:	eb 14                	jmp    803ced <alloc_block+0x235>
  803cd9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cdc:	8b 40 02             	mov    0x2(%eax),%eax
  803cdf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803ce2:	c1 e2 04             	shl    $0x4,%edx
  803ce5:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803ceb:	89 02                	mov    %eax,(%edx)
  803ced:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cf0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803cf7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cfa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d01:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d04:	c1 e0 04             	shl    $0x4,%eax
  803d07:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d0c:	8b 00                	mov    (%eax),%eax
  803d0e:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d11:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d14:	c1 e0 04             	shl    $0x4,%eax
  803d17:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d1c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803d1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d21:	48                   	dec    %eax
  803d22:	ba 01 00 00 00       	mov    $0x1,%edx
  803d27:	88 c1                	mov    %al,%cl
  803d29:	d3 e2                	shl    %cl,%edx
  803d2b:	89 d0                	mov    %edx,%eax
  803d2d:	89 c2                	mov    %eax,%edx
  803d2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d32:	31 d0                	xor    %edx,%eax
  803d34:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803d37:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d3a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803d3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d40:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d43:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d46:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803d48:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d4b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803d4f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d52:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803d56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d59:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d5f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803d61:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803d65:	75 14                	jne    803d7b <alloc_block+0x2c3>
  803d67:	83 ec 04             	sub    $0x4,%esp
  803d6a:	68 08 58 80 00       	push   $0x805808
  803d6f:	6a 69                	push   $0x69
  803d71:	68 2b 58 80 00       	push   $0x80582b
  803d76:	e8 84 dd ff ff       	call   801aff <_panic>
  803d7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d7e:	48                   	dec    %eax
  803d7f:	c1 e0 04             	shl    $0x4,%eax
  803d82:	05 60 62 94 00       	add    $0x946260,%eax
  803d87:	8b 10                	mov    (%eax),%edx
  803d89:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d8c:	89 50 02             	mov    %edx,0x2(%eax)
  803d8f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d92:	8b 40 02             	mov    0x2(%eax),%eax
  803d95:	85 c0                	test   %eax,%eax
  803d97:	74 16                	je     803daf <alloc_block+0x2f7>
  803d99:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d9c:	48                   	dec    %eax
  803d9d:	c1 e0 04             	shl    $0x4,%eax
  803da0:	05 60 62 94 00       	add    $0x946260,%eax
  803da5:	8b 00                	mov    (%eax),%eax
  803da7:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803daa:	89 50 06             	mov    %edx,0x6(%eax)
  803dad:	eb 12                	jmp    803dc1 <alloc_block+0x309>
  803daf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803db2:	48                   	dec    %eax
  803db3:	c1 e0 04             	shl    $0x4,%eax
  803db6:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803dbc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dbf:	89 02                	mov    %eax,(%edx)
  803dc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dc4:	48                   	dec    %eax
  803dc5:	c1 e0 04             	shl    $0x4,%eax
  803dc8:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803dce:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dd1:	89 02                	mov    %eax,(%edx)
  803dd3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dd6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ddd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803de0:	48                   	dec    %eax
  803de1:	89 c2                	mov    %eax,%edx
  803de3:	c1 e2 04             	shl    $0x4,%edx
  803de6:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803dec:	8b 12                	mov    (%edx),%edx
  803dee:	42                   	inc    %edx
  803def:	c1 e0 04             	shl    $0x4,%eax
  803df2:	05 6c 62 94 00       	add    $0x94626c,%eax
  803df7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803df9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803dfd:	75 14                	jne    803e13 <alloc_block+0x35b>
  803dff:	83 ec 04             	sub    $0x4,%esp
  803e02:	68 08 58 80 00       	push   $0x805808
  803e07:	6a 6a                	push   $0x6a
  803e09:	68 2b 58 80 00       	push   $0x80582b
  803e0e:	e8 ec dc ff ff       	call   801aff <_panic>
  803e13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e16:	48                   	dec    %eax
  803e17:	c1 e0 04             	shl    $0x4,%eax
  803e1a:	05 60 62 94 00       	add    $0x946260,%eax
  803e1f:	8b 10                	mov    (%eax),%edx
  803e21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e24:	89 50 02             	mov    %edx,0x2(%eax)
  803e27:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e2a:	8b 40 02             	mov    0x2(%eax),%eax
  803e2d:	85 c0                	test   %eax,%eax
  803e2f:	74 16                	je     803e47 <alloc_block+0x38f>
  803e31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e34:	48                   	dec    %eax
  803e35:	c1 e0 04             	shl    $0x4,%eax
  803e38:	05 60 62 94 00       	add    $0x946260,%eax
  803e3d:	8b 00                	mov    (%eax),%eax
  803e3f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e42:	89 50 06             	mov    %edx,0x6(%eax)
  803e45:	eb 12                	jmp    803e59 <alloc_block+0x3a1>
  803e47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e4a:	48                   	dec    %eax
  803e4b:	c1 e0 04             	shl    $0x4,%eax
  803e4e:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803e54:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e57:	89 02                	mov    %eax,(%edx)
  803e59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e5c:	48                   	dec    %eax
  803e5d:	c1 e0 04             	shl    $0x4,%eax
  803e60:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803e66:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e69:	89 02                	mov    %eax,(%edx)
  803e6b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e6e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e78:	48                   	dec    %eax
  803e79:	89 c2                	mov    %eax,%edx
  803e7b:	c1 e2 04             	shl    $0x4,%edx
  803e7e:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803e84:	8b 12                	mov    (%edx),%edx
  803e86:	42                   	inc    %edx
  803e87:	c1 e0 04             	shl    $0x4,%eax
  803e8a:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e8f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803e91:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803e94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e97:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803e9a:	0f 87 c5 fd ff ff    	ja     803c65 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803ea0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ea3:	c1 e0 04             	shl    $0x4,%eax
  803ea6:	05 60 62 94 00       	add    $0x946260,%eax
  803eab:	8b 00                	mov    (%eax),%eax
  803ead:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803eb0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803eb4:	75 14                	jne    803eca <alloc_block+0x412>
  803eb6:	83 ec 04             	sub    $0x4,%esp
  803eb9:	68 43 58 80 00       	push   $0x805843
  803ebe:	6a 6e                	push   $0x6e
  803ec0:	68 2b 58 80 00       	push   $0x80582b
  803ec5:	e8 35 dc ff ff       	call   801aff <_panic>
  803eca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ecd:	8b 40 02             	mov    0x2(%eax),%eax
  803ed0:	85 c0                	test   %eax,%eax
  803ed2:	74 11                	je     803ee5 <alloc_block+0x42d>
  803ed4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ed7:	8b 40 02             	mov    0x2(%eax),%eax
  803eda:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803edd:	8b 52 06             	mov    0x6(%edx),%edx
  803ee0:	89 50 06             	mov    %edx,0x6(%eax)
  803ee3:	eb 14                	jmp    803ef9 <alloc_block+0x441>
  803ee5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ee8:	8b 40 06             	mov    0x6(%eax),%eax
  803eeb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803eee:	c1 e2 04             	shl    $0x4,%edx
  803ef1:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803ef7:	89 02                	mov    %eax,(%edx)
  803ef9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803efc:	8b 40 06             	mov    0x6(%eax),%eax
  803eff:	85 c0                	test   %eax,%eax
  803f01:	74 11                	je     803f14 <alloc_block+0x45c>
  803f03:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f06:	8b 40 06             	mov    0x6(%eax),%eax
  803f09:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803f0c:	8b 52 02             	mov    0x2(%edx),%edx
  803f0f:	89 50 02             	mov    %edx,0x2(%eax)
  803f12:	eb 14                	jmp    803f28 <alloc_block+0x470>
  803f14:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f17:	8b 40 02             	mov    0x2(%eax),%eax
  803f1a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803f1d:	c1 e2 04             	shl    $0x4,%edx
  803f20:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803f26:	89 02                	mov    %eax,(%edx)
  803f28:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f2b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f32:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f3f:	c1 e0 04             	shl    $0x4,%eax
  803f42:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f47:	8b 00                	mov    (%eax),%eax
  803f49:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f4f:	c1 e0 04             	shl    $0x4,%eax
  803f52:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f57:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803f59:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f5c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803f60:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f63:	83 c0 0a             	add    $0xa,%eax
  803f66:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803f69:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803f6c:	c9                   	leave  
  803f6d:	c3                   	ret    

00803f6e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803f6e:	55                   	push   %ebp
  803f6f:	89 e5                	mov    %esp,%ebp
  803f71:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803f74:	8b 45 08             	mov    0x8(%ebp),%eax
  803f77:	83 e8 0a             	sub    $0xa,%eax
  803f7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803f7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f80:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803f83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f86:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803f8a:	e9 1a 01 00 00       	jmp    8040a9 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803f8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f92:	83 c0 0a             	add    $0xa,%eax
  803f95:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803f98:	ff 75 ec             	pushl  -0x14(%ebp)
  803f9b:	e8 e8 fa ff ff       	call   803a88 <get_block_size>
  803fa0:	83 c4 04             	add    $0x4,%esp
  803fa3:	33 45 f4             	xor    -0xc(%ebp),%eax
  803fa6:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803fa9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fac:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803faf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fb2:	8a 40 01             	mov    0x1(%eax),%al
  803fb5:	3c 01                	cmp    $0x1,%al
  803fb7:	0f 85 f9 00 00 00    	jne    8040b6 <free_block+0x148>
  803fbd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fc0:	8a 10                	mov    (%eax),%dl
  803fc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fc5:	8a 00                	mov    (%eax),%al
  803fc7:	38 c2                	cmp    %al,%dl
  803fc9:	0f 85 e7 00 00 00    	jne    8040b6 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803fcf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fd2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803fd5:	73 06                	jae    803fdd <free_block+0x6f>
  803fd7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fda:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803fdd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803fe1:	75 17                	jne    803ffa <free_block+0x8c>
  803fe3:	83 ec 04             	sub    $0x4,%esp
  803fe6:	68 43 58 80 00       	push   $0x805843
  803feb:	68 83 00 00 00       	push   $0x83
  803ff0:	68 2b 58 80 00       	push   $0x80582b
  803ff5:	e8 05 db ff ff       	call   801aff <_panic>
  803ffa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ffd:	8b 40 02             	mov    0x2(%eax),%eax
  804000:	85 c0                	test   %eax,%eax
  804002:	74 11                	je     804015 <free_block+0xa7>
  804004:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804007:	8b 40 02             	mov    0x2(%eax),%eax
  80400a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80400d:	8b 52 06             	mov    0x6(%edx),%edx
  804010:	89 50 06             	mov    %edx,0x6(%eax)
  804013:	eb 19                	jmp    80402e <free_block+0xc0>
  804015:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804018:	8a 00                	mov    (%eax),%al
  80401a:	0f b6 d0             	movzbl %al,%edx
  80401d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804020:	8b 40 06             	mov    0x6(%eax),%eax
  804023:	c1 e2 04             	shl    $0x4,%edx
  804026:	81 c2 64 62 94 00    	add    $0x946264,%edx
  80402c:	89 02                	mov    %eax,(%edx)
  80402e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804031:	8b 40 06             	mov    0x6(%eax),%eax
  804034:	85 c0                	test   %eax,%eax
  804036:	74 11                	je     804049 <free_block+0xdb>
  804038:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80403b:	8b 40 06             	mov    0x6(%eax),%eax
  80403e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804041:	8b 52 02             	mov    0x2(%edx),%edx
  804044:	89 50 02             	mov    %edx,0x2(%eax)
  804047:	eb 19                	jmp    804062 <free_block+0xf4>
  804049:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80404c:	8a 00                	mov    (%eax),%al
  80404e:	0f b6 d0             	movzbl %al,%edx
  804051:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804054:	8b 40 02             	mov    0x2(%eax),%eax
  804057:	c1 e2 04             	shl    $0x4,%edx
  80405a:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804060:	89 02                	mov    %eax,(%edx)
  804062:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804065:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80406c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80406f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804076:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804079:	8a 00                	mov    (%eax),%al
  80407b:	0f b6 c0             	movzbl %al,%eax
  80407e:	89 c2                	mov    %eax,%edx
  804080:	c1 e2 04             	shl    $0x4,%edx
  804083:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804089:	8b 12                	mov    (%edx),%edx
  80408b:	4a                   	dec    %edx
  80408c:	c1 e0 04             	shl    $0x4,%eax
  80408f:	05 6c 62 94 00       	add    $0x94626c,%eax
  804094:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804096:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804099:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80409c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80409f:	8a 00                	mov    (%eax),%al
  8040a1:	8d 50 01             	lea    0x1(%eax),%edx
  8040a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040a7:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8040a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040ac:	8a 00                	mov    (%eax),%al
  8040ae:	3c 0b                	cmp    $0xb,%al
  8040b0:	0f 86 d9 fe ff ff    	jbe    803f8f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8040b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040b9:	8a 00                	mov    (%eax),%al
  8040bb:	3c 0b                	cmp    $0xb,%al
  8040bd:	76 1c                	jbe    8040db <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8040bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040c2:	83 c0 0a             	add    $0xa,%eax
  8040c5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8040c8:	83 ec 0c             	sub    $0xc,%esp
  8040cb:	ff 75 e0             	pushl  -0x20(%ebp)
  8040ce:	e8 b9 ed ff ff       	call   802e8c <delete_buddy_space>
  8040d3:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8040d6:	e9 af 00 00 00       	jmp    80418a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8040db:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8040df:	75 17                	jne    8040f8 <free_block+0x18a>
  8040e1:	83 ec 04             	sub    $0x4,%esp
  8040e4:	68 08 58 80 00       	push   $0x805808
  8040e9:	68 8d 00 00 00       	push   $0x8d
  8040ee:	68 2b 58 80 00       	push   $0x80582b
  8040f3:	e8 07 da ff ff       	call   801aff <_panic>
  8040f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040fb:	8a 00                	mov    (%eax),%al
  8040fd:	0f b6 c0             	movzbl %al,%eax
  804100:	c1 e0 04             	shl    $0x4,%eax
  804103:	05 60 62 94 00       	add    $0x946260,%eax
  804108:	8b 10                	mov    (%eax),%edx
  80410a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80410d:	89 50 02             	mov    %edx,0x2(%eax)
  804110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804113:	8b 40 02             	mov    0x2(%eax),%eax
  804116:	85 c0                	test   %eax,%eax
  804118:	74 1a                	je     804134 <free_block+0x1c6>
  80411a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80411d:	8a 00                	mov    (%eax),%al
  80411f:	0f b6 c0             	movzbl %al,%eax
  804122:	c1 e0 04             	shl    $0x4,%eax
  804125:	05 60 62 94 00       	add    $0x946260,%eax
  80412a:	8b 00                	mov    (%eax),%eax
  80412c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80412f:	89 50 06             	mov    %edx,0x6(%eax)
  804132:	eb 16                	jmp    80414a <free_block+0x1dc>
  804134:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804137:	8a 00                	mov    (%eax),%al
  804139:	0f b6 c0             	movzbl %al,%eax
  80413c:	c1 e0 04             	shl    $0x4,%eax
  80413f:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804145:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804148:	89 02                	mov    %eax,(%edx)
  80414a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80414d:	8a 00                	mov    (%eax),%al
  80414f:	0f b6 c0             	movzbl %al,%eax
  804152:	c1 e0 04             	shl    $0x4,%eax
  804155:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80415b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80415e:	89 02                	mov    %eax,(%edx)
  804160:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804163:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80416a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80416d:	8a 00                	mov    (%eax),%al
  80416f:	0f b6 c0             	movzbl %al,%eax
  804172:	89 c2                	mov    %eax,%edx
  804174:	c1 e2 04             	shl    $0x4,%edx
  804177:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80417d:	8b 12                	mov    (%edx),%edx
  80417f:	42                   	inc    %edx
  804180:	c1 e0 04             	shl    $0x4,%eax
  804183:	05 6c 62 94 00       	add    $0x94626c,%eax
  804188:	89 10                	mov    %edx,(%eax)
}
  80418a:	90                   	nop
  80418b:	c9                   	leave  
  80418c:	c3                   	ret    

0080418d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80418d:	55                   	push   %ebp
  80418e:	89 e5                	mov    %esp,%ebp
  804190:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  804193:	8b 45 08             	mov    0x8(%ebp),%eax
  804196:	83 e8 0a             	sub    $0xa,%eax
  804199:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80419c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80419f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8041a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8041a5:	83 c0 0a             	add    $0xa,%eax
  8041a8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8041ab:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8041b2:	eb 1e                	jmp    8041d2 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  8041b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041b7:	ba 01 00 00 00       	mov    $0x1,%edx
  8041bc:	88 c1                	mov    %al,%cl
  8041be:	d3 e2                	shl    %cl,%edx
  8041c0:	89 d0                	mov    %edx,%eax
  8041c2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8041c5:	72 08                	jb     8041cf <realloc_block+0x42>
			needed_level=i;
  8041c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8041cd:	eb 09                	jmp    8041d8 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8041cf:	ff 45 f0             	incl   -0x10(%ebp)
  8041d2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8041d6:	7e dc                	jle    8041b4 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  8041d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8041db:	8a 00                	mov    (%eax),%al
  8041dd:	0f b6 c0             	movzbl %al,%eax
  8041e0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8041e3:	0f 8c 0b 01 00 00    	jl     8042f4 <realloc_block+0x167>
		while(cur->level>needed_level){
  8041e9:	e9 ed 00 00 00       	jmp    8042db <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  8041ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8041f1:	8a 00                	mov    (%eax),%al
  8041f3:	0f b6 c0             	movzbl %al,%eax
  8041f6:	48                   	dec    %eax
  8041f7:	ba 01 00 00 00       	mov    $0x1,%edx
  8041fc:	88 c1                	mov    %al,%cl
  8041fe:	d3 e2                	shl    %cl,%edx
  804200:	89 d0                	mov    %edx,%eax
  804202:	33 45 e4             	xor    -0x1c(%ebp),%eax
  804205:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  804208:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80420b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  80420e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804211:	8a 00                	mov    (%eax),%al
  804213:	8d 50 ff             	lea    -0x1(%eax),%edx
  804216:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804219:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  80421b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80421e:	8a 10                	mov    (%eax),%dl
  804220:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804223:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  804225:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804228:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  80422c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804230:	75 17                	jne    804249 <realloc_block+0xbc>
  804232:	83 ec 04             	sub    $0x4,%esp
  804235:	68 08 58 80 00       	push   $0x805808
  80423a:	68 ae 00 00 00       	push   $0xae
  80423f:	68 2b 58 80 00       	push   $0x80582b
  804244:	e8 b6 d8 ff ff       	call   801aff <_panic>
  804249:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80424c:	8a 00                	mov    (%eax),%al
  80424e:	0f b6 c0             	movzbl %al,%eax
  804251:	c1 e0 04             	shl    $0x4,%eax
  804254:	05 60 62 94 00       	add    $0x946260,%eax
  804259:	8b 10                	mov    (%eax),%edx
  80425b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80425e:	89 50 02             	mov    %edx,0x2(%eax)
  804261:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804264:	8b 40 02             	mov    0x2(%eax),%eax
  804267:	85 c0                	test   %eax,%eax
  804269:	74 1a                	je     804285 <realloc_block+0xf8>
  80426b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80426e:	8a 00                	mov    (%eax),%al
  804270:	0f b6 c0             	movzbl %al,%eax
  804273:	c1 e0 04             	shl    $0x4,%eax
  804276:	05 60 62 94 00       	add    $0x946260,%eax
  80427b:	8b 00                	mov    (%eax),%eax
  80427d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804280:	89 50 06             	mov    %edx,0x6(%eax)
  804283:	eb 16                	jmp    80429b <realloc_block+0x10e>
  804285:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804288:	8a 00                	mov    (%eax),%al
  80428a:	0f b6 c0             	movzbl %al,%eax
  80428d:	c1 e0 04             	shl    $0x4,%eax
  804290:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804296:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804299:	89 02                	mov    %eax,(%edx)
  80429b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80429e:	8a 00                	mov    (%eax),%al
  8042a0:	0f b6 c0             	movzbl %al,%eax
  8042a3:	c1 e0 04             	shl    $0x4,%eax
  8042a6:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8042ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042af:	89 02                	mov    %eax,(%edx)
  8042b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042b4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042bb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042be:	8a 00                	mov    (%eax),%al
  8042c0:	0f b6 c0             	movzbl %al,%eax
  8042c3:	89 c2                	mov    %eax,%edx
  8042c5:	c1 e2 04             	shl    $0x4,%edx
  8042c8:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8042ce:	8b 12                	mov    (%edx),%edx
  8042d0:	42                   	inc    %edx
  8042d1:	c1 e0 04             	shl    $0x4,%eax
  8042d4:	05 6c 62 94 00       	add    $0x94626c,%eax
  8042d9:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8042db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042de:	8a 00                	mov    (%eax),%al
  8042e0:	0f b6 c0             	movzbl %al,%eax
  8042e3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042e6:	0f 8f 02 ff ff ff    	jg     8041ee <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8042ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8042ef:	e9 11 02 00 00       	jmp    804505 <realloc_block+0x378>
	}
	uint32 check_address=address;
  8042f4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8042fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042fd:	8a 00                	mov    (%eax),%al
  8042ff:	0f b6 c0             	movzbl %al,%eax
  804302:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  804305:	eb 42                	jmp    804349 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804307:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80430a:	ba 01 00 00 00       	mov    $0x1,%edx
  80430f:	88 c1                	mov    %al,%cl
  804311:	d3 e2                	shl    %cl,%edx
  804313:	89 d0                	mov    %edx,%eax
  804315:	33 45 ec             	xor    -0x14(%ebp),%eax
  804318:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80431b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80431e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804321:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804324:	8a 40 01             	mov    0x1(%eax),%al
  804327:	3c 01                	cmp    $0x1,%al
  804329:	75 26                	jne    804351 <realloc_block+0x1c4>
  80432b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80432e:	8a 00                	mov    (%eax),%al
  804330:	0f b6 c0             	movzbl %al,%eax
  804333:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  804336:	75 19                	jne    804351 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  804338:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80433b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80433e:	73 06                	jae    804346 <realloc_block+0x1b9>
  804340:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804343:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804346:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804349:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80434c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80434f:	7c b6                	jl     804307 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804351:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804354:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804357:	0f 85 56 01 00 00    	jne    8044b3 <realloc_block+0x326>
		check_address=address;
  80435d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804360:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  804363:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804366:	8a 00                	mov    (%eax),%al
  804368:	0f b6 c0             	movzbl %al,%eax
  80436b:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80436e:	e9 e4 00 00 00       	jmp    804457 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804373:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804376:	ba 01 00 00 00       	mov    $0x1,%edx
  80437b:	88 c1                	mov    %al,%cl
  80437d:	d3 e2                	shl    %cl,%edx
  80437f:	89 d0                	mov    %edx,%eax
  804381:	33 45 ec             	xor    -0x14(%ebp),%eax
  804384:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804387:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80438a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80438d:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804391:	75 17                	jne    8043aa <realloc_block+0x21d>
  804393:	83 ec 04             	sub    $0x4,%esp
  804396:	68 43 58 80 00       	push   $0x805843
  80439b:	68 c4 00 00 00       	push   $0xc4
  8043a0:	68 2b 58 80 00       	push   $0x80582b
  8043a5:	e8 55 d7 ff ff       	call   801aff <_panic>
  8043aa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043ad:	8b 40 02             	mov    0x2(%eax),%eax
  8043b0:	85 c0                	test   %eax,%eax
  8043b2:	74 11                	je     8043c5 <realloc_block+0x238>
  8043b4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043b7:	8b 40 02             	mov    0x2(%eax),%eax
  8043ba:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8043bd:	8b 52 06             	mov    0x6(%edx),%edx
  8043c0:	89 50 06             	mov    %edx,0x6(%eax)
  8043c3:	eb 19                	jmp    8043de <realloc_block+0x251>
  8043c5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043c8:	8a 00                	mov    (%eax),%al
  8043ca:	0f b6 d0             	movzbl %al,%edx
  8043cd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043d0:	8b 40 06             	mov    0x6(%eax),%eax
  8043d3:	c1 e2 04             	shl    $0x4,%edx
  8043d6:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8043dc:	89 02                	mov    %eax,(%edx)
  8043de:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043e1:	8b 40 06             	mov    0x6(%eax),%eax
  8043e4:	85 c0                	test   %eax,%eax
  8043e6:	74 11                	je     8043f9 <realloc_block+0x26c>
  8043e8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043eb:	8b 40 06             	mov    0x6(%eax),%eax
  8043ee:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8043f1:	8b 52 02             	mov    0x2(%edx),%edx
  8043f4:	89 50 02             	mov    %edx,0x2(%eax)
  8043f7:	eb 19                	jmp    804412 <realloc_block+0x285>
  8043f9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043fc:	8a 00                	mov    (%eax),%al
  8043fe:	0f b6 d0             	movzbl %al,%edx
  804401:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804404:	8b 40 02             	mov    0x2(%eax),%eax
  804407:	c1 e2 04             	shl    $0x4,%edx
  80440a:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804410:	89 02                	mov    %eax,(%edx)
  804412:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804415:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80441c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80441f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804426:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804429:	8a 00                	mov    (%eax),%al
  80442b:	0f b6 c0             	movzbl %al,%eax
  80442e:	89 c2                	mov    %eax,%edx
  804430:	c1 e2 04             	shl    $0x4,%edx
  804433:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804439:	8b 12                	mov    (%edx),%edx
  80443b:	4a                   	dec    %edx
  80443c:	c1 e0 04             	shl    $0x4,%eax
  80443f:	05 6c 62 94 00       	add    $0x94626c,%eax
  804444:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  804446:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804449:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80444c:	73 06                	jae    804454 <realloc_block+0x2c7>
  80444e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804451:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  804454:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804457:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80445a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80445d:	0f 8c 10 ff ff ff    	jl     804373 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  804463:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804466:	83 c0 0a             	add    $0xa,%eax
  804469:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80446c:	8b 45 08             	mov    0x8(%ebp),%eax
  80446f:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  804472:	74 23                	je     804497 <realloc_block+0x30a>
  804474:	83 ec 0c             	sub    $0xc,%esp
  804477:	ff 75 08             	pushl  0x8(%ebp)
  80447a:	e8 09 f6 ff ff       	call   803a88 <get_block_size>
  80447f:	83 c4 10             	add    $0x10,%esp
  804482:	83 e8 0a             	sub    $0xa,%eax
  804485:	83 ec 04             	sub    $0x4,%esp
  804488:	50                   	push   %eax
  804489:	ff 75 08             	pushl  0x8(%ebp)
  80448c:	ff 75 c0             	pushl  -0x40(%ebp)
  80448f:	e8 1b e3 ff ff       	call   8027af <memmove>
  804494:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  804497:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80449a:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80449d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044a0:	88 c2                	mov    %al,%dl
  8044a2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044a5:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8044a7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8044aa:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8044ae:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044b1:	eb 52                	jmp    804505 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  8044b3:	83 ec 0c             	sub    $0xc,%esp
  8044b6:	ff 75 0c             	pushl  0xc(%ebp)
  8044b9:	e8 fa f5 ff ff       	call   803ab8 <alloc_block>
  8044be:	83 c4 10             	add    $0x10,%esp
  8044c1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8044c4:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8044c8:	74 36                	je     804500 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8044ca:	83 ec 0c             	sub    $0xc,%esp
  8044cd:	ff 75 08             	pushl  0x8(%ebp)
  8044d0:	e8 b3 f5 ff ff       	call   803a88 <get_block_size>
  8044d5:	83 c4 10             	add    $0x10,%esp
  8044d8:	83 e8 0a             	sub    $0xa,%eax
  8044db:	83 ec 04             	sub    $0x4,%esp
  8044de:	50                   	push   %eax
  8044df:	ff 75 08             	pushl  0x8(%ebp)
  8044e2:	ff 75 b8             	pushl  -0x48(%ebp)
  8044e5:	e8 4d e2 ff ff       	call   802737 <memcpy>
  8044ea:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8044ed:	83 ec 0c             	sub    $0xc,%esp
  8044f0:	ff 75 08             	pushl  0x8(%ebp)
  8044f3:	e8 76 fa ff ff       	call   803f6e <free_block>
  8044f8:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8044fb:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8044fe:	eb 05                	jmp    804505 <realloc_block+0x378>
	}
	return NULL;
  804500:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804505:	c9                   	leave  
  804506:	c3                   	ret    
  804507:	90                   	nop

00804508 <__udivdi3>:
  804508:	55                   	push   %ebp
  804509:	57                   	push   %edi
  80450a:	56                   	push   %esi
  80450b:	53                   	push   %ebx
  80450c:	83 ec 1c             	sub    $0x1c,%esp
  80450f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804513:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804517:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80451b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80451f:	89 ca                	mov    %ecx,%edx
  804521:	89 f8                	mov    %edi,%eax
  804523:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804527:	85 f6                	test   %esi,%esi
  804529:	75 2d                	jne    804558 <__udivdi3+0x50>
  80452b:	39 cf                	cmp    %ecx,%edi
  80452d:	77 65                	ja     804594 <__udivdi3+0x8c>
  80452f:	89 fd                	mov    %edi,%ebp
  804531:	85 ff                	test   %edi,%edi
  804533:	75 0b                	jne    804540 <__udivdi3+0x38>
  804535:	b8 01 00 00 00       	mov    $0x1,%eax
  80453a:	31 d2                	xor    %edx,%edx
  80453c:	f7 f7                	div    %edi
  80453e:	89 c5                	mov    %eax,%ebp
  804540:	31 d2                	xor    %edx,%edx
  804542:	89 c8                	mov    %ecx,%eax
  804544:	f7 f5                	div    %ebp
  804546:	89 c1                	mov    %eax,%ecx
  804548:	89 d8                	mov    %ebx,%eax
  80454a:	f7 f5                	div    %ebp
  80454c:	89 cf                	mov    %ecx,%edi
  80454e:	89 fa                	mov    %edi,%edx
  804550:	83 c4 1c             	add    $0x1c,%esp
  804553:	5b                   	pop    %ebx
  804554:	5e                   	pop    %esi
  804555:	5f                   	pop    %edi
  804556:	5d                   	pop    %ebp
  804557:	c3                   	ret    
  804558:	39 ce                	cmp    %ecx,%esi
  80455a:	77 28                	ja     804584 <__udivdi3+0x7c>
  80455c:	0f bd fe             	bsr    %esi,%edi
  80455f:	83 f7 1f             	xor    $0x1f,%edi
  804562:	75 40                	jne    8045a4 <__udivdi3+0x9c>
  804564:	39 ce                	cmp    %ecx,%esi
  804566:	72 0a                	jb     804572 <__udivdi3+0x6a>
  804568:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80456c:	0f 87 9e 00 00 00    	ja     804610 <__udivdi3+0x108>
  804572:	b8 01 00 00 00       	mov    $0x1,%eax
  804577:	89 fa                	mov    %edi,%edx
  804579:	83 c4 1c             	add    $0x1c,%esp
  80457c:	5b                   	pop    %ebx
  80457d:	5e                   	pop    %esi
  80457e:	5f                   	pop    %edi
  80457f:	5d                   	pop    %ebp
  804580:	c3                   	ret    
  804581:	8d 76 00             	lea    0x0(%esi),%esi
  804584:	31 ff                	xor    %edi,%edi
  804586:	31 c0                	xor    %eax,%eax
  804588:	89 fa                	mov    %edi,%edx
  80458a:	83 c4 1c             	add    $0x1c,%esp
  80458d:	5b                   	pop    %ebx
  80458e:	5e                   	pop    %esi
  80458f:	5f                   	pop    %edi
  804590:	5d                   	pop    %ebp
  804591:	c3                   	ret    
  804592:	66 90                	xchg   %ax,%ax
  804594:	89 d8                	mov    %ebx,%eax
  804596:	f7 f7                	div    %edi
  804598:	31 ff                	xor    %edi,%edi
  80459a:	89 fa                	mov    %edi,%edx
  80459c:	83 c4 1c             	add    $0x1c,%esp
  80459f:	5b                   	pop    %ebx
  8045a0:	5e                   	pop    %esi
  8045a1:	5f                   	pop    %edi
  8045a2:	5d                   	pop    %ebp
  8045a3:	c3                   	ret    
  8045a4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8045a9:	89 eb                	mov    %ebp,%ebx
  8045ab:	29 fb                	sub    %edi,%ebx
  8045ad:	89 f9                	mov    %edi,%ecx
  8045af:	d3 e6                	shl    %cl,%esi
  8045b1:	89 c5                	mov    %eax,%ebp
  8045b3:	88 d9                	mov    %bl,%cl
  8045b5:	d3 ed                	shr    %cl,%ebp
  8045b7:	89 e9                	mov    %ebp,%ecx
  8045b9:	09 f1                	or     %esi,%ecx
  8045bb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8045bf:	89 f9                	mov    %edi,%ecx
  8045c1:	d3 e0                	shl    %cl,%eax
  8045c3:	89 c5                	mov    %eax,%ebp
  8045c5:	89 d6                	mov    %edx,%esi
  8045c7:	88 d9                	mov    %bl,%cl
  8045c9:	d3 ee                	shr    %cl,%esi
  8045cb:	89 f9                	mov    %edi,%ecx
  8045cd:	d3 e2                	shl    %cl,%edx
  8045cf:	8b 44 24 08          	mov    0x8(%esp),%eax
  8045d3:	88 d9                	mov    %bl,%cl
  8045d5:	d3 e8                	shr    %cl,%eax
  8045d7:	09 c2                	or     %eax,%edx
  8045d9:	89 d0                	mov    %edx,%eax
  8045db:	89 f2                	mov    %esi,%edx
  8045dd:	f7 74 24 0c          	divl   0xc(%esp)
  8045e1:	89 d6                	mov    %edx,%esi
  8045e3:	89 c3                	mov    %eax,%ebx
  8045e5:	f7 e5                	mul    %ebp
  8045e7:	39 d6                	cmp    %edx,%esi
  8045e9:	72 19                	jb     804604 <__udivdi3+0xfc>
  8045eb:	74 0b                	je     8045f8 <__udivdi3+0xf0>
  8045ed:	89 d8                	mov    %ebx,%eax
  8045ef:	31 ff                	xor    %edi,%edi
  8045f1:	e9 58 ff ff ff       	jmp    80454e <__udivdi3+0x46>
  8045f6:	66 90                	xchg   %ax,%ax
  8045f8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8045fc:	89 f9                	mov    %edi,%ecx
  8045fe:	d3 e2                	shl    %cl,%edx
  804600:	39 c2                	cmp    %eax,%edx
  804602:	73 e9                	jae    8045ed <__udivdi3+0xe5>
  804604:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804607:	31 ff                	xor    %edi,%edi
  804609:	e9 40 ff ff ff       	jmp    80454e <__udivdi3+0x46>
  80460e:	66 90                	xchg   %ax,%ax
  804610:	31 c0                	xor    %eax,%eax
  804612:	e9 37 ff ff ff       	jmp    80454e <__udivdi3+0x46>
  804617:	90                   	nop

00804618 <__umoddi3>:
  804618:	55                   	push   %ebp
  804619:	57                   	push   %edi
  80461a:	56                   	push   %esi
  80461b:	53                   	push   %ebx
  80461c:	83 ec 1c             	sub    $0x1c,%esp
  80461f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804623:	8b 74 24 34          	mov    0x34(%esp),%esi
  804627:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80462b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80462f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804633:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804637:	89 f3                	mov    %esi,%ebx
  804639:	89 fa                	mov    %edi,%edx
  80463b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80463f:	89 34 24             	mov    %esi,(%esp)
  804642:	85 c0                	test   %eax,%eax
  804644:	75 1a                	jne    804660 <__umoddi3+0x48>
  804646:	39 f7                	cmp    %esi,%edi
  804648:	0f 86 a2 00 00 00    	jbe    8046f0 <__umoddi3+0xd8>
  80464e:	89 c8                	mov    %ecx,%eax
  804650:	89 f2                	mov    %esi,%edx
  804652:	f7 f7                	div    %edi
  804654:	89 d0                	mov    %edx,%eax
  804656:	31 d2                	xor    %edx,%edx
  804658:	83 c4 1c             	add    $0x1c,%esp
  80465b:	5b                   	pop    %ebx
  80465c:	5e                   	pop    %esi
  80465d:	5f                   	pop    %edi
  80465e:	5d                   	pop    %ebp
  80465f:	c3                   	ret    
  804660:	39 f0                	cmp    %esi,%eax
  804662:	0f 87 ac 00 00 00    	ja     804714 <__umoddi3+0xfc>
  804668:	0f bd e8             	bsr    %eax,%ebp
  80466b:	83 f5 1f             	xor    $0x1f,%ebp
  80466e:	0f 84 ac 00 00 00    	je     804720 <__umoddi3+0x108>
  804674:	bf 20 00 00 00       	mov    $0x20,%edi
  804679:	29 ef                	sub    %ebp,%edi
  80467b:	89 fe                	mov    %edi,%esi
  80467d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804681:	89 e9                	mov    %ebp,%ecx
  804683:	d3 e0                	shl    %cl,%eax
  804685:	89 d7                	mov    %edx,%edi
  804687:	89 f1                	mov    %esi,%ecx
  804689:	d3 ef                	shr    %cl,%edi
  80468b:	09 c7                	or     %eax,%edi
  80468d:	89 e9                	mov    %ebp,%ecx
  80468f:	d3 e2                	shl    %cl,%edx
  804691:	89 14 24             	mov    %edx,(%esp)
  804694:	89 d8                	mov    %ebx,%eax
  804696:	d3 e0                	shl    %cl,%eax
  804698:	89 c2                	mov    %eax,%edx
  80469a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80469e:	d3 e0                	shl    %cl,%eax
  8046a0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8046a4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8046a8:	89 f1                	mov    %esi,%ecx
  8046aa:	d3 e8                	shr    %cl,%eax
  8046ac:	09 d0                	or     %edx,%eax
  8046ae:	d3 eb                	shr    %cl,%ebx
  8046b0:	89 da                	mov    %ebx,%edx
  8046b2:	f7 f7                	div    %edi
  8046b4:	89 d3                	mov    %edx,%ebx
  8046b6:	f7 24 24             	mull   (%esp)
  8046b9:	89 c6                	mov    %eax,%esi
  8046bb:	89 d1                	mov    %edx,%ecx
  8046bd:	39 d3                	cmp    %edx,%ebx
  8046bf:	0f 82 87 00 00 00    	jb     80474c <__umoddi3+0x134>
  8046c5:	0f 84 91 00 00 00    	je     80475c <__umoddi3+0x144>
  8046cb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8046cf:	29 f2                	sub    %esi,%edx
  8046d1:	19 cb                	sbb    %ecx,%ebx
  8046d3:	89 d8                	mov    %ebx,%eax
  8046d5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8046d9:	d3 e0                	shl    %cl,%eax
  8046db:	89 e9                	mov    %ebp,%ecx
  8046dd:	d3 ea                	shr    %cl,%edx
  8046df:	09 d0                	or     %edx,%eax
  8046e1:	89 e9                	mov    %ebp,%ecx
  8046e3:	d3 eb                	shr    %cl,%ebx
  8046e5:	89 da                	mov    %ebx,%edx
  8046e7:	83 c4 1c             	add    $0x1c,%esp
  8046ea:	5b                   	pop    %ebx
  8046eb:	5e                   	pop    %esi
  8046ec:	5f                   	pop    %edi
  8046ed:	5d                   	pop    %ebp
  8046ee:	c3                   	ret    
  8046ef:	90                   	nop
  8046f0:	89 fd                	mov    %edi,%ebp
  8046f2:	85 ff                	test   %edi,%edi
  8046f4:	75 0b                	jne    804701 <__umoddi3+0xe9>
  8046f6:	b8 01 00 00 00       	mov    $0x1,%eax
  8046fb:	31 d2                	xor    %edx,%edx
  8046fd:	f7 f7                	div    %edi
  8046ff:	89 c5                	mov    %eax,%ebp
  804701:	89 f0                	mov    %esi,%eax
  804703:	31 d2                	xor    %edx,%edx
  804705:	f7 f5                	div    %ebp
  804707:	89 c8                	mov    %ecx,%eax
  804709:	f7 f5                	div    %ebp
  80470b:	89 d0                	mov    %edx,%eax
  80470d:	e9 44 ff ff ff       	jmp    804656 <__umoddi3+0x3e>
  804712:	66 90                	xchg   %ax,%ax
  804714:	89 c8                	mov    %ecx,%eax
  804716:	89 f2                	mov    %esi,%edx
  804718:	83 c4 1c             	add    $0x1c,%esp
  80471b:	5b                   	pop    %ebx
  80471c:	5e                   	pop    %esi
  80471d:	5f                   	pop    %edi
  80471e:	5d                   	pop    %ebp
  80471f:	c3                   	ret    
  804720:	3b 04 24             	cmp    (%esp),%eax
  804723:	72 06                	jb     80472b <__umoddi3+0x113>
  804725:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804729:	77 0f                	ja     80473a <__umoddi3+0x122>
  80472b:	89 f2                	mov    %esi,%edx
  80472d:	29 f9                	sub    %edi,%ecx
  80472f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804733:	89 14 24             	mov    %edx,(%esp)
  804736:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80473a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80473e:	8b 14 24             	mov    (%esp),%edx
  804741:	83 c4 1c             	add    $0x1c,%esp
  804744:	5b                   	pop    %ebx
  804745:	5e                   	pop    %esi
  804746:	5f                   	pop    %edi
  804747:	5d                   	pop    %ebp
  804748:	c3                   	ret    
  804749:	8d 76 00             	lea    0x0(%esi),%esi
  80474c:	2b 04 24             	sub    (%esp),%eax
  80474f:	19 fa                	sbb    %edi,%edx
  804751:	89 d1                	mov    %edx,%ecx
  804753:	89 c6                	mov    %eax,%esi
  804755:	e9 71 ff ff ff       	jmp    8046cb <__umoddi3+0xb3>
  80475a:	66 90                	xchg   %ax,%ax
  80475c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804760:	72 ea                	jb     80474c <__umoddi3+0x134>
  804762:	89 d9                	mov    %ebx,%ecx
  804764:	e9 62 ff ff ff       	jmp    8046cb <__umoddi3+0xb3>
