
obj/user/tst_sharing_2master:     file format elf32-i386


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
  800031:	e8 76 1c 00 00       	call   801cac <libmain>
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
  800067:	e8 4c 39 00 00       	call   8039b8 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 8f 39 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 06 32 00 00       	call   8032cd <malloc>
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
  8000df:	e8 d4 38 00 00       	call   8039b8 <sys_calculate_free_frames>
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
  800125:	68 20 48 80 00       	push   $0x804820
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 d7 20 00 00       	call   802208 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 ca 38 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 48 80 00       	push   $0x80489c
  800150:	6a 0c                	push   $0xc
  800152:	e8 b1 20 00 00       	call   802208 <cprintf_colored>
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
  800174:	e8 3f 38 00 00       	call   8039b8 <sys_calculate_free_frames>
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
  8001b9:	e8 fa 37 00 00       	call   8039b8 <sys_calculate_free_frames>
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
  8001f8:	68 14 49 80 00       	push   $0x804914
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 04 20 00 00       	call   802208 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 f7 37 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 49 80 00       	push   $0x8049a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 d7 1f 00 00       	call   802208 <cprintf_colored>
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
  800270:	e8 ce 3a 00 00       	call   803d43 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 4a 80 00       	push   $0x804a18
  80028f:	6a 0c                	push   $0xc
  800291:	e8 72 1f 00 00       	call   802208 <cprintf_colored>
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
  8002ae:	e8 05 37 00 00       	call   8039b8 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 48 37 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 42 32 00 00       	call   803513 <free>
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
  8002fc:	e8 02 37 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 4a 80 00       	push   $0x804a50
  800318:	6a 0c                	push   $0xc
  80031a:	e8 e9 1e 00 00       	call   802208 <cprintf_colored>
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
  8003b4:	68 9c 4a 80 00       	push   $0x804a9c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 48 1e 00 00       	call   802208 <cprintf_colored>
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
  8003d8:	e8 66 39 00 00       	call   803d43 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 4a 80 00       	push   $0x804ad8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 0a 1e 00 00       	call   802208 <cprintf_colored>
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
  800414:	68 10 4b 80 00       	push   $0x804b10
  800419:	6a 03                	push   $0x3
  80041b:	e8 e8 1d 00 00       	call   802208 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 a0 2e 00 00       	call   8032cd <malloc>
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
  800479:	68 5c 4b 80 00       	push   $0x804b5c
  80047e:	6a 03                	push   $0x3
  800480:	e8 83 1d 00 00       	call   802208 <cprintf_colored>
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
  800542:	68 8c 4b 80 00       	push   $0x804b8c
  800547:	6a 0c                	push   $0xc
  800549:	e8 ba 1c 00 00       	call   802208 <cprintf_colored>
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
  80061c:	68 8c 4b 80 00       	push   $0x804b8c
  800621:	6a 0c                	push   $0xc
  800623:	e8 e0 1b 00 00       	call   802208 <cprintf_colored>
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
  8006f6:	68 8c 4b 80 00       	push   $0x804b8c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 06 1b 00 00       	call   802208 <cprintf_colored>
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
  8007d0:	68 8c 4b 80 00       	push   $0x804b8c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 2c 1a 00 00       	call   802208 <cprintf_colored>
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
  8008aa:	68 8c 4b 80 00       	push   $0x804b8c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 52 19 00 00       	call   802208 <cprintf_colored>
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
  800984:	68 8c 4b 80 00       	push   $0x804b8c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 78 18 00 00       	call   802208 <cprintf_colored>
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
  800a82:	68 8c 4b 80 00       	push   $0x804b8c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 7a 17 00 00       	call   802208 <cprintf_colored>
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
  800b80:	68 8c 4b 80 00       	push   $0x804b8c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 7c 16 00 00       	call   802208 <cprintf_colored>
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
  800c7e:	68 8c 4b 80 00       	push   $0x804b8c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 7e 15 00 00       	call   802208 <cprintf_colored>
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
  800d7c:	68 8c 4b 80 00       	push   $0x804b8c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 80 14 00 00       	call   802208 <cprintf_colored>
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
  800e69:	68 8c 4b 80 00       	push   $0x804b8c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 93 13 00 00       	call   802208 <cprintf_colored>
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
  800f56:	68 8c 4b 80 00       	push   $0x804b8c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 a6 12 00 00       	call   802208 <cprintf_colored>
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
  801043:	68 8c 4b 80 00       	push   $0x804b8c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 b9 11 00 00       	call   802208 <cprintf_colored>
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
  801066:	68 de 4b 80 00       	push   $0x804bde
  80106b:	6a 03                	push   $0x3
  80106d:	e8 96 11 00 00       	call   802208 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 2d 29 00 00       	call   8039b8 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 6d 29 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 07 22 00 00       	call   8032cd <malloc>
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
  8010f0:	68 fc 4b 80 00       	push   $0x804bfc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 0c 11 00 00       	call   802208 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 ff 28 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 4c 80 00       	push   $0x804c38
  801121:	6a 0c                	push   $0xc
  801123:	e8 e0 10 00 00       	call   802208 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 88 28 00 00       	call   8039b8 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 4c 80 00       	push   $0x804ca8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 b4 10 00 00       	call   802208 <cprintf_colored>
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
  80117e:	e8 4a 21 00 00       	call   8032cd <malloc>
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
  801225:	68 f0 4c 80 00       	push   $0x804cf0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 d7 0f 00 00       	call   802208 <cprintf_colored>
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
  801256:	e8 e8 2a 00 00       	call   803d43 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 4d 80 00       	push   $0x804d50
  801275:	6a 0c                	push   $0xc
  801277:	e8 8c 0f 00 00       	call   802208 <cprintf_colored>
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
  801297:	e8 06 18 00 00       	call   802aa2 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 fc 26 00 00       	call   8039b8 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 3f 27 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 4d 80 00       	push   $0x804d94
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 16 0f 00 00       	call   802208 <cprintf_colored>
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
  801339:	68 cc 4d 80 00       	push   $0x804dcc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 4d 80 00       	push   $0x804deb
  801348:	e8 c0 0b 00 00       	call   801f0d <_panic>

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
  801391:	68 08 4e 80 00       	push   $0x804e08
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 4d 80 00       	push   $0x804deb
  8013a0:	e8 68 0b 00 00       	call   801f0d <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 4e 80 00       	push   $0x804e28
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 54 0e 00 00       	call   802208 <cprintf_colored>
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
  8013e3:	68 80 4e 80 00       	push   $0x804e80
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 19 0e 00 00       	call   802208 <cprintf_colored>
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
  801420:	68 cc 4e 80 00       	push   $0x804ecc
  801425:	6a 03                	push   $0x3
  801427:	e8 dc 0d 00 00       	call   802208 <cprintf_colored>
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
  80149f:	68 0c 4f 80 00       	push   $0x804f0c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 5d 0d 00 00       	call   802208 <cprintf_colored>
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
  80155a:	68 64 4f 80 00       	push   $0x804f64
  80155f:	6a 03                	push   $0x3
  801561:	e8 a2 0c 00 00       	call   802208 <cprintf_colored>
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
  8015fe:	68 8b 4f 80 00       	push   $0x804f8b
  801603:	6a 0c                	push   $0xc
  801605:	e8 fe 0b 00 00       	call   802208 <cprintf_colored>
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
  80162b:	68 a0 4f 80 00       	push   $0x804fa0
  801630:	6a 03                	push   $0x3
  801632:	e8 d1 0b 00 00       	call   802208 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 b6 23 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 4f 80 00       	push   $0x804fcc
  801667:	6a 0c                	push   $0xc
  801669:	e8 9a 0b 00 00       	call   802208 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 3f 23 00 00       	call   8039b8 <sys_calculate_free_frames>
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
  8016cd:	68 38 50 80 00       	push   $0x805038
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 2f 0b 00 00       	call   802208 <cprintf_colored>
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
	 * WE COMPARE THE DIFF IN FREE FRAMES BY "AT LEAST" RULE
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/
	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 90 50 80 00       	push   $0x805090
  801708:	6a 0e                	push   $0xe
  80170a:	e8 f9 0a 00 00       	call   802208 <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 c4 50 80 00       	push   $0x8050c4
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 e7 0a 00 00       	call   802208 <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 20 51 80 00       	push   $0x805120
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 d5 0a 00 00       	call   802208 <cprintf_colored>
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
  801753:	68 58 51 80 00       	push   $0x805158
  801758:	6a 1b                	push   $0x1b
  80175a:	68 85 51 80 00       	push   $0x805185
  80175f:	e8 a9 07 00 00       	call   801f0d <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801772:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	uint32 *x, *y, *z ;
	int diff, expected;
	int freeFrames, usedDiskPages ;
	int extraPages = 2;
  801779:	c7 45 ec 02 00 00 00 	movl   $0x2,-0x14(%ebp)

	//x: Readonly
	freeFrames = sys_calculate_free_frames() ;
  801780:	e8 33 22 00 00       	call   8039b8 <sys_calculate_free_frames>
  801785:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801788:	e8 76 22 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  80178d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	x = smalloc("x", 4, 0);
  801790:	83 ec 04             	sub    $0x4,%esp
  801793:	6a 00                	push   $0x0
  801795:	6a 04                	push   $0x4
  801797:	68 a0 51 80 00       	push   $0x8051a0
  80179c:	e8 8c 1f 00 00       	call   80372d <smalloc>
  8017a1:	83 c4 10             	add    $0x10,%esp
  8017a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (x != (uint32*)pagealloc_start)
  8017a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017aa:	39 45 dc             	cmp    %eax,-0x24(%ebp)
  8017ad:	74 19                	je     8017c8 <_main+0xda>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8017af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017b6:	83 ec 08             	sub    $0x8,%esp
  8017b9:	68 a4 51 80 00       	push   $0x8051a4
  8017be:	6a 0c                	push   $0xc
  8017c0:	e8 43 0a 00 00       	call   802208 <cprintf_colored>
  8017c5:	83 c4 10             	add    $0x10,%esp
	expected = 1+1 ; /*1page +1table*/
  8017c8:	c7 45 d8 02 00 00 00 	movl   $0x2,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8017cf:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8017d2:	e8 e1 21 00 00       	call   8039b8 <sys_calculate_free_frames>
  8017d7:	29 c3                	sub    %eax,%ebx
  8017d9:	89 d8                	mov    %ebx,%eax
  8017db:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: max of 1 page for Buddy (if any)*/ ))
  8017de:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8017e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e4:	01 d0                	add    %edx,%eax
  8017e6:	83 ec 04             	sub    $0x4,%esp
  8017e9:	50                   	push   %eax
  8017ea:	ff 75 d8             	pushl  -0x28(%ebp)
  8017ed:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017f0:	e8 43 e8 ff ff       	call   800038 <inRange>
  8017f5:	83 c4 10             	add    $0x10,%esp
  8017f8:	85 c0                	test   %eax,%eax
  8017fa:	75 30                	jne    80182c <_main+0x13e>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  8017fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801806:	8d 58 03             	lea    0x3(%eax),%ebx
  801809:	8b 75 e4             	mov    -0x1c(%ebp),%esi
  80180c:	e8 a7 21 00 00       	call   8039b8 <sys_calculate_free_frames>
  801811:	29 c6                	sub    %eax,%esi
  801813:	89 f0                	mov    %esi,%eax
  801815:	83 ec 0c             	sub    $0xc,%esp
  801818:	53                   	push   %ebx
  801819:	ff 75 d8             	pushl  -0x28(%ebp)
  80181c:	50                   	push   %eax
  80181d:	68 08 52 80 00       	push   $0x805208
  801822:	6a 0c                	push   $0xc
  801824:	e8 df 09 00 00       	call   802208 <cprintf_colored>
  801829:	83 c4 20             	add    $0x20,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80182c:	e8 d2 21 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  801831:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801834:	74 19                	je     80184f <_main+0x161>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801836:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80183d:	83 ec 08             	sub    $0x8,%esp
  801840:	68 a7 52 80 00       	push   $0x8052a7
  801845:	6a 0c                	push   $0xc
  801847:	e8 bc 09 00 00       	call   802208 <cprintf_colored>
  80184c:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80184f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801852:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801855:	01 d0                	add    %edx,%eax
  801857:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80185a:	75 09                	jne    801865 <_main+0x177>
  80185c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801863:	eb 15                	jmp    80187a <_main+0x18c>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801865:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801868:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80186b:	01 d0                	add    %edx,%eax
  80186d:	48                   	dec    %eax
  80186e:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801871:	75 07                	jne    80187a <_main+0x18c>
  801873:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	//y: Readonly
	freeFrames = sys_calculate_free_frames() ;
  80187a:	e8 39 21 00 00       	call   8039b8 <sys_calculate_free_frames>
  80187f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801882:	e8 7c 21 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  801887:	89 45 e0             	mov    %eax,-0x20(%ebp)
	y = smalloc("y", 4, 0);
  80188a:	83 ec 04             	sub    $0x4,%esp
  80188d:	6a 00                	push   $0x0
  80188f:	6a 04                	push   $0x4
  801891:	68 c4 52 80 00       	push   $0x8052c4
  801896:	e8 92 1e 00 00       	call   80372d <smalloc>
  80189b:	83 c4 10             	add    $0x10,%esp
  80189e:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (y != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018a4:	05 00 10 00 00       	add    $0x1000,%eax
  8018a9:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8018ac:	74 19                	je     8018c7 <_main+0x1d9>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8018ae:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b5:	83 ec 08             	sub    $0x8,%esp
  8018b8:	68 a4 51 80 00       	push   $0x8051a4
  8018bd:	6a 0c                	push   $0xc
  8018bf:	e8 44 09 00 00       	call   802208 <cprintf_colored>
  8018c4:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8018c7:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8018ce:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8018d1:	e8 e2 20 00 00       	call   8039b8 <sys_calculate_free_frames>
  8018d6:	29 c3                	sub    %eax,%ebx
  8018d8:	89 d8                	mov    %ebx,%eax
  8018da:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages))
  8018dd:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018e3:	01 d0                	add    %edx,%eax
  8018e5:	83 ec 04             	sub    $0x4,%esp
  8018e8:	50                   	push   %eax
  8018e9:	ff 75 d8             	pushl  -0x28(%ebp)
  8018ec:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018ef:	e8 44 e7 ff ff       	call   800038 <inRange>
  8018f4:	83 c4 10             	add    $0x10,%esp
  8018f7:	85 c0                	test   %eax,%eax
  8018f9:	75 26                	jne    801921 <_main+0x233>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  8018fb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801902:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801905:	e8 ae 20 00 00       	call   8039b8 <sys_calculate_free_frames>
  80190a:	29 c3                	sub    %eax,%ebx
  80190c:	89 d8                	mov    %ebx,%eax
  80190e:	ff 75 d8             	pushl  -0x28(%ebp)
  801911:	50                   	push   %eax
  801912:	68 c8 52 80 00       	push   $0x8052c8
  801917:	6a 0c                	push   $0xc
  801919:	e8 ea 08 00 00       	call   802208 <cprintf_colored>
  80191e:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801921:	e8 dd 20 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  801926:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801929:	74 19                	je     801944 <_main+0x256>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  80192b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801932:	83 ec 08             	sub    $0x8,%esp
  801935:	68 a7 52 80 00       	push   $0x8052a7
  80193a:	6a 0c                	push   $0xc
  80193c:	e8 c7 08 00 00       	call   802208 <cprintf_colored>
  801941:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801944:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801947:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194a:	01 d0                	add    %edx,%eax
  80194c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80194f:	75 09                	jne    80195a <_main+0x26c>
  801951:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801958:	eb 15                	jmp    80196f <_main+0x281>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  80195a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80195d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801960:	01 d0                	add    %edx,%eax
  801962:	48                   	dec    %eax
  801963:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801966:	75 07                	jne    80196f <_main+0x281>
  801968:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	//z: Writable
	freeFrames = sys_calculate_free_frames() ;
  80196f:	e8 44 20 00 00       	call   8039b8 <sys_calculate_free_frames>
  801974:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801977:	e8 87 20 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  80197c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	z = smalloc("z", 4, 1);
  80197f:	83 ec 04             	sub    $0x4,%esp
  801982:	6a 01                	push   $0x1
  801984:	6a 04                	push   $0x4
  801986:	68 61 53 80 00       	push   $0x805361
  80198b:	e8 9d 1d 00 00       	call   80372d <smalloc>
  801990:	83 c4 10             	add    $0x10,%esp
  801993:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if (z != (uint32*)(pagealloc_start + 2 * PAGE_SIZE)) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  801996:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801999:	05 00 20 00 00       	add    $0x2000,%eax
  80199e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019a1:	74 19                	je     8019bc <_main+0x2ce>
  8019a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019aa:	83 ec 08             	sub    $0x8,%esp
  8019ad:	68 a4 51 80 00       	push   $0x8051a4
  8019b2:	6a 0c                	push   $0xc
  8019b4:	e8 4f 08 00 00       	call   802208 <cprintf_colored>
  8019b9:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8019bc:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8019c3:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019c6:	e8 ed 1f 00 00       	call   8039b8 <sys_calculate_free_frames>
  8019cb:	29 c3                	sub    %eax,%ebx
  8019cd:	89 d8                	mov    %ebx,%eax
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages))
  8019d2:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019d8:	01 d0                	add    %edx,%eax
  8019da:	83 ec 04             	sub    $0x4,%esp
  8019dd:	50                   	push   %eax
  8019de:	ff 75 d8             	pushl  -0x28(%ebp)
  8019e1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e4:	e8 4f e6 ff ff       	call   800038 <inRange>
  8019e9:	83 c4 10             	add    $0x10,%esp
  8019ec:	85 c0                	test   %eax,%eax
  8019ee:	75 26                	jne    801a16 <_main+0x328>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  8019f0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019f7:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019fa:	e8 b9 1f 00 00       	call   8039b8 <sys_calculate_free_frames>
  8019ff:	29 c3                	sub    %eax,%ebx
  801a01:	89 d8                	mov    %ebx,%eax
  801a03:	ff 75 d8             	pushl  -0x28(%ebp)
  801a06:	50                   	push   %eax
  801a07:	68 c8 52 80 00       	push   $0x8052c8
  801a0c:	6a 0c                	push   $0xc
  801a0e:	e8 f5 07 00 00       	call   802208 <cprintf_colored>
  801a13:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a16:	e8 e8 1f 00 00       	call   803a03 <sys_pf_calculate_allocated_pages>
  801a1b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a1e:	74 19                	je     801a39 <_main+0x34b>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801a20:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a27:	83 ec 08             	sub    $0x8,%esp
  801a2a:	68 a7 52 80 00       	push   $0x8052a7
  801a2f:	6a 0c                	push   $0xc
  801a31:	e8 d2 07 00 00       	call   802208 <cprintf_colored>
  801a36:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a39:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a3f:	01 d0                	add    %edx,%eax
  801a41:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a44:	75 09                	jne    801a4f <_main+0x361>
  801a46:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801a4d:	eb 15                	jmp    801a64 <_main+0x376>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801a4f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a55:	01 d0                	add    %edx,%eax
  801a57:	48                   	dec    %eax
  801a58:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a5b:	75 07                	jne    801a64 <_main+0x376>
  801a5d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801a64:	a1 38 62 94 00       	mov    0x946238,%eax
  801a69:	8b 80 2c 0f 00 00    	mov    0xf2c(%eax),%eax
  801a6f:	83 f8 03             	cmp    $0x3,%eax
  801a72:	74 19                	je     801a8d <_main+0x39f>
	{
		is_correct = 0;
  801a74:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801a7b:	83 ec 08             	sub    $0x8,%esp
  801a7e:	68 64 53 80 00       	push   $0x805364
  801a83:	6a 0c                	push   $0xc
  801a85:	e8 7e 07 00 00       	call   802208 <cprintf_colored>
  801a8a:	83 c4 10             	add    $0x10,%esp
	}

	if (is_correct)	eval+=25;
  801a8d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a91:	74 04                	je     801a97 <_main+0x3a9>
  801a93:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801a97:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	*x = 10 ;
  801a9e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aa1:	c7 00 0a 00 00 00    	movl   $0xa,(%eax)
	*y = 20 ;
  801aa7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801aaa:	c7 00 14 00 00 00    	movl   $0x14,(%eax)

	int id1, id2, id3;
	id1 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801ab0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab5:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801abb:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac0:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801ac6:	a1 38 62 94 00       	mov    0x946238,%eax
  801acb:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801ad1:	51                   	push   %ecx
  801ad2:	52                   	push   %edx
  801ad3:	50                   	push   %eax
  801ad4:	68 8f 53 80 00       	push   $0x80538f
  801ad9:	e8 34 20 00 00       	call   803b12 <sys_create_env>
  801ade:	83 c4 10             	add    $0x10,%esp
  801ae1:	89 45 c8             	mov    %eax,-0x38(%ebp)
	id2 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801ae4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae9:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801aef:	a1 38 62 94 00       	mov    0x946238,%eax
  801af4:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801afa:	a1 38 62 94 00       	mov    0x946238,%eax
  801aff:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801b05:	51                   	push   %ecx
  801b06:	52                   	push   %edx
  801b07:	50                   	push   %eax
  801b08:	68 8f 53 80 00       	push   $0x80538f
  801b0d:	e8 00 20 00 00       	call   803b12 <sys_create_env>
  801b12:	83 c4 10             	add    $0x10,%esp
  801b15:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	id3 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801b18:	a1 38 62 94 00       	mov    0x946238,%eax
  801b1d:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801b23:	a1 38 62 94 00       	mov    0x946238,%eax
  801b28:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801b2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b33:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801b39:	51                   	push   %ecx
  801b3a:	52                   	push   %edx
  801b3b:	50                   	push   %eax
  801b3c:	68 8f 53 80 00       	push   $0x80538f
  801b41:	e8 cc 1f 00 00       	call   803b12 <sys_create_env>
  801b46:	83 c4 10             	add    $0x10,%esp
  801b49:	89 45 c0             	mov    %eax,-0x40(%ebp)

	//to check that the slave environments completed successfully
	rsttst();
  801b4c:	e8 d7 20 00 00       	call   803c28 <rsttst>

	sys_run_env(id1);
  801b51:	83 ec 0c             	sub    $0xc,%esp
  801b54:	ff 75 c8             	pushl  -0x38(%ebp)
  801b57:	e8 d4 1f 00 00       	call   803b30 <sys_run_env>
  801b5c:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id2);
  801b5f:	83 ec 0c             	sub    $0xc,%esp
  801b62:	ff 75 c4             	pushl  -0x3c(%ebp)
  801b65:	e8 c6 1f 00 00       	call   803b30 <sys_run_env>
  801b6a:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id3);
  801b6d:	83 ec 0c             	sub    $0xc,%esp
  801b70:	ff 75 c0             	pushl  -0x40(%ebp)
  801b73:	e8 b8 1f 00 00       	call   803b30 <sys_run_env>
  801b78:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environments completed successfully
	while (gettst()!=3) ;// panic("test failed");
  801b7b:	90                   	nop
  801b7c:	e8 21 21 00 00       	call   803ca2 <gettst>
  801b81:	83 f8 03             	cmp    $0x3,%eax
  801b84:	75 f6                	jne    801b7c <_main+0x48e>

	if (*z != 30)
  801b86:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b89:	8b 00                	mov    (%eax),%eax
  801b8b:	83 f8 1e             	cmp    $0x1e,%eax
  801b8e:	74 19                	je     801ba9 <_main+0x4bb>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801b90:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b97:	83 ec 08             	sub    $0x8,%esp
  801b9a:	68 9c 53 80 00       	push   $0x80539c
  801b9f:	6a 0c                	push   $0xc
  801ba1:	e8 62 06 00 00       	call   802208 <cprintf_colored>
  801ba6:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801ba9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bad:	74 04                	je     801bb3 <_main+0x4c5>
  801baf:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801bb3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	atomic_cprintf("\n%@Now, attempting to write a ReadOnly variable\n\n\n");
  801bba:	83 ec 0c             	sub    $0xc,%esp
  801bbd:	68 ec 53 80 00       	push   $0x8053ec
  801bc2:	e8 86 06 00 00       	call   80224d <atomic_cprintf>
  801bc7:	83 c4 10             	add    $0x10,%esp

	id1 = sys_create_env("shr2Slave2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801bca:	a1 38 62 94 00       	mov    0x946238,%eax
  801bcf:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801bd5:	a1 38 62 94 00       	mov    0x946238,%eax
  801bda:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801be0:	a1 38 62 94 00       	mov    0x946238,%eax
  801be5:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801beb:	51                   	push   %ecx
  801bec:	52                   	push   %edx
  801bed:	50                   	push   %eax
  801bee:	68 1f 54 80 00       	push   $0x80541f
  801bf3:	e8 1a 1f 00 00       	call   803b12 <sys_create_env>
  801bf8:	83 c4 10             	add    $0x10,%esp
  801bfb:	89 45 c8             	mov    %eax,-0x38(%ebp)

	sys_run_env(id1);
  801bfe:	83 ec 0c             	sub    $0xc,%esp
  801c01:	ff 75 c8             	pushl  -0x38(%ebp)
  801c04:	e8 27 1f 00 00       	call   803b30 <sys_run_env>
  801c09:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environment edits the z variable
	while (gettst() != 4) ;
  801c0c:	90                   	nop
  801c0d:	e8 90 20 00 00       	call   803ca2 <gettst>
  801c12:	83 f8 04             	cmp    $0x4,%eax
  801c15:	75 f6                	jne    801c0d <_main+0x51f>


	if (*z != 50)
  801c17:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c1a:	8b 00                	mov    (%eax),%eax
  801c1c:	83 f8 32             	cmp    $0x32,%eax
  801c1f:	74 19                	je     801c3a <_main+0x54c>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801c21:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c28:	83 ec 08             	sub    $0x8,%esp
  801c2b:	68 9c 53 80 00       	push   $0x80539c
  801c30:	6a 0c                	push   $0xc
  801c32:	e8 d1 05 00 00       	call   802208 <cprintf_colored>
  801c37:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c3a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c3e:	74 04                	je     801c44 <_main+0x556>
  801c40:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c44:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//Signal slave2
	inctst();
  801c4b:	e8 38 20 00 00       	call   803c88 <inctst>

	//to ensure that the slave environment attempt to edit the x variable
	while (gettst()!=6) ;// panic("test failed");
  801c50:	90                   	nop
  801c51:	e8 4c 20 00 00       	call   803ca2 <gettst>
  801c56:	83 f8 06             	cmp    $0x6,%eax
  801c59:	75 f6                	jne    801c51 <_main+0x563>

	if (*x != 10)
  801c5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c5e:	8b 00                	mov    (%eax),%eax
  801c60:	83 f8 0a             	cmp    $0xa,%eax
  801c63:	74 19                	je     801c7e <_main+0x590>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801c65:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c6c:	83 ec 08             	sub    $0x8,%esp
  801c6f:	68 9c 53 80 00       	push   $0x80539c
  801c74:	6a 0c                	push   $0xc
  801c76:	e8 8d 05 00 00       	call   802208 <cprintf_colored>
  801c7b:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c7e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c82:	74 04                	je     801c88 <_main+0x59a>
  801c84:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c88:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "\n\n%~Test of Shared Variables [Create & Get] completed. Eval = %d%%\n\n", eval);
  801c8f:	83 ec 04             	sub    $0x4,%esp
  801c92:	ff 75 f4             	pushl  -0xc(%ebp)
  801c95:	68 2c 54 80 00       	push   $0x80542c
  801c9a:	6a 0a                	push   $0xa
  801c9c:	e8 67 05 00 00       	call   802208 <cprintf_colored>
  801ca1:	83 c4 10             	add    $0x10,%esp
	return;
  801ca4:	90                   	nop
}
  801ca5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ca8:	5b                   	pop    %ebx
  801ca9:	5e                   	pop    %esi
  801caa:	5d                   	pop    %ebp
  801cab:	c3                   	ret    

00801cac <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801cac:	55                   	push   %ebp
  801cad:	89 e5                	mov    %esp,%ebp
  801caf:	57                   	push   %edi
  801cb0:	56                   	push   %esi
  801cb1:	53                   	push   %ebx
  801cb2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801cb8:	e8 c3 1e 00 00       	call   803b80 <sys_getenvindex>
  801cbd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801cc0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cc3:	89 d0                	mov    %edx,%eax
  801cc5:	c1 e0 03             	shl    $0x3,%eax
  801cc8:	01 d0                	add    %edx,%eax
  801cca:	c1 e0 07             	shl    $0x7,%eax
  801ccd:	01 d0                	add    %edx,%eax
  801ccf:	c1 e0 02             	shl    $0x2,%eax
  801cd2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801cd7:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801cdc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce1:	8a 40 18             	mov    0x18(%eax),%al
  801ce4:	84 c0                	test   %al,%al
  801ce6:	74 0d                	je     801cf5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801ce8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ced:	83 c0 18             	add    $0x18,%eax
  801cf0:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cf9:	7e 0a                	jle    801d05 <libmain+0x59>
		binaryname = argv[0];
  801cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfe:	8b 00                	mov    (%eax),%eax
  801d00:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801d05:	83 ec 08             	sub    $0x8,%esp
  801d08:	ff 75 0c             	pushl  0xc(%ebp)
  801d0b:	ff 75 08             	pushl  0x8(%ebp)
  801d0e:	e8 db f9 ff ff       	call   8016ee <_main>
  801d13:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801d16:	a1 00 60 80 00       	mov    0x806000,%eax
  801d1b:	85 c0                	test   %eax,%eax
  801d1d:	0f 84 b8 01 00 00    	je     801edb <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801d23:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d29:	bb b0 55 80 00       	mov    $0x8055b0,%ebx
  801d2e:	ba 0e 00 00 00       	mov    $0xe,%edx
  801d33:	89 c7                	mov    %eax,%edi
  801d35:	89 de                	mov    %ebx,%esi
  801d37:	89 d1                	mov    %edx,%ecx
  801d39:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801d3b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801d41:	b9 56 00 00 00       	mov    $0x56,%ecx
  801d46:	b0 00                	mov    $0x0,%al
  801d48:	89 d7                	mov    %edx,%edi
  801d4a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801d4c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801d53:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801d56:	83 ec 08             	sub    $0x8,%esp
  801d59:	50                   	push   %eax
  801d5a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d60:	50                   	push   %eax
  801d61:	e8 1a 20 00 00       	call   803d80 <sys_utilities>
  801d66:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801d69:	e8 9a 1b 00 00       	call   803908 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801d6e:	83 ec 0c             	sub    $0xc,%esp
  801d71:	68 8c 54 80 00       	push   $0x80548c
  801d76:	e8 60 04 00 00       	call   8021db <cprintf>
  801d7b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801d7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d81:	85 c0                	test   %eax,%eax
  801d83:	74 58                	je     801ddd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801d85:	e8 14 20 00 00       	call   803d9e <sys_get_optimal_num_faults>
  801d8a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801d8d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801d93:	bb 14 56 80 00       	mov    $0x805614,%ebx
  801d98:	ba 11 00 00 00       	mov    $0x11,%edx
  801d9d:	89 c7                	mov    %eax,%edi
  801d9f:	89 de                	mov    %ebx,%esi
  801da1:	89 d1                	mov    %edx,%ecx
  801da3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801da5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801da8:	b9 53 00 00 00       	mov    $0x53,%ecx
  801dad:	b0 00                	mov    $0x0,%al
  801daf:	89 d7                	mov    %edx,%edi
  801db1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801db3:	83 ec 08             	sub    $0x8,%esp
  801db6:	ff 75 dc             	pushl  -0x24(%ebp)
  801db9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801dbf:	50                   	push   %eax
  801dc0:	e8 bb 1f 00 00       	call   803d80 <sys_utilities>
  801dc5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801dc8:	83 ec 08             	sub    $0x8,%esp
  801dcb:	ff 75 dc             	pushl  -0x24(%ebp)
  801dce:	68 b4 54 80 00       	push   $0x8054b4
  801dd3:	e8 03 04 00 00       	call   8021db <cprintf>
  801dd8:	83 c4 10             	add    $0x10,%esp
  801ddb:	eb 59                	jmp    801e36 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801ddd:	a1 38 62 94 00       	mov    0x946238,%eax
  801de2:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801de8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ded:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801df3:	83 ec 04             	sub    $0x4,%esp
  801df6:	52                   	push   %edx
  801df7:	50                   	push   %eax
  801df8:	68 d8 54 80 00       	push   $0x8054d8
  801dfd:	e8 d9 03 00 00       	call   8021db <cprintf>
  801e02:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801e05:	a1 38 62 94 00       	mov    0x946238,%eax
  801e0a:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801e10:	a1 38 62 94 00       	mov    0x946238,%eax
  801e15:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801e1b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e20:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801e26:	51                   	push   %ecx
  801e27:	52                   	push   %edx
  801e28:	50                   	push   %eax
  801e29:	68 00 55 80 00       	push   $0x805500
  801e2e:	e8 a8 03 00 00       	call   8021db <cprintf>
  801e33:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801e36:	a1 38 62 94 00       	mov    0x946238,%eax
  801e3b:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801e41:	83 ec 08             	sub    $0x8,%esp
  801e44:	50                   	push   %eax
  801e45:	68 58 55 80 00       	push   $0x805558
  801e4a:	e8 8c 03 00 00       	call   8021db <cprintf>
  801e4f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801e52:	83 ec 0c             	sub    $0xc,%esp
  801e55:	68 6c 55 80 00       	push   $0x80556c
  801e5a:	e8 7c 03 00 00       	call   8021db <cprintf>
  801e5f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e62:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801e69:	eb 29                	jmp    801e94 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801e6b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e70:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e73:	81 c2 74 04 00 00    	add    $0x474,%edx
  801e79:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801e7d:	83 ec 04             	sub    $0x4,%esp
  801e80:	50                   	push   %eax
  801e81:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e84:	68 83 55 80 00       	push   $0x805583
  801e89:	e8 4d 03 00 00       	call   8021db <cprintf>
  801e8e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e91:	ff 45 e4             	incl   -0x1c(%ebp)
  801e94:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e98:	7e d1                	jle    801e6b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801e9a:	83 ec 0c             	sub    $0xc,%esp
  801e9d:	68 92 55 80 00       	push   $0x805592
  801ea2:	e8 34 03 00 00       	call   8021db <cprintf>
  801ea7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801eaa:	a1 38 62 94 00       	mov    0x946238,%eax
  801eaf:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801eb5:	83 ec 08             	sub    $0x8,%esp
  801eb8:	50                   	push   %eax
  801eb9:	68 96 55 80 00       	push   $0x805596
  801ebe:	e8 18 03 00 00       	call   8021db <cprintf>
  801ec3:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ec6:	83 ec 0c             	sub    $0xc,%esp
  801ec9:	68 8c 54 80 00       	push   $0x80548c
  801ece:	e8 08 03 00 00       	call   8021db <cprintf>
  801ed3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ed6:	e8 47 1a 00 00       	call   803922 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801edb:	e8 1f 00 00 00       	call   801eff <exit>
}
  801ee0:	90                   	nop
  801ee1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ee4:	5b                   	pop    %ebx
  801ee5:	5e                   	pop    %esi
  801ee6:	5f                   	pop    %edi
  801ee7:	5d                   	pop    %ebp
  801ee8:	c3                   	ret    

00801ee9 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801ee9:	55                   	push   %ebp
  801eea:	89 e5                	mov    %esp,%ebp
  801eec:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801eef:	83 ec 0c             	sub    $0xc,%esp
  801ef2:	6a 00                	push   $0x0
  801ef4:	e8 53 1c 00 00       	call   803b4c <sys_destroy_env>
  801ef9:	83 c4 10             	add    $0x10,%esp
}
  801efc:	90                   	nop
  801efd:	c9                   	leave  
  801efe:	c3                   	ret    

00801eff <exit>:

void
exit(void)
{
  801eff:	55                   	push   %ebp
  801f00:	89 e5                	mov    %esp,%ebp
  801f02:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801f05:	e8 a8 1c 00 00       	call   803bb2 <sys_exit_env>
}
  801f0a:	90                   	nop
  801f0b:	c9                   	leave  
  801f0c:	c3                   	ret    

00801f0d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801f0d:	55                   	push   %ebp
  801f0e:	89 e5                	mov    %esp,%ebp
  801f10:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801f13:	8d 45 10             	lea    0x10(%ebp),%eax
  801f16:	83 c0 04             	add    $0x4,%eax
  801f19:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801f1c:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801f21:	85 c0                	test   %eax,%eax
  801f23:	74 16                	je     801f3b <_panic+0x2e>
		cprintf("%s: ", argv0);
  801f25:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801f2a:	83 ec 08             	sub    $0x8,%esp
  801f2d:	50                   	push   %eax
  801f2e:	68 78 56 80 00       	push   $0x805678
  801f33:	e8 a3 02 00 00       	call   8021db <cprintf>
  801f38:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801f3b:	a1 04 60 80 00       	mov    0x806004,%eax
  801f40:	83 ec 0c             	sub    $0xc,%esp
  801f43:	ff 75 0c             	pushl  0xc(%ebp)
  801f46:	ff 75 08             	pushl  0x8(%ebp)
  801f49:	50                   	push   %eax
  801f4a:	68 80 56 80 00       	push   $0x805680
  801f4f:	6a 74                	push   $0x74
  801f51:	e8 b2 02 00 00       	call   802208 <cprintf_colored>
  801f56:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801f59:	8b 45 10             	mov    0x10(%ebp),%eax
  801f5c:	83 ec 08             	sub    $0x8,%esp
  801f5f:	ff 75 f4             	pushl  -0xc(%ebp)
  801f62:	50                   	push   %eax
  801f63:	e8 04 02 00 00       	call   80216c <vcprintf>
  801f68:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801f6b:	83 ec 08             	sub    $0x8,%esp
  801f6e:	6a 00                	push   $0x0
  801f70:	68 a8 56 80 00       	push   $0x8056a8
  801f75:	e8 f2 01 00 00       	call   80216c <vcprintf>
  801f7a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801f7d:	e8 7d ff ff ff       	call   801eff <exit>

	// should not return here
	while (1) ;
  801f82:	eb fe                	jmp    801f82 <_panic+0x75>

00801f84 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801f84:	55                   	push   %ebp
  801f85:	89 e5                	mov    %esp,%ebp
  801f87:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801f8a:	a1 38 62 94 00       	mov    0x946238,%eax
  801f8f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801f95:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f98:	39 c2                	cmp    %eax,%edx
  801f9a:	74 14                	je     801fb0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801f9c:	83 ec 04             	sub    $0x4,%esp
  801f9f:	68 ac 56 80 00       	push   $0x8056ac
  801fa4:	6a 26                	push   $0x26
  801fa6:	68 f8 56 80 00       	push   $0x8056f8
  801fab:	e8 5d ff ff ff       	call   801f0d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801fb0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801fb7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801fbe:	e9 c5 00 00 00       	jmp    802088 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801fc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd0:	01 d0                	add    %edx,%eax
  801fd2:	8b 00                	mov    (%eax),%eax
  801fd4:	85 c0                	test   %eax,%eax
  801fd6:	75 08                	jne    801fe0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801fd8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801fdb:	e9 a5 00 00 00       	jmp    802085 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801fe0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fe7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801fee:	eb 69                	jmp    802059 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801ff0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ff5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ffb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ffe:	89 d0                	mov    %edx,%eax
  802000:	01 c0                	add    %eax,%eax
  802002:	01 d0                	add    %edx,%eax
  802004:	c1 e0 03             	shl    $0x3,%eax
  802007:	01 c8                	add    %ecx,%eax
  802009:	8a 40 04             	mov    0x4(%eax),%al
  80200c:	84 c0                	test   %al,%al
  80200e:	75 46                	jne    802056 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802010:	a1 38 62 94 00       	mov    0x946238,%eax
  802015:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80201b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80201e:	89 d0                	mov    %edx,%eax
  802020:	01 c0                	add    %eax,%eax
  802022:	01 d0                	add    %edx,%eax
  802024:	c1 e0 03             	shl    $0x3,%eax
  802027:	01 c8                	add    %ecx,%eax
  802029:	8b 00                	mov    (%eax),%eax
  80202b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80202e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802031:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802036:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802038:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80203b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802042:	8b 45 08             	mov    0x8(%ebp),%eax
  802045:	01 c8                	add    %ecx,%eax
  802047:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802049:	39 c2                	cmp    %eax,%edx
  80204b:	75 09                	jne    802056 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80204d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802054:	eb 15                	jmp    80206b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802056:	ff 45 e8             	incl   -0x18(%ebp)
  802059:	a1 38 62 94 00       	mov    0x946238,%eax
  80205e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802064:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802067:	39 c2                	cmp    %eax,%edx
  802069:	77 85                	ja     801ff0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80206b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80206f:	75 14                	jne    802085 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802071:	83 ec 04             	sub    $0x4,%esp
  802074:	68 04 57 80 00       	push   $0x805704
  802079:	6a 3a                	push   $0x3a
  80207b:	68 f8 56 80 00       	push   $0x8056f8
  802080:	e8 88 fe ff ff       	call   801f0d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802085:	ff 45 f0             	incl   -0x10(%ebp)
  802088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80208e:	0f 8c 2f ff ff ff    	jl     801fc3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802094:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80209b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8020a2:	eb 26                	jmp    8020ca <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8020a4:	a1 38 62 94 00       	mov    0x946238,%eax
  8020a9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020b2:	89 d0                	mov    %edx,%eax
  8020b4:	01 c0                	add    %eax,%eax
  8020b6:	01 d0                	add    %edx,%eax
  8020b8:	c1 e0 03             	shl    $0x3,%eax
  8020bb:	01 c8                	add    %ecx,%eax
  8020bd:	8a 40 04             	mov    0x4(%eax),%al
  8020c0:	3c 01                	cmp    $0x1,%al
  8020c2:	75 03                	jne    8020c7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8020c4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020c7:	ff 45 e0             	incl   -0x20(%ebp)
  8020ca:	a1 38 62 94 00       	mov    0x946238,%eax
  8020cf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8020d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d8:	39 c2                	cmp    %eax,%edx
  8020da:	77 c8                	ja     8020a4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8020dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020df:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8020e2:	74 14                	je     8020f8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8020e4:	83 ec 04             	sub    $0x4,%esp
  8020e7:	68 58 57 80 00       	push   $0x805758
  8020ec:	6a 44                	push   $0x44
  8020ee:	68 f8 56 80 00       	push   $0x8056f8
  8020f3:	e8 15 fe ff ff       	call   801f0d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8020f8:	90                   	nop
  8020f9:	c9                   	leave  
  8020fa:	c3                   	ret    

008020fb <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8020fb:	55                   	push   %ebp
  8020fc:	89 e5                	mov    %esp,%ebp
  8020fe:	53                   	push   %ebx
  8020ff:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802102:	8b 45 0c             	mov    0xc(%ebp),%eax
  802105:	8b 00                	mov    (%eax),%eax
  802107:	8d 48 01             	lea    0x1(%eax),%ecx
  80210a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80210d:	89 0a                	mov    %ecx,(%edx)
  80210f:	8b 55 08             	mov    0x8(%ebp),%edx
  802112:	88 d1                	mov    %dl,%cl
  802114:	8b 55 0c             	mov    0xc(%ebp),%edx
  802117:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80211b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80211e:	8b 00                	mov    (%eax),%eax
  802120:	3d ff 00 00 00       	cmp    $0xff,%eax
  802125:	75 30                	jne    802157 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802127:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  80212d:	a0 40 62 94 00       	mov    0x946240,%al
  802132:	0f b6 c0             	movzbl %al,%eax
  802135:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802138:	8b 09                	mov    (%ecx),%ecx
  80213a:	89 cb                	mov    %ecx,%ebx
  80213c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80213f:	83 c1 08             	add    $0x8,%ecx
  802142:	52                   	push   %edx
  802143:	50                   	push   %eax
  802144:	53                   	push   %ebx
  802145:	51                   	push   %ecx
  802146:	e8 79 17 00 00       	call   8038c4 <sys_cputs>
  80214b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80214e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802151:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802157:	8b 45 0c             	mov    0xc(%ebp),%eax
  80215a:	8b 40 04             	mov    0x4(%eax),%eax
  80215d:	8d 50 01             	lea    0x1(%eax),%edx
  802160:	8b 45 0c             	mov    0xc(%ebp),%eax
  802163:	89 50 04             	mov    %edx,0x4(%eax)
}
  802166:	90                   	nop
  802167:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80216a:	c9                   	leave  
  80216b:	c3                   	ret    

0080216c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
  80216f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802175:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80217c:	00 00 00 
	b.cnt = 0;
  80217f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802186:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802189:	ff 75 0c             	pushl  0xc(%ebp)
  80218c:	ff 75 08             	pushl  0x8(%ebp)
  80218f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802195:	50                   	push   %eax
  802196:	68 fb 20 80 00       	push   $0x8020fb
  80219b:	e8 5a 02 00 00       	call   8023fa <vprintfmt>
  8021a0:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8021a3:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  8021a9:	a0 40 62 94 00       	mov    0x946240,%al
  8021ae:	0f b6 c0             	movzbl %al,%eax
  8021b1:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8021b7:	52                   	push   %edx
  8021b8:	50                   	push   %eax
  8021b9:	51                   	push   %ecx
  8021ba:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8021c0:	83 c0 08             	add    $0x8,%eax
  8021c3:	50                   	push   %eax
  8021c4:	e8 fb 16 00 00       	call   8038c4 <sys_cputs>
  8021c9:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8021cc:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  8021d3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8021d9:	c9                   	leave  
  8021da:	c3                   	ret    

008021db <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8021db:	55                   	push   %ebp
  8021dc:	89 e5                	mov    %esp,%ebp
  8021de:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8021e1:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8021e8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8021eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8021ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f1:	83 ec 08             	sub    $0x8,%esp
  8021f4:	ff 75 f4             	pushl  -0xc(%ebp)
  8021f7:	50                   	push   %eax
  8021f8:	e8 6f ff ff ff       	call   80216c <vcprintf>
  8021fd:	83 c4 10             	add    $0x10,%esp
  802200:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802203:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802206:	c9                   	leave  
  802207:	c3                   	ret    

00802208 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802208:	55                   	push   %ebp
  802209:	89 e5                	mov    %esp,%ebp
  80220b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80220e:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802215:	8b 45 08             	mov    0x8(%ebp),%eax
  802218:	c1 e0 08             	shl    $0x8,%eax
  80221b:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  802220:	8d 45 0c             	lea    0xc(%ebp),%eax
  802223:	83 c0 04             	add    $0x4,%eax
  802226:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802229:	8b 45 0c             	mov    0xc(%ebp),%eax
  80222c:	83 ec 08             	sub    $0x8,%esp
  80222f:	ff 75 f4             	pushl  -0xc(%ebp)
  802232:	50                   	push   %eax
  802233:	e8 34 ff ff ff       	call   80216c <vcprintf>
  802238:	83 c4 10             	add    $0x10,%esp
  80223b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80223e:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  802245:	07 00 00 

	return cnt;
  802248:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80224b:	c9                   	leave  
  80224c:	c3                   	ret    

0080224d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80224d:	55                   	push   %ebp
  80224e:	89 e5                	mov    %esp,%ebp
  802250:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802253:	e8 b0 16 00 00       	call   803908 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802258:	8d 45 0c             	lea    0xc(%ebp),%eax
  80225b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80225e:	8b 45 08             	mov    0x8(%ebp),%eax
  802261:	83 ec 08             	sub    $0x8,%esp
  802264:	ff 75 f4             	pushl  -0xc(%ebp)
  802267:	50                   	push   %eax
  802268:	e8 ff fe ff ff       	call   80216c <vcprintf>
  80226d:	83 c4 10             	add    $0x10,%esp
  802270:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802273:	e8 aa 16 00 00       	call   803922 <sys_unlock_cons>
	return cnt;
  802278:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80227b:	c9                   	leave  
  80227c:	c3                   	ret    

0080227d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80227d:	55                   	push   %ebp
  80227e:	89 e5                	mov    %esp,%ebp
  802280:	53                   	push   %ebx
  802281:	83 ec 14             	sub    $0x14,%esp
  802284:	8b 45 10             	mov    0x10(%ebp),%eax
  802287:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80228a:	8b 45 14             	mov    0x14(%ebp),%eax
  80228d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802290:	8b 45 18             	mov    0x18(%ebp),%eax
  802293:	ba 00 00 00 00       	mov    $0x0,%edx
  802298:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80229b:	77 55                	ja     8022f2 <printnum+0x75>
  80229d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8022a0:	72 05                	jb     8022a7 <printnum+0x2a>
  8022a2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8022a5:	77 4b                	ja     8022f2 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8022a7:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8022aa:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8022ad:	8b 45 18             	mov    0x18(%ebp),%eax
  8022b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8022b5:	52                   	push   %edx
  8022b6:	50                   	push   %eax
  8022b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8022ba:	ff 75 f0             	pushl  -0x10(%ebp)
  8022bd:	e8 f6 22 00 00       	call   8045b8 <__udivdi3>
  8022c2:	83 c4 10             	add    $0x10,%esp
  8022c5:	83 ec 04             	sub    $0x4,%esp
  8022c8:	ff 75 20             	pushl  0x20(%ebp)
  8022cb:	53                   	push   %ebx
  8022cc:	ff 75 18             	pushl  0x18(%ebp)
  8022cf:	52                   	push   %edx
  8022d0:	50                   	push   %eax
  8022d1:	ff 75 0c             	pushl  0xc(%ebp)
  8022d4:	ff 75 08             	pushl  0x8(%ebp)
  8022d7:	e8 a1 ff ff ff       	call   80227d <printnum>
  8022dc:	83 c4 20             	add    $0x20,%esp
  8022df:	eb 1a                	jmp    8022fb <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8022e1:	83 ec 08             	sub    $0x8,%esp
  8022e4:	ff 75 0c             	pushl  0xc(%ebp)
  8022e7:	ff 75 20             	pushl  0x20(%ebp)
  8022ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ed:	ff d0                	call   *%eax
  8022ef:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8022f2:	ff 4d 1c             	decl   0x1c(%ebp)
  8022f5:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8022f9:	7f e6                	jg     8022e1 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8022fb:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8022fe:	bb 00 00 00 00       	mov    $0x0,%ebx
  802303:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802306:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802309:	53                   	push   %ebx
  80230a:	51                   	push   %ecx
  80230b:	52                   	push   %edx
  80230c:	50                   	push   %eax
  80230d:	e8 b6 23 00 00       	call   8046c8 <__umoddi3>
  802312:	83 c4 10             	add    $0x10,%esp
  802315:	05 d4 59 80 00       	add    $0x8059d4,%eax
  80231a:	8a 00                	mov    (%eax),%al
  80231c:	0f be c0             	movsbl %al,%eax
  80231f:	83 ec 08             	sub    $0x8,%esp
  802322:	ff 75 0c             	pushl  0xc(%ebp)
  802325:	50                   	push   %eax
  802326:	8b 45 08             	mov    0x8(%ebp),%eax
  802329:	ff d0                	call   *%eax
  80232b:	83 c4 10             	add    $0x10,%esp
}
  80232e:	90                   	nop
  80232f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802332:	c9                   	leave  
  802333:	c3                   	ret    

00802334 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802334:	55                   	push   %ebp
  802335:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802337:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80233b:	7e 1c                	jle    802359 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80233d:	8b 45 08             	mov    0x8(%ebp),%eax
  802340:	8b 00                	mov    (%eax),%eax
  802342:	8d 50 08             	lea    0x8(%eax),%edx
  802345:	8b 45 08             	mov    0x8(%ebp),%eax
  802348:	89 10                	mov    %edx,(%eax)
  80234a:	8b 45 08             	mov    0x8(%ebp),%eax
  80234d:	8b 00                	mov    (%eax),%eax
  80234f:	83 e8 08             	sub    $0x8,%eax
  802352:	8b 50 04             	mov    0x4(%eax),%edx
  802355:	8b 00                	mov    (%eax),%eax
  802357:	eb 40                	jmp    802399 <getuint+0x65>
	else if (lflag)
  802359:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80235d:	74 1e                	je     80237d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80235f:	8b 45 08             	mov    0x8(%ebp),%eax
  802362:	8b 00                	mov    (%eax),%eax
  802364:	8d 50 04             	lea    0x4(%eax),%edx
  802367:	8b 45 08             	mov    0x8(%ebp),%eax
  80236a:	89 10                	mov    %edx,(%eax)
  80236c:	8b 45 08             	mov    0x8(%ebp),%eax
  80236f:	8b 00                	mov    (%eax),%eax
  802371:	83 e8 04             	sub    $0x4,%eax
  802374:	8b 00                	mov    (%eax),%eax
  802376:	ba 00 00 00 00       	mov    $0x0,%edx
  80237b:	eb 1c                	jmp    802399 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80237d:	8b 45 08             	mov    0x8(%ebp),%eax
  802380:	8b 00                	mov    (%eax),%eax
  802382:	8d 50 04             	lea    0x4(%eax),%edx
  802385:	8b 45 08             	mov    0x8(%ebp),%eax
  802388:	89 10                	mov    %edx,(%eax)
  80238a:	8b 45 08             	mov    0x8(%ebp),%eax
  80238d:	8b 00                	mov    (%eax),%eax
  80238f:	83 e8 04             	sub    $0x4,%eax
  802392:	8b 00                	mov    (%eax),%eax
  802394:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802399:	5d                   	pop    %ebp
  80239a:	c3                   	ret    

0080239b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80239b:	55                   	push   %ebp
  80239c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80239e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023a2:	7e 1c                	jle    8023c0 <getint+0x25>
		return va_arg(*ap, long long);
  8023a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a7:	8b 00                	mov    (%eax),%eax
  8023a9:	8d 50 08             	lea    0x8(%eax),%edx
  8023ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8023af:	89 10                	mov    %edx,(%eax)
  8023b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b4:	8b 00                	mov    (%eax),%eax
  8023b6:	83 e8 08             	sub    $0x8,%eax
  8023b9:	8b 50 04             	mov    0x4(%eax),%edx
  8023bc:	8b 00                	mov    (%eax),%eax
  8023be:	eb 38                	jmp    8023f8 <getint+0x5d>
	else if (lflag)
  8023c0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023c4:	74 1a                	je     8023e0 <getint+0x45>
		return va_arg(*ap, long);
  8023c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c9:	8b 00                	mov    (%eax),%eax
  8023cb:	8d 50 04             	lea    0x4(%eax),%edx
  8023ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d1:	89 10                	mov    %edx,(%eax)
  8023d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d6:	8b 00                	mov    (%eax),%eax
  8023d8:	83 e8 04             	sub    $0x4,%eax
  8023db:	8b 00                	mov    (%eax),%eax
  8023dd:	99                   	cltd   
  8023de:	eb 18                	jmp    8023f8 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8023e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e3:	8b 00                	mov    (%eax),%eax
  8023e5:	8d 50 04             	lea    0x4(%eax),%edx
  8023e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023eb:	89 10                	mov    %edx,(%eax)
  8023ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f0:	8b 00                	mov    (%eax),%eax
  8023f2:	83 e8 04             	sub    $0x4,%eax
  8023f5:	8b 00                	mov    (%eax),%eax
  8023f7:	99                   	cltd   
}
  8023f8:	5d                   	pop    %ebp
  8023f9:	c3                   	ret    

008023fa <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8023fa:	55                   	push   %ebp
  8023fb:	89 e5                	mov    %esp,%ebp
  8023fd:	56                   	push   %esi
  8023fe:	53                   	push   %ebx
  8023ff:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802402:	eb 17                	jmp    80241b <vprintfmt+0x21>
			if (ch == '\0')
  802404:	85 db                	test   %ebx,%ebx
  802406:	0f 84 c1 03 00 00    	je     8027cd <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80240c:	83 ec 08             	sub    $0x8,%esp
  80240f:	ff 75 0c             	pushl  0xc(%ebp)
  802412:	53                   	push   %ebx
  802413:	8b 45 08             	mov    0x8(%ebp),%eax
  802416:	ff d0                	call   *%eax
  802418:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80241b:	8b 45 10             	mov    0x10(%ebp),%eax
  80241e:	8d 50 01             	lea    0x1(%eax),%edx
  802421:	89 55 10             	mov    %edx,0x10(%ebp)
  802424:	8a 00                	mov    (%eax),%al
  802426:	0f b6 d8             	movzbl %al,%ebx
  802429:	83 fb 25             	cmp    $0x25,%ebx
  80242c:	75 d6                	jne    802404 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80242e:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802432:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802439:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802440:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802447:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80244e:	8b 45 10             	mov    0x10(%ebp),%eax
  802451:	8d 50 01             	lea    0x1(%eax),%edx
  802454:	89 55 10             	mov    %edx,0x10(%ebp)
  802457:	8a 00                	mov    (%eax),%al
  802459:	0f b6 d8             	movzbl %al,%ebx
  80245c:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80245f:	83 f8 5b             	cmp    $0x5b,%eax
  802462:	0f 87 3d 03 00 00    	ja     8027a5 <vprintfmt+0x3ab>
  802468:	8b 04 85 f8 59 80 00 	mov    0x8059f8(,%eax,4),%eax
  80246f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802471:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802475:	eb d7                	jmp    80244e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802477:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80247b:	eb d1                	jmp    80244e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80247d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802484:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802487:	89 d0                	mov    %edx,%eax
  802489:	c1 e0 02             	shl    $0x2,%eax
  80248c:	01 d0                	add    %edx,%eax
  80248e:	01 c0                	add    %eax,%eax
  802490:	01 d8                	add    %ebx,%eax
  802492:	83 e8 30             	sub    $0x30,%eax
  802495:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802498:	8b 45 10             	mov    0x10(%ebp),%eax
  80249b:	8a 00                	mov    (%eax),%al
  80249d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8024a0:	83 fb 2f             	cmp    $0x2f,%ebx
  8024a3:	7e 3e                	jle    8024e3 <vprintfmt+0xe9>
  8024a5:	83 fb 39             	cmp    $0x39,%ebx
  8024a8:	7f 39                	jg     8024e3 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8024aa:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8024ad:	eb d5                	jmp    802484 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8024af:	8b 45 14             	mov    0x14(%ebp),%eax
  8024b2:	83 c0 04             	add    $0x4,%eax
  8024b5:	89 45 14             	mov    %eax,0x14(%ebp)
  8024b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8024bb:	83 e8 04             	sub    $0x4,%eax
  8024be:	8b 00                	mov    (%eax),%eax
  8024c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8024c3:	eb 1f                	jmp    8024e4 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8024c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024c9:	79 83                	jns    80244e <vprintfmt+0x54>
				width = 0;
  8024cb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8024d2:	e9 77 ff ff ff       	jmp    80244e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8024d7:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8024de:	e9 6b ff ff ff       	jmp    80244e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8024e3:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8024e4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024e8:	0f 89 60 ff ff ff    	jns    80244e <vprintfmt+0x54>
				width = precision, precision = -1;
  8024ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024f4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8024fb:	e9 4e ff ff ff       	jmp    80244e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802500:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802503:	e9 46 ff ff ff       	jmp    80244e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802508:	8b 45 14             	mov    0x14(%ebp),%eax
  80250b:	83 c0 04             	add    $0x4,%eax
  80250e:	89 45 14             	mov    %eax,0x14(%ebp)
  802511:	8b 45 14             	mov    0x14(%ebp),%eax
  802514:	83 e8 04             	sub    $0x4,%eax
  802517:	8b 00                	mov    (%eax),%eax
  802519:	83 ec 08             	sub    $0x8,%esp
  80251c:	ff 75 0c             	pushl  0xc(%ebp)
  80251f:	50                   	push   %eax
  802520:	8b 45 08             	mov    0x8(%ebp),%eax
  802523:	ff d0                	call   *%eax
  802525:	83 c4 10             	add    $0x10,%esp
			break;
  802528:	e9 9b 02 00 00       	jmp    8027c8 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80252d:	8b 45 14             	mov    0x14(%ebp),%eax
  802530:	83 c0 04             	add    $0x4,%eax
  802533:	89 45 14             	mov    %eax,0x14(%ebp)
  802536:	8b 45 14             	mov    0x14(%ebp),%eax
  802539:	83 e8 04             	sub    $0x4,%eax
  80253c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80253e:	85 db                	test   %ebx,%ebx
  802540:	79 02                	jns    802544 <vprintfmt+0x14a>
				err = -err;
  802542:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802544:	83 fb 64             	cmp    $0x64,%ebx
  802547:	7f 0b                	jg     802554 <vprintfmt+0x15a>
  802549:	8b 34 9d 40 58 80 00 	mov    0x805840(,%ebx,4),%esi
  802550:	85 f6                	test   %esi,%esi
  802552:	75 19                	jne    80256d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802554:	53                   	push   %ebx
  802555:	68 e5 59 80 00       	push   $0x8059e5
  80255a:	ff 75 0c             	pushl  0xc(%ebp)
  80255d:	ff 75 08             	pushl  0x8(%ebp)
  802560:	e8 70 02 00 00       	call   8027d5 <printfmt>
  802565:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802568:	e9 5b 02 00 00       	jmp    8027c8 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80256d:	56                   	push   %esi
  80256e:	68 ee 59 80 00       	push   $0x8059ee
  802573:	ff 75 0c             	pushl  0xc(%ebp)
  802576:	ff 75 08             	pushl  0x8(%ebp)
  802579:	e8 57 02 00 00       	call   8027d5 <printfmt>
  80257e:	83 c4 10             	add    $0x10,%esp
			break;
  802581:	e9 42 02 00 00       	jmp    8027c8 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802586:	8b 45 14             	mov    0x14(%ebp),%eax
  802589:	83 c0 04             	add    $0x4,%eax
  80258c:	89 45 14             	mov    %eax,0x14(%ebp)
  80258f:	8b 45 14             	mov    0x14(%ebp),%eax
  802592:	83 e8 04             	sub    $0x4,%eax
  802595:	8b 30                	mov    (%eax),%esi
  802597:	85 f6                	test   %esi,%esi
  802599:	75 05                	jne    8025a0 <vprintfmt+0x1a6>
				p = "(null)";
  80259b:	be f1 59 80 00       	mov    $0x8059f1,%esi
			if (width > 0 && padc != '-')
  8025a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a4:	7e 6d                	jle    802613 <vprintfmt+0x219>
  8025a6:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8025aa:	74 67                	je     802613 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8025ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025af:	83 ec 08             	sub    $0x8,%esp
  8025b2:	50                   	push   %eax
  8025b3:	56                   	push   %esi
  8025b4:	e8 1e 03 00 00       	call   8028d7 <strnlen>
  8025b9:	83 c4 10             	add    $0x10,%esp
  8025bc:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8025bf:	eb 16                	jmp    8025d7 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8025c1:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8025c5:	83 ec 08             	sub    $0x8,%esp
  8025c8:	ff 75 0c             	pushl  0xc(%ebp)
  8025cb:	50                   	push   %eax
  8025cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cf:	ff d0                	call   *%eax
  8025d1:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8025d4:	ff 4d e4             	decl   -0x1c(%ebp)
  8025d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025db:	7f e4                	jg     8025c1 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8025dd:	eb 34                	jmp    802613 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8025df:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8025e3:	74 1c                	je     802601 <vprintfmt+0x207>
  8025e5:	83 fb 1f             	cmp    $0x1f,%ebx
  8025e8:	7e 05                	jle    8025ef <vprintfmt+0x1f5>
  8025ea:	83 fb 7e             	cmp    $0x7e,%ebx
  8025ed:	7e 12                	jle    802601 <vprintfmt+0x207>
					putch('?', putdat);
  8025ef:	83 ec 08             	sub    $0x8,%esp
  8025f2:	ff 75 0c             	pushl  0xc(%ebp)
  8025f5:	6a 3f                	push   $0x3f
  8025f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fa:	ff d0                	call   *%eax
  8025fc:	83 c4 10             	add    $0x10,%esp
  8025ff:	eb 0f                	jmp    802610 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802601:	83 ec 08             	sub    $0x8,%esp
  802604:	ff 75 0c             	pushl  0xc(%ebp)
  802607:	53                   	push   %ebx
  802608:	8b 45 08             	mov    0x8(%ebp),%eax
  80260b:	ff d0                	call   *%eax
  80260d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802610:	ff 4d e4             	decl   -0x1c(%ebp)
  802613:	89 f0                	mov    %esi,%eax
  802615:	8d 70 01             	lea    0x1(%eax),%esi
  802618:	8a 00                	mov    (%eax),%al
  80261a:	0f be d8             	movsbl %al,%ebx
  80261d:	85 db                	test   %ebx,%ebx
  80261f:	74 24                	je     802645 <vprintfmt+0x24b>
  802621:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802625:	78 b8                	js     8025df <vprintfmt+0x1e5>
  802627:	ff 4d e0             	decl   -0x20(%ebp)
  80262a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80262e:	79 af                	jns    8025df <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802630:	eb 13                	jmp    802645 <vprintfmt+0x24b>
				putch(' ', putdat);
  802632:	83 ec 08             	sub    $0x8,%esp
  802635:	ff 75 0c             	pushl  0xc(%ebp)
  802638:	6a 20                	push   $0x20
  80263a:	8b 45 08             	mov    0x8(%ebp),%eax
  80263d:	ff d0                	call   *%eax
  80263f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802642:	ff 4d e4             	decl   -0x1c(%ebp)
  802645:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802649:	7f e7                	jg     802632 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80264b:	e9 78 01 00 00       	jmp    8027c8 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802650:	83 ec 08             	sub    $0x8,%esp
  802653:	ff 75 e8             	pushl  -0x18(%ebp)
  802656:	8d 45 14             	lea    0x14(%ebp),%eax
  802659:	50                   	push   %eax
  80265a:	e8 3c fd ff ff       	call   80239b <getint>
  80265f:	83 c4 10             	add    $0x10,%esp
  802662:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802665:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802668:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80266b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80266e:	85 d2                	test   %edx,%edx
  802670:	79 23                	jns    802695 <vprintfmt+0x29b>
				putch('-', putdat);
  802672:	83 ec 08             	sub    $0x8,%esp
  802675:	ff 75 0c             	pushl  0xc(%ebp)
  802678:	6a 2d                	push   $0x2d
  80267a:	8b 45 08             	mov    0x8(%ebp),%eax
  80267d:	ff d0                	call   *%eax
  80267f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802682:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802685:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802688:	f7 d8                	neg    %eax
  80268a:	83 d2 00             	adc    $0x0,%edx
  80268d:	f7 da                	neg    %edx
  80268f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802692:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802695:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80269c:	e9 bc 00 00 00       	jmp    80275d <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8026a1:	83 ec 08             	sub    $0x8,%esp
  8026a4:	ff 75 e8             	pushl  -0x18(%ebp)
  8026a7:	8d 45 14             	lea    0x14(%ebp),%eax
  8026aa:	50                   	push   %eax
  8026ab:	e8 84 fc ff ff       	call   802334 <getuint>
  8026b0:	83 c4 10             	add    $0x10,%esp
  8026b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026b6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8026b9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8026c0:	e9 98 00 00 00       	jmp    80275d <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8026c5:	83 ec 08             	sub    $0x8,%esp
  8026c8:	ff 75 0c             	pushl  0xc(%ebp)
  8026cb:	6a 58                	push   $0x58
  8026cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d0:	ff d0                	call   *%eax
  8026d2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8026d5:	83 ec 08             	sub    $0x8,%esp
  8026d8:	ff 75 0c             	pushl  0xc(%ebp)
  8026db:	6a 58                	push   $0x58
  8026dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e0:	ff d0                	call   *%eax
  8026e2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8026e5:	83 ec 08             	sub    $0x8,%esp
  8026e8:	ff 75 0c             	pushl  0xc(%ebp)
  8026eb:	6a 58                	push   $0x58
  8026ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f0:	ff d0                	call   *%eax
  8026f2:	83 c4 10             	add    $0x10,%esp
			break;
  8026f5:	e9 ce 00 00 00       	jmp    8027c8 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8026fa:	83 ec 08             	sub    $0x8,%esp
  8026fd:	ff 75 0c             	pushl  0xc(%ebp)
  802700:	6a 30                	push   $0x30
  802702:	8b 45 08             	mov    0x8(%ebp),%eax
  802705:	ff d0                	call   *%eax
  802707:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80270a:	83 ec 08             	sub    $0x8,%esp
  80270d:	ff 75 0c             	pushl  0xc(%ebp)
  802710:	6a 78                	push   $0x78
  802712:	8b 45 08             	mov    0x8(%ebp),%eax
  802715:	ff d0                	call   *%eax
  802717:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80271a:	8b 45 14             	mov    0x14(%ebp),%eax
  80271d:	83 c0 04             	add    $0x4,%eax
  802720:	89 45 14             	mov    %eax,0x14(%ebp)
  802723:	8b 45 14             	mov    0x14(%ebp),%eax
  802726:	83 e8 04             	sub    $0x4,%eax
  802729:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80272b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80272e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802735:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80273c:	eb 1f                	jmp    80275d <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80273e:	83 ec 08             	sub    $0x8,%esp
  802741:	ff 75 e8             	pushl  -0x18(%ebp)
  802744:	8d 45 14             	lea    0x14(%ebp),%eax
  802747:	50                   	push   %eax
  802748:	e8 e7 fb ff ff       	call   802334 <getuint>
  80274d:	83 c4 10             	add    $0x10,%esp
  802750:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802753:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802756:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80275d:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802761:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802764:	83 ec 04             	sub    $0x4,%esp
  802767:	52                   	push   %edx
  802768:	ff 75 e4             	pushl  -0x1c(%ebp)
  80276b:	50                   	push   %eax
  80276c:	ff 75 f4             	pushl  -0xc(%ebp)
  80276f:	ff 75 f0             	pushl  -0x10(%ebp)
  802772:	ff 75 0c             	pushl  0xc(%ebp)
  802775:	ff 75 08             	pushl  0x8(%ebp)
  802778:	e8 00 fb ff ff       	call   80227d <printnum>
  80277d:	83 c4 20             	add    $0x20,%esp
			break;
  802780:	eb 46                	jmp    8027c8 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802782:	83 ec 08             	sub    $0x8,%esp
  802785:	ff 75 0c             	pushl  0xc(%ebp)
  802788:	53                   	push   %ebx
  802789:	8b 45 08             	mov    0x8(%ebp),%eax
  80278c:	ff d0                	call   *%eax
  80278e:	83 c4 10             	add    $0x10,%esp
			break;
  802791:	eb 35                	jmp    8027c8 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802793:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80279a:	eb 2c                	jmp    8027c8 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80279c:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8027a3:	eb 23                	jmp    8027c8 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8027a5:	83 ec 08             	sub    $0x8,%esp
  8027a8:	ff 75 0c             	pushl  0xc(%ebp)
  8027ab:	6a 25                	push   $0x25
  8027ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b0:	ff d0                	call   *%eax
  8027b2:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8027b5:	ff 4d 10             	decl   0x10(%ebp)
  8027b8:	eb 03                	jmp    8027bd <vprintfmt+0x3c3>
  8027ba:	ff 4d 10             	decl   0x10(%ebp)
  8027bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c0:	48                   	dec    %eax
  8027c1:	8a 00                	mov    (%eax),%al
  8027c3:	3c 25                	cmp    $0x25,%al
  8027c5:	75 f3                	jne    8027ba <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8027c7:	90                   	nop
		}
	}
  8027c8:	e9 35 fc ff ff       	jmp    802402 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8027cd:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8027ce:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8027d1:	5b                   	pop    %ebx
  8027d2:	5e                   	pop    %esi
  8027d3:	5d                   	pop    %ebp
  8027d4:	c3                   	ret    

008027d5 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8027d5:	55                   	push   %ebp
  8027d6:	89 e5                	mov    %esp,%ebp
  8027d8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8027db:	8d 45 10             	lea    0x10(%ebp),%eax
  8027de:	83 c0 04             	add    $0x4,%eax
  8027e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8027e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8027e7:	ff 75 f4             	pushl  -0xc(%ebp)
  8027ea:	50                   	push   %eax
  8027eb:	ff 75 0c             	pushl  0xc(%ebp)
  8027ee:	ff 75 08             	pushl  0x8(%ebp)
  8027f1:	e8 04 fc ff ff       	call   8023fa <vprintfmt>
  8027f6:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8027f9:	90                   	nop
  8027fa:	c9                   	leave  
  8027fb:	c3                   	ret    

008027fc <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8027fc:	55                   	push   %ebp
  8027fd:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8027ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802802:	8b 40 08             	mov    0x8(%eax),%eax
  802805:	8d 50 01             	lea    0x1(%eax),%edx
  802808:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80280e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802811:	8b 10                	mov    (%eax),%edx
  802813:	8b 45 0c             	mov    0xc(%ebp),%eax
  802816:	8b 40 04             	mov    0x4(%eax),%eax
  802819:	39 c2                	cmp    %eax,%edx
  80281b:	73 12                	jae    80282f <sprintputch+0x33>
		*b->buf++ = ch;
  80281d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802820:	8b 00                	mov    (%eax),%eax
  802822:	8d 48 01             	lea    0x1(%eax),%ecx
  802825:	8b 55 0c             	mov    0xc(%ebp),%edx
  802828:	89 0a                	mov    %ecx,(%edx)
  80282a:	8b 55 08             	mov    0x8(%ebp),%edx
  80282d:	88 10                	mov    %dl,(%eax)
}
  80282f:	90                   	nop
  802830:	5d                   	pop    %ebp
  802831:	c3                   	ret    

00802832 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802832:	55                   	push   %ebp
  802833:	89 e5                	mov    %esp,%ebp
  802835:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802838:	8b 45 08             	mov    0x8(%ebp),%eax
  80283b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80283e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802841:	8d 50 ff             	lea    -0x1(%eax),%edx
  802844:	8b 45 08             	mov    0x8(%ebp),%eax
  802847:	01 d0                	add    %edx,%eax
  802849:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80284c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802853:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802857:	74 06                	je     80285f <vsnprintf+0x2d>
  802859:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80285d:	7f 07                	jg     802866 <vsnprintf+0x34>
		return -E_INVAL;
  80285f:	b8 03 00 00 00       	mov    $0x3,%eax
  802864:	eb 20                	jmp    802886 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802866:	ff 75 14             	pushl  0x14(%ebp)
  802869:	ff 75 10             	pushl  0x10(%ebp)
  80286c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80286f:	50                   	push   %eax
  802870:	68 fc 27 80 00       	push   $0x8027fc
  802875:	e8 80 fb ff ff       	call   8023fa <vprintfmt>
  80287a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80287d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802880:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802883:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802886:	c9                   	leave  
  802887:	c3                   	ret    

00802888 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802888:	55                   	push   %ebp
  802889:	89 e5                	mov    %esp,%ebp
  80288b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80288e:	8d 45 10             	lea    0x10(%ebp),%eax
  802891:	83 c0 04             	add    $0x4,%eax
  802894:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802897:	8b 45 10             	mov    0x10(%ebp),%eax
  80289a:	ff 75 f4             	pushl  -0xc(%ebp)
  80289d:	50                   	push   %eax
  80289e:	ff 75 0c             	pushl  0xc(%ebp)
  8028a1:	ff 75 08             	pushl  0x8(%ebp)
  8028a4:	e8 89 ff ff ff       	call   802832 <vsnprintf>
  8028a9:	83 c4 10             	add    $0x10,%esp
  8028ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8028af:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028b2:	c9                   	leave  
  8028b3:	c3                   	ret    

008028b4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8028b4:	55                   	push   %ebp
  8028b5:	89 e5                	mov    %esp,%ebp
  8028b7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8028ba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028c1:	eb 06                	jmp    8028c9 <strlen+0x15>
		n++;
  8028c3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8028c6:	ff 45 08             	incl   0x8(%ebp)
  8028c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cc:	8a 00                	mov    (%eax),%al
  8028ce:	84 c0                	test   %al,%al
  8028d0:	75 f1                	jne    8028c3 <strlen+0xf>
		n++;
	return n;
  8028d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8028d5:	c9                   	leave  
  8028d6:	c3                   	ret    

008028d7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8028d7:	55                   	push   %ebp
  8028d8:	89 e5                	mov    %esp,%ebp
  8028da:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8028dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028e4:	eb 09                	jmp    8028ef <strnlen+0x18>
		n++;
  8028e6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8028e9:	ff 45 08             	incl   0x8(%ebp)
  8028ec:	ff 4d 0c             	decl   0xc(%ebp)
  8028ef:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8028f3:	74 09                	je     8028fe <strnlen+0x27>
  8028f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f8:	8a 00                	mov    (%eax),%al
  8028fa:	84 c0                	test   %al,%al
  8028fc:	75 e8                	jne    8028e6 <strnlen+0xf>
		n++;
	return n;
  8028fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802901:	c9                   	leave  
  802902:	c3                   	ret    

00802903 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802903:	55                   	push   %ebp
  802904:	89 e5                	mov    %esp,%ebp
  802906:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802909:	8b 45 08             	mov    0x8(%ebp),%eax
  80290c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80290f:	90                   	nop
  802910:	8b 45 08             	mov    0x8(%ebp),%eax
  802913:	8d 50 01             	lea    0x1(%eax),%edx
  802916:	89 55 08             	mov    %edx,0x8(%ebp)
  802919:	8b 55 0c             	mov    0xc(%ebp),%edx
  80291c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80291f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802922:	8a 12                	mov    (%edx),%dl
  802924:	88 10                	mov    %dl,(%eax)
  802926:	8a 00                	mov    (%eax),%al
  802928:	84 c0                	test   %al,%al
  80292a:	75 e4                	jne    802910 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80292c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80292f:	c9                   	leave  
  802930:	c3                   	ret    

00802931 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802931:	55                   	push   %ebp
  802932:	89 e5                	mov    %esp,%ebp
  802934:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802937:	8b 45 08             	mov    0x8(%ebp),%eax
  80293a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80293d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802944:	eb 1f                	jmp    802965 <strncpy+0x34>
		*dst++ = *src;
  802946:	8b 45 08             	mov    0x8(%ebp),%eax
  802949:	8d 50 01             	lea    0x1(%eax),%edx
  80294c:	89 55 08             	mov    %edx,0x8(%ebp)
  80294f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802952:	8a 12                	mov    (%edx),%dl
  802954:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802956:	8b 45 0c             	mov    0xc(%ebp),%eax
  802959:	8a 00                	mov    (%eax),%al
  80295b:	84 c0                	test   %al,%al
  80295d:	74 03                	je     802962 <strncpy+0x31>
			src++;
  80295f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802962:	ff 45 fc             	incl   -0x4(%ebp)
  802965:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802968:	3b 45 10             	cmp    0x10(%ebp),%eax
  80296b:	72 d9                	jb     802946 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80296d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802970:	c9                   	leave  
  802971:	c3                   	ret    

00802972 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802972:	55                   	push   %ebp
  802973:	89 e5                	mov    %esp,%ebp
  802975:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802978:	8b 45 08             	mov    0x8(%ebp),%eax
  80297b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80297e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802982:	74 30                	je     8029b4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802984:	eb 16                	jmp    80299c <strlcpy+0x2a>
			*dst++ = *src++;
  802986:	8b 45 08             	mov    0x8(%ebp),%eax
  802989:	8d 50 01             	lea    0x1(%eax),%edx
  80298c:	89 55 08             	mov    %edx,0x8(%ebp)
  80298f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802992:	8d 4a 01             	lea    0x1(%edx),%ecx
  802995:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802998:	8a 12                	mov    (%edx),%dl
  80299a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80299c:	ff 4d 10             	decl   0x10(%ebp)
  80299f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029a3:	74 09                	je     8029ae <strlcpy+0x3c>
  8029a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029a8:	8a 00                	mov    (%eax),%al
  8029aa:	84 c0                	test   %al,%al
  8029ac:	75 d8                	jne    802986 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8029ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8029b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8029b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ba:	29 c2                	sub    %eax,%edx
  8029bc:	89 d0                	mov    %edx,%eax
}
  8029be:	c9                   	leave  
  8029bf:	c3                   	ret    

008029c0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8029c0:	55                   	push   %ebp
  8029c1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8029c3:	eb 06                	jmp    8029cb <strcmp+0xb>
		p++, q++;
  8029c5:	ff 45 08             	incl   0x8(%ebp)
  8029c8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8029cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ce:	8a 00                	mov    (%eax),%al
  8029d0:	84 c0                	test   %al,%al
  8029d2:	74 0e                	je     8029e2 <strcmp+0x22>
  8029d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d7:	8a 10                	mov    (%eax),%dl
  8029d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029dc:	8a 00                	mov    (%eax),%al
  8029de:	38 c2                	cmp    %al,%dl
  8029e0:	74 e3                	je     8029c5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8029e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e5:	8a 00                	mov    (%eax),%al
  8029e7:	0f b6 d0             	movzbl %al,%edx
  8029ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029ed:	8a 00                	mov    (%eax),%al
  8029ef:	0f b6 c0             	movzbl %al,%eax
  8029f2:	29 c2                	sub    %eax,%edx
  8029f4:	89 d0                	mov    %edx,%eax
}
  8029f6:	5d                   	pop    %ebp
  8029f7:	c3                   	ret    

008029f8 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8029f8:	55                   	push   %ebp
  8029f9:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8029fb:	eb 09                	jmp    802a06 <strncmp+0xe>
		n--, p++, q++;
  8029fd:	ff 4d 10             	decl   0x10(%ebp)
  802a00:	ff 45 08             	incl   0x8(%ebp)
  802a03:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802a06:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a0a:	74 17                	je     802a23 <strncmp+0x2b>
  802a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0f:	8a 00                	mov    (%eax),%al
  802a11:	84 c0                	test   %al,%al
  802a13:	74 0e                	je     802a23 <strncmp+0x2b>
  802a15:	8b 45 08             	mov    0x8(%ebp),%eax
  802a18:	8a 10                	mov    (%eax),%dl
  802a1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1d:	8a 00                	mov    (%eax),%al
  802a1f:	38 c2                	cmp    %al,%dl
  802a21:	74 da                	je     8029fd <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802a23:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a27:	75 07                	jne    802a30 <strncmp+0x38>
		return 0;
  802a29:	b8 00 00 00 00       	mov    $0x0,%eax
  802a2e:	eb 14                	jmp    802a44 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802a30:	8b 45 08             	mov    0x8(%ebp),%eax
  802a33:	8a 00                	mov    (%eax),%al
  802a35:	0f b6 d0             	movzbl %al,%edx
  802a38:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a3b:	8a 00                	mov    (%eax),%al
  802a3d:	0f b6 c0             	movzbl %al,%eax
  802a40:	29 c2                	sub    %eax,%edx
  802a42:	89 d0                	mov    %edx,%eax
}
  802a44:	5d                   	pop    %ebp
  802a45:	c3                   	ret    

00802a46 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802a46:	55                   	push   %ebp
  802a47:	89 e5                	mov    %esp,%ebp
  802a49:	83 ec 04             	sub    $0x4,%esp
  802a4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a52:	eb 12                	jmp    802a66 <strchr+0x20>
		if (*s == c)
  802a54:	8b 45 08             	mov    0x8(%ebp),%eax
  802a57:	8a 00                	mov    (%eax),%al
  802a59:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802a5c:	75 05                	jne    802a63 <strchr+0x1d>
			return (char *) s;
  802a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a61:	eb 11                	jmp    802a74 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802a63:	ff 45 08             	incl   0x8(%ebp)
  802a66:	8b 45 08             	mov    0x8(%ebp),%eax
  802a69:	8a 00                	mov    (%eax),%al
  802a6b:	84 c0                	test   %al,%al
  802a6d:	75 e5                	jne    802a54 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802a6f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a74:	c9                   	leave  
  802a75:	c3                   	ret    

00802a76 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802a76:	55                   	push   %ebp
  802a77:	89 e5                	mov    %esp,%ebp
  802a79:	83 ec 04             	sub    $0x4,%esp
  802a7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a7f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a82:	eb 0d                	jmp    802a91 <strfind+0x1b>
		if (*s == c)
  802a84:	8b 45 08             	mov    0x8(%ebp),%eax
  802a87:	8a 00                	mov    (%eax),%al
  802a89:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802a8c:	74 0e                	je     802a9c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802a8e:	ff 45 08             	incl   0x8(%ebp)
  802a91:	8b 45 08             	mov    0x8(%ebp),%eax
  802a94:	8a 00                	mov    (%eax),%al
  802a96:	84 c0                	test   %al,%al
  802a98:	75 ea                	jne    802a84 <strfind+0xe>
  802a9a:	eb 01                	jmp    802a9d <strfind+0x27>
		if (*s == c)
			break;
  802a9c:	90                   	nop
	return (char *) s;
  802a9d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802aa0:	c9                   	leave  
  802aa1:	c3                   	ret    

00802aa2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802aa2:	55                   	push   %ebp
  802aa3:	89 e5                	mov    %esp,%ebp
  802aa5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  802aab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802aae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802ab2:	76 63                	jbe    802b17 <memset+0x75>
		uint64 data_block = c;
  802ab4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab7:	99                   	cltd   
  802ab8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802abb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802abe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ac4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802ac8:	c1 e0 08             	shl    $0x8,%eax
  802acb:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ace:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802ad1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ad7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802adb:	c1 e0 10             	shl    $0x10,%eax
  802ade:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ae1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802aea:	89 c2                	mov    %eax,%edx
  802aec:	b8 00 00 00 00       	mov    $0x0,%eax
  802af1:	09 45 f0             	or     %eax,-0x10(%ebp)
  802af4:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802af7:	eb 18                	jmp    802b11 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802af9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802afc:	8d 41 08             	lea    0x8(%ecx),%eax
  802aff:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b05:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b08:	89 01                	mov    %eax,(%ecx)
  802b0a:	89 51 04             	mov    %edx,0x4(%ecx)
  802b0d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802b11:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b15:	77 e2                	ja     802af9 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802b17:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b1b:	74 23                	je     802b40 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802b1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b20:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b23:	eb 0e                	jmp    802b33 <memset+0x91>
			*p8++ = (uint8)c;
  802b25:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b28:	8d 50 01             	lea    0x1(%eax),%edx
  802b2b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b2e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b31:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802b33:	8b 45 10             	mov    0x10(%ebp),%eax
  802b36:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b39:	89 55 10             	mov    %edx,0x10(%ebp)
  802b3c:	85 c0                	test   %eax,%eax
  802b3e:	75 e5                	jne    802b25 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802b40:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b43:	c9                   	leave  
  802b44:	c3                   	ret    

00802b45 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802b45:	55                   	push   %ebp
  802b46:	89 e5                	mov    %esp,%ebp
  802b48:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802b4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b4e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802b51:	8b 45 08             	mov    0x8(%ebp),%eax
  802b54:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802b57:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b5b:	76 24                	jbe    802b81 <memcpy+0x3c>
		while(n >= 8){
  802b5d:	eb 1c                	jmp    802b7b <memcpy+0x36>
			*d64 = *s64;
  802b5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b62:	8b 50 04             	mov    0x4(%eax),%edx
  802b65:	8b 00                	mov    (%eax),%eax
  802b67:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b6a:	89 01                	mov    %eax,(%ecx)
  802b6c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802b6f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802b73:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802b77:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802b7b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b7f:	77 de                	ja     802b5f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802b81:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b85:	74 31                	je     802bb8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802b87:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b8a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802b8d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b90:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802b93:	eb 16                	jmp    802bab <memcpy+0x66>
			*d8++ = *s8++;
  802b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b98:	8d 50 01             	lea    0x1(%eax),%edx
  802b9b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802b9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ba1:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ba4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802ba7:	8a 12                	mov    (%edx),%dl
  802ba9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802bab:	8b 45 10             	mov    0x10(%ebp),%eax
  802bae:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bb1:	89 55 10             	mov    %edx,0x10(%ebp)
  802bb4:	85 c0                	test   %eax,%eax
  802bb6:	75 dd                	jne    802b95 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802bb8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bbb:	c9                   	leave  
  802bbc:	c3                   	ret    

00802bbd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802bbd:	55                   	push   %ebp
  802bbe:	89 e5                	mov    %esp,%ebp
  802bc0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802bc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bc6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bcc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802bcf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bd2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802bd5:	73 50                	jae    802c27 <memmove+0x6a>
  802bd7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bda:	8b 45 10             	mov    0x10(%ebp),%eax
  802bdd:	01 d0                	add    %edx,%eax
  802bdf:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802be2:	76 43                	jbe    802c27 <memmove+0x6a>
		s += n;
  802be4:	8b 45 10             	mov    0x10(%ebp),%eax
  802be7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802bea:	8b 45 10             	mov    0x10(%ebp),%eax
  802bed:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bf0:	eb 10                	jmp    802c02 <memmove+0x45>
			*--d = *--s;
  802bf2:	ff 4d f8             	decl   -0x8(%ebp)
  802bf5:	ff 4d fc             	decl   -0x4(%ebp)
  802bf8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bfb:	8a 10                	mov    (%eax),%dl
  802bfd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c00:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802c02:	8b 45 10             	mov    0x10(%ebp),%eax
  802c05:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c08:	89 55 10             	mov    %edx,0x10(%ebp)
  802c0b:	85 c0                	test   %eax,%eax
  802c0d:	75 e3                	jne    802bf2 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802c0f:	eb 23                	jmp    802c34 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802c11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c14:	8d 50 01             	lea    0x1(%eax),%edx
  802c17:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c1a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c1d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c20:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802c23:	8a 12                	mov    (%edx),%dl
  802c25:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802c27:	8b 45 10             	mov    0x10(%ebp),%eax
  802c2a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c2d:	89 55 10             	mov    %edx,0x10(%ebp)
  802c30:	85 c0                	test   %eax,%eax
  802c32:	75 dd                	jne    802c11 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802c34:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c37:	c9                   	leave  
  802c38:	c3                   	ret    

00802c39 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802c39:	55                   	push   %ebp
  802c3a:	89 e5                	mov    %esp,%ebp
  802c3c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802c45:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c48:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802c4b:	eb 2a                	jmp    802c77 <memcmp+0x3e>
		if (*s1 != *s2)
  802c4d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c50:	8a 10                	mov    (%eax),%dl
  802c52:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c55:	8a 00                	mov    (%eax),%al
  802c57:	38 c2                	cmp    %al,%dl
  802c59:	74 16                	je     802c71 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802c5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c5e:	8a 00                	mov    (%eax),%al
  802c60:	0f b6 d0             	movzbl %al,%edx
  802c63:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c66:	8a 00                	mov    (%eax),%al
  802c68:	0f b6 c0             	movzbl %al,%eax
  802c6b:	29 c2                	sub    %eax,%edx
  802c6d:	89 d0                	mov    %edx,%eax
  802c6f:	eb 18                	jmp    802c89 <memcmp+0x50>
		s1++, s2++;
  802c71:	ff 45 fc             	incl   -0x4(%ebp)
  802c74:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802c77:	8b 45 10             	mov    0x10(%ebp),%eax
  802c7a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c7d:	89 55 10             	mov    %edx,0x10(%ebp)
  802c80:	85 c0                	test   %eax,%eax
  802c82:	75 c9                	jne    802c4d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802c84:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802c89:	c9                   	leave  
  802c8a:	c3                   	ret    

00802c8b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802c8b:	55                   	push   %ebp
  802c8c:	89 e5                	mov    %esp,%ebp
  802c8e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802c91:	8b 55 08             	mov    0x8(%ebp),%edx
  802c94:	8b 45 10             	mov    0x10(%ebp),%eax
  802c97:	01 d0                	add    %edx,%eax
  802c99:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802c9c:	eb 15                	jmp    802cb3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca1:	8a 00                	mov    (%eax),%al
  802ca3:	0f b6 d0             	movzbl %al,%edx
  802ca6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ca9:	0f b6 c0             	movzbl %al,%eax
  802cac:	39 c2                	cmp    %eax,%edx
  802cae:	74 0d                	je     802cbd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802cb0:	ff 45 08             	incl   0x8(%ebp)
  802cb3:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802cb9:	72 e3                	jb     802c9e <memfind+0x13>
  802cbb:	eb 01                	jmp    802cbe <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802cbd:	90                   	nop
	return (void *) s;
  802cbe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cc1:	c9                   	leave  
  802cc2:	c3                   	ret    

00802cc3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802cc3:	55                   	push   %ebp
  802cc4:	89 e5                	mov    %esp,%ebp
  802cc6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802cc9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802cd0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cd7:	eb 03                	jmp    802cdc <strtol+0x19>
		s++;
  802cd9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  802cdf:	8a 00                	mov    (%eax),%al
  802ce1:	3c 20                	cmp    $0x20,%al
  802ce3:	74 f4                	je     802cd9 <strtol+0x16>
  802ce5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce8:	8a 00                	mov    (%eax),%al
  802cea:	3c 09                	cmp    $0x9,%al
  802cec:	74 eb                	je     802cd9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802cee:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf1:	8a 00                	mov    (%eax),%al
  802cf3:	3c 2b                	cmp    $0x2b,%al
  802cf5:	75 05                	jne    802cfc <strtol+0x39>
		s++;
  802cf7:	ff 45 08             	incl   0x8(%ebp)
  802cfa:	eb 13                	jmp    802d0f <strtol+0x4c>
	else if (*s == '-')
  802cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802cff:	8a 00                	mov    (%eax),%al
  802d01:	3c 2d                	cmp    $0x2d,%al
  802d03:	75 0a                	jne    802d0f <strtol+0x4c>
		s++, neg = 1;
  802d05:	ff 45 08             	incl   0x8(%ebp)
  802d08:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802d0f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d13:	74 06                	je     802d1b <strtol+0x58>
  802d15:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802d19:	75 20                	jne    802d3b <strtol+0x78>
  802d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1e:	8a 00                	mov    (%eax),%al
  802d20:	3c 30                	cmp    $0x30,%al
  802d22:	75 17                	jne    802d3b <strtol+0x78>
  802d24:	8b 45 08             	mov    0x8(%ebp),%eax
  802d27:	40                   	inc    %eax
  802d28:	8a 00                	mov    (%eax),%al
  802d2a:	3c 78                	cmp    $0x78,%al
  802d2c:	75 0d                	jne    802d3b <strtol+0x78>
		s += 2, base = 16;
  802d2e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802d32:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802d39:	eb 28                	jmp    802d63 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802d3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d3f:	75 15                	jne    802d56 <strtol+0x93>
  802d41:	8b 45 08             	mov    0x8(%ebp),%eax
  802d44:	8a 00                	mov    (%eax),%al
  802d46:	3c 30                	cmp    $0x30,%al
  802d48:	75 0c                	jne    802d56 <strtol+0x93>
		s++, base = 8;
  802d4a:	ff 45 08             	incl   0x8(%ebp)
  802d4d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802d54:	eb 0d                	jmp    802d63 <strtol+0xa0>
	else if (base == 0)
  802d56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d5a:	75 07                	jne    802d63 <strtol+0xa0>
		base = 10;
  802d5c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802d63:	8b 45 08             	mov    0x8(%ebp),%eax
  802d66:	8a 00                	mov    (%eax),%al
  802d68:	3c 2f                	cmp    $0x2f,%al
  802d6a:	7e 19                	jle    802d85 <strtol+0xc2>
  802d6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d6f:	8a 00                	mov    (%eax),%al
  802d71:	3c 39                	cmp    $0x39,%al
  802d73:	7f 10                	jg     802d85 <strtol+0xc2>
			dig = *s - '0';
  802d75:	8b 45 08             	mov    0x8(%ebp),%eax
  802d78:	8a 00                	mov    (%eax),%al
  802d7a:	0f be c0             	movsbl %al,%eax
  802d7d:	83 e8 30             	sub    $0x30,%eax
  802d80:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802d83:	eb 42                	jmp    802dc7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802d85:	8b 45 08             	mov    0x8(%ebp),%eax
  802d88:	8a 00                	mov    (%eax),%al
  802d8a:	3c 60                	cmp    $0x60,%al
  802d8c:	7e 19                	jle    802da7 <strtol+0xe4>
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	8a 00                	mov    (%eax),%al
  802d93:	3c 7a                	cmp    $0x7a,%al
  802d95:	7f 10                	jg     802da7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802d97:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9a:	8a 00                	mov    (%eax),%al
  802d9c:	0f be c0             	movsbl %al,%eax
  802d9f:	83 e8 57             	sub    $0x57,%eax
  802da2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802da5:	eb 20                	jmp    802dc7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802da7:	8b 45 08             	mov    0x8(%ebp),%eax
  802daa:	8a 00                	mov    (%eax),%al
  802dac:	3c 40                	cmp    $0x40,%al
  802dae:	7e 39                	jle    802de9 <strtol+0x126>
  802db0:	8b 45 08             	mov    0x8(%ebp),%eax
  802db3:	8a 00                	mov    (%eax),%al
  802db5:	3c 5a                	cmp    $0x5a,%al
  802db7:	7f 30                	jg     802de9 <strtol+0x126>
			dig = *s - 'A' + 10;
  802db9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbc:	8a 00                	mov    (%eax),%al
  802dbe:	0f be c0             	movsbl %al,%eax
  802dc1:	83 e8 37             	sub    $0x37,%eax
  802dc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802dc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dca:	3b 45 10             	cmp    0x10(%ebp),%eax
  802dcd:	7d 19                	jge    802de8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802dcf:	ff 45 08             	incl   0x8(%ebp)
  802dd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802dd5:	0f af 45 10          	imul   0x10(%ebp),%eax
  802dd9:	89 c2                	mov    %eax,%edx
  802ddb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dde:	01 d0                	add    %edx,%eax
  802de0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802de3:	e9 7b ff ff ff       	jmp    802d63 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802de8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802de9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ded:	74 08                	je     802df7 <strtol+0x134>
		*endptr = (char *) s;
  802def:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df2:	8b 55 08             	mov    0x8(%ebp),%edx
  802df5:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802df7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802dfb:	74 07                	je     802e04 <strtol+0x141>
  802dfd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e00:	f7 d8                	neg    %eax
  802e02:	eb 03                	jmp    802e07 <strtol+0x144>
  802e04:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e07:	c9                   	leave  
  802e08:	c3                   	ret    

00802e09 <ltostr>:

void
ltostr(long value, char *str)
{
  802e09:	55                   	push   %ebp
  802e0a:	89 e5                	mov    %esp,%ebp
  802e0c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802e0f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802e16:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802e1d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e21:	79 13                	jns    802e36 <ltostr+0x2d>
	{
		neg = 1;
  802e23:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802e2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e2d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802e30:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802e33:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802e36:	8b 45 08             	mov    0x8(%ebp),%eax
  802e39:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802e3e:	99                   	cltd   
  802e3f:	f7 f9                	idiv   %ecx
  802e41:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802e44:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e47:	8d 50 01             	lea    0x1(%eax),%edx
  802e4a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802e4d:	89 c2                	mov    %eax,%edx
  802e4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e52:	01 d0                	add    %edx,%eax
  802e54:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e57:	83 c2 30             	add    $0x30,%edx
  802e5a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802e5c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802e5f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802e64:	f7 e9                	imul   %ecx
  802e66:	c1 fa 02             	sar    $0x2,%edx
  802e69:	89 c8                	mov    %ecx,%eax
  802e6b:	c1 f8 1f             	sar    $0x1f,%eax
  802e6e:	29 c2                	sub    %eax,%edx
  802e70:	89 d0                	mov    %edx,%eax
  802e72:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802e75:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e79:	75 bb                	jne    802e36 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802e7b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802e82:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e85:	48                   	dec    %eax
  802e86:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802e89:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802e8d:	74 3d                	je     802ecc <ltostr+0xc3>
		start = 1 ;
  802e8f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802e96:	eb 34                	jmp    802ecc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802e98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9e:	01 d0                	add    %edx,%eax
  802ea0:	8a 00                	mov    (%eax),%al
  802ea2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802ea5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eab:	01 c2                	add    %eax,%edx
  802ead:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802eb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb3:	01 c8                	add    %ecx,%eax
  802eb5:	8a 00                	mov    (%eax),%al
  802eb7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802eb9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ebc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ebf:	01 c2                	add    %eax,%edx
  802ec1:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ec4:	88 02                	mov    %al,(%edx)
		start++ ;
  802ec6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ec9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ecc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ecf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ed2:	7c c4                	jl     802e98 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802ed4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ed7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eda:	01 d0                	add    %edx,%eax
  802edc:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802edf:	90                   	nop
  802ee0:	c9                   	leave  
  802ee1:	c3                   	ret    

00802ee2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ee2:	55                   	push   %ebp
  802ee3:	89 e5                	mov    %esp,%ebp
  802ee5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ee8:	ff 75 08             	pushl  0x8(%ebp)
  802eeb:	e8 c4 f9 ff ff       	call   8028b4 <strlen>
  802ef0:	83 c4 04             	add    $0x4,%esp
  802ef3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ef6:	ff 75 0c             	pushl  0xc(%ebp)
  802ef9:	e8 b6 f9 ff ff       	call   8028b4 <strlen>
  802efe:	83 c4 04             	add    $0x4,%esp
  802f01:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802f04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802f0b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f12:	eb 17                	jmp    802f2b <strcconcat+0x49>
		final[s] = str1[s] ;
  802f14:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f17:	8b 45 10             	mov    0x10(%ebp),%eax
  802f1a:	01 c2                	add    %eax,%edx
  802f1c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f22:	01 c8                	add    %ecx,%eax
  802f24:	8a 00                	mov    (%eax),%al
  802f26:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802f28:	ff 45 fc             	incl   -0x4(%ebp)
  802f2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f2e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f31:	7c e1                	jl     802f14 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802f33:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802f3a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802f41:	eb 1f                	jmp    802f62 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802f43:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f46:	8d 50 01             	lea    0x1(%eax),%edx
  802f49:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802f4c:	89 c2                	mov    %eax,%edx
  802f4e:	8b 45 10             	mov    0x10(%ebp),%eax
  802f51:	01 c2                	add    %eax,%edx
  802f53:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802f56:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f59:	01 c8                	add    %ecx,%eax
  802f5b:	8a 00                	mov    (%eax),%al
  802f5d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802f5f:	ff 45 f8             	incl   -0x8(%ebp)
  802f62:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f65:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f68:	7c d9                	jl     802f43 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802f6a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f6d:	8b 45 10             	mov    0x10(%ebp),%eax
  802f70:	01 d0                	add    %edx,%eax
  802f72:	c6 00 00             	movb   $0x0,(%eax)
}
  802f75:	90                   	nop
  802f76:	c9                   	leave  
  802f77:	c3                   	ret    

00802f78 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802f78:	55                   	push   %ebp
  802f79:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802f7b:	8b 45 14             	mov    0x14(%ebp),%eax
  802f7e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802f84:	8b 45 14             	mov    0x14(%ebp),%eax
  802f87:	8b 00                	mov    (%eax),%eax
  802f89:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f90:	8b 45 10             	mov    0x10(%ebp),%eax
  802f93:	01 d0                	add    %edx,%eax
  802f95:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802f9b:	eb 0c                	jmp    802fa9 <strsplit+0x31>
			*string++ = 0;
  802f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa0:	8d 50 01             	lea    0x1(%eax),%edx
  802fa3:	89 55 08             	mov    %edx,0x8(%ebp)
  802fa6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fac:	8a 00                	mov    (%eax),%al
  802fae:	84 c0                	test   %al,%al
  802fb0:	74 18                	je     802fca <strsplit+0x52>
  802fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802fb5:	8a 00                	mov    (%eax),%al
  802fb7:	0f be c0             	movsbl %al,%eax
  802fba:	50                   	push   %eax
  802fbb:	ff 75 0c             	pushl  0xc(%ebp)
  802fbe:	e8 83 fa ff ff       	call   802a46 <strchr>
  802fc3:	83 c4 08             	add    $0x8,%esp
  802fc6:	85 c0                	test   %eax,%eax
  802fc8:	75 d3                	jne    802f9d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802fca:	8b 45 08             	mov    0x8(%ebp),%eax
  802fcd:	8a 00                	mov    (%eax),%al
  802fcf:	84 c0                	test   %al,%al
  802fd1:	74 5a                	je     80302d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802fd3:	8b 45 14             	mov    0x14(%ebp),%eax
  802fd6:	8b 00                	mov    (%eax),%eax
  802fd8:	83 f8 0f             	cmp    $0xf,%eax
  802fdb:	75 07                	jne    802fe4 <strsplit+0x6c>
		{
			return 0;
  802fdd:	b8 00 00 00 00       	mov    $0x0,%eax
  802fe2:	eb 66                	jmp    80304a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802fe4:	8b 45 14             	mov    0x14(%ebp),%eax
  802fe7:	8b 00                	mov    (%eax),%eax
  802fe9:	8d 48 01             	lea    0x1(%eax),%ecx
  802fec:	8b 55 14             	mov    0x14(%ebp),%edx
  802fef:	89 0a                	mov    %ecx,(%edx)
  802ff1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ff8:	8b 45 10             	mov    0x10(%ebp),%eax
  802ffb:	01 c2                	add    %eax,%edx
  802ffd:	8b 45 08             	mov    0x8(%ebp),%eax
  803000:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  803002:	eb 03                	jmp    803007 <strsplit+0x8f>
			string++;
  803004:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  803007:	8b 45 08             	mov    0x8(%ebp),%eax
  80300a:	8a 00                	mov    (%eax),%al
  80300c:	84 c0                	test   %al,%al
  80300e:	74 8b                	je     802f9b <strsplit+0x23>
  803010:	8b 45 08             	mov    0x8(%ebp),%eax
  803013:	8a 00                	mov    (%eax),%al
  803015:	0f be c0             	movsbl %al,%eax
  803018:	50                   	push   %eax
  803019:	ff 75 0c             	pushl  0xc(%ebp)
  80301c:	e8 25 fa ff ff       	call   802a46 <strchr>
  803021:	83 c4 08             	add    $0x8,%esp
  803024:	85 c0                	test   %eax,%eax
  803026:	74 dc                	je     803004 <strsplit+0x8c>
			string++;
	}
  803028:	e9 6e ff ff ff       	jmp    802f9b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80302d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80302e:	8b 45 14             	mov    0x14(%ebp),%eax
  803031:	8b 00                	mov    (%eax),%eax
  803033:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80303a:	8b 45 10             	mov    0x10(%ebp),%eax
  80303d:	01 d0                	add    %edx,%eax
  80303f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803045:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80304a:	c9                   	leave  
  80304b:	c3                   	ret    

0080304c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80304c:	55                   	push   %ebp
  80304d:	89 e5                	mov    %esp,%ebp
  80304f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  803052:	8b 45 08             	mov    0x8(%ebp),%eax
  803055:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803058:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80305f:	eb 4a                	jmp    8030ab <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803061:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803064:	8b 45 08             	mov    0x8(%ebp),%eax
  803067:	01 c2                	add    %eax,%edx
  803069:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80306c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80306f:	01 c8                	add    %ecx,%eax
  803071:	8a 00                	mov    (%eax),%al
  803073:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803075:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803078:	8b 45 0c             	mov    0xc(%ebp),%eax
  80307b:	01 d0                	add    %edx,%eax
  80307d:	8a 00                	mov    (%eax),%al
  80307f:	3c 40                	cmp    $0x40,%al
  803081:	7e 25                	jle    8030a8 <str2lower+0x5c>
  803083:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803086:	8b 45 0c             	mov    0xc(%ebp),%eax
  803089:	01 d0                	add    %edx,%eax
  80308b:	8a 00                	mov    (%eax),%al
  80308d:	3c 5a                	cmp    $0x5a,%al
  80308f:	7f 17                	jg     8030a8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803091:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803094:	8b 45 08             	mov    0x8(%ebp),%eax
  803097:	01 d0                	add    %edx,%eax
  803099:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80309c:	8b 55 08             	mov    0x8(%ebp),%edx
  80309f:	01 ca                	add    %ecx,%edx
  8030a1:	8a 12                	mov    (%edx),%dl
  8030a3:	83 c2 20             	add    $0x20,%edx
  8030a6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8030a8:	ff 45 fc             	incl   -0x4(%ebp)
  8030ab:	ff 75 0c             	pushl  0xc(%ebp)
  8030ae:	e8 01 f8 ff ff       	call   8028b4 <strlen>
  8030b3:	83 c4 04             	add    $0x4,%esp
  8030b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8030b9:	7f a6                	jg     803061 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8030bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8030be:	c9                   	leave  
  8030bf:	c3                   	ret    

008030c0 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8030c0:	55                   	push   %ebp
  8030c1:	89 e5                	mov    %esp,%ebp
  8030c3:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8030c6:	a1 10 60 80 00       	mov    0x806010,%eax
  8030cb:	85 c0                	test   %eax,%eax
  8030cd:	74 2d                	je     8030fc <uheap_init+0x3c>
	{
		buddy_init();
  8030cf:	e8 38 0d 00 00       	call   803e0c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8030d4:	e8 e2 0b 00 00       	call   803cbb <sys_get_uheap_strategy>
  8030d9:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  8030de:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  8030e5:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8030e8:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  8030ef:	00 00 80 
		__firstTimeFlag = 0;
  8030f2:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  8030f9:	00 00 00 
	}
}
  8030fc:	90                   	nop
  8030fd:	c9                   	leave  
  8030fe:	c3                   	ret    

008030ff <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8030ff:	55                   	push   %ebp
  803100:	89 e5                	mov    %esp,%ebp
  803102:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  803105:	8b 45 08             	mov    0x8(%ebp),%eax
  803108:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80310b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80310e:	05 00 00 00 80       	add    $0x80000000,%eax
  803113:	c1 e8 0c             	shr    $0xc,%eax
  803116:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  803119:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80311c:	c9                   	leave  
  80311d:	c3                   	ret    

0080311e <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80311e:	55                   	push   %ebp
  80311f:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  803121:	8b 45 08             	mov    0x8(%ebp),%eax
  803124:	05 00 00 08 00       	add    $0x80000,%eax
  803129:	c1 e0 0c             	shl    $0xc,%eax
}
  80312c:	5d                   	pop    %ebp
  80312d:	c3                   	ret    

0080312e <uremgap>:

void uremgap(uint32 curgap)
{
  80312e:	55                   	push   %ebp
  80312f:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  803131:	8b 45 08             	mov    0x8(%ebp),%eax
  803134:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80313b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803140:	74 1d                	je     80315f <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  803142:	8b 45 08             	mov    0x8(%ebp),%eax
  803145:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80314c:	8b 55 08             	mov    0x8(%ebp),%edx
  80314f:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  803156:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  80315d:	eb 0f                	jmp    80316e <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80315f:	8b 45 08             	mov    0x8(%ebp),%eax
  803162:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803169:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  80316e:	8b 45 08             	mov    0x8(%ebp),%eax
  803171:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803178:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80317d:	74 1d                	je     80319c <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80317f:	8b 45 08             	mov    0x8(%ebp),%eax
  803182:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803189:	8b 55 08             	mov    0x8(%ebp),%edx
  80318c:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  803193:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  80319a:	eb 0f                	jmp    8031ab <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80319c:	8b 45 08             	mov    0x8(%ebp),%eax
  80319f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031a6:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  8031ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ae:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  8031b5:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8031b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bc:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  8031c3:	00 00 00 a0 
}
  8031c7:	90                   	nop
  8031c8:	5d                   	pop    %ebp
  8031c9:	c3                   	ret    

008031ca <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8031ca:	55                   	push   %ebp
  8031cb:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8031cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8031d3:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  8031da:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8031e1:	75 1a                	jne    8031fd <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8031e3:	8b 15 08 60 80 00    	mov    0x806008,%edx
  8031e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031ec:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  8031f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031f6:	a3 08 60 80 00       	mov    %eax,0x806008
  8031fb:	eb 21                	jmp    80321e <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8031fd:	8b 45 08             	mov    0x8(%ebp),%eax
  803200:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  803207:	8b 45 0c             	mov    0xc(%ebp),%eax
  80320a:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  803211:	8b 45 08             	mov    0x8(%ebp),%eax
  803214:	8b 55 0c             	mov    0xc(%ebp),%edx
  803217:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80321e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803221:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803228:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80322d:	74 16                	je     803245 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80322f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803232:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803239:	8b 55 0c             	mov    0xc(%ebp),%edx
  80323c:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803243:	eb 08                	jmp    80324d <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803245:	8b 45 0c             	mov    0xc(%ebp),%eax
  803248:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  80324d:	90                   	nop
  80324e:	5d                   	pop    %ebp
  80324f:	c3                   	ret    

00803250 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803250:	55                   	push   %ebp
  803251:	89 e5                	mov    %esp,%ebp
  803253:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803256:	83 ec 0c             	sub    $0xc,%esp
  803259:	68 00 10 00 00       	push   $0x1000
  80325e:	e8 6a 00 00 00       	call   8032cd <malloc>
  803263:	83 c4 10             	add    $0x10,%esp
  803266:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803269:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80326d:	75 07                	jne    803276 <create_buddy_space+0x26>
  80326f:	b8 00 00 00 00       	mov    $0x0,%eax
  803274:	eb 22                	jmp    803298 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803276:	83 ec 0c             	sub    $0xc,%esp
  803279:	ff 75 f4             	pushl  -0xc(%ebp)
  80327c:	e8 7e fe ff ff       	call   8030ff <ugetindex>
  803281:	83 c4 10             	add    $0x10,%esp
  803284:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803287:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80328a:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  803291:	01 00 00 00 
	return va;
  803295:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803298:	c9                   	leave  
  803299:	c3                   	ret    

0080329a <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80329a:	55                   	push   %ebp
  80329b:	89 e5                	mov    %esp,%ebp
  80329d:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8032a0:	ff 75 08             	pushl  0x8(%ebp)
  8032a3:	e8 57 fe ff ff       	call   8030ff <ugetindex>
  8032a8:	83 c4 04             	add    $0x4,%esp
  8032ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8032ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b1:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  8032b8:	00 00 00 00 
	free(va);
  8032bc:	83 ec 0c             	sub    $0xc,%esp
  8032bf:	ff 75 08             	pushl  0x8(%ebp)
  8032c2:	e8 4c 02 00 00       	call   803513 <free>
  8032c7:	83 c4 10             	add    $0x10,%esp
}
  8032ca:	90                   	nop
  8032cb:	c9                   	leave  
  8032cc:	c3                   	ret    

008032cd <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8032cd:	55                   	push   %ebp
  8032ce:	89 e5                	mov    %esp,%ebp
  8032d0:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8032d3:	e8 e8 fd ff ff       	call   8030c0 <uheap_init>
	if (size == 0) return NULL ;
  8032d8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8032dc:	75 0a                	jne    8032e8 <malloc+0x1b>
  8032de:	b8 00 00 00 00       	mov    $0x0,%eax
  8032e3:	e9 29 02 00 00       	jmp    803511 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8032e8:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8032ef:	77 13                	ja     803304 <malloc+0x37>
  8032f1:	83 ec 0c             	sub    $0xc,%esp
  8032f4:	ff 75 08             	pushl  0x8(%ebp)
  8032f7:	e8 ca 0b 00 00       	call   803ec6 <alloc_block>
  8032fc:	83 c4 10             	add    $0x10,%esp
  8032ff:	e9 0d 02 00 00       	jmp    803511 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803304:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80330b:	76 0a                	jbe    803317 <malloc+0x4a>
  80330d:	b8 00 00 00 00       	mov    $0x0,%eax
  803312:	e9 fa 01 00 00       	jmp    803511 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803317:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80331e:	8b 55 08             	mov    0x8(%ebp),%edx
  803321:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803324:	01 d0                	add    %edx,%eax
  803326:	48                   	dec    %eax
  803327:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80332a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332d:	ba 00 00 00 00       	mov    $0x0,%edx
  803332:	f7 75 ec             	divl   -0x14(%ebp)
  803335:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803338:	29 d0                	sub    %edx,%eax
  80333a:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80333d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803344:	a1 08 60 80 00       	mov    0x806008,%eax
  803349:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80334c:	eb 4b                	jmp    803399 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80334e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803351:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803358:	3b 45 08             	cmp    0x8(%ebp),%eax
  80335b:	75 08                	jne    803365 <malloc+0x98>
			mx = cur;
  80335d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803360:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803363:	eb 3d                	jmp    8033a2 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803365:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80336c:	74 18                	je     803386 <malloc+0xb9>
  80336e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803371:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803378:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803382:	39 c2                	cmp    %eax,%edx
  803384:	73 06                	jae    80338c <malloc+0xbf>
  803386:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803389:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80338c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80338f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803396:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803399:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8033a0:	75 ac                	jne    80334e <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8033a2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8033a9:	0f 84 a3 00 00 00    	je     803452 <malloc+0x185>
  8033af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b2:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033b9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033bc:	0f 86 90 00 00 00    	jbe    803452 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8033c2:	83 ec 0c             	sub    $0xc,%esp
  8033c5:	ff 75 f0             	pushl  -0x10(%ebp)
  8033c8:	e8 51 fd ff ff       	call   80311e <ugetaddr>
  8033cd:	83 c4 10             	add    $0x10,%esp
  8033d0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8033d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033d6:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033dd:	2b 45 08             	sub    0x8(%ebp),%eax
  8033e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8033e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8033e6:	c1 e8 0c             	shr    $0xc,%eax
  8033e9:	89 c2                	mov    %eax,%edx
  8033eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ee:	01 d0                	add    %edx,%eax
  8033f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8033f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f6:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8033fd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803400:	83 ec 0c             	sub    $0xc,%esp
  803403:	ff 75 f0             	pushl  -0x10(%ebp)
  803406:	e8 23 fd ff ff       	call   80312e <uremgap>
  80340b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80340e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803411:	8b 55 08             	mov    0x8(%ebp),%edx
  803414:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  80341b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80341e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803421:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803428:	83 ec 08             	sub    $0x8,%esp
  80342b:	ff 75 dc             	pushl  -0x24(%ebp)
  80342e:	ff 75 d8             	pushl  -0x28(%ebp)
  803431:	e8 94 fd ff ff       	call   8031ca <uaddgap>
  803436:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803439:	83 ec 08             	sub    $0x8,%esp
  80343c:	ff 75 08             	pushl  0x8(%ebp)
  80343f:	ff 75 e4             	pushl  -0x1c(%ebp)
  803442:	e8 a9 09 00 00       	call   803df0 <sys_allocate_user_mem>
  803447:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80344a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80344d:	e9 bf 00 00 00       	jmp    803511 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803452:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803459:	74 51                	je     8034ac <malloc+0x1df>
  80345b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803465:	3b 45 08             	cmp    0x8(%ebp),%eax
  803468:	75 42                	jne    8034ac <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80346a:	83 ec 0c             	sub    $0xc,%esp
  80346d:	ff 75 f0             	pushl  -0x10(%ebp)
  803470:	e8 a9 fc ff ff       	call   80311e <ugetaddr>
  803475:	83 c4 10             	add    $0x10,%esp
  803478:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80347b:	83 ec 0c             	sub    $0xc,%esp
  80347e:	ff 75 f0             	pushl  -0x10(%ebp)
  803481:	e8 a8 fc ff ff       	call   80312e <uremgap>
  803486:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803489:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80348c:	8b 55 08             	mov    0x8(%ebp),%edx
  80348f:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803496:	83 ec 08             	sub    $0x8,%esp
  803499:	ff 75 08             	pushl  0x8(%ebp)
  80349c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80349f:	e8 4c 09 00 00       	call   803df0 <sys_allocate_user_mem>
  8034a4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8034a7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034aa:	eb 65                	jmp    803511 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8034ac:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8034b1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8034b6:	29 c2                	sub    %eax,%edx
  8034b8:	89 d0                	mov    %edx,%eax
  8034ba:	3b 45 08             	cmp    0x8(%ebp),%eax
  8034bd:	73 07                	jae    8034c6 <malloc+0x1f9>
  8034bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c4:	eb 4b                	jmp    803511 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8034c6:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8034cb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8034ce:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034d1:	83 ec 0c             	sub    $0xc,%esp
  8034d4:	50                   	push   %eax
  8034d5:	e8 25 fc ff ff       	call   8030ff <ugetindex>
  8034da:	83 c4 10             	add    $0x10,%esp
  8034dd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8034e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034e3:	8b 55 08             	mov    0x8(%ebp),%edx
  8034e6:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8034ed:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8034f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f6:	01 d0                	add    %edx,%eax
  8034f8:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8034fd:	83 ec 08             	sub    $0x8,%esp
  803500:	ff 75 08             	pushl  0x8(%ebp)
  803503:	ff 75 d0             	pushl  -0x30(%ebp)
  803506:	e8 e5 08 00 00       	call   803df0 <sys_allocate_user_mem>
  80350b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80350e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803511:	c9                   	leave  
  803512:	c3                   	ret    

00803513 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803513:	55                   	push   %ebp
  803514:	89 e5                	mov    %esp,%ebp
  803516:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803519:	8b 45 08             	mov    0x8(%ebp),%eax
  80351c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80351f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803522:	85 c0                	test   %eax,%eax
  803524:	0f 89 fd 01 00 00    	jns    803727 <free+0x214>
  80352a:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80352f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803532:	0f 83 ef 01 00 00    	jae    803727 <free+0x214>
  803538:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80353c:	0f 84 e5 01 00 00    	je     803727 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803542:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803545:	50                   	push   %eax
  803546:	e8 b4 fb ff ff       	call   8030ff <ugetindex>
  80354b:	83 c4 04             	add    $0x4,%esp
  80354e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803551:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803554:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  80355b:	85 c0                	test   %eax,%eax
  80355d:	74 13                	je     803572 <free+0x5f>
		free_block(virtual_address);
  80355f:	83 ec 0c             	sub    $0xc,%esp
  803562:	ff 75 08             	pushl  0x8(%ebp)
  803565:	e8 12 0e 00 00       	call   80437c <free_block>
  80356a:	83 c4 10             	add    $0x10,%esp
		return;
  80356d:	e9 b9 01 00 00       	jmp    80372b <free+0x218>
	}
	uint32 size = usz[index];
  803572:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803575:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80357c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80357f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803582:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803585:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80358c:	a1 08 60 80 00       	mov    0x806008,%eax
  803591:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803594:	eb 1b                	jmp    8035b1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803596:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803599:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80359c:	73 1e                	jae    8035bc <free+0xa9>
  80359e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8035a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a7:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8035ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8035b1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8035b8:	75 dc                	jne    803596 <free+0x83>
  8035ba:	eb 01                	jmp    8035bd <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8035bc:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8035bd:	83 ec 08             	sub    $0x8,%esp
  8035c0:	ff 75 e0             	pushl  -0x20(%ebp)
  8035c3:	ff 75 f0             	pushl  -0x10(%ebp)
  8035c6:	e8 ff fb ff ff       	call   8031ca <uaddgap>
  8035cb:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8035ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035d1:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8035d8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8035db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035de:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8035e5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8035e8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8035ef:	74 55                	je     803646 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8035f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035f4:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8035fb:	c1 e8 0c             	shr    $0xc,%eax
  8035fe:	89 c2                	mov    %eax,%edx
  803600:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803603:	01 d0                	add    %edx,%eax
  803605:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803608:	75 3c                	jne    803646 <free+0x133>
			usz[cur] += usz[nxt];
  80360a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80360d:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803614:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803617:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80361e:	01 c2                	add    %eax,%edx
  803620:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803623:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  80362a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80362d:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803634:	00 00 00 00 
			uremgap(nxt);
  803638:	83 ec 0c             	sub    $0xc,%esp
  80363b:	ff 75 dc             	pushl  -0x24(%ebp)
  80363e:	e8 eb fa ff ff       	call   80312e <uremgap>
  803643:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803646:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80364d:	74 5b                	je     8036aa <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80364f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803652:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803659:	c1 e8 0c             	shr    $0xc,%eax
  80365c:	89 c2                	mov    %eax,%edx
  80365e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803661:	01 d0                	add    %edx,%eax
  803663:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803666:	75 42                	jne    8036aa <free+0x197>
			usz[prv] += usz[cur];
  803668:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80366b:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803672:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803675:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80367c:	01 c2                	add    %eax,%edx
  80367e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803681:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803688:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80368b:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803692:	00 00 00 00 
			uremgap(cur);
  803696:	83 ec 0c             	sub    $0xc,%esp
  803699:	ff 75 e0             	pushl  -0x20(%ebp)
  80369c:	e8 8d fa ff ff       	call   80312e <uremgap>
  8036a1:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8036a4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036a7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8036aa:	83 ec 08             	sub    $0x8,%esp
  8036ad:	ff 75 e4             	pushl  -0x1c(%ebp)
  8036b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8036b3:	e8 1c 07 00 00       	call   803dd4 <sys_free_user_mem>
  8036b8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8036bb:	eb 5c                	jmp    803719 <free+0x206>
		uint32 tmp = ULastGap;
  8036bd:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8036c2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8036c5:	83 ec 0c             	sub    $0xc,%esp
  8036c8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8036cb:	e8 4e fa ff ff       	call   80311e <ugetaddr>
  8036d0:	83 c4 10             	add    $0x10,%esp
  8036d3:	89 c2                	mov    %eax,%edx
  8036d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8036d8:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036df:	01 c2                	add    %eax,%edx
  8036e1:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8036e6:	39 c2                	cmp    %eax,%edx
  8036e8:	75 40                	jne    80372a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8036ea:	83 ec 0c             	sub    $0xc,%esp
  8036ed:	ff 75 d4             	pushl  -0x2c(%ebp)
  8036f0:	e8 29 fa ff ff       	call   80311e <ugetaddr>
  8036f5:	83 c4 10             	add    $0x10,%esp
  8036f8:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8036fd:	83 ec 0c             	sub    $0xc,%esp
  803700:	ff 75 d4             	pushl  -0x2c(%ebp)
  803703:	e8 26 fa ff ff       	call   80312e <uremgap>
  803708:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80370b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80370e:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803715:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803719:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80371e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803723:	75 98                	jne    8036bd <free+0x1aa>
  803725:	eb 04                	jmp    80372b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803727:	90                   	nop
  803728:	eb 01                	jmp    80372b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80372a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80372b:	c9                   	leave  
  80372c:	c3                   	ret    

0080372d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80372d:	55                   	push   %ebp
  80372e:	89 e5                	mov    %esp,%ebp
  803730:	83 ec 38             	sub    $0x38,%esp
  803733:	8b 45 10             	mov    0x10(%ebp),%eax
  803736:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803739:	e8 82 f9 ff ff       	call   8030c0 <uheap_init>
	if (size == 0) return NULL ;
  80373e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803742:	75 0a                	jne    80374e <smalloc+0x21>
  803744:	b8 00 00 00 00       	mov    $0x0,%eax
  803749:	e9 87 00 00 00       	jmp    8037d5 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80374e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803755:	8b 55 0c             	mov    0xc(%ebp),%edx
  803758:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80375b:	01 d0                	add    %edx,%eax
  80375d:	48                   	dec    %eax
  80375e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803761:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803764:	ba 00 00 00 00       	mov    $0x0,%edx
  803769:	f7 75 f4             	divl   -0xc(%ebp)
  80376c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80376f:	29 d0                	sub    %edx,%eax
  803771:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803774:	83 ec 0c             	sub    $0xc,%esp
  803777:	ff 75 ec             	pushl  -0x14(%ebp)
  80377a:	e8 4e fb ff ff       	call   8032cd <malloc>
  80377f:	83 c4 10             	add    $0x10,%esp
  803782:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803785:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803789:	75 07                	jne    803792 <smalloc+0x65>
  80378b:	b8 00 00 00 00       	mov    $0x0,%eax
  803790:	eb 43                	jmp    8037d5 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803792:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803796:	ff 75 e8             	pushl  -0x18(%ebp)
  803799:	50                   	push   %eax
  80379a:	ff 75 0c             	pushl  0xc(%ebp)
  80379d:	ff 75 08             	pushl  0x8(%ebp)
  8037a0:	e8 eb 02 00 00       	call   803a90 <sys_create_shared_object>
  8037a5:	83 c4 10             	add    $0x10,%esp
  8037a8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8037ab:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8037af:	74 0c                	je     8037bd <smalloc+0x90>
  8037b1:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8037b5:	74 06                	je     8037bd <smalloc+0x90>
  8037b7:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8037bb:	75 15                	jne    8037d2 <smalloc+0xa5>
		free(va);
  8037bd:	83 ec 0c             	sub    $0xc,%esp
  8037c0:	ff 75 e8             	pushl  -0x18(%ebp)
  8037c3:	e8 4b fd ff ff       	call   803513 <free>
  8037c8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8037cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8037d0:	eb 03                	jmp    8037d5 <smalloc+0xa8>
	}
	return va;
  8037d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8037d5:	c9                   	leave  
  8037d6:	c3                   	ret    

008037d7 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8037d7:	55                   	push   %ebp
  8037d8:	89 e5                	mov    %esp,%ebp
  8037da:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8037dd:	e8 de f8 ff ff       	call   8030c0 <uheap_init>
	//==============================================================
	int size = 0;
  8037e2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8037e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8037ec:	83 ec 04             	sub    $0x4,%esp
  8037ef:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8037f2:	52                   	push   %edx
  8037f3:	ff 75 0c             	pushl  0xc(%ebp)
  8037f6:	50                   	push   %eax
  8037f7:	e8 be 02 00 00       	call   803aba <sys_get_share_info>
  8037fc:	83 c4 10             	add    $0x10,%esp
  8037ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803802:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803806:	75 07                	jne    80380f <sget+0x38>
  803808:	b8 00 00 00 00       	mov    $0x0,%eax
  80380d:	eb 6b                	jmp    80387a <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80380f:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803816:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803819:	89 c2                	mov    %eax,%edx
  80381b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80381e:	01 d0                	add    %edx,%eax
  803820:	48                   	dec    %eax
  803821:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803824:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803827:	ba 00 00 00 00       	mov    $0x0,%edx
  80382c:	f7 75 f0             	divl   -0x10(%ebp)
  80382f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803832:	29 d0                	sub    %edx,%eax
  803834:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803837:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80383a:	83 ec 0c             	sub    $0xc,%esp
  80383d:	50                   	push   %eax
  80383e:	e8 8a fa ff ff       	call   8032cd <malloc>
  803843:	83 c4 10             	add    $0x10,%esp
  803846:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803849:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80384d:	75 07                	jne    803856 <sget+0x7f>
  80384f:	b8 00 00 00 00       	mov    $0x0,%eax
  803854:	eb 24                	jmp    80387a <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803856:	83 ec 08             	sub    $0x8,%esp
  803859:	ff 75 e8             	pushl  -0x18(%ebp)
  80385c:	ff 75 f4             	pushl  -0xc(%ebp)
  80385f:	e8 74 02 00 00       	call   803ad8 <sys_get_shared_object>
  803864:	83 c4 10             	add    $0x10,%esp
  803867:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80386a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80386e:	75 05                	jne    803875 <sget+0x9e>
  803870:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803873:	eb 05                	jmp    80387a <sget+0xa3>
	else return NULL;
  803875:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80387a:	c9                   	leave  
  80387b:	c3                   	ret    

0080387c <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80387c:	55                   	push   %ebp
  80387d:	89 e5                	mov    %esp,%ebp
  80387f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803882:	83 ec 04             	sub    $0x4,%esp
  803885:	68 68 5b 80 00       	push   $0x805b68
  80388a:	68 0b 01 00 00       	push   $0x10b
  80388f:	68 8c 5b 80 00       	push   $0x805b8c
  803894:	e8 74 e6 ff ff       	call   801f0d <_panic>

00803899 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803899:	55                   	push   %ebp
  80389a:	89 e5                	mov    %esp,%ebp
  80389c:	57                   	push   %edi
  80389d:	56                   	push   %esi
  80389e:	53                   	push   %ebx
  80389f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8038a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8038a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038ab:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038ae:	8b 7d 18             	mov    0x18(%ebp),%edi
  8038b1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8038b4:	cd 30                	int    $0x30
  8038b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8038b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8038bc:	83 c4 10             	add    $0x10,%esp
  8038bf:	5b                   	pop    %ebx
  8038c0:	5e                   	pop    %esi
  8038c1:	5f                   	pop    %edi
  8038c2:	5d                   	pop    %ebp
  8038c3:	c3                   	ret    

008038c4 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8038c4:	55                   	push   %ebp
  8038c5:	89 e5                	mov    %esp,%ebp
  8038c7:	83 ec 04             	sub    $0x4,%esp
  8038ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8038cd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8038d0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8038d3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8038d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8038da:	6a 00                	push   $0x0
  8038dc:	51                   	push   %ecx
  8038dd:	52                   	push   %edx
  8038de:	ff 75 0c             	pushl  0xc(%ebp)
  8038e1:	50                   	push   %eax
  8038e2:	6a 00                	push   $0x0
  8038e4:	e8 b0 ff ff ff       	call   803899 <syscall>
  8038e9:	83 c4 18             	add    $0x18,%esp
}
  8038ec:	90                   	nop
  8038ed:	c9                   	leave  
  8038ee:	c3                   	ret    

008038ef <sys_cgetc>:

int
sys_cgetc(void)
{
  8038ef:	55                   	push   %ebp
  8038f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8038f2:	6a 00                	push   $0x0
  8038f4:	6a 00                	push   $0x0
  8038f6:	6a 00                	push   $0x0
  8038f8:	6a 00                	push   $0x0
  8038fa:	6a 00                	push   $0x0
  8038fc:	6a 02                	push   $0x2
  8038fe:	e8 96 ff ff ff       	call   803899 <syscall>
  803903:	83 c4 18             	add    $0x18,%esp
}
  803906:	c9                   	leave  
  803907:	c3                   	ret    

00803908 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803908:	55                   	push   %ebp
  803909:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80390b:	6a 00                	push   $0x0
  80390d:	6a 00                	push   $0x0
  80390f:	6a 00                	push   $0x0
  803911:	6a 00                	push   $0x0
  803913:	6a 00                	push   $0x0
  803915:	6a 03                	push   $0x3
  803917:	e8 7d ff ff ff       	call   803899 <syscall>
  80391c:	83 c4 18             	add    $0x18,%esp
}
  80391f:	90                   	nop
  803920:	c9                   	leave  
  803921:	c3                   	ret    

00803922 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803922:	55                   	push   %ebp
  803923:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803925:	6a 00                	push   $0x0
  803927:	6a 00                	push   $0x0
  803929:	6a 00                	push   $0x0
  80392b:	6a 00                	push   $0x0
  80392d:	6a 00                	push   $0x0
  80392f:	6a 04                	push   $0x4
  803931:	e8 63 ff ff ff       	call   803899 <syscall>
  803936:	83 c4 18             	add    $0x18,%esp
}
  803939:	90                   	nop
  80393a:	c9                   	leave  
  80393b:	c3                   	ret    

0080393c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80393c:	55                   	push   %ebp
  80393d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80393f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803942:	8b 45 08             	mov    0x8(%ebp),%eax
  803945:	6a 00                	push   $0x0
  803947:	6a 00                	push   $0x0
  803949:	6a 00                	push   $0x0
  80394b:	52                   	push   %edx
  80394c:	50                   	push   %eax
  80394d:	6a 08                	push   $0x8
  80394f:	e8 45 ff ff ff       	call   803899 <syscall>
  803954:	83 c4 18             	add    $0x18,%esp
}
  803957:	c9                   	leave  
  803958:	c3                   	ret    

00803959 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803959:	55                   	push   %ebp
  80395a:	89 e5                	mov    %esp,%ebp
  80395c:	56                   	push   %esi
  80395d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80395e:	8b 75 18             	mov    0x18(%ebp),%esi
  803961:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803964:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803967:	8b 55 0c             	mov    0xc(%ebp),%edx
  80396a:	8b 45 08             	mov    0x8(%ebp),%eax
  80396d:	56                   	push   %esi
  80396e:	53                   	push   %ebx
  80396f:	51                   	push   %ecx
  803970:	52                   	push   %edx
  803971:	50                   	push   %eax
  803972:	6a 09                	push   $0x9
  803974:	e8 20 ff ff ff       	call   803899 <syscall>
  803979:	83 c4 18             	add    $0x18,%esp
}
  80397c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80397f:	5b                   	pop    %ebx
  803980:	5e                   	pop    %esi
  803981:	5d                   	pop    %ebp
  803982:	c3                   	ret    

00803983 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803983:	55                   	push   %ebp
  803984:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803986:	6a 00                	push   $0x0
  803988:	6a 00                	push   $0x0
  80398a:	6a 00                	push   $0x0
  80398c:	6a 00                	push   $0x0
  80398e:	ff 75 08             	pushl  0x8(%ebp)
  803991:	6a 0a                	push   $0xa
  803993:	e8 01 ff ff ff       	call   803899 <syscall>
  803998:	83 c4 18             	add    $0x18,%esp
}
  80399b:	c9                   	leave  
  80399c:	c3                   	ret    

0080399d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80399d:	55                   	push   %ebp
  80399e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8039a0:	6a 00                	push   $0x0
  8039a2:	6a 00                	push   $0x0
  8039a4:	6a 00                	push   $0x0
  8039a6:	ff 75 0c             	pushl  0xc(%ebp)
  8039a9:	ff 75 08             	pushl  0x8(%ebp)
  8039ac:	6a 0b                	push   $0xb
  8039ae:	e8 e6 fe ff ff       	call   803899 <syscall>
  8039b3:	83 c4 18             	add    $0x18,%esp
}
  8039b6:	c9                   	leave  
  8039b7:	c3                   	ret    

008039b8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8039b8:	55                   	push   %ebp
  8039b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8039bb:	6a 00                	push   $0x0
  8039bd:	6a 00                	push   $0x0
  8039bf:	6a 00                	push   $0x0
  8039c1:	6a 00                	push   $0x0
  8039c3:	6a 00                	push   $0x0
  8039c5:	6a 0c                	push   $0xc
  8039c7:	e8 cd fe ff ff       	call   803899 <syscall>
  8039cc:	83 c4 18             	add    $0x18,%esp
}
  8039cf:	c9                   	leave  
  8039d0:	c3                   	ret    

008039d1 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8039d1:	55                   	push   %ebp
  8039d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8039d4:	6a 00                	push   $0x0
  8039d6:	6a 00                	push   $0x0
  8039d8:	6a 00                	push   $0x0
  8039da:	6a 00                	push   $0x0
  8039dc:	6a 00                	push   $0x0
  8039de:	6a 0d                	push   $0xd
  8039e0:	e8 b4 fe ff ff       	call   803899 <syscall>
  8039e5:	83 c4 18             	add    $0x18,%esp
}
  8039e8:	c9                   	leave  
  8039e9:	c3                   	ret    

008039ea <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8039ea:	55                   	push   %ebp
  8039eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8039ed:	6a 00                	push   $0x0
  8039ef:	6a 00                	push   $0x0
  8039f1:	6a 00                	push   $0x0
  8039f3:	6a 00                	push   $0x0
  8039f5:	6a 00                	push   $0x0
  8039f7:	6a 0e                	push   $0xe
  8039f9:	e8 9b fe ff ff       	call   803899 <syscall>
  8039fe:	83 c4 18             	add    $0x18,%esp
}
  803a01:	c9                   	leave  
  803a02:	c3                   	ret    

00803a03 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803a03:	55                   	push   %ebp
  803a04:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803a06:	6a 00                	push   $0x0
  803a08:	6a 00                	push   $0x0
  803a0a:	6a 00                	push   $0x0
  803a0c:	6a 00                	push   $0x0
  803a0e:	6a 00                	push   $0x0
  803a10:	6a 0f                	push   $0xf
  803a12:	e8 82 fe ff ff       	call   803899 <syscall>
  803a17:	83 c4 18             	add    $0x18,%esp
}
  803a1a:	c9                   	leave  
  803a1b:	c3                   	ret    

00803a1c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803a1c:	55                   	push   %ebp
  803a1d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803a1f:	6a 00                	push   $0x0
  803a21:	6a 00                	push   $0x0
  803a23:	6a 00                	push   $0x0
  803a25:	6a 00                	push   $0x0
  803a27:	ff 75 08             	pushl  0x8(%ebp)
  803a2a:	6a 10                	push   $0x10
  803a2c:	e8 68 fe ff ff       	call   803899 <syscall>
  803a31:	83 c4 18             	add    $0x18,%esp
}
  803a34:	c9                   	leave  
  803a35:	c3                   	ret    

00803a36 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803a36:	55                   	push   %ebp
  803a37:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803a39:	6a 00                	push   $0x0
  803a3b:	6a 00                	push   $0x0
  803a3d:	6a 00                	push   $0x0
  803a3f:	6a 00                	push   $0x0
  803a41:	6a 00                	push   $0x0
  803a43:	6a 11                	push   $0x11
  803a45:	e8 4f fe ff ff       	call   803899 <syscall>
  803a4a:	83 c4 18             	add    $0x18,%esp
}
  803a4d:	90                   	nop
  803a4e:	c9                   	leave  
  803a4f:	c3                   	ret    

00803a50 <sys_cputc>:

void
sys_cputc(const char c)
{
  803a50:	55                   	push   %ebp
  803a51:	89 e5                	mov    %esp,%ebp
  803a53:	83 ec 04             	sub    $0x4,%esp
  803a56:	8b 45 08             	mov    0x8(%ebp),%eax
  803a59:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803a5c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a60:	6a 00                	push   $0x0
  803a62:	6a 00                	push   $0x0
  803a64:	6a 00                	push   $0x0
  803a66:	6a 00                	push   $0x0
  803a68:	50                   	push   %eax
  803a69:	6a 01                	push   $0x1
  803a6b:	e8 29 fe ff ff       	call   803899 <syscall>
  803a70:	83 c4 18             	add    $0x18,%esp
}
  803a73:	90                   	nop
  803a74:	c9                   	leave  
  803a75:	c3                   	ret    

00803a76 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803a76:	55                   	push   %ebp
  803a77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803a79:	6a 00                	push   $0x0
  803a7b:	6a 00                	push   $0x0
  803a7d:	6a 00                	push   $0x0
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 00                	push   $0x0
  803a83:	6a 14                	push   $0x14
  803a85:	e8 0f fe ff ff       	call   803899 <syscall>
  803a8a:	83 c4 18             	add    $0x18,%esp
}
  803a8d:	90                   	nop
  803a8e:	c9                   	leave  
  803a8f:	c3                   	ret    

00803a90 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803a90:	55                   	push   %ebp
  803a91:	89 e5                	mov    %esp,%ebp
  803a93:	83 ec 04             	sub    $0x4,%esp
  803a96:	8b 45 10             	mov    0x10(%ebp),%eax
  803a99:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803a9c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a9f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  803aa6:	6a 00                	push   $0x0
  803aa8:	51                   	push   %ecx
  803aa9:	52                   	push   %edx
  803aaa:	ff 75 0c             	pushl  0xc(%ebp)
  803aad:	50                   	push   %eax
  803aae:	6a 15                	push   $0x15
  803ab0:	e8 e4 fd ff ff       	call   803899 <syscall>
  803ab5:	83 c4 18             	add    $0x18,%esp
}
  803ab8:	c9                   	leave  
  803ab9:	c3                   	ret    

00803aba <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803aba:	55                   	push   %ebp
  803abb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803abd:	8b 55 10             	mov    0x10(%ebp),%edx
  803ac0:	8b 45 0c             	mov    0xc(%ebp),%eax
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	52                   	push   %edx
  803ac8:	50                   	push   %eax
  803ac9:	ff 75 08             	pushl  0x8(%ebp)
  803acc:	6a 16                	push   $0x16
  803ace:	e8 c6 fd ff ff       	call   803899 <syscall>
  803ad3:	83 c4 18             	add    $0x18,%esp
}
  803ad6:	c9                   	leave  
  803ad7:	c3                   	ret    

00803ad8 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803ad8:	55                   	push   %ebp
  803ad9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803adb:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ade:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae1:	6a 00                	push   $0x0
  803ae3:	6a 00                	push   $0x0
  803ae5:	6a 00                	push   $0x0
  803ae7:	52                   	push   %edx
  803ae8:	50                   	push   %eax
  803ae9:	6a 17                	push   $0x17
  803aeb:	e8 a9 fd ff ff       	call   803899 <syscall>
  803af0:	83 c4 18             	add    $0x18,%esp
}
  803af3:	c9                   	leave  
  803af4:	c3                   	ret    

00803af5 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803af5:	55                   	push   %ebp
  803af6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803af8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803afb:	8b 45 08             	mov    0x8(%ebp),%eax
  803afe:	6a 00                	push   $0x0
  803b00:	6a 00                	push   $0x0
  803b02:	6a 00                	push   $0x0
  803b04:	52                   	push   %edx
  803b05:	50                   	push   %eax
  803b06:	6a 18                	push   $0x18
  803b08:	e8 8c fd ff ff       	call   803899 <syscall>
  803b0d:	83 c4 18             	add    $0x18,%esp
}
  803b10:	c9                   	leave  
  803b11:	c3                   	ret    

00803b12 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803b12:	55                   	push   %ebp
  803b13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803b15:	8b 45 08             	mov    0x8(%ebp),%eax
  803b18:	6a 00                	push   $0x0
  803b1a:	ff 75 14             	pushl  0x14(%ebp)
  803b1d:	ff 75 10             	pushl  0x10(%ebp)
  803b20:	ff 75 0c             	pushl  0xc(%ebp)
  803b23:	50                   	push   %eax
  803b24:	6a 19                	push   $0x19
  803b26:	e8 6e fd ff ff       	call   803899 <syscall>
  803b2b:	83 c4 18             	add    $0x18,%esp
}
  803b2e:	c9                   	leave  
  803b2f:	c3                   	ret    

00803b30 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803b30:	55                   	push   %ebp
  803b31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803b33:	8b 45 08             	mov    0x8(%ebp),%eax
  803b36:	6a 00                	push   $0x0
  803b38:	6a 00                	push   $0x0
  803b3a:	6a 00                	push   $0x0
  803b3c:	6a 00                	push   $0x0
  803b3e:	50                   	push   %eax
  803b3f:	6a 1a                	push   $0x1a
  803b41:	e8 53 fd ff ff       	call   803899 <syscall>
  803b46:	83 c4 18             	add    $0x18,%esp
}
  803b49:	90                   	nop
  803b4a:	c9                   	leave  
  803b4b:	c3                   	ret    

00803b4c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803b4c:	55                   	push   %ebp
  803b4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  803b52:	6a 00                	push   $0x0
  803b54:	6a 00                	push   $0x0
  803b56:	6a 00                	push   $0x0
  803b58:	6a 00                	push   $0x0
  803b5a:	50                   	push   %eax
  803b5b:	6a 1b                	push   $0x1b
  803b5d:	e8 37 fd ff ff       	call   803899 <syscall>
  803b62:	83 c4 18             	add    $0x18,%esp
}
  803b65:	c9                   	leave  
  803b66:	c3                   	ret    

00803b67 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803b67:	55                   	push   %ebp
  803b68:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803b6a:	6a 00                	push   $0x0
  803b6c:	6a 00                	push   $0x0
  803b6e:	6a 00                	push   $0x0
  803b70:	6a 00                	push   $0x0
  803b72:	6a 00                	push   $0x0
  803b74:	6a 05                	push   $0x5
  803b76:	e8 1e fd ff ff       	call   803899 <syscall>
  803b7b:	83 c4 18             	add    $0x18,%esp
}
  803b7e:	c9                   	leave  
  803b7f:	c3                   	ret    

00803b80 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803b80:	55                   	push   %ebp
  803b81:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803b83:	6a 00                	push   $0x0
  803b85:	6a 00                	push   $0x0
  803b87:	6a 00                	push   $0x0
  803b89:	6a 00                	push   $0x0
  803b8b:	6a 00                	push   $0x0
  803b8d:	6a 06                	push   $0x6
  803b8f:	e8 05 fd ff ff       	call   803899 <syscall>
  803b94:	83 c4 18             	add    $0x18,%esp
}
  803b97:	c9                   	leave  
  803b98:	c3                   	ret    

00803b99 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803b99:	55                   	push   %ebp
  803b9a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803b9c:	6a 00                	push   $0x0
  803b9e:	6a 00                	push   $0x0
  803ba0:	6a 00                	push   $0x0
  803ba2:	6a 00                	push   $0x0
  803ba4:	6a 00                	push   $0x0
  803ba6:	6a 07                	push   $0x7
  803ba8:	e8 ec fc ff ff       	call   803899 <syscall>
  803bad:	83 c4 18             	add    $0x18,%esp
}
  803bb0:	c9                   	leave  
  803bb1:	c3                   	ret    

00803bb2 <sys_exit_env>:


void sys_exit_env(void)
{
  803bb2:	55                   	push   %ebp
  803bb3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803bb5:	6a 00                	push   $0x0
  803bb7:	6a 00                	push   $0x0
  803bb9:	6a 00                	push   $0x0
  803bbb:	6a 00                	push   $0x0
  803bbd:	6a 00                	push   $0x0
  803bbf:	6a 1c                	push   $0x1c
  803bc1:	e8 d3 fc ff ff       	call   803899 <syscall>
  803bc6:	83 c4 18             	add    $0x18,%esp
}
  803bc9:	90                   	nop
  803bca:	c9                   	leave  
  803bcb:	c3                   	ret    

00803bcc <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803bcc:	55                   	push   %ebp
  803bcd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803bcf:	6a 00                	push   $0x0
  803bd1:	6a 00                	push   $0x0
  803bd3:	ff 75 10             	pushl  0x10(%ebp)
  803bd6:	ff 75 0c             	pushl  0xc(%ebp)
  803bd9:	ff 75 08             	pushl  0x8(%ebp)
  803bdc:	6a 13                	push   $0x13
  803bde:	e8 b6 fc ff ff       	call   803899 <syscall>
  803be3:	83 c4 18             	add    $0x18,%esp
	return ;
  803be6:	90                   	nop
}
  803be7:	c9                   	leave  
  803be8:	c3                   	ret    

00803be9 <sys_rcr2>:
uint32 sys_rcr2()
{
  803be9:	55                   	push   %ebp
  803bea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803bec:	6a 00                	push   $0x0
  803bee:	6a 00                	push   $0x0
  803bf0:	6a 00                	push   $0x0
  803bf2:	6a 00                	push   $0x0
  803bf4:	6a 00                	push   $0x0
  803bf6:	6a 1e                	push   $0x1e
  803bf8:	e8 9c fc ff ff       	call   803899 <syscall>
  803bfd:	83 c4 18             	add    $0x18,%esp
}
  803c00:	c9                   	leave  
  803c01:	c3                   	ret    

00803c02 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803c02:	55                   	push   %ebp
  803c03:	89 e5                	mov    %esp,%ebp
  803c05:	83 ec 04             	sub    $0x4,%esp
  803c08:	8b 45 08             	mov    0x8(%ebp),%eax
  803c0b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803c0e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803c12:	6a 00                	push   $0x0
  803c14:	6a 00                	push   $0x0
  803c16:	6a 00                	push   $0x0
  803c18:	6a 00                	push   $0x0
  803c1a:	50                   	push   %eax
  803c1b:	6a 1f                	push   $0x1f
  803c1d:	e8 77 fc ff ff       	call   803899 <syscall>
  803c22:	83 c4 18             	add    $0x18,%esp
	return ;
  803c25:	90                   	nop
}
  803c26:	c9                   	leave  
  803c27:	c3                   	ret    

00803c28 <rsttst>:
void rsttst()
{
  803c28:	55                   	push   %ebp
  803c29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803c2b:	6a 00                	push   $0x0
  803c2d:	6a 00                	push   $0x0
  803c2f:	6a 00                	push   $0x0
  803c31:	6a 00                	push   $0x0
  803c33:	6a 00                	push   $0x0
  803c35:	6a 21                	push   $0x21
  803c37:	e8 5d fc ff ff       	call   803899 <syscall>
  803c3c:	83 c4 18             	add    $0x18,%esp
	return ;
  803c3f:	90                   	nop
}
  803c40:	c9                   	leave  
  803c41:	c3                   	ret    

00803c42 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803c42:	55                   	push   %ebp
  803c43:	89 e5                	mov    %esp,%ebp
  803c45:	83 ec 04             	sub    $0x4,%esp
  803c48:	8b 45 14             	mov    0x14(%ebp),%eax
  803c4b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803c4e:	8b 55 18             	mov    0x18(%ebp),%edx
  803c51:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803c55:	52                   	push   %edx
  803c56:	50                   	push   %eax
  803c57:	ff 75 10             	pushl  0x10(%ebp)
  803c5a:	ff 75 0c             	pushl  0xc(%ebp)
  803c5d:	ff 75 08             	pushl  0x8(%ebp)
  803c60:	6a 20                	push   $0x20
  803c62:	e8 32 fc ff ff       	call   803899 <syscall>
  803c67:	83 c4 18             	add    $0x18,%esp
	return ;
  803c6a:	90                   	nop
}
  803c6b:	c9                   	leave  
  803c6c:	c3                   	ret    

00803c6d <chktst>:
void chktst(uint32 n)
{
  803c6d:	55                   	push   %ebp
  803c6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803c70:	6a 00                	push   $0x0
  803c72:	6a 00                	push   $0x0
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	ff 75 08             	pushl  0x8(%ebp)
  803c7b:	6a 22                	push   $0x22
  803c7d:	e8 17 fc ff ff       	call   803899 <syscall>
  803c82:	83 c4 18             	add    $0x18,%esp
	return ;
  803c85:	90                   	nop
}
  803c86:	c9                   	leave  
  803c87:	c3                   	ret    

00803c88 <inctst>:

void inctst()
{
  803c88:	55                   	push   %ebp
  803c89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803c8b:	6a 00                	push   $0x0
  803c8d:	6a 00                	push   $0x0
  803c8f:	6a 00                	push   $0x0
  803c91:	6a 00                	push   $0x0
  803c93:	6a 00                	push   $0x0
  803c95:	6a 23                	push   $0x23
  803c97:	e8 fd fb ff ff       	call   803899 <syscall>
  803c9c:	83 c4 18             	add    $0x18,%esp
	return ;
  803c9f:	90                   	nop
}
  803ca0:	c9                   	leave  
  803ca1:	c3                   	ret    

00803ca2 <gettst>:
uint32 gettst()
{
  803ca2:	55                   	push   %ebp
  803ca3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803ca5:	6a 00                	push   $0x0
  803ca7:	6a 00                	push   $0x0
  803ca9:	6a 00                	push   $0x0
  803cab:	6a 00                	push   $0x0
  803cad:	6a 00                	push   $0x0
  803caf:	6a 24                	push   $0x24
  803cb1:	e8 e3 fb ff ff       	call   803899 <syscall>
  803cb6:	83 c4 18             	add    $0x18,%esp
}
  803cb9:	c9                   	leave  
  803cba:	c3                   	ret    

00803cbb <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803cbb:	55                   	push   %ebp
  803cbc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803cbe:	6a 00                	push   $0x0
  803cc0:	6a 00                	push   $0x0
  803cc2:	6a 00                	push   $0x0
  803cc4:	6a 00                	push   $0x0
  803cc6:	6a 00                	push   $0x0
  803cc8:	6a 25                	push   $0x25
  803cca:	e8 ca fb ff ff       	call   803899 <syscall>
  803ccf:	83 c4 18             	add    $0x18,%esp
  803cd2:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803cd7:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803cdc:	c9                   	leave  
  803cdd:	c3                   	ret    

00803cde <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803cde:	55                   	push   %ebp
  803cdf:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  803ce4:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803ce9:	6a 00                	push   $0x0
  803ceb:	6a 00                	push   $0x0
  803ced:	6a 00                	push   $0x0
  803cef:	6a 00                	push   $0x0
  803cf1:	ff 75 08             	pushl  0x8(%ebp)
  803cf4:	6a 26                	push   $0x26
  803cf6:	e8 9e fb ff ff       	call   803899 <syscall>
  803cfb:	83 c4 18             	add    $0x18,%esp
	return ;
  803cfe:	90                   	nop
}
  803cff:	c9                   	leave  
  803d00:	c3                   	ret    

00803d01 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803d01:	55                   	push   %ebp
  803d02:	89 e5                	mov    %esp,%ebp
  803d04:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803d05:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803d08:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803d0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  803d11:	6a 00                	push   $0x0
  803d13:	53                   	push   %ebx
  803d14:	51                   	push   %ecx
  803d15:	52                   	push   %edx
  803d16:	50                   	push   %eax
  803d17:	6a 27                	push   $0x27
  803d19:	e8 7b fb ff ff       	call   803899 <syscall>
  803d1e:	83 c4 18             	add    $0x18,%esp
}
  803d21:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803d24:	c9                   	leave  
  803d25:	c3                   	ret    

00803d26 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803d26:	55                   	push   %ebp
  803d27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803d29:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  803d2f:	6a 00                	push   $0x0
  803d31:	6a 00                	push   $0x0
  803d33:	6a 00                	push   $0x0
  803d35:	52                   	push   %edx
  803d36:	50                   	push   %eax
  803d37:	6a 28                	push   $0x28
  803d39:	e8 5b fb ff ff       	call   803899 <syscall>
  803d3e:	83 c4 18             	add    $0x18,%esp
}
  803d41:	c9                   	leave  
  803d42:	c3                   	ret    

00803d43 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803d43:	55                   	push   %ebp
  803d44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803d46:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803d49:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  803d4f:	6a 00                	push   $0x0
  803d51:	51                   	push   %ecx
  803d52:	ff 75 10             	pushl  0x10(%ebp)
  803d55:	52                   	push   %edx
  803d56:	50                   	push   %eax
  803d57:	6a 29                	push   $0x29
  803d59:	e8 3b fb ff ff       	call   803899 <syscall>
  803d5e:	83 c4 18             	add    $0x18,%esp
}
  803d61:	c9                   	leave  
  803d62:	c3                   	ret    

00803d63 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803d63:	55                   	push   %ebp
  803d64:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803d66:	6a 00                	push   $0x0
  803d68:	6a 00                	push   $0x0
  803d6a:	ff 75 10             	pushl  0x10(%ebp)
  803d6d:	ff 75 0c             	pushl  0xc(%ebp)
  803d70:	ff 75 08             	pushl  0x8(%ebp)
  803d73:	6a 12                	push   $0x12
  803d75:	e8 1f fb ff ff       	call   803899 <syscall>
  803d7a:	83 c4 18             	add    $0x18,%esp
	return ;
  803d7d:	90                   	nop
}
  803d7e:	c9                   	leave  
  803d7f:	c3                   	ret    

00803d80 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803d80:	55                   	push   %ebp
  803d81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803d83:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d86:	8b 45 08             	mov    0x8(%ebp),%eax
  803d89:	6a 00                	push   $0x0
  803d8b:	6a 00                	push   $0x0
  803d8d:	6a 00                	push   $0x0
  803d8f:	52                   	push   %edx
  803d90:	50                   	push   %eax
  803d91:	6a 2a                	push   $0x2a
  803d93:	e8 01 fb ff ff       	call   803899 <syscall>
  803d98:	83 c4 18             	add    $0x18,%esp
	return;
  803d9b:	90                   	nop
}
  803d9c:	c9                   	leave  
  803d9d:	c3                   	ret    

00803d9e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803d9e:	55                   	push   %ebp
  803d9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803da1:	6a 00                	push   $0x0
  803da3:	6a 00                	push   $0x0
  803da5:	6a 00                	push   $0x0
  803da7:	6a 00                	push   $0x0
  803da9:	6a 00                	push   $0x0
  803dab:	6a 2b                	push   $0x2b
  803dad:	e8 e7 fa ff ff       	call   803899 <syscall>
  803db2:	83 c4 18             	add    $0x18,%esp
}
  803db5:	c9                   	leave  
  803db6:	c3                   	ret    

00803db7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803db7:	55                   	push   %ebp
  803db8:	89 e5                	mov    %esp,%ebp
  803dba:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803dbd:	83 ec 04             	sub    $0x4,%esp
  803dc0:	68 98 5b 80 00       	push   $0x805b98
  803dc5:	68 0a 01 00 00       	push   $0x10a
  803dca:	68 a8 5b 80 00       	push   $0x805ba8
  803dcf:	e8 39 e1 ff ff       	call   801f0d <_panic>

00803dd4 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803dd4:	55                   	push   %ebp
  803dd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803dd7:	6a 00                	push   $0x0
  803dd9:	6a 00                	push   $0x0
  803ddb:	6a 00                	push   $0x0
  803ddd:	ff 75 0c             	pushl  0xc(%ebp)
  803de0:	ff 75 08             	pushl  0x8(%ebp)
  803de3:	6a 33                	push   $0x33
  803de5:	e8 af fa ff ff       	call   803899 <syscall>
  803dea:	83 c4 18             	add    $0x18,%esp
	return;
  803ded:	90                   	nop
}
  803dee:	c9                   	leave  
  803def:	c3                   	ret    

00803df0 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803df0:	55                   	push   %ebp
  803df1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803df3:	6a 00                	push   $0x0
  803df5:	6a 00                	push   $0x0
  803df7:	6a 00                	push   $0x0
  803df9:	ff 75 0c             	pushl  0xc(%ebp)
  803dfc:	ff 75 08             	pushl  0x8(%ebp)
  803dff:	6a 34                	push   $0x34
  803e01:	e8 93 fa ff ff       	call   803899 <syscall>
  803e06:	83 c4 18             	add    $0x18,%esp
	return ;
  803e09:	90                   	nop
}
  803e0a:	c9                   	leave  
  803e0b:	c3                   	ret    

00803e0c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803e0c:	55                   	push   %ebp
  803e0d:	89 e5                	mov    %esp,%ebp
  803e0f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e12:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803e19:	eb 36                	jmp    803e51 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803e1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e1e:	c1 e0 04             	shl    $0x4,%eax
  803e21:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e26:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803e2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e2f:	c1 e0 04             	shl    $0x4,%eax
  803e32:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803e37:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803e3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e40:	c1 e0 04             	shl    $0x4,%eax
  803e43:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e48:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e4e:	ff 45 fc             	incl   -0x4(%ebp)
  803e51:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803e55:	7e c4                	jle    803e1b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803e57:	90                   	nop
  803e58:	c9                   	leave  
  803e59:	c3                   	ret    

00803e5a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803e5a:	55                   	push   %ebp
  803e5b:	89 e5                	mov    %esp,%ebp
  803e5d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e60:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803e67:	eb 24                	jmp    803e8d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803e69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e6c:	c1 e0 04             	shl    $0x4,%eax
  803e6f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e74:	8b 00                	mov    (%eax),%eax
  803e76:	83 ec 04             	sub    $0x4,%esp
  803e79:	50                   	push   %eax
  803e7a:	ff 75 f4             	pushl  -0xc(%ebp)
  803e7d:	68 b8 5b 80 00       	push   $0x805bb8
  803e82:	e8 54 e3 ff ff       	call   8021db <cprintf>
  803e87:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e8a:	ff 45 f4             	incl   -0xc(%ebp)
  803e8d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803e91:	7e d6                	jle    803e69 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803e93:	90                   	nop
  803e94:	c9                   	leave  
  803e95:	c3                   	ret    

00803e96 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803e96:	55                   	push   %ebp
  803e97:	89 e5                	mov    %esp,%ebp
  803e99:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  803e9f:	83 e8 0a             	sub    $0xa,%eax
  803ea2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803ea5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ea8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803eab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803eae:	8a 00                	mov    (%eax),%al
  803eb0:	0f b6 c0             	movzbl %al,%eax
  803eb3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803eb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803eb9:	ba 01 00 00 00       	mov    $0x1,%edx
  803ebe:	88 c1                	mov    %al,%cl
  803ec0:	d3 e2                	shl    %cl,%edx
  803ec2:	89 d0                	mov    %edx,%eax

}
  803ec4:	c9                   	leave  
  803ec5:	c3                   	ret    

00803ec6 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ec6:	55                   	push   %ebp
  803ec7:	89 e5                	mov    %esp,%ebp
  803ec9:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803ecc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803ed0:	75 0a                	jne    803edc <alloc_block+0x16>
  803ed2:	b8 00 00 00 00       	mov    $0x0,%eax
  803ed7:	e9 9e 04 00 00       	jmp    80437a <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803edc:	8b 45 08             	mov    0x8(%ebp),%eax
  803edf:	83 c0 0a             	add    $0xa,%eax
  803ee2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ee5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803eec:	eb 1e                	jmp    803f0c <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803eee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ef1:	ba 01 00 00 00       	mov    $0x1,%edx
  803ef6:	88 c1                	mov    %al,%cl
  803ef8:	d3 e2                	shl    %cl,%edx
  803efa:	89 d0                	mov    %edx,%eax
  803efc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803eff:	72 08                	jb     803f09 <alloc_block+0x43>
			level=i;
  803f01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f04:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803f07:	eb 09                	jmp    803f12 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803f09:	ff 45 f0             	incl   -0x10(%ebp)
  803f0c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803f10:	7e dc                	jle    803eee <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803f12:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803f19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f1c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803f1f:	eb 23                	jmp    803f44 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803f21:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f24:	c1 e0 04             	shl    $0x4,%eax
  803f27:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f2c:	8b 00                	mov    (%eax),%eax
  803f2e:	85 c0                	test   %eax,%eax
  803f30:	74 0f                	je     803f41 <alloc_block+0x7b>
			found = 1;
  803f32:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803f39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f3c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803f3f:	eb 09                	jmp    803f4a <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803f41:	ff 45 e4             	incl   -0x1c(%ebp)
  803f44:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803f48:	7e d7                	jle    803f21 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803f4a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803f4e:	0f 85 4e 03 00 00    	jne    8042a2 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803f54:	e8 f7 f2 ff ff       	call   803250 <create_buddy_space>
  803f59:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803f5c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803f60:	75 0a                	jne    803f6c <alloc_block+0xa6>
  803f62:	b8 00 00 00 00       	mov    $0x0,%eax
  803f67:	e9 0e 04 00 00       	jmp    80437a <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803f6c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f6f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803f72:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f75:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803f78:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803f7b:	05 00 08 00 00       	add    $0x800,%eax
  803f80:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803f83:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803f86:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803f89:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f8c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803f90:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f93:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803f96:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f99:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803f9d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fa0:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803fa3:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803fa7:	75 14                	jne    803fbd <alloc_block+0xf7>
  803fa9:	83 ec 04             	sub    $0x4,%esp
  803fac:	68 c8 5b 80 00       	push   $0x805bc8
  803fb1:	6a 5a                	push   $0x5a
  803fb3:	68 eb 5b 80 00       	push   $0x805beb
  803fb8:	e8 50 df ff ff       	call   801f0d <_panic>
  803fbd:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803fc3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fc6:	89 50 02             	mov    %edx,0x2(%eax)
  803fc9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fcc:	8b 40 02             	mov    0x2(%eax),%eax
  803fcf:	85 c0                	test   %eax,%eax
  803fd1:	74 0d                	je     803fe0 <alloc_block+0x11a>
  803fd3:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803fd8:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803fdb:	89 50 06             	mov    %edx,0x6(%eax)
  803fde:	eb 08                	jmp    803fe8 <alloc_block+0x122>
  803fe0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fe3:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803fe8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803feb:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803ff0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ff3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ffa:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803fff:	40                   	inc    %eax
  804000:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  804005:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804009:	75 14                	jne    80401f <alloc_block+0x159>
  80400b:	83 ec 04             	sub    $0x4,%esp
  80400e:	68 c8 5b 80 00       	push   $0x805bc8
  804013:	6a 5b                	push   $0x5b
  804015:	68 eb 5b 80 00       	push   $0x805beb
  80401a:	e8 ee de ff ff       	call   801f0d <_panic>
  80401f:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  804025:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804028:	89 50 02             	mov    %edx,0x2(%eax)
  80402b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80402e:	8b 40 02             	mov    0x2(%eax),%eax
  804031:	85 c0                	test   %eax,%eax
  804033:	74 0d                	je     804042 <alloc_block+0x17c>
  804035:	a1 90 63 b4 00       	mov    0xb46390,%eax
  80403a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80403d:	89 50 06             	mov    %edx,0x6(%eax)
  804040:	eb 08                	jmp    80404a <alloc_block+0x184>
  804042:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804045:	a3 94 63 b4 00       	mov    %eax,0xb46394
  80404a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80404d:	a3 90 63 b4 00       	mov    %eax,0xb46390
  804052:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804055:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80405c:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  804061:	40                   	inc    %eax
  804062:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  804067:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80406e:	e9 2f 02 00 00       	jmp    8042a2 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804073:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804076:	c1 e0 04             	shl    $0x4,%eax
  804079:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80407e:	8b 00                	mov    (%eax),%eax
  804080:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804083:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804087:	75 14                	jne    80409d <alloc_block+0x1d7>
  804089:	83 ec 04             	sub    $0x4,%esp
  80408c:	68 03 5c 80 00       	push   $0x805c03
  804091:	6a 62                	push   $0x62
  804093:	68 eb 5b 80 00       	push   $0x805beb
  804098:	e8 70 de ff ff       	call   801f0d <_panic>
  80409d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040a0:	8b 40 02             	mov    0x2(%eax),%eax
  8040a3:	85 c0                	test   %eax,%eax
  8040a5:	74 11                	je     8040b8 <alloc_block+0x1f2>
  8040a7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040aa:	8b 40 02             	mov    0x2(%eax),%eax
  8040ad:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8040b0:	8b 52 06             	mov    0x6(%edx),%edx
  8040b3:	89 50 06             	mov    %edx,0x6(%eax)
  8040b6:	eb 14                	jmp    8040cc <alloc_block+0x206>
  8040b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040bb:	8b 40 06             	mov    0x6(%eax),%eax
  8040be:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8040c1:	c1 e2 04             	shl    $0x4,%edx
  8040c4:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8040ca:	89 02                	mov    %eax,(%edx)
  8040cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040cf:	8b 40 06             	mov    0x6(%eax),%eax
  8040d2:	85 c0                	test   %eax,%eax
  8040d4:	74 11                	je     8040e7 <alloc_block+0x221>
  8040d6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040d9:	8b 40 06             	mov    0x6(%eax),%eax
  8040dc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8040df:	8b 52 02             	mov    0x2(%edx),%edx
  8040e2:	89 50 02             	mov    %edx,0x2(%eax)
  8040e5:	eb 14                	jmp    8040fb <alloc_block+0x235>
  8040e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040ea:	8b 40 02             	mov    0x2(%eax),%eax
  8040ed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8040f0:	c1 e2 04             	shl    $0x4,%edx
  8040f3:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8040f9:	89 02                	mov    %eax,(%edx)
  8040fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040fe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804105:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804108:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80410f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804112:	c1 e0 04             	shl    $0x4,%eax
  804115:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80411a:	8b 00                	mov    (%eax),%eax
  80411c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80411f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804122:	c1 e0 04             	shl    $0x4,%eax
  804125:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80412a:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80412c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80412f:	48                   	dec    %eax
  804130:	ba 01 00 00 00       	mov    $0x1,%edx
  804135:	88 c1                	mov    %al,%cl
  804137:	d3 e2                	shl    %cl,%edx
  804139:	89 d0                	mov    %edx,%eax
  80413b:	89 c2                	mov    %eax,%edx
  80413d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804140:	31 d0                	xor    %edx,%eax
  804142:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  804145:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804148:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80414b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80414e:	8d 50 ff             	lea    -0x1(%eax),%edx
  804151:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804154:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804156:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804159:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80415d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804160:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804164:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804167:	8d 50 ff             	lea    -0x1(%eax),%edx
  80416a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80416d:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80416f:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804173:	75 14                	jne    804189 <alloc_block+0x2c3>
  804175:	83 ec 04             	sub    $0x4,%esp
  804178:	68 c8 5b 80 00       	push   $0x805bc8
  80417d:	6a 69                	push   $0x69
  80417f:	68 eb 5b 80 00       	push   $0x805beb
  804184:	e8 84 dd ff ff       	call   801f0d <_panic>
  804189:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80418c:	48                   	dec    %eax
  80418d:	c1 e0 04             	shl    $0x4,%eax
  804190:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804195:	8b 10                	mov    (%eax),%edx
  804197:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80419a:	89 50 02             	mov    %edx,0x2(%eax)
  80419d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041a0:	8b 40 02             	mov    0x2(%eax),%eax
  8041a3:	85 c0                	test   %eax,%eax
  8041a5:	74 16                	je     8041bd <alloc_block+0x2f7>
  8041a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041aa:	48                   	dec    %eax
  8041ab:	c1 e0 04             	shl    $0x4,%eax
  8041ae:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041b3:	8b 00                	mov    (%eax),%eax
  8041b5:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8041b8:	89 50 06             	mov    %edx,0x6(%eax)
  8041bb:	eb 12                	jmp    8041cf <alloc_block+0x309>
  8041bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041c0:	48                   	dec    %eax
  8041c1:	c1 e0 04             	shl    $0x4,%eax
  8041c4:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8041ca:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041cd:	89 02                	mov    %eax,(%edx)
  8041cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041d2:	48                   	dec    %eax
  8041d3:	c1 e0 04             	shl    $0x4,%eax
  8041d6:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  8041dc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041df:	89 02                	mov    %eax,(%edx)
  8041e1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041e4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ee:	48                   	dec    %eax
  8041ef:	89 c2                	mov    %eax,%edx
  8041f1:	c1 e2 04             	shl    $0x4,%edx
  8041f4:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8041fa:	8b 12                	mov    (%edx),%edx
  8041fc:	42                   	inc    %edx
  8041fd:	c1 e0 04             	shl    $0x4,%eax
  804200:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804205:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804207:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80420b:	75 14                	jne    804221 <alloc_block+0x35b>
  80420d:	83 ec 04             	sub    $0x4,%esp
  804210:	68 c8 5b 80 00       	push   $0x805bc8
  804215:	6a 6a                	push   $0x6a
  804217:	68 eb 5b 80 00       	push   $0x805beb
  80421c:	e8 ec dc ff ff       	call   801f0d <_panic>
  804221:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804224:	48                   	dec    %eax
  804225:	c1 e0 04             	shl    $0x4,%eax
  804228:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80422d:	8b 10                	mov    (%eax),%edx
  80422f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804232:	89 50 02             	mov    %edx,0x2(%eax)
  804235:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804238:	8b 40 02             	mov    0x2(%eax),%eax
  80423b:	85 c0                	test   %eax,%eax
  80423d:	74 16                	je     804255 <alloc_block+0x38f>
  80423f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804242:	48                   	dec    %eax
  804243:	c1 e0 04             	shl    $0x4,%eax
  804246:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80424b:	8b 00                	mov    (%eax),%eax
  80424d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804250:	89 50 06             	mov    %edx,0x6(%eax)
  804253:	eb 12                	jmp    804267 <alloc_block+0x3a1>
  804255:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804258:	48                   	dec    %eax
  804259:	c1 e0 04             	shl    $0x4,%eax
  80425c:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804262:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804265:	89 02                	mov    %eax,(%edx)
  804267:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80426a:	48                   	dec    %eax
  80426b:	c1 e0 04             	shl    $0x4,%eax
  80426e:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804274:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804277:	89 02                	mov    %eax,(%edx)
  804279:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80427c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804283:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804286:	48                   	dec    %eax
  804287:	89 c2                	mov    %eax,%edx
  804289:	c1 e2 04             	shl    $0x4,%edx
  80428c:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804292:	8b 12                	mov    (%edx),%edx
  804294:	42                   	inc    %edx
  804295:	c1 e0 04             	shl    $0x4,%eax
  804298:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80429d:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80429f:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8042a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042a8:	0f 87 c5 fd ff ff    	ja     804073 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8042ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042b1:	c1 e0 04             	shl    $0x4,%eax
  8042b4:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8042b9:	8b 00                	mov    (%eax),%eax
  8042bb:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8042be:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8042c2:	75 14                	jne    8042d8 <alloc_block+0x412>
  8042c4:	83 ec 04             	sub    $0x4,%esp
  8042c7:	68 03 5c 80 00       	push   $0x805c03
  8042cc:	6a 6e                	push   $0x6e
  8042ce:	68 eb 5b 80 00       	push   $0x805beb
  8042d3:	e8 35 dc ff ff       	call   801f0d <_panic>
  8042d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042db:	8b 40 02             	mov    0x2(%eax),%eax
  8042de:	85 c0                	test   %eax,%eax
  8042e0:	74 11                	je     8042f3 <alloc_block+0x42d>
  8042e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042e5:	8b 40 02             	mov    0x2(%eax),%eax
  8042e8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8042eb:	8b 52 06             	mov    0x6(%edx),%edx
  8042ee:	89 50 06             	mov    %edx,0x6(%eax)
  8042f1:	eb 14                	jmp    804307 <alloc_block+0x441>
  8042f3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042f6:	8b 40 06             	mov    0x6(%eax),%eax
  8042f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8042fc:	c1 e2 04             	shl    $0x4,%edx
  8042ff:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804305:	89 02                	mov    %eax,(%edx)
  804307:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80430a:	8b 40 06             	mov    0x6(%eax),%eax
  80430d:	85 c0                	test   %eax,%eax
  80430f:	74 11                	je     804322 <alloc_block+0x45c>
  804311:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804314:	8b 40 06             	mov    0x6(%eax),%eax
  804317:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80431a:	8b 52 02             	mov    0x2(%edx),%edx
  80431d:	89 50 02             	mov    %edx,0x2(%eax)
  804320:	eb 14                	jmp    804336 <alloc_block+0x470>
  804322:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804325:	8b 40 02             	mov    0x2(%eax),%eax
  804328:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80432b:	c1 e2 04             	shl    $0x4,%edx
  80432e:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804334:	89 02                	mov    %eax,(%edx)
  804336:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804339:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804340:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804343:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80434a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80434d:	c1 e0 04             	shl    $0x4,%eax
  804350:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804355:	8b 00                	mov    (%eax),%eax
  804357:	8d 50 ff             	lea    -0x1(%eax),%edx
  80435a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80435d:	c1 e0 04             	shl    $0x4,%eax
  804360:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804365:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804367:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80436a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80436e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804371:	83 c0 0a             	add    $0xa,%eax
  804374:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804377:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80437a:	c9                   	leave  
  80437b:	c3                   	ret    

0080437c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80437c:	55                   	push   %ebp
  80437d:	89 e5                	mov    %esp,%ebp
  80437f:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804382:	8b 45 08             	mov    0x8(%ebp),%eax
  804385:	83 e8 0a             	sub    $0xa,%eax
  804388:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80438b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80438e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804391:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804394:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804398:	e9 1a 01 00 00       	jmp    8044b7 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80439d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043a0:	83 c0 0a             	add    $0xa,%eax
  8043a3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8043a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8043a9:	e8 e8 fa ff ff       	call   803e96 <get_block_size>
  8043ae:	83 c4 04             	add    $0x4,%esp
  8043b1:	33 45 f4             	xor    -0xc(%ebp),%eax
  8043b4:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8043b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8043bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043c0:	8a 40 01             	mov    0x1(%eax),%al
  8043c3:	3c 01                	cmp    $0x1,%al
  8043c5:	0f 85 f9 00 00 00    	jne    8044c4 <free_block+0x148>
  8043cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043ce:	8a 10                	mov    (%eax),%dl
  8043d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043d3:	8a 00                	mov    (%eax),%al
  8043d5:	38 c2                	cmp    %al,%dl
  8043d7:	0f 85 e7 00 00 00    	jne    8044c4 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8043dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043e0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8043e3:	73 06                	jae    8043eb <free_block+0x6f>
  8043e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8043eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8043ef:	75 17                	jne    804408 <free_block+0x8c>
  8043f1:	83 ec 04             	sub    $0x4,%esp
  8043f4:	68 03 5c 80 00       	push   $0x805c03
  8043f9:	68 83 00 00 00       	push   $0x83
  8043fe:	68 eb 5b 80 00       	push   $0x805beb
  804403:	e8 05 db ff ff       	call   801f0d <_panic>
  804408:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80440b:	8b 40 02             	mov    0x2(%eax),%eax
  80440e:	85 c0                	test   %eax,%eax
  804410:	74 11                	je     804423 <free_block+0xa7>
  804412:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804415:	8b 40 02             	mov    0x2(%eax),%eax
  804418:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80441b:	8b 52 06             	mov    0x6(%edx),%edx
  80441e:	89 50 06             	mov    %edx,0x6(%eax)
  804421:	eb 19                	jmp    80443c <free_block+0xc0>
  804423:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804426:	8a 00                	mov    (%eax),%al
  804428:	0f b6 d0             	movzbl %al,%edx
  80442b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80442e:	8b 40 06             	mov    0x6(%eax),%eax
  804431:	c1 e2 04             	shl    $0x4,%edx
  804434:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  80443a:	89 02                	mov    %eax,(%edx)
  80443c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80443f:	8b 40 06             	mov    0x6(%eax),%eax
  804442:	85 c0                	test   %eax,%eax
  804444:	74 11                	je     804457 <free_block+0xdb>
  804446:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804449:	8b 40 06             	mov    0x6(%eax),%eax
  80444c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80444f:	8b 52 02             	mov    0x2(%edx),%edx
  804452:	89 50 02             	mov    %edx,0x2(%eax)
  804455:	eb 19                	jmp    804470 <free_block+0xf4>
  804457:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80445a:	8a 00                	mov    (%eax),%al
  80445c:	0f b6 d0             	movzbl %al,%edx
  80445f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804462:	8b 40 02             	mov    0x2(%eax),%eax
  804465:	c1 e2 04             	shl    $0x4,%edx
  804468:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80446e:	89 02                	mov    %eax,(%edx)
  804470:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804473:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80447a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80447d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804484:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804487:	8a 00                	mov    (%eax),%al
  804489:	0f b6 c0             	movzbl %al,%eax
  80448c:	89 c2                	mov    %eax,%edx
  80448e:	c1 e2 04             	shl    $0x4,%edx
  804491:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804497:	8b 12                	mov    (%edx),%edx
  804499:	4a                   	dec    %edx
  80449a:	c1 e0 04             	shl    $0x4,%eax
  80449d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8044a2:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8044a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8044aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044ad:	8a 00                	mov    (%eax),%al
  8044af:	8d 50 01             	lea    0x1(%eax),%edx
  8044b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044b5:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8044b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044ba:	8a 00                	mov    (%eax),%al
  8044bc:	3c 0b                	cmp    $0xb,%al
  8044be:	0f 86 d9 fe ff ff    	jbe    80439d <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8044c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044c7:	8a 00                	mov    (%eax),%al
  8044c9:	3c 0b                	cmp    $0xb,%al
  8044cb:	76 1c                	jbe    8044e9 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8044cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044d0:	83 c0 0a             	add    $0xa,%eax
  8044d3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8044d6:	83 ec 0c             	sub    $0xc,%esp
  8044d9:	ff 75 e0             	pushl  -0x20(%ebp)
  8044dc:	e8 b9 ed ff ff       	call   80329a <delete_buddy_space>
  8044e1:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8044e4:	e9 af 00 00 00       	jmp    804598 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8044e9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8044ed:	75 17                	jne    804506 <free_block+0x18a>
  8044ef:	83 ec 04             	sub    $0x4,%esp
  8044f2:	68 c8 5b 80 00       	push   $0x805bc8
  8044f7:	68 8d 00 00 00       	push   $0x8d
  8044fc:	68 eb 5b 80 00       	push   $0x805beb
  804501:	e8 07 da ff ff       	call   801f0d <_panic>
  804506:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804509:	8a 00                	mov    (%eax),%al
  80450b:	0f b6 c0             	movzbl %al,%eax
  80450e:	c1 e0 04             	shl    $0x4,%eax
  804511:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804516:	8b 10                	mov    (%eax),%edx
  804518:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80451b:	89 50 02             	mov    %edx,0x2(%eax)
  80451e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804521:	8b 40 02             	mov    0x2(%eax),%eax
  804524:	85 c0                	test   %eax,%eax
  804526:	74 1a                	je     804542 <free_block+0x1c6>
  804528:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80452b:	8a 00                	mov    (%eax),%al
  80452d:	0f b6 c0             	movzbl %al,%eax
  804530:	c1 e0 04             	shl    $0x4,%eax
  804533:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804538:	8b 00                	mov    (%eax),%eax
  80453a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80453d:	89 50 06             	mov    %edx,0x6(%eax)
  804540:	eb 16                	jmp    804558 <free_block+0x1dc>
  804542:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804545:	8a 00                	mov    (%eax),%al
  804547:	0f b6 c0             	movzbl %al,%eax
  80454a:	c1 e0 04             	shl    $0x4,%eax
  80454d:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804553:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804556:	89 02                	mov    %eax,(%edx)
  804558:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80455b:	8a 00                	mov    (%eax),%al
  80455d:	0f b6 c0             	movzbl %al,%eax
  804560:	c1 e0 04             	shl    $0x4,%eax
  804563:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804569:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80456c:	89 02                	mov    %eax,(%edx)
  80456e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804571:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804578:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80457b:	8a 00                	mov    (%eax),%al
  80457d:	0f b6 c0             	movzbl %al,%eax
  804580:	89 c2                	mov    %eax,%edx
  804582:	c1 e2 04             	shl    $0x4,%edx
  804585:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80458b:	8b 12                	mov    (%edx),%edx
  80458d:	42                   	inc    %edx
  80458e:	c1 e0 04             	shl    $0x4,%eax
  804591:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804596:	89 10                	mov    %edx,(%eax)
}
  804598:	90                   	nop
  804599:	c9                   	leave  
  80459a:	c3                   	ret    

0080459b <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80459b:	55                   	push   %ebp
  80459c:	89 e5                	mov    %esp,%ebp
  80459e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8045a1:	83 ec 04             	sub    $0x4,%esp
  8045a4:	68 24 5c 80 00       	push   $0x805c24
  8045a9:	68 9c 00 00 00       	push   $0x9c
  8045ae:	68 eb 5b 80 00       	push   $0x805beb
  8045b3:	e8 55 d9 ff ff       	call   801f0d <_panic>

008045b8 <__udivdi3>:
  8045b8:	55                   	push   %ebp
  8045b9:	57                   	push   %edi
  8045ba:	56                   	push   %esi
  8045bb:	53                   	push   %ebx
  8045bc:	83 ec 1c             	sub    $0x1c,%esp
  8045bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8045c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8045c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8045cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8045cf:	89 ca                	mov    %ecx,%edx
  8045d1:	89 f8                	mov    %edi,%eax
  8045d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8045d7:	85 f6                	test   %esi,%esi
  8045d9:	75 2d                	jne    804608 <__udivdi3+0x50>
  8045db:	39 cf                	cmp    %ecx,%edi
  8045dd:	77 65                	ja     804644 <__udivdi3+0x8c>
  8045df:	89 fd                	mov    %edi,%ebp
  8045e1:	85 ff                	test   %edi,%edi
  8045e3:	75 0b                	jne    8045f0 <__udivdi3+0x38>
  8045e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8045ea:	31 d2                	xor    %edx,%edx
  8045ec:	f7 f7                	div    %edi
  8045ee:	89 c5                	mov    %eax,%ebp
  8045f0:	31 d2                	xor    %edx,%edx
  8045f2:	89 c8                	mov    %ecx,%eax
  8045f4:	f7 f5                	div    %ebp
  8045f6:	89 c1                	mov    %eax,%ecx
  8045f8:	89 d8                	mov    %ebx,%eax
  8045fa:	f7 f5                	div    %ebp
  8045fc:	89 cf                	mov    %ecx,%edi
  8045fe:	89 fa                	mov    %edi,%edx
  804600:	83 c4 1c             	add    $0x1c,%esp
  804603:	5b                   	pop    %ebx
  804604:	5e                   	pop    %esi
  804605:	5f                   	pop    %edi
  804606:	5d                   	pop    %ebp
  804607:	c3                   	ret    
  804608:	39 ce                	cmp    %ecx,%esi
  80460a:	77 28                	ja     804634 <__udivdi3+0x7c>
  80460c:	0f bd fe             	bsr    %esi,%edi
  80460f:	83 f7 1f             	xor    $0x1f,%edi
  804612:	75 40                	jne    804654 <__udivdi3+0x9c>
  804614:	39 ce                	cmp    %ecx,%esi
  804616:	72 0a                	jb     804622 <__udivdi3+0x6a>
  804618:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80461c:	0f 87 9e 00 00 00    	ja     8046c0 <__udivdi3+0x108>
  804622:	b8 01 00 00 00       	mov    $0x1,%eax
  804627:	89 fa                	mov    %edi,%edx
  804629:	83 c4 1c             	add    $0x1c,%esp
  80462c:	5b                   	pop    %ebx
  80462d:	5e                   	pop    %esi
  80462e:	5f                   	pop    %edi
  80462f:	5d                   	pop    %ebp
  804630:	c3                   	ret    
  804631:	8d 76 00             	lea    0x0(%esi),%esi
  804634:	31 ff                	xor    %edi,%edi
  804636:	31 c0                	xor    %eax,%eax
  804638:	89 fa                	mov    %edi,%edx
  80463a:	83 c4 1c             	add    $0x1c,%esp
  80463d:	5b                   	pop    %ebx
  80463e:	5e                   	pop    %esi
  80463f:	5f                   	pop    %edi
  804640:	5d                   	pop    %ebp
  804641:	c3                   	ret    
  804642:	66 90                	xchg   %ax,%ax
  804644:	89 d8                	mov    %ebx,%eax
  804646:	f7 f7                	div    %edi
  804648:	31 ff                	xor    %edi,%edi
  80464a:	89 fa                	mov    %edi,%edx
  80464c:	83 c4 1c             	add    $0x1c,%esp
  80464f:	5b                   	pop    %ebx
  804650:	5e                   	pop    %esi
  804651:	5f                   	pop    %edi
  804652:	5d                   	pop    %ebp
  804653:	c3                   	ret    
  804654:	bd 20 00 00 00       	mov    $0x20,%ebp
  804659:	89 eb                	mov    %ebp,%ebx
  80465b:	29 fb                	sub    %edi,%ebx
  80465d:	89 f9                	mov    %edi,%ecx
  80465f:	d3 e6                	shl    %cl,%esi
  804661:	89 c5                	mov    %eax,%ebp
  804663:	88 d9                	mov    %bl,%cl
  804665:	d3 ed                	shr    %cl,%ebp
  804667:	89 e9                	mov    %ebp,%ecx
  804669:	09 f1                	or     %esi,%ecx
  80466b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80466f:	89 f9                	mov    %edi,%ecx
  804671:	d3 e0                	shl    %cl,%eax
  804673:	89 c5                	mov    %eax,%ebp
  804675:	89 d6                	mov    %edx,%esi
  804677:	88 d9                	mov    %bl,%cl
  804679:	d3 ee                	shr    %cl,%esi
  80467b:	89 f9                	mov    %edi,%ecx
  80467d:	d3 e2                	shl    %cl,%edx
  80467f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804683:	88 d9                	mov    %bl,%cl
  804685:	d3 e8                	shr    %cl,%eax
  804687:	09 c2                	or     %eax,%edx
  804689:	89 d0                	mov    %edx,%eax
  80468b:	89 f2                	mov    %esi,%edx
  80468d:	f7 74 24 0c          	divl   0xc(%esp)
  804691:	89 d6                	mov    %edx,%esi
  804693:	89 c3                	mov    %eax,%ebx
  804695:	f7 e5                	mul    %ebp
  804697:	39 d6                	cmp    %edx,%esi
  804699:	72 19                	jb     8046b4 <__udivdi3+0xfc>
  80469b:	74 0b                	je     8046a8 <__udivdi3+0xf0>
  80469d:	89 d8                	mov    %ebx,%eax
  80469f:	31 ff                	xor    %edi,%edi
  8046a1:	e9 58 ff ff ff       	jmp    8045fe <__udivdi3+0x46>
  8046a6:	66 90                	xchg   %ax,%ax
  8046a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8046ac:	89 f9                	mov    %edi,%ecx
  8046ae:	d3 e2                	shl    %cl,%edx
  8046b0:	39 c2                	cmp    %eax,%edx
  8046b2:	73 e9                	jae    80469d <__udivdi3+0xe5>
  8046b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8046b7:	31 ff                	xor    %edi,%edi
  8046b9:	e9 40 ff ff ff       	jmp    8045fe <__udivdi3+0x46>
  8046be:	66 90                	xchg   %ax,%ax
  8046c0:	31 c0                	xor    %eax,%eax
  8046c2:	e9 37 ff ff ff       	jmp    8045fe <__udivdi3+0x46>
  8046c7:	90                   	nop

008046c8 <__umoddi3>:
  8046c8:	55                   	push   %ebp
  8046c9:	57                   	push   %edi
  8046ca:	56                   	push   %esi
  8046cb:	53                   	push   %ebx
  8046cc:	83 ec 1c             	sub    $0x1c,%esp
  8046cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8046d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8046d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8046db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8046df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8046e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8046e7:	89 f3                	mov    %esi,%ebx
  8046e9:	89 fa                	mov    %edi,%edx
  8046eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8046ef:	89 34 24             	mov    %esi,(%esp)
  8046f2:	85 c0                	test   %eax,%eax
  8046f4:	75 1a                	jne    804710 <__umoddi3+0x48>
  8046f6:	39 f7                	cmp    %esi,%edi
  8046f8:	0f 86 a2 00 00 00    	jbe    8047a0 <__umoddi3+0xd8>
  8046fe:	89 c8                	mov    %ecx,%eax
  804700:	89 f2                	mov    %esi,%edx
  804702:	f7 f7                	div    %edi
  804704:	89 d0                	mov    %edx,%eax
  804706:	31 d2                	xor    %edx,%edx
  804708:	83 c4 1c             	add    $0x1c,%esp
  80470b:	5b                   	pop    %ebx
  80470c:	5e                   	pop    %esi
  80470d:	5f                   	pop    %edi
  80470e:	5d                   	pop    %ebp
  80470f:	c3                   	ret    
  804710:	39 f0                	cmp    %esi,%eax
  804712:	0f 87 ac 00 00 00    	ja     8047c4 <__umoddi3+0xfc>
  804718:	0f bd e8             	bsr    %eax,%ebp
  80471b:	83 f5 1f             	xor    $0x1f,%ebp
  80471e:	0f 84 ac 00 00 00    	je     8047d0 <__umoddi3+0x108>
  804724:	bf 20 00 00 00       	mov    $0x20,%edi
  804729:	29 ef                	sub    %ebp,%edi
  80472b:	89 fe                	mov    %edi,%esi
  80472d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804731:	89 e9                	mov    %ebp,%ecx
  804733:	d3 e0                	shl    %cl,%eax
  804735:	89 d7                	mov    %edx,%edi
  804737:	89 f1                	mov    %esi,%ecx
  804739:	d3 ef                	shr    %cl,%edi
  80473b:	09 c7                	or     %eax,%edi
  80473d:	89 e9                	mov    %ebp,%ecx
  80473f:	d3 e2                	shl    %cl,%edx
  804741:	89 14 24             	mov    %edx,(%esp)
  804744:	89 d8                	mov    %ebx,%eax
  804746:	d3 e0                	shl    %cl,%eax
  804748:	89 c2                	mov    %eax,%edx
  80474a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80474e:	d3 e0                	shl    %cl,%eax
  804750:	89 44 24 04          	mov    %eax,0x4(%esp)
  804754:	8b 44 24 08          	mov    0x8(%esp),%eax
  804758:	89 f1                	mov    %esi,%ecx
  80475a:	d3 e8                	shr    %cl,%eax
  80475c:	09 d0                	or     %edx,%eax
  80475e:	d3 eb                	shr    %cl,%ebx
  804760:	89 da                	mov    %ebx,%edx
  804762:	f7 f7                	div    %edi
  804764:	89 d3                	mov    %edx,%ebx
  804766:	f7 24 24             	mull   (%esp)
  804769:	89 c6                	mov    %eax,%esi
  80476b:	89 d1                	mov    %edx,%ecx
  80476d:	39 d3                	cmp    %edx,%ebx
  80476f:	0f 82 87 00 00 00    	jb     8047fc <__umoddi3+0x134>
  804775:	0f 84 91 00 00 00    	je     80480c <__umoddi3+0x144>
  80477b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80477f:	29 f2                	sub    %esi,%edx
  804781:	19 cb                	sbb    %ecx,%ebx
  804783:	89 d8                	mov    %ebx,%eax
  804785:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804789:	d3 e0                	shl    %cl,%eax
  80478b:	89 e9                	mov    %ebp,%ecx
  80478d:	d3 ea                	shr    %cl,%edx
  80478f:	09 d0                	or     %edx,%eax
  804791:	89 e9                	mov    %ebp,%ecx
  804793:	d3 eb                	shr    %cl,%ebx
  804795:	89 da                	mov    %ebx,%edx
  804797:	83 c4 1c             	add    $0x1c,%esp
  80479a:	5b                   	pop    %ebx
  80479b:	5e                   	pop    %esi
  80479c:	5f                   	pop    %edi
  80479d:	5d                   	pop    %ebp
  80479e:	c3                   	ret    
  80479f:	90                   	nop
  8047a0:	89 fd                	mov    %edi,%ebp
  8047a2:	85 ff                	test   %edi,%edi
  8047a4:	75 0b                	jne    8047b1 <__umoddi3+0xe9>
  8047a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8047ab:	31 d2                	xor    %edx,%edx
  8047ad:	f7 f7                	div    %edi
  8047af:	89 c5                	mov    %eax,%ebp
  8047b1:	89 f0                	mov    %esi,%eax
  8047b3:	31 d2                	xor    %edx,%edx
  8047b5:	f7 f5                	div    %ebp
  8047b7:	89 c8                	mov    %ecx,%eax
  8047b9:	f7 f5                	div    %ebp
  8047bb:	89 d0                	mov    %edx,%eax
  8047bd:	e9 44 ff ff ff       	jmp    804706 <__umoddi3+0x3e>
  8047c2:	66 90                	xchg   %ax,%ax
  8047c4:	89 c8                	mov    %ecx,%eax
  8047c6:	89 f2                	mov    %esi,%edx
  8047c8:	83 c4 1c             	add    $0x1c,%esp
  8047cb:	5b                   	pop    %ebx
  8047cc:	5e                   	pop    %esi
  8047cd:	5f                   	pop    %edi
  8047ce:	5d                   	pop    %ebp
  8047cf:	c3                   	ret    
  8047d0:	3b 04 24             	cmp    (%esp),%eax
  8047d3:	72 06                	jb     8047db <__umoddi3+0x113>
  8047d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8047d9:	77 0f                	ja     8047ea <__umoddi3+0x122>
  8047db:	89 f2                	mov    %esi,%edx
  8047dd:	29 f9                	sub    %edi,%ecx
  8047df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8047e3:	89 14 24             	mov    %edx,(%esp)
  8047e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8047ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8047ee:	8b 14 24             	mov    (%esp),%edx
  8047f1:	83 c4 1c             	add    $0x1c,%esp
  8047f4:	5b                   	pop    %ebx
  8047f5:	5e                   	pop    %esi
  8047f6:	5f                   	pop    %edi
  8047f7:	5d                   	pop    %ebp
  8047f8:	c3                   	ret    
  8047f9:	8d 76 00             	lea    0x0(%esi),%esi
  8047fc:	2b 04 24             	sub    (%esp),%eax
  8047ff:	19 fa                	sbb    %edi,%edx
  804801:	89 d1                	mov    %edx,%ecx
  804803:	89 c6                	mov    %eax,%esi
  804805:	e9 71 ff ff ff       	jmp    80477b <__umoddi3+0xb3>
  80480a:	66 90                	xchg   %ax,%ax
  80480c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804810:	72 ea                	jb     8047fc <__umoddi3+0x134>
  804812:	89 d9                	mov    %ebx,%ecx
  804814:	e9 62 ff ff ff       	jmp    80477b <__umoddi3+0xb3>
