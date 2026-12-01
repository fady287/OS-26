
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
  800067:	e8 22 37 00 00       	call   80378e <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 65 37 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 dc 2f 00 00       	call   8030a3 <malloc>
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
  8000df:	e8 aa 36 00 00       	call   80378e <sys_calculate_free_frames>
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
  800125:	68 c0 46 80 00       	push   $0x8046c0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 ad 1e 00 00       	call   801fde <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 a0 36 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 3c 47 80 00       	push   $0x80473c
  800150:	6a 0c                	push   $0xc
  800152:	e8 87 1e 00 00       	call   801fde <cprintf_colored>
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
  800174:	e8 15 36 00 00       	call   80378e <sys_calculate_free_frames>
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
  8001b9:	e8 d0 35 00 00       	call   80378e <sys_calculate_free_frames>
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
  8001f8:	68 b4 47 80 00       	push   $0x8047b4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 da 1d 00 00       	call   801fde <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 cd 35 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 40 48 80 00       	push   $0x804840
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 ad 1d 00 00       	call   801fde <cprintf_colored>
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
  800270:	e8 a4 38 00 00       	call   803b19 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 b8 48 80 00       	push   $0x8048b8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 48 1d 00 00       	call   801fde <cprintf_colored>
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
  8002ae:	e8 db 34 00 00       	call   80378e <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 1e 35 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 18 30 00 00       	call   8032e9 <free>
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
  8002fc:	e8 d8 34 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 f0 48 80 00       	push   $0x8048f0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 bf 1c 00 00       	call   801fde <cprintf_colored>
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
  8003b4:	68 3c 49 80 00       	push   $0x80493c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 1e 1c 00 00       	call   801fde <cprintf_colored>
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
  8003d8:	e8 3c 37 00 00       	call   803b19 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 78 49 80 00       	push   $0x804978
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 e0 1b 00 00       	call   801fde <cprintf_colored>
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
  800414:	68 b0 49 80 00       	push   $0x8049b0
  800419:	6a 03                	push   $0x3
  80041b:	e8 be 1b 00 00       	call   801fde <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 76 2c 00 00       	call   8030a3 <malloc>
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
  800479:	68 fc 49 80 00       	push   $0x8049fc
  80047e:	6a 03                	push   $0x3
  800480:	e8 59 1b 00 00       	call   801fde <cprintf_colored>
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
  800542:	68 2c 4a 80 00       	push   $0x804a2c
  800547:	6a 0c                	push   $0xc
  800549:	e8 90 1a 00 00       	call   801fde <cprintf_colored>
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
  80061c:	68 2c 4a 80 00       	push   $0x804a2c
  800621:	6a 0c                	push   $0xc
  800623:	e8 b6 19 00 00       	call   801fde <cprintf_colored>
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
  8006f6:	68 2c 4a 80 00       	push   $0x804a2c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 dc 18 00 00       	call   801fde <cprintf_colored>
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
  8007d0:	68 2c 4a 80 00       	push   $0x804a2c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 02 18 00 00       	call   801fde <cprintf_colored>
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
  8008aa:	68 2c 4a 80 00       	push   $0x804a2c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 28 17 00 00       	call   801fde <cprintf_colored>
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
  800984:	68 2c 4a 80 00       	push   $0x804a2c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 4e 16 00 00       	call   801fde <cprintf_colored>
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
  800a82:	68 2c 4a 80 00       	push   $0x804a2c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 50 15 00 00       	call   801fde <cprintf_colored>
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
  800b80:	68 2c 4a 80 00       	push   $0x804a2c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 52 14 00 00       	call   801fde <cprintf_colored>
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
  800c7e:	68 2c 4a 80 00       	push   $0x804a2c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 54 13 00 00       	call   801fde <cprintf_colored>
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
  800d7c:	68 2c 4a 80 00       	push   $0x804a2c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 56 12 00 00       	call   801fde <cprintf_colored>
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
  800e69:	68 2c 4a 80 00       	push   $0x804a2c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 69 11 00 00       	call   801fde <cprintf_colored>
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
  800f56:	68 2c 4a 80 00       	push   $0x804a2c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 7c 10 00 00       	call   801fde <cprintf_colored>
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
  801043:	68 2c 4a 80 00       	push   $0x804a2c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 8f 0f 00 00       	call   801fde <cprintf_colored>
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
  801066:	68 7e 4a 80 00       	push   $0x804a7e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 6c 0f 00 00       	call   801fde <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 03 27 00 00       	call   80378e <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 43 27 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 dd 1f 00 00       	call   8030a3 <malloc>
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
  8010f0:	68 9c 4a 80 00       	push   $0x804a9c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 e2 0e 00 00       	call   801fde <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 d5 26 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 d8 4a 80 00       	push   $0x804ad8
  801121:	6a 0c                	push   $0xc
  801123:	e8 b6 0e 00 00       	call   801fde <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 5e 26 00 00       	call   80378e <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 48 4b 80 00       	push   $0x804b48
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 8a 0e 00 00       	call   801fde <cprintf_colored>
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
  80117e:	e8 20 1f 00 00       	call   8030a3 <malloc>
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
  801225:	68 90 4b 80 00       	push   $0x804b90
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 ad 0d 00 00       	call   801fde <cprintf_colored>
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
  801256:	e8 be 28 00 00       	call   803b19 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 f0 4b 80 00       	push   $0x804bf0
  801275:	6a 0c                	push   $0xc
  801277:	e8 62 0d 00 00       	call   801fde <cprintf_colored>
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
  801297:	e8 dc 15 00 00       	call   802878 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 d2 24 00 00       	call   80378e <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 15 25 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 34 4c 80 00       	push   $0x804c34
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 ec 0c 00 00       	call   801fde <cprintf_colored>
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
  801339:	68 6c 4c 80 00       	push   $0x804c6c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 8b 4c 80 00       	push   $0x804c8b
  801348:	e8 96 09 00 00       	call   801ce3 <_panic>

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
  801391:	68 a8 4c 80 00       	push   $0x804ca8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 8b 4c 80 00       	push   $0x804c8b
  8013a0:	e8 3e 09 00 00       	call   801ce3 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 c8 4c 80 00       	push   $0x804cc8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 2a 0c 00 00       	call   801fde <cprintf_colored>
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
  8013e3:	68 20 4d 80 00       	push   $0x804d20
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 ef 0b 00 00       	call   801fde <cprintf_colored>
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
  801420:	68 6c 4d 80 00       	push   $0x804d6c
  801425:	6a 03                	push   $0x3
  801427:	e8 b2 0b 00 00       	call   801fde <cprintf_colored>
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
  80149f:	68 ac 4d 80 00       	push   $0x804dac
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 33 0b 00 00       	call   801fde <cprintf_colored>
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
  80155a:	68 04 4e 80 00       	push   $0x804e04
  80155f:	6a 03                	push   $0x3
  801561:	e8 78 0a 00 00       	call   801fde <cprintf_colored>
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
  8015fe:	68 2b 4e 80 00       	push   $0x804e2b
  801603:	6a 0c                	push   $0xc
  801605:	e8 d4 09 00 00       	call   801fde <cprintf_colored>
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
  80162b:	68 40 4e 80 00       	push   $0x804e40
  801630:	6a 03                	push   $0x3
  801632:	e8 a7 09 00 00       	call   801fde <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 8c 21 00 00       	call   8037d9 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 6c 4e 80 00       	push   $0x804e6c
  801667:	6a 0c                	push   $0xc
  801669:	e8 70 09 00 00       	call   801fde <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 15 21 00 00       	call   80378e <sys_calculate_free_frames>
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
  8016cd:	68 d8 4e 80 00       	push   $0x804ed8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 05 09 00 00       	call   801fde <cprintf_colored>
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
  80171b:	68 30 4f 80 00       	push   $0x804f30
  801720:	6a 18                	push   $0x18
  801722:	68 5d 4f 80 00       	push   $0x804f5d
  801727:	e8 b7 05 00 00       	call   801ce3 <_panic>
#else
	panic("not handled!");
#endif

	//1. Alloc some spaces in PAGE allocator
	int correct = 1;
  80172c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801733:	83 ec 08             	sub    $0x8,%esp
  801736:	68 70 4f 80 00       	push   $0x804f70
  80173b:	6a 03                	push   $0x3
  80173d:	e8 9c 08 00 00       	call   801fde <cprintf_colored>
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
  801756:	68 9c 4f 80 00       	push   $0x804f9c
  80175b:	6a 0c                	push   $0xc
  80175d:	e8 7c 08 00 00       	call   801fde <cprintf_colored>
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
  80178a:	68 10 50 80 00       	push   $0x805010
  80178f:	6a 03                	push   $0x3
  801791:	e8 48 08 00 00       	call   801fde <cprintf_colored>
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
  8018bb:	68 4c 50 80 00       	push   $0x80504c
  8018c0:	6a 03                	push   $0x3
  8018c2:	e8 17 07 00 00       	call   801fde <cprintf_colored>
  8018c7:	83 c4 10             	add    $0x10,%esp
	{
		rsttst();
  8018ca:	e8 2f 21 00 00       	call   8039fe <rsttst>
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
  8018f3:	68 b9 50 80 00       	push   $0x8050b9
  8018f8:	e8 eb 1f 00 00       	call   8038e8 <sys_create_env>
  8018fd:	83 c4 10             	add    $0x10,%esp
  801900:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(ID1);
  801903:	83 ec 0c             	sub    $0xc,%esp
  801906:	ff 75 ec             	pushl  -0x14(%ebp)
  801909:	e8 f8 1f 00 00       	call   803906 <sys_run_env>
  80190e:	83 c4 10             	add    $0x10,%esp

		//wait until the 1st slave finishes the allocation & freeing operations
		while (gettst() != 1) ;
  801911:	90                   	nop
  801912:	e8 61 21 00 00       	call   803a78 <gettst>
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
  801940:	68 c4 50 80 00       	push   $0x8050c4
  801945:	e8 9e 1f 00 00       	call   8038e8 <sys_create_env>
  80194a:	83 c4 10             	add    $0x10,%esp
  80194d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		sys_run_env(ID2);
  801950:	83 ec 0c             	sub    $0xc,%esp
  801953:	ff 75 e8             	pushl  -0x18(%ebp)
  801956:	e8 ab 1f 00 00       	call   803906 <sys_run_env>
  80195b:	83 c4 10             	add    $0x10,%esp

		//wait until the 2nd slave finishes the allocation & freeing operations
		while (gettst() != 2) ;
  80195e:	90                   	nop
  80195f:	e8 14 21 00 00       	call   803a78 <gettst>
  801964:	83 f8 02             	cmp    $0x2,%eax
  801967:	75 f6                	jne    80195f <_main+0x271>

		//signal them to start accessing the freed area
		inctst();
  801969:	e8 f0 20 00 00       	call   803a5e <inctst>

		//sleep for a while to allow each slave to try access its freed location
		env_sleep(15000);
  80196e:	83 ec 0c             	sub    $0xc,%esp
  801971:	68 98 3a 00 00       	push   $0x3a98
  801976:	e8 13 2a 00 00       	call   80438e <env_sleep>
  80197b:	83 c4 10             	add    $0x10,%esp

		if (gettst() > 3)
  80197e:	e8 f5 20 00 00       	call   803a78 <gettst>
  801983:	83 f8 03             	cmp    $0x3,%eax
  801986:	76 19                	jbe    8019a1 <_main+0x2b3>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Free: access to freed space is done while it's NOT expected to be!! (processes should be killed by the validation of the fault handler)\n");}
  801988:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80198f:	83 ec 08             	sub    $0x8,%esp
  801992:	68 d0 50 80 00       	push   $0x8050d0
  801997:	6a 0c                	push   $0xc
  801999:	e8 40 06 00 00       	call   801fde <cprintf_colored>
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
  8019ae:	68 5c 51 80 00       	push   $0x80515c
  8019b3:	6a 03                	push   $0x3
  8019b5:	e8 24 06 00 00       	call   801fde <cprintf_colored>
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
  801a21:	68 94 51 80 00       	push   $0x805194
  801a26:	6a 03                	push   $0x3
  801a28:	e8 b1 05 00 00       	call   801fde <cprintf_colored>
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
  801a51:	68 c4 51 80 00       	push   $0x8051c4
  801a56:	6a 0c                	push   $0xc
  801a58:	e8 81 05 00 00       	call   801fde <cprintf_colored>
  801a5d:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 20;
  801a60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a64:	74 04                	je     801a6a <_main+0x37c>
  801a66:	83 45 f0 14          	addl   $0x14,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\ntest free [1] [PAGE ALLOCATOR] completed. Eval = %d%%\n\n", eval);
  801a6a:	83 ec 04             	sub    $0x4,%esp
  801a6d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a70:	68 00 52 80 00       	push   $0x805200
  801a75:	6a 0a                	push   $0xa
  801a77:	e8 62 05 00 00       	call   801fde <cprintf_colored>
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
  801a8e:	e8 c3 1e 00 00       	call   803956 <sys_getenvindex>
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
  801af3:	0f 84 b8 01 00 00    	je     801cb1 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801af9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801aff:	bb 78 53 80 00       	mov    $0x805378,%ebx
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
  801b37:	e8 1a 20 00 00       	call   803b56 <sys_utilities>
  801b3c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b3f:	e8 9a 1b 00 00       	call   8036de <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b44:	83 ec 0c             	sub    $0xc,%esp
  801b47:	68 54 52 80 00       	push   $0x805254
  801b4c:	e8 60 04 00 00       	call   801fb1 <cprintf>
  801b51:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b54:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b57:	85 c0                	test   %eax,%eax
  801b59:	74 58                	je     801bb3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801b5b:	e8 14 20 00 00       	call   803b74 <sys_get_optimal_num_faults>
  801b60:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801b63:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b69:	bb dc 53 80 00       	mov    $0x8053dc,%ebx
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
  801b96:	e8 bb 1f 00 00       	call   803b56 <sys_utilities>
  801b9b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b9e:	83 ec 08             	sub    $0x8,%esp
  801ba1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ba4:	68 7c 52 80 00       	push   $0x80527c
  801ba9:	e8 03 04 00 00       	call   801fb1 <cprintf>
  801bae:	83 c4 10             	add    $0x10,%esp
  801bb1:	eb 59                	jmp    801c0c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bb3:	a1 38 62 94 00       	mov    0x946238,%eax
  801bb8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801bbe:	a1 38 62 94 00       	mov    0x946238,%eax
  801bc3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801bc9:	83 ec 04             	sub    $0x4,%esp
  801bcc:	52                   	push   %edx
  801bcd:	50                   	push   %eax
  801bce:	68 a0 52 80 00       	push   $0x8052a0
  801bd3:	e8 d9 03 00 00       	call   801fb1 <cprintf>
  801bd8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801bdb:	a1 38 62 94 00       	mov    0x946238,%eax
  801be0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801be6:	a1 38 62 94 00       	mov    0x946238,%eax
  801beb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801bf1:	a1 38 62 94 00       	mov    0x946238,%eax
  801bf6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801bfc:	51                   	push   %ecx
  801bfd:	52                   	push   %edx
  801bfe:	50                   	push   %eax
  801bff:	68 c8 52 80 00       	push   $0x8052c8
  801c04:	e8 a8 03 00 00       	call   801fb1 <cprintf>
  801c09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801c0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801c11:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801c17:	83 ec 08             	sub    $0x8,%esp
  801c1a:	50                   	push   %eax
  801c1b:	68 20 53 80 00       	push   $0x805320
  801c20:	e8 8c 03 00 00       	call   801fb1 <cprintf>
  801c25:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801c28:	83 ec 0c             	sub    $0xc,%esp
  801c2b:	68 34 53 80 00       	push   $0x805334
  801c30:	e8 7c 03 00 00       	call   801fb1 <cprintf>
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
  801c5a:	68 4b 53 80 00       	push   $0x80534b
  801c5f:	e8 4d 03 00 00       	call   801fb1 <cprintf>
  801c64:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c67:	ff 45 e4             	incl   -0x1c(%ebp)
  801c6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c6e:	7e d1                	jle    801c41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	68 5a 53 80 00       	push   $0x80535a
  801c78:	e8 34 03 00 00       	call   801fb1 <cprintf>
  801c7d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801c80:	a1 38 62 94 00       	mov    0x946238,%eax
  801c85:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801c8b:	83 ec 08             	sub    $0x8,%esp
  801c8e:	50                   	push   %eax
  801c8f:	68 5e 53 80 00       	push   $0x80535e
  801c94:	e8 18 03 00 00       	call   801fb1 <cprintf>
  801c99:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801c9c:	83 ec 0c             	sub    $0xc,%esp
  801c9f:	68 54 52 80 00       	push   $0x805254
  801ca4:	e8 08 03 00 00       	call   801fb1 <cprintf>
  801ca9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801cac:	e8 47 1a 00 00       	call   8036f8 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801cb1:	e8 1f 00 00 00       	call   801cd5 <exit>
}
  801cb6:	90                   	nop
  801cb7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801cba:	5b                   	pop    %ebx
  801cbb:	5e                   	pop    %esi
  801cbc:	5f                   	pop    %edi
  801cbd:	5d                   	pop    %ebp
  801cbe:	c3                   	ret    

00801cbf <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801cbf:	55                   	push   %ebp
  801cc0:	89 e5                	mov    %esp,%ebp
  801cc2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801cc5:	83 ec 0c             	sub    $0xc,%esp
  801cc8:	6a 00                	push   $0x0
  801cca:	e8 53 1c 00 00       	call   803922 <sys_destroy_env>
  801ccf:	83 c4 10             	add    $0x10,%esp
}
  801cd2:	90                   	nop
  801cd3:	c9                   	leave  
  801cd4:	c3                   	ret    

00801cd5 <exit>:

void
exit(void)
{
  801cd5:	55                   	push   %ebp
  801cd6:	89 e5                	mov    %esp,%ebp
  801cd8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801cdb:	e8 a8 1c 00 00       	call   803988 <sys_exit_env>
}
  801ce0:	90                   	nop
  801ce1:	c9                   	leave  
  801ce2:	c3                   	ret    

00801ce3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ce3:	55                   	push   %ebp
  801ce4:	89 e5                	mov    %esp,%ebp
  801ce6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801ce9:	8d 45 10             	lea    0x10(%ebp),%eax
  801cec:	83 c0 04             	add    $0x4,%eax
  801cef:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801cf2:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801cf7:	85 c0                	test   %eax,%eax
  801cf9:	74 16                	je     801d11 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801cfb:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801d00:	83 ec 08             	sub    $0x8,%esp
  801d03:	50                   	push   %eax
  801d04:	68 40 54 80 00       	push   $0x805440
  801d09:	e8 a3 02 00 00       	call   801fb1 <cprintf>
  801d0e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d11:	a1 04 60 80 00       	mov    0x806004,%eax
  801d16:	83 ec 0c             	sub    $0xc,%esp
  801d19:	ff 75 0c             	pushl  0xc(%ebp)
  801d1c:	ff 75 08             	pushl  0x8(%ebp)
  801d1f:	50                   	push   %eax
  801d20:	68 48 54 80 00       	push   $0x805448
  801d25:	6a 74                	push   $0x74
  801d27:	e8 b2 02 00 00       	call   801fde <cprintf_colored>
  801d2c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d2f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d32:	83 ec 08             	sub    $0x8,%esp
  801d35:	ff 75 f4             	pushl  -0xc(%ebp)
  801d38:	50                   	push   %eax
  801d39:	e8 04 02 00 00       	call   801f42 <vcprintf>
  801d3e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801d41:	83 ec 08             	sub    $0x8,%esp
  801d44:	6a 00                	push   $0x0
  801d46:	68 70 54 80 00       	push   $0x805470
  801d4b:	e8 f2 01 00 00       	call   801f42 <vcprintf>
  801d50:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801d53:	e8 7d ff ff ff       	call   801cd5 <exit>

	// should not return here
	while (1) ;
  801d58:	eb fe                	jmp    801d58 <_panic+0x75>

00801d5a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801d5a:	55                   	push   %ebp
  801d5b:	89 e5                	mov    %esp,%ebp
  801d5d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801d60:	a1 38 62 94 00       	mov    0x946238,%eax
  801d65:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6e:	39 c2                	cmp    %eax,%edx
  801d70:	74 14                	je     801d86 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801d72:	83 ec 04             	sub    $0x4,%esp
  801d75:	68 74 54 80 00       	push   $0x805474
  801d7a:	6a 26                	push   $0x26
  801d7c:	68 c0 54 80 00       	push   $0x8054c0
  801d81:	e8 5d ff ff ff       	call   801ce3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801d86:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801d8d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d94:	e9 c5 00 00 00       	jmp    801e5e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801d99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d9c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801da3:	8b 45 08             	mov    0x8(%ebp),%eax
  801da6:	01 d0                	add    %edx,%eax
  801da8:	8b 00                	mov    (%eax),%eax
  801daa:	85 c0                	test   %eax,%eax
  801dac:	75 08                	jne    801db6 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801dae:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801db1:	e9 a5 00 00 00       	jmp    801e5b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801db6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801dbd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801dc4:	eb 69                	jmp    801e2f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801dc6:	a1 38 62 94 00       	mov    0x946238,%eax
  801dcb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801dd1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801dd4:	89 d0                	mov    %edx,%eax
  801dd6:	01 c0                	add    %eax,%eax
  801dd8:	01 d0                	add    %edx,%eax
  801dda:	c1 e0 03             	shl    $0x3,%eax
  801ddd:	01 c8                	add    %ecx,%eax
  801ddf:	8a 40 04             	mov    0x4(%eax),%al
  801de2:	84 c0                	test   %al,%al
  801de4:	75 46                	jne    801e2c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801de6:	a1 38 62 94 00       	mov    0x946238,%eax
  801deb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801df1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801df4:	89 d0                	mov    %edx,%eax
  801df6:	01 c0                	add    %eax,%eax
  801df8:	01 d0                	add    %edx,%eax
  801dfa:	c1 e0 03             	shl    $0x3,%eax
  801dfd:	01 c8                	add    %ecx,%eax
  801dff:	8b 00                	mov    (%eax),%eax
  801e01:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e04:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e07:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e0c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e11:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e18:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1b:	01 c8                	add    %ecx,%eax
  801e1d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e1f:	39 c2                	cmp    %eax,%edx
  801e21:	75 09                	jne    801e2c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e23:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e2a:	eb 15                	jmp    801e41 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e2c:	ff 45 e8             	incl   -0x18(%ebp)
  801e2f:	a1 38 62 94 00       	mov    0x946238,%eax
  801e34:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801e3a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e3d:	39 c2                	cmp    %eax,%edx
  801e3f:	77 85                	ja     801dc6 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801e41:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e45:	75 14                	jne    801e5b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801e47:	83 ec 04             	sub    $0x4,%esp
  801e4a:	68 cc 54 80 00       	push   $0x8054cc
  801e4f:	6a 3a                	push   $0x3a
  801e51:	68 c0 54 80 00       	push   $0x8054c0
  801e56:	e8 88 fe ff ff       	call   801ce3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801e5b:	ff 45 f0             	incl   -0x10(%ebp)
  801e5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e61:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801e64:	0f 8c 2f ff ff ff    	jl     801d99 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801e6a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e71:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e78:	eb 26                	jmp    801ea0 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e7a:	a1 38 62 94 00       	mov    0x946238,%eax
  801e7f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801e85:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e88:	89 d0                	mov    %edx,%eax
  801e8a:	01 c0                	add    %eax,%eax
  801e8c:	01 d0                	add    %edx,%eax
  801e8e:	c1 e0 03             	shl    $0x3,%eax
  801e91:	01 c8                	add    %ecx,%eax
  801e93:	8a 40 04             	mov    0x4(%eax),%al
  801e96:	3c 01                	cmp    $0x1,%al
  801e98:	75 03                	jne    801e9d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801e9a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e9d:	ff 45 e0             	incl   -0x20(%ebp)
  801ea0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ea5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801eab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eae:	39 c2                	cmp    %eax,%edx
  801eb0:	77 c8                	ja     801e7a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801eb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801eb8:	74 14                	je     801ece <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801eba:	83 ec 04             	sub    $0x4,%esp
  801ebd:	68 20 55 80 00       	push   $0x805520
  801ec2:	6a 44                	push   $0x44
  801ec4:	68 c0 54 80 00       	push   $0x8054c0
  801ec9:	e8 15 fe ff ff       	call   801ce3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801ece:	90                   	nop
  801ecf:	c9                   	leave  
  801ed0:	c3                   	ret    

00801ed1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801ed1:	55                   	push   %ebp
  801ed2:	89 e5                	mov    %esp,%ebp
  801ed4:	53                   	push   %ebx
  801ed5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801ed8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801edb:	8b 00                	mov    (%eax),%eax
  801edd:	8d 48 01             	lea    0x1(%eax),%ecx
  801ee0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee3:	89 0a                	mov    %ecx,(%edx)
  801ee5:	8b 55 08             	mov    0x8(%ebp),%edx
  801ee8:	88 d1                	mov    %dl,%cl
  801eea:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eed:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801ef1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ef4:	8b 00                	mov    (%eax),%eax
  801ef6:	3d ff 00 00 00       	cmp    $0xff,%eax
  801efb:	75 30                	jne    801f2d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801efd:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f03:	a0 40 62 94 00       	mov    0x946240,%al
  801f08:	0f b6 c0             	movzbl %al,%eax
  801f0b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f0e:	8b 09                	mov    (%ecx),%ecx
  801f10:	89 cb                	mov    %ecx,%ebx
  801f12:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f15:	83 c1 08             	add    $0x8,%ecx
  801f18:	52                   	push   %edx
  801f19:	50                   	push   %eax
  801f1a:	53                   	push   %ebx
  801f1b:	51                   	push   %ecx
  801f1c:	e8 79 17 00 00       	call   80369a <sys_cputs>
  801f21:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f27:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f30:	8b 40 04             	mov    0x4(%eax),%eax
  801f33:	8d 50 01             	lea    0x1(%eax),%edx
  801f36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f39:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f3c:	90                   	nop
  801f3d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f40:	c9                   	leave  
  801f41:	c3                   	ret    

00801f42 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801f42:	55                   	push   %ebp
  801f43:	89 e5                	mov    %esp,%ebp
  801f45:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801f4b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801f52:	00 00 00 
	b.cnt = 0;
  801f55:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801f5c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801f5f:	ff 75 0c             	pushl  0xc(%ebp)
  801f62:	ff 75 08             	pushl  0x8(%ebp)
  801f65:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f6b:	50                   	push   %eax
  801f6c:	68 d1 1e 80 00       	push   $0x801ed1
  801f71:	e8 5a 02 00 00       	call   8021d0 <vprintfmt>
  801f76:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f79:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f7f:	a0 40 62 94 00       	mov    0x946240,%al
  801f84:	0f b6 c0             	movzbl %al,%eax
  801f87:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801f8d:	52                   	push   %edx
  801f8e:	50                   	push   %eax
  801f8f:	51                   	push   %ecx
  801f90:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f96:	83 c0 08             	add    $0x8,%eax
  801f99:	50                   	push   %eax
  801f9a:	e8 fb 16 00 00       	call   80369a <sys_cputs>
  801f9f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801fa2:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801fa9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801faf:	c9                   	leave  
  801fb0:	c3                   	ret    

00801fb1 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801fb1:	55                   	push   %ebp
  801fb2:	89 e5                	mov    %esp,%ebp
  801fb4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fb7:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801fbe:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc7:	83 ec 08             	sub    $0x8,%esp
  801fca:	ff 75 f4             	pushl  -0xc(%ebp)
  801fcd:	50                   	push   %eax
  801fce:	e8 6f ff ff ff       	call   801f42 <vcprintf>
  801fd3:	83 c4 10             	add    $0x10,%esp
  801fd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801fd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fdc:	c9                   	leave  
  801fdd:	c3                   	ret    

00801fde <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801fde:	55                   	push   %ebp
  801fdf:	89 e5                	mov    %esp,%ebp
  801fe1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fe4:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801feb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fee:	c1 e0 08             	shl    $0x8,%eax
  801ff1:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801ff6:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ff9:	83 c0 04             	add    $0x4,%eax
  801ffc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802002:	83 ec 08             	sub    $0x8,%esp
  802005:	ff 75 f4             	pushl  -0xc(%ebp)
  802008:	50                   	push   %eax
  802009:	e8 34 ff ff ff       	call   801f42 <vcprintf>
  80200e:	83 c4 10             	add    $0x10,%esp
  802011:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802014:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  80201b:	07 00 00 

	return cnt;
  80201e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802021:	c9                   	leave  
  802022:	c3                   	ret    

00802023 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802023:	55                   	push   %ebp
  802024:	89 e5                	mov    %esp,%ebp
  802026:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802029:	e8 b0 16 00 00       	call   8036de <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80202e:	8d 45 0c             	lea    0xc(%ebp),%eax
  802031:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802034:	8b 45 08             	mov    0x8(%ebp),%eax
  802037:	83 ec 08             	sub    $0x8,%esp
  80203a:	ff 75 f4             	pushl  -0xc(%ebp)
  80203d:	50                   	push   %eax
  80203e:	e8 ff fe ff ff       	call   801f42 <vcprintf>
  802043:	83 c4 10             	add    $0x10,%esp
  802046:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802049:	e8 aa 16 00 00       	call   8036f8 <sys_unlock_cons>
	return cnt;
  80204e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802051:	c9                   	leave  
  802052:	c3                   	ret    

00802053 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802053:	55                   	push   %ebp
  802054:	89 e5                	mov    %esp,%ebp
  802056:	53                   	push   %ebx
  802057:	83 ec 14             	sub    $0x14,%esp
  80205a:	8b 45 10             	mov    0x10(%ebp),%eax
  80205d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802060:	8b 45 14             	mov    0x14(%ebp),%eax
  802063:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802066:	8b 45 18             	mov    0x18(%ebp),%eax
  802069:	ba 00 00 00 00       	mov    $0x0,%edx
  80206e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802071:	77 55                	ja     8020c8 <printnum+0x75>
  802073:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802076:	72 05                	jb     80207d <printnum+0x2a>
  802078:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80207b:	77 4b                	ja     8020c8 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80207d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802080:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802083:	8b 45 18             	mov    0x18(%ebp),%eax
  802086:	ba 00 00 00 00       	mov    $0x0,%edx
  80208b:	52                   	push   %edx
  80208c:	50                   	push   %eax
  80208d:	ff 75 f4             	pushl  -0xc(%ebp)
  802090:	ff 75 f0             	pushl  -0x10(%ebp)
  802093:	e8 b4 23 00 00       	call   80444c <__udivdi3>
  802098:	83 c4 10             	add    $0x10,%esp
  80209b:	83 ec 04             	sub    $0x4,%esp
  80209e:	ff 75 20             	pushl  0x20(%ebp)
  8020a1:	53                   	push   %ebx
  8020a2:	ff 75 18             	pushl  0x18(%ebp)
  8020a5:	52                   	push   %edx
  8020a6:	50                   	push   %eax
  8020a7:	ff 75 0c             	pushl  0xc(%ebp)
  8020aa:	ff 75 08             	pushl  0x8(%ebp)
  8020ad:	e8 a1 ff ff ff       	call   802053 <printnum>
  8020b2:	83 c4 20             	add    $0x20,%esp
  8020b5:	eb 1a                	jmp    8020d1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8020b7:	83 ec 08             	sub    $0x8,%esp
  8020ba:	ff 75 0c             	pushl  0xc(%ebp)
  8020bd:	ff 75 20             	pushl  0x20(%ebp)
  8020c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c3:	ff d0                	call   *%eax
  8020c5:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8020c8:	ff 4d 1c             	decl   0x1c(%ebp)
  8020cb:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8020cf:	7f e6                	jg     8020b7 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8020d1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8020d4:	bb 00 00 00 00       	mov    $0x0,%ebx
  8020d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020df:	53                   	push   %ebx
  8020e0:	51                   	push   %ecx
  8020e1:	52                   	push   %edx
  8020e2:	50                   	push   %eax
  8020e3:	e8 74 24 00 00       	call   80455c <__umoddi3>
  8020e8:	83 c4 10             	add    $0x10,%esp
  8020eb:	05 94 57 80 00       	add    $0x805794,%eax
  8020f0:	8a 00                	mov    (%eax),%al
  8020f2:	0f be c0             	movsbl %al,%eax
  8020f5:	83 ec 08             	sub    $0x8,%esp
  8020f8:	ff 75 0c             	pushl  0xc(%ebp)
  8020fb:	50                   	push   %eax
  8020fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ff:	ff d0                	call   *%eax
  802101:	83 c4 10             	add    $0x10,%esp
}
  802104:	90                   	nop
  802105:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802108:	c9                   	leave  
  802109:	c3                   	ret    

0080210a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80210a:	55                   	push   %ebp
  80210b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80210d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802111:	7e 1c                	jle    80212f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802113:	8b 45 08             	mov    0x8(%ebp),%eax
  802116:	8b 00                	mov    (%eax),%eax
  802118:	8d 50 08             	lea    0x8(%eax),%edx
  80211b:	8b 45 08             	mov    0x8(%ebp),%eax
  80211e:	89 10                	mov    %edx,(%eax)
  802120:	8b 45 08             	mov    0x8(%ebp),%eax
  802123:	8b 00                	mov    (%eax),%eax
  802125:	83 e8 08             	sub    $0x8,%eax
  802128:	8b 50 04             	mov    0x4(%eax),%edx
  80212b:	8b 00                	mov    (%eax),%eax
  80212d:	eb 40                	jmp    80216f <getuint+0x65>
	else if (lflag)
  80212f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802133:	74 1e                	je     802153 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802135:	8b 45 08             	mov    0x8(%ebp),%eax
  802138:	8b 00                	mov    (%eax),%eax
  80213a:	8d 50 04             	lea    0x4(%eax),%edx
  80213d:	8b 45 08             	mov    0x8(%ebp),%eax
  802140:	89 10                	mov    %edx,(%eax)
  802142:	8b 45 08             	mov    0x8(%ebp),%eax
  802145:	8b 00                	mov    (%eax),%eax
  802147:	83 e8 04             	sub    $0x4,%eax
  80214a:	8b 00                	mov    (%eax),%eax
  80214c:	ba 00 00 00 00       	mov    $0x0,%edx
  802151:	eb 1c                	jmp    80216f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802153:	8b 45 08             	mov    0x8(%ebp),%eax
  802156:	8b 00                	mov    (%eax),%eax
  802158:	8d 50 04             	lea    0x4(%eax),%edx
  80215b:	8b 45 08             	mov    0x8(%ebp),%eax
  80215e:	89 10                	mov    %edx,(%eax)
  802160:	8b 45 08             	mov    0x8(%ebp),%eax
  802163:	8b 00                	mov    (%eax),%eax
  802165:	83 e8 04             	sub    $0x4,%eax
  802168:	8b 00                	mov    (%eax),%eax
  80216a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80216f:	5d                   	pop    %ebp
  802170:	c3                   	ret    

00802171 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802171:	55                   	push   %ebp
  802172:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802174:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802178:	7e 1c                	jle    802196 <getint+0x25>
		return va_arg(*ap, long long);
  80217a:	8b 45 08             	mov    0x8(%ebp),%eax
  80217d:	8b 00                	mov    (%eax),%eax
  80217f:	8d 50 08             	lea    0x8(%eax),%edx
  802182:	8b 45 08             	mov    0x8(%ebp),%eax
  802185:	89 10                	mov    %edx,(%eax)
  802187:	8b 45 08             	mov    0x8(%ebp),%eax
  80218a:	8b 00                	mov    (%eax),%eax
  80218c:	83 e8 08             	sub    $0x8,%eax
  80218f:	8b 50 04             	mov    0x4(%eax),%edx
  802192:	8b 00                	mov    (%eax),%eax
  802194:	eb 38                	jmp    8021ce <getint+0x5d>
	else if (lflag)
  802196:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80219a:	74 1a                	je     8021b6 <getint+0x45>
		return va_arg(*ap, long);
  80219c:	8b 45 08             	mov    0x8(%ebp),%eax
  80219f:	8b 00                	mov    (%eax),%eax
  8021a1:	8d 50 04             	lea    0x4(%eax),%edx
  8021a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a7:	89 10                	mov    %edx,(%eax)
  8021a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ac:	8b 00                	mov    (%eax),%eax
  8021ae:	83 e8 04             	sub    $0x4,%eax
  8021b1:	8b 00                	mov    (%eax),%eax
  8021b3:	99                   	cltd   
  8021b4:	eb 18                	jmp    8021ce <getint+0x5d>
	else
		return va_arg(*ap, int);
  8021b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b9:	8b 00                	mov    (%eax),%eax
  8021bb:	8d 50 04             	lea    0x4(%eax),%edx
  8021be:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c1:	89 10                	mov    %edx,(%eax)
  8021c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c6:	8b 00                	mov    (%eax),%eax
  8021c8:	83 e8 04             	sub    $0x4,%eax
  8021cb:	8b 00                	mov    (%eax),%eax
  8021cd:	99                   	cltd   
}
  8021ce:	5d                   	pop    %ebp
  8021cf:	c3                   	ret    

008021d0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8021d0:	55                   	push   %ebp
  8021d1:	89 e5                	mov    %esp,%ebp
  8021d3:	56                   	push   %esi
  8021d4:	53                   	push   %ebx
  8021d5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8021d8:	eb 17                	jmp    8021f1 <vprintfmt+0x21>
			if (ch == '\0')
  8021da:	85 db                	test   %ebx,%ebx
  8021dc:	0f 84 c1 03 00 00    	je     8025a3 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8021e2:	83 ec 08             	sub    $0x8,%esp
  8021e5:	ff 75 0c             	pushl  0xc(%ebp)
  8021e8:	53                   	push   %ebx
  8021e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ec:	ff d0                	call   *%eax
  8021ee:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8021f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8021f4:	8d 50 01             	lea    0x1(%eax),%edx
  8021f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8021fa:	8a 00                	mov    (%eax),%al
  8021fc:	0f b6 d8             	movzbl %al,%ebx
  8021ff:	83 fb 25             	cmp    $0x25,%ebx
  802202:	75 d6                	jne    8021da <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802204:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802208:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80220f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802216:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80221d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802224:	8b 45 10             	mov    0x10(%ebp),%eax
  802227:	8d 50 01             	lea    0x1(%eax),%edx
  80222a:	89 55 10             	mov    %edx,0x10(%ebp)
  80222d:	8a 00                	mov    (%eax),%al
  80222f:	0f b6 d8             	movzbl %al,%ebx
  802232:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802235:	83 f8 5b             	cmp    $0x5b,%eax
  802238:	0f 87 3d 03 00 00    	ja     80257b <vprintfmt+0x3ab>
  80223e:	8b 04 85 b8 57 80 00 	mov    0x8057b8(,%eax,4),%eax
  802245:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802247:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80224b:	eb d7                	jmp    802224 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80224d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802251:	eb d1                	jmp    802224 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802253:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80225a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80225d:	89 d0                	mov    %edx,%eax
  80225f:	c1 e0 02             	shl    $0x2,%eax
  802262:	01 d0                	add    %edx,%eax
  802264:	01 c0                	add    %eax,%eax
  802266:	01 d8                	add    %ebx,%eax
  802268:	83 e8 30             	sub    $0x30,%eax
  80226b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80226e:	8b 45 10             	mov    0x10(%ebp),%eax
  802271:	8a 00                	mov    (%eax),%al
  802273:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802276:	83 fb 2f             	cmp    $0x2f,%ebx
  802279:	7e 3e                	jle    8022b9 <vprintfmt+0xe9>
  80227b:	83 fb 39             	cmp    $0x39,%ebx
  80227e:	7f 39                	jg     8022b9 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802280:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802283:	eb d5                	jmp    80225a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802285:	8b 45 14             	mov    0x14(%ebp),%eax
  802288:	83 c0 04             	add    $0x4,%eax
  80228b:	89 45 14             	mov    %eax,0x14(%ebp)
  80228e:	8b 45 14             	mov    0x14(%ebp),%eax
  802291:	83 e8 04             	sub    $0x4,%eax
  802294:	8b 00                	mov    (%eax),%eax
  802296:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802299:	eb 1f                	jmp    8022ba <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80229b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80229f:	79 83                	jns    802224 <vprintfmt+0x54>
				width = 0;
  8022a1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8022a8:	e9 77 ff ff ff       	jmp    802224 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8022ad:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8022b4:	e9 6b ff ff ff       	jmp    802224 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8022b9:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8022ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022be:	0f 89 60 ff ff ff    	jns    802224 <vprintfmt+0x54>
				width = precision, precision = -1;
  8022c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8022ca:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8022d1:	e9 4e ff ff ff       	jmp    802224 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8022d6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8022d9:	e9 46 ff ff ff       	jmp    802224 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8022de:	8b 45 14             	mov    0x14(%ebp),%eax
  8022e1:	83 c0 04             	add    $0x4,%eax
  8022e4:	89 45 14             	mov    %eax,0x14(%ebp)
  8022e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8022ea:	83 e8 04             	sub    $0x4,%eax
  8022ed:	8b 00                	mov    (%eax),%eax
  8022ef:	83 ec 08             	sub    $0x8,%esp
  8022f2:	ff 75 0c             	pushl  0xc(%ebp)
  8022f5:	50                   	push   %eax
  8022f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f9:	ff d0                	call   *%eax
  8022fb:	83 c4 10             	add    $0x10,%esp
			break;
  8022fe:	e9 9b 02 00 00       	jmp    80259e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802303:	8b 45 14             	mov    0x14(%ebp),%eax
  802306:	83 c0 04             	add    $0x4,%eax
  802309:	89 45 14             	mov    %eax,0x14(%ebp)
  80230c:	8b 45 14             	mov    0x14(%ebp),%eax
  80230f:	83 e8 04             	sub    $0x4,%eax
  802312:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802314:	85 db                	test   %ebx,%ebx
  802316:	79 02                	jns    80231a <vprintfmt+0x14a>
				err = -err;
  802318:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80231a:	83 fb 64             	cmp    $0x64,%ebx
  80231d:	7f 0b                	jg     80232a <vprintfmt+0x15a>
  80231f:	8b 34 9d 00 56 80 00 	mov    0x805600(,%ebx,4),%esi
  802326:	85 f6                	test   %esi,%esi
  802328:	75 19                	jne    802343 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80232a:	53                   	push   %ebx
  80232b:	68 a5 57 80 00       	push   $0x8057a5
  802330:	ff 75 0c             	pushl  0xc(%ebp)
  802333:	ff 75 08             	pushl  0x8(%ebp)
  802336:	e8 70 02 00 00       	call   8025ab <printfmt>
  80233b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80233e:	e9 5b 02 00 00       	jmp    80259e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802343:	56                   	push   %esi
  802344:	68 ae 57 80 00       	push   $0x8057ae
  802349:	ff 75 0c             	pushl  0xc(%ebp)
  80234c:	ff 75 08             	pushl  0x8(%ebp)
  80234f:	e8 57 02 00 00       	call   8025ab <printfmt>
  802354:	83 c4 10             	add    $0x10,%esp
			break;
  802357:	e9 42 02 00 00       	jmp    80259e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80235c:	8b 45 14             	mov    0x14(%ebp),%eax
  80235f:	83 c0 04             	add    $0x4,%eax
  802362:	89 45 14             	mov    %eax,0x14(%ebp)
  802365:	8b 45 14             	mov    0x14(%ebp),%eax
  802368:	83 e8 04             	sub    $0x4,%eax
  80236b:	8b 30                	mov    (%eax),%esi
  80236d:	85 f6                	test   %esi,%esi
  80236f:	75 05                	jne    802376 <vprintfmt+0x1a6>
				p = "(null)";
  802371:	be b1 57 80 00       	mov    $0x8057b1,%esi
			if (width > 0 && padc != '-')
  802376:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80237a:	7e 6d                	jle    8023e9 <vprintfmt+0x219>
  80237c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802380:	74 67                	je     8023e9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802382:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802385:	83 ec 08             	sub    $0x8,%esp
  802388:	50                   	push   %eax
  802389:	56                   	push   %esi
  80238a:	e8 1e 03 00 00       	call   8026ad <strnlen>
  80238f:	83 c4 10             	add    $0x10,%esp
  802392:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802395:	eb 16                	jmp    8023ad <vprintfmt+0x1dd>
					putch(padc, putdat);
  802397:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80239b:	83 ec 08             	sub    $0x8,%esp
  80239e:	ff 75 0c             	pushl  0xc(%ebp)
  8023a1:	50                   	push   %eax
  8023a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a5:	ff d0                	call   *%eax
  8023a7:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8023aa:	ff 4d e4             	decl   -0x1c(%ebp)
  8023ad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023b1:	7f e4                	jg     802397 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023b3:	eb 34                	jmp    8023e9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8023b5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8023b9:	74 1c                	je     8023d7 <vprintfmt+0x207>
  8023bb:	83 fb 1f             	cmp    $0x1f,%ebx
  8023be:	7e 05                	jle    8023c5 <vprintfmt+0x1f5>
  8023c0:	83 fb 7e             	cmp    $0x7e,%ebx
  8023c3:	7e 12                	jle    8023d7 <vprintfmt+0x207>
					putch('?', putdat);
  8023c5:	83 ec 08             	sub    $0x8,%esp
  8023c8:	ff 75 0c             	pushl  0xc(%ebp)
  8023cb:	6a 3f                	push   $0x3f
  8023cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d0:	ff d0                	call   *%eax
  8023d2:	83 c4 10             	add    $0x10,%esp
  8023d5:	eb 0f                	jmp    8023e6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8023d7:	83 ec 08             	sub    $0x8,%esp
  8023da:	ff 75 0c             	pushl  0xc(%ebp)
  8023dd:	53                   	push   %ebx
  8023de:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e1:	ff d0                	call   *%eax
  8023e3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023e6:	ff 4d e4             	decl   -0x1c(%ebp)
  8023e9:	89 f0                	mov    %esi,%eax
  8023eb:	8d 70 01             	lea    0x1(%eax),%esi
  8023ee:	8a 00                	mov    (%eax),%al
  8023f0:	0f be d8             	movsbl %al,%ebx
  8023f3:	85 db                	test   %ebx,%ebx
  8023f5:	74 24                	je     80241b <vprintfmt+0x24b>
  8023f7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023fb:	78 b8                	js     8023b5 <vprintfmt+0x1e5>
  8023fd:	ff 4d e0             	decl   -0x20(%ebp)
  802400:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802404:	79 af                	jns    8023b5 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802406:	eb 13                	jmp    80241b <vprintfmt+0x24b>
				putch(' ', putdat);
  802408:	83 ec 08             	sub    $0x8,%esp
  80240b:	ff 75 0c             	pushl  0xc(%ebp)
  80240e:	6a 20                	push   $0x20
  802410:	8b 45 08             	mov    0x8(%ebp),%eax
  802413:	ff d0                	call   *%eax
  802415:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802418:	ff 4d e4             	decl   -0x1c(%ebp)
  80241b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80241f:	7f e7                	jg     802408 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802421:	e9 78 01 00 00       	jmp    80259e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802426:	83 ec 08             	sub    $0x8,%esp
  802429:	ff 75 e8             	pushl  -0x18(%ebp)
  80242c:	8d 45 14             	lea    0x14(%ebp),%eax
  80242f:	50                   	push   %eax
  802430:	e8 3c fd ff ff       	call   802171 <getint>
  802435:	83 c4 10             	add    $0x10,%esp
  802438:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80243b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80243e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802441:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802444:	85 d2                	test   %edx,%edx
  802446:	79 23                	jns    80246b <vprintfmt+0x29b>
				putch('-', putdat);
  802448:	83 ec 08             	sub    $0x8,%esp
  80244b:	ff 75 0c             	pushl  0xc(%ebp)
  80244e:	6a 2d                	push   $0x2d
  802450:	8b 45 08             	mov    0x8(%ebp),%eax
  802453:	ff d0                	call   *%eax
  802455:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802458:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80245b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80245e:	f7 d8                	neg    %eax
  802460:	83 d2 00             	adc    $0x0,%edx
  802463:	f7 da                	neg    %edx
  802465:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802468:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80246b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802472:	e9 bc 00 00 00       	jmp    802533 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802477:	83 ec 08             	sub    $0x8,%esp
  80247a:	ff 75 e8             	pushl  -0x18(%ebp)
  80247d:	8d 45 14             	lea    0x14(%ebp),%eax
  802480:	50                   	push   %eax
  802481:	e8 84 fc ff ff       	call   80210a <getuint>
  802486:	83 c4 10             	add    $0x10,%esp
  802489:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80248c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80248f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802496:	e9 98 00 00 00       	jmp    802533 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80249b:	83 ec 08             	sub    $0x8,%esp
  80249e:	ff 75 0c             	pushl  0xc(%ebp)
  8024a1:	6a 58                	push   $0x58
  8024a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a6:	ff d0                	call   *%eax
  8024a8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024ab:	83 ec 08             	sub    $0x8,%esp
  8024ae:	ff 75 0c             	pushl  0xc(%ebp)
  8024b1:	6a 58                	push   $0x58
  8024b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b6:	ff d0                	call   *%eax
  8024b8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024bb:	83 ec 08             	sub    $0x8,%esp
  8024be:	ff 75 0c             	pushl  0xc(%ebp)
  8024c1:	6a 58                	push   $0x58
  8024c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c6:	ff d0                	call   *%eax
  8024c8:	83 c4 10             	add    $0x10,%esp
			break;
  8024cb:	e9 ce 00 00 00       	jmp    80259e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8024d0:	83 ec 08             	sub    $0x8,%esp
  8024d3:	ff 75 0c             	pushl  0xc(%ebp)
  8024d6:	6a 30                	push   $0x30
  8024d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024db:	ff d0                	call   *%eax
  8024dd:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8024e0:	83 ec 08             	sub    $0x8,%esp
  8024e3:	ff 75 0c             	pushl  0xc(%ebp)
  8024e6:	6a 78                	push   $0x78
  8024e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024eb:	ff d0                	call   *%eax
  8024ed:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8024f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8024f3:	83 c0 04             	add    $0x4,%eax
  8024f6:	89 45 14             	mov    %eax,0x14(%ebp)
  8024f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8024fc:	83 e8 04             	sub    $0x4,%eax
  8024ff:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802501:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802504:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80250b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802512:	eb 1f                	jmp    802533 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802514:	83 ec 08             	sub    $0x8,%esp
  802517:	ff 75 e8             	pushl  -0x18(%ebp)
  80251a:	8d 45 14             	lea    0x14(%ebp),%eax
  80251d:	50                   	push   %eax
  80251e:	e8 e7 fb ff ff       	call   80210a <getuint>
  802523:	83 c4 10             	add    $0x10,%esp
  802526:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802529:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80252c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802533:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802537:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80253a:	83 ec 04             	sub    $0x4,%esp
  80253d:	52                   	push   %edx
  80253e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802541:	50                   	push   %eax
  802542:	ff 75 f4             	pushl  -0xc(%ebp)
  802545:	ff 75 f0             	pushl  -0x10(%ebp)
  802548:	ff 75 0c             	pushl  0xc(%ebp)
  80254b:	ff 75 08             	pushl  0x8(%ebp)
  80254e:	e8 00 fb ff ff       	call   802053 <printnum>
  802553:	83 c4 20             	add    $0x20,%esp
			break;
  802556:	eb 46                	jmp    80259e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802558:	83 ec 08             	sub    $0x8,%esp
  80255b:	ff 75 0c             	pushl  0xc(%ebp)
  80255e:	53                   	push   %ebx
  80255f:	8b 45 08             	mov    0x8(%ebp),%eax
  802562:	ff d0                	call   *%eax
  802564:	83 c4 10             	add    $0x10,%esp
			break;
  802567:	eb 35                	jmp    80259e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802569:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802570:	eb 2c                	jmp    80259e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802572:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802579:	eb 23                	jmp    80259e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80257b:	83 ec 08             	sub    $0x8,%esp
  80257e:	ff 75 0c             	pushl  0xc(%ebp)
  802581:	6a 25                	push   $0x25
  802583:	8b 45 08             	mov    0x8(%ebp),%eax
  802586:	ff d0                	call   *%eax
  802588:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80258b:	ff 4d 10             	decl   0x10(%ebp)
  80258e:	eb 03                	jmp    802593 <vprintfmt+0x3c3>
  802590:	ff 4d 10             	decl   0x10(%ebp)
  802593:	8b 45 10             	mov    0x10(%ebp),%eax
  802596:	48                   	dec    %eax
  802597:	8a 00                	mov    (%eax),%al
  802599:	3c 25                	cmp    $0x25,%al
  80259b:	75 f3                	jne    802590 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80259d:	90                   	nop
		}
	}
  80259e:	e9 35 fc ff ff       	jmp    8021d8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8025a3:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8025a4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025a7:	5b                   	pop    %ebx
  8025a8:	5e                   	pop    %esi
  8025a9:	5d                   	pop    %ebp
  8025aa:	c3                   	ret    

008025ab <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8025ab:	55                   	push   %ebp
  8025ac:	89 e5                	mov    %esp,%ebp
  8025ae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8025b1:	8d 45 10             	lea    0x10(%ebp),%eax
  8025b4:	83 c0 04             	add    $0x4,%eax
  8025b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8025ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8025bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8025c0:	50                   	push   %eax
  8025c1:	ff 75 0c             	pushl  0xc(%ebp)
  8025c4:	ff 75 08             	pushl  0x8(%ebp)
  8025c7:	e8 04 fc ff ff       	call   8021d0 <vprintfmt>
  8025cc:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8025cf:	90                   	nop
  8025d0:	c9                   	leave  
  8025d1:	c3                   	ret    

008025d2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8025d2:	55                   	push   %ebp
  8025d3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8025d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025d8:	8b 40 08             	mov    0x8(%eax),%eax
  8025db:	8d 50 01             	lea    0x1(%eax),%edx
  8025de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8025e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e7:	8b 10                	mov    (%eax),%edx
  8025e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ec:	8b 40 04             	mov    0x4(%eax),%eax
  8025ef:	39 c2                	cmp    %eax,%edx
  8025f1:	73 12                	jae    802605 <sprintputch+0x33>
		*b->buf++ = ch;
  8025f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f6:	8b 00                	mov    (%eax),%eax
  8025f8:	8d 48 01             	lea    0x1(%eax),%ecx
  8025fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025fe:	89 0a                	mov    %ecx,(%edx)
  802600:	8b 55 08             	mov    0x8(%ebp),%edx
  802603:	88 10                	mov    %dl,(%eax)
}
  802605:	90                   	nop
  802606:	5d                   	pop    %ebp
  802607:	c3                   	ret    

00802608 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802608:	55                   	push   %ebp
  802609:	89 e5                	mov    %esp,%ebp
  80260b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80260e:	8b 45 08             	mov    0x8(%ebp),%eax
  802611:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802614:	8b 45 0c             	mov    0xc(%ebp),%eax
  802617:	8d 50 ff             	lea    -0x1(%eax),%edx
  80261a:	8b 45 08             	mov    0x8(%ebp),%eax
  80261d:	01 d0                	add    %edx,%eax
  80261f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802622:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802629:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80262d:	74 06                	je     802635 <vsnprintf+0x2d>
  80262f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802633:	7f 07                	jg     80263c <vsnprintf+0x34>
		return -E_INVAL;
  802635:	b8 03 00 00 00       	mov    $0x3,%eax
  80263a:	eb 20                	jmp    80265c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80263c:	ff 75 14             	pushl  0x14(%ebp)
  80263f:	ff 75 10             	pushl  0x10(%ebp)
  802642:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802645:	50                   	push   %eax
  802646:	68 d2 25 80 00       	push   $0x8025d2
  80264b:	e8 80 fb ff ff       	call   8021d0 <vprintfmt>
  802650:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802653:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802656:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802659:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80265c:	c9                   	leave  
  80265d:	c3                   	ret    

0080265e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80265e:	55                   	push   %ebp
  80265f:	89 e5                	mov    %esp,%ebp
  802661:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802664:	8d 45 10             	lea    0x10(%ebp),%eax
  802667:	83 c0 04             	add    $0x4,%eax
  80266a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80266d:	8b 45 10             	mov    0x10(%ebp),%eax
  802670:	ff 75 f4             	pushl  -0xc(%ebp)
  802673:	50                   	push   %eax
  802674:	ff 75 0c             	pushl  0xc(%ebp)
  802677:	ff 75 08             	pushl  0x8(%ebp)
  80267a:	e8 89 ff ff ff       	call   802608 <vsnprintf>
  80267f:	83 c4 10             	add    $0x10,%esp
  802682:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802685:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802688:	c9                   	leave  
  802689:	c3                   	ret    

0080268a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80268a:	55                   	push   %ebp
  80268b:	89 e5                	mov    %esp,%ebp
  80268d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802690:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802697:	eb 06                	jmp    80269f <strlen+0x15>
		n++;
  802699:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80269c:	ff 45 08             	incl   0x8(%ebp)
  80269f:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a2:	8a 00                	mov    (%eax),%al
  8026a4:	84 c0                	test   %al,%al
  8026a6:	75 f1                	jne    802699 <strlen+0xf>
		n++;
	return n;
  8026a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026ab:	c9                   	leave  
  8026ac:	c3                   	ret    

008026ad <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8026ad:	55                   	push   %ebp
  8026ae:	89 e5                	mov    %esp,%ebp
  8026b0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026b3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026ba:	eb 09                	jmp    8026c5 <strnlen+0x18>
		n++;
  8026bc:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026bf:	ff 45 08             	incl   0x8(%ebp)
  8026c2:	ff 4d 0c             	decl   0xc(%ebp)
  8026c5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026c9:	74 09                	je     8026d4 <strnlen+0x27>
  8026cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ce:	8a 00                	mov    (%eax),%al
  8026d0:	84 c0                	test   %al,%al
  8026d2:	75 e8                	jne    8026bc <strnlen+0xf>
		n++;
	return n;
  8026d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026d7:	c9                   	leave  
  8026d8:	c3                   	ret    

008026d9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8026d9:	55                   	push   %ebp
  8026da:	89 e5                	mov    %esp,%ebp
  8026dc:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8026df:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8026e5:	90                   	nop
  8026e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e9:	8d 50 01             	lea    0x1(%eax),%edx
  8026ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8026ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026f2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8026f5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8026f8:	8a 12                	mov    (%edx),%dl
  8026fa:	88 10                	mov    %dl,(%eax)
  8026fc:	8a 00                	mov    (%eax),%al
  8026fe:	84 c0                	test   %al,%al
  802700:	75 e4                	jne    8026e6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802702:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802705:	c9                   	leave  
  802706:	c3                   	ret    

00802707 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802707:	55                   	push   %ebp
  802708:	89 e5                	mov    %esp,%ebp
  80270a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80270d:	8b 45 08             	mov    0x8(%ebp),%eax
  802710:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802713:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80271a:	eb 1f                	jmp    80273b <strncpy+0x34>
		*dst++ = *src;
  80271c:	8b 45 08             	mov    0x8(%ebp),%eax
  80271f:	8d 50 01             	lea    0x1(%eax),%edx
  802722:	89 55 08             	mov    %edx,0x8(%ebp)
  802725:	8b 55 0c             	mov    0xc(%ebp),%edx
  802728:	8a 12                	mov    (%edx),%dl
  80272a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80272c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80272f:	8a 00                	mov    (%eax),%al
  802731:	84 c0                	test   %al,%al
  802733:	74 03                	je     802738 <strncpy+0x31>
			src++;
  802735:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802738:	ff 45 fc             	incl   -0x4(%ebp)
  80273b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80273e:	3b 45 10             	cmp    0x10(%ebp),%eax
  802741:	72 d9                	jb     80271c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802743:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
  80274b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80274e:	8b 45 08             	mov    0x8(%ebp),%eax
  802751:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802754:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802758:	74 30                	je     80278a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80275a:	eb 16                	jmp    802772 <strlcpy+0x2a>
			*dst++ = *src++;
  80275c:	8b 45 08             	mov    0x8(%ebp),%eax
  80275f:	8d 50 01             	lea    0x1(%eax),%edx
  802762:	89 55 08             	mov    %edx,0x8(%ebp)
  802765:	8b 55 0c             	mov    0xc(%ebp),%edx
  802768:	8d 4a 01             	lea    0x1(%edx),%ecx
  80276b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80276e:	8a 12                	mov    (%edx),%dl
  802770:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802772:	ff 4d 10             	decl   0x10(%ebp)
  802775:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802779:	74 09                	je     802784 <strlcpy+0x3c>
  80277b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80277e:	8a 00                	mov    (%eax),%al
  802780:	84 c0                	test   %al,%al
  802782:	75 d8                	jne    80275c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802784:	8b 45 08             	mov    0x8(%ebp),%eax
  802787:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80278a:	8b 55 08             	mov    0x8(%ebp),%edx
  80278d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802790:	29 c2                	sub    %eax,%edx
  802792:	89 d0                	mov    %edx,%eax
}
  802794:	c9                   	leave  
  802795:	c3                   	ret    

00802796 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802796:	55                   	push   %ebp
  802797:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802799:	eb 06                	jmp    8027a1 <strcmp+0xb>
		p++, q++;
  80279b:	ff 45 08             	incl   0x8(%ebp)
  80279e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8027a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a4:	8a 00                	mov    (%eax),%al
  8027a6:	84 c0                	test   %al,%al
  8027a8:	74 0e                	je     8027b8 <strcmp+0x22>
  8027aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ad:	8a 10                	mov    (%eax),%dl
  8027af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027b2:	8a 00                	mov    (%eax),%al
  8027b4:	38 c2                	cmp    %al,%dl
  8027b6:	74 e3                	je     80279b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8027b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bb:	8a 00                	mov    (%eax),%al
  8027bd:	0f b6 d0             	movzbl %al,%edx
  8027c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027c3:	8a 00                	mov    (%eax),%al
  8027c5:	0f b6 c0             	movzbl %al,%eax
  8027c8:	29 c2                	sub    %eax,%edx
  8027ca:	89 d0                	mov    %edx,%eax
}
  8027cc:	5d                   	pop    %ebp
  8027cd:	c3                   	ret    

008027ce <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8027ce:	55                   	push   %ebp
  8027cf:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8027d1:	eb 09                	jmp    8027dc <strncmp+0xe>
		n--, p++, q++;
  8027d3:	ff 4d 10             	decl   0x10(%ebp)
  8027d6:	ff 45 08             	incl   0x8(%ebp)
  8027d9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8027dc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027e0:	74 17                	je     8027f9 <strncmp+0x2b>
  8027e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e5:	8a 00                	mov    (%eax),%al
  8027e7:	84 c0                	test   %al,%al
  8027e9:	74 0e                	je     8027f9 <strncmp+0x2b>
  8027eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ee:	8a 10                	mov    (%eax),%dl
  8027f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f3:	8a 00                	mov    (%eax),%al
  8027f5:	38 c2                	cmp    %al,%dl
  8027f7:	74 da                	je     8027d3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8027f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027fd:	75 07                	jne    802806 <strncmp+0x38>
		return 0;
  8027ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802804:	eb 14                	jmp    80281a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	8a 00                	mov    (%eax),%al
  80280b:	0f b6 d0             	movzbl %al,%edx
  80280e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802811:	8a 00                	mov    (%eax),%al
  802813:	0f b6 c0             	movzbl %al,%eax
  802816:	29 c2                	sub    %eax,%edx
  802818:	89 d0                	mov    %edx,%eax
}
  80281a:	5d                   	pop    %ebp
  80281b:	c3                   	ret    

0080281c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80281c:	55                   	push   %ebp
  80281d:	89 e5                	mov    %esp,%ebp
  80281f:	83 ec 04             	sub    $0x4,%esp
  802822:	8b 45 0c             	mov    0xc(%ebp),%eax
  802825:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802828:	eb 12                	jmp    80283c <strchr+0x20>
		if (*s == c)
  80282a:	8b 45 08             	mov    0x8(%ebp),%eax
  80282d:	8a 00                	mov    (%eax),%al
  80282f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802832:	75 05                	jne    802839 <strchr+0x1d>
			return (char *) s;
  802834:	8b 45 08             	mov    0x8(%ebp),%eax
  802837:	eb 11                	jmp    80284a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802839:	ff 45 08             	incl   0x8(%ebp)
  80283c:	8b 45 08             	mov    0x8(%ebp),%eax
  80283f:	8a 00                	mov    (%eax),%al
  802841:	84 c0                	test   %al,%al
  802843:	75 e5                	jne    80282a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802845:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80284a:	c9                   	leave  
  80284b:	c3                   	ret    

0080284c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80284c:	55                   	push   %ebp
  80284d:	89 e5                	mov    %esp,%ebp
  80284f:	83 ec 04             	sub    $0x4,%esp
  802852:	8b 45 0c             	mov    0xc(%ebp),%eax
  802855:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802858:	eb 0d                	jmp    802867 <strfind+0x1b>
		if (*s == c)
  80285a:	8b 45 08             	mov    0x8(%ebp),%eax
  80285d:	8a 00                	mov    (%eax),%al
  80285f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802862:	74 0e                	je     802872 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802864:	ff 45 08             	incl   0x8(%ebp)
  802867:	8b 45 08             	mov    0x8(%ebp),%eax
  80286a:	8a 00                	mov    (%eax),%al
  80286c:	84 c0                	test   %al,%al
  80286e:	75 ea                	jne    80285a <strfind+0xe>
  802870:	eb 01                	jmp    802873 <strfind+0x27>
		if (*s == c)
			break;
  802872:	90                   	nop
	return (char *) s;
  802873:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802876:	c9                   	leave  
  802877:	c3                   	ret    

00802878 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802878:	55                   	push   %ebp
  802879:	89 e5                	mov    %esp,%ebp
  80287b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80287e:	8b 45 08             	mov    0x8(%ebp),%eax
  802881:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802884:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802888:	76 63                	jbe    8028ed <memset+0x75>
		uint64 data_block = c;
  80288a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80288d:	99                   	cltd   
  80288e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802891:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802894:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802897:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80289a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80289e:	c1 e0 08             	shl    $0x8,%eax
  8028a1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028a4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8028a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028ad:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8028b1:	c1 e0 10             	shl    $0x10,%eax
  8028b4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028b7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8028ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c0:	89 c2                	mov    %eax,%edx
  8028c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8028c7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028ca:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8028cd:	eb 18                	jmp    8028e7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8028cf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8028d2:	8d 41 08             	lea    0x8(%ecx),%eax
  8028d5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8028d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028de:	89 01                	mov    %eax,(%ecx)
  8028e0:	89 51 04             	mov    %edx,0x4(%ecx)
  8028e3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8028e7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028eb:	77 e2                	ja     8028cf <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8028ed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028f1:	74 23                	je     802916 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8028f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8028f9:	eb 0e                	jmp    802909 <memset+0x91>
			*p8++ = (uint8)c;
  8028fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028fe:	8d 50 01             	lea    0x1(%eax),%edx
  802901:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802904:	8b 55 0c             	mov    0xc(%ebp),%edx
  802907:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802909:	8b 45 10             	mov    0x10(%ebp),%eax
  80290c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80290f:	89 55 10             	mov    %edx,0x10(%ebp)
  802912:	85 c0                	test   %eax,%eax
  802914:	75 e5                	jne    8028fb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802916:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802919:	c9                   	leave  
  80291a:	c3                   	ret    

0080291b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80291b:	55                   	push   %ebp
  80291c:	89 e5                	mov    %esp,%ebp
  80291e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802921:	8b 45 0c             	mov    0xc(%ebp),%eax
  802924:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802927:	8b 45 08             	mov    0x8(%ebp),%eax
  80292a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80292d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802931:	76 24                	jbe    802957 <memcpy+0x3c>
		while(n >= 8){
  802933:	eb 1c                	jmp    802951 <memcpy+0x36>
			*d64 = *s64;
  802935:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802938:	8b 50 04             	mov    0x4(%eax),%edx
  80293b:	8b 00                	mov    (%eax),%eax
  80293d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802940:	89 01                	mov    %eax,(%ecx)
  802942:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802945:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802949:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80294d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802951:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802955:	77 de                	ja     802935 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802957:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80295b:	74 31                	je     80298e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80295d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802960:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802963:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802966:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802969:	eb 16                	jmp    802981 <memcpy+0x66>
			*d8++ = *s8++;
  80296b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296e:	8d 50 01             	lea    0x1(%eax),%edx
  802971:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802974:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802977:	8d 4a 01             	lea    0x1(%edx),%ecx
  80297a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80297d:	8a 12                	mov    (%edx),%dl
  80297f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802981:	8b 45 10             	mov    0x10(%ebp),%eax
  802984:	8d 50 ff             	lea    -0x1(%eax),%edx
  802987:	89 55 10             	mov    %edx,0x10(%ebp)
  80298a:	85 c0                	test   %eax,%eax
  80298c:	75 dd                	jne    80296b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80298e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802991:	c9                   	leave  
  802992:	c3                   	ret    

00802993 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802993:	55                   	push   %ebp
  802994:	89 e5                	mov    %esp,%ebp
  802996:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802999:	8b 45 0c             	mov    0xc(%ebp),%eax
  80299c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80299f:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8029a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029ab:	73 50                	jae    8029fd <memmove+0x6a>
  8029ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8029b3:	01 d0                	add    %edx,%eax
  8029b5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029b8:	76 43                	jbe    8029fd <memmove+0x6a>
		s += n;
  8029ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8029bd:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8029c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8029c3:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8029c6:	eb 10                	jmp    8029d8 <memmove+0x45>
			*--d = *--s;
  8029c8:	ff 4d f8             	decl   -0x8(%ebp)
  8029cb:	ff 4d fc             	decl   -0x4(%ebp)
  8029ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d1:	8a 10                	mov    (%eax),%dl
  8029d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029d6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8029d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8029db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029de:	89 55 10             	mov    %edx,0x10(%ebp)
  8029e1:	85 c0                	test   %eax,%eax
  8029e3:	75 e3                	jne    8029c8 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8029e5:	eb 23                	jmp    802a0a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8029e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029ea:	8d 50 01             	lea    0x1(%eax),%edx
  8029ed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8029f0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029f3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029f6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8029f9:	8a 12                	mov    (%edx),%dl
  8029fb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8029fd:	8b 45 10             	mov    0x10(%ebp),%eax
  802a00:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a03:	89 55 10             	mov    %edx,0x10(%ebp)
  802a06:	85 c0                	test   %eax,%eax
  802a08:	75 dd                	jne    8029e7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a0a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a0d:	c9                   	leave  
  802a0e:	c3                   	ret    

00802a0f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a0f:	55                   	push   %ebp
  802a10:	89 e5                	mov    %esp,%ebp
  802a12:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a15:	8b 45 08             	mov    0x8(%ebp),%eax
  802a18:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a21:	eb 2a                	jmp    802a4d <memcmp+0x3e>
		if (*s1 != *s2)
  802a23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a26:	8a 10                	mov    (%eax),%dl
  802a28:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a2b:	8a 00                	mov    (%eax),%al
  802a2d:	38 c2                	cmp    %al,%dl
  802a2f:	74 16                	je     802a47 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a31:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a34:	8a 00                	mov    (%eax),%al
  802a36:	0f b6 d0             	movzbl %al,%edx
  802a39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a3c:	8a 00                	mov    (%eax),%al
  802a3e:	0f b6 c0             	movzbl %al,%eax
  802a41:	29 c2                	sub    %eax,%edx
  802a43:	89 d0                	mov    %edx,%eax
  802a45:	eb 18                	jmp    802a5f <memcmp+0x50>
		s1++, s2++;
  802a47:	ff 45 fc             	incl   -0x4(%ebp)
  802a4a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802a4d:	8b 45 10             	mov    0x10(%ebp),%eax
  802a50:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a53:	89 55 10             	mov    %edx,0x10(%ebp)
  802a56:	85 c0                	test   %eax,%eax
  802a58:	75 c9                	jne    802a23 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802a5a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a5f:	c9                   	leave  
  802a60:	c3                   	ret    

00802a61 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802a61:	55                   	push   %ebp
  802a62:	89 e5                	mov    %esp,%ebp
  802a64:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802a67:	8b 55 08             	mov    0x8(%ebp),%edx
  802a6a:	8b 45 10             	mov    0x10(%ebp),%eax
  802a6d:	01 d0                	add    %edx,%eax
  802a6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802a72:	eb 15                	jmp    802a89 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802a74:	8b 45 08             	mov    0x8(%ebp),%eax
  802a77:	8a 00                	mov    (%eax),%al
  802a79:	0f b6 d0             	movzbl %al,%edx
  802a7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a7f:	0f b6 c0             	movzbl %al,%eax
  802a82:	39 c2                	cmp    %eax,%edx
  802a84:	74 0d                	je     802a93 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802a86:	ff 45 08             	incl   0x8(%ebp)
  802a89:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802a8f:	72 e3                	jb     802a74 <memfind+0x13>
  802a91:	eb 01                	jmp    802a94 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802a93:	90                   	nop
	return (void *) s;
  802a94:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a97:	c9                   	leave  
  802a98:	c3                   	ret    

00802a99 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802a99:	55                   	push   %ebp
  802a9a:	89 e5                	mov    %esp,%ebp
  802a9c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802a9f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802aa6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802aad:	eb 03                	jmp    802ab2 <strtol+0x19>
		s++;
  802aaf:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab5:	8a 00                	mov    (%eax),%al
  802ab7:	3c 20                	cmp    $0x20,%al
  802ab9:	74 f4                	je     802aaf <strtol+0x16>
  802abb:	8b 45 08             	mov    0x8(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	3c 09                	cmp    $0x9,%al
  802ac2:	74 eb                	je     802aaf <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac7:	8a 00                	mov    (%eax),%al
  802ac9:	3c 2b                	cmp    $0x2b,%al
  802acb:	75 05                	jne    802ad2 <strtol+0x39>
		s++;
  802acd:	ff 45 08             	incl   0x8(%ebp)
  802ad0:	eb 13                	jmp    802ae5 <strtol+0x4c>
	else if (*s == '-')
  802ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad5:	8a 00                	mov    (%eax),%al
  802ad7:	3c 2d                	cmp    $0x2d,%al
  802ad9:	75 0a                	jne    802ae5 <strtol+0x4c>
		s++, neg = 1;
  802adb:	ff 45 08             	incl   0x8(%ebp)
  802ade:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802ae5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ae9:	74 06                	je     802af1 <strtol+0x58>
  802aeb:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802aef:	75 20                	jne    802b11 <strtol+0x78>
  802af1:	8b 45 08             	mov    0x8(%ebp),%eax
  802af4:	8a 00                	mov    (%eax),%al
  802af6:	3c 30                	cmp    $0x30,%al
  802af8:	75 17                	jne    802b11 <strtol+0x78>
  802afa:	8b 45 08             	mov    0x8(%ebp),%eax
  802afd:	40                   	inc    %eax
  802afe:	8a 00                	mov    (%eax),%al
  802b00:	3c 78                	cmp    $0x78,%al
  802b02:	75 0d                	jne    802b11 <strtol+0x78>
		s += 2, base = 16;
  802b04:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b08:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b0f:	eb 28                	jmp    802b39 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b11:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b15:	75 15                	jne    802b2c <strtol+0x93>
  802b17:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1a:	8a 00                	mov    (%eax),%al
  802b1c:	3c 30                	cmp    $0x30,%al
  802b1e:	75 0c                	jne    802b2c <strtol+0x93>
		s++, base = 8;
  802b20:	ff 45 08             	incl   0x8(%ebp)
  802b23:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b2a:	eb 0d                	jmp    802b39 <strtol+0xa0>
	else if (base == 0)
  802b2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b30:	75 07                	jne    802b39 <strtol+0xa0>
		base = 10;
  802b32:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b39:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3c:	8a 00                	mov    (%eax),%al
  802b3e:	3c 2f                	cmp    $0x2f,%al
  802b40:	7e 19                	jle    802b5b <strtol+0xc2>
  802b42:	8b 45 08             	mov    0x8(%ebp),%eax
  802b45:	8a 00                	mov    (%eax),%al
  802b47:	3c 39                	cmp    $0x39,%al
  802b49:	7f 10                	jg     802b5b <strtol+0xc2>
			dig = *s - '0';
  802b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4e:	8a 00                	mov    (%eax),%al
  802b50:	0f be c0             	movsbl %al,%eax
  802b53:	83 e8 30             	sub    $0x30,%eax
  802b56:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b59:	eb 42                	jmp    802b9d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b5e:	8a 00                	mov    (%eax),%al
  802b60:	3c 60                	cmp    $0x60,%al
  802b62:	7e 19                	jle    802b7d <strtol+0xe4>
  802b64:	8b 45 08             	mov    0x8(%ebp),%eax
  802b67:	8a 00                	mov    (%eax),%al
  802b69:	3c 7a                	cmp    $0x7a,%al
  802b6b:	7f 10                	jg     802b7d <strtol+0xe4>
			dig = *s - 'a' + 10;
  802b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b70:	8a 00                	mov    (%eax),%al
  802b72:	0f be c0             	movsbl %al,%eax
  802b75:	83 e8 57             	sub    $0x57,%eax
  802b78:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b7b:	eb 20                	jmp    802b9d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b80:	8a 00                	mov    (%eax),%al
  802b82:	3c 40                	cmp    $0x40,%al
  802b84:	7e 39                	jle    802bbf <strtol+0x126>
  802b86:	8b 45 08             	mov    0x8(%ebp),%eax
  802b89:	8a 00                	mov    (%eax),%al
  802b8b:	3c 5a                	cmp    $0x5a,%al
  802b8d:	7f 30                	jg     802bbf <strtol+0x126>
			dig = *s - 'A' + 10;
  802b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b92:	8a 00                	mov    (%eax),%al
  802b94:	0f be c0             	movsbl %al,%eax
  802b97:	83 e8 37             	sub    $0x37,%eax
  802b9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802b9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ba0:	3b 45 10             	cmp    0x10(%ebp),%eax
  802ba3:	7d 19                	jge    802bbe <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ba5:	ff 45 08             	incl   0x8(%ebp)
  802ba8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bab:	0f af 45 10          	imul   0x10(%ebp),%eax
  802baf:	89 c2                	mov    %eax,%edx
  802bb1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bb4:	01 d0                	add    %edx,%eax
  802bb6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802bb9:	e9 7b ff ff ff       	jmp    802b39 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802bbe:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802bbf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bc3:	74 08                	je     802bcd <strtol+0x134>
		*endptr = (char *) s;
  802bc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bc8:	8b 55 08             	mov    0x8(%ebp),%edx
  802bcb:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802bcd:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802bd1:	74 07                	je     802bda <strtol+0x141>
  802bd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bd6:	f7 d8                	neg    %eax
  802bd8:	eb 03                	jmp    802bdd <strtol+0x144>
  802bda:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802bdd:	c9                   	leave  
  802bde:	c3                   	ret    

00802bdf <ltostr>:

void
ltostr(long value, char *str)
{
  802bdf:	55                   	push   %ebp
  802be0:	89 e5                	mov    %esp,%ebp
  802be2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802be5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802bec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802bf3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf7:	79 13                	jns    802c0c <ltostr+0x2d>
	{
		neg = 1;
  802bf9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c00:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c03:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c06:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c09:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c14:	99                   	cltd   
  802c15:	f7 f9                	idiv   %ecx
  802c17:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c1d:	8d 50 01             	lea    0x1(%eax),%edx
  802c20:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c23:	89 c2                	mov    %eax,%edx
  802c25:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c28:	01 d0                	add    %edx,%eax
  802c2a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c2d:	83 c2 30             	add    $0x30,%edx
  802c30:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c32:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c35:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c3a:	f7 e9                	imul   %ecx
  802c3c:	c1 fa 02             	sar    $0x2,%edx
  802c3f:	89 c8                	mov    %ecx,%eax
  802c41:	c1 f8 1f             	sar    $0x1f,%eax
  802c44:	29 c2                	sub    %eax,%edx
  802c46:	89 d0                	mov    %edx,%eax
  802c48:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802c4b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c4f:	75 bb                	jne    802c0c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802c51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802c58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c5b:	48                   	dec    %eax
  802c5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802c5f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c63:	74 3d                	je     802ca2 <ltostr+0xc3>
		start = 1 ;
  802c65:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802c6c:	eb 34                	jmp    802ca2 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802c6e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c71:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c74:	01 d0                	add    %edx,%eax
  802c76:	8a 00                	mov    (%eax),%al
  802c78:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c81:	01 c2                	add    %eax,%edx
  802c83:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802c86:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c89:	01 c8                	add    %ecx,%eax
  802c8b:	8a 00                	mov    (%eax),%al
  802c8d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802c8f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c92:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c95:	01 c2                	add    %eax,%edx
  802c97:	8a 45 eb             	mov    -0x15(%ebp),%al
  802c9a:	88 02                	mov    %al,(%edx)
		start++ ;
  802c9c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802c9f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ca2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ca8:	7c c4                	jl     802c6e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802caa:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cb0:	01 d0                	add    %edx,%eax
  802cb2:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802cb5:	90                   	nop
  802cb6:	c9                   	leave  
  802cb7:	c3                   	ret    

00802cb8 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802cb8:	55                   	push   %ebp
  802cb9:	89 e5                	mov    %esp,%ebp
  802cbb:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802cbe:	ff 75 08             	pushl  0x8(%ebp)
  802cc1:	e8 c4 f9 ff ff       	call   80268a <strlen>
  802cc6:	83 c4 04             	add    $0x4,%esp
  802cc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ccc:	ff 75 0c             	pushl  0xc(%ebp)
  802ccf:	e8 b6 f9 ff ff       	call   80268a <strlen>
  802cd4:	83 c4 04             	add    $0x4,%esp
  802cd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802cda:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802ce1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802ce8:	eb 17                	jmp    802d01 <strcconcat+0x49>
		final[s] = str1[s] ;
  802cea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ced:	8b 45 10             	mov    0x10(%ebp),%eax
  802cf0:	01 c2                	add    %eax,%edx
  802cf2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802cf5:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf8:	01 c8                	add    %ecx,%eax
  802cfa:	8a 00                	mov    (%eax),%al
  802cfc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802cfe:	ff 45 fc             	incl   -0x4(%ebp)
  802d01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d04:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d07:	7c e1                	jl     802cea <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d09:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d10:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d17:	eb 1f                	jmp    802d38 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d1c:	8d 50 01             	lea    0x1(%eax),%edx
  802d1f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d22:	89 c2                	mov    %eax,%edx
  802d24:	8b 45 10             	mov    0x10(%ebp),%eax
  802d27:	01 c2                	add    %eax,%edx
  802d29:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d2f:	01 c8                	add    %ecx,%eax
  802d31:	8a 00                	mov    (%eax),%al
  802d33:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d35:	ff 45 f8             	incl   -0x8(%ebp)
  802d38:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d3e:	7c d9                	jl     802d19 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802d40:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d43:	8b 45 10             	mov    0x10(%ebp),%eax
  802d46:	01 d0                	add    %edx,%eax
  802d48:	c6 00 00             	movb   $0x0,(%eax)
}
  802d4b:	90                   	nop
  802d4c:	c9                   	leave  
  802d4d:	c3                   	ret    

00802d4e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802d4e:	55                   	push   %ebp
  802d4f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802d51:	8b 45 14             	mov    0x14(%ebp),%eax
  802d54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802d5a:	8b 45 14             	mov    0x14(%ebp),%eax
  802d5d:	8b 00                	mov    (%eax),%eax
  802d5f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d66:	8b 45 10             	mov    0x10(%ebp),%eax
  802d69:	01 d0                	add    %edx,%eax
  802d6b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d71:	eb 0c                	jmp    802d7f <strsplit+0x31>
			*string++ = 0;
  802d73:	8b 45 08             	mov    0x8(%ebp),%eax
  802d76:	8d 50 01             	lea    0x1(%eax),%edx
  802d79:	89 55 08             	mov    %edx,0x8(%ebp)
  802d7c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d82:	8a 00                	mov    (%eax),%al
  802d84:	84 c0                	test   %al,%al
  802d86:	74 18                	je     802da0 <strsplit+0x52>
  802d88:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8b:	8a 00                	mov    (%eax),%al
  802d8d:	0f be c0             	movsbl %al,%eax
  802d90:	50                   	push   %eax
  802d91:	ff 75 0c             	pushl  0xc(%ebp)
  802d94:	e8 83 fa ff ff       	call   80281c <strchr>
  802d99:	83 c4 08             	add    $0x8,%esp
  802d9c:	85 c0                	test   %eax,%eax
  802d9e:	75 d3                	jne    802d73 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802da0:	8b 45 08             	mov    0x8(%ebp),%eax
  802da3:	8a 00                	mov    (%eax),%al
  802da5:	84 c0                	test   %al,%al
  802da7:	74 5a                	je     802e03 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802da9:	8b 45 14             	mov    0x14(%ebp),%eax
  802dac:	8b 00                	mov    (%eax),%eax
  802dae:	83 f8 0f             	cmp    $0xf,%eax
  802db1:	75 07                	jne    802dba <strsplit+0x6c>
		{
			return 0;
  802db3:	b8 00 00 00 00       	mov    $0x0,%eax
  802db8:	eb 66                	jmp    802e20 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802dba:	8b 45 14             	mov    0x14(%ebp),%eax
  802dbd:	8b 00                	mov    (%eax),%eax
  802dbf:	8d 48 01             	lea    0x1(%eax),%ecx
  802dc2:	8b 55 14             	mov    0x14(%ebp),%edx
  802dc5:	89 0a                	mov    %ecx,(%edx)
  802dc7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dce:	8b 45 10             	mov    0x10(%ebp),%eax
  802dd1:	01 c2                	add    %eax,%edx
  802dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802dd8:	eb 03                	jmp    802ddd <strsplit+0x8f>
			string++;
  802dda:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  802de0:	8a 00                	mov    (%eax),%al
  802de2:	84 c0                	test   %al,%al
  802de4:	74 8b                	je     802d71 <strsplit+0x23>
  802de6:	8b 45 08             	mov    0x8(%ebp),%eax
  802de9:	8a 00                	mov    (%eax),%al
  802deb:	0f be c0             	movsbl %al,%eax
  802dee:	50                   	push   %eax
  802def:	ff 75 0c             	pushl  0xc(%ebp)
  802df2:	e8 25 fa ff ff       	call   80281c <strchr>
  802df7:	83 c4 08             	add    $0x8,%esp
  802dfa:	85 c0                	test   %eax,%eax
  802dfc:	74 dc                	je     802dda <strsplit+0x8c>
			string++;
	}
  802dfe:	e9 6e ff ff ff       	jmp    802d71 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e03:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e04:	8b 45 14             	mov    0x14(%ebp),%eax
  802e07:	8b 00                	mov    (%eax),%eax
  802e09:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e10:	8b 45 10             	mov    0x10(%ebp),%eax
  802e13:	01 d0                	add    %edx,%eax
  802e15:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e1b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e20:	c9                   	leave  
  802e21:	c3                   	ret    

00802e22 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e22:	55                   	push   %ebp
  802e23:	89 e5                	mov    %esp,%ebp
  802e25:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e28:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e2e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e35:	eb 4a                	jmp    802e81 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3d:	01 c2                	add    %eax,%edx
  802e3f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e42:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e45:	01 c8                	add    %ecx,%eax
  802e47:	8a 00                	mov    (%eax),%al
  802e49:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802e4b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e51:	01 d0                	add    %edx,%eax
  802e53:	8a 00                	mov    (%eax),%al
  802e55:	3c 40                	cmp    $0x40,%al
  802e57:	7e 25                	jle    802e7e <str2lower+0x5c>
  802e59:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e5f:	01 d0                	add    %edx,%eax
  802e61:	8a 00                	mov    (%eax),%al
  802e63:	3c 5a                	cmp    $0x5a,%al
  802e65:	7f 17                	jg     802e7e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802e67:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6d:	01 d0                	add    %edx,%eax
  802e6f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e72:	8b 55 08             	mov    0x8(%ebp),%edx
  802e75:	01 ca                	add    %ecx,%edx
  802e77:	8a 12                	mov    (%edx),%dl
  802e79:	83 c2 20             	add    $0x20,%edx
  802e7c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e7e:	ff 45 fc             	incl   -0x4(%ebp)
  802e81:	ff 75 0c             	pushl  0xc(%ebp)
  802e84:	e8 01 f8 ff ff       	call   80268a <strlen>
  802e89:	83 c4 04             	add    $0x4,%esp
  802e8c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802e8f:	7f a6                	jg     802e37 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802e91:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e94:	c9                   	leave  
  802e95:	c3                   	ret    

00802e96 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802e96:	55                   	push   %ebp
  802e97:	89 e5                	mov    %esp,%ebp
  802e99:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802e9c:	a1 10 60 80 00       	mov    0x806010,%eax
  802ea1:	85 c0                	test   %eax,%eax
  802ea3:	74 2d                	je     802ed2 <uheap_init+0x3c>
	{
		buddy_init();
  802ea5:	e8 38 0d 00 00       	call   803be2 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802eaa:	e8 e2 0b 00 00       	call   803a91 <sys_get_uheap_strategy>
  802eaf:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802eb4:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802ebb:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802ebe:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802ec5:	00 00 80 
		__firstTimeFlag = 0;
  802ec8:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802ecf:	00 00 00 
	}
}
  802ed2:	90                   	nop
  802ed3:	c9                   	leave  
  802ed4:	c3                   	ret    

00802ed5 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802ed5:	55                   	push   %ebp
  802ed6:	89 e5                	mov    %esp,%ebp
  802ed8:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802edb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ede:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802ee1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ee4:	05 00 00 00 80       	add    $0x80000000,%eax
  802ee9:	c1 e8 0c             	shr    $0xc,%eax
  802eec:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802eef:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ef2:	c9                   	leave  
  802ef3:	c3                   	ret    

00802ef4 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802ef4:	55                   	push   %ebp
  802ef5:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  802efa:	05 00 00 08 00       	add    $0x80000,%eax
  802eff:	c1 e0 0c             	shl    $0xc,%eax
}
  802f02:	5d                   	pop    %ebp
  802f03:	c3                   	ret    

00802f04 <uremgap>:

void uremgap(uint32 curgap)
{
  802f04:	55                   	push   %ebp
  802f05:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802f07:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f11:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f16:	74 1d                	je     802f35 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802f18:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1b:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f22:	8b 55 08             	mov    0x8(%ebp),%edx
  802f25:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802f2c:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802f33:	eb 0f                	jmp    802f44 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802f35:	8b 45 08             	mov    0x8(%ebp),%eax
  802f38:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f3f:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802f44:	8b 45 08             	mov    0x8(%ebp),%eax
  802f47:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f4e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f53:	74 1d                	je     802f72 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802f55:	8b 45 08             	mov    0x8(%ebp),%eax
  802f58:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802f5f:	8b 55 08             	mov    0x8(%ebp),%edx
  802f62:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802f69:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802f70:	eb 0f                	jmp    802f81 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802f72:	8b 45 08             	mov    0x8(%ebp),%eax
  802f75:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f7c:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802f81:	8b 45 08             	mov    0x8(%ebp),%eax
  802f84:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802f8b:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f92:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802f99:	00 00 00 a0 
}
  802f9d:	90                   	nop
  802f9e:	5d                   	pop    %ebp
  802f9f:	c3                   	ret    

00802fa0 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802fa0:	55                   	push   %ebp
  802fa1:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802fa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fa6:	8b 55 08             	mov    0x8(%ebp),%edx
  802fa9:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802fb0:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802fb7:	75 1a                	jne    802fd3 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802fb9:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802fbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fc2:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802fc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fcc:	a3 08 60 80 00       	mov    %eax,0x806008
  802fd1:	eb 21                	jmp    802ff4 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd6:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802fdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe0:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  802fea:	8b 55 0c             	mov    0xc(%ebp),%edx
  802fed:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802ff4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ff7:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802ffe:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803003:	74 16                	je     80301b <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  803005:	8b 45 0c             	mov    0xc(%ebp),%eax
  803008:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80300f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803012:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  803019:	eb 08                	jmp    803023 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80301b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80301e:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  803023:	90                   	nop
  803024:	5d                   	pop    %ebp
  803025:	c3                   	ret    

00803026 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803026:	55                   	push   %ebp
  803027:	89 e5                	mov    %esp,%ebp
  803029:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80302c:	83 ec 0c             	sub    $0xc,%esp
  80302f:	68 00 10 00 00       	push   $0x1000
  803034:	e8 6a 00 00 00       	call   8030a3 <malloc>
  803039:	83 c4 10             	add    $0x10,%esp
  80303c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80303f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803043:	75 07                	jne    80304c <create_buddy_space+0x26>
  803045:	b8 00 00 00 00       	mov    $0x0,%eax
  80304a:	eb 22                	jmp    80306e <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80304c:	83 ec 0c             	sub    $0xc,%esp
  80304f:	ff 75 f4             	pushl  -0xc(%ebp)
  803052:	e8 7e fe ff ff       	call   802ed5 <ugetindex>
  803057:	83 c4 10             	add    $0x10,%esp
  80305a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80305d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803060:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  803067:	01 00 00 00 
	return va;
  80306b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80306e:	c9                   	leave  
  80306f:	c3                   	ret    

00803070 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803070:	55                   	push   %ebp
  803071:	89 e5                	mov    %esp,%ebp
  803073:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803076:	ff 75 08             	pushl  0x8(%ebp)
  803079:	e8 57 fe ff ff       	call   802ed5 <ugetindex>
  80307e:	83 c4 04             	add    $0x4,%esp
  803081:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  803084:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803087:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  80308e:	00 00 00 00 
	free(va);
  803092:	83 ec 0c             	sub    $0xc,%esp
  803095:	ff 75 08             	pushl  0x8(%ebp)
  803098:	e8 4c 02 00 00       	call   8032e9 <free>
  80309d:	83 c4 10             	add    $0x10,%esp
}
  8030a0:	90                   	nop
  8030a1:	c9                   	leave  
  8030a2:	c3                   	ret    

008030a3 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8030a3:	55                   	push   %ebp
  8030a4:	89 e5                	mov    %esp,%ebp
  8030a6:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8030a9:	e8 e8 fd ff ff       	call   802e96 <uheap_init>
	if (size == 0) return NULL ;
  8030ae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030b2:	75 0a                	jne    8030be <malloc+0x1b>
  8030b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8030b9:	e9 29 02 00 00       	jmp    8032e7 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8030be:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8030c5:	77 13                	ja     8030da <malloc+0x37>
  8030c7:	83 ec 0c             	sub    $0xc,%esp
  8030ca:	ff 75 08             	pushl  0x8(%ebp)
  8030cd:	e8 ca 0b 00 00       	call   803c9c <alloc_block>
  8030d2:	83 c4 10             	add    $0x10,%esp
  8030d5:	e9 0d 02 00 00       	jmp    8032e7 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8030da:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8030e1:	76 0a                	jbe    8030ed <malloc+0x4a>
  8030e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8030e8:	e9 fa 01 00 00       	jmp    8032e7 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8030ed:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8030f4:	8b 55 08             	mov    0x8(%ebp),%edx
  8030f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030fa:	01 d0                	add    %edx,%eax
  8030fc:	48                   	dec    %eax
  8030fd:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803100:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803103:	ba 00 00 00 00       	mov    $0x0,%edx
  803108:	f7 75 ec             	divl   -0x14(%ebp)
  80310b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80310e:	29 d0                	sub    %edx,%eax
  803110:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  803113:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80311a:	a1 08 60 80 00       	mov    0x806008,%eax
  80311f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803122:	eb 4b                	jmp    80316f <malloc+0xcc>
	{
		if(usz[cur] == size){
  803124:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803127:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80312e:	3b 45 08             	cmp    0x8(%ebp),%eax
  803131:	75 08                	jne    80313b <malloc+0x98>
			mx = cur;
  803133:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803136:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803139:	eb 3d                	jmp    803178 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80313b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803142:	74 18                	je     80315c <malloc+0xb9>
  803144:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803147:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80314e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803151:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803158:	39 c2                	cmp    %eax,%edx
  80315a:	73 06                	jae    803162 <malloc+0xbf>
  80315c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803162:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803165:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80316c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80316f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803176:	75 ac                	jne    803124 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803178:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80317f:	0f 84 a3 00 00 00    	je     803228 <malloc+0x185>
  803185:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803188:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80318f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803192:	0f 86 90 00 00 00    	jbe    803228 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803198:	83 ec 0c             	sub    $0xc,%esp
  80319b:	ff 75 f0             	pushl  -0x10(%ebp)
  80319e:	e8 51 fd ff ff       	call   802ef4 <ugetaddr>
  8031a3:	83 c4 10             	add    $0x10,%esp
  8031a6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8031a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ac:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031b3:	2b 45 08             	sub    0x8(%ebp),%eax
  8031b6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8031b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bc:	c1 e8 0c             	shr    $0xc,%eax
  8031bf:	89 c2                	mov    %eax,%edx
  8031c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c4:	01 d0                	add    %edx,%eax
  8031c6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8031c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031cc:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8031d3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8031d6:	83 ec 0c             	sub    $0xc,%esp
  8031d9:	ff 75 f0             	pushl  -0x10(%ebp)
  8031dc:	e8 23 fd ff ff       	call   802f04 <uremgap>
  8031e1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8031e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8031ea:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8031f1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031f4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8031f7:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8031fe:	83 ec 08             	sub    $0x8,%esp
  803201:	ff 75 dc             	pushl  -0x24(%ebp)
  803204:	ff 75 d8             	pushl  -0x28(%ebp)
  803207:	e8 94 fd ff ff       	call   802fa0 <uaddgap>
  80320c:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80320f:	83 ec 08             	sub    $0x8,%esp
  803212:	ff 75 08             	pushl  0x8(%ebp)
  803215:	ff 75 e4             	pushl  -0x1c(%ebp)
  803218:	e8 a9 09 00 00       	call   803bc6 <sys_allocate_user_mem>
  80321d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803220:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803223:	e9 bf 00 00 00       	jmp    8032e7 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803228:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80322f:	74 51                	je     803282 <malloc+0x1df>
  803231:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803234:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80323b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80323e:	75 42                	jne    803282 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803240:	83 ec 0c             	sub    $0xc,%esp
  803243:	ff 75 f0             	pushl  -0x10(%ebp)
  803246:	e8 a9 fc ff ff       	call   802ef4 <ugetaddr>
  80324b:	83 c4 10             	add    $0x10,%esp
  80324e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803251:	83 ec 0c             	sub    $0xc,%esp
  803254:	ff 75 f0             	pushl  -0x10(%ebp)
  803257:	e8 a8 fc ff ff       	call   802f04 <uremgap>
  80325c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80325f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803262:	8b 55 08             	mov    0x8(%ebp),%edx
  803265:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80326c:	83 ec 08             	sub    $0x8,%esp
  80326f:	ff 75 08             	pushl  0x8(%ebp)
  803272:	ff 75 d4             	pushl  -0x2c(%ebp)
  803275:	e8 4c 09 00 00       	call   803bc6 <sys_allocate_user_mem>
  80327a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80327d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803280:	eb 65                	jmp    8032e7 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803282:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803287:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80328c:	29 c2                	sub    %eax,%edx
  80328e:	89 d0                	mov    %edx,%eax
  803290:	3b 45 08             	cmp    0x8(%ebp),%eax
  803293:	73 07                	jae    80329c <malloc+0x1f9>
  803295:	b8 00 00 00 00       	mov    $0x0,%eax
  80329a:	eb 4b                	jmp    8032e7 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80329c:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032a1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8032a4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032a7:	83 ec 0c             	sub    $0xc,%esp
  8032aa:	50                   	push   %eax
  8032ab:	e8 25 fc ff ff       	call   802ed5 <ugetindex>
  8032b0:	83 c4 10             	add    $0x10,%esp
  8032b3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8032b6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8032bc:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8032c3:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8032c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8032cc:	01 d0                	add    %edx,%eax
  8032ce:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8032d3:	83 ec 08             	sub    $0x8,%esp
  8032d6:	ff 75 08             	pushl  0x8(%ebp)
  8032d9:	ff 75 d0             	pushl  -0x30(%ebp)
  8032dc:	e8 e5 08 00 00       	call   803bc6 <sys_allocate_user_mem>
  8032e1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8032e4:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8032e7:	c9                   	leave  
  8032e8:	c3                   	ret    

008032e9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8032e9:	55                   	push   %ebp
  8032ea:	89 e5                	mov    %esp,%ebp
  8032ec:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8032ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8032f2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8032f5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f8:	85 c0                	test   %eax,%eax
  8032fa:	0f 89 fd 01 00 00    	jns    8034fd <free+0x214>
  803300:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803305:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803308:	0f 83 ef 01 00 00    	jae    8034fd <free+0x214>
  80330e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803312:	0f 84 e5 01 00 00    	je     8034fd <free+0x214>
	uint32 index = ugetindex((void*)va);
  803318:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80331b:	50                   	push   %eax
  80331c:	e8 b4 fb ff ff       	call   802ed5 <ugetindex>
  803321:	83 c4 04             	add    $0x4,%esp
  803324:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803327:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332a:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803331:	85 c0                	test   %eax,%eax
  803333:	74 13                	je     803348 <free+0x5f>
		free_block(virtual_address);
  803335:	83 ec 0c             	sub    $0xc,%esp
  803338:	ff 75 08             	pushl  0x8(%ebp)
  80333b:	e8 12 0e 00 00       	call   804152 <free_block>
  803340:	83 c4 10             	add    $0x10,%esp
		return;
  803343:	e9 b9 01 00 00       	jmp    803501 <free+0x218>
	}
	uint32 size = usz[index];
  803348:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803352:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803355:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803358:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80335b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803362:	a1 08 60 80 00       	mov    0x806008,%eax
  803367:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80336a:	eb 1b                	jmp    803387 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80336c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803372:	73 1e                	jae    803392 <free+0xa9>
  803374:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803377:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80337a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337d:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803384:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803387:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80338e:	75 dc                	jne    80336c <free+0x83>
  803390:	eb 01                	jmp    803393 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803392:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803393:	83 ec 08             	sub    $0x8,%esp
  803396:	ff 75 e0             	pushl  -0x20(%ebp)
  803399:	ff 75 f0             	pushl  -0x10(%ebp)
  80339c:	e8 ff fb ff ff       	call   802fa0 <uaddgap>
  8033a1:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8033a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033a7:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8033ae:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8033b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033b4:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8033bb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8033be:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8033c5:	74 55                	je     80341c <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8033c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ca:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033d1:	c1 e8 0c             	shr    $0xc,%eax
  8033d4:	89 c2                	mov    %eax,%edx
  8033d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d9:	01 d0                	add    %edx,%eax
  8033db:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8033de:	75 3c                	jne    80341c <free+0x133>
			usz[cur] += usz[nxt];
  8033e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033e3:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8033ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033ed:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033f4:	01 c2                	add    %eax,%edx
  8033f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033f9:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803400:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803403:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80340a:	00 00 00 00 
			uremgap(nxt);
  80340e:	83 ec 0c             	sub    $0xc,%esp
  803411:	ff 75 dc             	pushl  -0x24(%ebp)
  803414:	e8 eb fa ff ff       	call   802f04 <uremgap>
  803419:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80341c:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803423:	74 5b                	je     803480 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803425:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803428:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80342f:	c1 e8 0c             	shr    $0xc,%eax
  803432:	89 c2                	mov    %eax,%edx
  803434:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803437:	01 d0                	add    %edx,%eax
  803439:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80343c:	75 42                	jne    803480 <free+0x197>
			usz[prv] += usz[cur];
  80343e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803441:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803448:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80344b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803452:	01 c2                	add    %eax,%edx
  803454:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803457:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  80345e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803461:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803468:	00 00 00 00 
			uremgap(cur);
  80346c:	83 ec 0c             	sub    $0xc,%esp
  80346f:	ff 75 e0             	pushl  -0x20(%ebp)
  803472:	e8 8d fa ff ff       	call   802f04 <uremgap>
  803477:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80347a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80347d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803480:	83 ec 08             	sub    $0x8,%esp
  803483:	ff 75 e4             	pushl  -0x1c(%ebp)
  803486:	ff 75 ec             	pushl  -0x14(%ebp)
  803489:	e8 1c 07 00 00       	call   803baa <sys_free_user_mem>
  80348e:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803491:	eb 5c                	jmp    8034ef <free+0x206>
		uint32 tmp = ULastGap;
  803493:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803498:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80349b:	83 ec 0c             	sub    $0xc,%esp
  80349e:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034a1:	e8 4e fa ff ff       	call   802ef4 <ugetaddr>
  8034a6:	83 c4 10             	add    $0x10,%esp
  8034a9:	89 c2                	mov    %eax,%edx
  8034ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034ae:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8034b5:	01 c2                	add    %eax,%edx
  8034b7:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8034bc:	39 c2                	cmp    %eax,%edx
  8034be:	75 40                	jne    803500 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8034c0:	83 ec 0c             	sub    $0xc,%esp
  8034c3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034c6:	e8 29 fa ff ff       	call   802ef4 <ugetaddr>
  8034cb:	83 c4 10             	add    $0x10,%esp
  8034ce:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8034d3:	83 ec 0c             	sub    $0xc,%esp
  8034d6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034d9:	e8 26 fa ff ff       	call   802f04 <uremgap>
  8034de:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8034e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034e4:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8034eb:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8034ef:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8034f4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034f9:	75 98                	jne    803493 <free+0x1aa>
  8034fb:	eb 04                	jmp    803501 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8034fd:	90                   	nop
  8034fe:	eb 01                	jmp    803501 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803500:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803501:	c9                   	leave  
  803502:	c3                   	ret    

00803503 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803503:	55                   	push   %ebp
  803504:	89 e5                	mov    %esp,%ebp
  803506:	83 ec 38             	sub    $0x38,%esp
  803509:	8b 45 10             	mov    0x10(%ebp),%eax
  80350c:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80350f:	e8 82 f9 ff ff       	call   802e96 <uheap_init>
	if (size == 0) return NULL ;
  803514:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803518:	75 0a                	jne    803524 <smalloc+0x21>
  80351a:	b8 00 00 00 00       	mov    $0x0,%eax
  80351f:	e9 87 00 00 00       	jmp    8035ab <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803524:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80352b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80352e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803531:	01 d0                	add    %edx,%eax
  803533:	48                   	dec    %eax
  803534:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803537:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80353a:	ba 00 00 00 00       	mov    $0x0,%edx
  80353f:	f7 75 f4             	divl   -0xc(%ebp)
  803542:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803545:	29 d0                	sub    %edx,%eax
  803547:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80354a:	83 ec 0c             	sub    $0xc,%esp
  80354d:	ff 75 ec             	pushl  -0x14(%ebp)
  803550:	e8 4e fb ff ff       	call   8030a3 <malloc>
  803555:	83 c4 10             	add    $0x10,%esp
  803558:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80355b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80355f:	75 07                	jne    803568 <smalloc+0x65>
  803561:	b8 00 00 00 00       	mov    $0x0,%eax
  803566:	eb 43                	jmp    8035ab <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803568:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80356c:	ff 75 e8             	pushl  -0x18(%ebp)
  80356f:	50                   	push   %eax
  803570:	ff 75 0c             	pushl  0xc(%ebp)
  803573:	ff 75 08             	pushl  0x8(%ebp)
  803576:	e8 eb 02 00 00       	call   803866 <sys_create_shared_object>
  80357b:	83 c4 10             	add    $0x10,%esp
  80357e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803581:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803585:	74 0c                	je     803593 <smalloc+0x90>
  803587:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80358b:	74 06                	je     803593 <smalloc+0x90>
  80358d:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803591:	75 15                	jne    8035a8 <smalloc+0xa5>
		free(va);
  803593:	83 ec 0c             	sub    $0xc,%esp
  803596:	ff 75 e8             	pushl  -0x18(%ebp)
  803599:	e8 4b fd ff ff       	call   8032e9 <free>
  80359e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8035a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8035a6:	eb 03                	jmp    8035ab <smalloc+0xa8>
	}
	return va;
  8035a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8035ab:	c9                   	leave  
  8035ac:	c3                   	ret    

008035ad <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8035ad:	55                   	push   %ebp
  8035ae:	89 e5                	mov    %esp,%ebp
  8035b0:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8035b3:	e8 de f8 ff ff       	call   802e96 <uheap_init>
	//==============================================================
	int size = 0;
  8035b8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8035bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8035c2:	83 ec 04             	sub    $0x4,%esp
  8035c5:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8035c8:	52                   	push   %edx
  8035c9:	ff 75 0c             	pushl  0xc(%ebp)
  8035cc:	50                   	push   %eax
  8035cd:	e8 be 02 00 00       	call   803890 <sys_get_share_info>
  8035d2:	83 c4 10             	add    $0x10,%esp
  8035d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8035d8:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8035dc:	75 07                	jne    8035e5 <sget+0x38>
  8035de:	b8 00 00 00 00       	mov    $0x0,%eax
  8035e3:	eb 6b                	jmp    803650 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8035e5:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8035ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035ef:	89 c2                	mov    %eax,%edx
  8035f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035f4:	01 d0                	add    %edx,%eax
  8035f6:	48                   	dec    %eax
  8035f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8035fa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035fd:	ba 00 00 00 00       	mov    $0x0,%edx
  803602:	f7 75 f0             	divl   -0x10(%ebp)
  803605:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803608:	29 d0                	sub    %edx,%eax
  80360a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80360d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803610:	83 ec 0c             	sub    $0xc,%esp
  803613:	50                   	push   %eax
  803614:	e8 8a fa ff ff       	call   8030a3 <malloc>
  803619:	83 c4 10             	add    $0x10,%esp
  80361c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80361f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803623:	75 07                	jne    80362c <sget+0x7f>
  803625:	b8 00 00 00 00       	mov    $0x0,%eax
  80362a:	eb 24                	jmp    803650 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80362c:	83 ec 08             	sub    $0x8,%esp
  80362f:	ff 75 e8             	pushl  -0x18(%ebp)
  803632:	ff 75 f4             	pushl  -0xc(%ebp)
  803635:	e8 74 02 00 00       	call   8038ae <sys_get_shared_object>
  80363a:	83 c4 10             	add    $0x10,%esp
  80363d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803640:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803644:	75 05                	jne    80364b <sget+0x9e>
  803646:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803649:	eb 05                	jmp    803650 <sget+0xa3>
	else return NULL;
  80364b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803650:	c9                   	leave  
  803651:	c3                   	ret    

00803652 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803652:	55                   	push   %ebp
  803653:	89 e5                	mov    %esp,%ebp
  803655:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803658:	83 ec 04             	sub    $0x4,%esp
  80365b:	68 28 59 80 00       	push   $0x805928
  803660:	68 0b 01 00 00       	push   $0x10b
  803665:	68 4c 59 80 00       	push   $0x80594c
  80366a:	e8 74 e6 ff ff       	call   801ce3 <_panic>

0080366f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80366f:	55                   	push   %ebp
  803670:	89 e5                	mov    %esp,%ebp
  803672:	57                   	push   %edi
  803673:	56                   	push   %esi
  803674:	53                   	push   %ebx
  803675:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803678:	8b 45 08             	mov    0x8(%ebp),%eax
  80367b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80367e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803681:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803684:	8b 7d 18             	mov    0x18(%ebp),%edi
  803687:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80368a:	cd 30                	int    $0x30
  80368c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80368f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803692:	83 c4 10             	add    $0x10,%esp
  803695:	5b                   	pop    %ebx
  803696:	5e                   	pop    %esi
  803697:	5f                   	pop    %edi
  803698:	5d                   	pop    %ebp
  803699:	c3                   	ret    

0080369a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80369a:	55                   	push   %ebp
  80369b:	89 e5                	mov    %esp,%ebp
  80369d:	83 ec 04             	sub    $0x4,%esp
  8036a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8036a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8036a6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8036a9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8036ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8036b0:	6a 00                	push   $0x0
  8036b2:	51                   	push   %ecx
  8036b3:	52                   	push   %edx
  8036b4:	ff 75 0c             	pushl  0xc(%ebp)
  8036b7:	50                   	push   %eax
  8036b8:	6a 00                	push   $0x0
  8036ba:	e8 b0 ff ff ff       	call   80366f <syscall>
  8036bf:	83 c4 18             	add    $0x18,%esp
}
  8036c2:	90                   	nop
  8036c3:	c9                   	leave  
  8036c4:	c3                   	ret    

008036c5 <sys_cgetc>:

int
sys_cgetc(void)
{
  8036c5:	55                   	push   %ebp
  8036c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8036c8:	6a 00                	push   $0x0
  8036ca:	6a 00                	push   $0x0
  8036cc:	6a 00                	push   $0x0
  8036ce:	6a 00                	push   $0x0
  8036d0:	6a 00                	push   $0x0
  8036d2:	6a 02                	push   $0x2
  8036d4:	e8 96 ff ff ff       	call   80366f <syscall>
  8036d9:	83 c4 18             	add    $0x18,%esp
}
  8036dc:	c9                   	leave  
  8036dd:	c3                   	ret    

008036de <sys_lock_cons>:

void sys_lock_cons(void)
{
  8036de:	55                   	push   %ebp
  8036df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8036e1:	6a 00                	push   $0x0
  8036e3:	6a 00                	push   $0x0
  8036e5:	6a 00                	push   $0x0
  8036e7:	6a 00                	push   $0x0
  8036e9:	6a 00                	push   $0x0
  8036eb:	6a 03                	push   $0x3
  8036ed:	e8 7d ff ff ff       	call   80366f <syscall>
  8036f2:	83 c4 18             	add    $0x18,%esp
}
  8036f5:	90                   	nop
  8036f6:	c9                   	leave  
  8036f7:	c3                   	ret    

008036f8 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8036f8:	55                   	push   %ebp
  8036f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8036fb:	6a 00                	push   $0x0
  8036fd:	6a 00                	push   $0x0
  8036ff:	6a 00                	push   $0x0
  803701:	6a 00                	push   $0x0
  803703:	6a 00                	push   $0x0
  803705:	6a 04                	push   $0x4
  803707:	e8 63 ff ff ff       	call   80366f <syscall>
  80370c:	83 c4 18             	add    $0x18,%esp
}
  80370f:	90                   	nop
  803710:	c9                   	leave  
  803711:	c3                   	ret    

00803712 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803712:	55                   	push   %ebp
  803713:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803715:	8b 55 0c             	mov    0xc(%ebp),%edx
  803718:	8b 45 08             	mov    0x8(%ebp),%eax
  80371b:	6a 00                	push   $0x0
  80371d:	6a 00                	push   $0x0
  80371f:	6a 00                	push   $0x0
  803721:	52                   	push   %edx
  803722:	50                   	push   %eax
  803723:	6a 08                	push   $0x8
  803725:	e8 45 ff ff ff       	call   80366f <syscall>
  80372a:	83 c4 18             	add    $0x18,%esp
}
  80372d:	c9                   	leave  
  80372e:	c3                   	ret    

0080372f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80372f:	55                   	push   %ebp
  803730:	89 e5                	mov    %esp,%ebp
  803732:	56                   	push   %esi
  803733:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803734:	8b 75 18             	mov    0x18(%ebp),%esi
  803737:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80373a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80373d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803740:	8b 45 08             	mov    0x8(%ebp),%eax
  803743:	56                   	push   %esi
  803744:	53                   	push   %ebx
  803745:	51                   	push   %ecx
  803746:	52                   	push   %edx
  803747:	50                   	push   %eax
  803748:	6a 09                	push   $0x9
  80374a:	e8 20 ff ff ff       	call   80366f <syscall>
  80374f:	83 c4 18             	add    $0x18,%esp
}
  803752:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803755:	5b                   	pop    %ebx
  803756:	5e                   	pop    %esi
  803757:	5d                   	pop    %ebp
  803758:	c3                   	ret    

00803759 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803759:	55                   	push   %ebp
  80375a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80375c:	6a 00                	push   $0x0
  80375e:	6a 00                	push   $0x0
  803760:	6a 00                	push   $0x0
  803762:	6a 00                	push   $0x0
  803764:	ff 75 08             	pushl  0x8(%ebp)
  803767:	6a 0a                	push   $0xa
  803769:	e8 01 ff ff ff       	call   80366f <syscall>
  80376e:	83 c4 18             	add    $0x18,%esp
}
  803771:	c9                   	leave  
  803772:	c3                   	ret    

00803773 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803773:	55                   	push   %ebp
  803774:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803776:	6a 00                	push   $0x0
  803778:	6a 00                	push   $0x0
  80377a:	6a 00                	push   $0x0
  80377c:	ff 75 0c             	pushl  0xc(%ebp)
  80377f:	ff 75 08             	pushl  0x8(%ebp)
  803782:	6a 0b                	push   $0xb
  803784:	e8 e6 fe ff ff       	call   80366f <syscall>
  803789:	83 c4 18             	add    $0x18,%esp
}
  80378c:	c9                   	leave  
  80378d:	c3                   	ret    

0080378e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80378e:	55                   	push   %ebp
  80378f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803791:	6a 00                	push   $0x0
  803793:	6a 00                	push   $0x0
  803795:	6a 00                	push   $0x0
  803797:	6a 00                	push   $0x0
  803799:	6a 00                	push   $0x0
  80379b:	6a 0c                	push   $0xc
  80379d:	e8 cd fe ff ff       	call   80366f <syscall>
  8037a2:	83 c4 18             	add    $0x18,%esp
}
  8037a5:	c9                   	leave  
  8037a6:	c3                   	ret    

008037a7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8037a7:	55                   	push   %ebp
  8037a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8037aa:	6a 00                	push   $0x0
  8037ac:	6a 00                	push   $0x0
  8037ae:	6a 00                	push   $0x0
  8037b0:	6a 00                	push   $0x0
  8037b2:	6a 00                	push   $0x0
  8037b4:	6a 0d                	push   $0xd
  8037b6:	e8 b4 fe ff ff       	call   80366f <syscall>
  8037bb:	83 c4 18             	add    $0x18,%esp
}
  8037be:	c9                   	leave  
  8037bf:	c3                   	ret    

008037c0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8037c0:	55                   	push   %ebp
  8037c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8037c3:	6a 00                	push   $0x0
  8037c5:	6a 00                	push   $0x0
  8037c7:	6a 00                	push   $0x0
  8037c9:	6a 00                	push   $0x0
  8037cb:	6a 00                	push   $0x0
  8037cd:	6a 0e                	push   $0xe
  8037cf:	e8 9b fe ff ff       	call   80366f <syscall>
  8037d4:	83 c4 18             	add    $0x18,%esp
}
  8037d7:	c9                   	leave  
  8037d8:	c3                   	ret    

008037d9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8037d9:	55                   	push   %ebp
  8037da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8037dc:	6a 00                	push   $0x0
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 00                	push   $0x0
  8037e2:	6a 00                	push   $0x0
  8037e4:	6a 00                	push   $0x0
  8037e6:	6a 0f                	push   $0xf
  8037e8:	e8 82 fe ff ff       	call   80366f <syscall>
  8037ed:	83 c4 18             	add    $0x18,%esp
}
  8037f0:	c9                   	leave  
  8037f1:	c3                   	ret    

008037f2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8037f2:	55                   	push   %ebp
  8037f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8037f5:	6a 00                	push   $0x0
  8037f7:	6a 00                	push   $0x0
  8037f9:	6a 00                	push   $0x0
  8037fb:	6a 00                	push   $0x0
  8037fd:	ff 75 08             	pushl  0x8(%ebp)
  803800:	6a 10                	push   $0x10
  803802:	e8 68 fe ff ff       	call   80366f <syscall>
  803807:	83 c4 18             	add    $0x18,%esp
}
  80380a:	c9                   	leave  
  80380b:	c3                   	ret    

0080380c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80380c:	55                   	push   %ebp
  80380d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80380f:	6a 00                	push   $0x0
  803811:	6a 00                	push   $0x0
  803813:	6a 00                	push   $0x0
  803815:	6a 00                	push   $0x0
  803817:	6a 00                	push   $0x0
  803819:	6a 11                	push   $0x11
  80381b:	e8 4f fe ff ff       	call   80366f <syscall>
  803820:	83 c4 18             	add    $0x18,%esp
}
  803823:	90                   	nop
  803824:	c9                   	leave  
  803825:	c3                   	ret    

00803826 <sys_cputc>:

void
sys_cputc(const char c)
{
  803826:	55                   	push   %ebp
  803827:	89 e5                	mov    %esp,%ebp
  803829:	83 ec 04             	sub    $0x4,%esp
  80382c:	8b 45 08             	mov    0x8(%ebp),%eax
  80382f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803832:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803836:	6a 00                	push   $0x0
  803838:	6a 00                	push   $0x0
  80383a:	6a 00                	push   $0x0
  80383c:	6a 00                	push   $0x0
  80383e:	50                   	push   %eax
  80383f:	6a 01                	push   $0x1
  803841:	e8 29 fe ff ff       	call   80366f <syscall>
  803846:	83 c4 18             	add    $0x18,%esp
}
  803849:	90                   	nop
  80384a:	c9                   	leave  
  80384b:	c3                   	ret    

0080384c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80384c:	55                   	push   %ebp
  80384d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80384f:	6a 00                	push   $0x0
  803851:	6a 00                	push   $0x0
  803853:	6a 00                	push   $0x0
  803855:	6a 00                	push   $0x0
  803857:	6a 00                	push   $0x0
  803859:	6a 14                	push   $0x14
  80385b:	e8 0f fe ff ff       	call   80366f <syscall>
  803860:	83 c4 18             	add    $0x18,%esp
}
  803863:	90                   	nop
  803864:	c9                   	leave  
  803865:	c3                   	ret    

00803866 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803866:	55                   	push   %ebp
  803867:	89 e5                	mov    %esp,%ebp
  803869:	83 ec 04             	sub    $0x4,%esp
  80386c:	8b 45 10             	mov    0x10(%ebp),%eax
  80386f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803872:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803875:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803879:	8b 45 08             	mov    0x8(%ebp),%eax
  80387c:	6a 00                	push   $0x0
  80387e:	51                   	push   %ecx
  80387f:	52                   	push   %edx
  803880:	ff 75 0c             	pushl  0xc(%ebp)
  803883:	50                   	push   %eax
  803884:	6a 15                	push   $0x15
  803886:	e8 e4 fd ff ff       	call   80366f <syscall>
  80388b:	83 c4 18             	add    $0x18,%esp
}
  80388e:	c9                   	leave  
  80388f:	c3                   	ret    

00803890 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803890:	55                   	push   %ebp
  803891:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803893:	8b 55 10             	mov    0x10(%ebp),%edx
  803896:	8b 45 0c             	mov    0xc(%ebp),%eax
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	52                   	push   %edx
  80389e:	50                   	push   %eax
  80389f:	ff 75 08             	pushl  0x8(%ebp)
  8038a2:	6a 16                	push   $0x16
  8038a4:	e8 c6 fd ff ff       	call   80366f <syscall>
  8038a9:	83 c4 18             	add    $0x18,%esp
}
  8038ac:	c9                   	leave  
  8038ad:	c3                   	ret    

008038ae <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8038ae:	55                   	push   %ebp
  8038af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8038b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8038b7:	6a 00                	push   $0x0
  8038b9:	6a 00                	push   $0x0
  8038bb:	6a 00                	push   $0x0
  8038bd:	52                   	push   %edx
  8038be:	50                   	push   %eax
  8038bf:	6a 17                	push   $0x17
  8038c1:	e8 a9 fd ff ff       	call   80366f <syscall>
  8038c6:	83 c4 18             	add    $0x18,%esp
}
  8038c9:	c9                   	leave  
  8038ca:	c3                   	ret    

008038cb <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8038cb:	55                   	push   %ebp
  8038cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8038ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8038d4:	6a 00                	push   $0x0
  8038d6:	6a 00                	push   $0x0
  8038d8:	6a 00                	push   $0x0
  8038da:	52                   	push   %edx
  8038db:	50                   	push   %eax
  8038dc:	6a 18                	push   $0x18
  8038de:	e8 8c fd ff ff       	call   80366f <syscall>
  8038e3:	83 c4 18             	add    $0x18,%esp
}
  8038e6:	c9                   	leave  
  8038e7:	c3                   	ret    

008038e8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8038e8:	55                   	push   %ebp
  8038e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8038eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8038ee:	6a 00                	push   $0x0
  8038f0:	ff 75 14             	pushl  0x14(%ebp)
  8038f3:	ff 75 10             	pushl  0x10(%ebp)
  8038f6:	ff 75 0c             	pushl  0xc(%ebp)
  8038f9:	50                   	push   %eax
  8038fa:	6a 19                	push   $0x19
  8038fc:	e8 6e fd ff ff       	call   80366f <syscall>
  803901:	83 c4 18             	add    $0x18,%esp
}
  803904:	c9                   	leave  
  803905:	c3                   	ret    

00803906 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803906:	55                   	push   %ebp
  803907:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803909:	8b 45 08             	mov    0x8(%ebp),%eax
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	6a 00                	push   $0x0
  803912:	6a 00                	push   $0x0
  803914:	50                   	push   %eax
  803915:	6a 1a                	push   $0x1a
  803917:	e8 53 fd ff ff       	call   80366f <syscall>
  80391c:	83 c4 18             	add    $0x18,%esp
}
  80391f:	90                   	nop
  803920:	c9                   	leave  
  803921:	c3                   	ret    

00803922 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803922:	55                   	push   %ebp
  803923:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803925:	8b 45 08             	mov    0x8(%ebp),%eax
  803928:	6a 00                	push   $0x0
  80392a:	6a 00                	push   $0x0
  80392c:	6a 00                	push   $0x0
  80392e:	6a 00                	push   $0x0
  803930:	50                   	push   %eax
  803931:	6a 1b                	push   $0x1b
  803933:	e8 37 fd ff ff       	call   80366f <syscall>
  803938:	83 c4 18             	add    $0x18,%esp
}
  80393b:	c9                   	leave  
  80393c:	c3                   	ret    

0080393d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80393d:	55                   	push   %ebp
  80393e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803940:	6a 00                	push   $0x0
  803942:	6a 00                	push   $0x0
  803944:	6a 00                	push   $0x0
  803946:	6a 00                	push   $0x0
  803948:	6a 00                	push   $0x0
  80394a:	6a 05                	push   $0x5
  80394c:	e8 1e fd ff ff       	call   80366f <syscall>
  803951:	83 c4 18             	add    $0x18,%esp
}
  803954:	c9                   	leave  
  803955:	c3                   	ret    

00803956 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803956:	55                   	push   %ebp
  803957:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803959:	6a 00                	push   $0x0
  80395b:	6a 00                	push   $0x0
  80395d:	6a 00                	push   $0x0
  80395f:	6a 00                	push   $0x0
  803961:	6a 00                	push   $0x0
  803963:	6a 06                	push   $0x6
  803965:	e8 05 fd ff ff       	call   80366f <syscall>
  80396a:	83 c4 18             	add    $0x18,%esp
}
  80396d:	c9                   	leave  
  80396e:	c3                   	ret    

0080396f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80396f:	55                   	push   %ebp
  803970:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803972:	6a 00                	push   $0x0
  803974:	6a 00                	push   $0x0
  803976:	6a 00                	push   $0x0
  803978:	6a 00                	push   $0x0
  80397a:	6a 00                	push   $0x0
  80397c:	6a 07                	push   $0x7
  80397e:	e8 ec fc ff ff       	call   80366f <syscall>
  803983:	83 c4 18             	add    $0x18,%esp
}
  803986:	c9                   	leave  
  803987:	c3                   	ret    

00803988 <sys_exit_env>:


void sys_exit_env(void)
{
  803988:	55                   	push   %ebp
  803989:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80398b:	6a 00                	push   $0x0
  80398d:	6a 00                	push   $0x0
  80398f:	6a 00                	push   $0x0
  803991:	6a 00                	push   $0x0
  803993:	6a 00                	push   $0x0
  803995:	6a 1c                	push   $0x1c
  803997:	e8 d3 fc ff ff       	call   80366f <syscall>
  80399c:	83 c4 18             	add    $0x18,%esp
}
  80399f:	90                   	nop
  8039a0:	c9                   	leave  
  8039a1:	c3                   	ret    

008039a2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8039a2:	55                   	push   %ebp
  8039a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8039a5:	6a 00                	push   $0x0
  8039a7:	6a 00                	push   $0x0
  8039a9:	ff 75 10             	pushl  0x10(%ebp)
  8039ac:	ff 75 0c             	pushl  0xc(%ebp)
  8039af:	ff 75 08             	pushl  0x8(%ebp)
  8039b2:	6a 13                	push   $0x13
  8039b4:	e8 b6 fc ff ff       	call   80366f <syscall>
  8039b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8039bc:	90                   	nop
}
  8039bd:	c9                   	leave  
  8039be:	c3                   	ret    

008039bf <sys_rcr2>:
uint32 sys_rcr2()
{
  8039bf:	55                   	push   %ebp
  8039c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8039c2:	6a 00                	push   $0x0
  8039c4:	6a 00                	push   $0x0
  8039c6:	6a 00                	push   $0x0
  8039c8:	6a 00                	push   $0x0
  8039ca:	6a 00                	push   $0x0
  8039cc:	6a 1e                	push   $0x1e
  8039ce:	e8 9c fc ff ff       	call   80366f <syscall>
  8039d3:	83 c4 18             	add    $0x18,%esp
}
  8039d6:	c9                   	leave  
  8039d7:	c3                   	ret    

008039d8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8039d8:	55                   	push   %ebp
  8039d9:	89 e5                	mov    %esp,%ebp
  8039db:	83 ec 04             	sub    $0x4,%esp
  8039de:	8b 45 08             	mov    0x8(%ebp),%eax
  8039e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8039e4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8039e8:	6a 00                	push   $0x0
  8039ea:	6a 00                	push   $0x0
  8039ec:	6a 00                	push   $0x0
  8039ee:	6a 00                	push   $0x0
  8039f0:	50                   	push   %eax
  8039f1:	6a 1f                	push   $0x1f
  8039f3:	e8 77 fc ff ff       	call   80366f <syscall>
  8039f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8039fb:	90                   	nop
}
  8039fc:	c9                   	leave  
  8039fd:	c3                   	ret    

008039fe <rsttst>:
void rsttst()
{
  8039fe:	55                   	push   %ebp
  8039ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803a01:	6a 00                	push   $0x0
  803a03:	6a 00                	push   $0x0
  803a05:	6a 00                	push   $0x0
  803a07:	6a 00                	push   $0x0
  803a09:	6a 00                	push   $0x0
  803a0b:	6a 21                	push   $0x21
  803a0d:	e8 5d fc ff ff       	call   80366f <syscall>
  803a12:	83 c4 18             	add    $0x18,%esp
	return ;
  803a15:	90                   	nop
}
  803a16:	c9                   	leave  
  803a17:	c3                   	ret    

00803a18 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803a18:	55                   	push   %ebp
  803a19:	89 e5                	mov    %esp,%ebp
  803a1b:	83 ec 04             	sub    $0x4,%esp
  803a1e:	8b 45 14             	mov    0x14(%ebp),%eax
  803a21:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803a24:	8b 55 18             	mov    0x18(%ebp),%edx
  803a27:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a2b:	52                   	push   %edx
  803a2c:	50                   	push   %eax
  803a2d:	ff 75 10             	pushl  0x10(%ebp)
  803a30:	ff 75 0c             	pushl  0xc(%ebp)
  803a33:	ff 75 08             	pushl  0x8(%ebp)
  803a36:	6a 20                	push   $0x20
  803a38:	e8 32 fc ff ff       	call   80366f <syscall>
  803a3d:	83 c4 18             	add    $0x18,%esp
	return ;
  803a40:	90                   	nop
}
  803a41:	c9                   	leave  
  803a42:	c3                   	ret    

00803a43 <chktst>:
void chktst(uint32 n)
{
  803a43:	55                   	push   %ebp
  803a44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803a46:	6a 00                	push   $0x0
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	ff 75 08             	pushl  0x8(%ebp)
  803a51:	6a 22                	push   $0x22
  803a53:	e8 17 fc ff ff       	call   80366f <syscall>
  803a58:	83 c4 18             	add    $0x18,%esp
	return ;
  803a5b:	90                   	nop
}
  803a5c:	c9                   	leave  
  803a5d:	c3                   	ret    

00803a5e <inctst>:

void inctst()
{
  803a5e:	55                   	push   %ebp
  803a5f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803a61:	6a 00                	push   $0x0
  803a63:	6a 00                	push   $0x0
  803a65:	6a 00                	push   $0x0
  803a67:	6a 00                	push   $0x0
  803a69:	6a 00                	push   $0x0
  803a6b:	6a 23                	push   $0x23
  803a6d:	e8 fd fb ff ff       	call   80366f <syscall>
  803a72:	83 c4 18             	add    $0x18,%esp
	return ;
  803a75:	90                   	nop
}
  803a76:	c9                   	leave  
  803a77:	c3                   	ret    

00803a78 <gettst>:
uint32 gettst()
{
  803a78:	55                   	push   %ebp
  803a79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803a7b:	6a 00                	push   $0x0
  803a7d:	6a 00                	push   $0x0
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 00                	push   $0x0
  803a83:	6a 00                	push   $0x0
  803a85:	6a 24                	push   $0x24
  803a87:	e8 e3 fb ff ff       	call   80366f <syscall>
  803a8c:	83 c4 18             	add    $0x18,%esp
}
  803a8f:	c9                   	leave  
  803a90:	c3                   	ret    

00803a91 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803a91:	55                   	push   %ebp
  803a92:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803a94:	6a 00                	push   $0x0
  803a96:	6a 00                	push   $0x0
  803a98:	6a 00                	push   $0x0
  803a9a:	6a 00                	push   $0x0
  803a9c:	6a 00                	push   $0x0
  803a9e:	6a 25                	push   $0x25
  803aa0:	e8 ca fb ff ff       	call   80366f <syscall>
  803aa5:	83 c4 18             	add    $0x18,%esp
  803aa8:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803aad:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803ab2:	c9                   	leave  
  803ab3:	c3                   	ret    

00803ab4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803ab4:	55                   	push   %ebp
  803ab5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  803aba:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803abf:	6a 00                	push   $0x0
  803ac1:	6a 00                	push   $0x0
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	ff 75 08             	pushl  0x8(%ebp)
  803aca:	6a 26                	push   $0x26
  803acc:	e8 9e fb ff ff       	call   80366f <syscall>
  803ad1:	83 c4 18             	add    $0x18,%esp
	return ;
  803ad4:	90                   	nop
}
  803ad5:	c9                   	leave  
  803ad6:	c3                   	ret    

00803ad7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803ad7:	55                   	push   %ebp
  803ad8:	89 e5                	mov    %esp,%ebp
  803ada:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803adb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803ade:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803ae1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae7:	6a 00                	push   $0x0
  803ae9:	53                   	push   %ebx
  803aea:	51                   	push   %ecx
  803aeb:	52                   	push   %edx
  803aec:	50                   	push   %eax
  803aed:	6a 27                	push   $0x27
  803aef:	e8 7b fb ff ff       	call   80366f <syscall>
  803af4:	83 c4 18             	add    $0x18,%esp
}
  803af7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803afa:	c9                   	leave  
  803afb:	c3                   	ret    

00803afc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803afc:	55                   	push   %ebp
  803afd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803aff:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b02:	8b 45 08             	mov    0x8(%ebp),%eax
  803b05:	6a 00                	push   $0x0
  803b07:	6a 00                	push   $0x0
  803b09:	6a 00                	push   $0x0
  803b0b:	52                   	push   %edx
  803b0c:	50                   	push   %eax
  803b0d:	6a 28                	push   $0x28
  803b0f:	e8 5b fb ff ff       	call   80366f <syscall>
  803b14:	83 c4 18             	add    $0x18,%esp
}
  803b17:	c9                   	leave  
  803b18:	c3                   	ret    

00803b19 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803b19:	55                   	push   %ebp
  803b1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803b1c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b1f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b22:	8b 45 08             	mov    0x8(%ebp),%eax
  803b25:	6a 00                	push   $0x0
  803b27:	51                   	push   %ecx
  803b28:	ff 75 10             	pushl  0x10(%ebp)
  803b2b:	52                   	push   %edx
  803b2c:	50                   	push   %eax
  803b2d:	6a 29                	push   $0x29
  803b2f:	e8 3b fb ff ff       	call   80366f <syscall>
  803b34:	83 c4 18             	add    $0x18,%esp
}
  803b37:	c9                   	leave  
  803b38:	c3                   	ret    

00803b39 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803b39:	55                   	push   %ebp
  803b3a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803b3c:	6a 00                	push   $0x0
  803b3e:	6a 00                	push   $0x0
  803b40:	ff 75 10             	pushl  0x10(%ebp)
  803b43:	ff 75 0c             	pushl  0xc(%ebp)
  803b46:	ff 75 08             	pushl  0x8(%ebp)
  803b49:	6a 12                	push   $0x12
  803b4b:	e8 1f fb ff ff       	call   80366f <syscall>
  803b50:	83 c4 18             	add    $0x18,%esp
	return ;
  803b53:	90                   	nop
}
  803b54:	c9                   	leave  
  803b55:	c3                   	ret    

00803b56 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803b56:	55                   	push   %ebp
  803b57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803b59:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  803b5f:	6a 00                	push   $0x0
  803b61:	6a 00                	push   $0x0
  803b63:	6a 00                	push   $0x0
  803b65:	52                   	push   %edx
  803b66:	50                   	push   %eax
  803b67:	6a 2a                	push   $0x2a
  803b69:	e8 01 fb ff ff       	call   80366f <syscall>
  803b6e:	83 c4 18             	add    $0x18,%esp
	return;
  803b71:	90                   	nop
}
  803b72:	c9                   	leave  
  803b73:	c3                   	ret    

00803b74 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803b74:	55                   	push   %ebp
  803b75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803b77:	6a 00                	push   $0x0
  803b79:	6a 00                	push   $0x0
  803b7b:	6a 00                	push   $0x0
  803b7d:	6a 00                	push   $0x0
  803b7f:	6a 00                	push   $0x0
  803b81:	6a 2b                	push   $0x2b
  803b83:	e8 e7 fa ff ff       	call   80366f <syscall>
  803b88:	83 c4 18             	add    $0x18,%esp
}
  803b8b:	c9                   	leave  
  803b8c:	c3                   	ret    

00803b8d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803b8d:	55                   	push   %ebp
  803b8e:	89 e5                	mov    %esp,%ebp
  803b90:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803b93:	83 ec 04             	sub    $0x4,%esp
  803b96:	68 58 59 80 00       	push   $0x805958
  803b9b:	68 0a 01 00 00       	push   $0x10a
  803ba0:	68 68 59 80 00       	push   $0x805968
  803ba5:	e8 39 e1 ff ff       	call   801ce3 <_panic>

00803baa <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803baa:	55                   	push   %ebp
  803bab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803bad:	6a 00                	push   $0x0
  803baf:	6a 00                	push   $0x0
  803bb1:	6a 00                	push   $0x0
  803bb3:	ff 75 0c             	pushl  0xc(%ebp)
  803bb6:	ff 75 08             	pushl  0x8(%ebp)
  803bb9:	6a 33                	push   $0x33
  803bbb:	e8 af fa ff ff       	call   80366f <syscall>
  803bc0:	83 c4 18             	add    $0x18,%esp
	return;
  803bc3:	90                   	nop
}
  803bc4:	c9                   	leave  
  803bc5:	c3                   	ret    

00803bc6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803bc6:	55                   	push   %ebp
  803bc7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803bc9:	6a 00                	push   $0x0
  803bcb:	6a 00                	push   $0x0
  803bcd:	6a 00                	push   $0x0
  803bcf:	ff 75 0c             	pushl  0xc(%ebp)
  803bd2:	ff 75 08             	pushl  0x8(%ebp)
  803bd5:	6a 34                	push   $0x34
  803bd7:	e8 93 fa ff ff       	call   80366f <syscall>
  803bdc:	83 c4 18             	add    $0x18,%esp
	return ;
  803bdf:	90                   	nop
}
  803be0:	c9                   	leave  
  803be1:	c3                   	ret    

00803be2 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803be2:	55                   	push   %ebp
  803be3:	89 e5                	mov    %esp,%ebp
  803be5:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803be8:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803bef:	eb 36                	jmp    803c27 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803bf1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803bf4:	c1 e0 04             	shl    $0x4,%eax
  803bf7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803bfc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c05:	c1 e0 04             	shl    $0x4,%eax
  803c08:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803c0d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803c13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c16:	c1 e0 04             	shl    $0x4,%eax
  803c19:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803c24:	ff 45 fc             	incl   -0x4(%ebp)
  803c27:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803c2b:	7e c4                	jle    803bf1 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803c2d:	90                   	nop
  803c2e:	c9                   	leave  
  803c2f:	c3                   	ret    

00803c30 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803c30:	55                   	push   %ebp
  803c31:	89 e5                	mov    %esp,%ebp
  803c33:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803c36:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803c3d:	eb 24                	jmp    803c63 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803c3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c42:	c1 e0 04             	shl    $0x4,%eax
  803c45:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c4a:	8b 00                	mov    (%eax),%eax
  803c4c:	83 ec 04             	sub    $0x4,%esp
  803c4f:	50                   	push   %eax
  803c50:	ff 75 f4             	pushl  -0xc(%ebp)
  803c53:	68 78 59 80 00       	push   $0x805978
  803c58:	e8 54 e3 ff ff       	call   801fb1 <cprintf>
  803c5d:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803c60:	ff 45 f4             	incl   -0xc(%ebp)
  803c63:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803c67:	7e d6                	jle    803c3f <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803c69:	90                   	nop
  803c6a:	c9                   	leave  
  803c6b:	c3                   	ret    

00803c6c <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803c6c:	55                   	push   %ebp
  803c6d:	89 e5                	mov    %esp,%ebp
  803c6f:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803c72:	8b 45 08             	mov    0x8(%ebp),%eax
  803c75:	83 e8 0a             	sub    $0xa,%eax
  803c78:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803c7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c7e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803c81:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803c84:	8a 00                	mov    (%eax),%al
  803c86:	0f b6 c0             	movzbl %al,%eax
  803c89:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803c8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c8f:	ba 01 00 00 00       	mov    $0x1,%edx
  803c94:	88 c1                	mov    %al,%cl
  803c96:	d3 e2                	shl    %cl,%edx
  803c98:	89 d0                	mov    %edx,%eax

}
  803c9a:	c9                   	leave  
  803c9b:	c3                   	ret    

00803c9c <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803c9c:	55                   	push   %ebp
  803c9d:	89 e5                	mov    %esp,%ebp
  803c9f:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803ca2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803ca6:	75 0a                	jne    803cb2 <alloc_block+0x16>
  803ca8:	b8 00 00 00 00       	mov    $0x0,%eax
  803cad:	e9 9e 04 00 00       	jmp    804150 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  803cb5:	83 c0 0a             	add    $0xa,%eax
  803cb8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803cbb:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803cc2:	eb 1e                	jmp    803ce2 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803cc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cc7:	ba 01 00 00 00       	mov    $0x1,%edx
  803ccc:	88 c1                	mov    %al,%cl
  803cce:	d3 e2                	shl    %cl,%edx
  803cd0:	89 d0                	mov    %edx,%eax
  803cd2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803cd5:	72 08                	jb     803cdf <alloc_block+0x43>
			level=i;
  803cd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cda:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803cdd:	eb 09                	jmp    803ce8 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803cdf:	ff 45 f0             	incl   -0x10(%ebp)
  803ce2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803ce6:	7e dc                	jle    803cc4 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803ce8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803cef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cf2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803cf5:	eb 23                	jmp    803d1a <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803cf7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803cfa:	c1 e0 04             	shl    $0x4,%eax
  803cfd:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d02:	8b 00                	mov    (%eax),%eax
  803d04:	85 c0                	test   %eax,%eax
  803d06:	74 0f                	je     803d17 <alloc_block+0x7b>
			found = 1;
  803d08:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803d0f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d12:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803d15:	eb 09                	jmp    803d20 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803d17:	ff 45 e4             	incl   -0x1c(%ebp)
  803d1a:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803d1e:	7e d7                	jle    803cf7 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803d20:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803d24:	0f 85 4e 03 00 00    	jne    804078 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803d2a:	e8 f7 f2 ff ff       	call   803026 <create_buddy_space>
  803d2f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803d32:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803d36:	75 0a                	jne    803d42 <alloc_block+0xa6>
  803d38:	b8 00 00 00 00       	mov    $0x0,%eax
  803d3d:	e9 0e 04 00 00       	jmp    804150 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803d42:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d45:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803d48:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d4b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803d4e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803d51:	05 00 08 00 00       	add    $0x800,%eax
  803d56:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803d59:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803d5c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803d5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d62:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803d66:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d69:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803d6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d6f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803d73:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d76:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803d79:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803d7d:	75 14                	jne    803d93 <alloc_block+0xf7>
  803d7f:	83 ec 04             	sub    $0x4,%esp
  803d82:	68 88 59 80 00       	push   $0x805988
  803d87:	6a 5a                	push   $0x5a
  803d89:	68 ab 59 80 00       	push   $0x8059ab
  803d8e:	e8 50 df ff ff       	call   801ce3 <_panic>
  803d93:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803d99:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d9c:	89 50 02             	mov    %edx,0x2(%eax)
  803d9f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803da2:	8b 40 02             	mov    0x2(%eax),%eax
  803da5:	85 c0                	test   %eax,%eax
  803da7:	74 0d                	je     803db6 <alloc_block+0x11a>
  803da9:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803dae:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803db1:	89 50 06             	mov    %edx,0x6(%eax)
  803db4:	eb 08                	jmp    803dbe <alloc_block+0x122>
  803db6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803db9:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803dbe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dc1:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803dc6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803dc9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dd0:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803dd5:	40                   	inc    %eax
  803dd6:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803ddb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803ddf:	75 14                	jne    803df5 <alloc_block+0x159>
  803de1:	83 ec 04             	sub    $0x4,%esp
  803de4:	68 88 59 80 00       	push   $0x805988
  803de9:	6a 5b                	push   $0x5b
  803deb:	68 ab 59 80 00       	push   $0x8059ab
  803df0:	e8 ee de ff ff       	call   801ce3 <_panic>
  803df5:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803dfb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dfe:	89 50 02             	mov    %edx,0x2(%eax)
  803e01:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e04:	8b 40 02             	mov    0x2(%eax),%eax
  803e07:	85 c0                	test   %eax,%eax
  803e09:	74 0d                	je     803e18 <alloc_block+0x17c>
  803e0b:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803e10:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e13:	89 50 06             	mov    %edx,0x6(%eax)
  803e16:	eb 08                	jmp    803e20 <alloc_block+0x184>
  803e18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e1b:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803e20:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e23:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803e28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e32:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803e37:	40                   	inc    %eax
  803e38:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803e3d:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803e44:	e9 2f 02 00 00       	jmp    804078 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803e49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e4c:	c1 e0 04             	shl    $0x4,%eax
  803e4f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e54:	8b 00                	mov    (%eax),%eax
  803e56:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803e59:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803e5d:	75 14                	jne    803e73 <alloc_block+0x1d7>
  803e5f:	83 ec 04             	sub    $0x4,%esp
  803e62:	68 c3 59 80 00       	push   $0x8059c3
  803e67:	6a 62                	push   $0x62
  803e69:	68 ab 59 80 00       	push   $0x8059ab
  803e6e:	e8 70 de ff ff       	call   801ce3 <_panic>
  803e73:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e76:	8b 40 02             	mov    0x2(%eax),%eax
  803e79:	85 c0                	test   %eax,%eax
  803e7b:	74 11                	je     803e8e <alloc_block+0x1f2>
  803e7d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e80:	8b 40 02             	mov    0x2(%eax),%eax
  803e83:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e86:	8b 52 06             	mov    0x6(%edx),%edx
  803e89:	89 50 06             	mov    %edx,0x6(%eax)
  803e8c:	eb 14                	jmp    803ea2 <alloc_block+0x206>
  803e8e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e91:	8b 40 06             	mov    0x6(%eax),%eax
  803e94:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e97:	c1 e2 04             	shl    $0x4,%edx
  803e9a:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ea0:	89 02                	mov    %eax,(%edx)
  803ea2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ea5:	8b 40 06             	mov    0x6(%eax),%eax
  803ea8:	85 c0                	test   %eax,%eax
  803eaa:	74 11                	je     803ebd <alloc_block+0x221>
  803eac:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eaf:	8b 40 06             	mov    0x6(%eax),%eax
  803eb2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803eb5:	8b 52 02             	mov    0x2(%edx),%edx
  803eb8:	89 50 02             	mov    %edx,0x2(%eax)
  803ebb:	eb 14                	jmp    803ed1 <alloc_block+0x235>
  803ebd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ec0:	8b 40 02             	mov    0x2(%eax),%eax
  803ec3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803ec6:	c1 e2 04             	shl    $0x4,%edx
  803ec9:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803ecf:	89 02                	mov    %eax,(%edx)
  803ed1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803edb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ede:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ee5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ee8:	c1 e0 04             	shl    $0x4,%eax
  803eeb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ef0:	8b 00                	mov    (%eax),%eax
  803ef2:	8d 50 ff             	lea    -0x1(%eax),%edx
  803ef5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ef8:	c1 e0 04             	shl    $0x4,%eax
  803efb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f00:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803f02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f05:	48                   	dec    %eax
  803f06:	ba 01 00 00 00       	mov    $0x1,%edx
  803f0b:	88 c1                	mov    %al,%cl
  803f0d:	d3 e2                	shl    %cl,%edx
  803f0f:	89 d0                	mov    %edx,%eax
  803f11:	89 c2                	mov    %eax,%edx
  803f13:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f16:	31 d0                	xor    %edx,%eax
  803f18:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803f1b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f1e:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803f21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f24:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f27:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f2a:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803f2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f2f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803f33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f36:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803f3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f3d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f40:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f43:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803f45:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803f49:	75 14                	jne    803f5f <alloc_block+0x2c3>
  803f4b:	83 ec 04             	sub    $0x4,%esp
  803f4e:	68 88 59 80 00       	push   $0x805988
  803f53:	6a 69                	push   $0x69
  803f55:	68 ab 59 80 00       	push   $0x8059ab
  803f5a:	e8 84 dd ff ff       	call   801ce3 <_panic>
  803f5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f62:	48                   	dec    %eax
  803f63:	c1 e0 04             	shl    $0x4,%eax
  803f66:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f6b:	8b 10                	mov    (%eax),%edx
  803f6d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f70:	89 50 02             	mov    %edx,0x2(%eax)
  803f73:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f76:	8b 40 02             	mov    0x2(%eax),%eax
  803f79:	85 c0                	test   %eax,%eax
  803f7b:	74 16                	je     803f93 <alloc_block+0x2f7>
  803f7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f80:	48                   	dec    %eax
  803f81:	c1 e0 04             	shl    $0x4,%eax
  803f84:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f89:	8b 00                	mov    (%eax),%eax
  803f8b:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803f8e:	89 50 06             	mov    %edx,0x6(%eax)
  803f91:	eb 12                	jmp    803fa5 <alloc_block+0x309>
  803f93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f96:	48                   	dec    %eax
  803f97:	c1 e0 04             	shl    $0x4,%eax
  803f9a:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803fa0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fa3:	89 02                	mov    %eax,(%edx)
  803fa5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fa8:	48                   	dec    %eax
  803fa9:	c1 e0 04             	shl    $0x4,%eax
  803fac:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803fb2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fb5:	89 02                	mov    %eax,(%edx)
  803fb7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803fba:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc4:	48                   	dec    %eax
  803fc5:	89 c2                	mov    %eax,%edx
  803fc7:	c1 e2 04             	shl    $0x4,%edx
  803fca:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803fd0:	8b 12                	mov    (%edx),%edx
  803fd2:	42                   	inc    %edx
  803fd3:	c1 e0 04             	shl    $0x4,%eax
  803fd6:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803fdb:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803fdd:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803fe1:	75 14                	jne    803ff7 <alloc_block+0x35b>
  803fe3:	83 ec 04             	sub    $0x4,%esp
  803fe6:	68 88 59 80 00       	push   $0x805988
  803feb:	6a 6a                	push   $0x6a
  803fed:	68 ab 59 80 00       	push   $0x8059ab
  803ff2:	e8 ec dc ff ff       	call   801ce3 <_panic>
  803ff7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ffa:	48                   	dec    %eax
  803ffb:	c1 e0 04             	shl    $0x4,%eax
  803ffe:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804003:	8b 10                	mov    (%eax),%edx
  804005:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804008:	89 50 02             	mov    %edx,0x2(%eax)
  80400b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80400e:	8b 40 02             	mov    0x2(%eax),%eax
  804011:	85 c0                	test   %eax,%eax
  804013:	74 16                	je     80402b <alloc_block+0x38f>
  804015:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804018:	48                   	dec    %eax
  804019:	c1 e0 04             	shl    $0x4,%eax
  80401c:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804021:	8b 00                	mov    (%eax),%eax
  804023:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804026:	89 50 06             	mov    %edx,0x6(%eax)
  804029:	eb 12                	jmp    80403d <alloc_block+0x3a1>
  80402b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80402e:	48                   	dec    %eax
  80402f:	c1 e0 04             	shl    $0x4,%eax
  804032:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804038:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80403b:	89 02                	mov    %eax,(%edx)
  80403d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804040:	48                   	dec    %eax
  804041:	c1 e0 04             	shl    $0x4,%eax
  804044:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80404a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80404d:	89 02                	mov    %eax,(%edx)
  80404f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804052:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804059:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80405c:	48                   	dec    %eax
  80405d:	89 c2                	mov    %eax,%edx
  80405f:	c1 e2 04             	shl    $0x4,%edx
  804062:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804068:	8b 12                	mov    (%edx),%edx
  80406a:	42                   	inc    %edx
  80406b:	c1 e0 04             	shl    $0x4,%eax
  80406e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804073:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804075:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804078:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80407b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80407e:	0f 87 c5 fd ff ff    	ja     803e49 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804084:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804087:	c1 e0 04             	shl    $0x4,%eax
  80408a:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80408f:	8b 00                	mov    (%eax),%eax
  804091:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804094:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804098:	75 14                	jne    8040ae <alloc_block+0x412>
  80409a:	83 ec 04             	sub    $0x4,%esp
  80409d:	68 c3 59 80 00       	push   $0x8059c3
  8040a2:	6a 6e                	push   $0x6e
  8040a4:	68 ab 59 80 00       	push   $0x8059ab
  8040a9:	e8 35 dc ff ff       	call   801ce3 <_panic>
  8040ae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040b1:	8b 40 02             	mov    0x2(%eax),%eax
  8040b4:	85 c0                	test   %eax,%eax
  8040b6:	74 11                	je     8040c9 <alloc_block+0x42d>
  8040b8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040bb:	8b 40 02             	mov    0x2(%eax),%eax
  8040be:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8040c1:	8b 52 06             	mov    0x6(%edx),%edx
  8040c4:	89 50 06             	mov    %edx,0x6(%eax)
  8040c7:	eb 14                	jmp    8040dd <alloc_block+0x441>
  8040c9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040cc:	8b 40 06             	mov    0x6(%eax),%eax
  8040cf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8040d2:	c1 e2 04             	shl    $0x4,%edx
  8040d5:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8040db:	89 02                	mov    %eax,(%edx)
  8040dd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040e0:	8b 40 06             	mov    0x6(%eax),%eax
  8040e3:	85 c0                	test   %eax,%eax
  8040e5:	74 11                	je     8040f8 <alloc_block+0x45c>
  8040e7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040ea:	8b 40 06             	mov    0x6(%eax),%eax
  8040ed:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8040f0:	8b 52 02             	mov    0x2(%edx),%edx
  8040f3:	89 50 02             	mov    %edx,0x2(%eax)
  8040f6:	eb 14                	jmp    80410c <alloc_block+0x470>
  8040f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040fb:	8b 40 02             	mov    0x2(%eax),%eax
  8040fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804101:	c1 e2 04             	shl    $0x4,%edx
  804104:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  80410a:	89 02                	mov    %eax,(%edx)
  80410c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80410f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804116:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804119:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804123:	c1 e0 04             	shl    $0x4,%eax
  804126:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80412b:	8b 00                	mov    (%eax),%eax
  80412d:	8d 50 ff             	lea    -0x1(%eax),%edx
  804130:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804133:	c1 e0 04             	shl    $0x4,%eax
  804136:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80413b:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80413d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804140:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804144:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804147:	83 c0 0a             	add    $0xa,%eax
  80414a:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80414d:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804150:	c9                   	leave  
  804151:	c3                   	ret    

00804152 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804152:	55                   	push   %ebp
  804153:	89 e5                	mov    %esp,%ebp
  804155:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804158:	8b 45 08             	mov    0x8(%ebp),%eax
  80415b:	83 e8 0a             	sub    $0xa,%eax
  80415e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804161:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804164:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804167:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80416a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80416e:	e9 1a 01 00 00       	jmp    80428d <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804173:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804176:	83 c0 0a             	add    $0xa,%eax
  804179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80417c:	ff 75 ec             	pushl  -0x14(%ebp)
  80417f:	e8 e8 fa ff ff       	call   803c6c <get_block_size>
  804184:	83 c4 04             	add    $0x4,%esp
  804187:	33 45 f4             	xor    -0xc(%ebp),%eax
  80418a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80418d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804190:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804193:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804196:	8a 40 01             	mov    0x1(%eax),%al
  804199:	3c 01                	cmp    $0x1,%al
  80419b:	0f 85 f9 00 00 00    	jne    80429a <free_block+0x148>
  8041a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041a4:	8a 10                	mov    (%eax),%dl
  8041a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041a9:	8a 00                	mov    (%eax),%al
  8041ab:	38 c2                	cmp    %al,%dl
  8041ad:	0f 85 e7 00 00 00    	jne    80429a <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8041b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041b6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8041b9:	73 06                	jae    8041c1 <free_block+0x6f>
  8041bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041be:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8041c1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8041c5:	75 17                	jne    8041de <free_block+0x8c>
  8041c7:	83 ec 04             	sub    $0x4,%esp
  8041ca:	68 c3 59 80 00       	push   $0x8059c3
  8041cf:	68 83 00 00 00       	push   $0x83
  8041d4:	68 ab 59 80 00       	push   $0x8059ab
  8041d9:	e8 05 db ff ff       	call   801ce3 <_panic>
  8041de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041e1:	8b 40 02             	mov    0x2(%eax),%eax
  8041e4:	85 c0                	test   %eax,%eax
  8041e6:	74 11                	je     8041f9 <free_block+0xa7>
  8041e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041eb:	8b 40 02             	mov    0x2(%eax),%eax
  8041ee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8041f1:	8b 52 06             	mov    0x6(%edx),%edx
  8041f4:	89 50 06             	mov    %edx,0x6(%eax)
  8041f7:	eb 19                	jmp    804212 <free_block+0xc0>
  8041f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041fc:	8a 00                	mov    (%eax),%al
  8041fe:	0f b6 d0             	movzbl %al,%edx
  804201:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804204:	8b 40 06             	mov    0x6(%eax),%eax
  804207:	c1 e2 04             	shl    $0x4,%edx
  80420a:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804210:	89 02                	mov    %eax,(%edx)
  804212:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804215:	8b 40 06             	mov    0x6(%eax),%eax
  804218:	85 c0                	test   %eax,%eax
  80421a:	74 11                	je     80422d <free_block+0xdb>
  80421c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80421f:	8b 40 06             	mov    0x6(%eax),%eax
  804222:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804225:	8b 52 02             	mov    0x2(%edx),%edx
  804228:	89 50 02             	mov    %edx,0x2(%eax)
  80422b:	eb 19                	jmp    804246 <free_block+0xf4>
  80422d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804230:	8a 00                	mov    (%eax),%al
  804232:	0f b6 d0             	movzbl %al,%edx
  804235:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804238:	8b 40 02             	mov    0x2(%eax),%eax
  80423b:	c1 e2 04             	shl    $0x4,%edx
  80423e:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804244:	89 02                	mov    %eax,(%edx)
  804246:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804249:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804250:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804253:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80425a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80425d:	8a 00                	mov    (%eax),%al
  80425f:	0f b6 c0             	movzbl %al,%eax
  804262:	89 c2                	mov    %eax,%edx
  804264:	c1 e2 04             	shl    $0x4,%edx
  804267:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80426d:	8b 12                	mov    (%edx),%edx
  80426f:	4a                   	dec    %edx
  804270:	c1 e0 04             	shl    $0x4,%eax
  804273:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804278:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80427a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80427d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804280:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804283:	8a 00                	mov    (%eax),%al
  804285:	8d 50 01             	lea    0x1(%eax),%edx
  804288:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80428b:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80428d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804290:	8a 00                	mov    (%eax),%al
  804292:	3c 0b                	cmp    $0xb,%al
  804294:	0f 86 d9 fe ff ff    	jbe    804173 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80429a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80429d:	8a 00                	mov    (%eax),%al
  80429f:	3c 0b                	cmp    $0xb,%al
  8042a1:	76 1c                	jbe    8042bf <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8042a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042a6:	83 c0 0a             	add    $0xa,%eax
  8042a9:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8042ac:	83 ec 0c             	sub    $0xc,%esp
  8042af:	ff 75 e0             	pushl  -0x20(%ebp)
  8042b2:	e8 b9 ed ff ff       	call   803070 <delete_buddy_space>
  8042b7:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8042ba:	e9 af 00 00 00       	jmp    80436e <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8042bf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8042c3:	75 17                	jne    8042dc <free_block+0x18a>
  8042c5:	83 ec 04             	sub    $0x4,%esp
  8042c8:	68 88 59 80 00       	push   $0x805988
  8042cd:	68 8d 00 00 00       	push   $0x8d
  8042d2:	68 ab 59 80 00       	push   $0x8059ab
  8042d7:	e8 07 da ff ff       	call   801ce3 <_panic>
  8042dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042df:	8a 00                	mov    (%eax),%al
  8042e1:	0f b6 c0             	movzbl %al,%eax
  8042e4:	c1 e0 04             	shl    $0x4,%eax
  8042e7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8042ec:	8b 10                	mov    (%eax),%edx
  8042ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042f1:	89 50 02             	mov    %edx,0x2(%eax)
  8042f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042f7:	8b 40 02             	mov    0x2(%eax),%eax
  8042fa:	85 c0                	test   %eax,%eax
  8042fc:	74 1a                	je     804318 <free_block+0x1c6>
  8042fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804301:	8a 00                	mov    (%eax),%al
  804303:	0f b6 c0             	movzbl %al,%eax
  804306:	c1 e0 04             	shl    $0x4,%eax
  804309:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80430e:	8b 00                	mov    (%eax),%eax
  804310:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804313:	89 50 06             	mov    %edx,0x6(%eax)
  804316:	eb 16                	jmp    80432e <free_block+0x1dc>
  804318:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80431b:	8a 00                	mov    (%eax),%al
  80431d:	0f b6 c0             	movzbl %al,%eax
  804320:	c1 e0 04             	shl    $0x4,%eax
  804323:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804329:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80432c:	89 02                	mov    %eax,(%edx)
  80432e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804331:	8a 00                	mov    (%eax),%al
  804333:	0f b6 c0             	movzbl %al,%eax
  804336:	c1 e0 04             	shl    $0x4,%eax
  804339:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80433f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804342:	89 02                	mov    %eax,(%edx)
  804344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804347:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80434e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804351:	8a 00                	mov    (%eax),%al
  804353:	0f b6 c0             	movzbl %al,%eax
  804356:	89 c2                	mov    %eax,%edx
  804358:	c1 e2 04             	shl    $0x4,%edx
  80435b:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804361:	8b 12                	mov    (%edx),%edx
  804363:	42                   	inc    %edx
  804364:	c1 e0 04             	shl    $0x4,%eax
  804367:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80436c:	89 10                	mov    %edx,(%eax)
}
  80436e:	90                   	nop
  80436f:	c9                   	leave  
  804370:	c3                   	ret    

00804371 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804371:	55                   	push   %ebp
  804372:	89 e5                	mov    %esp,%ebp
  804374:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804377:	83 ec 04             	sub    $0x4,%esp
  80437a:	68 e4 59 80 00       	push   $0x8059e4
  80437f:	68 9c 00 00 00       	push   $0x9c
  804384:	68 ab 59 80 00       	push   $0x8059ab
  804389:	e8 55 d9 ff ff       	call   801ce3 <_panic>

0080438e <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80438e:	55                   	push   %ebp
  80438f:	89 e5                	mov    %esp,%ebp
  804391:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  804394:	8b 55 08             	mov    0x8(%ebp),%edx
  804397:	89 d0                	mov    %edx,%eax
  804399:	c1 e0 02             	shl    $0x2,%eax
  80439c:	01 d0                	add    %edx,%eax
  80439e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8043a5:	01 d0                	add    %edx,%eax
  8043a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8043ae:	01 d0                	add    %edx,%eax
  8043b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8043b7:	01 d0                	add    %edx,%eax
  8043b9:	c1 e0 04             	shl    $0x4,%eax
  8043bc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  8043bf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8043c6:	0f 31                	rdtsc  
  8043c8:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8043cb:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8043ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043d1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8043d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8043d7:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8043da:	eb 46                	jmp    804422 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8043dc:	0f 31                	rdtsc  
  8043de:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8043e1:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8043e4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8043e7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8043ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8043ed:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  8043f0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8043f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043f6:	29 c2                	sub    %eax,%edx
  8043f8:	89 d0                	mov    %edx,%eax
  8043fa:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  8043fd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804400:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804403:	89 d1                	mov    %edx,%ecx
  804405:	29 c1                	sub    %eax,%ecx
  804407:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80440a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80440d:	39 c2                	cmp    %eax,%edx
  80440f:	0f 97 c0             	seta   %al
  804412:	0f b6 c0             	movzbl %al,%eax
  804415:	29 c1                	sub    %eax,%ecx
  804417:	89 c8                	mov    %ecx,%eax
  804419:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  80441c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80441f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  804422:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804425:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  804428:	72 b2                	jb     8043dc <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  80442a:	90                   	nop
  80442b:	c9                   	leave  
  80442c:	c3                   	ret    

0080442d <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  80442d:	55                   	push   %ebp
  80442e:	89 e5                	mov    %esp,%ebp
  804430:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  804433:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  80443a:	eb 03                	jmp    80443f <busy_wait+0x12>
  80443c:	ff 45 fc             	incl   -0x4(%ebp)
  80443f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804442:	3b 45 08             	cmp    0x8(%ebp),%eax
  804445:	72 f5                	jb     80443c <busy_wait+0xf>
	return i;
  804447:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80444a:	c9                   	leave  
  80444b:	c3                   	ret    

0080444c <__udivdi3>:
  80444c:	55                   	push   %ebp
  80444d:	57                   	push   %edi
  80444e:	56                   	push   %esi
  80444f:	53                   	push   %ebx
  804450:	83 ec 1c             	sub    $0x1c,%esp
  804453:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804457:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80445b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80445f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804463:	89 ca                	mov    %ecx,%edx
  804465:	89 f8                	mov    %edi,%eax
  804467:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80446b:	85 f6                	test   %esi,%esi
  80446d:	75 2d                	jne    80449c <__udivdi3+0x50>
  80446f:	39 cf                	cmp    %ecx,%edi
  804471:	77 65                	ja     8044d8 <__udivdi3+0x8c>
  804473:	89 fd                	mov    %edi,%ebp
  804475:	85 ff                	test   %edi,%edi
  804477:	75 0b                	jne    804484 <__udivdi3+0x38>
  804479:	b8 01 00 00 00       	mov    $0x1,%eax
  80447e:	31 d2                	xor    %edx,%edx
  804480:	f7 f7                	div    %edi
  804482:	89 c5                	mov    %eax,%ebp
  804484:	31 d2                	xor    %edx,%edx
  804486:	89 c8                	mov    %ecx,%eax
  804488:	f7 f5                	div    %ebp
  80448a:	89 c1                	mov    %eax,%ecx
  80448c:	89 d8                	mov    %ebx,%eax
  80448e:	f7 f5                	div    %ebp
  804490:	89 cf                	mov    %ecx,%edi
  804492:	89 fa                	mov    %edi,%edx
  804494:	83 c4 1c             	add    $0x1c,%esp
  804497:	5b                   	pop    %ebx
  804498:	5e                   	pop    %esi
  804499:	5f                   	pop    %edi
  80449a:	5d                   	pop    %ebp
  80449b:	c3                   	ret    
  80449c:	39 ce                	cmp    %ecx,%esi
  80449e:	77 28                	ja     8044c8 <__udivdi3+0x7c>
  8044a0:	0f bd fe             	bsr    %esi,%edi
  8044a3:	83 f7 1f             	xor    $0x1f,%edi
  8044a6:	75 40                	jne    8044e8 <__udivdi3+0x9c>
  8044a8:	39 ce                	cmp    %ecx,%esi
  8044aa:	72 0a                	jb     8044b6 <__udivdi3+0x6a>
  8044ac:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8044b0:	0f 87 9e 00 00 00    	ja     804554 <__udivdi3+0x108>
  8044b6:	b8 01 00 00 00       	mov    $0x1,%eax
  8044bb:	89 fa                	mov    %edi,%edx
  8044bd:	83 c4 1c             	add    $0x1c,%esp
  8044c0:	5b                   	pop    %ebx
  8044c1:	5e                   	pop    %esi
  8044c2:	5f                   	pop    %edi
  8044c3:	5d                   	pop    %ebp
  8044c4:	c3                   	ret    
  8044c5:	8d 76 00             	lea    0x0(%esi),%esi
  8044c8:	31 ff                	xor    %edi,%edi
  8044ca:	31 c0                	xor    %eax,%eax
  8044cc:	89 fa                	mov    %edi,%edx
  8044ce:	83 c4 1c             	add    $0x1c,%esp
  8044d1:	5b                   	pop    %ebx
  8044d2:	5e                   	pop    %esi
  8044d3:	5f                   	pop    %edi
  8044d4:	5d                   	pop    %ebp
  8044d5:	c3                   	ret    
  8044d6:	66 90                	xchg   %ax,%ax
  8044d8:	89 d8                	mov    %ebx,%eax
  8044da:	f7 f7                	div    %edi
  8044dc:	31 ff                	xor    %edi,%edi
  8044de:	89 fa                	mov    %edi,%edx
  8044e0:	83 c4 1c             	add    $0x1c,%esp
  8044e3:	5b                   	pop    %ebx
  8044e4:	5e                   	pop    %esi
  8044e5:	5f                   	pop    %edi
  8044e6:	5d                   	pop    %ebp
  8044e7:	c3                   	ret    
  8044e8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8044ed:	89 eb                	mov    %ebp,%ebx
  8044ef:	29 fb                	sub    %edi,%ebx
  8044f1:	89 f9                	mov    %edi,%ecx
  8044f3:	d3 e6                	shl    %cl,%esi
  8044f5:	89 c5                	mov    %eax,%ebp
  8044f7:	88 d9                	mov    %bl,%cl
  8044f9:	d3 ed                	shr    %cl,%ebp
  8044fb:	89 e9                	mov    %ebp,%ecx
  8044fd:	09 f1                	or     %esi,%ecx
  8044ff:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804503:	89 f9                	mov    %edi,%ecx
  804505:	d3 e0                	shl    %cl,%eax
  804507:	89 c5                	mov    %eax,%ebp
  804509:	89 d6                	mov    %edx,%esi
  80450b:	88 d9                	mov    %bl,%cl
  80450d:	d3 ee                	shr    %cl,%esi
  80450f:	89 f9                	mov    %edi,%ecx
  804511:	d3 e2                	shl    %cl,%edx
  804513:	8b 44 24 08          	mov    0x8(%esp),%eax
  804517:	88 d9                	mov    %bl,%cl
  804519:	d3 e8                	shr    %cl,%eax
  80451b:	09 c2                	or     %eax,%edx
  80451d:	89 d0                	mov    %edx,%eax
  80451f:	89 f2                	mov    %esi,%edx
  804521:	f7 74 24 0c          	divl   0xc(%esp)
  804525:	89 d6                	mov    %edx,%esi
  804527:	89 c3                	mov    %eax,%ebx
  804529:	f7 e5                	mul    %ebp
  80452b:	39 d6                	cmp    %edx,%esi
  80452d:	72 19                	jb     804548 <__udivdi3+0xfc>
  80452f:	74 0b                	je     80453c <__udivdi3+0xf0>
  804531:	89 d8                	mov    %ebx,%eax
  804533:	31 ff                	xor    %edi,%edi
  804535:	e9 58 ff ff ff       	jmp    804492 <__udivdi3+0x46>
  80453a:	66 90                	xchg   %ax,%ax
  80453c:	8b 54 24 08          	mov    0x8(%esp),%edx
  804540:	89 f9                	mov    %edi,%ecx
  804542:	d3 e2                	shl    %cl,%edx
  804544:	39 c2                	cmp    %eax,%edx
  804546:	73 e9                	jae    804531 <__udivdi3+0xe5>
  804548:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80454b:	31 ff                	xor    %edi,%edi
  80454d:	e9 40 ff ff ff       	jmp    804492 <__udivdi3+0x46>
  804552:	66 90                	xchg   %ax,%ax
  804554:	31 c0                	xor    %eax,%eax
  804556:	e9 37 ff ff ff       	jmp    804492 <__udivdi3+0x46>
  80455b:	90                   	nop

0080455c <__umoddi3>:
  80455c:	55                   	push   %ebp
  80455d:	57                   	push   %edi
  80455e:	56                   	push   %esi
  80455f:	53                   	push   %ebx
  804560:	83 ec 1c             	sub    $0x1c,%esp
  804563:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804567:	8b 74 24 34          	mov    0x34(%esp),%esi
  80456b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80456f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804573:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804577:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80457b:	89 f3                	mov    %esi,%ebx
  80457d:	89 fa                	mov    %edi,%edx
  80457f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804583:	89 34 24             	mov    %esi,(%esp)
  804586:	85 c0                	test   %eax,%eax
  804588:	75 1a                	jne    8045a4 <__umoddi3+0x48>
  80458a:	39 f7                	cmp    %esi,%edi
  80458c:	0f 86 a2 00 00 00    	jbe    804634 <__umoddi3+0xd8>
  804592:	89 c8                	mov    %ecx,%eax
  804594:	89 f2                	mov    %esi,%edx
  804596:	f7 f7                	div    %edi
  804598:	89 d0                	mov    %edx,%eax
  80459a:	31 d2                	xor    %edx,%edx
  80459c:	83 c4 1c             	add    $0x1c,%esp
  80459f:	5b                   	pop    %ebx
  8045a0:	5e                   	pop    %esi
  8045a1:	5f                   	pop    %edi
  8045a2:	5d                   	pop    %ebp
  8045a3:	c3                   	ret    
  8045a4:	39 f0                	cmp    %esi,%eax
  8045a6:	0f 87 ac 00 00 00    	ja     804658 <__umoddi3+0xfc>
  8045ac:	0f bd e8             	bsr    %eax,%ebp
  8045af:	83 f5 1f             	xor    $0x1f,%ebp
  8045b2:	0f 84 ac 00 00 00    	je     804664 <__umoddi3+0x108>
  8045b8:	bf 20 00 00 00       	mov    $0x20,%edi
  8045bd:	29 ef                	sub    %ebp,%edi
  8045bf:	89 fe                	mov    %edi,%esi
  8045c1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8045c5:	89 e9                	mov    %ebp,%ecx
  8045c7:	d3 e0                	shl    %cl,%eax
  8045c9:	89 d7                	mov    %edx,%edi
  8045cb:	89 f1                	mov    %esi,%ecx
  8045cd:	d3 ef                	shr    %cl,%edi
  8045cf:	09 c7                	or     %eax,%edi
  8045d1:	89 e9                	mov    %ebp,%ecx
  8045d3:	d3 e2                	shl    %cl,%edx
  8045d5:	89 14 24             	mov    %edx,(%esp)
  8045d8:	89 d8                	mov    %ebx,%eax
  8045da:	d3 e0                	shl    %cl,%eax
  8045dc:	89 c2                	mov    %eax,%edx
  8045de:	8b 44 24 08          	mov    0x8(%esp),%eax
  8045e2:	d3 e0                	shl    %cl,%eax
  8045e4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8045e8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8045ec:	89 f1                	mov    %esi,%ecx
  8045ee:	d3 e8                	shr    %cl,%eax
  8045f0:	09 d0                	or     %edx,%eax
  8045f2:	d3 eb                	shr    %cl,%ebx
  8045f4:	89 da                	mov    %ebx,%edx
  8045f6:	f7 f7                	div    %edi
  8045f8:	89 d3                	mov    %edx,%ebx
  8045fa:	f7 24 24             	mull   (%esp)
  8045fd:	89 c6                	mov    %eax,%esi
  8045ff:	89 d1                	mov    %edx,%ecx
  804601:	39 d3                	cmp    %edx,%ebx
  804603:	0f 82 87 00 00 00    	jb     804690 <__umoddi3+0x134>
  804609:	0f 84 91 00 00 00    	je     8046a0 <__umoddi3+0x144>
  80460f:	8b 54 24 04          	mov    0x4(%esp),%edx
  804613:	29 f2                	sub    %esi,%edx
  804615:	19 cb                	sbb    %ecx,%ebx
  804617:	89 d8                	mov    %ebx,%eax
  804619:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80461d:	d3 e0                	shl    %cl,%eax
  80461f:	89 e9                	mov    %ebp,%ecx
  804621:	d3 ea                	shr    %cl,%edx
  804623:	09 d0                	or     %edx,%eax
  804625:	89 e9                	mov    %ebp,%ecx
  804627:	d3 eb                	shr    %cl,%ebx
  804629:	89 da                	mov    %ebx,%edx
  80462b:	83 c4 1c             	add    $0x1c,%esp
  80462e:	5b                   	pop    %ebx
  80462f:	5e                   	pop    %esi
  804630:	5f                   	pop    %edi
  804631:	5d                   	pop    %ebp
  804632:	c3                   	ret    
  804633:	90                   	nop
  804634:	89 fd                	mov    %edi,%ebp
  804636:	85 ff                	test   %edi,%edi
  804638:	75 0b                	jne    804645 <__umoddi3+0xe9>
  80463a:	b8 01 00 00 00       	mov    $0x1,%eax
  80463f:	31 d2                	xor    %edx,%edx
  804641:	f7 f7                	div    %edi
  804643:	89 c5                	mov    %eax,%ebp
  804645:	89 f0                	mov    %esi,%eax
  804647:	31 d2                	xor    %edx,%edx
  804649:	f7 f5                	div    %ebp
  80464b:	89 c8                	mov    %ecx,%eax
  80464d:	f7 f5                	div    %ebp
  80464f:	89 d0                	mov    %edx,%eax
  804651:	e9 44 ff ff ff       	jmp    80459a <__umoddi3+0x3e>
  804656:	66 90                	xchg   %ax,%ax
  804658:	89 c8                	mov    %ecx,%eax
  80465a:	89 f2                	mov    %esi,%edx
  80465c:	83 c4 1c             	add    $0x1c,%esp
  80465f:	5b                   	pop    %ebx
  804660:	5e                   	pop    %esi
  804661:	5f                   	pop    %edi
  804662:	5d                   	pop    %ebp
  804663:	c3                   	ret    
  804664:	3b 04 24             	cmp    (%esp),%eax
  804667:	72 06                	jb     80466f <__umoddi3+0x113>
  804669:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80466d:	77 0f                	ja     80467e <__umoddi3+0x122>
  80466f:	89 f2                	mov    %esi,%edx
  804671:	29 f9                	sub    %edi,%ecx
  804673:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804677:	89 14 24             	mov    %edx,(%esp)
  80467a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80467e:	8b 44 24 04          	mov    0x4(%esp),%eax
  804682:	8b 14 24             	mov    (%esp),%edx
  804685:	83 c4 1c             	add    $0x1c,%esp
  804688:	5b                   	pop    %ebx
  804689:	5e                   	pop    %esi
  80468a:	5f                   	pop    %edi
  80468b:	5d                   	pop    %ebp
  80468c:	c3                   	ret    
  80468d:	8d 76 00             	lea    0x0(%esi),%esi
  804690:	2b 04 24             	sub    (%esp),%eax
  804693:	19 fa                	sbb    %edi,%edx
  804695:	89 d1                	mov    %edx,%ecx
  804697:	89 c6                	mov    %eax,%esi
  804699:	e9 71 ff ff ff       	jmp    80460f <__umoddi3+0xb3>
  80469e:	66 90                	xchg   %ax,%ax
  8046a0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8046a4:	72 ea                	jb     804690 <__umoddi3+0x134>
  8046a6:	89 d9                	mov    %ebx,%ecx
  8046a8:	e9 62 ff ff ff       	jmp    80460f <__umoddi3+0xb3>
