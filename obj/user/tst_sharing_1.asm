
obj/user/tst_sharing_1:     file format elf32-i386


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
  800031:	e8 1f 1d 00 00       	call   801d55 <libmain>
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
  800067:	e8 fe 38 00 00       	call   80396a <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 41 39 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 ae 32 00 00       	call   803375 <malloc>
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
  8000df:	e8 86 38 00 00       	call   80396a <sys_calculate_free_frames>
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
  800125:	68 e0 47 80 00       	push   $0x8047e0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 7f 21 00 00       	call   8022b0 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 7c 38 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 48 80 00       	push   $0x80485c
  800150:	6a 0c                	push   $0xc
  800152:	e8 59 21 00 00       	call   8022b0 <cprintf_colored>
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
  800174:	e8 f1 37 00 00       	call   80396a <sys_calculate_free_frames>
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
  8001b9:	e8 ac 37 00 00       	call   80396a <sys_calculate_free_frames>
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
  8001f8:	68 d4 48 80 00       	push   $0x8048d4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 ac 20 00 00       	call   8022b0 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 a9 37 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 49 80 00       	push   $0x804960
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 7f 20 00 00       	call   8022b0 <cprintf_colored>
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
  800270:	e8 80 3a 00 00       	call   803cf5 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 49 80 00       	push   $0x8049d8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 1a 20 00 00       	call   8022b0 <cprintf_colored>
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
  8002ae:	e8 b7 36 00 00       	call   80396a <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 fa 36 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 ea 32 00 00       	call   8035bb <free>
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
  8002fc:	e8 b4 36 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 4a 80 00       	push   $0x804a10
  800318:	6a 0c                	push   $0xc
  80031a:	e8 91 1f 00 00       	call   8022b0 <cprintf_colored>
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
  8003b4:	68 5c 4a 80 00       	push   $0x804a5c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 f0 1e 00 00       	call   8022b0 <cprintf_colored>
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
  8003d8:	e8 18 39 00 00       	call   803cf5 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 4a 80 00       	push   $0x804a98
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 b2 1e 00 00       	call   8022b0 <cprintf_colored>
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
  800414:	68 d0 4a 80 00       	push   $0x804ad0
  800419:	6a 03                	push   $0x3
  80041b:	e8 90 1e 00 00       	call   8022b0 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 48 2f 00 00       	call   803375 <malloc>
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
  800479:	68 1c 4b 80 00       	push   $0x804b1c
  80047e:	6a 03                	push   $0x3
  800480:	e8 2b 1e 00 00       	call   8022b0 <cprintf_colored>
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
  800542:	68 4c 4b 80 00       	push   $0x804b4c
  800547:	6a 0c                	push   $0xc
  800549:	e8 62 1d 00 00       	call   8022b0 <cprintf_colored>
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
  80061c:	68 4c 4b 80 00       	push   $0x804b4c
  800621:	6a 0c                	push   $0xc
  800623:	e8 88 1c 00 00       	call   8022b0 <cprintf_colored>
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
  8006f6:	68 4c 4b 80 00       	push   $0x804b4c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 ae 1b 00 00       	call   8022b0 <cprintf_colored>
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
  8007d0:	68 4c 4b 80 00       	push   $0x804b4c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 d4 1a 00 00       	call   8022b0 <cprintf_colored>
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
  8008aa:	68 4c 4b 80 00       	push   $0x804b4c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 fa 19 00 00       	call   8022b0 <cprintf_colored>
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
  800984:	68 4c 4b 80 00       	push   $0x804b4c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 20 19 00 00       	call   8022b0 <cprintf_colored>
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
  800a82:	68 4c 4b 80 00       	push   $0x804b4c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 22 18 00 00       	call   8022b0 <cprintf_colored>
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
  800b80:	68 4c 4b 80 00       	push   $0x804b4c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 24 17 00 00       	call   8022b0 <cprintf_colored>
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
  800c7e:	68 4c 4b 80 00       	push   $0x804b4c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 26 16 00 00       	call   8022b0 <cprintf_colored>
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
  800d7c:	68 4c 4b 80 00       	push   $0x804b4c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 28 15 00 00       	call   8022b0 <cprintf_colored>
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
  800e69:	68 4c 4b 80 00       	push   $0x804b4c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 3b 14 00 00       	call   8022b0 <cprintf_colored>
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
  800f56:	68 4c 4b 80 00       	push   $0x804b4c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 4e 13 00 00       	call   8022b0 <cprintf_colored>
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
  801043:	68 4c 4b 80 00       	push   $0x804b4c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 61 12 00 00       	call   8022b0 <cprintf_colored>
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
  801066:	68 9e 4b 80 00       	push   $0x804b9e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 3e 12 00 00       	call   8022b0 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 df 28 00 00       	call   80396a <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 1f 29 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 af 22 00 00       	call   803375 <malloc>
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
  8010f0:	68 bc 4b 80 00       	push   $0x804bbc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 b4 11 00 00       	call   8022b0 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 b1 28 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 4b 80 00       	push   $0x804bf8
  801121:	6a 0c                	push   $0xc
  801123:	e8 88 11 00 00       	call   8022b0 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 3a 28 00 00       	call   80396a <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 4c 80 00       	push   $0x804c68
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 5c 11 00 00       	call   8022b0 <cprintf_colored>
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
  80117e:	e8 f2 21 00 00       	call   803375 <malloc>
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
  801225:	68 b0 4c 80 00       	push   $0x804cb0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 7f 10 00 00       	call   8022b0 <cprintf_colored>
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
  801256:	e8 9a 2a 00 00       	call   803cf5 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4d 80 00       	push   $0x804d10
  801275:	6a 0c                	push   $0xc
  801277:	e8 34 10 00 00       	call   8022b0 <cprintf_colored>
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
  801297:	e8 ae 18 00 00       	call   802b4a <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 ae 26 00 00       	call   80396a <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 f1 26 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 54 4d 80 00       	push   $0x804d54
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 be 0f 00 00       	call   8022b0 <cprintf_colored>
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
  801339:	68 8c 4d 80 00       	push   $0x804d8c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 ab 4d 80 00       	push   $0x804dab
  801348:	e8 68 0c 00 00       	call   801fb5 <_panic>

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
  801391:	68 c8 4d 80 00       	push   $0x804dc8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 ab 4d 80 00       	push   $0x804dab
  8013a0:	e8 10 0c 00 00       	call   801fb5 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4d 80 00       	push   $0x804de8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 fc 0e 00 00       	call   8022b0 <cprintf_colored>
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
  8013e3:	68 40 4e 80 00       	push   $0x804e40
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 c1 0e 00 00       	call   8022b0 <cprintf_colored>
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
  801420:	68 8c 4e 80 00       	push   $0x804e8c
  801425:	6a 03                	push   $0x3
  801427:	e8 84 0e 00 00       	call   8022b0 <cprintf_colored>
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
  80149f:	68 cc 4e 80 00       	push   $0x804ecc
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 05 0e 00 00       	call   8022b0 <cprintf_colored>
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
  80155a:	68 24 4f 80 00       	push   $0x804f24
  80155f:	6a 03                	push   $0x3
  801561:	e8 4a 0d 00 00       	call   8022b0 <cprintf_colored>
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
  8015fe:	68 4b 4f 80 00       	push   $0x804f4b
  801603:	6a 0c                	push   $0xc
  801605:	e8 a6 0c 00 00       	call   8022b0 <cprintf_colored>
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
  80162b:	68 60 4f 80 00       	push   $0x804f60
  801630:	6a 03                	push   $0x3
  801632:	e8 79 0c 00 00       	call   8022b0 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 68 23 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 4f 80 00       	push   $0x804f8c
  801667:	6a 0c                	push   $0xc
  801669:	e8 42 0c 00 00       	call   8022b0 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 f1 22 00 00       	call   80396a <sys_calculate_free_frames>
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
  8016cd:	68 f8 4f 80 00       	push   $0x804ff8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 d7 0b 00 00       	call   8022b0 <cprintf_colored>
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
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 50 50 80 00       	push   $0x805050
  801708:	6a 0e                	push   $0xe
  80170a:	e8 a1 0b 00 00       	call   8022b0 <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 84 50 80 00       	push   $0x805084
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 8f 0b 00 00       	call   8022b0 <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 e0 50 80 00       	push   $0x8050e0
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 7d 0b 00 00       	call   8022b0 <cprintf_colored>
  801733:	83 c4 10             	add    $0x10,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801736:	a1 38 62 94 00       	mov    0x946238,%eax
  80173b:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801741:	a1 38 62 94 00       	mov    0x946238,%eax
  801746:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	72 14                	jb     801764 <_main+0x76>
			panic("InitialWSError1: Please increase the WS size");
  801750:	83 ec 04             	sub    $0x4,%esp
  801753:	68 18 51 80 00       	push   $0x805118
  801758:	6a 1b                	push   $0x1b
  80175a:	68 45 51 80 00       	push   $0x805145
  80175f:	e8 51 08 00 00       	call   801fb5 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	int extraPages = 1;
  801772:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
	uint32 *x, *y, *z ;
	uint32 expected ;
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801779:	c7 45 dc 00 00 00 80 	movl   $0x80000000,-0x24(%ebp)
	int freeFrames, usedDiskPages ;

	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking the creation of shared variables... [45%]\n");
  801780:	83 ec 08             	sub    $0x8,%esp
  801783:	68 5c 51 80 00       	push   $0x80515c
  801788:	6a 03                	push   $0x3
  80178a:	e8 21 0b 00 00       	call   8022b0 <cprintf_colored>
  80178f:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801792:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801799:	e8 cc 21 00 00       	call   80396a <sys_calculate_free_frames>
  80179e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017a1:	e8 0f 22 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  8017a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017a9:	83 ec 04             	sub    $0x4,%esp
  8017ac:	6a 01                	push   $0x1
  8017ae:	68 00 10 00 00       	push   $0x1000
  8017b3:	68 9b 51 80 00       	push   $0x80519b
  8017b8:	e8 18 20 00 00       	call   8037d5 <smalloc>
  8017bd:	83 c4 10             	add    $0x10,%esp
  8017c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (x != (uint32*)pagealloc_start)
  8017c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c6:	39 45 d0             	cmp    %eax,-0x30(%ebp)
  8017c9:	74 19                	je     8017e4 <_main+0xf6>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8017cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017d2:	83 ec 08             	sub    $0x8,%esp
  8017d5:	68 a0 51 80 00       	push   $0x8051a0
  8017da:	6a 0c                	push   $0xc
  8017dc:	e8 cf 0a 00 00       	call   8022b0 <cprintf_colored>
  8017e1:	83 c4 10             	add    $0x10,%esp
		expected = 1+1 ; /*1page +1table*/
  8017e4:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		int diff = (freeFrames - sys_calculate_free_frames());
  8017eb:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  8017ee:	e8 77 21 00 00       	call   80396a <sys_calculate_free_frames>
  8017f3:	29 c3                	sub    %eax,%ebx
  8017f5:	89 d8                	mov    %ebx,%eax
  8017f7:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: Max 1 page for Buddy (if any)*/ ))
  8017fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801800:	01 d0                	add    %edx,%eax
  801802:	89 c2                	mov    %eax,%edx
  801804:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801807:	83 ec 04             	sub    $0x4,%esp
  80180a:	52                   	push   %edx
  80180b:	50                   	push   %eax
  80180c:	ff 75 c8             	pushl  -0x38(%ebp)
  80180f:	e8 24 e8 ff ff       	call   800038 <inRange>
  801814:	83 c4 10             	add    $0x10,%esp
  801817:	85 c0                	test   %eax,%eax
  801819:	75 30                	jne    80184b <_main+0x15d>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong allocation (actual=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  80181b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801822:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801825:	8d 58 03             	lea    0x3(%eax),%ebx
  801828:	8b 75 d8             	mov    -0x28(%ebp),%esi
  80182b:	e8 3a 21 00 00       	call   80396a <sys_calculate_free_frames>
  801830:	29 c6                	sub    %eax,%esi
  801832:	89 f0                	mov    %esi,%eax
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	53                   	push   %ebx
  801838:	ff 75 cc             	pushl  -0x34(%ebp)
  80183b:	50                   	push   %eax
  80183c:	68 10 52 80 00       	push   $0x805210
  801841:	6a 0c                	push   $0xc
  801843:	e8 68 0a 00 00       	call   8022b0 <cprintf_colored>
  801848:	83 c4 20             	add    $0x20,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80184b:	e8 65 21 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  801850:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801853:	74 19                	je     80186e <_main+0x180>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong page file allocation: ");}
  801855:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	68 b4 52 80 00       	push   $0x8052b4
  801864:	6a 0c                	push   $0xc
  801866:	e8 45 0a 00 00       	call   8022b0 <cprintf_colored>
  80186b:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80186e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801871:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801874:	01 c2                	add    %eax,%edx
  801876:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801879:	39 c2                	cmp    %eax,%edx
  80187b:	75 09                	jne    801886 <_main+0x198>
  80187d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801884:	eb 19                	jmp    80189f <_main+0x1b1>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801886:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801889:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80188c:	01 d0                	add    %edx,%eax
  80188e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801891:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801894:	39 c2                	cmp    %eax,%edx
  801896:	75 07                	jne    80189f <_main+0x1b1>
  801898:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  80189f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018a3:	74 04                	je     8018a9 <_main+0x1bb>
  8018a5:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8018a9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8018b0:	e8 b5 20 00 00       	call   80396a <sys_calculate_free_frames>
  8018b5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8018b8:	e8 f8 20 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  8018bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		z = smalloc("z", PAGE_SIZE + 4, 1);
  8018c0:	83 ec 04             	sub    $0x4,%esp
  8018c3:	6a 01                	push   $0x1
  8018c5:	68 04 10 00 00       	push   $0x1004
  8018ca:	68 d5 52 80 00       	push   $0x8052d5
  8018cf:	e8 01 1f 00 00       	call   8037d5 <smalloc>
  8018d4:	83 c4 10             	add    $0x10,%esp
  8018d7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (z != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018dd:	05 00 10 00 00       	add    $0x1000,%eax
  8018e2:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8018e5:	74 19                	je     801900 <_main+0x212>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8018e7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018ee:	83 ec 08             	sub    $0x8,%esp
  8018f1:	68 d8 52 80 00       	push   $0x8052d8
  8018f6:	6a 0c                	push   $0xc
  8018f8:	e8 b3 09 00 00       	call   8022b0 <cprintf_colored>
  8018fd:	83 c4 10             	add    $0x10,%esp
		expected = 2 ; /*2 pages*/
  801900:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801907:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  80190a:	e8 5b 20 00 00       	call   80396a <sys_calculate_free_frames>
  80190f:	29 c3                	sub    %eax,%ebx
  801911:	89 d8                	mov    %ebx,%eax
  801913:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801916:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801919:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	89 c2                	mov    %eax,%edx
  801920:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801923:	83 ec 04             	sub    $0x4,%esp
  801926:	52                   	push   %edx
  801927:	50                   	push   %eax
  801928:	ff 75 c8             	pushl  -0x38(%ebp)
  80192b:	e8 08 e7 ff ff       	call   800038 <inRange>
  801930:	83 c4 10             	add    $0x10,%esp
  801933:	85 c0                	test   %eax,%eax
  801935:	75 26                	jne    80195d <_main+0x26f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801937:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80193e:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801941:	e8 24 20 00 00       	call   80396a <sys_calculate_free_frames>
  801946:	29 c3                	sub    %eax,%ebx
  801948:	89 d8                	mov    %ebx,%eax
  80194a:	ff 75 cc             	pushl  -0x34(%ebp)
  80194d:	50                   	push   %eax
  80194e:	68 48 53 80 00       	push   $0x805348
  801953:	6a 0c                	push   $0xc
  801955:	e8 56 09 00 00       	call   8022b0 <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80195d:	e8 53 20 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  801962:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801965:	74 19                	je     801980 <_main+0x292>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong page file allocation: ");}
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	83 ec 08             	sub    $0x8,%esp
  801971:	68 e4 53 80 00       	push   $0x8053e4
  801976:	6a 0c                	push   $0xc
  801978:	e8 33 09 00 00       	call   8022b0 <cprintf_colored>
  80197d:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801980:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801983:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801986:	01 c2                	add    %eax,%edx
  801988:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80198b:	39 c2                	cmp    %eax,%edx
  80198d:	75 09                	jne    801998 <_main+0x2aa>
  80198f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801996:	eb 19                	jmp    8019b1 <_main+0x2c3>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801998:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80199b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80199e:	01 d0                	add    %edx,%eax
  8019a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019a6:	39 c2                	cmp    %eax,%edx
  8019a8:	75 07                	jne    8019b1 <_main+0x2c3>
  8019aa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  8019b1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019b5:	74 04                	je     8019bb <_main+0x2cd>
  8019b7:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8019bb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8019c2:	e8 a3 1f 00 00       	call   80396a <sys_calculate_free_frames>
  8019c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019ca:	e8 e6 1f 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		y = smalloc("y", 4, 1);
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	6a 01                	push   $0x1
  8019d7:	6a 04                	push   $0x4
  8019d9:	68 05 54 80 00       	push   $0x805405
  8019de:	e8 f2 1d 00 00       	call   8037d5 <smalloc>
  8019e3:	83 c4 10             	add    $0x10,%esp
  8019e6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if (y != (uint32*)(pagealloc_start + 3 * PAGE_SIZE))
  8019e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019ec:	05 00 30 00 00       	add    $0x3000,%eax
  8019f1:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8019f4:	74 19                	je     801a0f <_main+0x321>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8019f6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019fd:	83 ec 08             	sub    $0x8,%esp
  801a00:	68 08 54 80 00       	push   $0x805408
  801a05:	6a 0c                	push   $0xc
  801a07:	e8 a4 08 00 00       	call   8022b0 <cprintf_colored>
  801a0c:	83 c4 10             	add    $0x10,%esp
		expected = 1 ; /*1 page*/
  801a0f:	c7 45 cc 01 00 00 00 	movl   $0x1,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801a16:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a19:	e8 4c 1f 00 00       	call   80396a <sys_calculate_free_frames>
  801a1e:	29 c3                	sub    %eax,%ebx
  801a20:	89 d8                	mov    %ebx,%eax
  801a22:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801a25:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	89 c2                	mov    %eax,%edx
  801a2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a32:	83 ec 04             	sub    $0x4,%esp
  801a35:	52                   	push   %edx
  801a36:	50                   	push   %eax
  801a37:	ff 75 c8             	pushl  -0x38(%ebp)
  801a3a:	e8 f9 e5 ff ff       	call   800038 <inRange>
  801a3f:	83 c4 10             	add    $0x10,%esp
  801a42:	85 c0                	test   %eax,%eax
  801a44:	75 26                	jne    801a6c <_main+0x37e>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801a46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a4d:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a50:	e8 15 1f 00 00       	call   80396a <sys_calculate_free_frames>
  801a55:	29 c3                	sub    %eax,%ebx
  801a57:	89 d8                	mov    %ebx,%eax
  801a59:	ff 75 cc             	pushl  -0x34(%ebp)
  801a5c:	50                   	push   %eax
  801a5d:	68 78 54 80 00       	push   $0x805478
  801a62:	6a 0c                	push   $0xc
  801a64:	e8 47 08 00 00       	call   8022b0 <cprintf_colored>
  801a69:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a6c:	e8 44 1f 00 00       	call   8039b5 <sys_pf_calculate_allocated_pages>
  801a71:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a74:	74 19                	je     801a8f <_main+0x3a1>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong page file allocation: ");}
  801a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a7d:	83 ec 08             	sub    $0x8,%esp
  801a80:	68 14 55 80 00       	push   $0x805514
  801a85:	6a 0c                	push   $0xc
  801a87:	e8 24 08 00 00       	call   8022b0 <cprintf_colored>
  801a8c:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a8f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a95:	01 c2                	add    %eax,%edx
  801a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a9a:	39 c2                	cmp    %eax,%edx
  801a9c:	75 09                	jne    801aa7 <_main+0x3b9>
  801a9e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa5:	eb 19                	jmp    801ac0 <_main+0x3d2>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801aa7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801aaa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801aad:	01 d0                	add    %edx,%eax
  801aaf:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ab2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ab5:	39 c2                	cmp    %eax,%edx
  801ab7:	75 07                	jne    801ac0 <_main+0x3d2>
  801ab9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  801ac0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801ac4:	74 04                	je     801aca <_main+0x3dc>
  801ac6:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
	}

	is_correct = 1;
  801aca:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking the handles... [30%]\n");
  801ad1:	83 ec 08             	sub    $0x8,%esp
  801ad4:	68 38 55 80 00       	push   $0x805538
  801ad9:	6a 03                	push   $0x3
  801adb:	e8 d0 07 00 00       	call   8022b0 <cprintf_colored>
  801ae0:	83 c4 10             	add    $0x10,%esp
	{
		if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801ae3:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae8:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801aee:	83 f8 03             	cmp    $0x3,%eax
  801af1:	74 19                	je     801b0c <_main+0x41e>
		{
			is_correct = 0;
  801af3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801afa:	83 ec 08             	sub    $0x8,%esp
  801afd:	68 64 55 80 00       	push   $0x805564
  801b02:	6a 0c                	push   $0xc
  801b04:	e8 a7 07 00 00       	call   8022b0 <cprintf_colored>
  801b09:	83 c4 10             	add    $0x10,%esp
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
  801b0c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b1a:	eb 7c                	jmp    801b98 <_main+0x4aa>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
  801b1c:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
  801b22:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b25:	89 d0                	mov    %edx,%eax
  801b27:	c1 e0 03             	shl    $0x3,%eax
  801b2a:	01 d0                	add    %edx,%eax
  801b2c:	01 c0                	add    %eax,%eax
  801b2e:	01 d0                	add    %edx,%eax
  801b30:	c1 e0 02             	shl    $0x2,%eax
  801b33:	01 c8                	add    %ecx,%eax
  801b35:	05 88 05 00 00       	add    $0x588,%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	3c 78                	cmp    $0x78,%al
  801b3e:	75 05                	jne    801b45 <_main+0x457>
  801b40:	ff 45 e8             	incl   -0x18(%ebp)
  801b43:	eb 50                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
  801b45:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
  801b4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b4e:	89 d0                	mov    %edx,%eax
  801b50:	c1 e0 03             	shl    $0x3,%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	01 c0                	add    %eax,%eax
  801b57:	01 d0                	add    %edx,%eax
  801b59:	c1 e0 02             	shl    $0x2,%eax
  801b5c:	01 c8                	add    %ecx,%eax
  801b5e:	05 88 05 00 00       	add    $0x588,%eax
  801b63:	8a 00                	mov    (%eax),%al
  801b65:	3c 79                	cmp    $0x79,%al
  801b67:	75 05                	jne    801b6e <_main+0x480>
  801b69:	ff 45 e8             	incl   -0x18(%ebp)
  801b6c:	eb 27                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
  801b6e:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
  801b74:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b77:	89 d0                	mov    %edx,%eax
  801b79:	c1 e0 03             	shl    $0x3,%eax
  801b7c:	01 d0                	add    %edx,%eax
  801b7e:	01 c0                	add    %eax,%eax
  801b80:	01 d0                	add    %edx,%eax
  801b82:	c1 e0 02             	shl    $0x2,%eax
  801b85:	01 c8                	add    %ecx,%eax
  801b87:	05 88 05 00 00       	add    $0x588,%eax
  801b8c:	8a 00                	mov    (%eax),%al
  801b8e:	3c 7a                	cmp    $0x7a,%al
  801b90:	75 03                	jne    801b95 <_main+0x4a7>
  801b92:	ff 45 e8             	incl   -0x18(%ebp)
			is_correct = 0;
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b95:	ff 45 e4             	incl   -0x1c(%ebp)
  801b98:	83 7d e4 1f          	cmpl   $0x1f,-0x1c(%ebp)
  801b9c:	0f 8e 7a ff ff ff    	jle    801b1c <_main+0x42e>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
		}
		if (numOfCorrectHandles != 3)
  801ba2:	83 7d e8 03          	cmpl   $0x3,-0x18(%ebp)
  801ba6:	74 19                	je     801bc1 <_main+0x4d3>
		{
			is_correct = 0;
  801ba8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles info is not stored correctly\n");
  801baf:	83 ec 08             	sub    $0x8,%esp
  801bb2:	68 90 55 80 00       	push   $0x805590
  801bb7:	6a 0c                	push   $0xc
  801bb9:	e8 f2 06 00 00       	call   8022b0 <cprintf_colored>
  801bbe:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 30 ;
  801bc1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bc5:	74 04                	je     801bcb <_main+0x4dd>
  801bc7:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)

	is_correct = 1;
  801bcb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
  801bd2:	83 ec 08             	sub    $0x8,%esp
  801bd5:	68 c0 55 80 00       	push   $0x8055c0
  801bda:	6a 03                	push   $0x3
  801bdc:	e8 cf 06 00 00       	call   8022b0 <cprintf_colored>
  801be1:	83 c4 10             	add    $0x10,%esp
	{
		int i=0;
  801be4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<PAGE_SIZE/4;i++)
  801beb:	eb 2d                	jmp    801c1a <_main+0x52c>
		{
			x[i] = -1;
  801bed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bf7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bfa:	01 d0                	add    %edx,%eax
  801bfc:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			y[i] = -1;
  801c02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c05:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c0c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c0f:	01 d0                	add    %edx,%eax
  801c11:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

	is_correct = 1;
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
	{
		int i=0;
		for(;i<PAGE_SIZE/4;i++)
  801c17:	ff 45 e0             	incl   -0x20(%ebp)
  801c1a:	81 7d e0 ff 03 00 00 	cmpl   $0x3ff,-0x20(%ebp)
  801c21:	7e ca                	jle    801bed <_main+0x4ff>
		{
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
  801c23:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<2*PAGE_SIZE/4;i++)
  801c2a:	eb 18                	jmp    801c44 <_main+0x556>
		{
			z[i] = -1;
  801c2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c2f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801c39:	01 d0                	add    %edx,%eax
  801c3b:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
		for(;i<2*PAGE_SIZE/4;i++)
  801c41:	ff 45 e0             	incl   -0x20(%ebp)
  801c44:	81 7d e0 ff 07 00 00 	cmpl   $0x7ff,-0x20(%ebp)
  801c4b:	7e df                	jle    801c2c <_main+0x53e>
		{
			z[i] = -1;
		}

		if( x[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c4d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c50:	8b 00                	mov    (%eax),%eax
  801c52:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c55:	74 19                	je     801c70 <_main+0x582>
  801c57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c5e:	83 ec 08             	sub    $0x8,%esp
  801c61:	68 f0 55 80 00       	push   $0x8055f0
  801c66:	6a 0c                	push   $0xc
  801c68:	e8 43 06 00 00       	call   8022b0 <cprintf_colored>
  801c6d:	83 c4 10             	add    $0x10,%esp
		if( x[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c70:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c73:	05 fc 0f 00 00       	add    $0xffc,%eax
  801c78:	8b 00                	mov    (%eax),%eax
  801c7a:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c7d:	74 19                	je     801c98 <_main+0x5aa>
  801c7f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c86:	83 ec 08             	sub    $0x8,%esp
  801c89:	68 f0 55 80 00       	push   $0x8055f0
  801c8e:	6a 0c                	push   $0xc
  801c90:	e8 1b 06 00 00       	call   8022b0 <cprintf_colored>
  801c95:	83 c4 10             	add    $0x10,%esp

		if( y[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c98:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ca0:	74 19                	je     801cbb <_main+0x5cd>
  801ca2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	68 f0 55 80 00       	push   $0x8055f0
  801cb1:	6a 0c                	push   $0xc
  801cb3:	e8 f8 05 00 00       	call   8022b0 <cprintf_colored>
  801cb8:	83 c4 10             	add    $0x10,%esp
		if( y[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801cbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801cbe:	05 fc 0f 00 00       	add    $0xffc,%eax
  801cc3:	8b 00                	mov    (%eax),%eax
  801cc5:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cc8:	74 19                	je     801ce3 <_main+0x5f5>
  801cca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cd1:	83 ec 08             	sub    $0x8,%esp
  801cd4:	68 f0 55 80 00       	push   $0x8055f0
  801cd9:	6a 0c                	push   $0xc
  801cdb:	e8 d0 05 00 00       	call   8022b0 <cprintf_colored>
  801ce0:	83 c4 10             	add    $0x10,%esp

		if( z[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801ce3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ce6:	8b 00                	mov    (%eax),%eax
  801ce8:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ceb:	74 19                	je     801d06 <_main+0x618>
  801ced:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cf4:	83 ec 08             	sub    $0x8,%esp
  801cf7:	68 f0 55 80 00       	push   $0x8055f0
  801cfc:	6a 0c                	push   $0xc
  801cfe:	e8 ad 05 00 00       	call   8022b0 <cprintf_colored>
  801d03:	83 c4 10             	add    $0x10,%esp
		if( z[2*PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801d06:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d09:	05 fc 1f 00 00       	add    $0x1ffc,%eax
  801d0e:	8b 00                	mov    (%eax),%eax
  801d10:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d13:	74 19                	je     801d2e <_main+0x640>
  801d15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1c:	83 ec 08             	sub    $0x8,%esp
  801d1f:	68 f0 55 80 00       	push   $0x8055f0
  801d24:	6a 0c                	push   $0xc
  801d26:	e8 85 05 00 00       	call   8022b0 <cprintf_colored>
  801d2b:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)
  801d2e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d32:	74 04                	je     801d38 <_main+0x64a>
		eval += 25 ;
  801d34:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	cprintf_colored(TEXT_light_green, "%~\n%~Test of Shared Variables [Create] [1] completed. Eval = %d%%\n\n", eval);
  801d38:	83 ec 04             	sub    $0x4,%esp
  801d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3e:	68 20 56 80 00       	push   $0x805620
  801d43:	6a 0a                	push   $0xa
  801d45:	e8 66 05 00 00       	call   8022b0 <cprintf_colored>
  801d4a:	83 c4 10             	add    $0x10,%esp

	return;
  801d4d:	90                   	nop
}
  801d4e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d51:	5b                   	pop    %ebx
  801d52:	5e                   	pop    %esi
  801d53:	5d                   	pop    %ebp
  801d54:	c3                   	ret    

00801d55 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801d55:	55                   	push   %ebp
  801d56:	89 e5                	mov    %esp,%ebp
  801d58:	57                   	push   %edi
  801d59:	56                   	push   %esi
  801d5a:	53                   	push   %ebx
  801d5b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801d61:	e8 cc 1d 00 00       	call   803b32 <sys_getenvindex>
  801d66:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d69:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d6c:	89 d0                	mov    %edx,%eax
  801d6e:	c1 e0 03             	shl    $0x3,%eax
  801d71:	01 d0                	add    %edx,%eax
  801d73:	c1 e0 07             	shl    $0x7,%eax
  801d76:	29 d0                	sub    %edx,%eax
  801d78:	c1 e0 02             	shl    $0x2,%eax
  801d7b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d80:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d85:	a1 38 62 94 00       	mov    0x946238,%eax
  801d8a:	8a 40 10             	mov    0x10(%eax),%al
  801d8d:	84 c0                	test   %al,%al
  801d8f:	74 0d                	je     801d9e <libmain+0x49>
		binaryname = myEnv->prog_name;
  801d91:	a1 38 62 94 00       	mov    0x946238,%eax
  801d96:	83 c0 10             	add    $0x10,%eax
  801d99:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801d9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da2:	7e 0a                	jle    801dae <libmain+0x59>
		binaryname = argv[0];
  801da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da7:	8b 00                	mov    (%eax),%eax
  801da9:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801dae:	83 ec 08             	sub    $0x8,%esp
  801db1:	ff 75 0c             	pushl  0xc(%ebp)
  801db4:	ff 75 08             	pushl  0x8(%ebp)
  801db7:	e8 32 f9 ff ff       	call   8016ee <_main>
  801dbc:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dbf:	a1 00 60 80 00       	mov    0x806000,%eax
  801dc4:	85 c0                	test   %eax,%eax
  801dc6:	0f 84 b7 01 00 00    	je     801f83 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801dcc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801dd2:	bb a0 57 80 00       	mov    $0x8057a0,%ebx
  801dd7:	ba 0e 00 00 00       	mov    $0xe,%edx
  801ddc:	89 c7                	mov    %eax,%edi
  801dde:	89 de                	mov    %ebx,%esi
  801de0:	89 d1                	mov    %edx,%ecx
  801de2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801de4:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801dea:	b9 56 00 00 00       	mov    $0x56,%ecx
  801def:	b0 00                	mov    $0x0,%al
  801df1:	89 d7                	mov    %edx,%edi
  801df3:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801df5:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801dfc:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801dff:	83 ec 08             	sub    $0x8,%esp
  801e02:	50                   	push   %eax
  801e03:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801e09:	50                   	push   %eax
  801e0a:	e8 23 1f 00 00       	call   803d32 <sys_utilities>
  801e0f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e12:	e8 a3 1a 00 00       	call   8038ba <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	68 7c 56 80 00       	push   $0x80567c
  801e1f:	e8 5f 04 00 00       	call   802283 <cprintf>
  801e24:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	74 58                	je     801e86 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e2e:	e8 1d 1f 00 00       	call   803d50 <sys_get_optimal_num_faults>
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e36:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e3c:	bb 04 58 80 00       	mov    $0x805804,%ebx
  801e41:	ba 11 00 00 00       	mov    $0x11,%edx
  801e46:	89 c7                	mov    %eax,%edi
  801e48:	89 de                	mov    %ebx,%esi
  801e4a:	89 d1                	mov    %edx,%ecx
  801e4c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801e4e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801e51:	b9 53 00 00 00       	mov    $0x53,%ecx
  801e56:	b0 00                	mov    $0x0,%al
  801e58:	89 d7                	mov    %edx,%edi
  801e5a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801e5c:	83 ec 08             	sub    $0x8,%esp
  801e5f:	ff 75 dc             	pushl  -0x24(%ebp)
  801e62:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e68:	50                   	push   %eax
  801e69:	e8 c4 1e 00 00       	call   803d32 <sys_utilities>
  801e6e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e71:	83 ec 08             	sub    $0x8,%esp
  801e74:	ff 75 dc             	pushl  -0x24(%ebp)
  801e77:	68 a4 56 80 00       	push   $0x8056a4
  801e7c:	e8 02 04 00 00       	call   802283 <cprintf>
  801e81:	83 c4 10             	add    $0x10,%esp
  801e84:	eb 59                	jmp    801edf <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e86:	a1 38 62 94 00       	mov    0x946238,%eax
  801e8b:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801e91:	a1 38 62 94 00       	mov    0x946238,%eax
  801e96:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	52                   	push   %edx
  801ea0:	50                   	push   %eax
  801ea1:	68 c8 56 80 00       	push   $0x8056c8
  801ea6:	e8 d8 03 00 00       	call   802283 <cprintf>
  801eab:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801eae:	a1 38 62 94 00       	mov    0x946238,%eax
  801eb3:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801eb9:	a1 38 62 94 00       	mov    0x946238,%eax
  801ebe:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801ec4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec9:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801ecf:	51                   	push   %ecx
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	68 f0 56 80 00       	push   $0x8056f0
  801ed7:	e8 a7 03 00 00       	call   802283 <cprintf>
  801edc:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801edf:	a1 38 62 94 00       	mov    0x946238,%eax
  801ee4:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	50                   	push   %eax
  801eee:	68 48 57 80 00       	push   $0x805748
  801ef3:	e8 8b 03 00 00       	call   802283 <cprintf>
  801ef8:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801efb:	83 ec 0c             	sub    $0xc,%esp
  801efe:	68 5c 57 80 00       	push   $0x80575c
  801f03:	e8 7b 03 00 00       	call   802283 <cprintf>
  801f08:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f0b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f12:	eb 28                	jmp    801f3c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f14:	a1 38 62 94 00       	mov    0x946238,%eax
  801f19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f1c:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f22:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801f25:	83 ec 04             	sub    $0x4,%esp
  801f28:	50                   	push   %eax
  801f29:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f2c:	68 73 57 80 00       	push   $0x805773
  801f31:	e8 4d 03 00 00       	call   802283 <cprintf>
  801f36:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f39:	ff 45 e4             	incl   -0x1c(%ebp)
  801f3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801f40:	7e d2                	jle    801f14 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f42:	83 ec 0c             	sub    $0xc,%esp
  801f45:	68 82 57 80 00       	push   $0x805782
  801f4a:	e8 34 03 00 00       	call   802283 <cprintf>
  801f4f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801f52:	a1 38 62 94 00       	mov    0x946238,%eax
  801f57:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801f5d:	83 ec 08             	sub    $0x8,%esp
  801f60:	50                   	push   %eax
  801f61:	68 86 57 80 00       	push   $0x805786
  801f66:	e8 18 03 00 00       	call   802283 <cprintf>
  801f6b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f6e:	83 ec 0c             	sub    $0xc,%esp
  801f71:	68 7c 56 80 00       	push   $0x80567c
  801f76:	e8 08 03 00 00       	call   802283 <cprintf>
  801f7b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f7e:	e8 51 19 00 00       	call   8038d4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801f83:	e8 1f 00 00 00       	call   801fa7 <exit>
}
  801f88:	90                   	nop
  801f89:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801f8c:	5b                   	pop    %ebx
  801f8d:	5e                   	pop    %esi
  801f8e:	5f                   	pop    %edi
  801f8f:	5d                   	pop    %ebp
  801f90:	c3                   	ret    

00801f91 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801f91:	55                   	push   %ebp
  801f92:	89 e5                	mov    %esp,%ebp
  801f94:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801f97:	83 ec 0c             	sub    $0xc,%esp
  801f9a:	6a 00                	push   $0x0
  801f9c:	e8 5d 1b 00 00       	call   803afe <sys_destroy_env>
  801fa1:	83 c4 10             	add    $0x10,%esp
}
  801fa4:	90                   	nop
  801fa5:	c9                   	leave  
  801fa6:	c3                   	ret    

00801fa7 <exit>:

void
exit(void)
{
  801fa7:	55                   	push   %ebp
  801fa8:	89 e5                	mov    %esp,%ebp
  801faa:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fad:	e8 b2 1b 00 00       	call   803b64 <sys_exit_env>
}
  801fb2:	90                   	nop
  801fb3:	c9                   	leave  
  801fb4:	c3                   	ret    

00801fb5 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fb5:	55                   	push   %ebp
  801fb6:	89 e5                	mov    %esp,%ebp
  801fb8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fbb:	8d 45 10             	lea    0x10(%ebp),%eax
  801fbe:	83 c0 04             	add    $0x4,%eax
  801fc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fc4:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fc9:	85 c0                	test   %eax,%eax
  801fcb:	74 16                	je     801fe3 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fcd:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fd2:	83 ec 08             	sub    $0x8,%esp
  801fd5:	50                   	push   %eax
  801fd6:	68 68 58 80 00       	push   $0x805868
  801fdb:	e8 a3 02 00 00       	call   802283 <cprintf>
  801fe0:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801fe3:	a1 04 60 80 00       	mov    0x806004,%eax
  801fe8:	83 ec 0c             	sub    $0xc,%esp
  801feb:	ff 75 0c             	pushl  0xc(%ebp)
  801fee:	ff 75 08             	pushl  0x8(%ebp)
  801ff1:	50                   	push   %eax
  801ff2:	68 70 58 80 00       	push   $0x805870
  801ff7:	6a 74                	push   $0x74
  801ff9:	e8 b2 02 00 00       	call   8022b0 <cprintf_colored>
  801ffe:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802001:	8b 45 10             	mov    0x10(%ebp),%eax
  802004:	83 ec 08             	sub    $0x8,%esp
  802007:	ff 75 f4             	pushl  -0xc(%ebp)
  80200a:	50                   	push   %eax
  80200b:	e8 04 02 00 00       	call   802214 <vcprintf>
  802010:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802013:	83 ec 08             	sub    $0x8,%esp
  802016:	6a 00                	push   $0x0
  802018:	68 98 58 80 00       	push   $0x805898
  80201d:	e8 f2 01 00 00       	call   802214 <vcprintf>
  802022:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802025:	e8 7d ff ff ff       	call   801fa7 <exit>

	// should not return here
	while (1) ;
  80202a:	eb fe                	jmp    80202a <_panic+0x75>

0080202c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
  80202f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802032:	a1 38 62 94 00       	mov    0x946238,%eax
  802037:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80203d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802040:	39 c2                	cmp    %eax,%edx
  802042:	74 14                	je     802058 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802044:	83 ec 04             	sub    $0x4,%esp
  802047:	68 9c 58 80 00       	push   $0x80589c
  80204c:	6a 26                	push   $0x26
  80204e:	68 e8 58 80 00       	push   $0x8058e8
  802053:	e8 5d ff ff ff       	call   801fb5 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802058:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80205f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802066:	e9 c5 00 00 00       	jmp    802130 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80206b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80206e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802075:	8b 45 08             	mov    0x8(%ebp),%eax
  802078:	01 d0                	add    %edx,%eax
  80207a:	8b 00                	mov    (%eax),%eax
  80207c:	85 c0                	test   %eax,%eax
  80207e:	75 08                	jne    802088 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802080:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802083:	e9 a5 00 00 00       	jmp    80212d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802088:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80208f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802096:	eb 69                	jmp    802101 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802098:	a1 38 62 94 00       	mov    0x946238,%eax
  80209d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020a3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020a6:	89 d0                	mov    %edx,%eax
  8020a8:	01 c0                	add    %eax,%eax
  8020aa:	01 d0                	add    %edx,%eax
  8020ac:	c1 e0 03             	shl    $0x3,%eax
  8020af:	01 c8                	add    %ecx,%eax
  8020b1:	8a 40 04             	mov    0x4(%eax),%al
  8020b4:	84 c0                	test   %al,%al
  8020b6:	75 46                	jne    8020fe <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020b8:	a1 38 62 94 00       	mov    0x946238,%eax
  8020bd:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020c3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020c6:	89 d0                	mov    %edx,%eax
  8020c8:	01 c0                	add    %eax,%eax
  8020ca:	01 d0                	add    %edx,%eax
  8020cc:	c1 e0 03             	shl    $0x3,%eax
  8020cf:	01 c8                	add    %ecx,%eax
  8020d1:	8b 00                	mov    (%eax),%eax
  8020d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020d6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d9:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020de:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020e3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8020ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ed:	01 c8                	add    %ecx,%eax
  8020ef:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020f1:	39 c2                	cmp    %eax,%edx
  8020f3:	75 09                	jne    8020fe <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8020f5:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8020fc:	eb 15                	jmp    802113 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020fe:	ff 45 e8             	incl   -0x18(%ebp)
  802101:	a1 38 62 94 00       	mov    0x946238,%eax
  802106:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80210c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80210f:	39 c2                	cmp    %eax,%edx
  802111:	77 85                	ja     802098 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802113:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802117:	75 14                	jne    80212d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802119:	83 ec 04             	sub    $0x4,%esp
  80211c:	68 f4 58 80 00       	push   $0x8058f4
  802121:	6a 3a                	push   $0x3a
  802123:	68 e8 58 80 00       	push   $0x8058e8
  802128:	e8 88 fe ff ff       	call   801fb5 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80212d:	ff 45 f0             	incl   -0x10(%ebp)
  802130:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802133:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802136:	0f 8c 2f ff ff ff    	jl     80206b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80213c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802143:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80214a:	eb 26                	jmp    802172 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80214c:	a1 38 62 94 00       	mov    0x946238,%eax
  802151:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802157:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80215a:	89 d0                	mov    %edx,%eax
  80215c:	01 c0                	add    %eax,%eax
  80215e:	01 d0                	add    %edx,%eax
  802160:	c1 e0 03             	shl    $0x3,%eax
  802163:	01 c8                	add    %ecx,%eax
  802165:	8a 40 04             	mov    0x4(%eax),%al
  802168:	3c 01                	cmp    $0x1,%al
  80216a:	75 03                	jne    80216f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80216c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80216f:	ff 45 e0             	incl   -0x20(%ebp)
  802172:	a1 38 62 94 00       	mov    0x946238,%eax
  802177:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80217d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802180:	39 c2                	cmp    %eax,%edx
  802182:	77 c8                	ja     80214c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802184:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802187:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80218a:	74 14                	je     8021a0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80218c:	83 ec 04             	sub    $0x4,%esp
  80218f:	68 48 59 80 00       	push   $0x805948
  802194:	6a 44                	push   $0x44
  802196:	68 e8 58 80 00       	push   $0x8058e8
  80219b:	e8 15 fe ff ff       	call   801fb5 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021a0:	90                   	nop
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
  8021a6:	53                   	push   %ebx
  8021a7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ad:	8b 00                	mov    (%eax),%eax
  8021af:	8d 48 01             	lea    0x1(%eax),%ecx
  8021b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021b5:	89 0a                	mov    %ecx,(%edx)
  8021b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8021ba:	88 d1                	mov    %dl,%cl
  8021bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021bf:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c6:	8b 00                	mov    (%eax),%eax
  8021c8:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021cd:	75 30                	jne    8021ff <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021cf:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  8021d5:	a0 40 62 94 00       	mov    0x946240,%al
  8021da:	0f b6 c0             	movzbl %al,%eax
  8021dd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021e0:	8b 09                	mov    (%ecx),%ecx
  8021e2:	89 cb                	mov    %ecx,%ebx
  8021e4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021e7:	83 c1 08             	add    $0x8,%ecx
  8021ea:	52                   	push   %edx
  8021eb:	50                   	push   %eax
  8021ec:	53                   	push   %ebx
  8021ed:	51                   	push   %ecx
  8021ee:	e8 83 16 00 00       	call   803876 <sys_cputs>
  8021f3:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8021f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8021ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802202:	8b 40 04             	mov    0x4(%eax),%eax
  802205:	8d 50 01             	lea    0x1(%eax),%edx
  802208:	8b 45 0c             	mov    0xc(%ebp),%eax
  80220b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80220e:	90                   	nop
  80220f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802212:	c9                   	leave  
  802213:	c3                   	ret    

00802214 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
  802217:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80221d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802224:	00 00 00 
	b.cnt = 0;
  802227:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80222e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802231:	ff 75 0c             	pushl  0xc(%ebp)
  802234:	ff 75 08             	pushl  0x8(%ebp)
  802237:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80223d:	50                   	push   %eax
  80223e:	68 a3 21 80 00       	push   $0x8021a3
  802243:	e8 5a 02 00 00       	call   8024a2 <vprintfmt>
  802248:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80224b:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  802251:	a0 40 62 94 00       	mov    0x946240,%al
  802256:	0f b6 c0             	movzbl %al,%eax
  802259:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80225f:	52                   	push   %edx
  802260:	50                   	push   %eax
  802261:	51                   	push   %ecx
  802262:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802268:	83 c0 08             	add    $0x8,%eax
  80226b:	50                   	push   %eax
  80226c:	e8 05 16 00 00       	call   803876 <sys_cputs>
  802271:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802274:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  80227b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802281:	c9                   	leave  
  802282:	c3                   	ret    

00802283 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802283:	55                   	push   %ebp
  802284:	89 e5                	mov    %esp,%ebp
  802286:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802289:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  802290:	8d 45 0c             	lea    0xc(%ebp),%eax
  802293:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802296:	8b 45 08             	mov    0x8(%ebp),%eax
  802299:	83 ec 08             	sub    $0x8,%esp
  80229c:	ff 75 f4             	pushl  -0xc(%ebp)
  80229f:	50                   	push   %eax
  8022a0:	e8 6f ff ff ff       	call   802214 <vcprintf>
  8022a5:	83 c4 10             	add    $0x10,%esp
  8022a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022ae:	c9                   	leave  
  8022af:	c3                   	ret    

008022b0 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022b0:	55                   	push   %ebp
  8022b1:	89 e5                	mov    %esp,%ebp
  8022b3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022b6:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c0:	c1 e0 08             	shl    $0x8,%eax
  8022c3:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  8022c8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022cb:	83 c0 04             	add    $0x4,%eax
  8022ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022d4:	83 ec 08             	sub    $0x8,%esp
  8022d7:	ff 75 f4             	pushl  -0xc(%ebp)
  8022da:	50                   	push   %eax
  8022db:	e8 34 ff ff ff       	call   802214 <vcprintf>
  8022e0:	83 c4 10             	add    $0x10,%esp
  8022e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8022e6:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  8022ed:	07 00 00 

	return cnt;
  8022f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022f3:	c9                   	leave  
  8022f4:	c3                   	ret    

008022f5 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8022f5:	55                   	push   %ebp
  8022f6:	89 e5                	mov    %esp,%ebp
  8022f8:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8022fb:	e8 ba 15 00 00       	call   8038ba <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802300:	8d 45 0c             	lea    0xc(%ebp),%eax
  802303:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802306:	8b 45 08             	mov    0x8(%ebp),%eax
  802309:	83 ec 08             	sub    $0x8,%esp
  80230c:	ff 75 f4             	pushl  -0xc(%ebp)
  80230f:	50                   	push   %eax
  802310:	e8 ff fe ff ff       	call   802214 <vcprintf>
  802315:	83 c4 10             	add    $0x10,%esp
  802318:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80231b:	e8 b4 15 00 00       	call   8038d4 <sys_unlock_cons>
	return cnt;
  802320:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802323:	c9                   	leave  
  802324:	c3                   	ret    

00802325 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802325:	55                   	push   %ebp
  802326:	89 e5                	mov    %esp,%ebp
  802328:	53                   	push   %ebx
  802329:	83 ec 14             	sub    $0x14,%esp
  80232c:	8b 45 10             	mov    0x10(%ebp),%eax
  80232f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802332:	8b 45 14             	mov    0x14(%ebp),%eax
  802335:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802338:	8b 45 18             	mov    0x18(%ebp),%eax
  80233b:	ba 00 00 00 00       	mov    $0x0,%edx
  802340:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802343:	77 55                	ja     80239a <printnum+0x75>
  802345:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802348:	72 05                	jb     80234f <printnum+0x2a>
  80234a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80234d:	77 4b                	ja     80239a <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80234f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802352:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802355:	8b 45 18             	mov    0x18(%ebp),%eax
  802358:	ba 00 00 00 00       	mov    $0x0,%edx
  80235d:	52                   	push   %edx
  80235e:	50                   	push   %eax
  80235f:	ff 75 f4             	pushl  -0xc(%ebp)
  802362:	ff 75 f0             	pushl  -0x10(%ebp)
  802365:	e8 02 22 00 00       	call   80456c <__udivdi3>
  80236a:	83 c4 10             	add    $0x10,%esp
  80236d:	83 ec 04             	sub    $0x4,%esp
  802370:	ff 75 20             	pushl  0x20(%ebp)
  802373:	53                   	push   %ebx
  802374:	ff 75 18             	pushl  0x18(%ebp)
  802377:	52                   	push   %edx
  802378:	50                   	push   %eax
  802379:	ff 75 0c             	pushl  0xc(%ebp)
  80237c:	ff 75 08             	pushl  0x8(%ebp)
  80237f:	e8 a1 ff ff ff       	call   802325 <printnum>
  802384:	83 c4 20             	add    $0x20,%esp
  802387:	eb 1a                	jmp    8023a3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  802389:	83 ec 08             	sub    $0x8,%esp
  80238c:	ff 75 0c             	pushl  0xc(%ebp)
  80238f:	ff 75 20             	pushl  0x20(%ebp)
  802392:	8b 45 08             	mov    0x8(%ebp),%eax
  802395:	ff d0                	call   *%eax
  802397:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80239a:	ff 4d 1c             	decl   0x1c(%ebp)
  80239d:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023a1:	7f e6                	jg     802389 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023a3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023a6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023b1:	53                   	push   %ebx
  8023b2:	51                   	push   %ecx
  8023b3:	52                   	push   %edx
  8023b4:	50                   	push   %eax
  8023b5:	e8 c2 22 00 00       	call   80467c <__umoddi3>
  8023ba:	83 c4 10             	add    $0x10,%esp
  8023bd:	05 b4 5b 80 00       	add    $0x805bb4,%eax
  8023c2:	8a 00                	mov    (%eax),%al
  8023c4:	0f be c0             	movsbl %al,%eax
  8023c7:	83 ec 08             	sub    $0x8,%esp
  8023ca:	ff 75 0c             	pushl  0xc(%ebp)
  8023cd:	50                   	push   %eax
  8023ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d1:	ff d0                	call   *%eax
  8023d3:	83 c4 10             	add    $0x10,%esp
}
  8023d6:	90                   	nop
  8023d7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023da:	c9                   	leave  
  8023db:	c3                   	ret    

008023dc <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023dc:	55                   	push   %ebp
  8023dd:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023df:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023e3:	7e 1c                	jle    802401 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8023e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e8:	8b 00                	mov    (%eax),%eax
  8023ea:	8d 50 08             	lea    0x8(%eax),%edx
  8023ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f0:	89 10                	mov    %edx,(%eax)
  8023f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f5:	8b 00                	mov    (%eax),%eax
  8023f7:	83 e8 08             	sub    $0x8,%eax
  8023fa:	8b 50 04             	mov    0x4(%eax),%edx
  8023fd:	8b 00                	mov    (%eax),%eax
  8023ff:	eb 40                	jmp    802441 <getuint+0x65>
	else if (lflag)
  802401:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802405:	74 1e                	je     802425 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802407:	8b 45 08             	mov    0x8(%ebp),%eax
  80240a:	8b 00                	mov    (%eax),%eax
  80240c:	8d 50 04             	lea    0x4(%eax),%edx
  80240f:	8b 45 08             	mov    0x8(%ebp),%eax
  802412:	89 10                	mov    %edx,(%eax)
  802414:	8b 45 08             	mov    0x8(%ebp),%eax
  802417:	8b 00                	mov    (%eax),%eax
  802419:	83 e8 04             	sub    $0x4,%eax
  80241c:	8b 00                	mov    (%eax),%eax
  80241e:	ba 00 00 00 00       	mov    $0x0,%edx
  802423:	eb 1c                	jmp    802441 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802425:	8b 45 08             	mov    0x8(%ebp),%eax
  802428:	8b 00                	mov    (%eax),%eax
  80242a:	8d 50 04             	lea    0x4(%eax),%edx
  80242d:	8b 45 08             	mov    0x8(%ebp),%eax
  802430:	89 10                	mov    %edx,(%eax)
  802432:	8b 45 08             	mov    0x8(%ebp),%eax
  802435:	8b 00                	mov    (%eax),%eax
  802437:	83 e8 04             	sub    $0x4,%eax
  80243a:	8b 00                	mov    (%eax),%eax
  80243c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802441:	5d                   	pop    %ebp
  802442:	c3                   	ret    

00802443 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802443:	55                   	push   %ebp
  802444:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802446:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80244a:	7e 1c                	jle    802468 <getint+0x25>
		return va_arg(*ap, long long);
  80244c:	8b 45 08             	mov    0x8(%ebp),%eax
  80244f:	8b 00                	mov    (%eax),%eax
  802451:	8d 50 08             	lea    0x8(%eax),%edx
  802454:	8b 45 08             	mov    0x8(%ebp),%eax
  802457:	89 10                	mov    %edx,(%eax)
  802459:	8b 45 08             	mov    0x8(%ebp),%eax
  80245c:	8b 00                	mov    (%eax),%eax
  80245e:	83 e8 08             	sub    $0x8,%eax
  802461:	8b 50 04             	mov    0x4(%eax),%edx
  802464:	8b 00                	mov    (%eax),%eax
  802466:	eb 38                	jmp    8024a0 <getint+0x5d>
	else if (lflag)
  802468:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80246c:	74 1a                	je     802488 <getint+0x45>
		return va_arg(*ap, long);
  80246e:	8b 45 08             	mov    0x8(%ebp),%eax
  802471:	8b 00                	mov    (%eax),%eax
  802473:	8d 50 04             	lea    0x4(%eax),%edx
  802476:	8b 45 08             	mov    0x8(%ebp),%eax
  802479:	89 10                	mov    %edx,(%eax)
  80247b:	8b 45 08             	mov    0x8(%ebp),%eax
  80247e:	8b 00                	mov    (%eax),%eax
  802480:	83 e8 04             	sub    $0x4,%eax
  802483:	8b 00                	mov    (%eax),%eax
  802485:	99                   	cltd   
  802486:	eb 18                	jmp    8024a0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  802488:	8b 45 08             	mov    0x8(%ebp),%eax
  80248b:	8b 00                	mov    (%eax),%eax
  80248d:	8d 50 04             	lea    0x4(%eax),%edx
  802490:	8b 45 08             	mov    0x8(%ebp),%eax
  802493:	89 10                	mov    %edx,(%eax)
  802495:	8b 45 08             	mov    0x8(%ebp),%eax
  802498:	8b 00                	mov    (%eax),%eax
  80249a:	83 e8 04             	sub    $0x4,%eax
  80249d:	8b 00                	mov    (%eax),%eax
  80249f:	99                   	cltd   
}
  8024a0:	5d                   	pop    %ebp
  8024a1:	c3                   	ret    

008024a2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024a2:	55                   	push   %ebp
  8024a3:	89 e5                	mov    %esp,%ebp
  8024a5:	56                   	push   %esi
  8024a6:	53                   	push   %ebx
  8024a7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024aa:	eb 17                	jmp    8024c3 <vprintfmt+0x21>
			if (ch == '\0')
  8024ac:	85 db                	test   %ebx,%ebx
  8024ae:	0f 84 c1 03 00 00    	je     802875 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024b4:	83 ec 08             	sub    $0x8,%esp
  8024b7:	ff 75 0c             	pushl  0xc(%ebp)
  8024ba:	53                   	push   %ebx
  8024bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024be:	ff d0                	call   *%eax
  8024c0:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8024c6:	8d 50 01             	lea    0x1(%eax),%edx
  8024c9:	89 55 10             	mov    %edx,0x10(%ebp)
  8024cc:	8a 00                	mov    (%eax),%al
  8024ce:	0f b6 d8             	movzbl %al,%ebx
  8024d1:	83 fb 25             	cmp    $0x25,%ebx
  8024d4:	75 d6                	jne    8024ac <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024d6:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024da:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024e1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8024e8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8024ef:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8024f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8024f9:	8d 50 01             	lea    0x1(%eax),%edx
  8024fc:	89 55 10             	mov    %edx,0x10(%ebp)
  8024ff:	8a 00                	mov    (%eax),%al
  802501:	0f b6 d8             	movzbl %al,%ebx
  802504:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802507:	83 f8 5b             	cmp    $0x5b,%eax
  80250a:	0f 87 3d 03 00 00    	ja     80284d <vprintfmt+0x3ab>
  802510:	8b 04 85 d8 5b 80 00 	mov    0x805bd8(,%eax,4),%eax
  802517:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802519:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80251d:	eb d7                	jmp    8024f6 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80251f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802523:	eb d1                	jmp    8024f6 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802525:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80252c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80252f:	89 d0                	mov    %edx,%eax
  802531:	c1 e0 02             	shl    $0x2,%eax
  802534:	01 d0                	add    %edx,%eax
  802536:	01 c0                	add    %eax,%eax
  802538:	01 d8                	add    %ebx,%eax
  80253a:	83 e8 30             	sub    $0x30,%eax
  80253d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802540:	8b 45 10             	mov    0x10(%ebp),%eax
  802543:	8a 00                	mov    (%eax),%al
  802545:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802548:	83 fb 2f             	cmp    $0x2f,%ebx
  80254b:	7e 3e                	jle    80258b <vprintfmt+0xe9>
  80254d:	83 fb 39             	cmp    $0x39,%ebx
  802550:	7f 39                	jg     80258b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802552:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802555:	eb d5                	jmp    80252c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802557:	8b 45 14             	mov    0x14(%ebp),%eax
  80255a:	83 c0 04             	add    $0x4,%eax
  80255d:	89 45 14             	mov    %eax,0x14(%ebp)
  802560:	8b 45 14             	mov    0x14(%ebp),%eax
  802563:	83 e8 04             	sub    $0x4,%eax
  802566:	8b 00                	mov    (%eax),%eax
  802568:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80256b:	eb 1f                	jmp    80258c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80256d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802571:	79 83                	jns    8024f6 <vprintfmt+0x54>
				width = 0;
  802573:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80257a:	e9 77 ff ff ff       	jmp    8024f6 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80257f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802586:	e9 6b ff ff ff       	jmp    8024f6 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80258b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80258c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802590:	0f 89 60 ff ff ff    	jns    8024f6 <vprintfmt+0x54>
				width = precision, precision = -1;
  802596:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802599:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80259c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025a3:	e9 4e ff ff ff       	jmp    8024f6 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025a8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025ab:	e9 46 ff ff ff       	jmp    8024f6 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8025b3:	83 c0 04             	add    $0x4,%eax
  8025b6:	89 45 14             	mov    %eax,0x14(%ebp)
  8025b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8025bc:	83 e8 04             	sub    $0x4,%eax
  8025bf:	8b 00                	mov    (%eax),%eax
  8025c1:	83 ec 08             	sub    $0x8,%esp
  8025c4:	ff 75 0c             	pushl  0xc(%ebp)
  8025c7:	50                   	push   %eax
  8025c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cb:	ff d0                	call   *%eax
  8025cd:	83 c4 10             	add    $0x10,%esp
			break;
  8025d0:	e9 9b 02 00 00       	jmp    802870 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d8:	83 c0 04             	add    $0x4,%eax
  8025db:	89 45 14             	mov    %eax,0x14(%ebp)
  8025de:	8b 45 14             	mov    0x14(%ebp),%eax
  8025e1:	83 e8 04             	sub    $0x4,%eax
  8025e4:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8025e6:	85 db                	test   %ebx,%ebx
  8025e8:	79 02                	jns    8025ec <vprintfmt+0x14a>
				err = -err;
  8025ea:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8025ec:	83 fb 64             	cmp    $0x64,%ebx
  8025ef:	7f 0b                	jg     8025fc <vprintfmt+0x15a>
  8025f1:	8b 34 9d 20 5a 80 00 	mov    0x805a20(,%ebx,4),%esi
  8025f8:	85 f6                	test   %esi,%esi
  8025fa:	75 19                	jne    802615 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8025fc:	53                   	push   %ebx
  8025fd:	68 c5 5b 80 00       	push   $0x805bc5
  802602:	ff 75 0c             	pushl  0xc(%ebp)
  802605:	ff 75 08             	pushl  0x8(%ebp)
  802608:	e8 70 02 00 00       	call   80287d <printfmt>
  80260d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802610:	e9 5b 02 00 00       	jmp    802870 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802615:	56                   	push   %esi
  802616:	68 ce 5b 80 00       	push   $0x805bce
  80261b:	ff 75 0c             	pushl  0xc(%ebp)
  80261e:	ff 75 08             	pushl  0x8(%ebp)
  802621:	e8 57 02 00 00       	call   80287d <printfmt>
  802626:	83 c4 10             	add    $0x10,%esp
			break;
  802629:	e9 42 02 00 00       	jmp    802870 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80262e:	8b 45 14             	mov    0x14(%ebp),%eax
  802631:	83 c0 04             	add    $0x4,%eax
  802634:	89 45 14             	mov    %eax,0x14(%ebp)
  802637:	8b 45 14             	mov    0x14(%ebp),%eax
  80263a:	83 e8 04             	sub    $0x4,%eax
  80263d:	8b 30                	mov    (%eax),%esi
  80263f:	85 f6                	test   %esi,%esi
  802641:	75 05                	jne    802648 <vprintfmt+0x1a6>
				p = "(null)";
  802643:	be d1 5b 80 00       	mov    $0x805bd1,%esi
			if (width > 0 && padc != '-')
  802648:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80264c:	7e 6d                	jle    8026bb <vprintfmt+0x219>
  80264e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802652:	74 67                	je     8026bb <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802654:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802657:	83 ec 08             	sub    $0x8,%esp
  80265a:	50                   	push   %eax
  80265b:	56                   	push   %esi
  80265c:	e8 1e 03 00 00       	call   80297f <strnlen>
  802661:	83 c4 10             	add    $0x10,%esp
  802664:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802667:	eb 16                	jmp    80267f <vprintfmt+0x1dd>
					putch(padc, putdat);
  802669:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80266d:	83 ec 08             	sub    $0x8,%esp
  802670:	ff 75 0c             	pushl  0xc(%ebp)
  802673:	50                   	push   %eax
  802674:	8b 45 08             	mov    0x8(%ebp),%eax
  802677:	ff d0                	call   *%eax
  802679:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80267c:	ff 4d e4             	decl   -0x1c(%ebp)
  80267f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802683:	7f e4                	jg     802669 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802685:	eb 34                	jmp    8026bb <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802687:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80268b:	74 1c                	je     8026a9 <vprintfmt+0x207>
  80268d:	83 fb 1f             	cmp    $0x1f,%ebx
  802690:	7e 05                	jle    802697 <vprintfmt+0x1f5>
  802692:	83 fb 7e             	cmp    $0x7e,%ebx
  802695:	7e 12                	jle    8026a9 <vprintfmt+0x207>
					putch('?', putdat);
  802697:	83 ec 08             	sub    $0x8,%esp
  80269a:	ff 75 0c             	pushl  0xc(%ebp)
  80269d:	6a 3f                	push   $0x3f
  80269f:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a2:	ff d0                	call   *%eax
  8026a4:	83 c4 10             	add    $0x10,%esp
  8026a7:	eb 0f                	jmp    8026b8 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026a9:	83 ec 08             	sub    $0x8,%esp
  8026ac:	ff 75 0c             	pushl  0xc(%ebp)
  8026af:	53                   	push   %ebx
  8026b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b3:	ff d0                	call   *%eax
  8026b5:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026b8:	ff 4d e4             	decl   -0x1c(%ebp)
  8026bb:	89 f0                	mov    %esi,%eax
  8026bd:	8d 70 01             	lea    0x1(%eax),%esi
  8026c0:	8a 00                	mov    (%eax),%al
  8026c2:	0f be d8             	movsbl %al,%ebx
  8026c5:	85 db                	test   %ebx,%ebx
  8026c7:	74 24                	je     8026ed <vprintfmt+0x24b>
  8026c9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026cd:	78 b8                	js     802687 <vprintfmt+0x1e5>
  8026cf:	ff 4d e0             	decl   -0x20(%ebp)
  8026d2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026d6:	79 af                	jns    802687 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026d8:	eb 13                	jmp    8026ed <vprintfmt+0x24b>
				putch(' ', putdat);
  8026da:	83 ec 08             	sub    $0x8,%esp
  8026dd:	ff 75 0c             	pushl  0xc(%ebp)
  8026e0:	6a 20                	push   $0x20
  8026e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e5:	ff d0                	call   *%eax
  8026e7:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026ea:	ff 4d e4             	decl   -0x1c(%ebp)
  8026ed:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026f1:	7f e7                	jg     8026da <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8026f3:	e9 78 01 00 00       	jmp    802870 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8026f8:	83 ec 08             	sub    $0x8,%esp
  8026fb:	ff 75 e8             	pushl  -0x18(%ebp)
  8026fe:	8d 45 14             	lea    0x14(%ebp),%eax
  802701:	50                   	push   %eax
  802702:	e8 3c fd ff ff       	call   802443 <getint>
  802707:	83 c4 10             	add    $0x10,%esp
  80270a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80270d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802710:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802713:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802716:	85 d2                	test   %edx,%edx
  802718:	79 23                	jns    80273d <vprintfmt+0x29b>
				putch('-', putdat);
  80271a:	83 ec 08             	sub    $0x8,%esp
  80271d:	ff 75 0c             	pushl  0xc(%ebp)
  802720:	6a 2d                	push   $0x2d
  802722:	8b 45 08             	mov    0x8(%ebp),%eax
  802725:	ff d0                	call   *%eax
  802727:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80272a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80272d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802730:	f7 d8                	neg    %eax
  802732:	83 d2 00             	adc    $0x0,%edx
  802735:	f7 da                	neg    %edx
  802737:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80273a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80273d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802744:	e9 bc 00 00 00       	jmp    802805 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802749:	83 ec 08             	sub    $0x8,%esp
  80274c:	ff 75 e8             	pushl  -0x18(%ebp)
  80274f:	8d 45 14             	lea    0x14(%ebp),%eax
  802752:	50                   	push   %eax
  802753:	e8 84 fc ff ff       	call   8023dc <getuint>
  802758:	83 c4 10             	add    $0x10,%esp
  80275b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80275e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802761:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802768:	e9 98 00 00 00       	jmp    802805 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80276d:	83 ec 08             	sub    $0x8,%esp
  802770:	ff 75 0c             	pushl  0xc(%ebp)
  802773:	6a 58                	push   $0x58
  802775:	8b 45 08             	mov    0x8(%ebp),%eax
  802778:	ff d0                	call   *%eax
  80277a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80277d:	83 ec 08             	sub    $0x8,%esp
  802780:	ff 75 0c             	pushl  0xc(%ebp)
  802783:	6a 58                	push   $0x58
  802785:	8b 45 08             	mov    0x8(%ebp),%eax
  802788:	ff d0                	call   *%eax
  80278a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80278d:	83 ec 08             	sub    $0x8,%esp
  802790:	ff 75 0c             	pushl  0xc(%ebp)
  802793:	6a 58                	push   $0x58
  802795:	8b 45 08             	mov    0x8(%ebp),%eax
  802798:	ff d0                	call   *%eax
  80279a:	83 c4 10             	add    $0x10,%esp
			break;
  80279d:	e9 ce 00 00 00       	jmp    802870 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027a2:	83 ec 08             	sub    $0x8,%esp
  8027a5:	ff 75 0c             	pushl  0xc(%ebp)
  8027a8:	6a 30                	push   $0x30
  8027aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ad:	ff d0                	call   *%eax
  8027af:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027b2:	83 ec 08             	sub    $0x8,%esp
  8027b5:	ff 75 0c             	pushl  0xc(%ebp)
  8027b8:	6a 78                	push   $0x78
  8027ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bd:	ff d0                	call   *%eax
  8027bf:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8027c5:	83 c0 04             	add    $0x4,%eax
  8027c8:	89 45 14             	mov    %eax,0x14(%ebp)
  8027cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8027ce:	83 e8 04             	sub    $0x4,%eax
  8027d1:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027d6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027dd:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8027e4:	eb 1f                	jmp    802805 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8027e6:	83 ec 08             	sub    $0x8,%esp
  8027e9:	ff 75 e8             	pushl  -0x18(%ebp)
  8027ec:	8d 45 14             	lea    0x14(%ebp),%eax
  8027ef:	50                   	push   %eax
  8027f0:	e8 e7 fb ff ff       	call   8023dc <getuint>
  8027f5:	83 c4 10             	add    $0x10,%esp
  8027f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027fb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8027fe:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802805:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802809:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80280c:	83 ec 04             	sub    $0x4,%esp
  80280f:	52                   	push   %edx
  802810:	ff 75 e4             	pushl  -0x1c(%ebp)
  802813:	50                   	push   %eax
  802814:	ff 75 f4             	pushl  -0xc(%ebp)
  802817:	ff 75 f0             	pushl  -0x10(%ebp)
  80281a:	ff 75 0c             	pushl  0xc(%ebp)
  80281d:	ff 75 08             	pushl  0x8(%ebp)
  802820:	e8 00 fb ff ff       	call   802325 <printnum>
  802825:	83 c4 20             	add    $0x20,%esp
			break;
  802828:	eb 46                	jmp    802870 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80282a:	83 ec 08             	sub    $0x8,%esp
  80282d:	ff 75 0c             	pushl  0xc(%ebp)
  802830:	53                   	push   %ebx
  802831:	8b 45 08             	mov    0x8(%ebp),%eax
  802834:	ff d0                	call   *%eax
  802836:	83 c4 10             	add    $0x10,%esp
			break;
  802839:	eb 35                	jmp    802870 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80283b:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802842:	eb 2c                	jmp    802870 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802844:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80284b:	eb 23                	jmp    802870 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80284d:	83 ec 08             	sub    $0x8,%esp
  802850:	ff 75 0c             	pushl  0xc(%ebp)
  802853:	6a 25                	push   $0x25
  802855:	8b 45 08             	mov    0x8(%ebp),%eax
  802858:	ff d0                	call   *%eax
  80285a:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80285d:	ff 4d 10             	decl   0x10(%ebp)
  802860:	eb 03                	jmp    802865 <vprintfmt+0x3c3>
  802862:	ff 4d 10             	decl   0x10(%ebp)
  802865:	8b 45 10             	mov    0x10(%ebp),%eax
  802868:	48                   	dec    %eax
  802869:	8a 00                	mov    (%eax),%al
  80286b:	3c 25                	cmp    $0x25,%al
  80286d:	75 f3                	jne    802862 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80286f:	90                   	nop
		}
	}
  802870:	e9 35 fc ff ff       	jmp    8024aa <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802875:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802876:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802879:	5b                   	pop    %ebx
  80287a:	5e                   	pop    %esi
  80287b:	5d                   	pop    %ebp
  80287c:	c3                   	ret    

0080287d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
  802880:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802883:	8d 45 10             	lea    0x10(%ebp),%eax
  802886:	83 c0 04             	add    $0x4,%eax
  802889:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80288c:	8b 45 10             	mov    0x10(%ebp),%eax
  80288f:	ff 75 f4             	pushl  -0xc(%ebp)
  802892:	50                   	push   %eax
  802893:	ff 75 0c             	pushl  0xc(%ebp)
  802896:	ff 75 08             	pushl  0x8(%ebp)
  802899:	e8 04 fc ff ff       	call   8024a2 <vprintfmt>
  80289e:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028a1:	90                   	nop
  8028a2:	c9                   	leave  
  8028a3:	c3                   	ret    

008028a4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028a4:	55                   	push   %ebp
  8028a5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028aa:	8b 40 08             	mov    0x8(%eax),%eax
  8028ad:	8d 50 01             	lea    0x1(%eax),%edx
  8028b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b3:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b9:	8b 10                	mov    (%eax),%edx
  8028bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028be:	8b 40 04             	mov    0x4(%eax),%eax
  8028c1:	39 c2                	cmp    %eax,%edx
  8028c3:	73 12                	jae    8028d7 <sprintputch+0x33>
		*b->buf++ = ch;
  8028c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c8:	8b 00                	mov    (%eax),%eax
  8028ca:	8d 48 01             	lea    0x1(%eax),%ecx
  8028cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d0:	89 0a                	mov    %ecx,(%edx)
  8028d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8028d5:	88 10                	mov    %dl,(%eax)
}
  8028d7:	90                   	nop
  8028d8:	5d                   	pop    %ebp
  8028d9:	c3                   	ret    

008028da <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028da:	55                   	push   %ebp
  8028db:	89 e5                	mov    %esp,%ebp
  8028dd:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e3:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8028e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ef:	01 d0                	add    %edx,%eax
  8028f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028f4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8028fb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028ff:	74 06                	je     802907 <vsnprintf+0x2d>
  802901:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802905:	7f 07                	jg     80290e <vsnprintf+0x34>
		return -E_INVAL;
  802907:	b8 03 00 00 00       	mov    $0x3,%eax
  80290c:	eb 20                	jmp    80292e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80290e:	ff 75 14             	pushl  0x14(%ebp)
  802911:	ff 75 10             	pushl  0x10(%ebp)
  802914:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802917:	50                   	push   %eax
  802918:	68 a4 28 80 00       	push   $0x8028a4
  80291d:	e8 80 fb ff ff       	call   8024a2 <vprintfmt>
  802922:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802925:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802928:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80292b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80292e:	c9                   	leave  
  80292f:	c3                   	ret    

00802930 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802930:	55                   	push   %ebp
  802931:	89 e5                	mov    %esp,%ebp
  802933:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802936:	8d 45 10             	lea    0x10(%ebp),%eax
  802939:	83 c0 04             	add    $0x4,%eax
  80293c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80293f:	8b 45 10             	mov    0x10(%ebp),%eax
  802942:	ff 75 f4             	pushl  -0xc(%ebp)
  802945:	50                   	push   %eax
  802946:	ff 75 0c             	pushl  0xc(%ebp)
  802949:	ff 75 08             	pushl  0x8(%ebp)
  80294c:	e8 89 ff ff ff       	call   8028da <vsnprintf>
  802951:	83 c4 10             	add    $0x10,%esp
  802954:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802957:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80295a:	c9                   	leave  
  80295b:	c3                   	ret    

0080295c <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80295c:	55                   	push   %ebp
  80295d:	89 e5                	mov    %esp,%ebp
  80295f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802962:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802969:	eb 06                	jmp    802971 <strlen+0x15>
		n++;
  80296b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80296e:	ff 45 08             	incl   0x8(%ebp)
  802971:	8b 45 08             	mov    0x8(%ebp),%eax
  802974:	8a 00                	mov    (%eax),%al
  802976:	84 c0                	test   %al,%al
  802978:	75 f1                	jne    80296b <strlen+0xf>
		n++;
	return n;
  80297a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80297d:	c9                   	leave  
  80297e:	c3                   	ret    

0080297f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80297f:	55                   	push   %ebp
  802980:	89 e5                	mov    %esp,%ebp
  802982:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802985:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80298c:	eb 09                	jmp    802997 <strnlen+0x18>
		n++;
  80298e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802991:	ff 45 08             	incl   0x8(%ebp)
  802994:	ff 4d 0c             	decl   0xc(%ebp)
  802997:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80299b:	74 09                	je     8029a6 <strnlen+0x27>
  80299d:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a0:	8a 00                	mov    (%eax),%al
  8029a2:	84 c0                	test   %al,%al
  8029a4:	75 e8                	jne    80298e <strnlen+0xf>
		n++;
	return n;
  8029a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029a9:	c9                   	leave  
  8029aa:	c3                   	ret    

008029ab <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029ab:	55                   	push   %ebp
  8029ac:	89 e5                	mov    %esp,%ebp
  8029ae:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029b7:	90                   	nop
  8029b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bb:	8d 50 01             	lea    0x1(%eax),%edx
  8029be:	89 55 08             	mov    %edx,0x8(%ebp)
  8029c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029c4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029c7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029ca:	8a 12                	mov    (%edx),%dl
  8029cc:	88 10                	mov    %dl,(%eax)
  8029ce:	8a 00                	mov    (%eax),%al
  8029d0:	84 c0                	test   %al,%al
  8029d2:	75 e4                	jne    8029b8 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029d7:	c9                   	leave  
  8029d8:	c3                   	ret    

008029d9 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029d9:	55                   	push   %ebp
  8029da:	89 e5                	mov    %esp,%ebp
  8029dc:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029df:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8029e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029ec:	eb 1f                	jmp    802a0d <strncpy+0x34>
		*dst++ = *src;
  8029ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f1:	8d 50 01             	lea    0x1(%eax),%edx
  8029f4:	89 55 08             	mov    %edx,0x8(%ebp)
  8029f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029fa:	8a 12                	mov    (%edx),%dl
  8029fc:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8029fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a01:	8a 00                	mov    (%eax),%al
  802a03:	84 c0                	test   %al,%al
  802a05:	74 03                	je     802a0a <strncpy+0x31>
			src++;
  802a07:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a0a:	ff 45 fc             	incl   -0x4(%ebp)
  802a0d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a10:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a13:	72 d9                	jb     8029ee <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a15:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a18:	c9                   	leave  
  802a19:	c3                   	ret    

00802a1a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a1a:	55                   	push   %ebp
  802a1b:	89 e5                	mov    %esp,%ebp
  802a1d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a20:	8b 45 08             	mov    0x8(%ebp),%eax
  802a23:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a26:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a2a:	74 30                	je     802a5c <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a2c:	eb 16                	jmp    802a44 <strlcpy+0x2a>
			*dst++ = *src++;
  802a2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a31:	8d 50 01             	lea    0x1(%eax),%edx
  802a34:	89 55 08             	mov    %edx,0x8(%ebp)
  802a37:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a3a:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a3d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a40:	8a 12                	mov    (%edx),%dl
  802a42:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a44:	ff 4d 10             	decl   0x10(%ebp)
  802a47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a4b:	74 09                	je     802a56 <strlcpy+0x3c>
  802a4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a50:	8a 00                	mov    (%eax),%al
  802a52:	84 c0                	test   %al,%al
  802a54:	75 d8                	jne    802a2e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a56:	8b 45 08             	mov    0x8(%ebp),%eax
  802a59:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a5c:	8b 55 08             	mov    0x8(%ebp),%edx
  802a5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a62:	29 c2                	sub    %eax,%edx
  802a64:	89 d0                	mov    %edx,%eax
}
  802a66:	c9                   	leave  
  802a67:	c3                   	ret    

00802a68 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a68:	55                   	push   %ebp
  802a69:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a6b:	eb 06                	jmp    802a73 <strcmp+0xb>
		p++, q++;
  802a6d:	ff 45 08             	incl   0x8(%ebp)
  802a70:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a73:	8b 45 08             	mov    0x8(%ebp),%eax
  802a76:	8a 00                	mov    (%eax),%al
  802a78:	84 c0                	test   %al,%al
  802a7a:	74 0e                	je     802a8a <strcmp+0x22>
  802a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7f:	8a 10                	mov    (%eax),%dl
  802a81:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a84:	8a 00                	mov    (%eax),%al
  802a86:	38 c2                	cmp    %al,%dl
  802a88:	74 e3                	je     802a6d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8d:	8a 00                	mov    (%eax),%al
  802a8f:	0f b6 d0             	movzbl %al,%edx
  802a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a95:	8a 00                	mov    (%eax),%al
  802a97:	0f b6 c0             	movzbl %al,%eax
  802a9a:	29 c2                	sub    %eax,%edx
  802a9c:	89 d0                	mov    %edx,%eax
}
  802a9e:	5d                   	pop    %ebp
  802a9f:	c3                   	ret    

00802aa0 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802aa0:	55                   	push   %ebp
  802aa1:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802aa3:	eb 09                	jmp    802aae <strncmp+0xe>
		n--, p++, q++;
  802aa5:	ff 4d 10             	decl   0x10(%ebp)
  802aa8:	ff 45 08             	incl   0x8(%ebp)
  802aab:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802aae:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ab2:	74 17                	je     802acb <strncmp+0x2b>
  802ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab7:	8a 00                	mov    (%eax),%al
  802ab9:	84 c0                	test   %al,%al
  802abb:	74 0e                	je     802acb <strncmp+0x2b>
  802abd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac0:	8a 10                	mov    (%eax),%dl
  802ac2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac5:	8a 00                	mov    (%eax),%al
  802ac7:	38 c2                	cmp    %al,%dl
  802ac9:	74 da                	je     802aa5 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802acb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802acf:	75 07                	jne    802ad8 <strncmp+0x38>
		return 0;
  802ad1:	b8 00 00 00 00       	mov    $0x0,%eax
  802ad6:	eb 14                	jmp    802aec <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802ad8:	8b 45 08             	mov    0x8(%ebp),%eax
  802adb:	8a 00                	mov    (%eax),%al
  802add:	0f b6 d0             	movzbl %al,%edx
  802ae0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae3:	8a 00                	mov    (%eax),%al
  802ae5:	0f b6 c0             	movzbl %al,%eax
  802ae8:	29 c2                	sub    %eax,%edx
  802aea:	89 d0                	mov    %edx,%eax
}
  802aec:	5d                   	pop    %ebp
  802aed:	c3                   	ret    

00802aee <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802aee:	55                   	push   %ebp
  802aef:	89 e5                	mov    %esp,%ebp
  802af1:	83 ec 04             	sub    $0x4,%esp
  802af4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af7:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802afa:	eb 12                	jmp    802b0e <strchr+0x20>
		if (*s == c)
  802afc:	8b 45 08             	mov    0x8(%ebp),%eax
  802aff:	8a 00                	mov    (%eax),%al
  802b01:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b04:	75 05                	jne    802b0b <strchr+0x1d>
			return (char *) s;
  802b06:	8b 45 08             	mov    0x8(%ebp),%eax
  802b09:	eb 11                	jmp    802b1c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b0b:	ff 45 08             	incl   0x8(%ebp)
  802b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b11:	8a 00                	mov    (%eax),%al
  802b13:	84 c0                	test   %al,%al
  802b15:	75 e5                	jne    802afc <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b17:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b1c:	c9                   	leave  
  802b1d:	c3                   	ret    

00802b1e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b1e:	55                   	push   %ebp
  802b1f:	89 e5                	mov    %esp,%ebp
  802b21:	83 ec 04             	sub    $0x4,%esp
  802b24:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b27:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b2a:	eb 0d                	jmp    802b39 <strfind+0x1b>
		if (*s == c)
  802b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2f:	8a 00                	mov    (%eax),%al
  802b31:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b34:	74 0e                	je     802b44 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b36:	ff 45 08             	incl   0x8(%ebp)
  802b39:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3c:	8a 00                	mov    (%eax),%al
  802b3e:	84 c0                	test   %al,%al
  802b40:	75 ea                	jne    802b2c <strfind+0xe>
  802b42:	eb 01                	jmp    802b45 <strfind+0x27>
		if (*s == c)
			break;
  802b44:	90                   	nop
	return (char *) s;
  802b45:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b48:	c9                   	leave  
  802b49:	c3                   	ret    

00802b4a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b4a:	55                   	push   %ebp
  802b4b:	89 e5                	mov    %esp,%ebp
  802b4d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b50:	8b 45 08             	mov    0x8(%ebp),%eax
  802b53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b56:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b5a:	76 63                	jbe    802bbf <memset+0x75>
		uint64 data_block = c;
  802b5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b5f:	99                   	cltd   
  802b60:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b63:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b6c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b70:	c1 e0 08             	shl    $0x8,%eax
  802b73:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b76:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b7f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802b83:	c1 e0 10             	shl    $0x10,%eax
  802b86:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b89:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802b8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b92:	89 c2                	mov    %eax,%edx
  802b94:	b8 00 00 00 00       	mov    $0x0,%eax
  802b99:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b9c:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802b9f:	eb 18                	jmp    802bb9 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802ba1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ba4:	8d 41 08             	lea    0x8(%ecx),%eax
  802ba7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802baa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bb0:	89 01                	mov    %eax,(%ecx)
  802bb2:	89 51 04             	mov    %edx,0x4(%ecx)
  802bb5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bb9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bbd:	77 e2                	ja     802ba1 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bbf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bc3:	74 23                	je     802be8 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802bc5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bc8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bcb:	eb 0e                	jmp    802bdb <memset+0x91>
			*p8++ = (uint8)c;
  802bcd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bd0:	8d 50 01             	lea    0x1(%eax),%edx
  802bd3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bd9:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bdb:	8b 45 10             	mov    0x10(%ebp),%eax
  802bde:	8d 50 ff             	lea    -0x1(%eax),%edx
  802be1:	89 55 10             	mov    %edx,0x10(%ebp)
  802be4:	85 c0                	test   %eax,%eax
  802be6:	75 e5                	jne    802bcd <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802be8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802beb:	c9                   	leave  
  802bec:	c3                   	ret    

00802bed <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802bed:	55                   	push   %ebp
  802bee:	89 e5                	mov    %esp,%ebp
  802bf0:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bf6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bfc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802bff:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c03:	76 24                	jbe    802c29 <memcpy+0x3c>
		while(n >= 8){
  802c05:	eb 1c                	jmp    802c23 <memcpy+0x36>
			*d64 = *s64;
  802c07:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c0a:	8b 50 04             	mov    0x4(%eax),%edx
  802c0d:	8b 00                	mov    (%eax),%eax
  802c0f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c12:	89 01                	mov    %eax,(%ecx)
  802c14:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c17:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c1b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c1f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c23:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c27:	77 de                	ja     802c07 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c2d:	74 31                	je     802c60 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c32:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c38:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c3b:	eb 16                	jmp    802c53 <memcpy+0x66>
			*d8++ = *s8++;
  802c3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c40:	8d 50 01             	lea    0x1(%eax),%edx
  802c43:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c49:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c4c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c4f:	8a 12                	mov    (%edx),%dl
  802c51:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c53:	8b 45 10             	mov    0x10(%ebp),%eax
  802c56:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c59:	89 55 10             	mov    %edx,0x10(%ebp)
  802c5c:	85 c0                	test   %eax,%eax
  802c5e:	75 dd                	jne    802c3d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c60:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c63:	c9                   	leave  
  802c64:	c3                   	ret    

00802c65 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c65:	55                   	push   %ebp
  802c66:	89 e5                	mov    %esp,%ebp
  802c68:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c71:	8b 45 08             	mov    0x8(%ebp),%eax
  802c74:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c77:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c7a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c7d:	73 50                	jae    802ccf <memmove+0x6a>
  802c7f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c82:	8b 45 10             	mov    0x10(%ebp),%eax
  802c85:	01 d0                	add    %edx,%eax
  802c87:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c8a:	76 43                	jbe    802ccf <memmove+0x6a>
		s += n;
  802c8c:	8b 45 10             	mov    0x10(%ebp),%eax
  802c8f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802c92:	8b 45 10             	mov    0x10(%ebp),%eax
  802c95:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802c98:	eb 10                	jmp    802caa <memmove+0x45>
			*--d = *--s;
  802c9a:	ff 4d f8             	decl   -0x8(%ebp)
  802c9d:	ff 4d fc             	decl   -0x4(%ebp)
  802ca0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ca3:	8a 10                	mov    (%eax),%dl
  802ca5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ca8:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802caa:	8b 45 10             	mov    0x10(%ebp),%eax
  802cad:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cb0:	89 55 10             	mov    %edx,0x10(%ebp)
  802cb3:	85 c0                	test   %eax,%eax
  802cb5:	75 e3                	jne    802c9a <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802cb7:	eb 23                	jmp    802cdc <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cb9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cbc:	8d 50 01             	lea    0x1(%eax),%edx
  802cbf:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cc2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cc5:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cc8:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802ccb:	8a 12                	mov    (%edx),%dl
  802ccd:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802ccf:	8b 45 10             	mov    0x10(%ebp),%eax
  802cd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cd5:	89 55 10             	mov    %edx,0x10(%ebp)
  802cd8:	85 c0                	test   %eax,%eax
  802cda:	75 dd                	jne    802cb9 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cdc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cdf:	c9                   	leave  
  802ce0:	c3                   	ret    

00802ce1 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802ce1:	55                   	push   %ebp
  802ce2:	89 e5                	mov    %esp,%ebp
  802ce4:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802ced:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf0:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802cf3:	eb 2a                	jmp    802d1f <memcmp+0x3e>
		if (*s1 != *s2)
  802cf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cf8:	8a 10                	mov    (%eax),%dl
  802cfa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cfd:	8a 00                	mov    (%eax),%al
  802cff:	38 c2                	cmp    %al,%dl
  802d01:	74 16                	je     802d19 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d03:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d06:	8a 00                	mov    (%eax),%al
  802d08:	0f b6 d0             	movzbl %al,%edx
  802d0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d0e:	8a 00                	mov    (%eax),%al
  802d10:	0f b6 c0             	movzbl %al,%eax
  802d13:	29 c2                	sub    %eax,%edx
  802d15:	89 d0                	mov    %edx,%eax
  802d17:	eb 18                	jmp    802d31 <memcmp+0x50>
		s1++, s2++;
  802d19:	ff 45 fc             	incl   -0x4(%ebp)
  802d1c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d1f:	8b 45 10             	mov    0x10(%ebp),%eax
  802d22:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d25:	89 55 10             	mov    %edx,0x10(%ebp)
  802d28:	85 c0                	test   %eax,%eax
  802d2a:	75 c9                	jne    802cf5 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d2c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d31:	c9                   	leave  
  802d32:	c3                   	ret    

00802d33 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d33:	55                   	push   %ebp
  802d34:	89 e5                	mov    %esp,%ebp
  802d36:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d39:	8b 55 08             	mov    0x8(%ebp),%edx
  802d3c:	8b 45 10             	mov    0x10(%ebp),%eax
  802d3f:	01 d0                	add    %edx,%eax
  802d41:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d44:	eb 15                	jmp    802d5b <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d46:	8b 45 08             	mov    0x8(%ebp),%eax
  802d49:	8a 00                	mov    (%eax),%al
  802d4b:	0f b6 d0             	movzbl %al,%edx
  802d4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d51:	0f b6 c0             	movzbl %al,%eax
  802d54:	39 c2                	cmp    %eax,%edx
  802d56:	74 0d                	je     802d65 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d58:	ff 45 08             	incl   0x8(%ebp)
  802d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d61:	72 e3                	jb     802d46 <memfind+0x13>
  802d63:	eb 01                	jmp    802d66 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d65:	90                   	nop
	return (void *) s;
  802d66:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d69:	c9                   	leave  
  802d6a:	c3                   	ret    

00802d6b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d6b:	55                   	push   %ebp
  802d6c:	89 e5                	mov    %esp,%ebp
  802d6e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d71:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d78:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d7f:	eb 03                	jmp    802d84 <strtol+0x19>
		s++;
  802d81:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d84:	8b 45 08             	mov    0x8(%ebp),%eax
  802d87:	8a 00                	mov    (%eax),%al
  802d89:	3c 20                	cmp    $0x20,%al
  802d8b:	74 f4                	je     802d81 <strtol+0x16>
  802d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d90:	8a 00                	mov    (%eax),%al
  802d92:	3c 09                	cmp    $0x9,%al
  802d94:	74 eb                	je     802d81 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802d96:	8b 45 08             	mov    0x8(%ebp),%eax
  802d99:	8a 00                	mov    (%eax),%al
  802d9b:	3c 2b                	cmp    $0x2b,%al
  802d9d:	75 05                	jne    802da4 <strtol+0x39>
		s++;
  802d9f:	ff 45 08             	incl   0x8(%ebp)
  802da2:	eb 13                	jmp    802db7 <strtol+0x4c>
	else if (*s == '-')
  802da4:	8b 45 08             	mov    0x8(%ebp),%eax
  802da7:	8a 00                	mov    (%eax),%al
  802da9:	3c 2d                	cmp    $0x2d,%al
  802dab:	75 0a                	jne    802db7 <strtol+0x4c>
		s++, neg = 1;
  802dad:	ff 45 08             	incl   0x8(%ebp)
  802db0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802db7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dbb:	74 06                	je     802dc3 <strtol+0x58>
  802dbd:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802dc1:	75 20                	jne    802de3 <strtol+0x78>
  802dc3:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc6:	8a 00                	mov    (%eax),%al
  802dc8:	3c 30                	cmp    $0x30,%al
  802dca:	75 17                	jne    802de3 <strtol+0x78>
  802dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  802dcf:	40                   	inc    %eax
  802dd0:	8a 00                	mov    (%eax),%al
  802dd2:	3c 78                	cmp    $0x78,%al
  802dd4:	75 0d                	jne    802de3 <strtol+0x78>
		s += 2, base = 16;
  802dd6:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802dda:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802de1:	eb 28                	jmp    802e0b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802de3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802de7:	75 15                	jne    802dfe <strtol+0x93>
  802de9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dec:	8a 00                	mov    (%eax),%al
  802dee:	3c 30                	cmp    $0x30,%al
  802df0:	75 0c                	jne    802dfe <strtol+0x93>
		s++, base = 8;
  802df2:	ff 45 08             	incl   0x8(%ebp)
  802df5:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802dfc:	eb 0d                	jmp    802e0b <strtol+0xa0>
	else if (base == 0)
  802dfe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e02:	75 07                	jne    802e0b <strtol+0xa0>
		base = 10;
  802e04:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0e:	8a 00                	mov    (%eax),%al
  802e10:	3c 2f                	cmp    $0x2f,%al
  802e12:	7e 19                	jle    802e2d <strtol+0xc2>
  802e14:	8b 45 08             	mov    0x8(%ebp),%eax
  802e17:	8a 00                	mov    (%eax),%al
  802e19:	3c 39                	cmp    $0x39,%al
  802e1b:	7f 10                	jg     802e2d <strtol+0xc2>
			dig = *s - '0';
  802e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e20:	8a 00                	mov    (%eax),%al
  802e22:	0f be c0             	movsbl %al,%eax
  802e25:	83 e8 30             	sub    $0x30,%eax
  802e28:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e2b:	eb 42                	jmp    802e6f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e30:	8a 00                	mov    (%eax),%al
  802e32:	3c 60                	cmp    $0x60,%al
  802e34:	7e 19                	jle    802e4f <strtol+0xe4>
  802e36:	8b 45 08             	mov    0x8(%ebp),%eax
  802e39:	8a 00                	mov    (%eax),%al
  802e3b:	3c 7a                	cmp    $0x7a,%al
  802e3d:	7f 10                	jg     802e4f <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e42:	8a 00                	mov    (%eax),%al
  802e44:	0f be c0             	movsbl %al,%eax
  802e47:	83 e8 57             	sub    $0x57,%eax
  802e4a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e4d:	eb 20                	jmp    802e6f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e52:	8a 00                	mov    (%eax),%al
  802e54:	3c 40                	cmp    $0x40,%al
  802e56:	7e 39                	jle    802e91 <strtol+0x126>
  802e58:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5b:	8a 00                	mov    (%eax),%al
  802e5d:	3c 5a                	cmp    $0x5a,%al
  802e5f:	7f 30                	jg     802e91 <strtol+0x126>
			dig = *s - 'A' + 10;
  802e61:	8b 45 08             	mov    0x8(%ebp),%eax
  802e64:	8a 00                	mov    (%eax),%al
  802e66:	0f be c0             	movsbl %al,%eax
  802e69:	83 e8 37             	sub    $0x37,%eax
  802e6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e72:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e75:	7d 19                	jge    802e90 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e77:	ff 45 08             	incl   0x8(%ebp)
  802e7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e7d:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e81:	89 c2                	mov    %eax,%edx
  802e83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e86:	01 d0                	add    %edx,%eax
  802e88:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802e8b:	e9 7b ff ff ff       	jmp    802e0b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802e90:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802e91:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e95:	74 08                	je     802e9f <strtol+0x134>
		*endptr = (char *) s;
  802e97:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9a:	8b 55 08             	mov    0x8(%ebp),%edx
  802e9d:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802e9f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ea3:	74 07                	je     802eac <strtol+0x141>
  802ea5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ea8:	f7 d8                	neg    %eax
  802eaa:	eb 03                	jmp    802eaf <strtol+0x144>
  802eac:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802eaf:	c9                   	leave  
  802eb0:	c3                   	ret    

00802eb1 <ltostr>:

void
ltostr(long value, char *str)
{
  802eb1:	55                   	push   %ebp
  802eb2:	89 e5                	mov    %esp,%ebp
  802eb4:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802eb7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802ebe:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ec5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ec9:	79 13                	jns    802ede <ltostr+0x2d>
	{
		neg = 1;
  802ecb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ed2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ed5:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ed8:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802edb:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802ede:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee1:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802ee6:	99                   	cltd   
  802ee7:	f7 f9                	idiv   %ecx
  802ee9:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802eec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802eef:	8d 50 01             	lea    0x1(%eax),%edx
  802ef2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802ef5:	89 c2                	mov    %eax,%edx
  802ef7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802efa:	01 d0                	add    %edx,%eax
  802efc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802eff:	83 c2 30             	add    $0x30,%edx
  802f02:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f04:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f07:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f0c:	f7 e9                	imul   %ecx
  802f0e:	c1 fa 02             	sar    $0x2,%edx
  802f11:	89 c8                	mov    %ecx,%eax
  802f13:	c1 f8 1f             	sar    $0x1f,%eax
  802f16:	29 c2                	sub    %eax,%edx
  802f18:	89 d0                	mov    %edx,%eax
  802f1a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f1d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f21:	75 bb                	jne    802ede <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f23:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f2a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f2d:	48                   	dec    %eax
  802f2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f31:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f35:	74 3d                	je     802f74 <ltostr+0xc3>
		start = 1 ;
  802f37:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f3e:	eb 34                	jmp    802f74 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f40:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f43:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f46:	01 d0                	add    %edx,%eax
  802f48:	8a 00                	mov    (%eax),%al
  802f4a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f4d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f50:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f53:	01 c2                	add    %eax,%edx
  802f55:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f58:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f5b:	01 c8                	add    %ecx,%eax
  802f5d:	8a 00                	mov    (%eax),%al
  802f5f:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f61:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f64:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f67:	01 c2                	add    %eax,%edx
  802f69:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f6c:	88 02                	mov    %al,(%edx)
		start++ ;
  802f6e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f71:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f77:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f7a:	7c c4                	jl     802f40 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f7c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f82:	01 d0                	add    %edx,%eax
  802f84:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802f87:	90                   	nop
  802f88:	c9                   	leave  
  802f89:	c3                   	ret    

00802f8a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802f8a:	55                   	push   %ebp
  802f8b:	89 e5                	mov    %esp,%ebp
  802f8d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802f90:	ff 75 08             	pushl  0x8(%ebp)
  802f93:	e8 c4 f9 ff ff       	call   80295c <strlen>
  802f98:	83 c4 04             	add    $0x4,%esp
  802f9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802f9e:	ff 75 0c             	pushl  0xc(%ebp)
  802fa1:	e8 b6 f9 ff ff       	call   80295c <strlen>
  802fa6:	83 c4 04             	add    $0x4,%esp
  802fa9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fb3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fba:	eb 17                	jmp    802fd3 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fbc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fbf:	8b 45 10             	mov    0x10(%ebp),%eax
  802fc2:	01 c2                	add    %eax,%edx
  802fc4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802fca:	01 c8                	add    %ecx,%eax
  802fcc:	8a 00                	mov    (%eax),%al
  802fce:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fd0:	ff 45 fc             	incl   -0x4(%ebp)
  802fd3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fd6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fd9:	7c e1                	jl     802fbc <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802fdb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802fe2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802fe9:	eb 1f                	jmp    80300a <strcconcat+0x80>
		final[s++] = str2[i] ;
  802feb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fee:	8d 50 01             	lea    0x1(%eax),%edx
  802ff1:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802ff4:	89 c2                	mov    %eax,%edx
  802ff6:	8b 45 10             	mov    0x10(%ebp),%eax
  802ff9:	01 c2                	add    %eax,%edx
  802ffb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802ffe:	8b 45 0c             	mov    0xc(%ebp),%eax
  803001:	01 c8                	add    %ecx,%eax
  803003:	8a 00                	mov    (%eax),%al
  803005:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803007:	ff 45 f8             	incl   -0x8(%ebp)
  80300a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80300d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803010:	7c d9                	jl     802feb <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803012:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803015:	8b 45 10             	mov    0x10(%ebp),%eax
  803018:	01 d0                	add    %edx,%eax
  80301a:	c6 00 00             	movb   $0x0,(%eax)
}
  80301d:	90                   	nop
  80301e:	c9                   	leave  
  80301f:	c3                   	ret    

00803020 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803020:	55                   	push   %ebp
  803021:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803023:	8b 45 14             	mov    0x14(%ebp),%eax
  803026:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80302c:	8b 45 14             	mov    0x14(%ebp),%eax
  80302f:	8b 00                	mov    (%eax),%eax
  803031:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803038:	8b 45 10             	mov    0x10(%ebp),%eax
  80303b:	01 d0                	add    %edx,%eax
  80303d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803043:	eb 0c                	jmp    803051 <strsplit+0x31>
			*string++ = 0;
  803045:	8b 45 08             	mov    0x8(%ebp),%eax
  803048:	8d 50 01             	lea    0x1(%eax),%edx
  80304b:	89 55 08             	mov    %edx,0x8(%ebp)
  80304e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803051:	8b 45 08             	mov    0x8(%ebp),%eax
  803054:	8a 00                	mov    (%eax),%al
  803056:	84 c0                	test   %al,%al
  803058:	74 18                	je     803072 <strsplit+0x52>
  80305a:	8b 45 08             	mov    0x8(%ebp),%eax
  80305d:	8a 00                	mov    (%eax),%al
  80305f:	0f be c0             	movsbl %al,%eax
  803062:	50                   	push   %eax
  803063:	ff 75 0c             	pushl  0xc(%ebp)
  803066:	e8 83 fa ff ff       	call   802aee <strchr>
  80306b:	83 c4 08             	add    $0x8,%esp
  80306e:	85 c0                	test   %eax,%eax
  803070:	75 d3                	jne    803045 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  803072:	8b 45 08             	mov    0x8(%ebp),%eax
  803075:	8a 00                	mov    (%eax),%al
  803077:	84 c0                	test   %al,%al
  803079:	74 5a                	je     8030d5 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80307b:	8b 45 14             	mov    0x14(%ebp),%eax
  80307e:	8b 00                	mov    (%eax),%eax
  803080:	83 f8 0f             	cmp    $0xf,%eax
  803083:	75 07                	jne    80308c <strsplit+0x6c>
		{
			return 0;
  803085:	b8 00 00 00 00       	mov    $0x0,%eax
  80308a:	eb 66                	jmp    8030f2 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80308c:	8b 45 14             	mov    0x14(%ebp),%eax
  80308f:	8b 00                	mov    (%eax),%eax
  803091:	8d 48 01             	lea    0x1(%eax),%ecx
  803094:	8b 55 14             	mov    0x14(%ebp),%edx
  803097:	89 0a                	mov    %ecx,(%edx)
  803099:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8030a3:	01 c2                	add    %eax,%edx
  8030a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a8:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030aa:	eb 03                	jmp    8030af <strsplit+0x8f>
			string++;
  8030ac:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030af:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b2:	8a 00                	mov    (%eax),%al
  8030b4:	84 c0                	test   %al,%al
  8030b6:	74 8b                	je     803043 <strsplit+0x23>
  8030b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bb:	8a 00                	mov    (%eax),%al
  8030bd:	0f be c0             	movsbl %al,%eax
  8030c0:	50                   	push   %eax
  8030c1:	ff 75 0c             	pushl  0xc(%ebp)
  8030c4:	e8 25 fa ff ff       	call   802aee <strchr>
  8030c9:	83 c4 08             	add    $0x8,%esp
  8030cc:	85 c0                	test   %eax,%eax
  8030ce:	74 dc                	je     8030ac <strsplit+0x8c>
			string++;
	}
  8030d0:	e9 6e ff ff ff       	jmp    803043 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030d5:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8030d9:	8b 00                	mov    (%eax),%eax
  8030db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8030e5:	01 d0                	add    %edx,%eax
  8030e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8030ed:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8030f2:	c9                   	leave  
  8030f3:	c3                   	ret    

008030f4 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8030f4:	55                   	push   %ebp
  8030f5:	89 e5                	mov    %esp,%ebp
  8030f7:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8030fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8030fd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803100:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803107:	eb 4a                	jmp    803153 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803109:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80310c:	8b 45 08             	mov    0x8(%ebp),%eax
  80310f:	01 c2                	add    %eax,%edx
  803111:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803114:	8b 45 0c             	mov    0xc(%ebp),%eax
  803117:	01 c8                	add    %ecx,%eax
  803119:	8a 00                	mov    (%eax),%al
  80311b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80311d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803120:	8b 45 0c             	mov    0xc(%ebp),%eax
  803123:	01 d0                	add    %edx,%eax
  803125:	8a 00                	mov    (%eax),%al
  803127:	3c 40                	cmp    $0x40,%al
  803129:	7e 25                	jle    803150 <str2lower+0x5c>
  80312b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80312e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803131:	01 d0                	add    %edx,%eax
  803133:	8a 00                	mov    (%eax),%al
  803135:	3c 5a                	cmp    $0x5a,%al
  803137:	7f 17                	jg     803150 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803139:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313c:	8b 45 08             	mov    0x8(%ebp),%eax
  80313f:	01 d0                	add    %edx,%eax
  803141:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803144:	8b 55 08             	mov    0x8(%ebp),%edx
  803147:	01 ca                	add    %ecx,%edx
  803149:	8a 12                	mov    (%edx),%dl
  80314b:	83 c2 20             	add    $0x20,%edx
  80314e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803150:	ff 45 fc             	incl   -0x4(%ebp)
  803153:	ff 75 0c             	pushl  0xc(%ebp)
  803156:	e8 01 f8 ff ff       	call   80295c <strlen>
  80315b:	83 c4 04             	add    $0x4,%esp
  80315e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803161:	7f a6                	jg     803109 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803163:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803166:	c9                   	leave  
  803167:	c3                   	ret    

00803168 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803168:	55                   	push   %ebp
  803169:	89 e5                	mov    %esp,%ebp
  80316b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80316e:	a1 10 60 80 00       	mov    0x806010,%eax
  803173:	85 c0                	test   %eax,%eax
  803175:	74 2d                	je     8031a4 <uheap_init+0x3c>
	{
		buddy_init();
  803177:	e8 42 0c 00 00       	call   803dbe <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80317c:	e8 ec 0a 00 00       	call   803c6d <sys_get_uheap_strategy>
  803181:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  803186:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  80318d:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803190:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  803197:	00 00 80 
		__firstTimeFlag = 0;
  80319a:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  8031a1:	00 00 00 
	}
}
  8031a4:	90                   	nop
  8031a5:	c9                   	leave  
  8031a6:	c3                   	ret    

008031a7 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8031a7:	55                   	push   %ebp
  8031a8:	89 e5                	mov    %esp,%ebp
  8031aa:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8031ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8031b0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8031b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8031b6:	05 00 00 00 80       	add    $0x80000000,%eax
  8031bb:	c1 e8 0c             	shr    $0xc,%eax
  8031be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8031c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031c4:	c9                   	leave  
  8031c5:	c3                   	ret    

008031c6 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8031c6:	55                   	push   %ebp
  8031c7:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8031c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8031cc:	05 00 00 08 00       	add    $0x80000,%eax
  8031d1:	c1 e0 0c             	shl    $0xc,%eax
}
  8031d4:	5d                   	pop    %ebp
  8031d5:	c3                   	ret    

008031d6 <uremgap>:

void uremgap(uint32 curgap)
{
  8031d6:	55                   	push   %ebp
  8031d7:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8031d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8031dc:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031e3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8031e8:	74 1d                	je     803207 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8031ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ed:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031f4:	8b 55 08             	mov    0x8(%ebp),%edx
  8031f7:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  8031fe:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  803205:	eb 0f                	jmp    803216 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  803207:	8b 45 08             	mov    0x8(%ebp),%eax
  80320a:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803211:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  803216:	8b 45 08             	mov    0x8(%ebp),%eax
  803219:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803220:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803225:	74 1d                	je     803244 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803227:	8b 45 08             	mov    0x8(%ebp),%eax
  80322a:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803231:	8b 55 08             	mov    0x8(%ebp),%edx
  803234:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  80323b:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  803242:	eb 0f                	jmp    803253 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803244:	8b 45 08             	mov    0x8(%ebp),%eax
  803247:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80324e:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  803253:	8b 45 08             	mov    0x8(%ebp),%eax
  803256:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  80325d:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  803261:	8b 45 08             	mov    0x8(%ebp),%eax
  803264:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  80326b:	00 00 00 a0 
}
  80326f:	90                   	nop
  803270:	5d                   	pop    %ebp
  803271:	c3                   	ret    

00803272 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  803272:	55                   	push   %ebp
  803273:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  803275:	8b 45 0c             	mov    0xc(%ebp),%eax
  803278:	8b 55 08             	mov    0x8(%ebp),%edx
  80327b:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  803282:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  803289:	75 1a                	jne    8032a5 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80328b:	8b 15 08 60 80 00    	mov    0x806008,%edx
  803291:	8b 45 0c             	mov    0xc(%ebp),%eax
  803294:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  80329b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80329e:	a3 08 60 80 00       	mov    %eax,0x806008
  8032a3:	eb 21                	jmp    8032c6 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8032a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8032a8:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  8032af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032b2:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  8032b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8032bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032bf:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8032c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032c9:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032d0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032d5:	74 16                	je     8032ed <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8032d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032da:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032e4:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8032eb:	eb 08                	jmp    8032f5 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8032ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032f0:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  8032f5:	90                   	nop
  8032f6:	5d                   	pop    %ebp
  8032f7:	c3                   	ret    

008032f8 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8032f8:	55                   	push   %ebp
  8032f9:	89 e5                	mov    %esp,%ebp
  8032fb:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8032fe:	83 ec 0c             	sub    $0xc,%esp
  803301:	68 00 10 00 00       	push   $0x1000
  803306:	e8 6a 00 00 00       	call   803375 <malloc>
  80330b:	83 c4 10             	add    $0x10,%esp
  80330e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803311:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803315:	75 07                	jne    80331e <create_buddy_space+0x26>
  803317:	b8 00 00 00 00       	mov    $0x0,%eax
  80331c:	eb 22                	jmp    803340 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80331e:	83 ec 0c             	sub    $0xc,%esp
  803321:	ff 75 f4             	pushl  -0xc(%ebp)
  803324:	e8 7e fe ff ff       	call   8031a7 <ugetindex>
  803329:	83 c4 10             	add    $0x10,%esp
  80332c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80332f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803332:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  803339:	01 00 00 00 
	return va;
  80333d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803340:	c9                   	leave  
  803341:	c3                   	ret    

00803342 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803342:	55                   	push   %ebp
  803343:	89 e5                	mov    %esp,%ebp
  803345:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803348:	ff 75 08             	pushl  0x8(%ebp)
  80334b:	e8 57 fe ff ff       	call   8031a7 <ugetindex>
  803350:	83 c4 04             	add    $0x4,%esp
  803353:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  803356:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803359:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  803360:	00 00 00 00 
	free(va);
  803364:	83 ec 0c             	sub    $0xc,%esp
  803367:	ff 75 08             	pushl  0x8(%ebp)
  80336a:	e8 4c 02 00 00       	call   8035bb <free>
  80336f:	83 c4 10             	add    $0x10,%esp
}
  803372:	90                   	nop
  803373:	c9                   	leave  
  803374:	c3                   	ret    

00803375 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803375:	55                   	push   %ebp
  803376:	89 e5                	mov    %esp,%ebp
  803378:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80337b:	e8 e8 fd ff ff       	call   803168 <uheap_init>
	if (size == 0) return NULL ;
  803380:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803384:	75 0a                	jne    803390 <malloc+0x1b>
  803386:	b8 00 00 00 00       	mov    $0x0,%eax
  80338b:	e9 29 02 00 00       	jmp    8035b9 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803390:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  803397:	77 13                	ja     8033ac <malloc+0x37>
  803399:	83 ec 0c             	sub    $0xc,%esp
  80339c:	ff 75 08             	pushl  0x8(%ebp)
  80339f:	e8 d4 0a 00 00       	call   803e78 <alloc_block>
  8033a4:	83 c4 10             	add    $0x10,%esp
  8033a7:	e9 0d 02 00 00       	jmp    8035b9 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8033ac:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8033b3:	76 0a                	jbe    8033bf <malloc+0x4a>
  8033b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ba:	e9 fa 01 00 00       	jmp    8035b9 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8033bf:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8033c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8033c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033cc:	01 d0                	add    %edx,%eax
  8033ce:	48                   	dec    %eax
  8033cf:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8033d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8033da:	f7 75 ec             	divl   -0x14(%ebp)
  8033dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e0:	29 d0                	sub    %edx,%eax
  8033e2:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8033e5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8033ec:	a1 08 60 80 00       	mov    0x806008,%eax
  8033f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033f4:	eb 4b                	jmp    803441 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8033f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033f9:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803400:	3b 45 08             	cmp    0x8(%ebp),%eax
  803403:	75 08                	jne    80340d <malloc+0x98>
			mx = cur;
  803405:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803408:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80340b:	eb 3d                	jmp    80344a <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80340d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803414:	74 18                	je     80342e <malloc+0xb9>
  803416:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803419:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803420:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803423:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80342a:	39 c2                	cmp    %eax,%edx
  80342c:	73 06                	jae    803434 <malloc+0xbf>
  80342e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803431:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803437:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80343e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803441:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803448:	75 ac                	jne    8033f6 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80344a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803451:	0f 84 a3 00 00 00    	je     8034fa <malloc+0x185>
  803457:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803461:	3b 45 08             	cmp    0x8(%ebp),%eax
  803464:	0f 86 90 00 00 00    	jbe    8034fa <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80346a:	83 ec 0c             	sub    $0xc,%esp
  80346d:	ff 75 f0             	pushl  -0x10(%ebp)
  803470:	e8 51 fd ff ff       	call   8031c6 <ugetaddr>
  803475:	83 c4 10             	add    $0x10,%esp
  803478:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80347b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80347e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803485:	2b 45 08             	sub    0x8(%ebp),%eax
  803488:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80348b:	8b 45 08             	mov    0x8(%ebp),%eax
  80348e:	c1 e8 0c             	shr    $0xc,%eax
  803491:	89 c2                	mov    %eax,%edx
  803493:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803496:	01 d0                	add    %edx,%eax
  803498:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80349b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80349e:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8034a5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8034a8:	83 ec 0c             	sub    $0xc,%esp
  8034ab:	ff 75 f0             	pushl  -0x10(%ebp)
  8034ae:	e8 23 fd ff ff       	call   8031d6 <uremgap>
  8034b3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8034bc:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8034c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034c6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034c9:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8034d0:	83 ec 08             	sub    $0x8,%esp
  8034d3:	ff 75 dc             	pushl  -0x24(%ebp)
  8034d6:	ff 75 d8             	pushl  -0x28(%ebp)
  8034d9:	e8 94 fd ff ff       	call   803272 <uaddgap>
  8034de:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8034e1:	83 ec 08             	sub    $0x8,%esp
  8034e4:	ff 75 08             	pushl  0x8(%ebp)
  8034e7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034ea:	e8 b3 08 00 00       	call   803da2 <sys_allocate_user_mem>
  8034ef:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8034f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034f5:	e9 bf 00 00 00       	jmp    8035b9 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8034fa:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803501:	74 51                	je     803554 <malloc+0x1df>
  803503:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803506:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80350d:	3b 45 08             	cmp    0x8(%ebp),%eax
  803510:	75 42                	jne    803554 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803512:	83 ec 0c             	sub    $0xc,%esp
  803515:	ff 75 f0             	pushl  -0x10(%ebp)
  803518:	e8 a9 fc ff ff       	call   8031c6 <ugetaddr>
  80351d:	83 c4 10             	add    $0x10,%esp
  803520:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803523:	83 ec 0c             	sub    $0xc,%esp
  803526:	ff 75 f0             	pushl  -0x10(%ebp)
  803529:	e8 a8 fc ff ff       	call   8031d6 <uremgap>
  80352e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803531:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803534:	8b 55 08             	mov    0x8(%ebp),%edx
  803537:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80353e:	83 ec 08             	sub    $0x8,%esp
  803541:	ff 75 08             	pushl  0x8(%ebp)
  803544:	ff 75 d4             	pushl  -0x2c(%ebp)
  803547:	e8 56 08 00 00       	call   803da2 <sys_allocate_user_mem>
  80354c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80354f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803552:	eb 65                	jmp    8035b9 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803554:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803559:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80355e:	29 c2                	sub    %eax,%edx
  803560:	89 d0                	mov    %edx,%eax
  803562:	3b 45 08             	cmp    0x8(%ebp),%eax
  803565:	73 07                	jae    80356e <malloc+0x1f9>
  803567:	b8 00 00 00 00       	mov    $0x0,%eax
  80356c:	eb 4b                	jmp    8035b9 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80356e:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803573:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  803576:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803579:	83 ec 0c             	sub    $0xc,%esp
  80357c:	50                   	push   %eax
  80357d:	e8 25 fc ff ff       	call   8031a7 <ugetindex>
  803582:	83 c4 10             	add    $0x10,%esp
  803585:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803588:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80358b:	8b 55 08             	mov    0x8(%ebp),%edx
  80358e:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  803595:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  80359b:	8b 45 08             	mov    0x8(%ebp),%eax
  80359e:	01 d0                	add    %edx,%eax
  8035a0:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8035a5:	83 ec 08             	sub    $0x8,%esp
  8035a8:	ff 75 08             	pushl  0x8(%ebp)
  8035ab:	ff 75 d0             	pushl  -0x30(%ebp)
  8035ae:	e8 ef 07 00 00       	call   803da2 <sys_allocate_user_mem>
  8035b3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8035b6:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8035b9:	c9                   	leave  
  8035ba:	c3                   	ret    

008035bb <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8035bb:	55                   	push   %ebp
  8035bc:	89 e5                	mov    %esp,%ebp
  8035be:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8035c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8035c4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8035c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035ca:	85 c0                	test   %eax,%eax
  8035cc:	0f 89 fd 01 00 00    	jns    8037cf <free+0x214>
  8035d2:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8035d7:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8035da:	0f 83 ef 01 00 00    	jae    8037cf <free+0x214>
  8035e0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8035e4:	0f 84 e5 01 00 00    	je     8037cf <free+0x214>
	uint32 index = ugetindex((void*)va);
  8035ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035ed:	50                   	push   %eax
  8035ee:	e8 b4 fb ff ff       	call   8031a7 <ugetindex>
  8035f3:	83 c4 04             	add    $0x4,%esp
  8035f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8035f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035fc:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803603:	85 c0                	test   %eax,%eax
  803605:	74 13                	je     80361a <free+0x5f>
		free_block(virtual_address);
  803607:	83 ec 0c             	sub    $0xc,%esp
  80360a:	ff 75 08             	pushl  0x8(%ebp)
  80360d:	e8 1c 0d 00 00       	call   80432e <free_block>
  803612:	83 c4 10             	add    $0x10,%esp
		return;
  803615:	e9 b9 01 00 00       	jmp    8037d3 <free+0x218>
	}
	uint32 size = usz[index];
  80361a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80361d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803624:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803627:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80362a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80362d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803634:	a1 08 60 80 00       	mov    0x806008,%eax
  803639:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80363c:	eb 1b                	jmp    803659 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80363e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803641:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803644:	73 1e                	jae    803664 <free+0xa9>
  803646:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803649:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80364c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80364f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803656:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803659:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803660:	75 dc                	jne    80363e <free+0x83>
  803662:	eb 01                	jmp    803665 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803664:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803665:	83 ec 08             	sub    $0x8,%esp
  803668:	ff 75 e0             	pushl  -0x20(%ebp)
  80366b:	ff 75 f0             	pushl  -0x10(%ebp)
  80366e:	e8 ff fb ff ff       	call   803272 <uaddgap>
  803673:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  803676:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803679:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803680:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803683:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803686:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80368d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803690:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803697:	74 55                	je     8036ee <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803699:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80369c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036a3:	c1 e8 0c             	shr    $0xc,%eax
  8036a6:	89 c2                	mov    %eax,%edx
  8036a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ab:	01 d0                	add    %edx,%eax
  8036ad:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036b0:	75 3c                	jne    8036ee <free+0x133>
			usz[cur] += usz[nxt];
  8036b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036b5:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8036bc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036bf:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036c6:	01 c2                	add    %eax,%edx
  8036c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036cb:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8036d2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036d5:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8036dc:	00 00 00 00 
			uremgap(nxt);
  8036e0:	83 ec 0c             	sub    $0xc,%esp
  8036e3:	ff 75 dc             	pushl  -0x24(%ebp)
  8036e6:	e8 eb fa ff ff       	call   8031d6 <uremgap>
  8036eb:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8036ee:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8036f5:	74 5b                	je     803752 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8036f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036fa:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803701:	c1 e8 0c             	shr    $0xc,%eax
  803704:	89 c2                	mov    %eax,%edx
  803706:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803709:	01 d0                	add    %edx,%eax
  80370b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80370e:	75 42                	jne    803752 <free+0x197>
			usz[prv] += usz[cur];
  803710:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803713:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80371a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80371d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803724:	01 c2                	add    %eax,%edx
  803726:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803729:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803730:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803733:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80373a:	00 00 00 00 
			uremgap(cur);
  80373e:	83 ec 0c             	sub    $0xc,%esp
  803741:	ff 75 e0             	pushl  -0x20(%ebp)
  803744:	e8 8d fa ff ff       	call   8031d6 <uremgap>
  803749:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80374c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80374f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803752:	83 ec 08             	sub    $0x8,%esp
  803755:	ff 75 e4             	pushl  -0x1c(%ebp)
  803758:	ff 75 ec             	pushl  -0x14(%ebp)
  80375b:	e8 26 06 00 00       	call   803d86 <sys_free_user_mem>
  803760:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803763:	eb 5c                	jmp    8037c1 <free+0x206>
		uint32 tmp = ULastGap;
  803765:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80376a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80376d:	83 ec 0c             	sub    $0xc,%esp
  803770:	ff 75 d4             	pushl  -0x2c(%ebp)
  803773:	e8 4e fa ff ff       	call   8031c6 <ugetaddr>
  803778:	83 c4 10             	add    $0x10,%esp
  80377b:	89 c2                	mov    %eax,%edx
  80377d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803780:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803787:	01 c2                	add    %eax,%edx
  803789:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80378e:	39 c2                	cmp    %eax,%edx
  803790:	75 40                	jne    8037d2 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803792:	83 ec 0c             	sub    $0xc,%esp
  803795:	ff 75 d4             	pushl  -0x2c(%ebp)
  803798:	e8 29 fa ff ff       	call   8031c6 <ugetaddr>
  80379d:	83 c4 10             	add    $0x10,%esp
  8037a0:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8037a5:	83 ec 0c             	sub    $0xc,%esp
  8037a8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037ab:	e8 26 fa ff ff       	call   8031d6 <uremgap>
  8037b0:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8037b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037b6:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8037bd:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8037c1:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8037c6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8037cb:	75 98                	jne    803765 <free+0x1aa>
  8037cd:	eb 04                	jmp    8037d3 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8037cf:	90                   	nop
  8037d0:	eb 01                	jmp    8037d3 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8037d2:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8037d3:	c9                   	leave  
  8037d4:	c3                   	ret    

008037d5 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8037d5:	55                   	push   %ebp
  8037d6:	89 e5                	mov    %esp,%ebp
  8037d8:	83 ec 18             	sub    $0x18,%esp
  8037db:	8b 45 10             	mov    0x10(%ebp),%eax
  8037de:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8037e1:	e8 82 f9 ff ff       	call   803168 <uheap_init>
	if (size == 0) return NULL ;
  8037e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8037ea:	75 07                	jne    8037f3 <smalloc+0x1e>
  8037ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8037f1:	eb 17                	jmp    80380a <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8037f3:	83 ec 04             	sub    $0x4,%esp
  8037f6:	68 48 5d 80 00       	push   $0x805d48
  8037fb:	68 e4 00 00 00       	push   $0xe4
  803800:	68 6e 5d 80 00       	push   $0x805d6e
  803805:	e8 ab e7 ff ff       	call   801fb5 <_panic>
}
  80380a:	c9                   	leave  
  80380b:	c3                   	ret    

0080380c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80380c:	55                   	push   %ebp
  80380d:	89 e5                	mov    %esp,%ebp
  80380f:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803812:	e8 51 f9 ff ff       	call   803168 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  803817:	83 ec 04             	sub    $0x4,%esp
  80381a:	68 7c 5d 80 00       	push   $0x805d7c
  80381f:	68 f4 00 00 00       	push   $0xf4
  803824:	68 6e 5d 80 00       	push   $0x805d6e
  803829:	e8 87 e7 ff ff       	call   801fb5 <_panic>

0080382e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80382e:	55                   	push   %ebp
  80382f:	89 e5                	mov    %esp,%ebp
  803831:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803834:	83 ec 04             	sub    $0x4,%esp
  803837:	68 a0 5d 80 00       	push   $0x805da0
  80383c:	68 03 01 00 00       	push   $0x103
  803841:	68 6e 5d 80 00       	push   $0x805d6e
  803846:	e8 6a e7 ff ff       	call   801fb5 <_panic>

0080384b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80384b:	55                   	push   %ebp
  80384c:	89 e5                	mov    %esp,%ebp
  80384e:	57                   	push   %edi
  80384f:	56                   	push   %esi
  803850:	53                   	push   %ebx
  803851:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803854:	8b 45 08             	mov    0x8(%ebp),%eax
  803857:	8b 55 0c             	mov    0xc(%ebp),%edx
  80385a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80385d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803860:	8b 7d 18             	mov    0x18(%ebp),%edi
  803863:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803866:	cd 30                	int    $0x30
  803868:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80386b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80386e:	83 c4 10             	add    $0x10,%esp
  803871:	5b                   	pop    %ebx
  803872:	5e                   	pop    %esi
  803873:	5f                   	pop    %edi
  803874:	5d                   	pop    %ebp
  803875:	c3                   	ret    

00803876 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803876:	55                   	push   %ebp
  803877:	89 e5                	mov    %esp,%ebp
  803879:	83 ec 04             	sub    $0x4,%esp
  80387c:	8b 45 10             	mov    0x10(%ebp),%eax
  80387f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803882:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803885:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803889:	8b 45 08             	mov    0x8(%ebp),%eax
  80388c:	6a 00                	push   $0x0
  80388e:	51                   	push   %ecx
  80388f:	52                   	push   %edx
  803890:	ff 75 0c             	pushl  0xc(%ebp)
  803893:	50                   	push   %eax
  803894:	6a 00                	push   $0x0
  803896:	e8 b0 ff ff ff       	call   80384b <syscall>
  80389b:	83 c4 18             	add    $0x18,%esp
}
  80389e:	90                   	nop
  80389f:	c9                   	leave  
  8038a0:	c3                   	ret    

008038a1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8038a1:	55                   	push   %ebp
  8038a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8038a4:	6a 00                	push   $0x0
  8038a6:	6a 00                	push   $0x0
  8038a8:	6a 00                	push   $0x0
  8038aa:	6a 00                	push   $0x0
  8038ac:	6a 00                	push   $0x0
  8038ae:	6a 02                	push   $0x2
  8038b0:	e8 96 ff ff ff       	call   80384b <syscall>
  8038b5:	83 c4 18             	add    $0x18,%esp
}
  8038b8:	c9                   	leave  
  8038b9:	c3                   	ret    

008038ba <sys_lock_cons>:

void sys_lock_cons(void)
{
  8038ba:	55                   	push   %ebp
  8038bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8038bd:	6a 00                	push   $0x0
  8038bf:	6a 00                	push   $0x0
  8038c1:	6a 00                	push   $0x0
  8038c3:	6a 00                	push   $0x0
  8038c5:	6a 00                	push   $0x0
  8038c7:	6a 03                	push   $0x3
  8038c9:	e8 7d ff ff ff       	call   80384b <syscall>
  8038ce:	83 c4 18             	add    $0x18,%esp
}
  8038d1:	90                   	nop
  8038d2:	c9                   	leave  
  8038d3:	c3                   	ret    

008038d4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8038d4:	55                   	push   %ebp
  8038d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8038d7:	6a 00                	push   $0x0
  8038d9:	6a 00                	push   $0x0
  8038db:	6a 00                	push   $0x0
  8038dd:	6a 00                	push   $0x0
  8038df:	6a 00                	push   $0x0
  8038e1:	6a 04                	push   $0x4
  8038e3:	e8 63 ff ff ff       	call   80384b <syscall>
  8038e8:	83 c4 18             	add    $0x18,%esp
}
  8038eb:	90                   	nop
  8038ec:	c9                   	leave  
  8038ed:	c3                   	ret    

008038ee <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8038ee:	55                   	push   %ebp
  8038ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8038f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8038f7:	6a 00                	push   $0x0
  8038f9:	6a 00                	push   $0x0
  8038fb:	6a 00                	push   $0x0
  8038fd:	52                   	push   %edx
  8038fe:	50                   	push   %eax
  8038ff:	6a 08                	push   $0x8
  803901:	e8 45 ff ff ff       	call   80384b <syscall>
  803906:	83 c4 18             	add    $0x18,%esp
}
  803909:	c9                   	leave  
  80390a:	c3                   	ret    

0080390b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80390b:	55                   	push   %ebp
  80390c:	89 e5                	mov    %esp,%ebp
  80390e:	56                   	push   %esi
  80390f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803910:	8b 75 18             	mov    0x18(%ebp),%esi
  803913:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803916:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803919:	8b 55 0c             	mov    0xc(%ebp),%edx
  80391c:	8b 45 08             	mov    0x8(%ebp),%eax
  80391f:	56                   	push   %esi
  803920:	53                   	push   %ebx
  803921:	51                   	push   %ecx
  803922:	52                   	push   %edx
  803923:	50                   	push   %eax
  803924:	6a 09                	push   $0x9
  803926:	e8 20 ff ff ff       	call   80384b <syscall>
  80392b:	83 c4 18             	add    $0x18,%esp
}
  80392e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803931:	5b                   	pop    %ebx
  803932:	5e                   	pop    %esi
  803933:	5d                   	pop    %ebp
  803934:	c3                   	ret    

00803935 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803935:	55                   	push   %ebp
  803936:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803938:	6a 00                	push   $0x0
  80393a:	6a 00                	push   $0x0
  80393c:	6a 00                	push   $0x0
  80393e:	6a 00                	push   $0x0
  803940:	ff 75 08             	pushl  0x8(%ebp)
  803943:	6a 0a                	push   $0xa
  803945:	e8 01 ff ff ff       	call   80384b <syscall>
  80394a:	83 c4 18             	add    $0x18,%esp
}
  80394d:	c9                   	leave  
  80394e:	c3                   	ret    

0080394f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80394f:	55                   	push   %ebp
  803950:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803952:	6a 00                	push   $0x0
  803954:	6a 00                	push   $0x0
  803956:	6a 00                	push   $0x0
  803958:	ff 75 0c             	pushl  0xc(%ebp)
  80395b:	ff 75 08             	pushl  0x8(%ebp)
  80395e:	6a 0b                	push   $0xb
  803960:	e8 e6 fe ff ff       	call   80384b <syscall>
  803965:	83 c4 18             	add    $0x18,%esp
}
  803968:	c9                   	leave  
  803969:	c3                   	ret    

0080396a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80396a:	55                   	push   %ebp
  80396b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80396d:	6a 00                	push   $0x0
  80396f:	6a 00                	push   $0x0
  803971:	6a 00                	push   $0x0
  803973:	6a 00                	push   $0x0
  803975:	6a 00                	push   $0x0
  803977:	6a 0c                	push   $0xc
  803979:	e8 cd fe ff ff       	call   80384b <syscall>
  80397e:	83 c4 18             	add    $0x18,%esp
}
  803981:	c9                   	leave  
  803982:	c3                   	ret    

00803983 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803983:	55                   	push   %ebp
  803984:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803986:	6a 00                	push   $0x0
  803988:	6a 00                	push   $0x0
  80398a:	6a 00                	push   $0x0
  80398c:	6a 00                	push   $0x0
  80398e:	6a 00                	push   $0x0
  803990:	6a 0d                	push   $0xd
  803992:	e8 b4 fe ff ff       	call   80384b <syscall>
  803997:	83 c4 18             	add    $0x18,%esp
}
  80399a:	c9                   	leave  
  80399b:	c3                   	ret    

0080399c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80399c:	55                   	push   %ebp
  80399d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	6a 00                	push   $0x0
  8039a7:	6a 00                	push   $0x0
  8039a9:	6a 0e                	push   $0xe
  8039ab:	e8 9b fe ff ff       	call   80384b <syscall>
  8039b0:	83 c4 18             	add    $0x18,%esp
}
  8039b3:	c9                   	leave  
  8039b4:	c3                   	ret    

008039b5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8039b5:	55                   	push   %ebp
  8039b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8039b8:	6a 00                	push   $0x0
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 00                	push   $0x0
  8039be:	6a 00                	push   $0x0
  8039c0:	6a 00                	push   $0x0
  8039c2:	6a 0f                	push   $0xf
  8039c4:	e8 82 fe ff ff       	call   80384b <syscall>
  8039c9:	83 c4 18             	add    $0x18,%esp
}
  8039cc:	c9                   	leave  
  8039cd:	c3                   	ret    

008039ce <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8039ce:	55                   	push   %ebp
  8039cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8039d1:	6a 00                	push   $0x0
  8039d3:	6a 00                	push   $0x0
  8039d5:	6a 00                	push   $0x0
  8039d7:	6a 00                	push   $0x0
  8039d9:	ff 75 08             	pushl  0x8(%ebp)
  8039dc:	6a 10                	push   $0x10
  8039de:	e8 68 fe ff ff       	call   80384b <syscall>
  8039e3:	83 c4 18             	add    $0x18,%esp
}
  8039e6:	c9                   	leave  
  8039e7:	c3                   	ret    

008039e8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8039e8:	55                   	push   %ebp
  8039e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8039eb:	6a 00                	push   $0x0
  8039ed:	6a 00                	push   $0x0
  8039ef:	6a 00                	push   $0x0
  8039f1:	6a 00                	push   $0x0
  8039f3:	6a 00                	push   $0x0
  8039f5:	6a 11                	push   $0x11
  8039f7:	e8 4f fe ff ff       	call   80384b <syscall>
  8039fc:	83 c4 18             	add    $0x18,%esp
}
  8039ff:	90                   	nop
  803a00:	c9                   	leave  
  803a01:	c3                   	ret    

00803a02 <sys_cputc>:

void
sys_cputc(const char c)
{
  803a02:	55                   	push   %ebp
  803a03:	89 e5                	mov    %esp,%ebp
  803a05:	83 ec 04             	sub    $0x4,%esp
  803a08:	8b 45 08             	mov    0x8(%ebp),%eax
  803a0b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803a0e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a12:	6a 00                	push   $0x0
  803a14:	6a 00                	push   $0x0
  803a16:	6a 00                	push   $0x0
  803a18:	6a 00                	push   $0x0
  803a1a:	50                   	push   %eax
  803a1b:	6a 01                	push   $0x1
  803a1d:	e8 29 fe ff ff       	call   80384b <syscall>
  803a22:	83 c4 18             	add    $0x18,%esp
}
  803a25:	90                   	nop
  803a26:	c9                   	leave  
  803a27:	c3                   	ret    

00803a28 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803a28:	55                   	push   %ebp
  803a29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803a2b:	6a 00                	push   $0x0
  803a2d:	6a 00                	push   $0x0
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 14                	push   $0x14
  803a37:	e8 0f fe ff ff       	call   80384b <syscall>
  803a3c:	83 c4 18             	add    $0x18,%esp
}
  803a3f:	90                   	nop
  803a40:	c9                   	leave  
  803a41:	c3                   	ret    

00803a42 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803a42:	55                   	push   %ebp
  803a43:	89 e5                	mov    %esp,%ebp
  803a45:	83 ec 04             	sub    $0x4,%esp
  803a48:	8b 45 10             	mov    0x10(%ebp),%eax
  803a4b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803a4e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a51:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803a55:	8b 45 08             	mov    0x8(%ebp),%eax
  803a58:	6a 00                	push   $0x0
  803a5a:	51                   	push   %ecx
  803a5b:	52                   	push   %edx
  803a5c:	ff 75 0c             	pushl  0xc(%ebp)
  803a5f:	50                   	push   %eax
  803a60:	6a 15                	push   $0x15
  803a62:	e8 e4 fd ff ff       	call   80384b <syscall>
  803a67:	83 c4 18             	add    $0x18,%esp
}
  803a6a:	c9                   	leave  
  803a6b:	c3                   	ret    

00803a6c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803a6c:	55                   	push   %ebp
  803a6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803a6f:	8b 55 10             	mov    0x10(%ebp),%edx
  803a72:	8b 45 0c             	mov    0xc(%ebp),%eax
  803a75:	6a 00                	push   $0x0
  803a77:	6a 00                	push   $0x0
  803a79:	52                   	push   %edx
  803a7a:	50                   	push   %eax
  803a7b:	ff 75 08             	pushl  0x8(%ebp)
  803a7e:	6a 16                	push   $0x16
  803a80:	e8 c6 fd ff ff       	call   80384b <syscall>
  803a85:	83 c4 18             	add    $0x18,%esp
}
  803a88:	c9                   	leave  
  803a89:	c3                   	ret    

00803a8a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803a8a:	55                   	push   %ebp
  803a8b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803a8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a90:	8b 45 08             	mov    0x8(%ebp),%eax
  803a93:	6a 00                	push   $0x0
  803a95:	6a 00                	push   $0x0
  803a97:	6a 00                	push   $0x0
  803a99:	52                   	push   %edx
  803a9a:	50                   	push   %eax
  803a9b:	6a 17                	push   $0x17
  803a9d:	e8 a9 fd ff ff       	call   80384b <syscall>
  803aa2:	83 c4 18             	add    $0x18,%esp
}
  803aa5:	c9                   	leave  
  803aa6:	c3                   	ret    

00803aa7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803aa7:	55                   	push   %ebp
  803aa8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803aaa:	8b 55 0c             	mov    0xc(%ebp),%edx
  803aad:	8b 45 08             	mov    0x8(%ebp),%eax
  803ab0:	6a 00                	push   $0x0
  803ab2:	6a 00                	push   $0x0
  803ab4:	6a 00                	push   $0x0
  803ab6:	52                   	push   %edx
  803ab7:	50                   	push   %eax
  803ab8:	6a 18                	push   $0x18
  803aba:	e8 8c fd ff ff       	call   80384b <syscall>
  803abf:	83 c4 18             	add    $0x18,%esp
}
  803ac2:	c9                   	leave  
  803ac3:	c3                   	ret    

00803ac4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803ac4:	55                   	push   %ebp
  803ac5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  803aca:	6a 00                	push   $0x0
  803acc:	ff 75 14             	pushl  0x14(%ebp)
  803acf:	ff 75 10             	pushl  0x10(%ebp)
  803ad2:	ff 75 0c             	pushl  0xc(%ebp)
  803ad5:	50                   	push   %eax
  803ad6:	6a 19                	push   $0x19
  803ad8:	e8 6e fd ff ff       	call   80384b <syscall>
  803add:	83 c4 18             	add    $0x18,%esp
}
  803ae0:	c9                   	leave  
  803ae1:	c3                   	ret    

00803ae2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803ae2:	55                   	push   %ebp
  803ae3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae8:	6a 00                	push   $0x0
  803aea:	6a 00                	push   $0x0
  803aec:	6a 00                	push   $0x0
  803aee:	6a 00                	push   $0x0
  803af0:	50                   	push   %eax
  803af1:	6a 1a                	push   $0x1a
  803af3:	e8 53 fd ff ff       	call   80384b <syscall>
  803af8:	83 c4 18             	add    $0x18,%esp
}
  803afb:	90                   	nop
  803afc:	c9                   	leave  
  803afd:	c3                   	ret    

00803afe <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803afe:	55                   	push   %ebp
  803aff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803b01:	8b 45 08             	mov    0x8(%ebp),%eax
  803b04:	6a 00                	push   $0x0
  803b06:	6a 00                	push   $0x0
  803b08:	6a 00                	push   $0x0
  803b0a:	6a 00                	push   $0x0
  803b0c:	50                   	push   %eax
  803b0d:	6a 1b                	push   $0x1b
  803b0f:	e8 37 fd ff ff       	call   80384b <syscall>
  803b14:	83 c4 18             	add    $0x18,%esp
}
  803b17:	c9                   	leave  
  803b18:	c3                   	ret    

00803b19 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803b19:	55                   	push   %ebp
  803b1a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803b1c:	6a 00                	push   $0x0
  803b1e:	6a 00                	push   $0x0
  803b20:	6a 00                	push   $0x0
  803b22:	6a 00                	push   $0x0
  803b24:	6a 00                	push   $0x0
  803b26:	6a 05                	push   $0x5
  803b28:	e8 1e fd ff ff       	call   80384b <syscall>
  803b2d:	83 c4 18             	add    $0x18,%esp
}
  803b30:	c9                   	leave  
  803b31:	c3                   	ret    

00803b32 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803b32:	55                   	push   %ebp
  803b33:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	6a 00                	push   $0x0
  803b3b:	6a 00                	push   $0x0
  803b3d:	6a 00                	push   $0x0
  803b3f:	6a 06                	push   $0x6
  803b41:	e8 05 fd ff ff       	call   80384b <syscall>
  803b46:	83 c4 18             	add    $0x18,%esp
}
  803b49:	c9                   	leave  
  803b4a:	c3                   	ret    

00803b4b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803b4b:	55                   	push   %ebp
  803b4c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 00                	push   $0x0
  803b52:	6a 00                	push   $0x0
  803b54:	6a 00                	push   $0x0
  803b56:	6a 00                	push   $0x0
  803b58:	6a 07                	push   $0x7
  803b5a:	e8 ec fc ff ff       	call   80384b <syscall>
  803b5f:	83 c4 18             	add    $0x18,%esp
}
  803b62:	c9                   	leave  
  803b63:	c3                   	ret    

00803b64 <sys_exit_env>:


void sys_exit_env(void)
{
  803b64:	55                   	push   %ebp
  803b65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803b67:	6a 00                	push   $0x0
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 00                	push   $0x0
  803b6d:	6a 00                	push   $0x0
  803b6f:	6a 00                	push   $0x0
  803b71:	6a 1c                	push   $0x1c
  803b73:	e8 d3 fc ff ff       	call   80384b <syscall>
  803b78:	83 c4 18             	add    $0x18,%esp
}
  803b7b:	90                   	nop
  803b7c:	c9                   	leave  
  803b7d:	c3                   	ret    

00803b7e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803b7e:	55                   	push   %ebp
  803b7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803b81:	6a 00                	push   $0x0
  803b83:	6a 00                	push   $0x0
  803b85:	ff 75 10             	pushl  0x10(%ebp)
  803b88:	ff 75 0c             	pushl  0xc(%ebp)
  803b8b:	ff 75 08             	pushl  0x8(%ebp)
  803b8e:	6a 13                	push   $0x13
  803b90:	e8 b6 fc ff ff       	call   80384b <syscall>
  803b95:	83 c4 18             	add    $0x18,%esp
	return ;
  803b98:	90                   	nop
}
  803b99:	c9                   	leave  
  803b9a:	c3                   	ret    

00803b9b <sys_rcr2>:
uint32 sys_rcr2()
{
  803b9b:	55                   	push   %ebp
  803b9c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803b9e:	6a 00                	push   $0x0
  803ba0:	6a 00                	push   $0x0
  803ba2:	6a 00                	push   $0x0
  803ba4:	6a 00                	push   $0x0
  803ba6:	6a 00                	push   $0x0
  803ba8:	6a 1e                	push   $0x1e
  803baa:	e8 9c fc ff ff       	call   80384b <syscall>
  803baf:	83 c4 18             	add    $0x18,%esp
}
  803bb2:	c9                   	leave  
  803bb3:	c3                   	ret    

00803bb4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803bb4:	55                   	push   %ebp
  803bb5:	89 e5                	mov    %esp,%ebp
  803bb7:	83 ec 04             	sub    $0x4,%esp
  803bba:	8b 45 08             	mov    0x8(%ebp),%eax
  803bbd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803bc0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803bc4:	6a 00                	push   $0x0
  803bc6:	6a 00                	push   $0x0
  803bc8:	6a 00                	push   $0x0
  803bca:	6a 00                	push   $0x0
  803bcc:	50                   	push   %eax
  803bcd:	6a 1f                	push   $0x1f
  803bcf:	e8 77 fc ff ff       	call   80384b <syscall>
  803bd4:	83 c4 18             	add    $0x18,%esp
	return ;
  803bd7:	90                   	nop
}
  803bd8:	c9                   	leave  
  803bd9:	c3                   	ret    

00803bda <rsttst>:
void rsttst()
{
  803bda:	55                   	push   %ebp
  803bdb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803bdd:	6a 00                	push   $0x0
  803bdf:	6a 00                	push   $0x0
  803be1:	6a 00                	push   $0x0
  803be3:	6a 00                	push   $0x0
  803be5:	6a 00                	push   $0x0
  803be7:	6a 21                	push   $0x21
  803be9:	e8 5d fc ff ff       	call   80384b <syscall>
  803bee:	83 c4 18             	add    $0x18,%esp
	return ;
  803bf1:	90                   	nop
}
  803bf2:	c9                   	leave  
  803bf3:	c3                   	ret    

00803bf4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803bf4:	55                   	push   %ebp
  803bf5:	89 e5                	mov    %esp,%ebp
  803bf7:	83 ec 04             	sub    $0x4,%esp
  803bfa:	8b 45 14             	mov    0x14(%ebp),%eax
  803bfd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803c00:	8b 55 18             	mov    0x18(%ebp),%edx
  803c03:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803c07:	52                   	push   %edx
  803c08:	50                   	push   %eax
  803c09:	ff 75 10             	pushl  0x10(%ebp)
  803c0c:	ff 75 0c             	pushl  0xc(%ebp)
  803c0f:	ff 75 08             	pushl  0x8(%ebp)
  803c12:	6a 20                	push   $0x20
  803c14:	e8 32 fc ff ff       	call   80384b <syscall>
  803c19:	83 c4 18             	add    $0x18,%esp
	return ;
  803c1c:	90                   	nop
}
  803c1d:	c9                   	leave  
  803c1e:	c3                   	ret    

00803c1f <chktst>:
void chktst(uint32 n)
{
  803c1f:	55                   	push   %ebp
  803c20:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803c22:	6a 00                	push   $0x0
  803c24:	6a 00                	push   $0x0
  803c26:	6a 00                	push   $0x0
  803c28:	6a 00                	push   $0x0
  803c2a:	ff 75 08             	pushl  0x8(%ebp)
  803c2d:	6a 22                	push   $0x22
  803c2f:	e8 17 fc ff ff       	call   80384b <syscall>
  803c34:	83 c4 18             	add    $0x18,%esp
	return ;
  803c37:	90                   	nop
}
  803c38:	c9                   	leave  
  803c39:	c3                   	ret    

00803c3a <inctst>:

void inctst()
{
  803c3a:	55                   	push   %ebp
  803c3b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803c3d:	6a 00                	push   $0x0
  803c3f:	6a 00                	push   $0x0
  803c41:	6a 00                	push   $0x0
  803c43:	6a 00                	push   $0x0
  803c45:	6a 00                	push   $0x0
  803c47:	6a 23                	push   $0x23
  803c49:	e8 fd fb ff ff       	call   80384b <syscall>
  803c4e:	83 c4 18             	add    $0x18,%esp
	return ;
  803c51:	90                   	nop
}
  803c52:	c9                   	leave  
  803c53:	c3                   	ret    

00803c54 <gettst>:
uint32 gettst()
{
  803c54:	55                   	push   %ebp
  803c55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803c57:	6a 00                	push   $0x0
  803c59:	6a 00                	push   $0x0
  803c5b:	6a 00                	push   $0x0
  803c5d:	6a 00                	push   $0x0
  803c5f:	6a 00                	push   $0x0
  803c61:	6a 24                	push   $0x24
  803c63:	e8 e3 fb ff ff       	call   80384b <syscall>
  803c68:	83 c4 18             	add    $0x18,%esp
}
  803c6b:	c9                   	leave  
  803c6c:	c3                   	ret    

00803c6d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803c6d:	55                   	push   %ebp
  803c6e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803c70:	6a 00                	push   $0x0
  803c72:	6a 00                	push   $0x0
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	6a 00                	push   $0x0
  803c7a:	6a 25                	push   $0x25
  803c7c:	e8 ca fb ff ff       	call   80384b <syscall>
  803c81:	83 c4 18             	add    $0x18,%esp
  803c84:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803c89:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803c8e:	c9                   	leave  
  803c8f:	c3                   	ret    

00803c90 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803c90:	55                   	push   %ebp
  803c91:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803c93:	8b 45 08             	mov    0x8(%ebp),%eax
  803c96:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803c9b:	6a 00                	push   $0x0
  803c9d:	6a 00                	push   $0x0
  803c9f:	6a 00                	push   $0x0
  803ca1:	6a 00                	push   $0x0
  803ca3:	ff 75 08             	pushl  0x8(%ebp)
  803ca6:	6a 26                	push   $0x26
  803ca8:	e8 9e fb ff ff       	call   80384b <syscall>
  803cad:	83 c4 18             	add    $0x18,%esp
	return ;
  803cb0:	90                   	nop
}
  803cb1:	c9                   	leave  
  803cb2:	c3                   	ret    

00803cb3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803cb3:	55                   	push   %ebp
  803cb4:	89 e5                	mov    %esp,%ebp
  803cb6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803cb7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803cba:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803cbd:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc3:	6a 00                	push   $0x0
  803cc5:	53                   	push   %ebx
  803cc6:	51                   	push   %ecx
  803cc7:	52                   	push   %edx
  803cc8:	50                   	push   %eax
  803cc9:	6a 27                	push   $0x27
  803ccb:	e8 7b fb ff ff       	call   80384b <syscall>
  803cd0:	83 c4 18             	add    $0x18,%esp
}
  803cd3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803cd6:	c9                   	leave  
  803cd7:	c3                   	ret    

00803cd8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803cd8:	55                   	push   %ebp
  803cd9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803cdb:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cde:	8b 45 08             	mov    0x8(%ebp),%eax
  803ce1:	6a 00                	push   $0x0
  803ce3:	6a 00                	push   $0x0
  803ce5:	6a 00                	push   $0x0
  803ce7:	52                   	push   %edx
  803ce8:	50                   	push   %eax
  803ce9:	6a 28                	push   $0x28
  803ceb:	e8 5b fb ff ff       	call   80384b <syscall>
  803cf0:	83 c4 18             	add    $0x18,%esp
}
  803cf3:	c9                   	leave  
  803cf4:	c3                   	ret    

00803cf5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803cf5:	55                   	push   %ebp
  803cf6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803cf8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803cfb:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  803d01:	6a 00                	push   $0x0
  803d03:	51                   	push   %ecx
  803d04:	ff 75 10             	pushl  0x10(%ebp)
  803d07:	52                   	push   %edx
  803d08:	50                   	push   %eax
  803d09:	6a 29                	push   $0x29
  803d0b:	e8 3b fb ff ff       	call   80384b <syscall>
  803d10:	83 c4 18             	add    $0x18,%esp
}
  803d13:	c9                   	leave  
  803d14:	c3                   	ret    

00803d15 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803d15:	55                   	push   %ebp
  803d16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803d18:	6a 00                	push   $0x0
  803d1a:	6a 00                	push   $0x0
  803d1c:	ff 75 10             	pushl  0x10(%ebp)
  803d1f:	ff 75 0c             	pushl  0xc(%ebp)
  803d22:	ff 75 08             	pushl  0x8(%ebp)
  803d25:	6a 12                	push   $0x12
  803d27:	e8 1f fb ff ff       	call   80384b <syscall>
  803d2c:	83 c4 18             	add    $0x18,%esp
	return ;
  803d2f:	90                   	nop
}
  803d30:	c9                   	leave  
  803d31:	c3                   	ret    

00803d32 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803d32:	55                   	push   %ebp
  803d33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803d35:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d38:	8b 45 08             	mov    0x8(%ebp),%eax
  803d3b:	6a 00                	push   $0x0
  803d3d:	6a 00                	push   $0x0
  803d3f:	6a 00                	push   $0x0
  803d41:	52                   	push   %edx
  803d42:	50                   	push   %eax
  803d43:	6a 2a                	push   $0x2a
  803d45:	e8 01 fb ff ff       	call   80384b <syscall>
  803d4a:	83 c4 18             	add    $0x18,%esp
	return;
  803d4d:	90                   	nop
}
  803d4e:	c9                   	leave  
  803d4f:	c3                   	ret    

00803d50 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803d50:	55                   	push   %ebp
  803d51:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803d53:	6a 00                	push   $0x0
  803d55:	6a 00                	push   $0x0
  803d57:	6a 00                	push   $0x0
  803d59:	6a 00                	push   $0x0
  803d5b:	6a 00                	push   $0x0
  803d5d:	6a 2b                	push   $0x2b
  803d5f:	e8 e7 fa ff ff       	call   80384b <syscall>
  803d64:	83 c4 18             	add    $0x18,%esp
}
  803d67:	c9                   	leave  
  803d68:	c3                   	ret    

00803d69 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803d69:	55                   	push   %ebp
  803d6a:	89 e5                	mov    %esp,%ebp
  803d6c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803d6f:	83 ec 04             	sub    $0x4,%esp
  803d72:	68 c4 5d 80 00       	push   $0x805dc4
  803d77:	68 0a 01 00 00       	push   $0x10a
  803d7c:	68 d4 5d 80 00       	push   $0x805dd4
  803d81:	e8 2f e2 ff ff       	call   801fb5 <_panic>

00803d86 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803d86:	55                   	push   %ebp
  803d87:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803d89:	6a 00                	push   $0x0
  803d8b:	6a 00                	push   $0x0
  803d8d:	6a 00                	push   $0x0
  803d8f:	ff 75 0c             	pushl  0xc(%ebp)
  803d92:	ff 75 08             	pushl  0x8(%ebp)
  803d95:	6a 33                	push   $0x33
  803d97:	e8 af fa ff ff       	call   80384b <syscall>
  803d9c:	83 c4 18             	add    $0x18,%esp
	return;
  803d9f:	90                   	nop
}
  803da0:	c9                   	leave  
  803da1:	c3                   	ret    

00803da2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803da2:	55                   	push   %ebp
  803da3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803da5:	6a 00                	push   $0x0
  803da7:	6a 00                	push   $0x0
  803da9:	6a 00                	push   $0x0
  803dab:	ff 75 0c             	pushl  0xc(%ebp)
  803dae:	ff 75 08             	pushl  0x8(%ebp)
  803db1:	6a 34                	push   $0x34
  803db3:	e8 93 fa ff ff       	call   80384b <syscall>
  803db8:	83 c4 18             	add    $0x18,%esp
	return ;
  803dbb:	90                   	nop
}
  803dbc:	c9                   	leave  
  803dbd:	c3                   	ret    

00803dbe <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803dbe:	55                   	push   %ebp
  803dbf:	89 e5                	mov    %esp,%ebp
  803dc1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803dc4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803dcb:	eb 36                	jmp    803e03 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803dcd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803dd0:	c1 e0 04             	shl    $0x4,%eax
  803dd3:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803dd8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803dde:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803de1:	c1 e0 04             	shl    $0x4,%eax
  803de4:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803de9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803def:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803df2:	c1 e0 04             	shl    $0x4,%eax
  803df5:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803dfa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e00:	ff 45 fc             	incl   -0x4(%ebp)
  803e03:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803e07:	7e c4                	jle    803dcd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803e09:	90                   	nop
  803e0a:	c9                   	leave  
  803e0b:	c3                   	ret    

00803e0c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803e0c:	55                   	push   %ebp
  803e0d:	89 e5                	mov    %esp,%ebp
  803e0f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e12:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803e19:	eb 24                	jmp    803e3f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803e1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e1e:	c1 e0 04             	shl    $0x4,%eax
  803e21:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e26:	8b 00                	mov    (%eax),%eax
  803e28:	83 ec 04             	sub    $0x4,%esp
  803e2b:	50                   	push   %eax
  803e2c:	ff 75 f4             	pushl  -0xc(%ebp)
  803e2f:	68 e4 5d 80 00       	push   $0x805de4
  803e34:	e8 4a e4 ff ff       	call   802283 <cprintf>
  803e39:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e3c:	ff 45 f4             	incl   -0xc(%ebp)
  803e3f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803e43:	7e d6                	jle    803e1b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803e45:	90                   	nop
  803e46:	c9                   	leave  
  803e47:	c3                   	ret    

00803e48 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803e48:	55                   	push   %ebp
  803e49:	89 e5                	mov    %esp,%ebp
  803e4b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  803e51:	83 e8 0a             	sub    $0xa,%eax
  803e54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803e57:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e5a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803e5d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803e60:	8a 00                	mov    (%eax),%al
  803e62:	0f b6 c0             	movzbl %al,%eax
  803e65:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803e68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e6b:	ba 01 00 00 00       	mov    $0x1,%edx
  803e70:	88 c1                	mov    %al,%cl
  803e72:	d3 e2                	shl    %cl,%edx
  803e74:	89 d0                	mov    %edx,%eax

}
  803e76:	c9                   	leave  
  803e77:	c3                   	ret    

00803e78 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803e78:	55                   	push   %ebp
  803e79:	89 e5                	mov    %esp,%ebp
  803e7b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803e7e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803e82:	75 0a                	jne    803e8e <alloc_block+0x16>
  803e84:	b8 00 00 00 00       	mov    $0x0,%eax
  803e89:	e9 9e 04 00 00       	jmp    80432c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  803e91:	83 c0 0a             	add    $0xa,%eax
  803e94:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803e97:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803e9e:	eb 1e                	jmp    803ebe <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803ea0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ea3:	ba 01 00 00 00       	mov    $0x1,%edx
  803ea8:	88 c1                	mov    %al,%cl
  803eaa:	d3 e2                	shl    %cl,%edx
  803eac:	89 d0                	mov    %edx,%eax
  803eae:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803eb1:	72 08                	jb     803ebb <alloc_block+0x43>
			level=i;
  803eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803eb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803eb9:	eb 09                	jmp    803ec4 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ebb:	ff 45 f0             	incl   -0x10(%ebp)
  803ebe:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803ec2:	7e dc                	jle    803ea0 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803ec4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803ecb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ece:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803ed1:	eb 23                	jmp    803ef6 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803ed3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ed6:	c1 e0 04             	shl    $0x4,%eax
  803ed9:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ede:	8b 00                	mov    (%eax),%eax
  803ee0:	85 c0                	test   %eax,%eax
  803ee2:	74 0f                	je     803ef3 <alloc_block+0x7b>
			found = 1;
  803ee4:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803eeb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803eee:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803ef1:	eb 09                	jmp    803efc <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803ef3:	ff 45 e4             	incl   -0x1c(%ebp)
  803ef6:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803efa:	7e d7                	jle    803ed3 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803efc:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803f00:	0f 85 4e 03 00 00    	jne    804254 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803f06:	e8 ed f3 ff ff       	call   8032f8 <create_buddy_space>
  803f0b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803f0e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803f12:	75 0a                	jne    803f1e <alloc_block+0xa6>
  803f14:	b8 00 00 00 00       	mov    $0x0,%eax
  803f19:	e9 0e 04 00 00       	jmp    80432c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803f1e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f21:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803f24:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f27:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803f2a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803f2d:	05 00 08 00 00       	add    $0x800,%eax
  803f32:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803f35:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803f38:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803f3b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f3e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803f42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f45:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803f48:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f4b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803f4f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f52:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803f55:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803f59:	75 14                	jne    803f6f <alloc_block+0xf7>
  803f5b:	83 ec 04             	sub    $0x4,%esp
  803f5e:	68 f4 5d 80 00       	push   $0x805df4
  803f63:	6a 5a                	push   $0x5a
  803f65:	68 17 5e 80 00       	push   $0x805e17
  803f6a:	e8 46 e0 ff ff       	call   801fb5 <_panic>
  803f6f:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803f75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f78:	89 50 02             	mov    %edx,0x2(%eax)
  803f7b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f7e:	8b 40 02             	mov    0x2(%eax),%eax
  803f81:	85 c0                	test   %eax,%eax
  803f83:	74 0d                	je     803f92 <alloc_block+0x11a>
  803f85:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803f8a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803f8d:	89 50 06             	mov    %edx,0x6(%eax)
  803f90:	eb 08                	jmp    803f9a <alloc_block+0x122>
  803f92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f95:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803f9a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f9d:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803fa2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fa5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fac:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803fb1:	40                   	inc    %eax
  803fb2:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803fb7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803fbb:	75 14                	jne    803fd1 <alloc_block+0x159>
  803fbd:	83 ec 04             	sub    $0x4,%esp
  803fc0:	68 f4 5d 80 00       	push   $0x805df4
  803fc5:	6a 5b                	push   $0x5b
  803fc7:	68 17 5e 80 00       	push   $0x805e17
  803fcc:	e8 e4 df ff ff       	call   801fb5 <_panic>
  803fd1:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803fd7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fda:	89 50 02             	mov    %edx,0x2(%eax)
  803fdd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fe0:	8b 40 02             	mov    0x2(%eax),%eax
  803fe3:	85 c0                	test   %eax,%eax
  803fe5:	74 0d                	je     803ff4 <alloc_block+0x17c>
  803fe7:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803fec:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803fef:	89 50 06             	mov    %edx,0x6(%eax)
  803ff2:	eb 08                	jmp    803ffc <alloc_block+0x184>
  803ff4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ff7:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803ffc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fff:	a3 90 63 b4 00       	mov    %eax,0xb46390
  804004:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804007:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80400e:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  804013:	40                   	inc    %eax
  804014:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  804019:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  804020:	e9 2f 02 00 00       	jmp    804254 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804025:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804028:	c1 e0 04             	shl    $0x4,%eax
  80402b:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804030:	8b 00                	mov    (%eax),%eax
  804032:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804035:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804039:	75 14                	jne    80404f <alloc_block+0x1d7>
  80403b:	83 ec 04             	sub    $0x4,%esp
  80403e:	68 2f 5e 80 00       	push   $0x805e2f
  804043:	6a 62                	push   $0x62
  804045:	68 17 5e 80 00       	push   $0x805e17
  80404a:	e8 66 df ff ff       	call   801fb5 <_panic>
  80404f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804052:	8b 40 02             	mov    0x2(%eax),%eax
  804055:	85 c0                	test   %eax,%eax
  804057:	74 11                	je     80406a <alloc_block+0x1f2>
  804059:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80405c:	8b 40 02             	mov    0x2(%eax),%eax
  80405f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804062:	8b 52 06             	mov    0x6(%edx),%edx
  804065:	89 50 06             	mov    %edx,0x6(%eax)
  804068:	eb 14                	jmp    80407e <alloc_block+0x206>
  80406a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80406d:	8b 40 06             	mov    0x6(%eax),%eax
  804070:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804073:	c1 e2 04             	shl    $0x4,%edx
  804076:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  80407c:	89 02                	mov    %eax,(%edx)
  80407e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804081:	8b 40 06             	mov    0x6(%eax),%eax
  804084:	85 c0                	test   %eax,%eax
  804086:	74 11                	je     804099 <alloc_block+0x221>
  804088:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80408b:	8b 40 06             	mov    0x6(%eax),%eax
  80408e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804091:	8b 52 02             	mov    0x2(%edx),%edx
  804094:	89 50 02             	mov    %edx,0x2(%eax)
  804097:	eb 14                	jmp    8040ad <alloc_block+0x235>
  804099:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80409c:	8b 40 02             	mov    0x2(%eax),%eax
  80409f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8040a2:	c1 e2 04             	shl    $0x4,%edx
  8040a5:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8040ab:	89 02                	mov    %eax,(%edx)
  8040ad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040b0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8040b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040ba:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040c4:	c1 e0 04             	shl    $0x4,%eax
  8040c7:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040cc:	8b 00                	mov    (%eax),%eax
  8040ce:	8d 50 ff             	lea    -0x1(%eax),%edx
  8040d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040d4:	c1 e0 04             	shl    $0x4,%eax
  8040d7:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040dc:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8040de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040e1:	48                   	dec    %eax
  8040e2:	ba 01 00 00 00       	mov    $0x1,%edx
  8040e7:	88 c1                	mov    %al,%cl
  8040e9:	d3 e2                	shl    %cl,%edx
  8040eb:	89 d0                	mov    %edx,%eax
  8040ed:	89 c2                	mov    %eax,%edx
  8040ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040f2:	31 d0                	xor    %edx,%eax
  8040f4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8040f7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040fa:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8040fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804100:	8d 50 ff             	lea    -0x1(%eax),%edx
  804103:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804106:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804108:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80410b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80410f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804112:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804116:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804119:	8d 50 ff             	lea    -0x1(%eax),%edx
  80411c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80411f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  804121:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804125:	75 14                	jne    80413b <alloc_block+0x2c3>
  804127:	83 ec 04             	sub    $0x4,%esp
  80412a:	68 f4 5d 80 00       	push   $0x805df4
  80412f:	6a 69                	push   $0x69
  804131:	68 17 5e 80 00       	push   $0x805e17
  804136:	e8 7a de ff ff       	call   801fb5 <_panic>
  80413b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80413e:	48                   	dec    %eax
  80413f:	c1 e0 04             	shl    $0x4,%eax
  804142:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804147:	8b 10                	mov    (%eax),%edx
  804149:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80414c:	89 50 02             	mov    %edx,0x2(%eax)
  80414f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804152:	8b 40 02             	mov    0x2(%eax),%eax
  804155:	85 c0                	test   %eax,%eax
  804157:	74 16                	je     80416f <alloc_block+0x2f7>
  804159:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80415c:	48                   	dec    %eax
  80415d:	c1 e0 04             	shl    $0x4,%eax
  804160:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804165:	8b 00                	mov    (%eax),%eax
  804167:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80416a:	89 50 06             	mov    %edx,0x6(%eax)
  80416d:	eb 12                	jmp    804181 <alloc_block+0x309>
  80416f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804172:	48                   	dec    %eax
  804173:	c1 e0 04             	shl    $0x4,%eax
  804176:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80417c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80417f:	89 02                	mov    %eax,(%edx)
  804181:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804184:	48                   	dec    %eax
  804185:	c1 e0 04             	shl    $0x4,%eax
  804188:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80418e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804191:	89 02                	mov    %eax,(%edx)
  804193:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804196:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80419d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041a0:	48                   	dec    %eax
  8041a1:	89 c2                	mov    %eax,%edx
  8041a3:	c1 e2 04             	shl    $0x4,%edx
  8041a6:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8041ac:	8b 12                	mov    (%edx),%edx
  8041ae:	42                   	inc    %edx
  8041af:	c1 e0 04             	shl    $0x4,%eax
  8041b2:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041b7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8041b9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8041bd:	75 14                	jne    8041d3 <alloc_block+0x35b>
  8041bf:	83 ec 04             	sub    $0x4,%esp
  8041c2:	68 f4 5d 80 00       	push   $0x805df4
  8041c7:	6a 6a                	push   $0x6a
  8041c9:	68 17 5e 80 00       	push   $0x805e17
  8041ce:	e8 e2 dd ff ff       	call   801fb5 <_panic>
  8041d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041d6:	48                   	dec    %eax
  8041d7:	c1 e0 04             	shl    $0x4,%eax
  8041da:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041df:	8b 10                	mov    (%eax),%edx
  8041e1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041e4:	89 50 02             	mov    %edx,0x2(%eax)
  8041e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041ea:	8b 40 02             	mov    0x2(%eax),%eax
  8041ed:	85 c0                	test   %eax,%eax
  8041ef:	74 16                	je     804207 <alloc_block+0x38f>
  8041f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041f4:	48                   	dec    %eax
  8041f5:	c1 e0 04             	shl    $0x4,%eax
  8041f8:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041fd:	8b 00                	mov    (%eax),%eax
  8041ff:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804202:	89 50 06             	mov    %edx,0x6(%eax)
  804205:	eb 12                	jmp    804219 <alloc_block+0x3a1>
  804207:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80420a:	48                   	dec    %eax
  80420b:	c1 e0 04             	shl    $0x4,%eax
  80420e:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804214:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804217:	89 02                	mov    %eax,(%edx)
  804219:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80421c:	48                   	dec    %eax
  80421d:	c1 e0 04             	shl    $0x4,%eax
  804220:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804226:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804229:	89 02                	mov    %eax,(%edx)
  80422b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80422e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804235:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804238:	48                   	dec    %eax
  804239:	89 c2                	mov    %eax,%edx
  80423b:	c1 e2 04             	shl    $0x4,%edx
  80423e:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804244:	8b 12                	mov    (%edx),%edx
  804246:	42                   	inc    %edx
  804247:	c1 e0 04             	shl    $0x4,%eax
  80424a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80424f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804251:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804254:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804257:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80425a:	0f 87 c5 fd ff ff    	ja     804025 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804260:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804263:	c1 e0 04             	shl    $0x4,%eax
  804266:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80426b:	8b 00                	mov    (%eax),%eax
  80426d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804270:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804274:	75 14                	jne    80428a <alloc_block+0x412>
  804276:	83 ec 04             	sub    $0x4,%esp
  804279:	68 2f 5e 80 00       	push   $0x805e2f
  80427e:	6a 6e                	push   $0x6e
  804280:	68 17 5e 80 00       	push   $0x805e17
  804285:	e8 2b dd ff ff       	call   801fb5 <_panic>
  80428a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80428d:	8b 40 02             	mov    0x2(%eax),%eax
  804290:	85 c0                	test   %eax,%eax
  804292:	74 11                	je     8042a5 <alloc_block+0x42d>
  804294:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804297:	8b 40 02             	mov    0x2(%eax),%eax
  80429a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80429d:	8b 52 06             	mov    0x6(%edx),%edx
  8042a0:	89 50 06             	mov    %edx,0x6(%eax)
  8042a3:	eb 14                	jmp    8042b9 <alloc_block+0x441>
  8042a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042a8:	8b 40 06             	mov    0x6(%eax),%eax
  8042ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8042ae:	c1 e2 04             	shl    $0x4,%edx
  8042b1:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8042b7:	89 02                	mov    %eax,(%edx)
  8042b9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042bc:	8b 40 06             	mov    0x6(%eax),%eax
  8042bf:	85 c0                	test   %eax,%eax
  8042c1:	74 11                	je     8042d4 <alloc_block+0x45c>
  8042c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042c6:	8b 40 06             	mov    0x6(%eax),%eax
  8042c9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8042cc:	8b 52 02             	mov    0x2(%edx),%edx
  8042cf:	89 50 02             	mov    %edx,0x2(%eax)
  8042d2:	eb 14                	jmp    8042e8 <alloc_block+0x470>
  8042d4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042d7:	8b 40 02             	mov    0x2(%eax),%eax
  8042da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8042dd:	c1 e2 04             	shl    $0x4,%edx
  8042e0:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8042e6:	89 02                	mov    %eax,(%edx)
  8042e8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042eb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8042f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042f5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042ff:	c1 e0 04             	shl    $0x4,%eax
  804302:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804307:	8b 00                	mov    (%eax),%eax
  804309:	8d 50 ff             	lea    -0x1(%eax),%edx
  80430c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80430f:	c1 e0 04             	shl    $0x4,%eax
  804312:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804317:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804319:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80431c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804320:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804323:	83 c0 0a             	add    $0xa,%eax
  804326:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804329:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80432c:	c9                   	leave  
  80432d:	c3                   	ret    

0080432e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80432e:	55                   	push   %ebp
  80432f:	89 e5                	mov    %esp,%ebp
  804331:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804334:	8b 45 08             	mov    0x8(%ebp),%eax
  804337:	83 e8 0a             	sub    $0xa,%eax
  80433a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80433d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804340:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804343:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804346:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80434a:	e9 1a 01 00 00       	jmp    804469 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80434f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804352:	83 c0 0a             	add    $0xa,%eax
  804355:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804358:	ff 75 ec             	pushl  -0x14(%ebp)
  80435b:	e8 e8 fa ff ff       	call   803e48 <get_block_size>
  804360:	83 c4 04             	add    $0x4,%esp
  804363:	33 45 f4             	xor    -0xc(%ebp),%eax
  804366:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804369:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80436c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80436f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804372:	8a 40 01             	mov    0x1(%eax),%al
  804375:	3c 01                	cmp    $0x1,%al
  804377:	0f 85 f9 00 00 00    	jne    804476 <free_block+0x148>
  80437d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804380:	8a 10                	mov    (%eax),%dl
  804382:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804385:	8a 00                	mov    (%eax),%al
  804387:	38 c2                	cmp    %al,%dl
  804389:	0f 85 e7 00 00 00    	jne    804476 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80438f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804392:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804395:	73 06                	jae    80439d <free_block+0x6f>
  804397:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80439a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80439d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8043a1:	75 17                	jne    8043ba <free_block+0x8c>
  8043a3:	83 ec 04             	sub    $0x4,%esp
  8043a6:	68 2f 5e 80 00       	push   $0x805e2f
  8043ab:	68 83 00 00 00       	push   $0x83
  8043b0:	68 17 5e 80 00       	push   $0x805e17
  8043b5:	e8 fb db ff ff       	call   801fb5 <_panic>
  8043ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043bd:	8b 40 02             	mov    0x2(%eax),%eax
  8043c0:	85 c0                	test   %eax,%eax
  8043c2:	74 11                	je     8043d5 <free_block+0xa7>
  8043c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043c7:	8b 40 02             	mov    0x2(%eax),%eax
  8043ca:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8043cd:	8b 52 06             	mov    0x6(%edx),%edx
  8043d0:	89 50 06             	mov    %edx,0x6(%eax)
  8043d3:	eb 19                	jmp    8043ee <free_block+0xc0>
  8043d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043d8:	8a 00                	mov    (%eax),%al
  8043da:	0f b6 d0             	movzbl %al,%edx
  8043dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043e0:	8b 40 06             	mov    0x6(%eax),%eax
  8043e3:	c1 e2 04             	shl    $0x4,%edx
  8043e6:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8043ec:	89 02                	mov    %eax,(%edx)
  8043ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043f1:	8b 40 06             	mov    0x6(%eax),%eax
  8043f4:	85 c0                	test   %eax,%eax
  8043f6:	74 11                	je     804409 <free_block+0xdb>
  8043f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043fb:	8b 40 06             	mov    0x6(%eax),%eax
  8043fe:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804401:	8b 52 02             	mov    0x2(%edx),%edx
  804404:	89 50 02             	mov    %edx,0x2(%eax)
  804407:	eb 19                	jmp    804422 <free_block+0xf4>
  804409:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80440c:	8a 00                	mov    (%eax),%al
  80440e:	0f b6 d0             	movzbl %al,%edx
  804411:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804414:	8b 40 02             	mov    0x2(%eax),%eax
  804417:	c1 e2 04             	shl    $0x4,%edx
  80441a:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804420:	89 02                	mov    %eax,(%edx)
  804422:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804425:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80442c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80442f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804436:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804439:	8a 00                	mov    (%eax),%al
  80443b:	0f b6 c0             	movzbl %al,%eax
  80443e:	89 c2                	mov    %eax,%edx
  804440:	c1 e2 04             	shl    $0x4,%edx
  804443:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804449:	8b 12                	mov    (%edx),%edx
  80444b:	4a                   	dec    %edx
  80444c:	c1 e0 04             	shl    $0x4,%eax
  80444f:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804454:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804456:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804459:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80445c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80445f:	8a 00                	mov    (%eax),%al
  804461:	8d 50 01             	lea    0x1(%eax),%edx
  804464:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804467:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804469:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80446c:	8a 00                	mov    (%eax),%al
  80446e:	3c 0b                	cmp    $0xb,%al
  804470:	0f 86 d9 fe ff ff    	jbe    80434f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804476:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804479:	8a 00                	mov    (%eax),%al
  80447b:	3c 0b                	cmp    $0xb,%al
  80447d:	76 1c                	jbe    80449b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80447f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804482:	83 c0 0a             	add    $0xa,%eax
  804485:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804488:	83 ec 0c             	sub    $0xc,%esp
  80448b:	ff 75 e0             	pushl  -0x20(%ebp)
  80448e:	e8 af ee ff ff       	call   803342 <delete_buddy_space>
  804493:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804496:	e9 af 00 00 00       	jmp    80454a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80449b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80449f:	75 17                	jne    8044b8 <free_block+0x18a>
  8044a1:	83 ec 04             	sub    $0x4,%esp
  8044a4:	68 f4 5d 80 00       	push   $0x805df4
  8044a9:	68 8d 00 00 00       	push   $0x8d
  8044ae:	68 17 5e 80 00       	push   $0x805e17
  8044b3:	e8 fd da ff ff       	call   801fb5 <_panic>
  8044b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044bb:	8a 00                	mov    (%eax),%al
  8044bd:	0f b6 c0             	movzbl %al,%eax
  8044c0:	c1 e0 04             	shl    $0x4,%eax
  8044c3:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8044c8:	8b 10                	mov    (%eax),%edx
  8044ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044cd:	89 50 02             	mov    %edx,0x2(%eax)
  8044d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044d3:	8b 40 02             	mov    0x2(%eax),%eax
  8044d6:	85 c0                	test   %eax,%eax
  8044d8:	74 1a                	je     8044f4 <free_block+0x1c6>
  8044da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044dd:	8a 00                	mov    (%eax),%al
  8044df:	0f b6 c0             	movzbl %al,%eax
  8044e2:	c1 e0 04             	shl    $0x4,%eax
  8044e5:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8044ea:	8b 00                	mov    (%eax),%eax
  8044ec:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8044ef:	89 50 06             	mov    %edx,0x6(%eax)
  8044f2:	eb 16                	jmp    80450a <free_block+0x1dc>
  8044f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044f7:	8a 00                	mov    (%eax),%al
  8044f9:	0f b6 c0             	movzbl %al,%eax
  8044fc:	c1 e0 04             	shl    $0x4,%eax
  8044ff:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804505:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804508:	89 02                	mov    %eax,(%edx)
  80450a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80450d:	8a 00                	mov    (%eax),%al
  80450f:	0f b6 c0             	movzbl %al,%eax
  804512:	c1 e0 04             	shl    $0x4,%eax
  804515:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80451b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80451e:	89 02                	mov    %eax,(%edx)
  804520:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804523:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80452a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80452d:	8a 00                	mov    (%eax),%al
  80452f:	0f b6 c0             	movzbl %al,%eax
  804532:	89 c2                	mov    %eax,%edx
  804534:	c1 e2 04             	shl    $0x4,%edx
  804537:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80453d:	8b 12                	mov    (%edx),%edx
  80453f:	42                   	inc    %edx
  804540:	c1 e0 04             	shl    $0x4,%eax
  804543:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804548:	89 10                	mov    %edx,(%eax)
}
  80454a:	90                   	nop
  80454b:	c9                   	leave  
  80454c:	c3                   	ret    

0080454d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80454d:	55                   	push   %ebp
  80454e:	89 e5                	mov    %esp,%ebp
  804550:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804553:	83 ec 04             	sub    $0x4,%esp
  804556:	68 50 5e 80 00       	push   $0x805e50
  80455b:	68 9c 00 00 00       	push   $0x9c
  804560:	68 17 5e 80 00       	push   $0x805e17
  804565:	e8 4b da ff ff       	call   801fb5 <_panic>
  80456a:	66 90                	xchg   %ax,%ax

0080456c <__udivdi3>:
  80456c:	55                   	push   %ebp
  80456d:	57                   	push   %edi
  80456e:	56                   	push   %esi
  80456f:	53                   	push   %ebx
  804570:	83 ec 1c             	sub    $0x1c,%esp
  804573:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804577:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80457b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80457f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804583:	89 ca                	mov    %ecx,%edx
  804585:	89 f8                	mov    %edi,%eax
  804587:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80458b:	85 f6                	test   %esi,%esi
  80458d:	75 2d                	jne    8045bc <__udivdi3+0x50>
  80458f:	39 cf                	cmp    %ecx,%edi
  804591:	77 65                	ja     8045f8 <__udivdi3+0x8c>
  804593:	89 fd                	mov    %edi,%ebp
  804595:	85 ff                	test   %edi,%edi
  804597:	75 0b                	jne    8045a4 <__udivdi3+0x38>
  804599:	b8 01 00 00 00       	mov    $0x1,%eax
  80459e:	31 d2                	xor    %edx,%edx
  8045a0:	f7 f7                	div    %edi
  8045a2:	89 c5                	mov    %eax,%ebp
  8045a4:	31 d2                	xor    %edx,%edx
  8045a6:	89 c8                	mov    %ecx,%eax
  8045a8:	f7 f5                	div    %ebp
  8045aa:	89 c1                	mov    %eax,%ecx
  8045ac:	89 d8                	mov    %ebx,%eax
  8045ae:	f7 f5                	div    %ebp
  8045b0:	89 cf                	mov    %ecx,%edi
  8045b2:	89 fa                	mov    %edi,%edx
  8045b4:	83 c4 1c             	add    $0x1c,%esp
  8045b7:	5b                   	pop    %ebx
  8045b8:	5e                   	pop    %esi
  8045b9:	5f                   	pop    %edi
  8045ba:	5d                   	pop    %ebp
  8045bb:	c3                   	ret    
  8045bc:	39 ce                	cmp    %ecx,%esi
  8045be:	77 28                	ja     8045e8 <__udivdi3+0x7c>
  8045c0:	0f bd fe             	bsr    %esi,%edi
  8045c3:	83 f7 1f             	xor    $0x1f,%edi
  8045c6:	75 40                	jne    804608 <__udivdi3+0x9c>
  8045c8:	39 ce                	cmp    %ecx,%esi
  8045ca:	72 0a                	jb     8045d6 <__udivdi3+0x6a>
  8045cc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8045d0:	0f 87 9e 00 00 00    	ja     804674 <__udivdi3+0x108>
  8045d6:	b8 01 00 00 00       	mov    $0x1,%eax
  8045db:	89 fa                	mov    %edi,%edx
  8045dd:	83 c4 1c             	add    $0x1c,%esp
  8045e0:	5b                   	pop    %ebx
  8045e1:	5e                   	pop    %esi
  8045e2:	5f                   	pop    %edi
  8045e3:	5d                   	pop    %ebp
  8045e4:	c3                   	ret    
  8045e5:	8d 76 00             	lea    0x0(%esi),%esi
  8045e8:	31 ff                	xor    %edi,%edi
  8045ea:	31 c0                	xor    %eax,%eax
  8045ec:	89 fa                	mov    %edi,%edx
  8045ee:	83 c4 1c             	add    $0x1c,%esp
  8045f1:	5b                   	pop    %ebx
  8045f2:	5e                   	pop    %esi
  8045f3:	5f                   	pop    %edi
  8045f4:	5d                   	pop    %ebp
  8045f5:	c3                   	ret    
  8045f6:	66 90                	xchg   %ax,%ax
  8045f8:	89 d8                	mov    %ebx,%eax
  8045fa:	f7 f7                	div    %edi
  8045fc:	31 ff                	xor    %edi,%edi
  8045fe:	89 fa                	mov    %edi,%edx
  804600:	83 c4 1c             	add    $0x1c,%esp
  804603:	5b                   	pop    %ebx
  804604:	5e                   	pop    %esi
  804605:	5f                   	pop    %edi
  804606:	5d                   	pop    %ebp
  804607:	c3                   	ret    
  804608:	bd 20 00 00 00       	mov    $0x20,%ebp
  80460d:	89 eb                	mov    %ebp,%ebx
  80460f:	29 fb                	sub    %edi,%ebx
  804611:	89 f9                	mov    %edi,%ecx
  804613:	d3 e6                	shl    %cl,%esi
  804615:	89 c5                	mov    %eax,%ebp
  804617:	88 d9                	mov    %bl,%cl
  804619:	d3 ed                	shr    %cl,%ebp
  80461b:	89 e9                	mov    %ebp,%ecx
  80461d:	09 f1                	or     %esi,%ecx
  80461f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804623:	89 f9                	mov    %edi,%ecx
  804625:	d3 e0                	shl    %cl,%eax
  804627:	89 c5                	mov    %eax,%ebp
  804629:	89 d6                	mov    %edx,%esi
  80462b:	88 d9                	mov    %bl,%cl
  80462d:	d3 ee                	shr    %cl,%esi
  80462f:	89 f9                	mov    %edi,%ecx
  804631:	d3 e2                	shl    %cl,%edx
  804633:	8b 44 24 08          	mov    0x8(%esp),%eax
  804637:	88 d9                	mov    %bl,%cl
  804639:	d3 e8                	shr    %cl,%eax
  80463b:	09 c2                	or     %eax,%edx
  80463d:	89 d0                	mov    %edx,%eax
  80463f:	89 f2                	mov    %esi,%edx
  804641:	f7 74 24 0c          	divl   0xc(%esp)
  804645:	89 d6                	mov    %edx,%esi
  804647:	89 c3                	mov    %eax,%ebx
  804649:	f7 e5                	mul    %ebp
  80464b:	39 d6                	cmp    %edx,%esi
  80464d:	72 19                	jb     804668 <__udivdi3+0xfc>
  80464f:	74 0b                	je     80465c <__udivdi3+0xf0>
  804651:	89 d8                	mov    %ebx,%eax
  804653:	31 ff                	xor    %edi,%edi
  804655:	e9 58 ff ff ff       	jmp    8045b2 <__udivdi3+0x46>
  80465a:	66 90                	xchg   %ax,%ax
  80465c:	8b 54 24 08          	mov    0x8(%esp),%edx
  804660:	89 f9                	mov    %edi,%ecx
  804662:	d3 e2                	shl    %cl,%edx
  804664:	39 c2                	cmp    %eax,%edx
  804666:	73 e9                	jae    804651 <__udivdi3+0xe5>
  804668:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80466b:	31 ff                	xor    %edi,%edi
  80466d:	e9 40 ff ff ff       	jmp    8045b2 <__udivdi3+0x46>
  804672:	66 90                	xchg   %ax,%ax
  804674:	31 c0                	xor    %eax,%eax
  804676:	e9 37 ff ff ff       	jmp    8045b2 <__udivdi3+0x46>
  80467b:	90                   	nop

0080467c <__umoddi3>:
  80467c:	55                   	push   %ebp
  80467d:	57                   	push   %edi
  80467e:	56                   	push   %esi
  80467f:	53                   	push   %ebx
  804680:	83 ec 1c             	sub    $0x1c,%esp
  804683:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804687:	8b 74 24 34          	mov    0x34(%esp),%esi
  80468b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80468f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804693:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804697:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80469b:	89 f3                	mov    %esi,%ebx
  80469d:	89 fa                	mov    %edi,%edx
  80469f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8046a3:	89 34 24             	mov    %esi,(%esp)
  8046a6:	85 c0                	test   %eax,%eax
  8046a8:	75 1a                	jne    8046c4 <__umoddi3+0x48>
  8046aa:	39 f7                	cmp    %esi,%edi
  8046ac:	0f 86 a2 00 00 00    	jbe    804754 <__umoddi3+0xd8>
  8046b2:	89 c8                	mov    %ecx,%eax
  8046b4:	89 f2                	mov    %esi,%edx
  8046b6:	f7 f7                	div    %edi
  8046b8:	89 d0                	mov    %edx,%eax
  8046ba:	31 d2                	xor    %edx,%edx
  8046bc:	83 c4 1c             	add    $0x1c,%esp
  8046bf:	5b                   	pop    %ebx
  8046c0:	5e                   	pop    %esi
  8046c1:	5f                   	pop    %edi
  8046c2:	5d                   	pop    %ebp
  8046c3:	c3                   	ret    
  8046c4:	39 f0                	cmp    %esi,%eax
  8046c6:	0f 87 ac 00 00 00    	ja     804778 <__umoddi3+0xfc>
  8046cc:	0f bd e8             	bsr    %eax,%ebp
  8046cf:	83 f5 1f             	xor    $0x1f,%ebp
  8046d2:	0f 84 ac 00 00 00    	je     804784 <__umoddi3+0x108>
  8046d8:	bf 20 00 00 00       	mov    $0x20,%edi
  8046dd:	29 ef                	sub    %ebp,%edi
  8046df:	89 fe                	mov    %edi,%esi
  8046e1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8046e5:	89 e9                	mov    %ebp,%ecx
  8046e7:	d3 e0                	shl    %cl,%eax
  8046e9:	89 d7                	mov    %edx,%edi
  8046eb:	89 f1                	mov    %esi,%ecx
  8046ed:	d3 ef                	shr    %cl,%edi
  8046ef:	09 c7                	or     %eax,%edi
  8046f1:	89 e9                	mov    %ebp,%ecx
  8046f3:	d3 e2                	shl    %cl,%edx
  8046f5:	89 14 24             	mov    %edx,(%esp)
  8046f8:	89 d8                	mov    %ebx,%eax
  8046fa:	d3 e0                	shl    %cl,%eax
  8046fc:	89 c2                	mov    %eax,%edx
  8046fe:	8b 44 24 08          	mov    0x8(%esp),%eax
  804702:	d3 e0                	shl    %cl,%eax
  804704:	89 44 24 04          	mov    %eax,0x4(%esp)
  804708:	8b 44 24 08          	mov    0x8(%esp),%eax
  80470c:	89 f1                	mov    %esi,%ecx
  80470e:	d3 e8                	shr    %cl,%eax
  804710:	09 d0                	or     %edx,%eax
  804712:	d3 eb                	shr    %cl,%ebx
  804714:	89 da                	mov    %ebx,%edx
  804716:	f7 f7                	div    %edi
  804718:	89 d3                	mov    %edx,%ebx
  80471a:	f7 24 24             	mull   (%esp)
  80471d:	89 c6                	mov    %eax,%esi
  80471f:	89 d1                	mov    %edx,%ecx
  804721:	39 d3                	cmp    %edx,%ebx
  804723:	0f 82 87 00 00 00    	jb     8047b0 <__umoddi3+0x134>
  804729:	0f 84 91 00 00 00    	je     8047c0 <__umoddi3+0x144>
  80472f:	8b 54 24 04          	mov    0x4(%esp),%edx
  804733:	29 f2                	sub    %esi,%edx
  804735:	19 cb                	sbb    %ecx,%ebx
  804737:	89 d8                	mov    %ebx,%eax
  804739:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80473d:	d3 e0                	shl    %cl,%eax
  80473f:	89 e9                	mov    %ebp,%ecx
  804741:	d3 ea                	shr    %cl,%edx
  804743:	09 d0                	or     %edx,%eax
  804745:	89 e9                	mov    %ebp,%ecx
  804747:	d3 eb                	shr    %cl,%ebx
  804749:	89 da                	mov    %ebx,%edx
  80474b:	83 c4 1c             	add    $0x1c,%esp
  80474e:	5b                   	pop    %ebx
  80474f:	5e                   	pop    %esi
  804750:	5f                   	pop    %edi
  804751:	5d                   	pop    %ebp
  804752:	c3                   	ret    
  804753:	90                   	nop
  804754:	89 fd                	mov    %edi,%ebp
  804756:	85 ff                	test   %edi,%edi
  804758:	75 0b                	jne    804765 <__umoddi3+0xe9>
  80475a:	b8 01 00 00 00       	mov    $0x1,%eax
  80475f:	31 d2                	xor    %edx,%edx
  804761:	f7 f7                	div    %edi
  804763:	89 c5                	mov    %eax,%ebp
  804765:	89 f0                	mov    %esi,%eax
  804767:	31 d2                	xor    %edx,%edx
  804769:	f7 f5                	div    %ebp
  80476b:	89 c8                	mov    %ecx,%eax
  80476d:	f7 f5                	div    %ebp
  80476f:	89 d0                	mov    %edx,%eax
  804771:	e9 44 ff ff ff       	jmp    8046ba <__umoddi3+0x3e>
  804776:	66 90                	xchg   %ax,%ax
  804778:	89 c8                	mov    %ecx,%eax
  80477a:	89 f2                	mov    %esi,%edx
  80477c:	83 c4 1c             	add    $0x1c,%esp
  80477f:	5b                   	pop    %ebx
  804780:	5e                   	pop    %esi
  804781:	5f                   	pop    %edi
  804782:	5d                   	pop    %ebp
  804783:	c3                   	ret    
  804784:	3b 04 24             	cmp    (%esp),%eax
  804787:	72 06                	jb     80478f <__umoddi3+0x113>
  804789:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80478d:	77 0f                	ja     80479e <__umoddi3+0x122>
  80478f:	89 f2                	mov    %esi,%edx
  804791:	29 f9                	sub    %edi,%ecx
  804793:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804797:	89 14 24             	mov    %edx,(%esp)
  80479a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80479e:	8b 44 24 04          	mov    0x4(%esp),%eax
  8047a2:	8b 14 24             	mov    (%esp),%edx
  8047a5:	83 c4 1c             	add    $0x1c,%esp
  8047a8:	5b                   	pop    %ebx
  8047a9:	5e                   	pop    %esi
  8047aa:	5f                   	pop    %edi
  8047ab:	5d                   	pop    %ebp
  8047ac:	c3                   	ret    
  8047ad:	8d 76 00             	lea    0x0(%esi),%esi
  8047b0:	2b 04 24             	sub    (%esp),%eax
  8047b3:	19 fa                	sbb    %edi,%edx
  8047b5:	89 d1                	mov    %edx,%ecx
  8047b7:	89 c6                	mov    %eax,%esi
  8047b9:	e9 71 ff ff ff       	jmp    80472f <__umoddi3+0xb3>
  8047be:	66 90                	xchg   %ax,%ax
  8047c0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8047c4:	72 ea                	jb     8047b0 <__umoddi3+0x134>
  8047c6:	89 d9                	mov    %ebx,%ecx
  8047c8:	e9 62 ff ff ff       	jmp    80472f <__umoddi3+0xb3>
