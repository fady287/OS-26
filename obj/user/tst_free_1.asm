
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
  800067:	e8 2b 36 00 00       	call   803697 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 6e 36 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 db 2f 00 00       	call   8030a2 <malloc>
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
  8000df:	e8 b3 35 00 00       	call   803697 <sys_calculate_free_frames>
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
  800125:	68 c0 45 80 00       	push   $0x8045c0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 ac 1e 00 00       	call   801fdd <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 a9 35 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 3c 46 80 00       	push   $0x80463c
  800150:	6a 0c                	push   $0xc
  800152:	e8 86 1e 00 00       	call   801fdd <cprintf_colored>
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
  800174:	e8 1e 35 00 00       	call   803697 <sys_calculate_free_frames>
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
  8001b9:	e8 d9 34 00 00       	call   803697 <sys_calculate_free_frames>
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
  8001f8:	68 b4 46 80 00       	push   $0x8046b4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 d9 1d 00 00       	call   801fdd <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 d6 34 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 40 47 80 00       	push   $0x804740
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 ac 1d 00 00       	call   801fdd <cprintf_colored>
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
  800270:	e8 ad 37 00 00       	call   803a22 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 b8 47 80 00       	push   $0x8047b8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 47 1d 00 00       	call   801fdd <cprintf_colored>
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
  8002ae:	e8 e4 33 00 00       	call   803697 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 27 34 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 17 30 00 00       	call   8032e8 <free>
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
  8002fc:	e8 e1 33 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 f0 47 80 00       	push   $0x8047f0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 be 1c 00 00       	call   801fdd <cprintf_colored>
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
  8003b4:	68 3c 48 80 00       	push   $0x80483c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 1d 1c 00 00       	call   801fdd <cprintf_colored>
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
  8003d8:	e8 45 36 00 00       	call   803a22 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 78 48 80 00       	push   $0x804878
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 df 1b 00 00       	call   801fdd <cprintf_colored>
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
  800414:	68 b0 48 80 00       	push   $0x8048b0
  800419:	6a 03                	push   $0x3
  80041b:	e8 bd 1b 00 00       	call   801fdd <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 75 2c 00 00       	call   8030a2 <malloc>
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
  800479:	68 fc 48 80 00       	push   $0x8048fc
  80047e:	6a 03                	push   $0x3
  800480:	e8 58 1b 00 00       	call   801fdd <cprintf_colored>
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
  800542:	68 2c 49 80 00       	push   $0x80492c
  800547:	6a 0c                	push   $0xc
  800549:	e8 8f 1a 00 00       	call   801fdd <cprintf_colored>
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
  80061c:	68 2c 49 80 00       	push   $0x80492c
  800621:	6a 0c                	push   $0xc
  800623:	e8 b5 19 00 00       	call   801fdd <cprintf_colored>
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
  8006f6:	68 2c 49 80 00       	push   $0x80492c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 db 18 00 00       	call   801fdd <cprintf_colored>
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
  8007d0:	68 2c 49 80 00       	push   $0x80492c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 01 18 00 00       	call   801fdd <cprintf_colored>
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
  8008aa:	68 2c 49 80 00       	push   $0x80492c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 27 17 00 00       	call   801fdd <cprintf_colored>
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
  800984:	68 2c 49 80 00       	push   $0x80492c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 4d 16 00 00       	call   801fdd <cprintf_colored>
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
  800a82:	68 2c 49 80 00       	push   $0x80492c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 4f 15 00 00       	call   801fdd <cprintf_colored>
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
  800b80:	68 2c 49 80 00       	push   $0x80492c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 51 14 00 00       	call   801fdd <cprintf_colored>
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
  800c7e:	68 2c 49 80 00       	push   $0x80492c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 53 13 00 00       	call   801fdd <cprintf_colored>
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
  800d7c:	68 2c 49 80 00       	push   $0x80492c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 55 12 00 00       	call   801fdd <cprintf_colored>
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
  800e69:	68 2c 49 80 00       	push   $0x80492c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 68 11 00 00       	call   801fdd <cprintf_colored>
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
  800f56:	68 2c 49 80 00       	push   $0x80492c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 7b 10 00 00       	call   801fdd <cprintf_colored>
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
  801043:	68 2c 49 80 00       	push   $0x80492c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 8e 0f 00 00       	call   801fdd <cprintf_colored>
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
  801066:	68 7e 49 80 00       	push   $0x80497e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 6b 0f 00 00       	call   801fdd <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 0c 26 00 00       	call   803697 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 4c 26 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 dc 1f 00 00       	call   8030a2 <malloc>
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
  8010f0:	68 9c 49 80 00       	push   $0x80499c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 e1 0e 00 00       	call   801fdd <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 de 25 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 d8 49 80 00       	push   $0x8049d8
  801121:	6a 0c                	push   $0xc
  801123:	e8 b5 0e 00 00       	call   801fdd <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 67 25 00 00       	call   803697 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 48 4a 80 00       	push   $0x804a48
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 89 0e 00 00       	call   801fdd <cprintf_colored>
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
  80117e:	e8 1f 1f 00 00       	call   8030a2 <malloc>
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
  801225:	68 90 4a 80 00       	push   $0x804a90
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 ac 0d 00 00       	call   801fdd <cprintf_colored>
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
  801256:	e8 c7 27 00 00       	call   803a22 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 f0 4a 80 00       	push   $0x804af0
  801275:	6a 0c                	push   $0xc
  801277:	e8 61 0d 00 00       	call   801fdd <cprintf_colored>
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
  801297:	e8 db 15 00 00       	call   802877 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 db 23 00 00       	call   803697 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 1e 24 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 34 4b 80 00       	push   $0x804b34
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 eb 0c 00 00       	call   801fdd <cprintf_colored>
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
  801339:	68 6c 4b 80 00       	push   $0x804b6c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 8b 4b 80 00       	push   $0x804b8b
  801348:	e8 95 09 00 00       	call   801ce2 <_panic>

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
  801391:	68 a8 4b 80 00       	push   $0x804ba8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 8b 4b 80 00       	push   $0x804b8b
  8013a0:	e8 3d 09 00 00       	call   801ce2 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 c8 4b 80 00       	push   $0x804bc8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 29 0c 00 00       	call   801fdd <cprintf_colored>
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
  8013e3:	68 20 4c 80 00       	push   $0x804c20
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 ee 0b 00 00       	call   801fdd <cprintf_colored>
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
  801420:	68 6c 4c 80 00       	push   $0x804c6c
  801425:	6a 03                	push   $0x3
  801427:	e8 b1 0b 00 00       	call   801fdd <cprintf_colored>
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
  80149f:	68 ac 4c 80 00       	push   $0x804cac
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 32 0b 00 00       	call   801fdd <cprintf_colored>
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
  80155a:	68 04 4d 80 00       	push   $0x804d04
  80155f:	6a 03                	push   $0x3
  801561:	e8 77 0a 00 00       	call   801fdd <cprintf_colored>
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
  8015fe:	68 2b 4d 80 00       	push   $0x804d2b
  801603:	6a 0c                	push   $0xc
  801605:	e8 d3 09 00 00       	call   801fdd <cprintf_colored>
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
  80162b:	68 40 4d 80 00       	push   $0x804d40
  801630:	6a 03                	push   $0x3
  801632:	e8 a6 09 00 00       	call   801fdd <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 95 20 00 00       	call   8036e2 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 6c 4d 80 00       	push   $0x804d6c
  801667:	6a 0c                	push   $0xc
  801669:	e8 6f 09 00 00       	call   801fdd <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 1e 20 00 00       	call   803697 <sys_calculate_free_frames>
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
  8016cd:	68 d8 4d 80 00       	push   $0x804dd8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 04 09 00 00       	call   801fdd <cprintf_colored>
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
  801703:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801709:	a1 38 62 94 00       	mov    0x946238,%eax
  80170e:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801714:	39 c2                	cmp    %eax,%edx
  801716:	72 14                	jb     80172c <_main+0x3e>
			panic("InitialWSError1: Please increase the WS size");
  801718:	83 ec 04             	sub    $0x4,%esp
  80171b:	68 30 4e 80 00       	push   $0x804e30
  801720:	6a 18                	push   $0x18
  801722:	68 5d 4e 80 00       	push   $0x804e5d
  801727:	e8 b6 05 00 00       	call   801ce2 <_panic>
#else
	panic("not handled!");
#endif

	//1. Alloc some spaces in PAGE allocator
	int correct = 1;
  80172c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801733:	83 ec 08             	sub    $0x8,%esp
  801736:	68 70 4e 80 00       	push   $0x804e70
  80173b:	6a 03                	push   $0x3
  80173d:	e8 9b 08 00 00       	call   801fdd <cprintf_colored>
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
  801756:	68 9c 4e 80 00       	push   $0x804e9c
  80175b:	6a 0c                	push   $0xc
  80175d:	e8 7b 08 00 00       	call   801fdd <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp
			return ;
  801765:	e9 16 03 00 00       	jmp    801a80 <_main+0x392>
		}
	}
	eval = 0;
  80176a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	totalRequestedSize += PAGE_SIZE;
  801771:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  801776:	05 00 10 00 00       	add    $0x1000,%eax
  80177b:	a3 b8 62 ac 00       	mov    %eax,0xac62b8

	correct = 1;
  801780:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	//2. FREE Some
	cprintf_colored(TEXT_cyan,"%~\n2. Free some allocated spaces from PAGE ALLOCATOR [50%]\n");
  801787:	83 ec 08             	sub    $0x8,%esp
  80178a:	68 10 4f 80 00       	push   $0x804f10
  80178f:	6a 03                	push   $0x3
  801791:	e8 47 08 00 00       	call   801fdd <cprintf_colored>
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
  8018bb:	68 4c 4f 80 00       	push   $0x804f4c
  8018c0:	6a 03                	push   $0x3
  8018c2:	e8 16 07 00 00       	call   801fdd <cprintf_colored>
  8018c7:	83 c4 10             	add    $0x10,%esp
	{
		rsttst();
  8018ca:	e8 38 20 00 00       	call   803907 <rsttst>
		int ID1 = sys_create_env("tf1_slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  8018cf:	a1 38 62 94 00       	mov    0x946238,%eax
  8018d4:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8018da:	a1 38 62 94 00       	mov    0x946238,%eax
  8018df:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8018e5:	a1 38 62 94 00       	mov    0x946238,%eax
  8018ea:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8018f0:	51                   	push   %ecx
  8018f1:	52                   	push   %edx
  8018f2:	50                   	push   %eax
  8018f3:	68 b9 4f 80 00       	push   $0x804fb9
  8018f8:	e8 f4 1e 00 00       	call   8037f1 <sys_create_env>
  8018fd:	83 c4 10             	add    $0x10,%esp
  801900:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(ID1);
  801903:	83 ec 0c             	sub    $0xc,%esp
  801906:	ff 75 ec             	pushl  -0x14(%ebp)
  801909:	e8 01 1f 00 00       	call   80380f <sys_run_env>
  80190e:	83 c4 10             	add    $0x10,%esp

		//wait until the 1st slave finishes the allocation & freeing operations
		while (gettst() != 1) ;
  801911:	90                   	nop
  801912:	e8 6a 20 00 00       	call   803981 <gettst>
  801917:	83 f8 01             	cmp    $0x1,%eax
  80191a:	75 f6                	jne    801912 <_main+0x224>

		int ID2 = sys_create_env("tf1_slave2", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80191c:	a1 38 62 94 00       	mov    0x946238,%eax
  801921:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801927:	a1 38 62 94 00       	mov    0x946238,%eax
  80192c:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801932:	a1 38 62 94 00       	mov    0x946238,%eax
  801937:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80193d:	51                   	push   %ecx
  80193e:	52                   	push   %edx
  80193f:	50                   	push   %eax
  801940:	68 c4 4f 80 00       	push   $0x804fc4
  801945:	e8 a7 1e 00 00       	call   8037f1 <sys_create_env>
  80194a:	83 c4 10             	add    $0x10,%esp
  80194d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		sys_run_env(ID2);
  801950:	83 ec 0c             	sub    $0xc,%esp
  801953:	ff 75 e8             	pushl  -0x18(%ebp)
  801956:	e8 b4 1e 00 00       	call   80380f <sys_run_env>
  80195b:	83 c4 10             	add    $0x10,%esp

		//wait until the 2nd slave finishes the allocation & freeing operations
		while (gettst() != 2) ;
  80195e:	90                   	nop
  80195f:	e8 1d 20 00 00       	call   803981 <gettst>
  801964:	83 f8 02             	cmp    $0x2,%eax
  801967:	75 f6                	jne    80195f <_main+0x271>

		//signal them to start accessing the freed area
		inctst();
  801969:	e8 f9 1f 00 00       	call   803967 <inctst>

		//sleep for a while to allow each slave to try access its freed location
		env_sleep(15000);
  80196e:	83 ec 0c             	sub    $0xc,%esp
  801971:	68 98 3a 00 00       	push   $0x3a98
  801976:	e8 1c 29 00 00       	call   804297 <env_sleep>
  80197b:	83 c4 10             	add    $0x10,%esp

		if (gettst() > 3)
  80197e:	e8 fe 1f 00 00       	call   803981 <gettst>
  801983:	83 f8 03             	cmp    $0x3,%eax
  801986:	76 19                	jbe    8019a1 <_main+0x2b3>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Free: access to freed space is done while it's NOT expected to be!! (processes should be killed by the validation of the fault handler)\n");}
  801988:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80198f:	83 ec 08             	sub    $0x8,%esp
  801992:	68 d0 4f 80 00       	push   $0x804fd0
  801997:	6a 0c                	push   $0xc
  801999:	e8 3f 06 00 00       	call   801fdd <cprintf_colored>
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
  8019ae:	68 5c 50 80 00       	push   $0x80505c
  8019b3:	6a 03                	push   $0x3
  8019b5:	e8 23 06 00 00       	call   801fdd <cprintf_colored>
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
  801a21:	68 94 50 80 00       	push   $0x805094
  801a26:	6a 03                	push   $0x3
  801a28:	e8 b0 05 00 00       	call   801fdd <cprintf_colored>
  801a2d:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedBreak = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE /*page that is preallocated for the initial buddy*/;
  801a30:	c7 45 e4 00 10 00 80 	movl   $0x80001000,-0x1c(%ebp)
		if(uheapPageAllocBreak != expectedBreak)
  801a37:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  801a3c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a3f:	74 1f                	je     801a60 <_main+0x372>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  801a41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a48:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  801a4d:	50                   	push   %eax
  801a4e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a51:	68 c4 50 80 00       	push   $0x8050c4
  801a56:	6a 0c                	push   $0xc
  801a58:	e8 80 05 00 00       	call   801fdd <cprintf_colored>
  801a5d:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 20;
  801a60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a64:	74 04                	je     801a6a <_main+0x37c>
  801a66:	83 45 f0 14          	addl   $0x14,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\ntest free [1] [PAGE ALLOCATOR] completed. Eval = %d%%\n\n", eval);
  801a6a:	83 ec 04             	sub    $0x4,%esp
  801a6d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a70:	68 00 51 80 00       	push   $0x805100
  801a75:	6a 0a                	push   $0xa
  801a77:	e8 61 05 00 00       	call   801fdd <cprintf_colored>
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
  801a8e:	e8 cc 1d 00 00       	call   80385f <sys_getenvindex>
  801a93:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801a96:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a99:	89 d0                	mov    %edx,%eax
  801a9b:	c1 e0 03             	shl    $0x3,%eax
  801a9e:	01 d0                	add    %edx,%eax
  801aa0:	c1 e0 07             	shl    $0x7,%eax
  801aa3:	29 d0                	sub    %edx,%eax
  801aa5:	c1 e0 02             	shl    $0x2,%eax
  801aa8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801aad:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801ab2:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab7:	8a 40 10             	mov    0x10(%eax),%al
  801aba:	84 c0                	test   %al,%al
  801abc:	74 0d                	je     801acb <libmain+0x49>
		binaryname = myEnv->prog_name;
  801abe:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac3:	83 c0 10             	add    $0x10,%eax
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
  801af3:	0f 84 b7 01 00 00    	je     801cb0 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801af9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801aff:	bb 78 52 80 00       	mov    $0x805278,%ebx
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
  801b37:	e8 23 1f 00 00       	call   803a5f <sys_utilities>
  801b3c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b3f:	e8 a3 1a 00 00       	call   8035e7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b44:	83 ec 0c             	sub    $0xc,%esp
  801b47:	68 54 51 80 00       	push   $0x805154
  801b4c:	e8 5f 04 00 00       	call   801fb0 <cprintf>
  801b51:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b54:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b57:	85 c0                	test   %eax,%eax
  801b59:	74 58                	je     801bb3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801b5b:	e8 1d 1f 00 00       	call   803a7d <sys_get_optimal_num_faults>
  801b60:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801b63:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b69:	bb dc 52 80 00       	mov    $0x8052dc,%ebx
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
  801b96:	e8 c4 1e 00 00       	call   803a5f <sys_utilities>
  801b9b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b9e:	83 ec 08             	sub    $0x8,%esp
  801ba1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ba4:	68 7c 51 80 00       	push   $0x80517c
  801ba9:	e8 02 04 00 00       	call   801fb0 <cprintf>
  801bae:	83 c4 10             	add    $0x10,%esp
  801bb1:	eb 59                	jmp    801c0c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bb3:	a1 38 62 94 00       	mov    0x946238,%eax
  801bb8:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801bbe:	a1 38 62 94 00       	mov    0x946238,%eax
  801bc3:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801bc9:	83 ec 04             	sub    $0x4,%esp
  801bcc:	52                   	push   %edx
  801bcd:	50                   	push   %eax
  801bce:	68 a0 51 80 00       	push   $0x8051a0
  801bd3:	e8 d8 03 00 00       	call   801fb0 <cprintf>
  801bd8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801bdb:	a1 38 62 94 00       	mov    0x946238,%eax
  801be0:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801be6:	a1 38 62 94 00       	mov    0x946238,%eax
  801beb:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801bf1:	a1 38 62 94 00       	mov    0x946238,%eax
  801bf6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801bfc:	51                   	push   %ecx
  801bfd:	52                   	push   %edx
  801bfe:	50                   	push   %eax
  801bff:	68 c8 51 80 00       	push   $0x8051c8
  801c04:	e8 a7 03 00 00       	call   801fb0 <cprintf>
  801c09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801c0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801c11:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801c17:	83 ec 08             	sub    $0x8,%esp
  801c1a:	50                   	push   %eax
  801c1b:	68 20 52 80 00       	push   $0x805220
  801c20:	e8 8b 03 00 00       	call   801fb0 <cprintf>
  801c25:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801c28:	83 ec 0c             	sub    $0xc,%esp
  801c2b:	68 34 52 80 00       	push   $0x805234
  801c30:	e8 7b 03 00 00       	call   801fb0 <cprintf>
  801c35:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c38:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c3f:	eb 28                	jmp    801c69 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801c41:	a1 38 62 94 00       	mov    0x946238,%eax
  801c46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c49:	81 c2 74 04 00 00    	add    $0x474,%edx
  801c4f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801c52:	83 ec 04             	sub    $0x4,%esp
  801c55:	50                   	push   %eax
  801c56:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c59:	68 4b 52 80 00       	push   $0x80524b
  801c5e:	e8 4d 03 00 00       	call   801fb0 <cprintf>
  801c63:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c66:	ff 45 e4             	incl   -0x1c(%ebp)
  801c69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c6d:	7e d2                	jle    801c41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801c6f:	83 ec 0c             	sub    $0xc,%esp
  801c72:	68 5a 52 80 00       	push   $0x80525a
  801c77:	e8 34 03 00 00       	call   801fb0 <cprintf>
  801c7c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801c7f:	a1 38 62 94 00       	mov    0x946238,%eax
  801c84:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801c8a:	83 ec 08             	sub    $0x8,%esp
  801c8d:	50                   	push   %eax
  801c8e:	68 5e 52 80 00       	push   $0x80525e
  801c93:	e8 18 03 00 00       	call   801fb0 <cprintf>
  801c98:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801c9b:	83 ec 0c             	sub    $0xc,%esp
  801c9e:	68 54 51 80 00       	push   $0x805154
  801ca3:	e8 08 03 00 00       	call   801fb0 <cprintf>
  801ca8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801cab:	e8 51 19 00 00       	call   803601 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801cb0:	e8 1f 00 00 00       	call   801cd4 <exit>
}
  801cb5:	90                   	nop
  801cb6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801cb9:	5b                   	pop    %ebx
  801cba:	5e                   	pop    %esi
  801cbb:	5f                   	pop    %edi
  801cbc:	5d                   	pop    %ebp
  801cbd:	c3                   	ret    

00801cbe <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
  801cc1:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801cc4:	83 ec 0c             	sub    $0xc,%esp
  801cc7:	6a 00                	push   $0x0
  801cc9:	e8 5d 1b 00 00       	call   80382b <sys_destroy_env>
  801cce:	83 c4 10             	add    $0x10,%esp
}
  801cd1:	90                   	nop
  801cd2:	c9                   	leave  
  801cd3:	c3                   	ret    

00801cd4 <exit>:

void
exit(void)
{
  801cd4:	55                   	push   %ebp
  801cd5:	89 e5                	mov    %esp,%ebp
  801cd7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801cda:	e8 b2 1b 00 00       	call   803891 <sys_exit_env>
}
  801cdf:	90                   	nop
  801ce0:	c9                   	leave  
  801ce1:	c3                   	ret    

00801ce2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ce2:	55                   	push   %ebp
  801ce3:	89 e5                	mov    %esp,%ebp
  801ce5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801ce8:	8d 45 10             	lea    0x10(%ebp),%eax
  801ceb:	83 c0 04             	add    $0x4,%eax
  801cee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801cf1:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801cf6:	85 c0                	test   %eax,%eax
  801cf8:	74 16                	je     801d10 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801cfa:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801cff:	83 ec 08             	sub    $0x8,%esp
  801d02:	50                   	push   %eax
  801d03:	68 40 53 80 00       	push   $0x805340
  801d08:	e8 a3 02 00 00       	call   801fb0 <cprintf>
  801d0d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d10:	a1 04 60 80 00       	mov    0x806004,%eax
  801d15:	83 ec 0c             	sub    $0xc,%esp
  801d18:	ff 75 0c             	pushl  0xc(%ebp)
  801d1b:	ff 75 08             	pushl  0x8(%ebp)
  801d1e:	50                   	push   %eax
  801d1f:	68 48 53 80 00       	push   $0x805348
  801d24:	6a 74                	push   $0x74
  801d26:	e8 b2 02 00 00       	call   801fdd <cprintf_colored>
  801d2b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d2e:	8b 45 10             	mov    0x10(%ebp),%eax
  801d31:	83 ec 08             	sub    $0x8,%esp
  801d34:	ff 75 f4             	pushl  -0xc(%ebp)
  801d37:	50                   	push   %eax
  801d38:	e8 04 02 00 00       	call   801f41 <vcprintf>
  801d3d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801d40:	83 ec 08             	sub    $0x8,%esp
  801d43:	6a 00                	push   $0x0
  801d45:	68 70 53 80 00       	push   $0x805370
  801d4a:	e8 f2 01 00 00       	call   801f41 <vcprintf>
  801d4f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801d52:	e8 7d ff ff ff       	call   801cd4 <exit>

	// should not return here
	while (1) ;
  801d57:	eb fe                	jmp    801d57 <_panic+0x75>

00801d59 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801d59:	55                   	push   %ebp
  801d5a:	89 e5                	mov    %esp,%ebp
  801d5c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801d5f:	a1 38 62 94 00       	mov    0x946238,%eax
  801d64:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6d:	39 c2                	cmp    %eax,%edx
  801d6f:	74 14                	je     801d85 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801d71:	83 ec 04             	sub    $0x4,%esp
  801d74:	68 74 53 80 00       	push   $0x805374
  801d79:	6a 26                	push   $0x26
  801d7b:	68 c0 53 80 00       	push   $0x8053c0
  801d80:	e8 5d ff ff ff       	call   801ce2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801d85:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801d8c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d93:	e9 c5 00 00 00       	jmp    801e5d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801d98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d9b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801da2:	8b 45 08             	mov    0x8(%ebp),%eax
  801da5:	01 d0                	add    %edx,%eax
  801da7:	8b 00                	mov    (%eax),%eax
  801da9:	85 c0                	test   %eax,%eax
  801dab:	75 08                	jne    801db5 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801dad:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801db0:	e9 a5 00 00 00       	jmp    801e5a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801db5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801dbc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801dc3:	eb 69                	jmp    801e2e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801dc5:	a1 38 62 94 00       	mov    0x946238,%eax
  801dca:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801dd0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801dd3:	89 d0                	mov    %edx,%eax
  801dd5:	01 c0                	add    %eax,%eax
  801dd7:	01 d0                	add    %edx,%eax
  801dd9:	c1 e0 03             	shl    $0x3,%eax
  801ddc:	01 c8                	add    %ecx,%eax
  801dde:	8a 40 04             	mov    0x4(%eax),%al
  801de1:	84 c0                	test   %al,%al
  801de3:	75 46                	jne    801e2b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801de5:	a1 38 62 94 00       	mov    0x946238,%eax
  801dea:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801df0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801df3:	89 d0                	mov    %edx,%eax
  801df5:	01 c0                	add    %eax,%eax
  801df7:	01 d0                	add    %edx,%eax
  801df9:	c1 e0 03             	shl    $0x3,%eax
  801dfc:	01 c8                	add    %ecx,%eax
  801dfe:	8b 00                	mov    (%eax),%eax
  801e00:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e03:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e06:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e0b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e10:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e17:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1a:	01 c8                	add    %ecx,%eax
  801e1c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e1e:	39 c2                	cmp    %eax,%edx
  801e20:	75 09                	jne    801e2b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e22:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e29:	eb 15                	jmp    801e40 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e2b:	ff 45 e8             	incl   -0x18(%ebp)
  801e2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801e33:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e3c:	39 c2                	cmp    %eax,%edx
  801e3e:	77 85                	ja     801dc5 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801e40:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e44:	75 14                	jne    801e5a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801e46:	83 ec 04             	sub    $0x4,%esp
  801e49:	68 cc 53 80 00       	push   $0x8053cc
  801e4e:	6a 3a                	push   $0x3a
  801e50:	68 c0 53 80 00       	push   $0x8053c0
  801e55:	e8 88 fe ff ff       	call   801ce2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801e5a:	ff 45 f0             	incl   -0x10(%ebp)
  801e5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e60:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801e63:	0f 8c 2f ff ff ff    	jl     801d98 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801e69:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e70:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e77:	eb 26                	jmp    801e9f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e79:	a1 38 62 94 00       	mov    0x946238,%eax
  801e7e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e84:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e87:	89 d0                	mov    %edx,%eax
  801e89:	01 c0                	add    %eax,%eax
  801e8b:	01 d0                	add    %edx,%eax
  801e8d:	c1 e0 03             	shl    $0x3,%eax
  801e90:	01 c8                	add    %ecx,%eax
  801e92:	8a 40 04             	mov    0x4(%eax),%al
  801e95:	3c 01                	cmp    $0x1,%al
  801e97:	75 03                	jne    801e9c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801e99:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e9c:	ff 45 e0             	incl   -0x20(%ebp)
  801e9f:	a1 38 62 94 00       	mov    0x946238,%eax
  801ea4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801eaa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ead:	39 c2                	cmp    %eax,%edx
  801eaf:	77 c8                	ja     801e79 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801eb1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb4:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801eb7:	74 14                	je     801ecd <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801eb9:	83 ec 04             	sub    $0x4,%esp
  801ebc:	68 20 54 80 00       	push   $0x805420
  801ec1:	6a 44                	push   $0x44
  801ec3:	68 c0 53 80 00       	push   $0x8053c0
  801ec8:	e8 15 fe ff ff       	call   801ce2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801ecd:	90                   	nop
  801ece:	c9                   	leave  
  801ecf:	c3                   	ret    

00801ed0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801ed0:	55                   	push   %ebp
  801ed1:	89 e5                	mov    %esp,%ebp
  801ed3:	53                   	push   %ebx
  801ed4:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801ed7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eda:	8b 00                	mov    (%eax),%eax
  801edc:	8d 48 01             	lea    0x1(%eax),%ecx
  801edf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee2:	89 0a                	mov    %ecx,(%edx)
  801ee4:	8b 55 08             	mov    0x8(%ebp),%edx
  801ee7:	88 d1                	mov    %dl,%cl
  801ee9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eec:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801ef0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ef3:	8b 00                	mov    (%eax),%eax
  801ef5:	3d ff 00 00 00       	cmp    $0xff,%eax
  801efa:	75 30                	jne    801f2c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801efc:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f02:	a0 40 62 94 00       	mov    0x946240,%al
  801f07:	0f b6 c0             	movzbl %al,%eax
  801f0a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f0d:	8b 09                	mov    (%ecx),%ecx
  801f0f:	89 cb                	mov    %ecx,%ebx
  801f11:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f14:	83 c1 08             	add    $0x8,%ecx
  801f17:	52                   	push   %edx
  801f18:	50                   	push   %eax
  801f19:	53                   	push   %ebx
  801f1a:	51                   	push   %ecx
  801f1b:	e8 83 16 00 00       	call   8035a3 <sys_cputs>
  801f20:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f26:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f2f:	8b 40 04             	mov    0x4(%eax),%eax
  801f32:	8d 50 01             	lea    0x1(%eax),%edx
  801f35:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f38:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f3b:	90                   	nop
  801f3c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f3f:	c9                   	leave  
  801f40:	c3                   	ret    

00801f41 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801f41:	55                   	push   %ebp
  801f42:	89 e5                	mov    %esp,%ebp
  801f44:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801f4a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801f51:	00 00 00 
	b.cnt = 0;
  801f54:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801f5b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801f5e:	ff 75 0c             	pushl  0xc(%ebp)
  801f61:	ff 75 08             	pushl  0x8(%ebp)
  801f64:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f6a:	50                   	push   %eax
  801f6b:	68 d0 1e 80 00       	push   $0x801ed0
  801f70:	e8 5a 02 00 00       	call   8021cf <vprintfmt>
  801f75:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f78:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f7e:	a0 40 62 94 00       	mov    0x946240,%al
  801f83:	0f b6 c0             	movzbl %al,%eax
  801f86:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801f8c:	52                   	push   %edx
  801f8d:	50                   	push   %eax
  801f8e:	51                   	push   %ecx
  801f8f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f95:	83 c0 08             	add    $0x8,%eax
  801f98:	50                   	push   %eax
  801f99:	e8 05 16 00 00       	call   8035a3 <sys_cputs>
  801f9e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801fa1:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801fa8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801fae:	c9                   	leave  
  801faf:	c3                   	ret    

00801fb0 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801fb0:	55                   	push   %ebp
  801fb1:	89 e5                	mov    %esp,%ebp
  801fb3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fb6:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801fbd:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc6:	83 ec 08             	sub    $0x8,%esp
  801fc9:	ff 75 f4             	pushl  -0xc(%ebp)
  801fcc:	50                   	push   %eax
  801fcd:	e8 6f ff ff ff       	call   801f41 <vcprintf>
  801fd2:	83 c4 10             	add    $0x10,%esp
  801fd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801fd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fdb:	c9                   	leave  
  801fdc:	c3                   	ret    

00801fdd <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801fdd:	55                   	push   %ebp
  801fde:	89 e5                	mov    %esp,%ebp
  801fe0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fe3:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801fea:	8b 45 08             	mov    0x8(%ebp),%eax
  801fed:	c1 e0 08             	shl    $0x8,%eax
  801ff0:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801ff5:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ff8:	83 c0 04             	add    $0x4,%eax
  801ffb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801ffe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802001:	83 ec 08             	sub    $0x8,%esp
  802004:	ff 75 f4             	pushl  -0xc(%ebp)
  802007:	50                   	push   %eax
  802008:	e8 34 ff ff ff       	call   801f41 <vcprintf>
  80200d:	83 c4 10             	add    $0x10,%esp
  802010:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802013:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  80201a:	07 00 00 

	return cnt;
  80201d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802020:	c9                   	leave  
  802021:	c3                   	ret    

00802022 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802022:	55                   	push   %ebp
  802023:	89 e5                	mov    %esp,%ebp
  802025:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802028:	e8 ba 15 00 00       	call   8035e7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80202d:	8d 45 0c             	lea    0xc(%ebp),%eax
  802030:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802033:	8b 45 08             	mov    0x8(%ebp),%eax
  802036:	83 ec 08             	sub    $0x8,%esp
  802039:	ff 75 f4             	pushl  -0xc(%ebp)
  80203c:	50                   	push   %eax
  80203d:	e8 ff fe ff ff       	call   801f41 <vcprintf>
  802042:	83 c4 10             	add    $0x10,%esp
  802045:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802048:	e8 b4 15 00 00       	call   803601 <sys_unlock_cons>
	return cnt;
  80204d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802050:	c9                   	leave  
  802051:	c3                   	ret    

00802052 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802052:	55                   	push   %ebp
  802053:	89 e5                	mov    %esp,%ebp
  802055:	53                   	push   %ebx
  802056:	83 ec 14             	sub    $0x14,%esp
  802059:	8b 45 10             	mov    0x10(%ebp),%eax
  80205c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80205f:	8b 45 14             	mov    0x14(%ebp),%eax
  802062:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802065:	8b 45 18             	mov    0x18(%ebp),%eax
  802068:	ba 00 00 00 00       	mov    $0x0,%edx
  80206d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802070:	77 55                	ja     8020c7 <printnum+0x75>
  802072:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802075:	72 05                	jb     80207c <printnum+0x2a>
  802077:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80207a:	77 4b                	ja     8020c7 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80207c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80207f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802082:	8b 45 18             	mov    0x18(%ebp),%eax
  802085:	ba 00 00 00 00       	mov    $0x0,%edx
  80208a:	52                   	push   %edx
  80208b:	50                   	push   %eax
  80208c:	ff 75 f4             	pushl  -0xc(%ebp)
  80208f:	ff 75 f0             	pushl  -0x10(%ebp)
  802092:	e8 c1 22 00 00       	call   804358 <__udivdi3>
  802097:	83 c4 10             	add    $0x10,%esp
  80209a:	83 ec 04             	sub    $0x4,%esp
  80209d:	ff 75 20             	pushl  0x20(%ebp)
  8020a0:	53                   	push   %ebx
  8020a1:	ff 75 18             	pushl  0x18(%ebp)
  8020a4:	52                   	push   %edx
  8020a5:	50                   	push   %eax
  8020a6:	ff 75 0c             	pushl  0xc(%ebp)
  8020a9:	ff 75 08             	pushl  0x8(%ebp)
  8020ac:	e8 a1 ff ff ff       	call   802052 <printnum>
  8020b1:	83 c4 20             	add    $0x20,%esp
  8020b4:	eb 1a                	jmp    8020d0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8020b6:	83 ec 08             	sub    $0x8,%esp
  8020b9:	ff 75 0c             	pushl  0xc(%ebp)
  8020bc:	ff 75 20             	pushl  0x20(%ebp)
  8020bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c2:	ff d0                	call   *%eax
  8020c4:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8020c7:	ff 4d 1c             	decl   0x1c(%ebp)
  8020ca:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8020ce:	7f e6                	jg     8020b6 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8020d0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8020d3:	bb 00 00 00 00       	mov    $0x0,%ebx
  8020d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020de:	53                   	push   %ebx
  8020df:	51                   	push   %ecx
  8020e0:	52                   	push   %edx
  8020e1:	50                   	push   %eax
  8020e2:	e8 81 23 00 00       	call   804468 <__umoddi3>
  8020e7:	83 c4 10             	add    $0x10,%esp
  8020ea:	05 94 56 80 00       	add    $0x805694,%eax
  8020ef:	8a 00                	mov    (%eax),%al
  8020f1:	0f be c0             	movsbl %al,%eax
  8020f4:	83 ec 08             	sub    $0x8,%esp
  8020f7:	ff 75 0c             	pushl  0xc(%ebp)
  8020fa:	50                   	push   %eax
  8020fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8020fe:	ff d0                	call   *%eax
  802100:	83 c4 10             	add    $0x10,%esp
}
  802103:	90                   	nop
  802104:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802107:	c9                   	leave  
  802108:	c3                   	ret    

00802109 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802109:	55                   	push   %ebp
  80210a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80210c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802110:	7e 1c                	jle    80212e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802112:	8b 45 08             	mov    0x8(%ebp),%eax
  802115:	8b 00                	mov    (%eax),%eax
  802117:	8d 50 08             	lea    0x8(%eax),%edx
  80211a:	8b 45 08             	mov    0x8(%ebp),%eax
  80211d:	89 10                	mov    %edx,(%eax)
  80211f:	8b 45 08             	mov    0x8(%ebp),%eax
  802122:	8b 00                	mov    (%eax),%eax
  802124:	83 e8 08             	sub    $0x8,%eax
  802127:	8b 50 04             	mov    0x4(%eax),%edx
  80212a:	8b 00                	mov    (%eax),%eax
  80212c:	eb 40                	jmp    80216e <getuint+0x65>
	else if (lflag)
  80212e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802132:	74 1e                	je     802152 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802134:	8b 45 08             	mov    0x8(%ebp),%eax
  802137:	8b 00                	mov    (%eax),%eax
  802139:	8d 50 04             	lea    0x4(%eax),%edx
  80213c:	8b 45 08             	mov    0x8(%ebp),%eax
  80213f:	89 10                	mov    %edx,(%eax)
  802141:	8b 45 08             	mov    0x8(%ebp),%eax
  802144:	8b 00                	mov    (%eax),%eax
  802146:	83 e8 04             	sub    $0x4,%eax
  802149:	8b 00                	mov    (%eax),%eax
  80214b:	ba 00 00 00 00       	mov    $0x0,%edx
  802150:	eb 1c                	jmp    80216e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802152:	8b 45 08             	mov    0x8(%ebp),%eax
  802155:	8b 00                	mov    (%eax),%eax
  802157:	8d 50 04             	lea    0x4(%eax),%edx
  80215a:	8b 45 08             	mov    0x8(%ebp),%eax
  80215d:	89 10                	mov    %edx,(%eax)
  80215f:	8b 45 08             	mov    0x8(%ebp),%eax
  802162:	8b 00                	mov    (%eax),%eax
  802164:	83 e8 04             	sub    $0x4,%eax
  802167:	8b 00                	mov    (%eax),%eax
  802169:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80216e:	5d                   	pop    %ebp
  80216f:	c3                   	ret    

00802170 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802170:	55                   	push   %ebp
  802171:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802173:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802177:	7e 1c                	jle    802195 <getint+0x25>
		return va_arg(*ap, long long);
  802179:	8b 45 08             	mov    0x8(%ebp),%eax
  80217c:	8b 00                	mov    (%eax),%eax
  80217e:	8d 50 08             	lea    0x8(%eax),%edx
  802181:	8b 45 08             	mov    0x8(%ebp),%eax
  802184:	89 10                	mov    %edx,(%eax)
  802186:	8b 45 08             	mov    0x8(%ebp),%eax
  802189:	8b 00                	mov    (%eax),%eax
  80218b:	83 e8 08             	sub    $0x8,%eax
  80218e:	8b 50 04             	mov    0x4(%eax),%edx
  802191:	8b 00                	mov    (%eax),%eax
  802193:	eb 38                	jmp    8021cd <getint+0x5d>
	else if (lflag)
  802195:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802199:	74 1a                	je     8021b5 <getint+0x45>
		return va_arg(*ap, long);
  80219b:	8b 45 08             	mov    0x8(%ebp),%eax
  80219e:	8b 00                	mov    (%eax),%eax
  8021a0:	8d 50 04             	lea    0x4(%eax),%edx
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	89 10                	mov    %edx,(%eax)
  8021a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ab:	8b 00                	mov    (%eax),%eax
  8021ad:	83 e8 04             	sub    $0x4,%eax
  8021b0:	8b 00                	mov    (%eax),%eax
  8021b2:	99                   	cltd   
  8021b3:	eb 18                	jmp    8021cd <getint+0x5d>
	else
		return va_arg(*ap, int);
  8021b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b8:	8b 00                	mov    (%eax),%eax
  8021ba:	8d 50 04             	lea    0x4(%eax),%edx
  8021bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c0:	89 10                	mov    %edx,(%eax)
  8021c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c5:	8b 00                	mov    (%eax),%eax
  8021c7:	83 e8 04             	sub    $0x4,%eax
  8021ca:	8b 00                	mov    (%eax),%eax
  8021cc:	99                   	cltd   
}
  8021cd:	5d                   	pop    %ebp
  8021ce:	c3                   	ret    

008021cf <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8021cf:	55                   	push   %ebp
  8021d0:	89 e5                	mov    %esp,%ebp
  8021d2:	56                   	push   %esi
  8021d3:	53                   	push   %ebx
  8021d4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8021d7:	eb 17                	jmp    8021f0 <vprintfmt+0x21>
			if (ch == '\0')
  8021d9:	85 db                	test   %ebx,%ebx
  8021db:	0f 84 c1 03 00 00    	je     8025a2 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8021e1:	83 ec 08             	sub    $0x8,%esp
  8021e4:	ff 75 0c             	pushl  0xc(%ebp)
  8021e7:	53                   	push   %ebx
  8021e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021eb:	ff d0                	call   *%eax
  8021ed:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8021f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8021f3:	8d 50 01             	lea    0x1(%eax),%edx
  8021f6:	89 55 10             	mov    %edx,0x10(%ebp)
  8021f9:	8a 00                	mov    (%eax),%al
  8021fb:	0f b6 d8             	movzbl %al,%ebx
  8021fe:	83 fb 25             	cmp    $0x25,%ebx
  802201:	75 d6                	jne    8021d9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802203:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802207:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80220e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802215:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80221c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802223:	8b 45 10             	mov    0x10(%ebp),%eax
  802226:	8d 50 01             	lea    0x1(%eax),%edx
  802229:	89 55 10             	mov    %edx,0x10(%ebp)
  80222c:	8a 00                	mov    (%eax),%al
  80222e:	0f b6 d8             	movzbl %al,%ebx
  802231:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802234:	83 f8 5b             	cmp    $0x5b,%eax
  802237:	0f 87 3d 03 00 00    	ja     80257a <vprintfmt+0x3ab>
  80223d:	8b 04 85 b8 56 80 00 	mov    0x8056b8(,%eax,4),%eax
  802244:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802246:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80224a:	eb d7                	jmp    802223 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80224c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802250:	eb d1                	jmp    802223 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802252:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802259:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80225c:	89 d0                	mov    %edx,%eax
  80225e:	c1 e0 02             	shl    $0x2,%eax
  802261:	01 d0                	add    %edx,%eax
  802263:	01 c0                	add    %eax,%eax
  802265:	01 d8                	add    %ebx,%eax
  802267:	83 e8 30             	sub    $0x30,%eax
  80226a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80226d:	8b 45 10             	mov    0x10(%ebp),%eax
  802270:	8a 00                	mov    (%eax),%al
  802272:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802275:	83 fb 2f             	cmp    $0x2f,%ebx
  802278:	7e 3e                	jle    8022b8 <vprintfmt+0xe9>
  80227a:	83 fb 39             	cmp    $0x39,%ebx
  80227d:	7f 39                	jg     8022b8 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80227f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802282:	eb d5                	jmp    802259 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802284:	8b 45 14             	mov    0x14(%ebp),%eax
  802287:	83 c0 04             	add    $0x4,%eax
  80228a:	89 45 14             	mov    %eax,0x14(%ebp)
  80228d:	8b 45 14             	mov    0x14(%ebp),%eax
  802290:	83 e8 04             	sub    $0x4,%eax
  802293:	8b 00                	mov    (%eax),%eax
  802295:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802298:	eb 1f                	jmp    8022b9 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80229a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80229e:	79 83                	jns    802223 <vprintfmt+0x54>
				width = 0;
  8022a0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8022a7:	e9 77 ff ff ff       	jmp    802223 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8022ac:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8022b3:	e9 6b ff ff ff       	jmp    802223 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8022b8:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8022b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022bd:	0f 89 60 ff ff ff    	jns    802223 <vprintfmt+0x54>
				width = precision, precision = -1;
  8022c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8022c9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8022d0:	e9 4e ff ff ff       	jmp    802223 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8022d5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8022d8:	e9 46 ff ff ff       	jmp    802223 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8022dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8022e0:	83 c0 04             	add    $0x4,%eax
  8022e3:	89 45 14             	mov    %eax,0x14(%ebp)
  8022e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8022e9:	83 e8 04             	sub    $0x4,%eax
  8022ec:	8b 00                	mov    (%eax),%eax
  8022ee:	83 ec 08             	sub    $0x8,%esp
  8022f1:	ff 75 0c             	pushl  0xc(%ebp)
  8022f4:	50                   	push   %eax
  8022f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f8:	ff d0                	call   *%eax
  8022fa:	83 c4 10             	add    $0x10,%esp
			break;
  8022fd:	e9 9b 02 00 00       	jmp    80259d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802302:	8b 45 14             	mov    0x14(%ebp),%eax
  802305:	83 c0 04             	add    $0x4,%eax
  802308:	89 45 14             	mov    %eax,0x14(%ebp)
  80230b:	8b 45 14             	mov    0x14(%ebp),%eax
  80230e:	83 e8 04             	sub    $0x4,%eax
  802311:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802313:	85 db                	test   %ebx,%ebx
  802315:	79 02                	jns    802319 <vprintfmt+0x14a>
				err = -err;
  802317:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802319:	83 fb 64             	cmp    $0x64,%ebx
  80231c:	7f 0b                	jg     802329 <vprintfmt+0x15a>
  80231e:	8b 34 9d 00 55 80 00 	mov    0x805500(,%ebx,4),%esi
  802325:	85 f6                	test   %esi,%esi
  802327:	75 19                	jne    802342 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802329:	53                   	push   %ebx
  80232a:	68 a5 56 80 00       	push   $0x8056a5
  80232f:	ff 75 0c             	pushl  0xc(%ebp)
  802332:	ff 75 08             	pushl  0x8(%ebp)
  802335:	e8 70 02 00 00       	call   8025aa <printfmt>
  80233a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80233d:	e9 5b 02 00 00       	jmp    80259d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802342:	56                   	push   %esi
  802343:	68 ae 56 80 00       	push   $0x8056ae
  802348:	ff 75 0c             	pushl  0xc(%ebp)
  80234b:	ff 75 08             	pushl  0x8(%ebp)
  80234e:	e8 57 02 00 00       	call   8025aa <printfmt>
  802353:	83 c4 10             	add    $0x10,%esp
			break;
  802356:	e9 42 02 00 00       	jmp    80259d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80235b:	8b 45 14             	mov    0x14(%ebp),%eax
  80235e:	83 c0 04             	add    $0x4,%eax
  802361:	89 45 14             	mov    %eax,0x14(%ebp)
  802364:	8b 45 14             	mov    0x14(%ebp),%eax
  802367:	83 e8 04             	sub    $0x4,%eax
  80236a:	8b 30                	mov    (%eax),%esi
  80236c:	85 f6                	test   %esi,%esi
  80236e:	75 05                	jne    802375 <vprintfmt+0x1a6>
				p = "(null)";
  802370:	be b1 56 80 00       	mov    $0x8056b1,%esi
			if (width > 0 && padc != '-')
  802375:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802379:	7e 6d                	jle    8023e8 <vprintfmt+0x219>
  80237b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80237f:	74 67                	je     8023e8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802381:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802384:	83 ec 08             	sub    $0x8,%esp
  802387:	50                   	push   %eax
  802388:	56                   	push   %esi
  802389:	e8 1e 03 00 00       	call   8026ac <strnlen>
  80238e:	83 c4 10             	add    $0x10,%esp
  802391:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802394:	eb 16                	jmp    8023ac <vprintfmt+0x1dd>
					putch(padc, putdat);
  802396:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80239a:	83 ec 08             	sub    $0x8,%esp
  80239d:	ff 75 0c             	pushl  0xc(%ebp)
  8023a0:	50                   	push   %eax
  8023a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a4:	ff d0                	call   *%eax
  8023a6:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8023a9:	ff 4d e4             	decl   -0x1c(%ebp)
  8023ac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023b0:	7f e4                	jg     802396 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023b2:	eb 34                	jmp    8023e8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8023b4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8023b8:	74 1c                	je     8023d6 <vprintfmt+0x207>
  8023ba:	83 fb 1f             	cmp    $0x1f,%ebx
  8023bd:	7e 05                	jle    8023c4 <vprintfmt+0x1f5>
  8023bf:	83 fb 7e             	cmp    $0x7e,%ebx
  8023c2:	7e 12                	jle    8023d6 <vprintfmt+0x207>
					putch('?', putdat);
  8023c4:	83 ec 08             	sub    $0x8,%esp
  8023c7:	ff 75 0c             	pushl  0xc(%ebp)
  8023ca:	6a 3f                	push   $0x3f
  8023cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023cf:	ff d0                	call   *%eax
  8023d1:	83 c4 10             	add    $0x10,%esp
  8023d4:	eb 0f                	jmp    8023e5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8023d6:	83 ec 08             	sub    $0x8,%esp
  8023d9:	ff 75 0c             	pushl  0xc(%ebp)
  8023dc:	53                   	push   %ebx
  8023dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e0:	ff d0                	call   *%eax
  8023e2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023e5:	ff 4d e4             	decl   -0x1c(%ebp)
  8023e8:	89 f0                	mov    %esi,%eax
  8023ea:	8d 70 01             	lea    0x1(%eax),%esi
  8023ed:	8a 00                	mov    (%eax),%al
  8023ef:	0f be d8             	movsbl %al,%ebx
  8023f2:	85 db                	test   %ebx,%ebx
  8023f4:	74 24                	je     80241a <vprintfmt+0x24b>
  8023f6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023fa:	78 b8                	js     8023b4 <vprintfmt+0x1e5>
  8023fc:	ff 4d e0             	decl   -0x20(%ebp)
  8023ff:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802403:	79 af                	jns    8023b4 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802405:	eb 13                	jmp    80241a <vprintfmt+0x24b>
				putch(' ', putdat);
  802407:	83 ec 08             	sub    $0x8,%esp
  80240a:	ff 75 0c             	pushl  0xc(%ebp)
  80240d:	6a 20                	push   $0x20
  80240f:	8b 45 08             	mov    0x8(%ebp),%eax
  802412:	ff d0                	call   *%eax
  802414:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802417:	ff 4d e4             	decl   -0x1c(%ebp)
  80241a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80241e:	7f e7                	jg     802407 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802420:	e9 78 01 00 00       	jmp    80259d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802425:	83 ec 08             	sub    $0x8,%esp
  802428:	ff 75 e8             	pushl  -0x18(%ebp)
  80242b:	8d 45 14             	lea    0x14(%ebp),%eax
  80242e:	50                   	push   %eax
  80242f:	e8 3c fd ff ff       	call   802170 <getint>
  802434:	83 c4 10             	add    $0x10,%esp
  802437:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80243a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80243d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802440:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802443:	85 d2                	test   %edx,%edx
  802445:	79 23                	jns    80246a <vprintfmt+0x29b>
				putch('-', putdat);
  802447:	83 ec 08             	sub    $0x8,%esp
  80244a:	ff 75 0c             	pushl  0xc(%ebp)
  80244d:	6a 2d                	push   $0x2d
  80244f:	8b 45 08             	mov    0x8(%ebp),%eax
  802452:	ff d0                	call   *%eax
  802454:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802457:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80245a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80245d:	f7 d8                	neg    %eax
  80245f:	83 d2 00             	adc    $0x0,%edx
  802462:	f7 da                	neg    %edx
  802464:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802467:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80246a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802471:	e9 bc 00 00 00       	jmp    802532 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802476:	83 ec 08             	sub    $0x8,%esp
  802479:	ff 75 e8             	pushl  -0x18(%ebp)
  80247c:	8d 45 14             	lea    0x14(%ebp),%eax
  80247f:	50                   	push   %eax
  802480:	e8 84 fc ff ff       	call   802109 <getuint>
  802485:	83 c4 10             	add    $0x10,%esp
  802488:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80248b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80248e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802495:	e9 98 00 00 00       	jmp    802532 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80249a:	83 ec 08             	sub    $0x8,%esp
  80249d:	ff 75 0c             	pushl  0xc(%ebp)
  8024a0:	6a 58                	push   $0x58
  8024a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a5:	ff d0                	call   *%eax
  8024a7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024aa:	83 ec 08             	sub    $0x8,%esp
  8024ad:	ff 75 0c             	pushl  0xc(%ebp)
  8024b0:	6a 58                	push   $0x58
  8024b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b5:	ff d0                	call   *%eax
  8024b7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024ba:	83 ec 08             	sub    $0x8,%esp
  8024bd:	ff 75 0c             	pushl  0xc(%ebp)
  8024c0:	6a 58                	push   $0x58
  8024c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c5:	ff d0                	call   *%eax
  8024c7:	83 c4 10             	add    $0x10,%esp
			break;
  8024ca:	e9 ce 00 00 00       	jmp    80259d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8024cf:	83 ec 08             	sub    $0x8,%esp
  8024d2:	ff 75 0c             	pushl  0xc(%ebp)
  8024d5:	6a 30                	push   $0x30
  8024d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024da:	ff d0                	call   *%eax
  8024dc:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8024df:	83 ec 08             	sub    $0x8,%esp
  8024e2:	ff 75 0c             	pushl  0xc(%ebp)
  8024e5:	6a 78                	push   $0x78
  8024e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ea:	ff d0                	call   *%eax
  8024ec:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8024ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8024f2:	83 c0 04             	add    $0x4,%eax
  8024f5:	89 45 14             	mov    %eax,0x14(%ebp)
  8024f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8024fb:	83 e8 04             	sub    $0x4,%eax
  8024fe:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802500:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802503:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80250a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802511:	eb 1f                	jmp    802532 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802513:	83 ec 08             	sub    $0x8,%esp
  802516:	ff 75 e8             	pushl  -0x18(%ebp)
  802519:	8d 45 14             	lea    0x14(%ebp),%eax
  80251c:	50                   	push   %eax
  80251d:	e8 e7 fb ff ff       	call   802109 <getuint>
  802522:	83 c4 10             	add    $0x10,%esp
  802525:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802528:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80252b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802532:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802536:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802539:	83 ec 04             	sub    $0x4,%esp
  80253c:	52                   	push   %edx
  80253d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802540:	50                   	push   %eax
  802541:	ff 75 f4             	pushl  -0xc(%ebp)
  802544:	ff 75 f0             	pushl  -0x10(%ebp)
  802547:	ff 75 0c             	pushl  0xc(%ebp)
  80254a:	ff 75 08             	pushl  0x8(%ebp)
  80254d:	e8 00 fb ff ff       	call   802052 <printnum>
  802552:	83 c4 20             	add    $0x20,%esp
			break;
  802555:	eb 46                	jmp    80259d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802557:	83 ec 08             	sub    $0x8,%esp
  80255a:	ff 75 0c             	pushl  0xc(%ebp)
  80255d:	53                   	push   %ebx
  80255e:	8b 45 08             	mov    0x8(%ebp),%eax
  802561:	ff d0                	call   *%eax
  802563:	83 c4 10             	add    $0x10,%esp
			break;
  802566:	eb 35                	jmp    80259d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802568:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80256f:	eb 2c                	jmp    80259d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802571:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802578:	eb 23                	jmp    80259d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80257a:	83 ec 08             	sub    $0x8,%esp
  80257d:	ff 75 0c             	pushl  0xc(%ebp)
  802580:	6a 25                	push   $0x25
  802582:	8b 45 08             	mov    0x8(%ebp),%eax
  802585:	ff d0                	call   *%eax
  802587:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80258a:	ff 4d 10             	decl   0x10(%ebp)
  80258d:	eb 03                	jmp    802592 <vprintfmt+0x3c3>
  80258f:	ff 4d 10             	decl   0x10(%ebp)
  802592:	8b 45 10             	mov    0x10(%ebp),%eax
  802595:	48                   	dec    %eax
  802596:	8a 00                	mov    (%eax),%al
  802598:	3c 25                	cmp    $0x25,%al
  80259a:	75 f3                	jne    80258f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80259c:	90                   	nop
		}
	}
  80259d:	e9 35 fc ff ff       	jmp    8021d7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8025a2:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8025a3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025a6:	5b                   	pop    %ebx
  8025a7:	5e                   	pop    %esi
  8025a8:	5d                   	pop    %ebp
  8025a9:	c3                   	ret    

008025aa <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8025aa:	55                   	push   %ebp
  8025ab:	89 e5                	mov    %esp,%ebp
  8025ad:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8025b0:	8d 45 10             	lea    0x10(%ebp),%eax
  8025b3:	83 c0 04             	add    $0x4,%eax
  8025b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8025b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8025bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8025bf:	50                   	push   %eax
  8025c0:	ff 75 0c             	pushl  0xc(%ebp)
  8025c3:	ff 75 08             	pushl  0x8(%ebp)
  8025c6:	e8 04 fc ff ff       	call   8021cf <vprintfmt>
  8025cb:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8025ce:	90                   	nop
  8025cf:	c9                   	leave  
  8025d0:	c3                   	ret    

008025d1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8025d1:	55                   	push   %ebp
  8025d2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8025d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025d7:	8b 40 08             	mov    0x8(%eax),%eax
  8025da:	8d 50 01             	lea    0x1(%eax),%edx
  8025dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8025e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e6:	8b 10                	mov    (%eax),%edx
  8025e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025eb:	8b 40 04             	mov    0x4(%eax),%eax
  8025ee:	39 c2                	cmp    %eax,%edx
  8025f0:	73 12                	jae    802604 <sprintputch+0x33>
		*b->buf++ = ch;
  8025f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f5:	8b 00                	mov    (%eax),%eax
  8025f7:	8d 48 01             	lea    0x1(%eax),%ecx
  8025fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025fd:	89 0a                	mov    %ecx,(%edx)
  8025ff:	8b 55 08             	mov    0x8(%ebp),%edx
  802602:	88 10                	mov    %dl,(%eax)
}
  802604:	90                   	nop
  802605:	5d                   	pop    %ebp
  802606:	c3                   	ret    

00802607 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802607:	55                   	push   %ebp
  802608:	89 e5                	mov    %esp,%ebp
  80260a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80260d:	8b 45 08             	mov    0x8(%ebp),%eax
  802610:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802613:	8b 45 0c             	mov    0xc(%ebp),%eax
  802616:	8d 50 ff             	lea    -0x1(%eax),%edx
  802619:	8b 45 08             	mov    0x8(%ebp),%eax
  80261c:	01 d0                	add    %edx,%eax
  80261e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802621:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802628:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80262c:	74 06                	je     802634 <vsnprintf+0x2d>
  80262e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802632:	7f 07                	jg     80263b <vsnprintf+0x34>
		return -E_INVAL;
  802634:	b8 03 00 00 00       	mov    $0x3,%eax
  802639:	eb 20                	jmp    80265b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80263b:	ff 75 14             	pushl  0x14(%ebp)
  80263e:	ff 75 10             	pushl  0x10(%ebp)
  802641:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802644:	50                   	push   %eax
  802645:	68 d1 25 80 00       	push   $0x8025d1
  80264a:	e8 80 fb ff ff       	call   8021cf <vprintfmt>
  80264f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802652:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802655:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802658:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80265b:	c9                   	leave  
  80265c:	c3                   	ret    

0080265d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80265d:	55                   	push   %ebp
  80265e:	89 e5                	mov    %esp,%ebp
  802660:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802663:	8d 45 10             	lea    0x10(%ebp),%eax
  802666:	83 c0 04             	add    $0x4,%eax
  802669:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80266c:	8b 45 10             	mov    0x10(%ebp),%eax
  80266f:	ff 75 f4             	pushl  -0xc(%ebp)
  802672:	50                   	push   %eax
  802673:	ff 75 0c             	pushl  0xc(%ebp)
  802676:	ff 75 08             	pushl  0x8(%ebp)
  802679:	e8 89 ff ff ff       	call   802607 <vsnprintf>
  80267e:	83 c4 10             	add    $0x10,%esp
  802681:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802684:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802687:	c9                   	leave  
  802688:	c3                   	ret    

00802689 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802689:	55                   	push   %ebp
  80268a:	89 e5                	mov    %esp,%ebp
  80268c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80268f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802696:	eb 06                	jmp    80269e <strlen+0x15>
		n++;
  802698:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80269b:	ff 45 08             	incl   0x8(%ebp)
  80269e:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a1:	8a 00                	mov    (%eax),%al
  8026a3:	84 c0                	test   %al,%al
  8026a5:	75 f1                	jne    802698 <strlen+0xf>
		n++;
	return n;
  8026a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
  8026af:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026b9:	eb 09                	jmp    8026c4 <strnlen+0x18>
		n++;
  8026bb:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026be:	ff 45 08             	incl   0x8(%ebp)
  8026c1:	ff 4d 0c             	decl   0xc(%ebp)
  8026c4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026c8:	74 09                	je     8026d3 <strnlen+0x27>
  8026ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cd:	8a 00                	mov    (%eax),%al
  8026cf:	84 c0                	test   %al,%al
  8026d1:	75 e8                	jne    8026bb <strnlen+0xf>
		n++;
	return n;
  8026d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026d6:	c9                   	leave  
  8026d7:	c3                   	ret    

008026d8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8026d8:	55                   	push   %ebp
  8026d9:	89 e5                	mov    %esp,%ebp
  8026db:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8026de:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8026e4:	90                   	nop
  8026e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e8:	8d 50 01             	lea    0x1(%eax),%edx
  8026eb:	89 55 08             	mov    %edx,0x8(%ebp)
  8026ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026f1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8026f4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8026f7:	8a 12                	mov    (%edx),%dl
  8026f9:	88 10                	mov    %dl,(%eax)
  8026fb:	8a 00                	mov    (%eax),%al
  8026fd:	84 c0                	test   %al,%al
  8026ff:	75 e4                	jne    8026e5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802701:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802704:	c9                   	leave  
  802705:	c3                   	ret    

00802706 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802706:	55                   	push   %ebp
  802707:	89 e5                	mov    %esp,%ebp
  802709:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80270c:	8b 45 08             	mov    0x8(%ebp),%eax
  80270f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802712:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802719:	eb 1f                	jmp    80273a <strncpy+0x34>
		*dst++ = *src;
  80271b:	8b 45 08             	mov    0x8(%ebp),%eax
  80271e:	8d 50 01             	lea    0x1(%eax),%edx
  802721:	89 55 08             	mov    %edx,0x8(%ebp)
  802724:	8b 55 0c             	mov    0xc(%ebp),%edx
  802727:	8a 12                	mov    (%edx),%dl
  802729:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80272b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80272e:	8a 00                	mov    (%eax),%al
  802730:	84 c0                	test   %al,%al
  802732:	74 03                	je     802737 <strncpy+0x31>
			src++;
  802734:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802737:	ff 45 fc             	incl   -0x4(%ebp)
  80273a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80273d:	3b 45 10             	cmp    0x10(%ebp),%eax
  802740:	72 d9                	jb     80271b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802742:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
  80274a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80274d:	8b 45 08             	mov    0x8(%ebp),%eax
  802750:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802753:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802757:	74 30                	je     802789 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802759:	eb 16                	jmp    802771 <strlcpy+0x2a>
			*dst++ = *src++;
  80275b:	8b 45 08             	mov    0x8(%ebp),%eax
  80275e:	8d 50 01             	lea    0x1(%eax),%edx
  802761:	89 55 08             	mov    %edx,0x8(%ebp)
  802764:	8b 55 0c             	mov    0xc(%ebp),%edx
  802767:	8d 4a 01             	lea    0x1(%edx),%ecx
  80276a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80276d:	8a 12                	mov    (%edx),%dl
  80276f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802771:	ff 4d 10             	decl   0x10(%ebp)
  802774:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802778:	74 09                	je     802783 <strlcpy+0x3c>
  80277a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80277d:	8a 00                	mov    (%eax),%al
  80277f:	84 c0                	test   %al,%al
  802781:	75 d8                	jne    80275b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802783:	8b 45 08             	mov    0x8(%ebp),%eax
  802786:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802789:	8b 55 08             	mov    0x8(%ebp),%edx
  80278c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80278f:	29 c2                	sub    %eax,%edx
  802791:	89 d0                	mov    %edx,%eax
}
  802793:	c9                   	leave  
  802794:	c3                   	ret    

00802795 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802795:	55                   	push   %ebp
  802796:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802798:	eb 06                	jmp    8027a0 <strcmp+0xb>
		p++, q++;
  80279a:	ff 45 08             	incl   0x8(%ebp)
  80279d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8027a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a3:	8a 00                	mov    (%eax),%al
  8027a5:	84 c0                	test   %al,%al
  8027a7:	74 0e                	je     8027b7 <strcmp+0x22>
  8027a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ac:	8a 10                	mov    (%eax),%dl
  8027ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027b1:	8a 00                	mov    (%eax),%al
  8027b3:	38 c2                	cmp    %al,%dl
  8027b5:	74 e3                	je     80279a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8027b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ba:	8a 00                	mov    (%eax),%al
  8027bc:	0f b6 d0             	movzbl %al,%edx
  8027bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027c2:	8a 00                	mov    (%eax),%al
  8027c4:	0f b6 c0             	movzbl %al,%eax
  8027c7:	29 c2                	sub    %eax,%edx
  8027c9:	89 d0                	mov    %edx,%eax
}
  8027cb:	5d                   	pop    %ebp
  8027cc:	c3                   	ret    

008027cd <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8027cd:	55                   	push   %ebp
  8027ce:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8027d0:	eb 09                	jmp    8027db <strncmp+0xe>
		n--, p++, q++;
  8027d2:	ff 4d 10             	decl   0x10(%ebp)
  8027d5:	ff 45 08             	incl   0x8(%ebp)
  8027d8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8027db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027df:	74 17                	je     8027f8 <strncmp+0x2b>
  8027e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e4:	8a 00                	mov    (%eax),%al
  8027e6:	84 c0                	test   %al,%al
  8027e8:	74 0e                	je     8027f8 <strncmp+0x2b>
  8027ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ed:	8a 10                	mov    (%eax),%dl
  8027ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f2:	8a 00                	mov    (%eax),%al
  8027f4:	38 c2                	cmp    %al,%dl
  8027f6:	74 da                	je     8027d2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8027f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027fc:	75 07                	jne    802805 <strncmp+0x38>
		return 0;
  8027fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802803:	eb 14                	jmp    802819 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802805:	8b 45 08             	mov    0x8(%ebp),%eax
  802808:	8a 00                	mov    (%eax),%al
  80280a:	0f b6 d0             	movzbl %al,%edx
  80280d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802810:	8a 00                	mov    (%eax),%al
  802812:	0f b6 c0             	movzbl %al,%eax
  802815:	29 c2                	sub    %eax,%edx
  802817:	89 d0                	mov    %edx,%eax
}
  802819:	5d                   	pop    %ebp
  80281a:	c3                   	ret    

0080281b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80281b:	55                   	push   %ebp
  80281c:	89 e5                	mov    %esp,%ebp
  80281e:	83 ec 04             	sub    $0x4,%esp
  802821:	8b 45 0c             	mov    0xc(%ebp),%eax
  802824:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802827:	eb 12                	jmp    80283b <strchr+0x20>
		if (*s == c)
  802829:	8b 45 08             	mov    0x8(%ebp),%eax
  80282c:	8a 00                	mov    (%eax),%al
  80282e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802831:	75 05                	jne    802838 <strchr+0x1d>
			return (char *) s;
  802833:	8b 45 08             	mov    0x8(%ebp),%eax
  802836:	eb 11                	jmp    802849 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802838:	ff 45 08             	incl   0x8(%ebp)
  80283b:	8b 45 08             	mov    0x8(%ebp),%eax
  80283e:	8a 00                	mov    (%eax),%al
  802840:	84 c0                	test   %al,%al
  802842:	75 e5                	jne    802829 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802844:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802849:	c9                   	leave  
  80284a:	c3                   	ret    

0080284b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80284b:	55                   	push   %ebp
  80284c:	89 e5                	mov    %esp,%ebp
  80284e:	83 ec 04             	sub    $0x4,%esp
  802851:	8b 45 0c             	mov    0xc(%ebp),%eax
  802854:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802857:	eb 0d                	jmp    802866 <strfind+0x1b>
		if (*s == c)
  802859:	8b 45 08             	mov    0x8(%ebp),%eax
  80285c:	8a 00                	mov    (%eax),%al
  80285e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802861:	74 0e                	je     802871 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802863:	ff 45 08             	incl   0x8(%ebp)
  802866:	8b 45 08             	mov    0x8(%ebp),%eax
  802869:	8a 00                	mov    (%eax),%al
  80286b:	84 c0                	test   %al,%al
  80286d:	75 ea                	jne    802859 <strfind+0xe>
  80286f:	eb 01                	jmp    802872 <strfind+0x27>
		if (*s == c)
			break;
  802871:	90                   	nop
	return (char *) s;
  802872:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802875:	c9                   	leave  
  802876:	c3                   	ret    

00802877 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802877:	55                   	push   %ebp
  802878:	89 e5                	mov    %esp,%ebp
  80287a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80287d:	8b 45 08             	mov    0x8(%ebp),%eax
  802880:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802883:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802887:	76 63                	jbe    8028ec <memset+0x75>
		uint64 data_block = c;
  802889:	8b 45 0c             	mov    0xc(%ebp),%eax
  80288c:	99                   	cltd   
  80288d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802890:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802893:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802896:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802899:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80289d:	c1 e0 08             	shl    $0x8,%eax
  8028a0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028a3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8028a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028ac:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8028b0:	c1 e0 10             	shl    $0x10,%eax
  8028b3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028b6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8028b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028bf:	89 c2                	mov    %eax,%edx
  8028c1:	b8 00 00 00 00       	mov    $0x0,%eax
  8028c6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028c9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8028cc:	eb 18                	jmp    8028e6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8028ce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8028d1:	8d 41 08             	lea    0x8(%ecx),%eax
  8028d4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8028d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028dd:	89 01                	mov    %eax,(%ecx)
  8028df:	89 51 04             	mov    %edx,0x4(%ecx)
  8028e2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8028e6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028ea:	77 e2                	ja     8028ce <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8028ec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028f0:	74 23                	je     802915 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8028f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8028f8:	eb 0e                	jmp    802908 <memset+0x91>
			*p8++ = (uint8)c;
  8028fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028fd:	8d 50 01             	lea    0x1(%eax),%edx
  802900:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802903:	8b 55 0c             	mov    0xc(%ebp),%edx
  802906:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802908:	8b 45 10             	mov    0x10(%ebp),%eax
  80290b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80290e:	89 55 10             	mov    %edx,0x10(%ebp)
  802911:	85 c0                	test   %eax,%eax
  802913:	75 e5                	jne    8028fa <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802915:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802918:	c9                   	leave  
  802919:	c3                   	ret    

0080291a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80291a:	55                   	push   %ebp
  80291b:	89 e5                	mov    %esp,%ebp
  80291d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802920:	8b 45 0c             	mov    0xc(%ebp),%eax
  802923:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802926:	8b 45 08             	mov    0x8(%ebp),%eax
  802929:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80292c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802930:	76 24                	jbe    802956 <memcpy+0x3c>
		while(n >= 8){
  802932:	eb 1c                	jmp    802950 <memcpy+0x36>
			*d64 = *s64;
  802934:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802937:	8b 50 04             	mov    0x4(%eax),%edx
  80293a:	8b 00                	mov    (%eax),%eax
  80293c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80293f:	89 01                	mov    %eax,(%ecx)
  802941:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802944:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802948:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80294c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802950:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802954:	77 de                	ja     802934 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802956:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80295a:	74 31                	je     80298d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80295c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80295f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802962:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802965:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802968:	eb 16                	jmp    802980 <memcpy+0x66>
			*d8++ = *s8++;
  80296a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296d:	8d 50 01             	lea    0x1(%eax),%edx
  802970:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802973:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802976:	8d 4a 01             	lea    0x1(%edx),%ecx
  802979:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80297c:	8a 12                	mov    (%edx),%dl
  80297e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802980:	8b 45 10             	mov    0x10(%ebp),%eax
  802983:	8d 50 ff             	lea    -0x1(%eax),%edx
  802986:	89 55 10             	mov    %edx,0x10(%ebp)
  802989:	85 c0                	test   %eax,%eax
  80298b:	75 dd                	jne    80296a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80298d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802990:	c9                   	leave  
  802991:	c3                   	ret    

00802992 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802992:	55                   	push   %ebp
  802993:	89 e5                	mov    %esp,%ebp
  802995:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802998:	8b 45 0c             	mov    0xc(%ebp),%eax
  80299b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80299e:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8029a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029aa:	73 50                	jae    8029fc <memmove+0x6a>
  8029ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029af:	8b 45 10             	mov    0x10(%ebp),%eax
  8029b2:	01 d0                	add    %edx,%eax
  8029b4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029b7:	76 43                	jbe    8029fc <memmove+0x6a>
		s += n;
  8029b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8029bc:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8029bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8029c2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8029c5:	eb 10                	jmp    8029d7 <memmove+0x45>
			*--d = *--s;
  8029c7:	ff 4d f8             	decl   -0x8(%ebp)
  8029ca:	ff 4d fc             	decl   -0x4(%ebp)
  8029cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d0:	8a 10                	mov    (%eax),%dl
  8029d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029d5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8029d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8029da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8029e0:	85 c0                	test   %eax,%eax
  8029e2:	75 e3                	jne    8029c7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8029e4:	eb 23                	jmp    802a09 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8029e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029e9:	8d 50 01             	lea    0x1(%eax),%edx
  8029ec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8029ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029f2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029f5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8029f8:	8a 12                	mov    (%edx),%dl
  8029fa:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8029fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8029ff:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a02:	89 55 10             	mov    %edx,0x10(%ebp)
  802a05:	85 c0                	test   %eax,%eax
  802a07:	75 dd                	jne    8029e6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a09:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a0c:	c9                   	leave  
  802a0d:	c3                   	ret    

00802a0e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
  802a11:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a14:	8b 45 08             	mov    0x8(%ebp),%eax
  802a17:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a20:	eb 2a                	jmp    802a4c <memcmp+0x3e>
		if (*s1 != *s2)
  802a22:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a25:	8a 10                	mov    (%eax),%dl
  802a27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a2a:	8a 00                	mov    (%eax),%al
  802a2c:	38 c2                	cmp    %al,%dl
  802a2e:	74 16                	je     802a46 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a30:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a33:	8a 00                	mov    (%eax),%al
  802a35:	0f b6 d0             	movzbl %al,%edx
  802a38:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a3b:	8a 00                	mov    (%eax),%al
  802a3d:	0f b6 c0             	movzbl %al,%eax
  802a40:	29 c2                	sub    %eax,%edx
  802a42:	89 d0                	mov    %edx,%eax
  802a44:	eb 18                	jmp    802a5e <memcmp+0x50>
		s1++, s2++;
  802a46:	ff 45 fc             	incl   -0x4(%ebp)
  802a49:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802a4c:	8b 45 10             	mov    0x10(%ebp),%eax
  802a4f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a52:	89 55 10             	mov    %edx,0x10(%ebp)
  802a55:	85 c0                	test   %eax,%eax
  802a57:	75 c9                	jne    802a22 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802a59:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a5e:	c9                   	leave  
  802a5f:	c3                   	ret    

00802a60 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802a60:	55                   	push   %ebp
  802a61:	89 e5                	mov    %esp,%ebp
  802a63:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802a66:	8b 55 08             	mov    0x8(%ebp),%edx
  802a69:	8b 45 10             	mov    0x10(%ebp),%eax
  802a6c:	01 d0                	add    %edx,%eax
  802a6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802a71:	eb 15                	jmp    802a88 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802a73:	8b 45 08             	mov    0x8(%ebp),%eax
  802a76:	8a 00                	mov    (%eax),%al
  802a78:	0f b6 d0             	movzbl %al,%edx
  802a7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a7e:	0f b6 c0             	movzbl %al,%eax
  802a81:	39 c2                	cmp    %eax,%edx
  802a83:	74 0d                	je     802a92 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802a85:	ff 45 08             	incl   0x8(%ebp)
  802a88:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802a8e:	72 e3                	jb     802a73 <memfind+0x13>
  802a90:	eb 01                	jmp    802a93 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802a92:	90                   	nop
	return (void *) s;
  802a93:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a96:	c9                   	leave  
  802a97:	c3                   	ret    

00802a98 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802a98:	55                   	push   %ebp
  802a99:	89 e5                	mov    %esp,%ebp
  802a9b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802a9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802aa5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802aac:	eb 03                	jmp    802ab1 <strtol+0x19>
		s++;
  802aae:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802ab1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab4:	8a 00                	mov    (%eax),%al
  802ab6:	3c 20                	cmp    $0x20,%al
  802ab8:	74 f4                	je     802aae <strtol+0x16>
  802aba:	8b 45 08             	mov    0x8(%ebp),%eax
  802abd:	8a 00                	mov    (%eax),%al
  802abf:	3c 09                	cmp    $0x9,%al
  802ac1:	74 eb                	je     802aae <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac6:	8a 00                	mov    (%eax),%al
  802ac8:	3c 2b                	cmp    $0x2b,%al
  802aca:	75 05                	jne    802ad1 <strtol+0x39>
		s++;
  802acc:	ff 45 08             	incl   0x8(%ebp)
  802acf:	eb 13                	jmp    802ae4 <strtol+0x4c>
	else if (*s == '-')
  802ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad4:	8a 00                	mov    (%eax),%al
  802ad6:	3c 2d                	cmp    $0x2d,%al
  802ad8:	75 0a                	jne    802ae4 <strtol+0x4c>
		s++, neg = 1;
  802ada:	ff 45 08             	incl   0x8(%ebp)
  802add:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802ae4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ae8:	74 06                	je     802af0 <strtol+0x58>
  802aea:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802aee:	75 20                	jne    802b10 <strtol+0x78>
  802af0:	8b 45 08             	mov    0x8(%ebp),%eax
  802af3:	8a 00                	mov    (%eax),%al
  802af5:	3c 30                	cmp    $0x30,%al
  802af7:	75 17                	jne    802b10 <strtol+0x78>
  802af9:	8b 45 08             	mov    0x8(%ebp),%eax
  802afc:	40                   	inc    %eax
  802afd:	8a 00                	mov    (%eax),%al
  802aff:	3c 78                	cmp    $0x78,%al
  802b01:	75 0d                	jne    802b10 <strtol+0x78>
		s += 2, base = 16;
  802b03:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b07:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b0e:	eb 28                	jmp    802b38 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b10:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b14:	75 15                	jne    802b2b <strtol+0x93>
  802b16:	8b 45 08             	mov    0x8(%ebp),%eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	3c 30                	cmp    $0x30,%al
  802b1d:	75 0c                	jne    802b2b <strtol+0x93>
		s++, base = 8;
  802b1f:	ff 45 08             	incl   0x8(%ebp)
  802b22:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b29:	eb 0d                	jmp    802b38 <strtol+0xa0>
	else if (base == 0)
  802b2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b2f:	75 07                	jne    802b38 <strtol+0xa0>
		base = 10;
  802b31:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b38:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3b:	8a 00                	mov    (%eax),%al
  802b3d:	3c 2f                	cmp    $0x2f,%al
  802b3f:	7e 19                	jle    802b5a <strtol+0xc2>
  802b41:	8b 45 08             	mov    0x8(%ebp),%eax
  802b44:	8a 00                	mov    (%eax),%al
  802b46:	3c 39                	cmp    $0x39,%al
  802b48:	7f 10                	jg     802b5a <strtol+0xc2>
			dig = *s - '0';
  802b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4d:	8a 00                	mov    (%eax),%al
  802b4f:	0f be c0             	movsbl %al,%eax
  802b52:	83 e8 30             	sub    $0x30,%eax
  802b55:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b58:	eb 42                	jmp    802b9c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b5d:	8a 00                	mov    (%eax),%al
  802b5f:	3c 60                	cmp    $0x60,%al
  802b61:	7e 19                	jle    802b7c <strtol+0xe4>
  802b63:	8b 45 08             	mov    0x8(%ebp),%eax
  802b66:	8a 00                	mov    (%eax),%al
  802b68:	3c 7a                	cmp    $0x7a,%al
  802b6a:	7f 10                	jg     802b7c <strtol+0xe4>
			dig = *s - 'a' + 10;
  802b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6f:	8a 00                	mov    (%eax),%al
  802b71:	0f be c0             	movsbl %al,%eax
  802b74:	83 e8 57             	sub    $0x57,%eax
  802b77:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b7a:	eb 20                	jmp    802b9c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7f:	8a 00                	mov    (%eax),%al
  802b81:	3c 40                	cmp    $0x40,%al
  802b83:	7e 39                	jle    802bbe <strtol+0x126>
  802b85:	8b 45 08             	mov    0x8(%ebp),%eax
  802b88:	8a 00                	mov    (%eax),%al
  802b8a:	3c 5a                	cmp    $0x5a,%al
  802b8c:	7f 30                	jg     802bbe <strtol+0x126>
			dig = *s - 'A' + 10;
  802b8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b91:	8a 00                	mov    (%eax),%al
  802b93:	0f be c0             	movsbl %al,%eax
  802b96:	83 e8 37             	sub    $0x37,%eax
  802b99:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802b9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b9f:	3b 45 10             	cmp    0x10(%ebp),%eax
  802ba2:	7d 19                	jge    802bbd <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ba4:	ff 45 08             	incl   0x8(%ebp)
  802ba7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802baa:	0f af 45 10          	imul   0x10(%ebp),%eax
  802bae:	89 c2                	mov    %eax,%edx
  802bb0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bb3:	01 d0                	add    %edx,%eax
  802bb5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802bb8:	e9 7b ff ff ff       	jmp    802b38 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802bbd:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802bbe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bc2:	74 08                	je     802bcc <strtol+0x134>
		*endptr = (char *) s;
  802bc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bc7:	8b 55 08             	mov    0x8(%ebp),%edx
  802bca:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802bcc:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802bd0:	74 07                	je     802bd9 <strtol+0x141>
  802bd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bd5:	f7 d8                	neg    %eax
  802bd7:	eb 03                	jmp    802bdc <strtol+0x144>
  802bd9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802bdc:	c9                   	leave  
  802bdd:	c3                   	ret    

00802bde <ltostr>:

void
ltostr(long value, char *str)
{
  802bde:	55                   	push   %ebp
  802bdf:	89 e5                	mov    %esp,%ebp
  802be1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802be4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802beb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802bf2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf6:	79 13                	jns    802c0b <ltostr+0x2d>
	{
		neg = 1;
  802bf8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802bff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c02:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c05:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c08:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c13:	99                   	cltd   
  802c14:	f7 f9                	idiv   %ecx
  802c16:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c19:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c1c:	8d 50 01             	lea    0x1(%eax),%edx
  802c1f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c22:	89 c2                	mov    %eax,%edx
  802c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c27:	01 d0                	add    %edx,%eax
  802c29:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c2c:	83 c2 30             	add    $0x30,%edx
  802c2f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c31:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c34:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c39:	f7 e9                	imul   %ecx
  802c3b:	c1 fa 02             	sar    $0x2,%edx
  802c3e:	89 c8                	mov    %ecx,%eax
  802c40:	c1 f8 1f             	sar    $0x1f,%eax
  802c43:	29 c2                	sub    %eax,%edx
  802c45:	89 d0                	mov    %edx,%eax
  802c47:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802c4a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c4e:	75 bb                	jne    802c0b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802c50:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802c57:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c5a:	48                   	dec    %eax
  802c5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802c5e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c62:	74 3d                	je     802ca1 <ltostr+0xc3>
		start = 1 ;
  802c64:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802c6b:	eb 34                	jmp    802ca1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802c6d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c70:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c73:	01 d0                	add    %edx,%eax
  802c75:	8a 00                	mov    (%eax),%al
  802c77:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c80:	01 c2                	add    %eax,%edx
  802c82:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802c85:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c88:	01 c8                	add    %ecx,%eax
  802c8a:	8a 00                	mov    (%eax),%al
  802c8c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802c8e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c91:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c94:	01 c2                	add    %eax,%edx
  802c96:	8a 45 eb             	mov    -0x15(%ebp),%al
  802c99:	88 02                	mov    %al,(%edx)
		start++ ;
  802c9b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802c9e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ca1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ca7:	7c c4                	jl     802c6d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802ca9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802cac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802caf:	01 d0                	add    %edx,%eax
  802cb1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802cb4:	90                   	nop
  802cb5:	c9                   	leave  
  802cb6:	c3                   	ret    

00802cb7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802cb7:	55                   	push   %ebp
  802cb8:	89 e5                	mov    %esp,%ebp
  802cba:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802cbd:	ff 75 08             	pushl  0x8(%ebp)
  802cc0:	e8 c4 f9 ff ff       	call   802689 <strlen>
  802cc5:	83 c4 04             	add    $0x4,%esp
  802cc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ccb:	ff 75 0c             	pushl  0xc(%ebp)
  802cce:	e8 b6 f9 ff ff       	call   802689 <strlen>
  802cd3:	83 c4 04             	add    $0x4,%esp
  802cd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802cd9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802ce0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802ce7:	eb 17                	jmp    802d00 <strcconcat+0x49>
		final[s] = str1[s] ;
  802ce9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cec:	8b 45 10             	mov    0x10(%ebp),%eax
  802cef:	01 c2                	add    %eax,%edx
  802cf1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf7:	01 c8                	add    %ecx,%eax
  802cf9:	8a 00                	mov    (%eax),%al
  802cfb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802cfd:	ff 45 fc             	incl   -0x4(%ebp)
  802d00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d03:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d06:	7c e1                	jl     802ce9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d08:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d0f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d16:	eb 1f                	jmp    802d37 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d1b:	8d 50 01             	lea    0x1(%eax),%edx
  802d1e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d21:	89 c2                	mov    %eax,%edx
  802d23:	8b 45 10             	mov    0x10(%ebp),%eax
  802d26:	01 c2                	add    %eax,%edx
  802d28:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d2e:	01 c8                	add    %ecx,%eax
  802d30:	8a 00                	mov    (%eax),%al
  802d32:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d34:	ff 45 f8             	incl   -0x8(%ebp)
  802d37:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d3d:	7c d9                	jl     802d18 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802d3f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d42:	8b 45 10             	mov    0x10(%ebp),%eax
  802d45:	01 d0                	add    %edx,%eax
  802d47:	c6 00 00             	movb   $0x0,(%eax)
}
  802d4a:	90                   	nop
  802d4b:	c9                   	leave  
  802d4c:	c3                   	ret    

00802d4d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802d4d:	55                   	push   %ebp
  802d4e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802d50:	8b 45 14             	mov    0x14(%ebp),%eax
  802d53:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802d59:	8b 45 14             	mov    0x14(%ebp),%eax
  802d5c:	8b 00                	mov    (%eax),%eax
  802d5e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d65:	8b 45 10             	mov    0x10(%ebp),%eax
  802d68:	01 d0                	add    %edx,%eax
  802d6a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d70:	eb 0c                	jmp    802d7e <strsplit+0x31>
			*string++ = 0;
  802d72:	8b 45 08             	mov    0x8(%ebp),%eax
  802d75:	8d 50 01             	lea    0x1(%eax),%edx
  802d78:	89 55 08             	mov    %edx,0x8(%ebp)
  802d7b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d81:	8a 00                	mov    (%eax),%al
  802d83:	84 c0                	test   %al,%al
  802d85:	74 18                	je     802d9f <strsplit+0x52>
  802d87:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8a:	8a 00                	mov    (%eax),%al
  802d8c:	0f be c0             	movsbl %al,%eax
  802d8f:	50                   	push   %eax
  802d90:	ff 75 0c             	pushl  0xc(%ebp)
  802d93:	e8 83 fa ff ff       	call   80281b <strchr>
  802d98:	83 c4 08             	add    $0x8,%esp
  802d9b:	85 c0                	test   %eax,%eax
  802d9d:	75 d3                	jne    802d72 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802da2:	8a 00                	mov    (%eax),%al
  802da4:	84 c0                	test   %al,%al
  802da6:	74 5a                	je     802e02 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802da8:	8b 45 14             	mov    0x14(%ebp),%eax
  802dab:	8b 00                	mov    (%eax),%eax
  802dad:	83 f8 0f             	cmp    $0xf,%eax
  802db0:	75 07                	jne    802db9 <strsplit+0x6c>
		{
			return 0;
  802db2:	b8 00 00 00 00       	mov    $0x0,%eax
  802db7:	eb 66                	jmp    802e1f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802db9:	8b 45 14             	mov    0x14(%ebp),%eax
  802dbc:	8b 00                	mov    (%eax),%eax
  802dbe:	8d 48 01             	lea    0x1(%eax),%ecx
  802dc1:	8b 55 14             	mov    0x14(%ebp),%edx
  802dc4:	89 0a                	mov    %ecx,(%edx)
  802dc6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dcd:	8b 45 10             	mov    0x10(%ebp),%eax
  802dd0:	01 c2                	add    %eax,%edx
  802dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802dd7:	eb 03                	jmp    802ddc <strsplit+0x8f>
			string++;
  802dd9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  802ddf:	8a 00                	mov    (%eax),%al
  802de1:	84 c0                	test   %al,%al
  802de3:	74 8b                	je     802d70 <strsplit+0x23>
  802de5:	8b 45 08             	mov    0x8(%ebp),%eax
  802de8:	8a 00                	mov    (%eax),%al
  802dea:	0f be c0             	movsbl %al,%eax
  802ded:	50                   	push   %eax
  802dee:	ff 75 0c             	pushl  0xc(%ebp)
  802df1:	e8 25 fa ff ff       	call   80281b <strchr>
  802df6:	83 c4 08             	add    $0x8,%esp
  802df9:	85 c0                	test   %eax,%eax
  802dfb:	74 dc                	je     802dd9 <strsplit+0x8c>
			string++;
	}
  802dfd:	e9 6e ff ff ff       	jmp    802d70 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e02:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e03:	8b 45 14             	mov    0x14(%ebp),%eax
  802e06:	8b 00                	mov    (%eax),%eax
  802e08:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e0f:	8b 45 10             	mov    0x10(%ebp),%eax
  802e12:	01 d0                	add    %edx,%eax
  802e14:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e1a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e1f:	c9                   	leave  
  802e20:	c3                   	ret    

00802e21 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e21:	55                   	push   %ebp
  802e22:	89 e5                	mov    %esp,%ebp
  802e24:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e27:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e2d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e34:	eb 4a                	jmp    802e80 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e39:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3c:	01 c2                	add    %eax,%edx
  802e3e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e41:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e44:	01 c8                	add    %ecx,%eax
  802e46:	8a 00                	mov    (%eax),%al
  802e48:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802e4a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e50:	01 d0                	add    %edx,%eax
  802e52:	8a 00                	mov    (%eax),%al
  802e54:	3c 40                	cmp    $0x40,%al
  802e56:	7e 25                	jle    802e7d <str2lower+0x5c>
  802e58:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e5e:	01 d0                	add    %edx,%eax
  802e60:	8a 00                	mov    (%eax),%al
  802e62:	3c 5a                	cmp    $0x5a,%al
  802e64:	7f 17                	jg     802e7d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802e66:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e69:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6c:	01 d0                	add    %edx,%eax
  802e6e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e71:	8b 55 08             	mov    0x8(%ebp),%edx
  802e74:	01 ca                	add    %ecx,%edx
  802e76:	8a 12                	mov    (%edx),%dl
  802e78:	83 c2 20             	add    $0x20,%edx
  802e7b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e7d:	ff 45 fc             	incl   -0x4(%ebp)
  802e80:	ff 75 0c             	pushl  0xc(%ebp)
  802e83:	e8 01 f8 ff ff       	call   802689 <strlen>
  802e88:	83 c4 04             	add    $0x4,%esp
  802e8b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802e8e:	7f a6                	jg     802e36 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802e90:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e93:	c9                   	leave  
  802e94:	c3                   	ret    

00802e95 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802e95:	55                   	push   %ebp
  802e96:	89 e5                	mov    %esp,%ebp
  802e98:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802e9b:	a1 10 60 80 00       	mov    0x806010,%eax
  802ea0:	85 c0                	test   %eax,%eax
  802ea2:	74 2d                	je     802ed1 <uheap_init+0x3c>
	{
		buddy_init();
  802ea4:	e8 42 0c 00 00       	call   803aeb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ea9:	e8 ec 0a 00 00       	call   80399a <sys_get_uheap_strategy>
  802eae:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802eb3:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802eba:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802ebd:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802ec4:	00 00 80 
		__firstTimeFlag = 0;
  802ec7:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802ece:	00 00 00 
	}
}
  802ed1:	90                   	nop
  802ed2:	c9                   	leave  
  802ed3:	c3                   	ret    

00802ed4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802ed4:	55                   	push   %ebp
  802ed5:	89 e5                	mov    %esp,%ebp
  802ed7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802eda:	8b 45 08             	mov    0x8(%ebp),%eax
  802edd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802ee0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ee3:	05 00 00 00 80       	add    $0x80000000,%eax
  802ee8:	c1 e8 0c             	shr    $0xc,%eax
  802eeb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802eee:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ef1:	c9                   	leave  
  802ef2:	c3                   	ret    

00802ef3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802ef3:	55                   	push   %ebp
  802ef4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef9:	05 00 00 08 00       	add    $0x80000,%eax
  802efe:	c1 e0 0c             	shl    $0xc,%eax
}
  802f01:	5d                   	pop    %ebp
  802f02:	c3                   	ret    

00802f03 <uremgap>:

void uremgap(uint32 curgap)
{
  802f03:	55                   	push   %ebp
  802f04:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802f06:	8b 45 08             	mov    0x8(%ebp),%eax
  802f09:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f10:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f15:	74 1d                	je     802f34 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802f17:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f21:	8b 55 08             	mov    0x8(%ebp),%edx
  802f24:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802f2b:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802f32:	eb 0f                	jmp    802f43 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802f34:	8b 45 08             	mov    0x8(%ebp),%eax
  802f37:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f3e:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802f43:	8b 45 08             	mov    0x8(%ebp),%eax
  802f46:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f4d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f52:	74 1d                	je     802f71 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802f54:	8b 45 08             	mov    0x8(%ebp),%eax
  802f57:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f5e:	8b 55 08             	mov    0x8(%ebp),%edx
  802f61:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802f68:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802f6f:	eb 0f                	jmp    802f80 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802f71:	8b 45 08             	mov    0x8(%ebp),%eax
  802f74:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f7b:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802f80:	8b 45 08             	mov    0x8(%ebp),%eax
  802f83:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802f8a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f91:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802f98:	00 00 00 a0 
}
  802f9c:	90                   	nop
  802f9d:	5d                   	pop    %ebp
  802f9e:	c3                   	ret    

00802f9f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802f9f:	55                   	push   %ebp
  802fa0:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802fa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fa5:	8b 55 08             	mov    0x8(%ebp),%edx
  802fa8:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802faf:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802fb6:	75 1a                	jne    802fd2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802fb8:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802fbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fc1:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802fc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fcb:	a3 08 60 80 00       	mov    %eax,0x806008
  802fd0:	eb 21                	jmp    802ff3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd5:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802fdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fdf:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe9:	8b 55 0c             	mov    0xc(%ebp),%edx
  802fec:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802ff3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ff6:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802ffd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803002:	74 16                	je     80301a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803004:	8b 45 0c             	mov    0xc(%ebp),%eax
  803007:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80300e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803011:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803018:	eb 08                	jmp    803022 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80301a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80301d:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  803022:	90                   	nop
  803023:	5d                   	pop    %ebp
  803024:	c3                   	ret    

00803025 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803025:	55                   	push   %ebp
  803026:	89 e5                	mov    %esp,%ebp
  803028:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80302b:	83 ec 0c             	sub    $0xc,%esp
  80302e:	68 00 10 00 00       	push   $0x1000
  803033:	e8 6a 00 00 00       	call   8030a2 <malloc>
  803038:	83 c4 10             	add    $0x10,%esp
  80303b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80303e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803042:	75 07                	jne    80304b <create_buddy_space+0x26>
  803044:	b8 00 00 00 00       	mov    $0x0,%eax
  803049:	eb 22                	jmp    80306d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80304b:	83 ec 0c             	sub    $0xc,%esp
  80304e:	ff 75 f4             	pushl  -0xc(%ebp)
  803051:	e8 7e fe ff ff       	call   802ed4 <ugetindex>
  803056:	83 c4 10             	add    $0x10,%esp
  803059:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80305c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305f:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  803066:	01 00 00 00 
	return va;
  80306a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80306d:	c9                   	leave  
  80306e:	c3                   	ret    

0080306f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80306f:	55                   	push   %ebp
  803070:	89 e5                	mov    %esp,%ebp
  803072:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803075:	ff 75 08             	pushl  0x8(%ebp)
  803078:	e8 57 fe ff ff       	call   802ed4 <ugetindex>
  80307d:	83 c4 04             	add    $0x4,%esp
  803080:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  803083:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803086:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  80308d:	00 00 00 00 
	free(va);
  803091:	83 ec 0c             	sub    $0xc,%esp
  803094:	ff 75 08             	pushl  0x8(%ebp)
  803097:	e8 4c 02 00 00       	call   8032e8 <free>
  80309c:	83 c4 10             	add    $0x10,%esp
}
  80309f:	90                   	nop
  8030a0:	c9                   	leave  
  8030a1:	c3                   	ret    

008030a2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8030a2:	55                   	push   %ebp
  8030a3:	89 e5                	mov    %esp,%ebp
  8030a5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8030a8:	e8 e8 fd ff ff       	call   802e95 <uheap_init>
	if (size == 0) return NULL ;
  8030ad:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030b1:	75 0a                	jne    8030bd <malloc+0x1b>
  8030b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8030b8:	e9 29 02 00 00       	jmp    8032e6 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8030bd:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8030c4:	77 13                	ja     8030d9 <malloc+0x37>
  8030c6:	83 ec 0c             	sub    $0xc,%esp
  8030c9:	ff 75 08             	pushl  0x8(%ebp)
  8030cc:	e8 d4 0a 00 00       	call   803ba5 <alloc_block>
  8030d1:	83 c4 10             	add    $0x10,%esp
  8030d4:	e9 0d 02 00 00       	jmp    8032e6 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8030d9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8030e0:	76 0a                	jbe    8030ec <malloc+0x4a>
  8030e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8030e7:	e9 fa 01 00 00       	jmp    8032e6 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8030ec:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8030f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8030f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030f9:	01 d0                	add    %edx,%eax
  8030fb:	48                   	dec    %eax
  8030fc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8030ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803102:	ba 00 00 00 00       	mov    $0x0,%edx
  803107:	f7 75 ec             	divl   -0x14(%ebp)
  80310a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80310d:	29 d0                	sub    %edx,%eax
  80310f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  803112:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803119:	a1 08 60 80 00       	mov    0x806008,%eax
  80311e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803121:	eb 4b                	jmp    80316e <malloc+0xcc>
	{
		if(usz[cur] == size){
  803123:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803126:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80312d:	3b 45 08             	cmp    0x8(%ebp),%eax
  803130:	75 08                	jne    80313a <malloc+0x98>
			mx = cur;
  803132:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803135:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803138:	eb 3d                	jmp    803177 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80313a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803141:	74 18                	je     80315b <malloc+0xb9>
  803143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803146:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80314d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803150:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803157:	39 c2                	cmp    %eax,%edx
  803159:	73 06                	jae    803161 <malloc+0xbf>
  80315b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803161:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803164:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80316b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80316e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803175:	75 ac                	jne    803123 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803177:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80317e:	0f 84 a3 00 00 00    	je     803227 <malloc+0x185>
  803184:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803187:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80318e:	3b 45 08             	cmp    0x8(%ebp),%eax
  803191:	0f 86 90 00 00 00    	jbe    803227 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803197:	83 ec 0c             	sub    $0xc,%esp
  80319a:	ff 75 f0             	pushl  -0x10(%ebp)
  80319d:	e8 51 fd ff ff       	call   802ef3 <ugetaddr>
  8031a2:	83 c4 10             	add    $0x10,%esp
  8031a5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8031a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ab:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031b2:	2b 45 08             	sub    0x8(%ebp),%eax
  8031b5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8031b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bb:	c1 e8 0c             	shr    $0xc,%eax
  8031be:	89 c2                	mov    %eax,%edx
  8031c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c3:	01 d0                	add    %edx,%eax
  8031c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8031c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031cb:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8031d2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8031d5:	83 ec 0c             	sub    $0xc,%esp
  8031d8:	ff 75 f0             	pushl  -0x10(%ebp)
  8031db:	e8 23 fd ff ff       	call   802f03 <uremgap>
  8031e0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8031e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8031e9:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8031f0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031f3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8031f6:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8031fd:	83 ec 08             	sub    $0x8,%esp
  803200:	ff 75 dc             	pushl  -0x24(%ebp)
  803203:	ff 75 d8             	pushl  -0x28(%ebp)
  803206:	e8 94 fd ff ff       	call   802f9f <uaddgap>
  80320b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80320e:	83 ec 08             	sub    $0x8,%esp
  803211:	ff 75 08             	pushl  0x8(%ebp)
  803214:	ff 75 e4             	pushl  -0x1c(%ebp)
  803217:	e8 b3 08 00 00       	call   803acf <sys_allocate_user_mem>
  80321c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80321f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803222:	e9 bf 00 00 00       	jmp    8032e6 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803227:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80322e:	74 51                	je     803281 <malloc+0x1df>
  803230:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803233:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80323a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80323d:	75 42                	jne    803281 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80323f:	83 ec 0c             	sub    $0xc,%esp
  803242:	ff 75 f0             	pushl  -0x10(%ebp)
  803245:	e8 a9 fc ff ff       	call   802ef3 <ugetaddr>
  80324a:	83 c4 10             	add    $0x10,%esp
  80324d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803250:	83 ec 0c             	sub    $0xc,%esp
  803253:	ff 75 f0             	pushl  -0x10(%ebp)
  803256:	e8 a8 fc ff ff       	call   802f03 <uremgap>
  80325b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80325e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803261:	8b 55 08             	mov    0x8(%ebp),%edx
  803264:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80326b:	83 ec 08             	sub    $0x8,%esp
  80326e:	ff 75 08             	pushl  0x8(%ebp)
  803271:	ff 75 d4             	pushl  -0x2c(%ebp)
  803274:	e8 56 08 00 00       	call   803acf <sys_allocate_user_mem>
  803279:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80327c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80327f:	eb 65                	jmp    8032e6 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803281:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803286:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80328b:	29 c2                	sub    %eax,%edx
  80328d:	89 d0                	mov    %edx,%eax
  80328f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803292:	73 07                	jae    80329b <malloc+0x1f9>
  803294:	b8 00 00 00 00       	mov    $0x0,%eax
  803299:	eb 4b                	jmp    8032e6 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80329b:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032a0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8032a3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032a6:	83 ec 0c             	sub    $0xc,%esp
  8032a9:	50                   	push   %eax
  8032aa:	e8 25 fc ff ff       	call   802ed4 <ugetindex>
  8032af:	83 c4 10             	add    $0x10,%esp
  8032b2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8032b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8032bb:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8032c2:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8032c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8032cb:	01 d0                	add    %edx,%eax
  8032cd:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8032d2:	83 ec 08             	sub    $0x8,%esp
  8032d5:	ff 75 08             	pushl  0x8(%ebp)
  8032d8:	ff 75 d0             	pushl  -0x30(%ebp)
  8032db:	e8 ef 07 00 00       	call   803acf <sys_allocate_user_mem>
  8032e0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8032e3:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8032e6:	c9                   	leave  
  8032e7:	c3                   	ret    

008032e8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8032e8:	55                   	push   %ebp
  8032e9:	89 e5                	mov    %esp,%ebp
  8032eb:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8032ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8032f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8032f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f7:	85 c0                	test   %eax,%eax
  8032f9:	0f 89 fd 01 00 00    	jns    8034fc <free+0x214>
  8032ff:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803304:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803307:	0f 83 ef 01 00 00    	jae    8034fc <free+0x214>
  80330d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803311:	0f 84 e5 01 00 00    	je     8034fc <free+0x214>
	uint32 index = ugetindex((void*)va);
  803317:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80331a:	50                   	push   %eax
  80331b:	e8 b4 fb ff ff       	call   802ed4 <ugetindex>
  803320:	83 c4 04             	add    $0x4,%esp
  803323:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803326:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803329:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803330:	85 c0                	test   %eax,%eax
  803332:	74 13                	je     803347 <free+0x5f>
		free_block(virtual_address);
  803334:	83 ec 0c             	sub    $0xc,%esp
  803337:	ff 75 08             	pushl  0x8(%ebp)
  80333a:	e8 1c 0d 00 00       	call   80405b <free_block>
  80333f:	83 c4 10             	add    $0x10,%esp
		return;
  803342:	e9 b9 01 00 00       	jmp    803500 <free+0x218>
	}
	uint32 size = usz[index];
  803347:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803351:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803354:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803357:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80335a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803361:	a1 08 60 80 00       	mov    0x806008,%eax
  803366:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803369:	eb 1b                	jmp    803386 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80336b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803371:	73 1e                	jae    803391 <free+0xa9>
  803373:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803376:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803379:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803383:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803386:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80338d:	75 dc                	jne    80336b <free+0x83>
  80338f:	eb 01                	jmp    803392 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803391:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803392:	83 ec 08             	sub    $0x8,%esp
  803395:	ff 75 e0             	pushl  -0x20(%ebp)
  803398:	ff 75 f0             	pushl  -0x10(%ebp)
  80339b:	e8 ff fb ff ff       	call   802f9f <uaddgap>
  8033a0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8033a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033a6:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8033ad:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8033b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033b3:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8033ba:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8033bd:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8033c4:	74 55                	je     80341b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8033c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033c9:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033d0:	c1 e8 0c             	shr    $0xc,%eax
  8033d3:	89 c2                	mov    %eax,%edx
  8033d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d8:	01 d0                	add    %edx,%eax
  8033da:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8033dd:	75 3c                	jne    80341b <free+0x133>
			usz[cur] += usz[nxt];
  8033df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033e2:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8033e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033ec:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033f3:	01 c2                	add    %eax,%edx
  8033f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033f8:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8033ff:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803402:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803409:	00 00 00 00 
			uremgap(nxt);
  80340d:	83 ec 0c             	sub    $0xc,%esp
  803410:	ff 75 dc             	pushl  -0x24(%ebp)
  803413:	e8 eb fa ff ff       	call   802f03 <uremgap>
  803418:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80341b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803422:	74 5b                	je     80347f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803424:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803427:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80342e:	c1 e8 0c             	shr    $0xc,%eax
  803431:	89 c2                	mov    %eax,%edx
  803433:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803436:	01 d0                	add    %edx,%eax
  803438:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80343b:	75 42                	jne    80347f <free+0x197>
			usz[prv] += usz[cur];
  80343d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803440:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803447:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80344a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803451:	01 c2                	add    %eax,%edx
  803453:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803456:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  80345d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803460:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803467:	00 00 00 00 
			uremgap(cur);
  80346b:	83 ec 0c             	sub    $0xc,%esp
  80346e:	ff 75 e0             	pushl  -0x20(%ebp)
  803471:	e8 8d fa ff ff       	call   802f03 <uremgap>
  803476:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803479:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80347c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80347f:	83 ec 08             	sub    $0x8,%esp
  803482:	ff 75 e4             	pushl  -0x1c(%ebp)
  803485:	ff 75 ec             	pushl  -0x14(%ebp)
  803488:	e8 26 06 00 00       	call   803ab3 <sys_free_user_mem>
  80348d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803490:	eb 5c                	jmp    8034ee <free+0x206>
		uint32 tmp = ULastGap;
  803492:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803497:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80349a:	83 ec 0c             	sub    $0xc,%esp
  80349d:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034a0:	e8 4e fa ff ff       	call   802ef3 <ugetaddr>
  8034a5:	83 c4 10             	add    $0x10,%esp
  8034a8:	89 c2                	mov    %eax,%edx
  8034aa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034ad:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8034b4:	01 c2                	add    %eax,%edx
  8034b6:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8034bb:	39 c2                	cmp    %eax,%edx
  8034bd:	75 40                	jne    8034ff <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8034bf:	83 ec 0c             	sub    $0xc,%esp
  8034c2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034c5:	e8 29 fa ff ff       	call   802ef3 <ugetaddr>
  8034ca:	83 c4 10             	add    $0x10,%esp
  8034cd:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8034d2:	83 ec 0c             	sub    $0xc,%esp
  8034d5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034d8:	e8 26 fa ff ff       	call   802f03 <uremgap>
  8034dd:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8034e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034e3:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8034ea:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8034ee:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8034f3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034f8:	75 98                	jne    803492 <free+0x1aa>
  8034fa:	eb 04                	jmp    803500 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8034fc:	90                   	nop
  8034fd:	eb 01                	jmp    803500 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8034ff:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803500:	c9                   	leave  
  803501:	c3                   	ret    

00803502 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803502:	55                   	push   %ebp
  803503:	89 e5                	mov    %esp,%ebp
  803505:	83 ec 18             	sub    $0x18,%esp
  803508:	8b 45 10             	mov    0x10(%ebp),%eax
  80350b:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80350e:	e8 82 f9 ff ff       	call   802e95 <uheap_init>
	if (size == 0) return NULL ;
  803513:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803517:	75 07                	jne    803520 <smalloc+0x1e>
  803519:	b8 00 00 00 00       	mov    $0x0,%eax
  80351e:	eb 17                	jmp    803537 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  803520:	83 ec 04             	sub    $0x4,%esp
  803523:	68 28 58 80 00       	push   $0x805828
  803528:	68 e4 00 00 00       	push   $0xe4
  80352d:	68 4e 58 80 00       	push   $0x80584e
  803532:	e8 ab e7 ff ff       	call   801ce2 <_panic>
}
  803537:	c9                   	leave  
  803538:	c3                   	ret    

00803539 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803539:	55                   	push   %ebp
  80353a:	89 e5                	mov    %esp,%ebp
  80353c:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80353f:	e8 51 f9 ff ff       	call   802e95 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  803544:	83 ec 04             	sub    $0x4,%esp
  803547:	68 5c 58 80 00       	push   $0x80585c
  80354c:	68 f4 00 00 00       	push   $0xf4
  803551:	68 4e 58 80 00       	push   $0x80584e
  803556:	e8 87 e7 ff ff       	call   801ce2 <_panic>

0080355b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80355b:	55                   	push   %ebp
  80355c:	89 e5                	mov    %esp,%ebp
  80355e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803561:	83 ec 04             	sub    $0x4,%esp
  803564:	68 80 58 80 00       	push   $0x805880
  803569:	68 03 01 00 00       	push   $0x103
  80356e:	68 4e 58 80 00       	push   $0x80584e
  803573:	e8 6a e7 ff ff       	call   801ce2 <_panic>

00803578 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803578:	55                   	push   %ebp
  803579:	89 e5                	mov    %esp,%ebp
  80357b:	57                   	push   %edi
  80357c:	56                   	push   %esi
  80357d:	53                   	push   %ebx
  80357e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803581:	8b 45 08             	mov    0x8(%ebp),%eax
  803584:	8b 55 0c             	mov    0xc(%ebp),%edx
  803587:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80358a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80358d:	8b 7d 18             	mov    0x18(%ebp),%edi
  803590:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803593:	cd 30                	int    $0x30
  803595:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803598:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80359b:	83 c4 10             	add    $0x10,%esp
  80359e:	5b                   	pop    %ebx
  80359f:	5e                   	pop    %esi
  8035a0:	5f                   	pop    %edi
  8035a1:	5d                   	pop    %ebp
  8035a2:	c3                   	ret    

008035a3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8035a3:	55                   	push   %ebp
  8035a4:	89 e5                	mov    %esp,%ebp
  8035a6:	83 ec 04             	sub    $0x4,%esp
  8035a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8035ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8035af:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8035b2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8035b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8035b9:	6a 00                	push   $0x0
  8035bb:	51                   	push   %ecx
  8035bc:	52                   	push   %edx
  8035bd:	ff 75 0c             	pushl  0xc(%ebp)
  8035c0:	50                   	push   %eax
  8035c1:	6a 00                	push   $0x0
  8035c3:	e8 b0 ff ff ff       	call   803578 <syscall>
  8035c8:	83 c4 18             	add    $0x18,%esp
}
  8035cb:	90                   	nop
  8035cc:	c9                   	leave  
  8035cd:	c3                   	ret    

008035ce <sys_cgetc>:

int
sys_cgetc(void)
{
  8035ce:	55                   	push   %ebp
  8035cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8035d1:	6a 00                	push   $0x0
  8035d3:	6a 00                	push   $0x0
  8035d5:	6a 00                	push   $0x0
  8035d7:	6a 00                	push   $0x0
  8035d9:	6a 00                	push   $0x0
  8035db:	6a 02                	push   $0x2
  8035dd:	e8 96 ff ff ff       	call   803578 <syscall>
  8035e2:	83 c4 18             	add    $0x18,%esp
}
  8035e5:	c9                   	leave  
  8035e6:	c3                   	ret    

008035e7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8035e7:	55                   	push   %ebp
  8035e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8035ea:	6a 00                	push   $0x0
  8035ec:	6a 00                	push   $0x0
  8035ee:	6a 00                	push   $0x0
  8035f0:	6a 00                	push   $0x0
  8035f2:	6a 00                	push   $0x0
  8035f4:	6a 03                	push   $0x3
  8035f6:	e8 7d ff ff ff       	call   803578 <syscall>
  8035fb:	83 c4 18             	add    $0x18,%esp
}
  8035fe:	90                   	nop
  8035ff:	c9                   	leave  
  803600:	c3                   	ret    

00803601 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803601:	55                   	push   %ebp
  803602:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803604:	6a 00                	push   $0x0
  803606:	6a 00                	push   $0x0
  803608:	6a 00                	push   $0x0
  80360a:	6a 00                	push   $0x0
  80360c:	6a 00                	push   $0x0
  80360e:	6a 04                	push   $0x4
  803610:	e8 63 ff ff ff       	call   803578 <syscall>
  803615:	83 c4 18             	add    $0x18,%esp
}
  803618:	90                   	nop
  803619:	c9                   	leave  
  80361a:	c3                   	ret    

0080361b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80361b:	55                   	push   %ebp
  80361c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80361e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803621:	8b 45 08             	mov    0x8(%ebp),%eax
  803624:	6a 00                	push   $0x0
  803626:	6a 00                	push   $0x0
  803628:	6a 00                	push   $0x0
  80362a:	52                   	push   %edx
  80362b:	50                   	push   %eax
  80362c:	6a 08                	push   $0x8
  80362e:	e8 45 ff ff ff       	call   803578 <syscall>
  803633:	83 c4 18             	add    $0x18,%esp
}
  803636:	c9                   	leave  
  803637:	c3                   	ret    

00803638 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803638:	55                   	push   %ebp
  803639:	89 e5                	mov    %esp,%ebp
  80363b:	56                   	push   %esi
  80363c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80363d:	8b 75 18             	mov    0x18(%ebp),%esi
  803640:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803643:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803646:	8b 55 0c             	mov    0xc(%ebp),%edx
  803649:	8b 45 08             	mov    0x8(%ebp),%eax
  80364c:	56                   	push   %esi
  80364d:	53                   	push   %ebx
  80364e:	51                   	push   %ecx
  80364f:	52                   	push   %edx
  803650:	50                   	push   %eax
  803651:	6a 09                	push   $0x9
  803653:	e8 20 ff ff ff       	call   803578 <syscall>
  803658:	83 c4 18             	add    $0x18,%esp
}
  80365b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80365e:	5b                   	pop    %ebx
  80365f:	5e                   	pop    %esi
  803660:	5d                   	pop    %ebp
  803661:	c3                   	ret    

00803662 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803662:	55                   	push   %ebp
  803663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803665:	6a 00                	push   $0x0
  803667:	6a 00                	push   $0x0
  803669:	6a 00                	push   $0x0
  80366b:	6a 00                	push   $0x0
  80366d:	ff 75 08             	pushl  0x8(%ebp)
  803670:	6a 0a                	push   $0xa
  803672:	e8 01 ff ff ff       	call   803578 <syscall>
  803677:	83 c4 18             	add    $0x18,%esp
}
  80367a:	c9                   	leave  
  80367b:	c3                   	ret    

0080367c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80367c:	55                   	push   %ebp
  80367d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80367f:	6a 00                	push   $0x0
  803681:	6a 00                	push   $0x0
  803683:	6a 00                	push   $0x0
  803685:	ff 75 0c             	pushl  0xc(%ebp)
  803688:	ff 75 08             	pushl  0x8(%ebp)
  80368b:	6a 0b                	push   $0xb
  80368d:	e8 e6 fe ff ff       	call   803578 <syscall>
  803692:	83 c4 18             	add    $0x18,%esp
}
  803695:	c9                   	leave  
  803696:	c3                   	ret    

00803697 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803697:	55                   	push   %ebp
  803698:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80369a:	6a 00                	push   $0x0
  80369c:	6a 00                	push   $0x0
  80369e:	6a 00                	push   $0x0
  8036a0:	6a 00                	push   $0x0
  8036a2:	6a 00                	push   $0x0
  8036a4:	6a 0c                	push   $0xc
  8036a6:	e8 cd fe ff ff       	call   803578 <syscall>
  8036ab:	83 c4 18             	add    $0x18,%esp
}
  8036ae:	c9                   	leave  
  8036af:	c3                   	ret    

008036b0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8036b0:	55                   	push   %ebp
  8036b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8036b3:	6a 00                	push   $0x0
  8036b5:	6a 00                	push   $0x0
  8036b7:	6a 00                	push   $0x0
  8036b9:	6a 00                	push   $0x0
  8036bb:	6a 00                	push   $0x0
  8036bd:	6a 0d                	push   $0xd
  8036bf:	e8 b4 fe ff ff       	call   803578 <syscall>
  8036c4:	83 c4 18             	add    $0x18,%esp
}
  8036c7:	c9                   	leave  
  8036c8:	c3                   	ret    

008036c9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8036c9:	55                   	push   %ebp
  8036ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8036cc:	6a 00                	push   $0x0
  8036ce:	6a 00                	push   $0x0
  8036d0:	6a 00                	push   $0x0
  8036d2:	6a 00                	push   $0x0
  8036d4:	6a 00                	push   $0x0
  8036d6:	6a 0e                	push   $0xe
  8036d8:	e8 9b fe ff ff       	call   803578 <syscall>
  8036dd:	83 c4 18             	add    $0x18,%esp
}
  8036e0:	c9                   	leave  
  8036e1:	c3                   	ret    

008036e2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8036e2:	55                   	push   %ebp
  8036e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8036e5:	6a 00                	push   $0x0
  8036e7:	6a 00                	push   $0x0
  8036e9:	6a 00                	push   $0x0
  8036eb:	6a 00                	push   $0x0
  8036ed:	6a 00                	push   $0x0
  8036ef:	6a 0f                	push   $0xf
  8036f1:	e8 82 fe ff ff       	call   803578 <syscall>
  8036f6:	83 c4 18             	add    $0x18,%esp
}
  8036f9:	c9                   	leave  
  8036fa:	c3                   	ret    

008036fb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8036fb:	55                   	push   %ebp
  8036fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8036fe:	6a 00                	push   $0x0
  803700:	6a 00                	push   $0x0
  803702:	6a 00                	push   $0x0
  803704:	6a 00                	push   $0x0
  803706:	ff 75 08             	pushl  0x8(%ebp)
  803709:	6a 10                	push   $0x10
  80370b:	e8 68 fe ff ff       	call   803578 <syscall>
  803710:	83 c4 18             	add    $0x18,%esp
}
  803713:	c9                   	leave  
  803714:	c3                   	ret    

00803715 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803715:	55                   	push   %ebp
  803716:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803718:	6a 00                	push   $0x0
  80371a:	6a 00                	push   $0x0
  80371c:	6a 00                	push   $0x0
  80371e:	6a 00                	push   $0x0
  803720:	6a 00                	push   $0x0
  803722:	6a 11                	push   $0x11
  803724:	e8 4f fe ff ff       	call   803578 <syscall>
  803729:	83 c4 18             	add    $0x18,%esp
}
  80372c:	90                   	nop
  80372d:	c9                   	leave  
  80372e:	c3                   	ret    

0080372f <sys_cputc>:

void
sys_cputc(const char c)
{
  80372f:	55                   	push   %ebp
  803730:	89 e5                	mov    %esp,%ebp
  803732:	83 ec 04             	sub    $0x4,%esp
  803735:	8b 45 08             	mov    0x8(%ebp),%eax
  803738:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80373b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80373f:	6a 00                	push   $0x0
  803741:	6a 00                	push   $0x0
  803743:	6a 00                	push   $0x0
  803745:	6a 00                	push   $0x0
  803747:	50                   	push   %eax
  803748:	6a 01                	push   $0x1
  80374a:	e8 29 fe ff ff       	call   803578 <syscall>
  80374f:	83 c4 18             	add    $0x18,%esp
}
  803752:	90                   	nop
  803753:	c9                   	leave  
  803754:	c3                   	ret    

00803755 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803755:	55                   	push   %ebp
  803756:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803758:	6a 00                	push   $0x0
  80375a:	6a 00                	push   $0x0
  80375c:	6a 00                	push   $0x0
  80375e:	6a 00                	push   $0x0
  803760:	6a 00                	push   $0x0
  803762:	6a 14                	push   $0x14
  803764:	e8 0f fe ff ff       	call   803578 <syscall>
  803769:	83 c4 18             	add    $0x18,%esp
}
  80376c:	90                   	nop
  80376d:	c9                   	leave  
  80376e:	c3                   	ret    

0080376f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80376f:	55                   	push   %ebp
  803770:	89 e5                	mov    %esp,%ebp
  803772:	83 ec 04             	sub    $0x4,%esp
  803775:	8b 45 10             	mov    0x10(%ebp),%eax
  803778:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80377b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80377e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803782:	8b 45 08             	mov    0x8(%ebp),%eax
  803785:	6a 00                	push   $0x0
  803787:	51                   	push   %ecx
  803788:	52                   	push   %edx
  803789:	ff 75 0c             	pushl  0xc(%ebp)
  80378c:	50                   	push   %eax
  80378d:	6a 15                	push   $0x15
  80378f:	e8 e4 fd ff ff       	call   803578 <syscall>
  803794:	83 c4 18             	add    $0x18,%esp
}
  803797:	c9                   	leave  
  803798:	c3                   	ret    

00803799 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803799:	55                   	push   %ebp
  80379a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80379c:	8b 55 10             	mov    0x10(%ebp),%edx
  80379f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037a2:	6a 00                	push   $0x0
  8037a4:	6a 00                	push   $0x0
  8037a6:	52                   	push   %edx
  8037a7:	50                   	push   %eax
  8037a8:	ff 75 08             	pushl  0x8(%ebp)
  8037ab:	6a 16                	push   $0x16
  8037ad:	e8 c6 fd ff ff       	call   803578 <syscall>
  8037b2:	83 c4 18             	add    $0x18,%esp
}
  8037b5:	c9                   	leave  
  8037b6:	c3                   	ret    

008037b7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8037b7:	55                   	push   %ebp
  8037b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8037ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8037c0:	6a 00                	push   $0x0
  8037c2:	6a 00                	push   $0x0
  8037c4:	6a 00                	push   $0x0
  8037c6:	52                   	push   %edx
  8037c7:	50                   	push   %eax
  8037c8:	6a 17                	push   $0x17
  8037ca:	e8 a9 fd ff ff       	call   803578 <syscall>
  8037cf:	83 c4 18             	add    $0x18,%esp
}
  8037d2:	c9                   	leave  
  8037d3:	c3                   	ret    

008037d4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8037d4:	55                   	push   %ebp
  8037d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8037d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037da:	8b 45 08             	mov    0x8(%ebp),%eax
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 00                	push   $0x0
  8037e1:	6a 00                	push   $0x0
  8037e3:	52                   	push   %edx
  8037e4:	50                   	push   %eax
  8037e5:	6a 18                	push   $0x18
  8037e7:	e8 8c fd ff ff       	call   803578 <syscall>
  8037ec:	83 c4 18             	add    $0x18,%esp
}
  8037ef:	c9                   	leave  
  8037f0:	c3                   	ret    

008037f1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8037f1:	55                   	push   %ebp
  8037f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8037f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8037f7:	6a 00                	push   $0x0
  8037f9:	ff 75 14             	pushl  0x14(%ebp)
  8037fc:	ff 75 10             	pushl  0x10(%ebp)
  8037ff:	ff 75 0c             	pushl  0xc(%ebp)
  803802:	50                   	push   %eax
  803803:	6a 19                	push   $0x19
  803805:	e8 6e fd ff ff       	call   803578 <syscall>
  80380a:	83 c4 18             	add    $0x18,%esp
}
  80380d:	c9                   	leave  
  80380e:	c3                   	ret    

0080380f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80380f:	55                   	push   %ebp
  803810:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803812:	8b 45 08             	mov    0x8(%ebp),%eax
  803815:	6a 00                	push   $0x0
  803817:	6a 00                	push   $0x0
  803819:	6a 00                	push   $0x0
  80381b:	6a 00                	push   $0x0
  80381d:	50                   	push   %eax
  80381e:	6a 1a                	push   $0x1a
  803820:	e8 53 fd ff ff       	call   803578 <syscall>
  803825:	83 c4 18             	add    $0x18,%esp
}
  803828:	90                   	nop
  803829:	c9                   	leave  
  80382a:	c3                   	ret    

0080382b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80382b:	55                   	push   %ebp
  80382c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80382e:	8b 45 08             	mov    0x8(%ebp),%eax
  803831:	6a 00                	push   $0x0
  803833:	6a 00                	push   $0x0
  803835:	6a 00                	push   $0x0
  803837:	6a 00                	push   $0x0
  803839:	50                   	push   %eax
  80383a:	6a 1b                	push   $0x1b
  80383c:	e8 37 fd ff ff       	call   803578 <syscall>
  803841:	83 c4 18             	add    $0x18,%esp
}
  803844:	c9                   	leave  
  803845:	c3                   	ret    

00803846 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803846:	55                   	push   %ebp
  803847:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803849:	6a 00                	push   $0x0
  80384b:	6a 00                	push   $0x0
  80384d:	6a 00                	push   $0x0
  80384f:	6a 00                	push   $0x0
  803851:	6a 00                	push   $0x0
  803853:	6a 05                	push   $0x5
  803855:	e8 1e fd ff ff       	call   803578 <syscall>
  80385a:	83 c4 18             	add    $0x18,%esp
}
  80385d:	c9                   	leave  
  80385e:	c3                   	ret    

0080385f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80385f:	55                   	push   %ebp
  803860:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803862:	6a 00                	push   $0x0
  803864:	6a 00                	push   $0x0
  803866:	6a 00                	push   $0x0
  803868:	6a 00                	push   $0x0
  80386a:	6a 00                	push   $0x0
  80386c:	6a 06                	push   $0x6
  80386e:	e8 05 fd ff ff       	call   803578 <syscall>
  803873:	83 c4 18             	add    $0x18,%esp
}
  803876:	c9                   	leave  
  803877:	c3                   	ret    

00803878 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803878:	55                   	push   %ebp
  803879:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80387b:	6a 00                	push   $0x0
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	6a 00                	push   $0x0
  803885:	6a 07                	push   $0x7
  803887:	e8 ec fc ff ff       	call   803578 <syscall>
  80388c:	83 c4 18             	add    $0x18,%esp
}
  80388f:	c9                   	leave  
  803890:	c3                   	ret    

00803891 <sys_exit_env>:


void sys_exit_env(void)
{
  803891:	55                   	push   %ebp
  803892:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803894:	6a 00                	push   $0x0
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 00                	push   $0x0
  80389e:	6a 1c                	push   $0x1c
  8038a0:	e8 d3 fc ff ff       	call   803578 <syscall>
  8038a5:	83 c4 18             	add    $0x18,%esp
}
  8038a8:	90                   	nop
  8038a9:	c9                   	leave  
  8038aa:	c3                   	ret    

008038ab <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8038ab:	55                   	push   %ebp
  8038ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8038ae:	6a 00                	push   $0x0
  8038b0:	6a 00                	push   $0x0
  8038b2:	ff 75 10             	pushl  0x10(%ebp)
  8038b5:	ff 75 0c             	pushl  0xc(%ebp)
  8038b8:	ff 75 08             	pushl  0x8(%ebp)
  8038bb:	6a 13                	push   $0x13
  8038bd:	e8 b6 fc ff ff       	call   803578 <syscall>
  8038c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8038c5:	90                   	nop
}
  8038c6:	c9                   	leave  
  8038c7:	c3                   	ret    

008038c8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8038c8:	55                   	push   %ebp
  8038c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8038cb:	6a 00                	push   $0x0
  8038cd:	6a 00                	push   $0x0
  8038cf:	6a 00                	push   $0x0
  8038d1:	6a 00                	push   $0x0
  8038d3:	6a 00                	push   $0x0
  8038d5:	6a 1e                	push   $0x1e
  8038d7:	e8 9c fc ff ff       	call   803578 <syscall>
  8038dc:	83 c4 18             	add    $0x18,%esp
}
  8038df:	c9                   	leave  
  8038e0:	c3                   	ret    

008038e1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8038e1:	55                   	push   %ebp
  8038e2:	89 e5                	mov    %esp,%ebp
  8038e4:	83 ec 04             	sub    $0x4,%esp
  8038e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8038ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8038ed:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8038f1:	6a 00                	push   $0x0
  8038f3:	6a 00                	push   $0x0
  8038f5:	6a 00                	push   $0x0
  8038f7:	6a 00                	push   $0x0
  8038f9:	50                   	push   %eax
  8038fa:	6a 1f                	push   $0x1f
  8038fc:	e8 77 fc ff ff       	call   803578 <syscall>
  803901:	83 c4 18             	add    $0x18,%esp
	return ;
  803904:	90                   	nop
}
  803905:	c9                   	leave  
  803906:	c3                   	ret    

00803907 <rsttst>:
void rsttst()
{
  803907:	55                   	push   %ebp
  803908:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80390a:	6a 00                	push   $0x0
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	6a 00                	push   $0x0
  803912:	6a 00                	push   $0x0
  803914:	6a 21                	push   $0x21
  803916:	e8 5d fc ff ff       	call   803578 <syscall>
  80391b:	83 c4 18             	add    $0x18,%esp
	return ;
  80391e:	90                   	nop
}
  80391f:	c9                   	leave  
  803920:	c3                   	ret    

00803921 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803921:	55                   	push   %ebp
  803922:	89 e5                	mov    %esp,%ebp
  803924:	83 ec 04             	sub    $0x4,%esp
  803927:	8b 45 14             	mov    0x14(%ebp),%eax
  80392a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80392d:	8b 55 18             	mov    0x18(%ebp),%edx
  803930:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803934:	52                   	push   %edx
  803935:	50                   	push   %eax
  803936:	ff 75 10             	pushl  0x10(%ebp)
  803939:	ff 75 0c             	pushl  0xc(%ebp)
  80393c:	ff 75 08             	pushl  0x8(%ebp)
  80393f:	6a 20                	push   $0x20
  803941:	e8 32 fc ff ff       	call   803578 <syscall>
  803946:	83 c4 18             	add    $0x18,%esp
	return ;
  803949:	90                   	nop
}
  80394a:	c9                   	leave  
  80394b:	c3                   	ret    

0080394c <chktst>:
void chktst(uint32 n)
{
  80394c:	55                   	push   %ebp
  80394d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80394f:	6a 00                	push   $0x0
  803951:	6a 00                	push   $0x0
  803953:	6a 00                	push   $0x0
  803955:	6a 00                	push   $0x0
  803957:	ff 75 08             	pushl  0x8(%ebp)
  80395a:	6a 22                	push   $0x22
  80395c:	e8 17 fc ff ff       	call   803578 <syscall>
  803961:	83 c4 18             	add    $0x18,%esp
	return ;
  803964:	90                   	nop
}
  803965:	c9                   	leave  
  803966:	c3                   	ret    

00803967 <inctst>:

void inctst()
{
  803967:	55                   	push   %ebp
  803968:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80396a:	6a 00                	push   $0x0
  80396c:	6a 00                	push   $0x0
  80396e:	6a 00                	push   $0x0
  803970:	6a 00                	push   $0x0
  803972:	6a 00                	push   $0x0
  803974:	6a 23                	push   $0x23
  803976:	e8 fd fb ff ff       	call   803578 <syscall>
  80397b:	83 c4 18             	add    $0x18,%esp
	return ;
  80397e:	90                   	nop
}
  80397f:	c9                   	leave  
  803980:	c3                   	ret    

00803981 <gettst>:
uint32 gettst()
{
  803981:	55                   	push   %ebp
  803982:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803984:	6a 00                	push   $0x0
  803986:	6a 00                	push   $0x0
  803988:	6a 00                	push   $0x0
  80398a:	6a 00                	push   $0x0
  80398c:	6a 00                	push   $0x0
  80398e:	6a 24                	push   $0x24
  803990:	e8 e3 fb ff ff       	call   803578 <syscall>
  803995:	83 c4 18             	add    $0x18,%esp
}
  803998:	c9                   	leave  
  803999:	c3                   	ret    

0080399a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80399a:	55                   	push   %ebp
  80399b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80399d:	6a 00                	push   $0x0
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	6a 00                	push   $0x0
  8039a7:	6a 25                	push   $0x25
  8039a9:	e8 ca fb ff ff       	call   803578 <syscall>
  8039ae:	83 c4 18             	add    $0x18,%esp
  8039b1:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  8039b6:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  8039bb:	c9                   	leave  
  8039bc:	c3                   	ret    

008039bd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8039bd:	55                   	push   %ebp
  8039be:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8039c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8039c3:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8039c8:	6a 00                	push   $0x0
  8039ca:	6a 00                	push   $0x0
  8039cc:	6a 00                	push   $0x0
  8039ce:	6a 00                	push   $0x0
  8039d0:	ff 75 08             	pushl  0x8(%ebp)
  8039d3:	6a 26                	push   $0x26
  8039d5:	e8 9e fb ff ff       	call   803578 <syscall>
  8039da:	83 c4 18             	add    $0x18,%esp
	return ;
  8039dd:	90                   	nop
}
  8039de:	c9                   	leave  
  8039df:	c3                   	ret    

008039e0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8039e0:	55                   	push   %ebp
  8039e1:	89 e5                	mov    %esp,%ebp
  8039e3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8039e4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8039e7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8039ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f0:	6a 00                	push   $0x0
  8039f2:	53                   	push   %ebx
  8039f3:	51                   	push   %ecx
  8039f4:	52                   	push   %edx
  8039f5:	50                   	push   %eax
  8039f6:	6a 27                	push   $0x27
  8039f8:	e8 7b fb ff ff       	call   803578 <syscall>
  8039fd:	83 c4 18             	add    $0x18,%esp
}
  803a00:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803a03:	c9                   	leave  
  803a04:	c3                   	ret    

00803a05 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803a05:	55                   	push   %ebp
  803a06:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803a08:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  803a0e:	6a 00                	push   $0x0
  803a10:	6a 00                	push   $0x0
  803a12:	6a 00                	push   $0x0
  803a14:	52                   	push   %edx
  803a15:	50                   	push   %eax
  803a16:	6a 28                	push   $0x28
  803a18:	e8 5b fb ff ff       	call   803578 <syscall>
  803a1d:	83 c4 18             	add    $0x18,%esp
}
  803a20:	c9                   	leave  
  803a21:	c3                   	ret    

00803a22 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803a22:	55                   	push   %ebp
  803a23:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803a25:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a28:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2e:	6a 00                	push   $0x0
  803a30:	51                   	push   %ecx
  803a31:	ff 75 10             	pushl  0x10(%ebp)
  803a34:	52                   	push   %edx
  803a35:	50                   	push   %eax
  803a36:	6a 29                	push   $0x29
  803a38:	e8 3b fb ff ff       	call   803578 <syscall>
  803a3d:	83 c4 18             	add    $0x18,%esp
}
  803a40:	c9                   	leave  
  803a41:	c3                   	ret    

00803a42 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803a42:	55                   	push   %ebp
  803a43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803a45:	6a 00                	push   $0x0
  803a47:	6a 00                	push   $0x0
  803a49:	ff 75 10             	pushl  0x10(%ebp)
  803a4c:	ff 75 0c             	pushl  0xc(%ebp)
  803a4f:	ff 75 08             	pushl  0x8(%ebp)
  803a52:	6a 12                	push   $0x12
  803a54:	e8 1f fb ff ff       	call   803578 <syscall>
  803a59:	83 c4 18             	add    $0x18,%esp
	return ;
  803a5c:	90                   	nop
}
  803a5d:	c9                   	leave  
  803a5e:	c3                   	ret    

00803a5f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803a5f:	55                   	push   %ebp
  803a60:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803a62:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a65:	8b 45 08             	mov    0x8(%ebp),%eax
  803a68:	6a 00                	push   $0x0
  803a6a:	6a 00                	push   $0x0
  803a6c:	6a 00                	push   $0x0
  803a6e:	52                   	push   %edx
  803a6f:	50                   	push   %eax
  803a70:	6a 2a                	push   $0x2a
  803a72:	e8 01 fb ff ff       	call   803578 <syscall>
  803a77:	83 c4 18             	add    $0x18,%esp
	return;
  803a7a:	90                   	nop
}
  803a7b:	c9                   	leave  
  803a7c:	c3                   	ret    

00803a7d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803a7d:	55                   	push   %ebp
  803a7e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803a80:	6a 00                	push   $0x0
  803a82:	6a 00                	push   $0x0
  803a84:	6a 00                	push   $0x0
  803a86:	6a 00                	push   $0x0
  803a88:	6a 00                	push   $0x0
  803a8a:	6a 2b                	push   $0x2b
  803a8c:	e8 e7 fa ff ff       	call   803578 <syscall>
  803a91:	83 c4 18             	add    $0x18,%esp
}
  803a94:	c9                   	leave  
  803a95:	c3                   	ret    

00803a96 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803a96:	55                   	push   %ebp
  803a97:	89 e5                	mov    %esp,%ebp
  803a99:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803a9c:	83 ec 04             	sub    $0x4,%esp
  803a9f:	68 a4 58 80 00       	push   $0x8058a4
  803aa4:	68 0a 01 00 00       	push   $0x10a
  803aa9:	68 b4 58 80 00       	push   $0x8058b4
  803aae:	e8 2f e2 ff ff       	call   801ce2 <_panic>

00803ab3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803ab3:	55                   	push   %ebp
  803ab4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803ab6:	6a 00                	push   $0x0
  803ab8:	6a 00                	push   $0x0
  803aba:	6a 00                	push   $0x0
  803abc:	ff 75 0c             	pushl  0xc(%ebp)
  803abf:	ff 75 08             	pushl  0x8(%ebp)
  803ac2:	6a 33                	push   $0x33
  803ac4:	e8 af fa ff ff       	call   803578 <syscall>
  803ac9:	83 c4 18             	add    $0x18,%esp
	return;
  803acc:	90                   	nop
}
  803acd:	c9                   	leave  
  803ace:	c3                   	ret    

00803acf <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803acf:	55                   	push   %ebp
  803ad0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803ad2:	6a 00                	push   $0x0
  803ad4:	6a 00                	push   $0x0
  803ad6:	6a 00                	push   $0x0
  803ad8:	ff 75 0c             	pushl  0xc(%ebp)
  803adb:	ff 75 08             	pushl  0x8(%ebp)
  803ade:	6a 34                	push   $0x34
  803ae0:	e8 93 fa ff ff       	call   803578 <syscall>
  803ae5:	83 c4 18             	add    $0x18,%esp
	return ;
  803ae8:	90                   	nop
}
  803ae9:	c9                   	leave  
  803aea:	c3                   	ret    

00803aeb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803aeb:	55                   	push   %ebp
  803aec:	89 e5                	mov    %esp,%ebp
  803aee:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803af1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803af8:	eb 36                	jmp    803b30 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803afa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803afd:	c1 e0 04             	shl    $0x4,%eax
  803b00:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803b05:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b0e:	c1 e0 04             	shl    $0x4,%eax
  803b11:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803b16:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b1f:	c1 e0 04             	shl    $0x4,%eax
  803b22:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803b27:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803b2d:	ff 45 fc             	incl   -0x4(%ebp)
  803b30:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803b34:	7e c4                	jle    803afa <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803b36:	90                   	nop
  803b37:	c9                   	leave  
  803b38:	c3                   	ret    

00803b39 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803b39:	55                   	push   %ebp
  803b3a:	89 e5                	mov    %esp,%ebp
  803b3c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b3f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803b46:	eb 24                	jmp    803b6c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803b48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b4b:	c1 e0 04             	shl    $0x4,%eax
  803b4e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803b53:	8b 00                	mov    (%eax),%eax
  803b55:	83 ec 04             	sub    $0x4,%esp
  803b58:	50                   	push   %eax
  803b59:	ff 75 f4             	pushl  -0xc(%ebp)
  803b5c:	68 c4 58 80 00       	push   $0x8058c4
  803b61:	e8 4a e4 ff ff       	call   801fb0 <cprintf>
  803b66:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b69:	ff 45 f4             	incl   -0xc(%ebp)
  803b6c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803b70:	7e d6                	jle    803b48 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803b72:	90                   	nop
  803b73:	c9                   	leave  
  803b74:	c3                   	ret    

00803b75 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803b75:	55                   	push   %ebp
  803b76:	89 e5                	mov    %esp,%ebp
  803b78:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  803b7e:	83 e8 0a             	sub    $0xa,%eax
  803b81:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803b84:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b87:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803b8a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803b8d:	8a 00                	mov    (%eax),%al
  803b8f:	0f b6 c0             	movzbl %al,%eax
  803b92:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803b95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b98:	ba 01 00 00 00       	mov    $0x1,%edx
  803b9d:	88 c1                	mov    %al,%cl
  803b9f:	d3 e2                	shl    %cl,%edx
  803ba1:	89 d0                	mov    %edx,%eax

}
  803ba3:	c9                   	leave  
  803ba4:	c3                   	ret    

00803ba5 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ba5:	55                   	push   %ebp
  803ba6:	89 e5                	mov    %esp,%ebp
  803ba8:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803bab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803baf:	75 0a                	jne    803bbb <alloc_block+0x16>
  803bb1:	b8 00 00 00 00       	mov    $0x0,%eax
  803bb6:	e9 9e 04 00 00       	jmp    804059 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803bbb:	8b 45 08             	mov    0x8(%ebp),%eax
  803bbe:	83 c0 0a             	add    $0xa,%eax
  803bc1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803bc4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803bcb:	eb 1e                	jmp    803beb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803bcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803bd0:	ba 01 00 00 00       	mov    $0x1,%edx
  803bd5:	88 c1                	mov    %al,%cl
  803bd7:	d3 e2                	shl    %cl,%edx
  803bd9:	89 d0                	mov    %edx,%eax
  803bdb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803bde:	72 08                	jb     803be8 <alloc_block+0x43>
			level=i;
  803be0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803be3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803be6:	eb 09                	jmp    803bf1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803be8:	ff 45 f0             	incl   -0x10(%ebp)
  803beb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803bef:	7e dc                	jle    803bcd <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803bf1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bfb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803bfe:	eb 23                	jmp    803c23 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803c00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c03:	c1 e0 04             	shl    $0x4,%eax
  803c06:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c0b:	8b 00                	mov    (%eax),%eax
  803c0d:	85 c0                	test   %eax,%eax
  803c0f:	74 0f                	je     803c20 <alloc_block+0x7b>
			found = 1;
  803c11:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803c18:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c1b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803c1e:	eb 09                	jmp    803c29 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803c20:	ff 45 e4             	incl   -0x1c(%ebp)
  803c23:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803c27:	7e d7                	jle    803c00 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803c29:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803c2d:	0f 85 4e 03 00 00    	jne    803f81 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803c33:	e8 ed f3 ff ff       	call   803025 <create_buddy_space>
  803c38:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803c3b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803c3f:	75 0a                	jne    803c4b <alloc_block+0xa6>
  803c41:	b8 00 00 00 00       	mov    $0x0,%eax
  803c46:	e9 0e 04 00 00       	jmp    804059 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803c4b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c4e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803c51:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c54:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803c57:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803c5a:	05 00 08 00 00       	add    $0x800,%eax
  803c5f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803c62:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803c65:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803c68:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c6b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803c6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c72:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803c75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c78:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803c7c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c7f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803c82:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803c86:	75 14                	jne    803c9c <alloc_block+0xf7>
  803c88:	83 ec 04             	sub    $0x4,%esp
  803c8b:	68 d4 58 80 00       	push   $0x8058d4
  803c90:	6a 5a                	push   $0x5a
  803c92:	68 f7 58 80 00       	push   $0x8058f7
  803c97:	e8 46 e0 ff ff       	call   801ce2 <_panic>
  803c9c:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803ca2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ca5:	89 50 02             	mov    %edx,0x2(%eax)
  803ca8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cab:	8b 40 02             	mov    0x2(%eax),%eax
  803cae:	85 c0                	test   %eax,%eax
  803cb0:	74 0d                	je     803cbf <alloc_block+0x11a>
  803cb2:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803cb7:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803cba:	89 50 06             	mov    %edx,0x6(%eax)
  803cbd:	eb 08                	jmp    803cc7 <alloc_block+0x122>
  803cbf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cc2:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803cc7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cca:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803ccf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cd2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803cd9:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803cde:	40                   	inc    %eax
  803cdf:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803ce4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803ce8:	75 14                	jne    803cfe <alloc_block+0x159>
  803cea:	83 ec 04             	sub    $0x4,%esp
  803ced:	68 d4 58 80 00       	push   $0x8058d4
  803cf2:	6a 5b                	push   $0x5b
  803cf4:	68 f7 58 80 00       	push   $0x8058f7
  803cf9:	e8 e4 df ff ff       	call   801ce2 <_panic>
  803cfe:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803d04:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d07:	89 50 02             	mov    %edx,0x2(%eax)
  803d0a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d0d:	8b 40 02             	mov    0x2(%eax),%eax
  803d10:	85 c0                	test   %eax,%eax
  803d12:	74 0d                	je     803d21 <alloc_block+0x17c>
  803d14:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803d19:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803d1c:	89 50 06             	mov    %edx,0x6(%eax)
  803d1f:	eb 08                	jmp    803d29 <alloc_block+0x184>
  803d21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d24:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803d29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d2c:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803d31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d34:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d3b:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803d40:	40                   	inc    %eax
  803d41:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803d46:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803d4d:	e9 2f 02 00 00       	jmp    803f81 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803d52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d55:	c1 e0 04             	shl    $0x4,%eax
  803d58:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d5d:	8b 00                	mov    (%eax),%eax
  803d5f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803d62:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803d66:	75 14                	jne    803d7c <alloc_block+0x1d7>
  803d68:	83 ec 04             	sub    $0x4,%esp
  803d6b:	68 0f 59 80 00       	push   $0x80590f
  803d70:	6a 62                	push   $0x62
  803d72:	68 f7 58 80 00       	push   $0x8058f7
  803d77:	e8 66 df ff ff       	call   801ce2 <_panic>
  803d7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d7f:	8b 40 02             	mov    0x2(%eax),%eax
  803d82:	85 c0                	test   %eax,%eax
  803d84:	74 11                	je     803d97 <alloc_block+0x1f2>
  803d86:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d89:	8b 40 02             	mov    0x2(%eax),%eax
  803d8c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d8f:	8b 52 06             	mov    0x6(%edx),%edx
  803d92:	89 50 06             	mov    %edx,0x6(%eax)
  803d95:	eb 14                	jmp    803dab <alloc_block+0x206>
  803d97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d9a:	8b 40 06             	mov    0x6(%eax),%eax
  803d9d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803da0:	c1 e2 04             	shl    $0x4,%edx
  803da3:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803da9:	89 02                	mov    %eax,(%edx)
  803dab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803dae:	8b 40 06             	mov    0x6(%eax),%eax
  803db1:	85 c0                	test   %eax,%eax
  803db3:	74 11                	je     803dc6 <alloc_block+0x221>
  803db5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803db8:	8b 40 06             	mov    0x6(%eax),%eax
  803dbb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803dbe:	8b 52 02             	mov    0x2(%edx),%edx
  803dc1:	89 50 02             	mov    %edx,0x2(%eax)
  803dc4:	eb 14                	jmp    803dda <alloc_block+0x235>
  803dc6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803dc9:	8b 40 02             	mov    0x2(%eax),%eax
  803dcc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803dcf:	c1 e2 04             	shl    $0x4,%edx
  803dd2:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803dd8:	89 02                	mov    %eax,(%edx)
  803dda:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ddd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803de4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803de7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803df1:	c1 e0 04             	shl    $0x4,%eax
  803df4:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803df9:	8b 00                	mov    (%eax),%eax
  803dfb:	8d 50 ff             	lea    -0x1(%eax),%edx
  803dfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e01:	c1 e0 04             	shl    $0x4,%eax
  803e04:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e09:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803e0b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e0e:	48                   	dec    %eax
  803e0f:	ba 01 00 00 00       	mov    $0x1,%edx
  803e14:	88 c1                	mov    %al,%cl
  803e16:	d3 e2                	shl    %cl,%edx
  803e18:	89 d0                	mov    %edx,%eax
  803e1a:	89 c2                	mov    %eax,%edx
  803e1c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e1f:	31 d0                	xor    %edx,%eax
  803e21:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803e24:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803e27:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803e2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e2d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e30:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e33:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803e35:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e38:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803e3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e3f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803e43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e46:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e4c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803e4e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803e52:	75 14                	jne    803e68 <alloc_block+0x2c3>
  803e54:	83 ec 04             	sub    $0x4,%esp
  803e57:	68 d4 58 80 00       	push   $0x8058d4
  803e5c:	6a 69                	push   $0x69
  803e5e:	68 f7 58 80 00       	push   $0x8058f7
  803e63:	e8 7a de ff ff       	call   801ce2 <_panic>
  803e68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e6b:	48                   	dec    %eax
  803e6c:	c1 e0 04             	shl    $0x4,%eax
  803e6f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e74:	8b 10                	mov    (%eax),%edx
  803e76:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e79:	89 50 02             	mov    %edx,0x2(%eax)
  803e7c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e7f:	8b 40 02             	mov    0x2(%eax),%eax
  803e82:	85 c0                	test   %eax,%eax
  803e84:	74 16                	je     803e9c <alloc_block+0x2f7>
  803e86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e89:	48                   	dec    %eax
  803e8a:	c1 e0 04             	shl    $0x4,%eax
  803e8d:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e92:	8b 00                	mov    (%eax),%eax
  803e94:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803e97:	89 50 06             	mov    %edx,0x6(%eax)
  803e9a:	eb 12                	jmp    803eae <alloc_block+0x309>
  803e9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e9f:	48                   	dec    %eax
  803ea0:	c1 e0 04             	shl    $0x4,%eax
  803ea3:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803ea9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803eac:	89 02                	mov    %eax,(%edx)
  803eae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eb1:	48                   	dec    %eax
  803eb2:	c1 e0 04             	shl    $0x4,%eax
  803eb5:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803ebb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ebe:	89 02                	mov    %eax,(%edx)
  803ec0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ec3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803eca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ecd:	48                   	dec    %eax
  803ece:	89 c2                	mov    %eax,%edx
  803ed0:	c1 e2 04             	shl    $0x4,%edx
  803ed3:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803ed9:	8b 12                	mov    (%edx),%edx
  803edb:	42                   	inc    %edx
  803edc:	c1 e0 04             	shl    $0x4,%eax
  803edf:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ee4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803ee6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803eea:	75 14                	jne    803f00 <alloc_block+0x35b>
  803eec:	83 ec 04             	sub    $0x4,%esp
  803eef:	68 d4 58 80 00       	push   $0x8058d4
  803ef4:	6a 6a                	push   $0x6a
  803ef6:	68 f7 58 80 00       	push   $0x8058f7
  803efb:	e8 e2 dd ff ff       	call   801ce2 <_panic>
  803f00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f03:	48                   	dec    %eax
  803f04:	c1 e0 04             	shl    $0x4,%eax
  803f07:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f0c:	8b 10                	mov    (%eax),%edx
  803f0e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f11:	89 50 02             	mov    %edx,0x2(%eax)
  803f14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f17:	8b 40 02             	mov    0x2(%eax),%eax
  803f1a:	85 c0                	test   %eax,%eax
  803f1c:	74 16                	je     803f34 <alloc_block+0x38f>
  803f1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f21:	48                   	dec    %eax
  803f22:	c1 e0 04             	shl    $0x4,%eax
  803f25:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f2a:	8b 00                	mov    (%eax),%eax
  803f2c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803f2f:	89 50 06             	mov    %edx,0x6(%eax)
  803f32:	eb 12                	jmp    803f46 <alloc_block+0x3a1>
  803f34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f37:	48                   	dec    %eax
  803f38:	c1 e0 04             	shl    $0x4,%eax
  803f3b:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803f41:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f44:	89 02                	mov    %eax,(%edx)
  803f46:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f49:	48                   	dec    %eax
  803f4a:	c1 e0 04             	shl    $0x4,%eax
  803f4d:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803f53:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f56:	89 02                	mov    %eax,(%edx)
  803f58:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f5b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f65:	48                   	dec    %eax
  803f66:	89 c2                	mov    %eax,%edx
  803f68:	c1 e2 04             	shl    $0x4,%edx
  803f6b:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803f71:	8b 12                	mov    (%edx),%edx
  803f73:	42                   	inc    %edx
  803f74:	c1 e0 04             	shl    $0x4,%eax
  803f77:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f7c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803f7e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803f81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f84:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803f87:	0f 87 c5 fd ff ff    	ja     803d52 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803f8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f90:	c1 e0 04             	shl    $0x4,%eax
  803f93:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f98:	8b 00                	mov    (%eax),%eax
  803f9a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803f9d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803fa1:	75 14                	jne    803fb7 <alloc_block+0x412>
  803fa3:	83 ec 04             	sub    $0x4,%esp
  803fa6:	68 0f 59 80 00       	push   $0x80590f
  803fab:	6a 6e                	push   $0x6e
  803fad:	68 f7 58 80 00       	push   $0x8058f7
  803fb2:	e8 2b dd ff ff       	call   801ce2 <_panic>
  803fb7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fba:	8b 40 02             	mov    0x2(%eax),%eax
  803fbd:	85 c0                	test   %eax,%eax
  803fbf:	74 11                	je     803fd2 <alloc_block+0x42d>
  803fc1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fc4:	8b 40 02             	mov    0x2(%eax),%eax
  803fc7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803fca:	8b 52 06             	mov    0x6(%edx),%edx
  803fcd:	89 50 06             	mov    %edx,0x6(%eax)
  803fd0:	eb 14                	jmp    803fe6 <alloc_block+0x441>
  803fd2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fd5:	8b 40 06             	mov    0x6(%eax),%eax
  803fd8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fdb:	c1 e2 04             	shl    $0x4,%edx
  803fde:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803fe4:	89 02                	mov    %eax,(%edx)
  803fe6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fe9:	8b 40 06             	mov    0x6(%eax),%eax
  803fec:	85 c0                	test   %eax,%eax
  803fee:	74 11                	je     804001 <alloc_block+0x45c>
  803ff0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ff3:	8b 40 06             	mov    0x6(%eax),%eax
  803ff6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ff9:	8b 52 02             	mov    0x2(%edx),%edx
  803ffc:	89 50 02             	mov    %edx,0x2(%eax)
  803fff:	eb 14                	jmp    804015 <alloc_block+0x470>
  804001:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804004:	8b 40 02             	mov    0x2(%eax),%eax
  804007:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80400a:	c1 e2 04             	shl    $0x4,%edx
  80400d:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804013:	89 02                	mov    %eax,(%edx)
  804015:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804018:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80401f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804022:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804029:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80402c:	c1 e0 04             	shl    $0x4,%eax
  80402f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804034:	8b 00                	mov    (%eax),%eax
  804036:	8d 50 ff             	lea    -0x1(%eax),%edx
  804039:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80403c:	c1 e0 04             	shl    $0x4,%eax
  80403f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804044:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804046:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804049:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80404d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804050:	83 c0 0a             	add    $0xa,%eax
  804053:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804056:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804059:	c9                   	leave  
  80405a:	c3                   	ret    

0080405b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80405b:	55                   	push   %ebp
  80405c:	89 e5                	mov    %esp,%ebp
  80405e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804061:	8b 45 08             	mov    0x8(%ebp),%eax
  804064:	83 e8 0a             	sub    $0xa,%eax
  804067:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80406a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80406d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804070:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804073:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804077:	e9 1a 01 00 00       	jmp    804196 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80407c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80407f:	83 c0 0a             	add    $0xa,%eax
  804082:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804085:	ff 75 ec             	pushl  -0x14(%ebp)
  804088:	e8 e8 fa ff ff       	call   803b75 <get_block_size>
  80408d:	83 c4 04             	add    $0x4,%esp
  804090:	33 45 f4             	xor    -0xc(%ebp),%eax
  804093:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804096:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804099:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80409c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80409f:	8a 40 01             	mov    0x1(%eax),%al
  8040a2:	3c 01                	cmp    $0x1,%al
  8040a4:	0f 85 f9 00 00 00    	jne    8041a3 <free_block+0x148>
  8040aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ad:	8a 10                	mov    (%eax),%dl
  8040af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040b2:	8a 00                	mov    (%eax),%al
  8040b4:	38 c2                	cmp    %al,%dl
  8040b6:	0f 85 e7 00 00 00    	jne    8041a3 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8040bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8040bf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8040c2:	73 06                	jae    8040ca <free_block+0x6f>
  8040c4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8040c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8040ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8040ce:	75 17                	jne    8040e7 <free_block+0x8c>
  8040d0:	83 ec 04             	sub    $0x4,%esp
  8040d3:	68 0f 59 80 00       	push   $0x80590f
  8040d8:	68 83 00 00 00       	push   $0x83
  8040dd:	68 f7 58 80 00       	push   $0x8058f7
  8040e2:	e8 fb db ff ff       	call   801ce2 <_panic>
  8040e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ea:	8b 40 02             	mov    0x2(%eax),%eax
  8040ed:	85 c0                	test   %eax,%eax
  8040ef:	74 11                	je     804102 <free_block+0xa7>
  8040f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040f4:	8b 40 02             	mov    0x2(%eax),%eax
  8040f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040fa:	8b 52 06             	mov    0x6(%edx),%edx
  8040fd:	89 50 06             	mov    %edx,0x6(%eax)
  804100:	eb 19                	jmp    80411b <free_block+0xc0>
  804102:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804105:	8a 00                	mov    (%eax),%al
  804107:	0f b6 d0             	movzbl %al,%edx
  80410a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80410d:	8b 40 06             	mov    0x6(%eax),%eax
  804110:	c1 e2 04             	shl    $0x4,%edx
  804113:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804119:	89 02                	mov    %eax,(%edx)
  80411b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80411e:	8b 40 06             	mov    0x6(%eax),%eax
  804121:	85 c0                	test   %eax,%eax
  804123:	74 11                	je     804136 <free_block+0xdb>
  804125:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804128:	8b 40 06             	mov    0x6(%eax),%eax
  80412b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80412e:	8b 52 02             	mov    0x2(%edx),%edx
  804131:	89 50 02             	mov    %edx,0x2(%eax)
  804134:	eb 19                	jmp    80414f <free_block+0xf4>
  804136:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804139:	8a 00                	mov    (%eax),%al
  80413b:	0f b6 d0             	movzbl %al,%edx
  80413e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804141:	8b 40 02             	mov    0x2(%eax),%eax
  804144:	c1 e2 04             	shl    $0x4,%edx
  804147:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80414d:	89 02                	mov    %eax,(%edx)
  80414f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804152:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804159:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80415c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804163:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804166:	8a 00                	mov    (%eax),%al
  804168:	0f b6 c0             	movzbl %al,%eax
  80416b:	89 c2                	mov    %eax,%edx
  80416d:	c1 e2 04             	shl    $0x4,%edx
  804170:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804176:	8b 12                	mov    (%edx),%edx
  804178:	4a                   	dec    %edx
  804179:	c1 e0 04             	shl    $0x4,%eax
  80417c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804181:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804183:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804186:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804189:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80418c:	8a 00                	mov    (%eax),%al
  80418e:	8d 50 01             	lea    0x1(%eax),%edx
  804191:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804194:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804196:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804199:	8a 00                	mov    (%eax),%al
  80419b:	3c 0b                	cmp    $0xb,%al
  80419d:	0f 86 d9 fe ff ff    	jbe    80407c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8041a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041a6:	8a 00                	mov    (%eax),%al
  8041a8:	3c 0b                	cmp    $0xb,%al
  8041aa:	76 1c                	jbe    8041c8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8041ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041af:	83 c0 0a             	add    $0xa,%eax
  8041b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8041b5:	83 ec 0c             	sub    $0xc,%esp
  8041b8:	ff 75 e0             	pushl  -0x20(%ebp)
  8041bb:	e8 af ee ff ff       	call   80306f <delete_buddy_space>
  8041c0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8041c3:	e9 af 00 00 00       	jmp    804277 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8041c8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8041cc:	75 17                	jne    8041e5 <free_block+0x18a>
  8041ce:	83 ec 04             	sub    $0x4,%esp
  8041d1:	68 d4 58 80 00       	push   $0x8058d4
  8041d6:	68 8d 00 00 00       	push   $0x8d
  8041db:	68 f7 58 80 00       	push   $0x8058f7
  8041e0:	e8 fd da ff ff       	call   801ce2 <_panic>
  8041e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041e8:	8a 00                	mov    (%eax),%al
  8041ea:	0f b6 c0             	movzbl %al,%eax
  8041ed:	c1 e0 04             	shl    $0x4,%eax
  8041f0:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041f5:	8b 10                	mov    (%eax),%edx
  8041f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041fa:	89 50 02             	mov    %edx,0x2(%eax)
  8041fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804200:	8b 40 02             	mov    0x2(%eax),%eax
  804203:	85 c0                	test   %eax,%eax
  804205:	74 1a                	je     804221 <free_block+0x1c6>
  804207:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80420a:	8a 00                	mov    (%eax),%al
  80420c:	0f b6 c0             	movzbl %al,%eax
  80420f:	c1 e0 04             	shl    $0x4,%eax
  804212:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804217:	8b 00                	mov    (%eax),%eax
  804219:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80421c:	89 50 06             	mov    %edx,0x6(%eax)
  80421f:	eb 16                	jmp    804237 <free_block+0x1dc>
  804221:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804224:	8a 00                	mov    (%eax),%al
  804226:	0f b6 c0             	movzbl %al,%eax
  804229:	c1 e0 04             	shl    $0x4,%eax
  80422c:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804232:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804235:	89 02                	mov    %eax,(%edx)
  804237:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80423a:	8a 00                	mov    (%eax),%al
  80423c:	0f b6 c0             	movzbl %al,%eax
  80423f:	c1 e0 04             	shl    $0x4,%eax
  804242:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804248:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80424b:	89 02                	mov    %eax,(%edx)
  80424d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804250:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804257:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80425a:	8a 00                	mov    (%eax),%al
  80425c:	0f b6 c0             	movzbl %al,%eax
  80425f:	89 c2                	mov    %eax,%edx
  804261:	c1 e2 04             	shl    $0x4,%edx
  804264:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80426a:	8b 12                	mov    (%edx),%edx
  80426c:	42                   	inc    %edx
  80426d:	c1 e0 04             	shl    $0x4,%eax
  804270:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804275:	89 10                	mov    %edx,(%eax)
}
  804277:	90                   	nop
  804278:	c9                   	leave  
  804279:	c3                   	ret    

0080427a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80427a:	55                   	push   %ebp
  80427b:	89 e5                	mov    %esp,%ebp
  80427d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804280:	83 ec 04             	sub    $0x4,%esp
  804283:	68 30 59 80 00       	push   $0x805930
  804288:	68 9c 00 00 00       	push   $0x9c
  80428d:	68 f7 58 80 00       	push   $0x8058f7
  804292:	e8 4b da ff ff       	call   801ce2 <_panic>

00804297 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  804297:	55                   	push   %ebp
  804298:	89 e5                	mov    %esp,%ebp
  80429a:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  80429d:	8b 55 08             	mov    0x8(%ebp),%edx
  8042a0:	89 d0                	mov    %edx,%eax
  8042a2:	c1 e0 02             	shl    $0x2,%eax
  8042a5:	01 d0                	add    %edx,%eax
  8042a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8042ae:	01 d0                	add    %edx,%eax
  8042b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8042b7:	01 d0                	add    %edx,%eax
  8042b9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8042c0:	01 d0                	add    %edx,%eax
  8042c2:	c1 e0 04             	shl    $0x4,%eax
  8042c5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  8042c8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8042cf:	0f 31                	rdtsc  
  8042d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8042d4:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8042d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042da:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8042dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8042e0:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8042e3:	eb 46                	jmp    80432b <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8042e5:	0f 31                	rdtsc  
  8042e7:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8042ea:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8042ed:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8042f0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8042f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8042f6:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  8042f9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8042fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042ff:	29 c2                	sub    %eax,%edx
  804301:	89 d0                	mov    %edx,%eax
  804303:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  804306:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804309:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80430c:	89 d1                	mov    %edx,%ecx
  80430e:	29 c1                	sub    %eax,%ecx
  804310:	8b 55 d8             	mov    -0x28(%ebp),%edx
  804313:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804316:	39 c2                	cmp    %eax,%edx
  804318:	0f 97 c0             	seta   %al
  80431b:	0f b6 c0             	movzbl %al,%eax
  80431e:	29 c1                	sub    %eax,%ecx
  804320:	89 c8                	mov    %ecx,%eax
  804322:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  804325:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804328:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  80432b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80432e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  804331:	72 b2                	jb     8042e5 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  804333:	90                   	nop
  804334:	c9                   	leave  
  804335:	c3                   	ret    

00804336 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  804336:	55                   	push   %ebp
  804337:	89 e5                	mov    %esp,%ebp
  804339:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  80433c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  804343:	eb 03                	jmp    804348 <busy_wait+0x12>
  804345:	ff 45 fc             	incl   -0x4(%ebp)
  804348:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80434b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80434e:	72 f5                	jb     804345 <busy_wait+0xf>
	return i;
  804350:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  804353:	c9                   	leave  
  804354:	c3                   	ret    
  804355:	66 90                	xchg   %ax,%ax
  804357:	90                   	nop

00804358 <__udivdi3>:
  804358:	55                   	push   %ebp
  804359:	57                   	push   %edi
  80435a:	56                   	push   %esi
  80435b:	53                   	push   %ebx
  80435c:	83 ec 1c             	sub    $0x1c,%esp
  80435f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804363:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804367:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80436b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80436f:	89 ca                	mov    %ecx,%edx
  804371:	89 f8                	mov    %edi,%eax
  804373:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804377:	85 f6                	test   %esi,%esi
  804379:	75 2d                	jne    8043a8 <__udivdi3+0x50>
  80437b:	39 cf                	cmp    %ecx,%edi
  80437d:	77 65                	ja     8043e4 <__udivdi3+0x8c>
  80437f:	89 fd                	mov    %edi,%ebp
  804381:	85 ff                	test   %edi,%edi
  804383:	75 0b                	jne    804390 <__udivdi3+0x38>
  804385:	b8 01 00 00 00       	mov    $0x1,%eax
  80438a:	31 d2                	xor    %edx,%edx
  80438c:	f7 f7                	div    %edi
  80438e:	89 c5                	mov    %eax,%ebp
  804390:	31 d2                	xor    %edx,%edx
  804392:	89 c8                	mov    %ecx,%eax
  804394:	f7 f5                	div    %ebp
  804396:	89 c1                	mov    %eax,%ecx
  804398:	89 d8                	mov    %ebx,%eax
  80439a:	f7 f5                	div    %ebp
  80439c:	89 cf                	mov    %ecx,%edi
  80439e:	89 fa                	mov    %edi,%edx
  8043a0:	83 c4 1c             	add    $0x1c,%esp
  8043a3:	5b                   	pop    %ebx
  8043a4:	5e                   	pop    %esi
  8043a5:	5f                   	pop    %edi
  8043a6:	5d                   	pop    %ebp
  8043a7:	c3                   	ret    
  8043a8:	39 ce                	cmp    %ecx,%esi
  8043aa:	77 28                	ja     8043d4 <__udivdi3+0x7c>
  8043ac:	0f bd fe             	bsr    %esi,%edi
  8043af:	83 f7 1f             	xor    $0x1f,%edi
  8043b2:	75 40                	jne    8043f4 <__udivdi3+0x9c>
  8043b4:	39 ce                	cmp    %ecx,%esi
  8043b6:	72 0a                	jb     8043c2 <__udivdi3+0x6a>
  8043b8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8043bc:	0f 87 9e 00 00 00    	ja     804460 <__udivdi3+0x108>
  8043c2:	b8 01 00 00 00       	mov    $0x1,%eax
  8043c7:	89 fa                	mov    %edi,%edx
  8043c9:	83 c4 1c             	add    $0x1c,%esp
  8043cc:	5b                   	pop    %ebx
  8043cd:	5e                   	pop    %esi
  8043ce:	5f                   	pop    %edi
  8043cf:	5d                   	pop    %ebp
  8043d0:	c3                   	ret    
  8043d1:	8d 76 00             	lea    0x0(%esi),%esi
  8043d4:	31 ff                	xor    %edi,%edi
  8043d6:	31 c0                	xor    %eax,%eax
  8043d8:	89 fa                	mov    %edi,%edx
  8043da:	83 c4 1c             	add    $0x1c,%esp
  8043dd:	5b                   	pop    %ebx
  8043de:	5e                   	pop    %esi
  8043df:	5f                   	pop    %edi
  8043e0:	5d                   	pop    %ebp
  8043e1:	c3                   	ret    
  8043e2:	66 90                	xchg   %ax,%ax
  8043e4:	89 d8                	mov    %ebx,%eax
  8043e6:	f7 f7                	div    %edi
  8043e8:	31 ff                	xor    %edi,%edi
  8043ea:	89 fa                	mov    %edi,%edx
  8043ec:	83 c4 1c             	add    $0x1c,%esp
  8043ef:	5b                   	pop    %ebx
  8043f0:	5e                   	pop    %esi
  8043f1:	5f                   	pop    %edi
  8043f2:	5d                   	pop    %ebp
  8043f3:	c3                   	ret    
  8043f4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8043f9:	89 eb                	mov    %ebp,%ebx
  8043fb:	29 fb                	sub    %edi,%ebx
  8043fd:	89 f9                	mov    %edi,%ecx
  8043ff:	d3 e6                	shl    %cl,%esi
  804401:	89 c5                	mov    %eax,%ebp
  804403:	88 d9                	mov    %bl,%cl
  804405:	d3 ed                	shr    %cl,%ebp
  804407:	89 e9                	mov    %ebp,%ecx
  804409:	09 f1                	or     %esi,%ecx
  80440b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80440f:	89 f9                	mov    %edi,%ecx
  804411:	d3 e0                	shl    %cl,%eax
  804413:	89 c5                	mov    %eax,%ebp
  804415:	89 d6                	mov    %edx,%esi
  804417:	88 d9                	mov    %bl,%cl
  804419:	d3 ee                	shr    %cl,%esi
  80441b:	89 f9                	mov    %edi,%ecx
  80441d:	d3 e2                	shl    %cl,%edx
  80441f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804423:	88 d9                	mov    %bl,%cl
  804425:	d3 e8                	shr    %cl,%eax
  804427:	09 c2                	or     %eax,%edx
  804429:	89 d0                	mov    %edx,%eax
  80442b:	89 f2                	mov    %esi,%edx
  80442d:	f7 74 24 0c          	divl   0xc(%esp)
  804431:	89 d6                	mov    %edx,%esi
  804433:	89 c3                	mov    %eax,%ebx
  804435:	f7 e5                	mul    %ebp
  804437:	39 d6                	cmp    %edx,%esi
  804439:	72 19                	jb     804454 <__udivdi3+0xfc>
  80443b:	74 0b                	je     804448 <__udivdi3+0xf0>
  80443d:	89 d8                	mov    %ebx,%eax
  80443f:	31 ff                	xor    %edi,%edi
  804441:	e9 58 ff ff ff       	jmp    80439e <__udivdi3+0x46>
  804446:	66 90                	xchg   %ax,%ax
  804448:	8b 54 24 08          	mov    0x8(%esp),%edx
  80444c:	89 f9                	mov    %edi,%ecx
  80444e:	d3 e2                	shl    %cl,%edx
  804450:	39 c2                	cmp    %eax,%edx
  804452:	73 e9                	jae    80443d <__udivdi3+0xe5>
  804454:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804457:	31 ff                	xor    %edi,%edi
  804459:	e9 40 ff ff ff       	jmp    80439e <__udivdi3+0x46>
  80445e:	66 90                	xchg   %ax,%ax
  804460:	31 c0                	xor    %eax,%eax
  804462:	e9 37 ff ff ff       	jmp    80439e <__udivdi3+0x46>
  804467:	90                   	nop

00804468 <__umoddi3>:
  804468:	55                   	push   %ebp
  804469:	57                   	push   %edi
  80446a:	56                   	push   %esi
  80446b:	53                   	push   %ebx
  80446c:	83 ec 1c             	sub    $0x1c,%esp
  80446f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804473:	8b 74 24 34          	mov    0x34(%esp),%esi
  804477:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80447b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80447f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804483:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804487:	89 f3                	mov    %esi,%ebx
  804489:	89 fa                	mov    %edi,%edx
  80448b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80448f:	89 34 24             	mov    %esi,(%esp)
  804492:	85 c0                	test   %eax,%eax
  804494:	75 1a                	jne    8044b0 <__umoddi3+0x48>
  804496:	39 f7                	cmp    %esi,%edi
  804498:	0f 86 a2 00 00 00    	jbe    804540 <__umoddi3+0xd8>
  80449e:	89 c8                	mov    %ecx,%eax
  8044a0:	89 f2                	mov    %esi,%edx
  8044a2:	f7 f7                	div    %edi
  8044a4:	89 d0                	mov    %edx,%eax
  8044a6:	31 d2                	xor    %edx,%edx
  8044a8:	83 c4 1c             	add    $0x1c,%esp
  8044ab:	5b                   	pop    %ebx
  8044ac:	5e                   	pop    %esi
  8044ad:	5f                   	pop    %edi
  8044ae:	5d                   	pop    %ebp
  8044af:	c3                   	ret    
  8044b0:	39 f0                	cmp    %esi,%eax
  8044b2:	0f 87 ac 00 00 00    	ja     804564 <__umoddi3+0xfc>
  8044b8:	0f bd e8             	bsr    %eax,%ebp
  8044bb:	83 f5 1f             	xor    $0x1f,%ebp
  8044be:	0f 84 ac 00 00 00    	je     804570 <__umoddi3+0x108>
  8044c4:	bf 20 00 00 00       	mov    $0x20,%edi
  8044c9:	29 ef                	sub    %ebp,%edi
  8044cb:	89 fe                	mov    %edi,%esi
  8044cd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8044d1:	89 e9                	mov    %ebp,%ecx
  8044d3:	d3 e0                	shl    %cl,%eax
  8044d5:	89 d7                	mov    %edx,%edi
  8044d7:	89 f1                	mov    %esi,%ecx
  8044d9:	d3 ef                	shr    %cl,%edi
  8044db:	09 c7                	or     %eax,%edi
  8044dd:	89 e9                	mov    %ebp,%ecx
  8044df:	d3 e2                	shl    %cl,%edx
  8044e1:	89 14 24             	mov    %edx,(%esp)
  8044e4:	89 d8                	mov    %ebx,%eax
  8044e6:	d3 e0                	shl    %cl,%eax
  8044e8:	89 c2                	mov    %eax,%edx
  8044ea:	8b 44 24 08          	mov    0x8(%esp),%eax
  8044ee:	d3 e0                	shl    %cl,%eax
  8044f0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8044f4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8044f8:	89 f1                	mov    %esi,%ecx
  8044fa:	d3 e8                	shr    %cl,%eax
  8044fc:	09 d0                	or     %edx,%eax
  8044fe:	d3 eb                	shr    %cl,%ebx
  804500:	89 da                	mov    %ebx,%edx
  804502:	f7 f7                	div    %edi
  804504:	89 d3                	mov    %edx,%ebx
  804506:	f7 24 24             	mull   (%esp)
  804509:	89 c6                	mov    %eax,%esi
  80450b:	89 d1                	mov    %edx,%ecx
  80450d:	39 d3                	cmp    %edx,%ebx
  80450f:	0f 82 87 00 00 00    	jb     80459c <__umoddi3+0x134>
  804515:	0f 84 91 00 00 00    	je     8045ac <__umoddi3+0x144>
  80451b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80451f:	29 f2                	sub    %esi,%edx
  804521:	19 cb                	sbb    %ecx,%ebx
  804523:	89 d8                	mov    %ebx,%eax
  804525:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804529:	d3 e0                	shl    %cl,%eax
  80452b:	89 e9                	mov    %ebp,%ecx
  80452d:	d3 ea                	shr    %cl,%edx
  80452f:	09 d0                	or     %edx,%eax
  804531:	89 e9                	mov    %ebp,%ecx
  804533:	d3 eb                	shr    %cl,%ebx
  804535:	89 da                	mov    %ebx,%edx
  804537:	83 c4 1c             	add    $0x1c,%esp
  80453a:	5b                   	pop    %ebx
  80453b:	5e                   	pop    %esi
  80453c:	5f                   	pop    %edi
  80453d:	5d                   	pop    %ebp
  80453e:	c3                   	ret    
  80453f:	90                   	nop
  804540:	89 fd                	mov    %edi,%ebp
  804542:	85 ff                	test   %edi,%edi
  804544:	75 0b                	jne    804551 <__umoddi3+0xe9>
  804546:	b8 01 00 00 00       	mov    $0x1,%eax
  80454b:	31 d2                	xor    %edx,%edx
  80454d:	f7 f7                	div    %edi
  80454f:	89 c5                	mov    %eax,%ebp
  804551:	89 f0                	mov    %esi,%eax
  804553:	31 d2                	xor    %edx,%edx
  804555:	f7 f5                	div    %ebp
  804557:	89 c8                	mov    %ecx,%eax
  804559:	f7 f5                	div    %ebp
  80455b:	89 d0                	mov    %edx,%eax
  80455d:	e9 44 ff ff ff       	jmp    8044a6 <__umoddi3+0x3e>
  804562:	66 90                	xchg   %ax,%ax
  804564:	89 c8                	mov    %ecx,%eax
  804566:	89 f2                	mov    %esi,%edx
  804568:	83 c4 1c             	add    $0x1c,%esp
  80456b:	5b                   	pop    %ebx
  80456c:	5e                   	pop    %esi
  80456d:	5f                   	pop    %edi
  80456e:	5d                   	pop    %ebp
  80456f:	c3                   	ret    
  804570:	3b 04 24             	cmp    (%esp),%eax
  804573:	72 06                	jb     80457b <__umoddi3+0x113>
  804575:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804579:	77 0f                	ja     80458a <__umoddi3+0x122>
  80457b:	89 f2                	mov    %esi,%edx
  80457d:	29 f9                	sub    %edi,%ecx
  80457f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804583:	89 14 24             	mov    %edx,(%esp)
  804586:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80458a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80458e:	8b 14 24             	mov    (%esp),%edx
  804591:	83 c4 1c             	add    $0x1c,%esp
  804594:	5b                   	pop    %ebx
  804595:	5e                   	pop    %esi
  804596:	5f                   	pop    %edi
  804597:	5d                   	pop    %ebp
  804598:	c3                   	ret    
  804599:	8d 76 00             	lea    0x0(%esi),%esi
  80459c:	2b 04 24             	sub    (%esp),%eax
  80459f:	19 fa                	sbb    %edi,%edx
  8045a1:	89 d1                	mov    %edx,%ecx
  8045a3:	89 c6                	mov    %eax,%esi
  8045a5:	e9 71 ff ff ff       	jmp    80451b <__umoddi3+0xb3>
  8045aa:	66 90                	xchg   %ax,%ax
  8045ac:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8045b0:	72 ea                	jb     80459c <__umoddi3+0x134>
  8045b2:	89 d9                	mov    %ebx,%ecx
  8045b4:	e9 62 ff ff ff       	jmp    80451b <__umoddi3+0xb3>
