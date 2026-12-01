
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
  800067:	e8 22 35 00 00       	call   80358e <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 65 35 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 dc 2d 00 00       	call   802ea3 <malloc>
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
  8000df:	e8 aa 34 00 00       	call   80358e <sys_calculate_free_frames>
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
  800125:	68 00 44 80 00       	push   $0x804400
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 ad 1c 00 00       	call   801dde <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 a0 34 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 7c 44 80 00       	push   $0x80447c
  800150:	6a 0c                	push   $0xc
  800152:	e8 87 1c 00 00       	call   801dde <cprintf_colored>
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
  800174:	e8 15 34 00 00       	call   80358e <sys_calculate_free_frames>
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
  8001b9:	e8 d0 33 00 00       	call   80358e <sys_calculate_free_frames>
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
  8001f8:	68 f4 44 80 00       	push   $0x8044f4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 da 1b 00 00       	call   801dde <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 cd 33 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 80 45 80 00       	push   $0x804580
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 ad 1b 00 00       	call   801dde <cprintf_colored>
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
  800270:	e8 a4 36 00 00       	call   803919 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 f8 45 80 00       	push   $0x8045f8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 48 1b 00 00       	call   801dde <cprintf_colored>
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
  8002ae:	e8 db 32 00 00       	call   80358e <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 1e 33 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 18 2e 00 00       	call   8030e9 <free>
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
  8002fc:	e8 d8 32 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 30 46 80 00       	push   $0x804630
  800318:	6a 0c                	push   $0xc
  80031a:	e8 bf 1a 00 00       	call   801dde <cprintf_colored>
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
  8003b4:	68 7c 46 80 00       	push   $0x80467c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 1e 1a 00 00       	call   801dde <cprintf_colored>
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
  8003d8:	e8 3c 35 00 00       	call   803919 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 b8 46 80 00       	push   $0x8046b8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 e0 19 00 00       	call   801dde <cprintf_colored>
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
  800414:	68 f0 46 80 00       	push   $0x8046f0
  800419:	6a 03                	push   $0x3
  80041b:	e8 be 19 00 00       	call   801dde <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 76 2a 00 00       	call   802ea3 <malloc>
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
  800479:	68 3c 47 80 00       	push   $0x80473c
  80047e:	6a 03                	push   $0x3
  800480:	e8 59 19 00 00       	call   801dde <cprintf_colored>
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
  800542:	68 6c 47 80 00       	push   $0x80476c
  800547:	6a 0c                	push   $0xc
  800549:	e8 90 18 00 00       	call   801dde <cprintf_colored>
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
  80061c:	68 6c 47 80 00       	push   $0x80476c
  800621:	6a 0c                	push   $0xc
  800623:	e8 b6 17 00 00       	call   801dde <cprintf_colored>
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
  8006f6:	68 6c 47 80 00       	push   $0x80476c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 dc 16 00 00       	call   801dde <cprintf_colored>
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
  8007d0:	68 6c 47 80 00       	push   $0x80476c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 02 16 00 00       	call   801dde <cprintf_colored>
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
  8008aa:	68 6c 47 80 00       	push   $0x80476c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 28 15 00 00       	call   801dde <cprintf_colored>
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
  800984:	68 6c 47 80 00       	push   $0x80476c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 4e 14 00 00       	call   801dde <cprintf_colored>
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
  800a82:	68 6c 47 80 00       	push   $0x80476c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 50 13 00 00       	call   801dde <cprintf_colored>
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
  800b80:	68 6c 47 80 00       	push   $0x80476c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 52 12 00 00       	call   801dde <cprintf_colored>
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
  800c7e:	68 6c 47 80 00       	push   $0x80476c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 54 11 00 00       	call   801dde <cprintf_colored>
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
  800d7c:	68 6c 47 80 00       	push   $0x80476c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 56 10 00 00       	call   801dde <cprintf_colored>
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
  800e69:	68 6c 47 80 00       	push   $0x80476c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 69 0f 00 00       	call   801dde <cprintf_colored>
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
  800f56:	68 6c 47 80 00       	push   $0x80476c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 7c 0e 00 00       	call   801dde <cprintf_colored>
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
  801043:	68 6c 47 80 00       	push   $0x80476c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 8f 0d 00 00       	call   801dde <cprintf_colored>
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
  801066:	68 be 47 80 00       	push   $0x8047be
  80106b:	6a 03                	push   $0x3
  80106d:	e8 6c 0d 00 00       	call   801dde <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 03 25 00 00       	call   80358e <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 43 25 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 dd 1d 00 00       	call   802ea3 <malloc>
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
  8010f0:	68 dc 47 80 00       	push   $0x8047dc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 e2 0c 00 00       	call   801dde <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 d5 24 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 18 48 80 00       	push   $0x804818
  801121:	6a 0c                	push   $0xc
  801123:	e8 b6 0c 00 00       	call   801dde <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 5e 24 00 00       	call   80358e <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 88 48 80 00       	push   $0x804888
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 8a 0c 00 00       	call   801dde <cprintf_colored>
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
  80117e:	e8 20 1d 00 00       	call   802ea3 <malloc>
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
  801225:	68 d0 48 80 00       	push   $0x8048d0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 ad 0b 00 00       	call   801dde <cprintf_colored>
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
  801256:	e8 be 26 00 00       	call   803919 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 30 49 80 00       	push   $0x804930
  801275:	6a 0c                	push   $0xc
  801277:	e8 62 0b 00 00       	call   801dde <cprintf_colored>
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
  801297:	e8 dc 13 00 00       	call   802678 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 d2 22 00 00       	call   80358e <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 15 23 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 74 49 80 00       	push   $0x804974
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 ec 0a 00 00       	call   801dde <cprintf_colored>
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
  801339:	68 ac 49 80 00       	push   $0x8049ac
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 cb 49 80 00       	push   $0x8049cb
  801348:	e8 96 07 00 00       	call   801ae3 <_panic>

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
  801391:	68 e8 49 80 00       	push   $0x8049e8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 cb 49 80 00       	push   $0x8049cb
  8013a0:	e8 3e 07 00 00       	call   801ae3 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 08 4a 80 00       	push   $0x804a08
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 2a 0a 00 00       	call   801dde <cprintf_colored>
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
  8013e3:	68 60 4a 80 00       	push   $0x804a60
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 ef 09 00 00       	call   801dde <cprintf_colored>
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
  801420:	68 ac 4a 80 00       	push   $0x804aac
  801425:	6a 03                	push   $0x3
  801427:	e8 b2 09 00 00       	call   801dde <cprintf_colored>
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
  80149f:	68 ec 4a 80 00       	push   $0x804aec
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 33 09 00 00       	call   801dde <cprintf_colored>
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
  80155a:	68 44 4b 80 00       	push   $0x804b44
  80155f:	6a 03                	push   $0x3
  801561:	e8 78 08 00 00       	call   801dde <cprintf_colored>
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
  8015fe:	68 6b 4b 80 00       	push   $0x804b6b
  801603:	6a 0c                	push   $0xc
  801605:	e8 d4 07 00 00       	call   801dde <cprintf_colored>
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
  80162b:	68 80 4b 80 00       	push   $0x804b80
  801630:	6a 03                	push   $0x3
  801632:	e8 a7 07 00 00       	call   801dde <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 8c 1f 00 00       	call   8035d9 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ac 4b 80 00       	push   $0x804bac
  801667:	6a 0c                	push   $0xc
  801669:	e8 70 07 00 00       	call   801dde <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 15 1f 00 00       	call   80358e <sys_calculate_free_frames>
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
  8016cd:	68 18 4c 80 00       	push   $0x804c18
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 05 07 00 00       	call   801dde <cprintf_colored>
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
  801715:	68 70 4c 80 00       	push   $0x804c70
  80171a:	6a 13                	push   $0x13
  80171c:	68 9d 4c 80 00       	push   $0x804c9d
  801721:	e8 bd 03 00 00       	call   801ae3 <_panic>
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
  801745:	c7 05 b8 62 ac 00 00 	movl   $0x0,0xac62b8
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
  80175d:	c7 05 d4 62 b4 00 00 	movl   $0x0,0xb462d4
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
  8017b9:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  8017be:	01 d0                	add    %edx,%eax
  8017c0:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
			expectedNumOfTables = 1;
  8017c5:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8017cc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8017cf:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8017d4:	52                   	push   %edx
  8017d5:	6a 01                	push   $0x1
  8017d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8017da:	50                   	push   %eax
  8017db:	e8 79 e8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8017e0:	83 c4 10             	add    $0x10,%esp
  8017e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8017e6:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8017eb:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8017f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8017f5:	74 2f                	je     801826 <_main+0x138>
  8017f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017fe:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801803:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80180a:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80180f:	83 ec 0c             	sub    $0xc,%esp
  801812:	52                   	push   %edx
  801813:	ff 75 f4             	pushl  -0xc(%ebp)
  801816:	50                   	push   %eax
  801817:	68 6c 47 80 00       	push   $0x80476c
  80181c:	6a 0c                	push   $0xc
  80181e:	e8 bb 05 00 00       	call   801dde <cprintf_colored>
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
  80183e:	e8 1b 20 00 00       	call   80385e <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 2f 20 00 00       	call   803878 <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801853:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[0] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801863:	e8 f6 1f 00 00       	call   80385e <inctst>
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
  801868:	83 ec 04             	sub    $0x4,%esp
  80186b:	68 b8 4c 80 00       	push   $0x804cb8
  801870:	6a 4c                	push   $0x4c
  801872:	68 9d 4c 80 00       	push   $0x804c9d
  801877:	e8 67 02 00 00       	call   801ae3 <_panic>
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
  80188e:	e8 c3 1e 00 00       	call   803756 <sys_getenvindex>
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
  8018f3:	0f 84 b8 01 00 00    	je     801ab1 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018f9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8018ff:	bb 40 4e 80 00       	mov    $0x804e40,%ebx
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
  801937:	e8 1a 20 00 00       	call   803956 <sys_utilities>
  80193c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80193f:	e8 9a 1b 00 00       	call   8034de <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801944:	83 ec 0c             	sub    $0xc,%esp
  801947:	68 1c 4d 80 00       	push   $0x804d1c
  80194c:	e8 60 04 00 00       	call   801db1 <cprintf>
  801951:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801954:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801957:	85 c0                	test   %eax,%eax
  801959:	74 58                	je     8019b3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80195b:	e8 14 20 00 00       	call   803974 <sys_get_optimal_num_faults>
  801960:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801963:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801969:	bb a4 4e 80 00       	mov    $0x804ea4,%ebx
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
  801996:	e8 bb 1f 00 00       	call   803956 <sys_utilities>
  80199b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80199e:	83 ec 08             	sub    $0x8,%esp
  8019a1:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a4:	68 44 4d 80 00       	push   $0x804d44
  8019a9:	e8 03 04 00 00       	call   801db1 <cprintf>
  8019ae:	83 c4 10             	add    $0x10,%esp
  8019b1:	eb 59                	jmp    801a0c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019b8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8019be:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8019c9:	83 ec 04             	sub    $0x4,%esp
  8019cc:	52                   	push   %edx
  8019cd:	50                   	push   %eax
  8019ce:	68 68 4d 80 00       	push   $0x804d68
  8019d3:	e8 d9 03 00 00       	call   801db1 <cprintf>
  8019d8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019db:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8019e6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019eb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8019f1:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8019fc:	51                   	push   %ecx
  8019fd:	52                   	push   %edx
  8019fe:	50                   	push   %eax
  8019ff:	68 90 4d 80 00       	push   $0x804d90
  801a04:	e8 a8 03 00 00       	call   801db1 <cprintf>
  801a09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801a0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801a11:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801a17:	83 ec 08             	sub    $0x8,%esp
  801a1a:	50                   	push   %eax
  801a1b:	68 e8 4d 80 00       	push   $0x804de8
  801a20:	e8 8c 03 00 00       	call   801db1 <cprintf>
  801a25:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801a28:	83 ec 0c             	sub    $0xc,%esp
  801a2b:	68 fc 4d 80 00       	push   $0x804dfc
  801a30:	e8 7c 03 00 00       	call   801db1 <cprintf>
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
  801a5a:	68 13 4e 80 00       	push   $0x804e13
  801a5f:	e8 4d 03 00 00       	call   801db1 <cprintf>
  801a64:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a67:	ff 45 e4             	incl   -0x1c(%ebp)
  801a6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a6e:	7e d1                	jle    801a41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a70:	83 ec 0c             	sub    $0xc,%esp
  801a73:	68 22 4e 80 00       	push   $0x804e22
  801a78:	e8 34 03 00 00       	call   801db1 <cprintf>
  801a7d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801a80:	a1 38 62 94 00       	mov    0x946238,%eax
  801a85:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801a8b:	83 ec 08             	sub    $0x8,%esp
  801a8e:	50                   	push   %eax
  801a8f:	68 26 4e 80 00       	push   $0x804e26
  801a94:	e8 18 03 00 00       	call   801db1 <cprintf>
  801a99:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801a9c:	83 ec 0c             	sub    $0xc,%esp
  801a9f:	68 1c 4d 80 00       	push   $0x804d1c
  801aa4:	e8 08 03 00 00       	call   801db1 <cprintf>
  801aa9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801aac:	e8 47 1a 00 00       	call   8034f8 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ab1:	e8 1f 00 00 00       	call   801ad5 <exit>
}
  801ab6:	90                   	nop
  801ab7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801aba:	5b                   	pop    %ebx
  801abb:	5e                   	pop    %esi
  801abc:	5f                   	pop    %edi
  801abd:	5d                   	pop    %ebp
  801abe:	c3                   	ret    

00801abf <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801abf:	55                   	push   %ebp
  801ac0:	89 e5                	mov    %esp,%ebp
  801ac2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ac5:	83 ec 0c             	sub    $0xc,%esp
  801ac8:	6a 00                	push   $0x0
  801aca:	e8 53 1c 00 00       	call   803722 <sys_destroy_env>
  801acf:	83 c4 10             	add    $0x10,%esp
}
  801ad2:	90                   	nop
  801ad3:	c9                   	leave  
  801ad4:	c3                   	ret    

00801ad5 <exit>:

void
exit(void)
{
  801ad5:	55                   	push   %ebp
  801ad6:	89 e5                	mov    %esp,%ebp
  801ad8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801adb:	e8 a8 1c 00 00       	call   803788 <sys_exit_env>
}
  801ae0:	90                   	nop
  801ae1:	c9                   	leave  
  801ae2:	c3                   	ret    

00801ae3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ae3:	55                   	push   %ebp
  801ae4:	89 e5                	mov    %esp,%ebp
  801ae6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801ae9:	8d 45 10             	lea    0x10(%ebp),%eax
  801aec:	83 c0 04             	add    $0x4,%eax
  801aef:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801af2:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801af7:	85 c0                	test   %eax,%eax
  801af9:	74 16                	je     801b11 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801afb:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801b00:	83 ec 08             	sub    $0x8,%esp
  801b03:	50                   	push   %eax
  801b04:	68 08 4f 80 00       	push   $0x804f08
  801b09:	e8 a3 02 00 00       	call   801db1 <cprintf>
  801b0e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b11:	a1 04 60 80 00       	mov    0x806004,%eax
  801b16:	83 ec 0c             	sub    $0xc,%esp
  801b19:	ff 75 0c             	pushl  0xc(%ebp)
  801b1c:	ff 75 08             	pushl  0x8(%ebp)
  801b1f:	50                   	push   %eax
  801b20:	68 10 4f 80 00       	push   $0x804f10
  801b25:	6a 74                	push   $0x74
  801b27:	e8 b2 02 00 00       	call   801dde <cprintf_colored>
  801b2c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b2f:	8b 45 10             	mov    0x10(%ebp),%eax
  801b32:	83 ec 08             	sub    $0x8,%esp
  801b35:	ff 75 f4             	pushl  -0xc(%ebp)
  801b38:	50                   	push   %eax
  801b39:	e8 04 02 00 00       	call   801d42 <vcprintf>
  801b3e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b41:	83 ec 08             	sub    $0x8,%esp
  801b44:	6a 00                	push   $0x0
  801b46:	68 38 4f 80 00       	push   $0x804f38
  801b4b:	e8 f2 01 00 00       	call   801d42 <vcprintf>
  801b50:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b53:	e8 7d ff ff ff       	call   801ad5 <exit>

	// should not return here
	while (1) ;
  801b58:	eb fe                	jmp    801b58 <_panic+0x75>

00801b5a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b5a:	55                   	push   %ebp
  801b5b:	89 e5                	mov    %esp,%ebp
  801b5d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b60:	a1 38 62 94 00       	mov    0x946238,%eax
  801b65:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6e:	39 c2                	cmp    %eax,%edx
  801b70:	74 14                	je     801b86 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b72:	83 ec 04             	sub    $0x4,%esp
  801b75:	68 3c 4f 80 00       	push   $0x804f3c
  801b7a:	6a 26                	push   $0x26
  801b7c:	68 88 4f 80 00       	push   $0x804f88
  801b81:	e8 5d ff ff ff       	call   801ae3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b86:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b8d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b94:	e9 c5 00 00 00       	jmp    801c5e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801b99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b9c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba6:	01 d0                	add    %edx,%eax
  801ba8:	8b 00                	mov    (%eax),%eax
  801baa:	85 c0                	test   %eax,%eax
  801bac:	75 08                	jne    801bb6 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bae:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bb1:	e9 a5 00 00 00       	jmp    801c5b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bb6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bbd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bc4:	eb 69                	jmp    801c2f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bc6:	a1 38 62 94 00       	mov    0x946238,%eax
  801bcb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bd1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bd4:	89 d0                	mov    %edx,%eax
  801bd6:	01 c0                	add    %eax,%eax
  801bd8:	01 d0                	add    %edx,%eax
  801bda:	c1 e0 03             	shl    $0x3,%eax
  801bdd:	01 c8                	add    %ecx,%eax
  801bdf:	8a 40 04             	mov    0x4(%eax),%al
  801be2:	84 c0                	test   %al,%al
  801be4:	75 46                	jne    801c2c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801be6:	a1 38 62 94 00       	mov    0x946238,%eax
  801beb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bf1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf4:	89 d0                	mov    %edx,%eax
  801bf6:	01 c0                	add    %eax,%eax
  801bf8:	01 d0                	add    %edx,%eax
  801bfa:	c1 e0 03             	shl    $0x3,%eax
  801bfd:	01 c8                	add    %ecx,%eax
  801bff:	8b 00                	mov    (%eax),%eax
  801c01:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c04:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c07:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c0c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c11:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c18:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1b:	01 c8                	add    %ecx,%eax
  801c1d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c1f:	39 c2                	cmp    %eax,%edx
  801c21:	75 09                	jne    801c2c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c23:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c2a:	eb 15                	jmp    801c41 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c2c:	ff 45 e8             	incl   -0x18(%ebp)
  801c2f:	a1 38 62 94 00       	mov    0x946238,%eax
  801c34:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c3a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c3d:	39 c2                	cmp    %eax,%edx
  801c3f:	77 85                	ja     801bc6 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c41:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c45:	75 14                	jne    801c5b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c47:	83 ec 04             	sub    $0x4,%esp
  801c4a:	68 94 4f 80 00       	push   $0x804f94
  801c4f:	6a 3a                	push   $0x3a
  801c51:	68 88 4f 80 00       	push   $0x804f88
  801c56:	e8 88 fe ff ff       	call   801ae3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c5b:	ff 45 f0             	incl   -0x10(%ebp)
  801c5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c61:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c64:	0f 8c 2f ff ff ff    	jl     801b99 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c6a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c71:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c78:	eb 26                	jmp    801ca0 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c7a:	a1 38 62 94 00       	mov    0x946238,%eax
  801c7f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c85:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c88:	89 d0                	mov    %edx,%eax
  801c8a:	01 c0                	add    %eax,%eax
  801c8c:	01 d0                	add    %edx,%eax
  801c8e:	c1 e0 03             	shl    $0x3,%eax
  801c91:	01 c8                	add    %ecx,%eax
  801c93:	8a 40 04             	mov    0x4(%eax),%al
  801c96:	3c 01                	cmp    $0x1,%al
  801c98:	75 03                	jne    801c9d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801c9a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c9d:	ff 45 e0             	incl   -0x20(%ebp)
  801ca0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ca5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cae:	39 c2                	cmp    %eax,%edx
  801cb0:	77 c8                	ja     801c7a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cb8:	74 14                	je     801cce <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cba:	83 ec 04             	sub    $0x4,%esp
  801cbd:	68 e8 4f 80 00       	push   $0x804fe8
  801cc2:	6a 44                	push   $0x44
  801cc4:	68 88 4f 80 00       	push   $0x804f88
  801cc9:	e8 15 fe ff ff       	call   801ae3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cce:	90                   	nop
  801ccf:	c9                   	leave  
  801cd0:	c3                   	ret    

00801cd1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cd1:	55                   	push   %ebp
  801cd2:	89 e5                	mov    %esp,%ebp
  801cd4:	53                   	push   %ebx
  801cd5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cdb:	8b 00                	mov    (%eax),%eax
  801cdd:	8d 48 01             	lea    0x1(%eax),%ecx
  801ce0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce3:	89 0a                	mov    %ecx,(%edx)
  801ce5:	8b 55 08             	mov    0x8(%ebp),%edx
  801ce8:	88 d1                	mov    %dl,%cl
  801cea:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ced:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801cf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf4:	8b 00                	mov    (%eax),%eax
  801cf6:	3d ff 00 00 00       	cmp    $0xff,%eax
  801cfb:	75 30                	jne    801d2d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801cfd:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d03:	a0 40 62 94 00       	mov    0x946240,%al
  801d08:	0f b6 c0             	movzbl %al,%eax
  801d0b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d0e:	8b 09                	mov    (%ecx),%ecx
  801d10:	89 cb                	mov    %ecx,%ebx
  801d12:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d15:	83 c1 08             	add    $0x8,%ecx
  801d18:	52                   	push   %edx
  801d19:	50                   	push   %eax
  801d1a:	53                   	push   %ebx
  801d1b:	51                   	push   %ecx
  801d1c:	e8 79 17 00 00       	call   80349a <sys_cputs>
  801d21:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d27:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d30:	8b 40 04             	mov    0x4(%eax),%eax
  801d33:	8d 50 01             	lea    0x1(%eax),%edx
  801d36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d39:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d3c:	90                   	nop
  801d3d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d40:	c9                   	leave  
  801d41:	c3                   	ret    

00801d42 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d42:	55                   	push   %ebp
  801d43:	89 e5                	mov    %esp,%ebp
  801d45:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d4b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d52:	00 00 00 
	b.cnt = 0;
  801d55:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d5c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d5f:	ff 75 0c             	pushl  0xc(%ebp)
  801d62:	ff 75 08             	pushl  0x8(%ebp)
  801d65:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d6b:	50                   	push   %eax
  801d6c:	68 d1 1c 80 00       	push   $0x801cd1
  801d71:	e8 5a 02 00 00       	call   801fd0 <vprintfmt>
  801d76:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d79:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d7f:	a0 40 62 94 00       	mov    0x946240,%al
  801d84:	0f b6 c0             	movzbl %al,%eax
  801d87:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801d8d:	52                   	push   %edx
  801d8e:	50                   	push   %eax
  801d8f:	51                   	push   %ecx
  801d90:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d96:	83 c0 08             	add    $0x8,%eax
  801d99:	50                   	push   %eax
  801d9a:	e8 fb 16 00 00       	call   80349a <sys_cputs>
  801d9f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801da2:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801da9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801daf:	c9                   	leave  
  801db0:	c3                   	ret    

00801db1 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801db1:	55                   	push   %ebp
  801db2:	89 e5                	mov    %esp,%ebp
  801db4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801db7:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801dbe:	8d 45 0c             	lea    0xc(%ebp),%eax
  801dc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc7:	83 ec 08             	sub    $0x8,%esp
  801dca:	ff 75 f4             	pushl  -0xc(%ebp)
  801dcd:	50                   	push   %eax
  801dce:	e8 6f ff ff ff       	call   801d42 <vcprintf>
  801dd3:	83 c4 10             	add    $0x10,%esp
  801dd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801dd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ddc:	c9                   	leave  
  801ddd:	c3                   	ret    

00801dde <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801dde:	55                   	push   %ebp
  801ddf:	89 e5                	mov    %esp,%ebp
  801de1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801de4:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801deb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dee:	c1 e0 08             	shl    $0x8,%eax
  801df1:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801df6:	8d 45 0c             	lea    0xc(%ebp),%eax
  801df9:	83 c0 04             	add    $0x4,%eax
  801dfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801dff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e02:	83 ec 08             	sub    $0x8,%esp
  801e05:	ff 75 f4             	pushl  -0xc(%ebp)
  801e08:	50                   	push   %eax
  801e09:	e8 34 ff ff ff       	call   801d42 <vcprintf>
  801e0e:	83 c4 10             	add    $0x10,%esp
  801e11:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e14:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801e1b:	07 00 00 

	return cnt;
  801e1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e21:	c9                   	leave  
  801e22:	c3                   	ret    

00801e23 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e23:	55                   	push   %ebp
  801e24:	89 e5                	mov    %esp,%ebp
  801e26:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e29:	e8 b0 16 00 00       	call   8034de <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e2e:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e31:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e34:	8b 45 08             	mov    0x8(%ebp),%eax
  801e37:	83 ec 08             	sub    $0x8,%esp
  801e3a:	ff 75 f4             	pushl  -0xc(%ebp)
  801e3d:	50                   	push   %eax
  801e3e:	e8 ff fe ff ff       	call   801d42 <vcprintf>
  801e43:	83 c4 10             	add    $0x10,%esp
  801e46:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e49:	e8 aa 16 00 00       	call   8034f8 <sys_unlock_cons>
	return cnt;
  801e4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e51:	c9                   	leave  
  801e52:	c3                   	ret    

00801e53 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e53:	55                   	push   %ebp
  801e54:	89 e5                	mov    %esp,%ebp
  801e56:	53                   	push   %ebx
  801e57:	83 ec 14             	sub    $0x14,%esp
  801e5a:	8b 45 10             	mov    0x10(%ebp),%eax
  801e5d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e60:	8b 45 14             	mov    0x14(%ebp),%eax
  801e63:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e66:	8b 45 18             	mov    0x18(%ebp),%eax
  801e69:	ba 00 00 00 00       	mov    $0x0,%edx
  801e6e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e71:	77 55                	ja     801ec8 <printnum+0x75>
  801e73:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e76:	72 05                	jb     801e7d <printnum+0x2a>
  801e78:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e7b:	77 4b                	ja     801ec8 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e7d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801e80:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801e83:	8b 45 18             	mov    0x18(%ebp),%eax
  801e86:	ba 00 00 00 00       	mov    $0x0,%edx
  801e8b:	52                   	push   %edx
  801e8c:	50                   	push   %eax
  801e8d:	ff 75 f4             	pushl  -0xc(%ebp)
  801e90:	ff 75 f0             	pushl  -0x10(%ebp)
  801e93:	e8 f8 22 00 00       	call   804190 <__udivdi3>
  801e98:	83 c4 10             	add    $0x10,%esp
  801e9b:	83 ec 04             	sub    $0x4,%esp
  801e9e:	ff 75 20             	pushl  0x20(%ebp)
  801ea1:	53                   	push   %ebx
  801ea2:	ff 75 18             	pushl  0x18(%ebp)
  801ea5:	52                   	push   %edx
  801ea6:	50                   	push   %eax
  801ea7:	ff 75 0c             	pushl  0xc(%ebp)
  801eaa:	ff 75 08             	pushl  0x8(%ebp)
  801ead:	e8 a1 ff ff ff       	call   801e53 <printnum>
  801eb2:	83 c4 20             	add    $0x20,%esp
  801eb5:	eb 1a                	jmp    801ed1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801eb7:	83 ec 08             	sub    $0x8,%esp
  801eba:	ff 75 0c             	pushl  0xc(%ebp)
  801ebd:	ff 75 20             	pushl  0x20(%ebp)
  801ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec3:	ff d0                	call   *%eax
  801ec5:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ec8:	ff 4d 1c             	decl   0x1c(%ebp)
  801ecb:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801ecf:	7f e6                	jg     801eb7 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801ed1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ed4:	bb 00 00 00 00       	mov    $0x0,%ebx
  801ed9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801edc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801edf:	53                   	push   %ebx
  801ee0:	51                   	push   %ecx
  801ee1:	52                   	push   %edx
  801ee2:	50                   	push   %eax
  801ee3:	e8 b8 23 00 00       	call   8042a0 <__umoddi3>
  801ee8:	83 c4 10             	add    $0x10,%esp
  801eeb:	05 54 52 80 00       	add    $0x805254,%eax
  801ef0:	8a 00                	mov    (%eax),%al
  801ef2:	0f be c0             	movsbl %al,%eax
  801ef5:	83 ec 08             	sub    $0x8,%esp
  801ef8:	ff 75 0c             	pushl  0xc(%ebp)
  801efb:	50                   	push   %eax
  801efc:	8b 45 08             	mov    0x8(%ebp),%eax
  801eff:	ff d0                	call   *%eax
  801f01:	83 c4 10             	add    $0x10,%esp
}
  801f04:	90                   	nop
  801f05:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f08:	c9                   	leave  
  801f09:	c3                   	ret    

00801f0a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f0a:	55                   	push   %ebp
  801f0b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f0d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f11:	7e 1c                	jle    801f2f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f13:	8b 45 08             	mov    0x8(%ebp),%eax
  801f16:	8b 00                	mov    (%eax),%eax
  801f18:	8d 50 08             	lea    0x8(%eax),%edx
  801f1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1e:	89 10                	mov    %edx,(%eax)
  801f20:	8b 45 08             	mov    0x8(%ebp),%eax
  801f23:	8b 00                	mov    (%eax),%eax
  801f25:	83 e8 08             	sub    $0x8,%eax
  801f28:	8b 50 04             	mov    0x4(%eax),%edx
  801f2b:	8b 00                	mov    (%eax),%eax
  801f2d:	eb 40                	jmp    801f6f <getuint+0x65>
	else if (lflag)
  801f2f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f33:	74 1e                	je     801f53 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f35:	8b 45 08             	mov    0x8(%ebp),%eax
  801f38:	8b 00                	mov    (%eax),%eax
  801f3a:	8d 50 04             	lea    0x4(%eax),%edx
  801f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f40:	89 10                	mov    %edx,(%eax)
  801f42:	8b 45 08             	mov    0x8(%ebp),%eax
  801f45:	8b 00                	mov    (%eax),%eax
  801f47:	83 e8 04             	sub    $0x4,%eax
  801f4a:	8b 00                	mov    (%eax),%eax
  801f4c:	ba 00 00 00 00       	mov    $0x0,%edx
  801f51:	eb 1c                	jmp    801f6f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f53:	8b 45 08             	mov    0x8(%ebp),%eax
  801f56:	8b 00                	mov    (%eax),%eax
  801f58:	8d 50 04             	lea    0x4(%eax),%edx
  801f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5e:	89 10                	mov    %edx,(%eax)
  801f60:	8b 45 08             	mov    0x8(%ebp),%eax
  801f63:	8b 00                	mov    (%eax),%eax
  801f65:	83 e8 04             	sub    $0x4,%eax
  801f68:	8b 00                	mov    (%eax),%eax
  801f6a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f6f:	5d                   	pop    %ebp
  801f70:	c3                   	ret    

00801f71 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f71:	55                   	push   %ebp
  801f72:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f74:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f78:	7e 1c                	jle    801f96 <getint+0x25>
		return va_arg(*ap, long long);
  801f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7d:	8b 00                	mov    (%eax),%eax
  801f7f:	8d 50 08             	lea    0x8(%eax),%edx
  801f82:	8b 45 08             	mov    0x8(%ebp),%eax
  801f85:	89 10                	mov    %edx,(%eax)
  801f87:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8a:	8b 00                	mov    (%eax),%eax
  801f8c:	83 e8 08             	sub    $0x8,%eax
  801f8f:	8b 50 04             	mov    0x4(%eax),%edx
  801f92:	8b 00                	mov    (%eax),%eax
  801f94:	eb 38                	jmp    801fce <getint+0x5d>
	else if (lflag)
  801f96:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f9a:	74 1a                	je     801fb6 <getint+0x45>
		return va_arg(*ap, long);
  801f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9f:	8b 00                	mov    (%eax),%eax
  801fa1:	8d 50 04             	lea    0x4(%eax),%edx
  801fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa7:	89 10                	mov    %edx,(%eax)
  801fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fac:	8b 00                	mov    (%eax),%eax
  801fae:	83 e8 04             	sub    $0x4,%eax
  801fb1:	8b 00                	mov    (%eax),%eax
  801fb3:	99                   	cltd   
  801fb4:	eb 18                	jmp    801fce <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb9:	8b 00                	mov    (%eax),%eax
  801fbb:	8d 50 04             	lea    0x4(%eax),%edx
  801fbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc1:	89 10                	mov    %edx,(%eax)
  801fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc6:	8b 00                	mov    (%eax),%eax
  801fc8:	83 e8 04             	sub    $0x4,%eax
  801fcb:	8b 00                	mov    (%eax),%eax
  801fcd:	99                   	cltd   
}
  801fce:	5d                   	pop    %ebp
  801fcf:	c3                   	ret    

00801fd0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801fd0:	55                   	push   %ebp
  801fd1:	89 e5                	mov    %esp,%ebp
  801fd3:	56                   	push   %esi
  801fd4:	53                   	push   %ebx
  801fd5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801fd8:	eb 17                	jmp    801ff1 <vprintfmt+0x21>
			if (ch == '\0')
  801fda:	85 db                	test   %ebx,%ebx
  801fdc:	0f 84 c1 03 00 00    	je     8023a3 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801fe2:	83 ec 08             	sub    $0x8,%esp
  801fe5:	ff 75 0c             	pushl  0xc(%ebp)
  801fe8:	53                   	push   %ebx
  801fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fec:	ff d0                	call   *%eax
  801fee:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff1:	8b 45 10             	mov    0x10(%ebp),%eax
  801ff4:	8d 50 01             	lea    0x1(%eax),%edx
  801ff7:	89 55 10             	mov    %edx,0x10(%ebp)
  801ffa:	8a 00                	mov    (%eax),%al
  801ffc:	0f b6 d8             	movzbl %al,%ebx
  801fff:	83 fb 25             	cmp    $0x25,%ebx
  802002:	75 d6                	jne    801fda <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802004:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802008:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80200f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802016:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80201d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802024:	8b 45 10             	mov    0x10(%ebp),%eax
  802027:	8d 50 01             	lea    0x1(%eax),%edx
  80202a:	89 55 10             	mov    %edx,0x10(%ebp)
  80202d:	8a 00                	mov    (%eax),%al
  80202f:	0f b6 d8             	movzbl %al,%ebx
  802032:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802035:	83 f8 5b             	cmp    $0x5b,%eax
  802038:	0f 87 3d 03 00 00    	ja     80237b <vprintfmt+0x3ab>
  80203e:	8b 04 85 78 52 80 00 	mov    0x805278(,%eax,4),%eax
  802045:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802047:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80204b:	eb d7                	jmp    802024 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80204d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802051:	eb d1                	jmp    802024 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802053:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80205a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80205d:	89 d0                	mov    %edx,%eax
  80205f:	c1 e0 02             	shl    $0x2,%eax
  802062:	01 d0                	add    %edx,%eax
  802064:	01 c0                	add    %eax,%eax
  802066:	01 d8                	add    %ebx,%eax
  802068:	83 e8 30             	sub    $0x30,%eax
  80206b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80206e:	8b 45 10             	mov    0x10(%ebp),%eax
  802071:	8a 00                	mov    (%eax),%al
  802073:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802076:	83 fb 2f             	cmp    $0x2f,%ebx
  802079:	7e 3e                	jle    8020b9 <vprintfmt+0xe9>
  80207b:	83 fb 39             	cmp    $0x39,%ebx
  80207e:	7f 39                	jg     8020b9 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802080:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802083:	eb d5                	jmp    80205a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802085:	8b 45 14             	mov    0x14(%ebp),%eax
  802088:	83 c0 04             	add    $0x4,%eax
  80208b:	89 45 14             	mov    %eax,0x14(%ebp)
  80208e:	8b 45 14             	mov    0x14(%ebp),%eax
  802091:	83 e8 04             	sub    $0x4,%eax
  802094:	8b 00                	mov    (%eax),%eax
  802096:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802099:	eb 1f                	jmp    8020ba <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80209b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80209f:	79 83                	jns    802024 <vprintfmt+0x54>
				width = 0;
  8020a1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020a8:	e9 77 ff ff ff       	jmp    802024 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020ad:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020b4:	e9 6b ff ff ff       	jmp    802024 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020b9:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020be:	0f 89 60 ff ff ff    	jns    802024 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020ca:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020d1:	e9 4e ff ff ff       	jmp    802024 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020d6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020d9:	e9 46 ff ff ff       	jmp    802024 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020de:	8b 45 14             	mov    0x14(%ebp),%eax
  8020e1:	83 c0 04             	add    $0x4,%eax
  8020e4:	89 45 14             	mov    %eax,0x14(%ebp)
  8020e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ea:	83 e8 04             	sub    $0x4,%eax
  8020ed:	8b 00                	mov    (%eax),%eax
  8020ef:	83 ec 08             	sub    $0x8,%esp
  8020f2:	ff 75 0c             	pushl  0xc(%ebp)
  8020f5:	50                   	push   %eax
  8020f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f9:	ff d0                	call   *%eax
  8020fb:	83 c4 10             	add    $0x10,%esp
			break;
  8020fe:	e9 9b 02 00 00       	jmp    80239e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802103:	8b 45 14             	mov    0x14(%ebp),%eax
  802106:	83 c0 04             	add    $0x4,%eax
  802109:	89 45 14             	mov    %eax,0x14(%ebp)
  80210c:	8b 45 14             	mov    0x14(%ebp),%eax
  80210f:	83 e8 04             	sub    $0x4,%eax
  802112:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802114:	85 db                	test   %ebx,%ebx
  802116:	79 02                	jns    80211a <vprintfmt+0x14a>
				err = -err;
  802118:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80211a:	83 fb 64             	cmp    $0x64,%ebx
  80211d:	7f 0b                	jg     80212a <vprintfmt+0x15a>
  80211f:	8b 34 9d c0 50 80 00 	mov    0x8050c0(,%ebx,4),%esi
  802126:	85 f6                	test   %esi,%esi
  802128:	75 19                	jne    802143 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80212a:	53                   	push   %ebx
  80212b:	68 65 52 80 00       	push   $0x805265
  802130:	ff 75 0c             	pushl  0xc(%ebp)
  802133:	ff 75 08             	pushl  0x8(%ebp)
  802136:	e8 70 02 00 00       	call   8023ab <printfmt>
  80213b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80213e:	e9 5b 02 00 00       	jmp    80239e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802143:	56                   	push   %esi
  802144:	68 6e 52 80 00       	push   $0x80526e
  802149:	ff 75 0c             	pushl  0xc(%ebp)
  80214c:	ff 75 08             	pushl  0x8(%ebp)
  80214f:	e8 57 02 00 00       	call   8023ab <printfmt>
  802154:	83 c4 10             	add    $0x10,%esp
			break;
  802157:	e9 42 02 00 00       	jmp    80239e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80215c:	8b 45 14             	mov    0x14(%ebp),%eax
  80215f:	83 c0 04             	add    $0x4,%eax
  802162:	89 45 14             	mov    %eax,0x14(%ebp)
  802165:	8b 45 14             	mov    0x14(%ebp),%eax
  802168:	83 e8 04             	sub    $0x4,%eax
  80216b:	8b 30                	mov    (%eax),%esi
  80216d:	85 f6                	test   %esi,%esi
  80216f:	75 05                	jne    802176 <vprintfmt+0x1a6>
				p = "(null)";
  802171:	be 71 52 80 00       	mov    $0x805271,%esi
			if (width > 0 && padc != '-')
  802176:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80217a:	7e 6d                	jle    8021e9 <vprintfmt+0x219>
  80217c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802180:	74 67                	je     8021e9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802182:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802185:	83 ec 08             	sub    $0x8,%esp
  802188:	50                   	push   %eax
  802189:	56                   	push   %esi
  80218a:	e8 1e 03 00 00       	call   8024ad <strnlen>
  80218f:	83 c4 10             	add    $0x10,%esp
  802192:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802195:	eb 16                	jmp    8021ad <vprintfmt+0x1dd>
					putch(padc, putdat);
  802197:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80219b:	83 ec 08             	sub    $0x8,%esp
  80219e:	ff 75 0c             	pushl  0xc(%ebp)
  8021a1:	50                   	push   %eax
  8021a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a5:	ff d0                	call   *%eax
  8021a7:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021aa:	ff 4d e4             	decl   -0x1c(%ebp)
  8021ad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021b1:	7f e4                	jg     802197 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021b3:	eb 34                	jmp    8021e9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021b5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021b9:	74 1c                	je     8021d7 <vprintfmt+0x207>
  8021bb:	83 fb 1f             	cmp    $0x1f,%ebx
  8021be:	7e 05                	jle    8021c5 <vprintfmt+0x1f5>
  8021c0:	83 fb 7e             	cmp    $0x7e,%ebx
  8021c3:	7e 12                	jle    8021d7 <vprintfmt+0x207>
					putch('?', putdat);
  8021c5:	83 ec 08             	sub    $0x8,%esp
  8021c8:	ff 75 0c             	pushl  0xc(%ebp)
  8021cb:	6a 3f                	push   $0x3f
  8021cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d0:	ff d0                	call   *%eax
  8021d2:	83 c4 10             	add    $0x10,%esp
  8021d5:	eb 0f                	jmp    8021e6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021d7:	83 ec 08             	sub    $0x8,%esp
  8021da:	ff 75 0c             	pushl  0xc(%ebp)
  8021dd:	53                   	push   %ebx
  8021de:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e1:	ff d0                	call   *%eax
  8021e3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021e6:	ff 4d e4             	decl   -0x1c(%ebp)
  8021e9:	89 f0                	mov    %esi,%eax
  8021eb:	8d 70 01             	lea    0x1(%eax),%esi
  8021ee:	8a 00                	mov    (%eax),%al
  8021f0:	0f be d8             	movsbl %al,%ebx
  8021f3:	85 db                	test   %ebx,%ebx
  8021f5:	74 24                	je     80221b <vprintfmt+0x24b>
  8021f7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8021fb:	78 b8                	js     8021b5 <vprintfmt+0x1e5>
  8021fd:	ff 4d e0             	decl   -0x20(%ebp)
  802200:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802204:	79 af                	jns    8021b5 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802206:	eb 13                	jmp    80221b <vprintfmt+0x24b>
				putch(' ', putdat);
  802208:	83 ec 08             	sub    $0x8,%esp
  80220b:	ff 75 0c             	pushl  0xc(%ebp)
  80220e:	6a 20                	push   $0x20
  802210:	8b 45 08             	mov    0x8(%ebp),%eax
  802213:	ff d0                	call   *%eax
  802215:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802218:	ff 4d e4             	decl   -0x1c(%ebp)
  80221b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80221f:	7f e7                	jg     802208 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802221:	e9 78 01 00 00       	jmp    80239e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802226:	83 ec 08             	sub    $0x8,%esp
  802229:	ff 75 e8             	pushl  -0x18(%ebp)
  80222c:	8d 45 14             	lea    0x14(%ebp),%eax
  80222f:	50                   	push   %eax
  802230:	e8 3c fd ff ff       	call   801f71 <getint>
  802235:	83 c4 10             	add    $0x10,%esp
  802238:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80223b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80223e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802241:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802244:	85 d2                	test   %edx,%edx
  802246:	79 23                	jns    80226b <vprintfmt+0x29b>
				putch('-', putdat);
  802248:	83 ec 08             	sub    $0x8,%esp
  80224b:	ff 75 0c             	pushl  0xc(%ebp)
  80224e:	6a 2d                	push   $0x2d
  802250:	8b 45 08             	mov    0x8(%ebp),%eax
  802253:	ff d0                	call   *%eax
  802255:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802258:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80225e:	f7 d8                	neg    %eax
  802260:	83 d2 00             	adc    $0x0,%edx
  802263:	f7 da                	neg    %edx
  802265:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802268:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80226b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802272:	e9 bc 00 00 00       	jmp    802333 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802277:	83 ec 08             	sub    $0x8,%esp
  80227a:	ff 75 e8             	pushl  -0x18(%ebp)
  80227d:	8d 45 14             	lea    0x14(%ebp),%eax
  802280:	50                   	push   %eax
  802281:	e8 84 fc ff ff       	call   801f0a <getuint>
  802286:	83 c4 10             	add    $0x10,%esp
  802289:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80228c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80228f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802296:	e9 98 00 00 00       	jmp    802333 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80229b:	83 ec 08             	sub    $0x8,%esp
  80229e:	ff 75 0c             	pushl  0xc(%ebp)
  8022a1:	6a 58                	push   $0x58
  8022a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a6:	ff d0                	call   *%eax
  8022a8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022ab:	83 ec 08             	sub    $0x8,%esp
  8022ae:	ff 75 0c             	pushl  0xc(%ebp)
  8022b1:	6a 58                	push   $0x58
  8022b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b6:	ff d0                	call   *%eax
  8022b8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022bb:	83 ec 08             	sub    $0x8,%esp
  8022be:	ff 75 0c             	pushl  0xc(%ebp)
  8022c1:	6a 58                	push   $0x58
  8022c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c6:	ff d0                	call   *%eax
  8022c8:	83 c4 10             	add    $0x10,%esp
			break;
  8022cb:	e9 ce 00 00 00       	jmp    80239e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022d0:	83 ec 08             	sub    $0x8,%esp
  8022d3:	ff 75 0c             	pushl  0xc(%ebp)
  8022d6:	6a 30                	push   $0x30
  8022d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022db:	ff d0                	call   *%eax
  8022dd:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8022e0:	83 ec 08             	sub    $0x8,%esp
  8022e3:	ff 75 0c             	pushl  0xc(%ebp)
  8022e6:	6a 78                	push   $0x78
  8022e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022eb:	ff d0                	call   *%eax
  8022ed:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8022f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f3:	83 c0 04             	add    $0x4,%eax
  8022f6:	89 45 14             	mov    %eax,0x14(%ebp)
  8022f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8022fc:	83 e8 04             	sub    $0x4,%eax
  8022ff:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802301:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802304:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80230b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802312:	eb 1f                	jmp    802333 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802314:	83 ec 08             	sub    $0x8,%esp
  802317:	ff 75 e8             	pushl  -0x18(%ebp)
  80231a:	8d 45 14             	lea    0x14(%ebp),%eax
  80231d:	50                   	push   %eax
  80231e:	e8 e7 fb ff ff       	call   801f0a <getuint>
  802323:	83 c4 10             	add    $0x10,%esp
  802326:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802329:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80232c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802333:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802337:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80233a:	83 ec 04             	sub    $0x4,%esp
  80233d:	52                   	push   %edx
  80233e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802341:	50                   	push   %eax
  802342:	ff 75 f4             	pushl  -0xc(%ebp)
  802345:	ff 75 f0             	pushl  -0x10(%ebp)
  802348:	ff 75 0c             	pushl  0xc(%ebp)
  80234b:	ff 75 08             	pushl  0x8(%ebp)
  80234e:	e8 00 fb ff ff       	call   801e53 <printnum>
  802353:	83 c4 20             	add    $0x20,%esp
			break;
  802356:	eb 46                	jmp    80239e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802358:	83 ec 08             	sub    $0x8,%esp
  80235b:	ff 75 0c             	pushl  0xc(%ebp)
  80235e:	53                   	push   %ebx
  80235f:	8b 45 08             	mov    0x8(%ebp),%eax
  802362:	ff d0                	call   *%eax
  802364:	83 c4 10             	add    $0x10,%esp
			break;
  802367:	eb 35                	jmp    80239e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802369:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802370:	eb 2c                	jmp    80239e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802372:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802379:	eb 23                	jmp    80239e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80237b:	83 ec 08             	sub    $0x8,%esp
  80237e:	ff 75 0c             	pushl  0xc(%ebp)
  802381:	6a 25                	push   $0x25
  802383:	8b 45 08             	mov    0x8(%ebp),%eax
  802386:	ff d0                	call   *%eax
  802388:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80238b:	ff 4d 10             	decl   0x10(%ebp)
  80238e:	eb 03                	jmp    802393 <vprintfmt+0x3c3>
  802390:	ff 4d 10             	decl   0x10(%ebp)
  802393:	8b 45 10             	mov    0x10(%ebp),%eax
  802396:	48                   	dec    %eax
  802397:	8a 00                	mov    (%eax),%al
  802399:	3c 25                	cmp    $0x25,%al
  80239b:	75 f3                	jne    802390 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80239d:	90                   	nop
		}
	}
  80239e:	e9 35 fc ff ff       	jmp    801fd8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023a3:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023a4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023a7:	5b                   	pop    %ebx
  8023a8:	5e                   	pop    %esi
  8023a9:	5d                   	pop    %ebp
  8023aa:	c3                   	ret    

008023ab <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023ab:	55                   	push   %ebp
  8023ac:	89 e5                	mov    %esp,%ebp
  8023ae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023b1:	8d 45 10             	lea    0x10(%ebp),%eax
  8023b4:	83 c0 04             	add    $0x4,%eax
  8023b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8023bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8023c0:	50                   	push   %eax
  8023c1:	ff 75 0c             	pushl  0xc(%ebp)
  8023c4:	ff 75 08             	pushl  0x8(%ebp)
  8023c7:	e8 04 fc ff ff       	call   801fd0 <vprintfmt>
  8023cc:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023cf:	90                   	nop
  8023d0:	c9                   	leave  
  8023d1:	c3                   	ret    

008023d2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023d2:	55                   	push   %ebp
  8023d3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023d8:	8b 40 08             	mov    0x8(%eax),%eax
  8023db:	8d 50 01             	lea    0x1(%eax),%edx
  8023de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023e1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8023e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023e7:	8b 10                	mov    (%eax),%edx
  8023e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023ec:	8b 40 04             	mov    0x4(%eax),%eax
  8023ef:	39 c2                	cmp    %eax,%edx
  8023f1:	73 12                	jae    802405 <sprintputch+0x33>
		*b->buf++ = ch;
  8023f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f6:	8b 00                	mov    (%eax),%eax
  8023f8:	8d 48 01             	lea    0x1(%eax),%ecx
  8023fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023fe:	89 0a                	mov    %ecx,(%edx)
  802400:	8b 55 08             	mov    0x8(%ebp),%edx
  802403:	88 10                	mov    %dl,(%eax)
}
  802405:	90                   	nop
  802406:	5d                   	pop    %ebp
  802407:	c3                   	ret    

00802408 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802408:	55                   	push   %ebp
  802409:	89 e5                	mov    %esp,%ebp
  80240b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80240e:	8b 45 08             	mov    0x8(%ebp),%eax
  802411:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802414:	8b 45 0c             	mov    0xc(%ebp),%eax
  802417:	8d 50 ff             	lea    -0x1(%eax),%edx
  80241a:	8b 45 08             	mov    0x8(%ebp),%eax
  80241d:	01 d0                	add    %edx,%eax
  80241f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802422:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802429:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80242d:	74 06                	je     802435 <vsnprintf+0x2d>
  80242f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802433:	7f 07                	jg     80243c <vsnprintf+0x34>
		return -E_INVAL;
  802435:	b8 03 00 00 00       	mov    $0x3,%eax
  80243a:	eb 20                	jmp    80245c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80243c:	ff 75 14             	pushl  0x14(%ebp)
  80243f:	ff 75 10             	pushl  0x10(%ebp)
  802442:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802445:	50                   	push   %eax
  802446:	68 d2 23 80 00       	push   $0x8023d2
  80244b:	e8 80 fb ff ff       	call   801fd0 <vprintfmt>
  802450:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802453:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802456:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802459:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80245c:	c9                   	leave  
  80245d:	c3                   	ret    

0080245e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80245e:	55                   	push   %ebp
  80245f:	89 e5                	mov    %esp,%ebp
  802461:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802464:	8d 45 10             	lea    0x10(%ebp),%eax
  802467:	83 c0 04             	add    $0x4,%eax
  80246a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80246d:	8b 45 10             	mov    0x10(%ebp),%eax
  802470:	ff 75 f4             	pushl  -0xc(%ebp)
  802473:	50                   	push   %eax
  802474:	ff 75 0c             	pushl  0xc(%ebp)
  802477:	ff 75 08             	pushl  0x8(%ebp)
  80247a:	e8 89 ff ff ff       	call   802408 <vsnprintf>
  80247f:	83 c4 10             	add    $0x10,%esp
  802482:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802485:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802488:	c9                   	leave  
  802489:	c3                   	ret    

0080248a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80248a:	55                   	push   %ebp
  80248b:	89 e5                	mov    %esp,%ebp
  80248d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802490:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802497:	eb 06                	jmp    80249f <strlen+0x15>
		n++;
  802499:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80249c:	ff 45 08             	incl   0x8(%ebp)
  80249f:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a2:	8a 00                	mov    (%eax),%al
  8024a4:	84 c0                	test   %al,%al
  8024a6:	75 f1                	jne    802499 <strlen+0xf>
		n++;
	return n;
  8024a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024ab:	c9                   	leave  
  8024ac:	c3                   	ret    

008024ad <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024ad:	55                   	push   %ebp
  8024ae:	89 e5                	mov    %esp,%ebp
  8024b0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024b3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024ba:	eb 09                	jmp    8024c5 <strnlen+0x18>
		n++;
  8024bc:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024bf:	ff 45 08             	incl   0x8(%ebp)
  8024c2:	ff 4d 0c             	decl   0xc(%ebp)
  8024c5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024c9:	74 09                	je     8024d4 <strnlen+0x27>
  8024cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ce:	8a 00                	mov    (%eax),%al
  8024d0:	84 c0                	test   %al,%al
  8024d2:	75 e8                	jne    8024bc <strnlen+0xf>
		n++;
	return n;
  8024d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024d7:	c9                   	leave  
  8024d8:	c3                   	ret    

008024d9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024d9:	55                   	push   %ebp
  8024da:	89 e5                	mov    %esp,%ebp
  8024dc:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024df:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8024e5:	90                   	nop
  8024e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e9:	8d 50 01             	lea    0x1(%eax),%edx
  8024ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8024ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8024f5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8024f8:	8a 12                	mov    (%edx),%dl
  8024fa:	88 10                	mov    %dl,(%eax)
  8024fc:	8a 00                	mov    (%eax),%al
  8024fe:	84 c0                	test   %al,%al
  802500:	75 e4                	jne    8024e6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802502:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802505:	c9                   	leave  
  802506:	c3                   	ret    

00802507 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802507:	55                   	push   %ebp
  802508:	89 e5                	mov    %esp,%ebp
  80250a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80250d:	8b 45 08             	mov    0x8(%ebp),%eax
  802510:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802513:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80251a:	eb 1f                	jmp    80253b <strncpy+0x34>
		*dst++ = *src;
  80251c:	8b 45 08             	mov    0x8(%ebp),%eax
  80251f:	8d 50 01             	lea    0x1(%eax),%edx
  802522:	89 55 08             	mov    %edx,0x8(%ebp)
  802525:	8b 55 0c             	mov    0xc(%ebp),%edx
  802528:	8a 12                	mov    (%edx),%dl
  80252a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80252c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80252f:	8a 00                	mov    (%eax),%al
  802531:	84 c0                	test   %al,%al
  802533:	74 03                	je     802538 <strncpy+0x31>
			src++;
  802535:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802538:	ff 45 fc             	incl   -0x4(%ebp)
  80253b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80253e:	3b 45 10             	cmp    0x10(%ebp),%eax
  802541:	72 d9                	jb     80251c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802543:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802546:	c9                   	leave  
  802547:	c3                   	ret    

00802548 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802548:	55                   	push   %ebp
  802549:	89 e5                	mov    %esp,%ebp
  80254b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80254e:	8b 45 08             	mov    0x8(%ebp),%eax
  802551:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802554:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802558:	74 30                	je     80258a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80255a:	eb 16                	jmp    802572 <strlcpy+0x2a>
			*dst++ = *src++;
  80255c:	8b 45 08             	mov    0x8(%ebp),%eax
  80255f:	8d 50 01             	lea    0x1(%eax),%edx
  802562:	89 55 08             	mov    %edx,0x8(%ebp)
  802565:	8b 55 0c             	mov    0xc(%ebp),%edx
  802568:	8d 4a 01             	lea    0x1(%edx),%ecx
  80256b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80256e:	8a 12                	mov    (%edx),%dl
  802570:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802572:	ff 4d 10             	decl   0x10(%ebp)
  802575:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802579:	74 09                	je     802584 <strlcpy+0x3c>
  80257b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80257e:	8a 00                	mov    (%eax),%al
  802580:	84 c0                	test   %al,%al
  802582:	75 d8                	jne    80255c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802584:	8b 45 08             	mov    0x8(%ebp),%eax
  802587:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80258a:	8b 55 08             	mov    0x8(%ebp),%edx
  80258d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802590:	29 c2                	sub    %eax,%edx
  802592:	89 d0                	mov    %edx,%eax
}
  802594:	c9                   	leave  
  802595:	c3                   	ret    

00802596 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802596:	55                   	push   %ebp
  802597:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802599:	eb 06                	jmp    8025a1 <strcmp+0xb>
		p++, q++;
  80259b:	ff 45 08             	incl   0x8(%ebp)
  80259e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a4:	8a 00                	mov    (%eax),%al
  8025a6:	84 c0                	test   %al,%al
  8025a8:	74 0e                	je     8025b8 <strcmp+0x22>
  8025aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ad:	8a 10                	mov    (%eax),%dl
  8025af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025b2:	8a 00                	mov    (%eax),%al
  8025b4:	38 c2                	cmp    %al,%dl
  8025b6:	74 e3                	je     80259b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bb:	8a 00                	mov    (%eax),%al
  8025bd:	0f b6 d0             	movzbl %al,%edx
  8025c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025c3:	8a 00                	mov    (%eax),%al
  8025c5:	0f b6 c0             	movzbl %al,%eax
  8025c8:	29 c2                	sub    %eax,%edx
  8025ca:	89 d0                	mov    %edx,%eax
}
  8025cc:	5d                   	pop    %ebp
  8025cd:	c3                   	ret    

008025ce <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025ce:	55                   	push   %ebp
  8025cf:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025d1:	eb 09                	jmp    8025dc <strncmp+0xe>
		n--, p++, q++;
  8025d3:	ff 4d 10             	decl   0x10(%ebp)
  8025d6:	ff 45 08             	incl   0x8(%ebp)
  8025d9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025dc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025e0:	74 17                	je     8025f9 <strncmp+0x2b>
  8025e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e5:	8a 00                	mov    (%eax),%al
  8025e7:	84 c0                	test   %al,%al
  8025e9:	74 0e                	je     8025f9 <strncmp+0x2b>
  8025eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ee:	8a 10                	mov    (%eax),%dl
  8025f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f3:	8a 00                	mov    (%eax),%al
  8025f5:	38 c2                	cmp    %al,%dl
  8025f7:	74 da                	je     8025d3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8025f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025fd:	75 07                	jne    802606 <strncmp+0x38>
		return 0;
  8025ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802604:	eb 14                	jmp    80261a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802606:	8b 45 08             	mov    0x8(%ebp),%eax
  802609:	8a 00                	mov    (%eax),%al
  80260b:	0f b6 d0             	movzbl %al,%edx
  80260e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802611:	8a 00                	mov    (%eax),%al
  802613:	0f b6 c0             	movzbl %al,%eax
  802616:	29 c2                	sub    %eax,%edx
  802618:	89 d0                	mov    %edx,%eax
}
  80261a:	5d                   	pop    %ebp
  80261b:	c3                   	ret    

0080261c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80261c:	55                   	push   %ebp
  80261d:	89 e5                	mov    %esp,%ebp
  80261f:	83 ec 04             	sub    $0x4,%esp
  802622:	8b 45 0c             	mov    0xc(%ebp),%eax
  802625:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802628:	eb 12                	jmp    80263c <strchr+0x20>
		if (*s == c)
  80262a:	8b 45 08             	mov    0x8(%ebp),%eax
  80262d:	8a 00                	mov    (%eax),%al
  80262f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802632:	75 05                	jne    802639 <strchr+0x1d>
			return (char *) s;
  802634:	8b 45 08             	mov    0x8(%ebp),%eax
  802637:	eb 11                	jmp    80264a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802639:	ff 45 08             	incl   0x8(%ebp)
  80263c:	8b 45 08             	mov    0x8(%ebp),%eax
  80263f:	8a 00                	mov    (%eax),%al
  802641:	84 c0                	test   %al,%al
  802643:	75 e5                	jne    80262a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802645:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80264a:	c9                   	leave  
  80264b:	c3                   	ret    

0080264c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80264c:	55                   	push   %ebp
  80264d:	89 e5                	mov    %esp,%ebp
  80264f:	83 ec 04             	sub    $0x4,%esp
  802652:	8b 45 0c             	mov    0xc(%ebp),%eax
  802655:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802658:	eb 0d                	jmp    802667 <strfind+0x1b>
		if (*s == c)
  80265a:	8b 45 08             	mov    0x8(%ebp),%eax
  80265d:	8a 00                	mov    (%eax),%al
  80265f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802662:	74 0e                	je     802672 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802664:	ff 45 08             	incl   0x8(%ebp)
  802667:	8b 45 08             	mov    0x8(%ebp),%eax
  80266a:	8a 00                	mov    (%eax),%al
  80266c:	84 c0                	test   %al,%al
  80266e:	75 ea                	jne    80265a <strfind+0xe>
  802670:	eb 01                	jmp    802673 <strfind+0x27>
		if (*s == c)
			break;
  802672:	90                   	nop
	return (char *) s;
  802673:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802676:	c9                   	leave  
  802677:	c3                   	ret    

00802678 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802678:	55                   	push   %ebp
  802679:	89 e5                	mov    %esp,%ebp
  80267b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80267e:	8b 45 08             	mov    0x8(%ebp),%eax
  802681:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802684:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802688:	76 63                	jbe    8026ed <memset+0x75>
		uint64 data_block = c;
  80268a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80268d:	99                   	cltd   
  80268e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802691:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802694:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802697:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80269a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80269e:	c1 e0 08             	shl    $0x8,%eax
  8026a1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026a4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ad:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026b1:	c1 e0 10             	shl    $0x10,%eax
  8026b4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026b7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026c0:	89 c2                	mov    %eax,%edx
  8026c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8026c7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026ca:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026cd:	eb 18                	jmp    8026e7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026cf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026d2:	8d 41 08             	lea    0x8(%ecx),%eax
  8026d5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026de:	89 01                	mov    %eax,(%ecx)
  8026e0:	89 51 04             	mov    %edx,0x4(%ecx)
  8026e3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8026e7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026eb:	77 e2                	ja     8026cf <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8026ed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026f1:	74 23                	je     802716 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8026f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026f6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8026f9:	eb 0e                	jmp    802709 <memset+0x91>
			*p8++ = (uint8)c;
  8026fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8026fe:	8d 50 01             	lea    0x1(%eax),%edx
  802701:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802704:	8b 55 0c             	mov    0xc(%ebp),%edx
  802707:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802709:	8b 45 10             	mov    0x10(%ebp),%eax
  80270c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80270f:	89 55 10             	mov    %edx,0x10(%ebp)
  802712:	85 c0                	test   %eax,%eax
  802714:	75 e5                	jne    8026fb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802716:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802719:	c9                   	leave  
  80271a:	c3                   	ret    

0080271b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80271b:	55                   	push   %ebp
  80271c:	89 e5                	mov    %esp,%ebp
  80271e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802721:	8b 45 0c             	mov    0xc(%ebp),%eax
  802724:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802727:	8b 45 08             	mov    0x8(%ebp),%eax
  80272a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80272d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802731:	76 24                	jbe    802757 <memcpy+0x3c>
		while(n >= 8){
  802733:	eb 1c                	jmp    802751 <memcpy+0x36>
			*d64 = *s64;
  802735:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802738:	8b 50 04             	mov    0x4(%eax),%edx
  80273b:	8b 00                	mov    (%eax),%eax
  80273d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802740:	89 01                	mov    %eax,(%ecx)
  802742:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802745:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802749:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80274d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802751:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802755:	77 de                	ja     802735 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802757:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80275b:	74 31                	je     80278e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80275d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802760:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802763:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802766:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802769:	eb 16                	jmp    802781 <memcpy+0x66>
			*d8++ = *s8++;
  80276b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80276e:	8d 50 01             	lea    0x1(%eax),%edx
  802771:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802774:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802777:	8d 4a 01             	lea    0x1(%edx),%ecx
  80277a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80277d:	8a 12                	mov    (%edx),%dl
  80277f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802781:	8b 45 10             	mov    0x10(%ebp),%eax
  802784:	8d 50 ff             	lea    -0x1(%eax),%edx
  802787:	89 55 10             	mov    %edx,0x10(%ebp)
  80278a:	85 c0                	test   %eax,%eax
  80278c:	75 dd                	jne    80276b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80278e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802791:	c9                   	leave  
  802792:	c3                   	ret    

00802793 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802793:	55                   	push   %ebp
  802794:	89 e5                	mov    %esp,%ebp
  802796:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802799:	8b 45 0c             	mov    0xc(%ebp),%eax
  80279c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80279f:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027a8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027ab:	73 50                	jae    8027fd <memmove+0x6a>
  8027ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027b3:	01 d0                	add    %edx,%eax
  8027b5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027b8:	76 43                	jbe    8027fd <memmove+0x6a>
		s += n;
  8027ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8027bd:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c3:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027c6:	eb 10                	jmp    8027d8 <memmove+0x45>
			*--d = *--s;
  8027c8:	ff 4d f8             	decl   -0x8(%ebp)
  8027cb:	ff 4d fc             	decl   -0x4(%ebp)
  8027ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d1:	8a 10                	mov    (%eax),%dl
  8027d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027d6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027de:	89 55 10             	mov    %edx,0x10(%ebp)
  8027e1:	85 c0                	test   %eax,%eax
  8027e3:	75 e3                	jne    8027c8 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8027e5:	eb 23                	jmp    80280a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8027e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027ea:	8d 50 01             	lea    0x1(%eax),%edx
  8027ed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027f0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027f3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027f6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8027f9:	8a 12                	mov    (%edx),%dl
  8027fb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8027fd:	8b 45 10             	mov    0x10(%ebp),%eax
  802800:	8d 50 ff             	lea    -0x1(%eax),%edx
  802803:	89 55 10             	mov    %edx,0x10(%ebp)
  802806:	85 c0                	test   %eax,%eax
  802808:	75 dd                	jne    8027e7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80280a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80280d:	c9                   	leave  
  80280e:	c3                   	ret    

0080280f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80280f:	55                   	push   %ebp
  802810:	89 e5                	mov    %esp,%ebp
  802812:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802815:	8b 45 08             	mov    0x8(%ebp),%eax
  802818:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80281b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80281e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802821:	eb 2a                	jmp    80284d <memcmp+0x3e>
		if (*s1 != *s2)
  802823:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802826:	8a 10                	mov    (%eax),%dl
  802828:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80282b:	8a 00                	mov    (%eax),%al
  80282d:	38 c2                	cmp    %al,%dl
  80282f:	74 16                	je     802847 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802831:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802834:	8a 00                	mov    (%eax),%al
  802836:	0f b6 d0             	movzbl %al,%edx
  802839:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80283c:	8a 00                	mov    (%eax),%al
  80283e:	0f b6 c0             	movzbl %al,%eax
  802841:	29 c2                	sub    %eax,%edx
  802843:	89 d0                	mov    %edx,%eax
  802845:	eb 18                	jmp    80285f <memcmp+0x50>
		s1++, s2++;
  802847:	ff 45 fc             	incl   -0x4(%ebp)
  80284a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80284d:	8b 45 10             	mov    0x10(%ebp),%eax
  802850:	8d 50 ff             	lea    -0x1(%eax),%edx
  802853:	89 55 10             	mov    %edx,0x10(%ebp)
  802856:	85 c0                	test   %eax,%eax
  802858:	75 c9                	jne    802823 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80285a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80285f:	c9                   	leave  
  802860:	c3                   	ret    

00802861 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802861:	55                   	push   %ebp
  802862:	89 e5                	mov    %esp,%ebp
  802864:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802867:	8b 55 08             	mov    0x8(%ebp),%edx
  80286a:	8b 45 10             	mov    0x10(%ebp),%eax
  80286d:	01 d0                	add    %edx,%eax
  80286f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802872:	eb 15                	jmp    802889 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802874:	8b 45 08             	mov    0x8(%ebp),%eax
  802877:	8a 00                	mov    (%eax),%al
  802879:	0f b6 d0             	movzbl %al,%edx
  80287c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80287f:	0f b6 c0             	movzbl %al,%eax
  802882:	39 c2                	cmp    %eax,%edx
  802884:	74 0d                	je     802893 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802886:	ff 45 08             	incl   0x8(%ebp)
  802889:	8b 45 08             	mov    0x8(%ebp),%eax
  80288c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80288f:	72 e3                	jb     802874 <memfind+0x13>
  802891:	eb 01                	jmp    802894 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802893:	90                   	nop
	return (void *) s;
  802894:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802897:	c9                   	leave  
  802898:	c3                   	ret    

00802899 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802899:	55                   	push   %ebp
  80289a:	89 e5                	mov    %esp,%ebp
  80289c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80289f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028a6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028ad:	eb 03                	jmp    8028b2 <strtol+0x19>
		s++;
  8028af:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b5:	8a 00                	mov    (%eax),%al
  8028b7:	3c 20                	cmp    $0x20,%al
  8028b9:	74 f4                	je     8028af <strtol+0x16>
  8028bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8028be:	8a 00                	mov    (%eax),%al
  8028c0:	3c 09                	cmp    $0x9,%al
  8028c2:	74 eb                	je     8028af <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c7:	8a 00                	mov    (%eax),%al
  8028c9:	3c 2b                	cmp    $0x2b,%al
  8028cb:	75 05                	jne    8028d2 <strtol+0x39>
		s++;
  8028cd:	ff 45 08             	incl   0x8(%ebp)
  8028d0:	eb 13                	jmp    8028e5 <strtol+0x4c>
	else if (*s == '-')
  8028d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d5:	8a 00                	mov    (%eax),%al
  8028d7:	3c 2d                	cmp    $0x2d,%al
  8028d9:	75 0a                	jne    8028e5 <strtol+0x4c>
		s++, neg = 1;
  8028db:	ff 45 08             	incl   0x8(%ebp)
  8028de:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8028e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028e9:	74 06                	je     8028f1 <strtol+0x58>
  8028eb:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8028ef:	75 20                	jne    802911 <strtol+0x78>
  8028f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f4:	8a 00                	mov    (%eax),%al
  8028f6:	3c 30                	cmp    $0x30,%al
  8028f8:	75 17                	jne    802911 <strtol+0x78>
  8028fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8028fd:	40                   	inc    %eax
  8028fe:	8a 00                	mov    (%eax),%al
  802900:	3c 78                	cmp    $0x78,%al
  802902:	75 0d                	jne    802911 <strtol+0x78>
		s += 2, base = 16;
  802904:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802908:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80290f:	eb 28                	jmp    802939 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802911:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802915:	75 15                	jne    80292c <strtol+0x93>
  802917:	8b 45 08             	mov    0x8(%ebp),%eax
  80291a:	8a 00                	mov    (%eax),%al
  80291c:	3c 30                	cmp    $0x30,%al
  80291e:	75 0c                	jne    80292c <strtol+0x93>
		s++, base = 8;
  802920:	ff 45 08             	incl   0x8(%ebp)
  802923:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80292a:	eb 0d                	jmp    802939 <strtol+0xa0>
	else if (base == 0)
  80292c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802930:	75 07                	jne    802939 <strtol+0xa0>
		base = 10;
  802932:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802939:	8b 45 08             	mov    0x8(%ebp),%eax
  80293c:	8a 00                	mov    (%eax),%al
  80293e:	3c 2f                	cmp    $0x2f,%al
  802940:	7e 19                	jle    80295b <strtol+0xc2>
  802942:	8b 45 08             	mov    0x8(%ebp),%eax
  802945:	8a 00                	mov    (%eax),%al
  802947:	3c 39                	cmp    $0x39,%al
  802949:	7f 10                	jg     80295b <strtol+0xc2>
			dig = *s - '0';
  80294b:	8b 45 08             	mov    0x8(%ebp),%eax
  80294e:	8a 00                	mov    (%eax),%al
  802950:	0f be c0             	movsbl %al,%eax
  802953:	83 e8 30             	sub    $0x30,%eax
  802956:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802959:	eb 42                	jmp    80299d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80295b:	8b 45 08             	mov    0x8(%ebp),%eax
  80295e:	8a 00                	mov    (%eax),%al
  802960:	3c 60                	cmp    $0x60,%al
  802962:	7e 19                	jle    80297d <strtol+0xe4>
  802964:	8b 45 08             	mov    0x8(%ebp),%eax
  802967:	8a 00                	mov    (%eax),%al
  802969:	3c 7a                	cmp    $0x7a,%al
  80296b:	7f 10                	jg     80297d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80296d:	8b 45 08             	mov    0x8(%ebp),%eax
  802970:	8a 00                	mov    (%eax),%al
  802972:	0f be c0             	movsbl %al,%eax
  802975:	83 e8 57             	sub    $0x57,%eax
  802978:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80297b:	eb 20                	jmp    80299d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80297d:	8b 45 08             	mov    0x8(%ebp),%eax
  802980:	8a 00                	mov    (%eax),%al
  802982:	3c 40                	cmp    $0x40,%al
  802984:	7e 39                	jle    8029bf <strtol+0x126>
  802986:	8b 45 08             	mov    0x8(%ebp),%eax
  802989:	8a 00                	mov    (%eax),%al
  80298b:	3c 5a                	cmp    $0x5a,%al
  80298d:	7f 30                	jg     8029bf <strtol+0x126>
			dig = *s - 'A' + 10;
  80298f:	8b 45 08             	mov    0x8(%ebp),%eax
  802992:	8a 00                	mov    (%eax),%al
  802994:	0f be c0             	movsbl %al,%eax
  802997:	83 e8 37             	sub    $0x37,%eax
  80299a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80299d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029a3:	7d 19                	jge    8029be <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029a5:	ff 45 08             	incl   0x8(%ebp)
  8029a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029ab:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029af:	89 c2                	mov    %eax,%edx
  8029b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b4:	01 d0                	add    %edx,%eax
  8029b6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029b9:	e9 7b ff ff ff       	jmp    802939 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029be:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029bf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029c3:	74 08                	je     8029cd <strtol+0x134>
		*endptr = (char *) s;
  8029c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8029cb:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029cd:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029d1:	74 07                	je     8029da <strtol+0x141>
  8029d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029d6:	f7 d8                	neg    %eax
  8029d8:	eb 03                	jmp    8029dd <strtol+0x144>
  8029da:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029dd:	c9                   	leave  
  8029de:	c3                   	ret    

008029df <ltostr>:

void
ltostr(long value, char *str)
{
  8029df:	55                   	push   %ebp
  8029e0:	89 e5                	mov    %esp,%ebp
  8029e2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8029e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8029ec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8029f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029f7:	79 13                	jns    802a0c <ltostr+0x2d>
	{
		neg = 1;
  8029f9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a00:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a03:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a06:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a09:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a14:	99                   	cltd   
  802a15:	f7 f9                	idiv   %ecx
  802a17:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1d:	8d 50 01             	lea    0x1(%eax),%edx
  802a20:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a23:	89 c2                	mov    %eax,%edx
  802a25:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a28:	01 d0                	add    %edx,%eax
  802a2a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a2d:	83 c2 30             	add    $0x30,%edx
  802a30:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a32:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a35:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a3a:	f7 e9                	imul   %ecx
  802a3c:	c1 fa 02             	sar    $0x2,%edx
  802a3f:	89 c8                	mov    %ecx,%eax
  802a41:	c1 f8 1f             	sar    $0x1f,%eax
  802a44:	29 c2                	sub    %eax,%edx
  802a46:	89 d0                	mov    %edx,%eax
  802a48:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a4b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a4f:	75 bb                	jne    802a0c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a5b:	48                   	dec    %eax
  802a5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a5f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a63:	74 3d                	je     802aa2 <ltostr+0xc3>
		start = 1 ;
  802a65:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a6c:	eb 34                	jmp    802aa2 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a6e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a71:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a74:	01 d0                	add    %edx,%eax
  802a76:	8a 00                	mov    (%eax),%al
  802a78:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a81:	01 c2                	add    %eax,%edx
  802a83:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802a86:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a89:	01 c8                	add    %ecx,%eax
  802a8b:	8a 00                	mov    (%eax),%al
  802a8d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802a8f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a95:	01 c2                	add    %eax,%edx
  802a97:	8a 45 eb             	mov    -0x15(%ebp),%al
  802a9a:	88 02                	mov    %al,(%edx)
		start++ ;
  802a9c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802a9f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802aa2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802aa8:	7c c4                	jl     802a6e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802aaa:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802aad:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab0:	01 d0                	add    %edx,%eax
  802ab2:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ab5:	90                   	nop
  802ab6:	c9                   	leave  
  802ab7:	c3                   	ret    

00802ab8 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ab8:	55                   	push   %ebp
  802ab9:	89 e5                	mov    %esp,%ebp
  802abb:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802abe:	ff 75 08             	pushl  0x8(%ebp)
  802ac1:	e8 c4 f9 ff ff       	call   80248a <strlen>
  802ac6:	83 c4 04             	add    $0x4,%esp
  802ac9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802acc:	ff 75 0c             	pushl  0xc(%ebp)
  802acf:	e8 b6 f9 ff ff       	call   80248a <strlen>
  802ad4:	83 c4 04             	add    $0x4,%esp
  802ad7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802ada:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802ae1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802ae8:	eb 17                	jmp    802b01 <strcconcat+0x49>
		final[s] = str1[s] ;
  802aea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aed:	8b 45 10             	mov    0x10(%ebp),%eax
  802af0:	01 c2                	add    %eax,%edx
  802af2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802af5:	8b 45 08             	mov    0x8(%ebp),%eax
  802af8:	01 c8                	add    %ecx,%eax
  802afa:	8a 00                	mov    (%eax),%al
  802afc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802afe:	ff 45 fc             	incl   -0x4(%ebp)
  802b01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b04:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b07:	7c e1                	jl     802aea <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b09:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b10:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b17:	eb 1f                	jmp    802b38 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b1c:	8d 50 01             	lea    0x1(%eax),%edx
  802b1f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b22:	89 c2                	mov    %eax,%edx
  802b24:	8b 45 10             	mov    0x10(%ebp),%eax
  802b27:	01 c2                	add    %eax,%edx
  802b29:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b2f:	01 c8                	add    %ecx,%eax
  802b31:	8a 00                	mov    (%eax),%al
  802b33:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b35:	ff 45 f8             	incl   -0x8(%ebp)
  802b38:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b3b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b3e:	7c d9                	jl     802b19 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b40:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b43:	8b 45 10             	mov    0x10(%ebp),%eax
  802b46:	01 d0                	add    %edx,%eax
  802b48:	c6 00 00             	movb   $0x0,(%eax)
}
  802b4b:	90                   	nop
  802b4c:	c9                   	leave  
  802b4d:	c3                   	ret    

00802b4e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b4e:	55                   	push   %ebp
  802b4f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b51:	8b 45 14             	mov    0x14(%ebp),%eax
  802b54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b5a:	8b 45 14             	mov    0x14(%ebp),%eax
  802b5d:	8b 00                	mov    (%eax),%eax
  802b5f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b66:	8b 45 10             	mov    0x10(%ebp),%eax
  802b69:	01 d0                	add    %edx,%eax
  802b6b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b71:	eb 0c                	jmp    802b7f <strsplit+0x31>
			*string++ = 0;
  802b73:	8b 45 08             	mov    0x8(%ebp),%eax
  802b76:	8d 50 01             	lea    0x1(%eax),%edx
  802b79:	89 55 08             	mov    %edx,0x8(%ebp)
  802b7c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b82:	8a 00                	mov    (%eax),%al
  802b84:	84 c0                	test   %al,%al
  802b86:	74 18                	je     802ba0 <strsplit+0x52>
  802b88:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8b:	8a 00                	mov    (%eax),%al
  802b8d:	0f be c0             	movsbl %al,%eax
  802b90:	50                   	push   %eax
  802b91:	ff 75 0c             	pushl  0xc(%ebp)
  802b94:	e8 83 fa ff ff       	call   80261c <strchr>
  802b99:	83 c4 08             	add    $0x8,%esp
  802b9c:	85 c0                	test   %eax,%eax
  802b9e:	75 d3                	jne    802b73 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802ba0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba3:	8a 00                	mov    (%eax),%al
  802ba5:	84 c0                	test   %al,%al
  802ba7:	74 5a                	je     802c03 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ba9:	8b 45 14             	mov    0x14(%ebp),%eax
  802bac:	8b 00                	mov    (%eax),%eax
  802bae:	83 f8 0f             	cmp    $0xf,%eax
  802bb1:	75 07                	jne    802bba <strsplit+0x6c>
		{
			return 0;
  802bb3:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb8:	eb 66                	jmp    802c20 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bba:	8b 45 14             	mov    0x14(%ebp),%eax
  802bbd:	8b 00                	mov    (%eax),%eax
  802bbf:	8d 48 01             	lea    0x1(%eax),%ecx
  802bc2:	8b 55 14             	mov    0x14(%ebp),%edx
  802bc5:	89 0a                	mov    %ecx,(%edx)
  802bc7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bce:	8b 45 10             	mov    0x10(%ebp),%eax
  802bd1:	01 c2                	add    %eax,%edx
  802bd3:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bd8:	eb 03                	jmp    802bdd <strsplit+0x8f>
			string++;
  802bda:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  802be0:	8a 00                	mov    (%eax),%al
  802be2:	84 c0                	test   %al,%al
  802be4:	74 8b                	je     802b71 <strsplit+0x23>
  802be6:	8b 45 08             	mov    0x8(%ebp),%eax
  802be9:	8a 00                	mov    (%eax),%al
  802beb:	0f be c0             	movsbl %al,%eax
  802bee:	50                   	push   %eax
  802bef:	ff 75 0c             	pushl  0xc(%ebp)
  802bf2:	e8 25 fa ff ff       	call   80261c <strchr>
  802bf7:	83 c4 08             	add    $0x8,%esp
  802bfa:	85 c0                	test   %eax,%eax
  802bfc:	74 dc                	je     802bda <strsplit+0x8c>
			string++;
	}
  802bfe:	e9 6e ff ff ff       	jmp    802b71 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c03:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c04:	8b 45 14             	mov    0x14(%ebp),%eax
  802c07:	8b 00                	mov    (%eax),%eax
  802c09:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c10:	8b 45 10             	mov    0x10(%ebp),%eax
  802c13:	01 d0                	add    %edx,%eax
  802c15:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c1b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c20:	c9                   	leave  
  802c21:	c3                   	ret    

00802c22 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c22:	55                   	push   %ebp
  802c23:	89 e5                	mov    %esp,%ebp
  802c25:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c28:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c2e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c35:	eb 4a                	jmp    802c81 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3d:	01 c2                	add    %eax,%edx
  802c3f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c42:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c45:	01 c8                	add    %ecx,%eax
  802c47:	8a 00                	mov    (%eax),%al
  802c49:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c4b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c51:	01 d0                	add    %edx,%eax
  802c53:	8a 00                	mov    (%eax),%al
  802c55:	3c 40                	cmp    $0x40,%al
  802c57:	7e 25                	jle    802c7e <str2lower+0x5c>
  802c59:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c5f:	01 d0                	add    %edx,%eax
  802c61:	8a 00                	mov    (%eax),%al
  802c63:	3c 5a                	cmp    $0x5a,%al
  802c65:	7f 17                	jg     802c7e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c67:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6d:	01 d0                	add    %edx,%eax
  802c6f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c72:	8b 55 08             	mov    0x8(%ebp),%edx
  802c75:	01 ca                	add    %ecx,%edx
  802c77:	8a 12                	mov    (%edx),%dl
  802c79:	83 c2 20             	add    $0x20,%edx
  802c7c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c7e:	ff 45 fc             	incl   -0x4(%ebp)
  802c81:	ff 75 0c             	pushl  0xc(%ebp)
  802c84:	e8 01 f8 ff ff       	call   80248a <strlen>
  802c89:	83 c4 04             	add    $0x4,%esp
  802c8c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802c8f:	7f a6                	jg     802c37 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802c91:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c94:	c9                   	leave  
  802c95:	c3                   	ret    

00802c96 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802c96:	55                   	push   %ebp
  802c97:	89 e5                	mov    %esp,%ebp
  802c99:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802c9c:	a1 10 60 80 00       	mov    0x806010,%eax
  802ca1:	85 c0                	test   %eax,%eax
  802ca3:	74 2d                	je     802cd2 <uheap_init+0x3c>
	{
		buddy_init();
  802ca5:	e8 38 0d 00 00       	call   8039e2 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802caa:	e8 e2 0b 00 00       	call   803891 <sys_get_uheap_strategy>
  802caf:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802cb4:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802cbb:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cbe:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802cc5:	00 00 80 
		__firstTimeFlag = 0;
  802cc8:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802ccf:	00 00 00 
	}
}
  802cd2:	90                   	nop
  802cd3:	c9                   	leave  
  802cd4:	c3                   	ret    

00802cd5 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802cd5:	55                   	push   %ebp
  802cd6:	89 e5                	mov    %esp,%ebp
  802cd8:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cde:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802ce1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ce4:	05 00 00 00 80       	add    $0x80000000,%eax
  802ce9:	c1 e8 0c             	shr    $0xc,%eax
  802cec:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802cef:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cf2:	c9                   	leave  
  802cf3:	c3                   	ret    

00802cf4 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802cf4:	55                   	push   %ebp
  802cf5:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfa:	05 00 00 08 00       	add    $0x80000,%eax
  802cff:	c1 e0 0c             	shl    $0xc,%eax
}
  802d02:	5d                   	pop    %ebp
  802d03:	c3                   	ret    

00802d04 <uremgap>:

void uremgap(uint32 curgap)
{
  802d04:	55                   	push   %ebp
  802d05:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802d07:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d11:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d16:	74 1d                	je     802d35 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802d18:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1b:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d22:	8b 55 08             	mov    0x8(%ebp),%edx
  802d25:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802d2c:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802d33:	eb 0f                	jmp    802d44 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802d35:	8b 45 08             	mov    0x8(%ebp),%eax
  802d38:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d3f:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802d44:	8b 45 08             	mov    0x8(%ebp),%eax
  802d47:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d4e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d53:	74 1d                	je     802d72 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802d55:	8b 45 08             	mov    0x8(%ebp),%eax
  802d58:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d5f:	8b 55 08             	mov    0x8(%ebp),%edx
  802d62:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802d69:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802d70:	eb 0f                	jmp    802d81 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802d72:	8b 45 08             	mov    0x8(%ebp),%eax
  802d75:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d7c:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802d81:	8b 45 08             	mov    0x8(%ebp),%eax
  802d84:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802d8b:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d92:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802d99:	00 00 00 a0 
}
  802d9d:	90                   	nop
  802d9e:	5d                   	pop    %ebp
  802d9f:	c3                   	ret    

00802da0 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802da0:	55                   	push   %ebp
  802da1:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802da3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802da6:	8b 55 08             	mov    0x8(%ebp),%edx
  802da9:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802db0:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802db7:	75 1a                	jne    802dd3 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802db9:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc2:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dcc:	a3 08 60 80 00       	mov    %eax,0x806008
  802dd1:	eb 21                	jmp    802df4 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd6:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802ddd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de0:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802de7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dea:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ded:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802df4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df7:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802dfe:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e03:	74 16                	je     802e1b <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e08:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e0f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e12:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802e19:	eb 08                	jmp    802e23 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e1e:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802e23:	90                   	nop
  802e24:	5d                   	pop    %ebp
  802e25:	c3                   	ret    

00802e26 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e26:	55                   	push   %ebp
  802e27:	89 e5                	mov    %esp,%ebp
  802e29:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802e2c:	83 ec 0c             	sub    $0xc,%esp
  802e2f:	68 00 10 00 00       	push   $0x1000
  802e34:	e8 6a 00 00 00       	call   802ea3 <malloc>
  802e39:	83 c4 10             	add    $0x10,%esp
  802e3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802e3f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e43:	75 07                	jne    802e4c <create_buddy_space+0x26>
  802e45:	b8 00 00 00 00       	mov    $0x0,%eax
  802e4a:	eb 22                	jmp    802e6e <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802e4c:	83 ec 0c             	sub    $0xc,%esp
  802e4f:	ff 75 f4             	pushl  -0xc(%ebp)
  802e52:	e8 7e fe ff ff       	call   802cd5 <ugetindex>
  802e57:	83 c4 10             	add    $0x10,%esp
  802e5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802e5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e60:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802e67:	01 00 00 00 
	return va;
  802e6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e6e:	c9                   	leave  
  802e6f:	c3                   	ret    

00802e70 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e70:	55                   	push   %ebp
  802e71:	89 e5                	mov    %esp,%ebp
  802e73:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802e76:	ff 75 08             	pushl  0x8(%ebp)
  802e79:	e8 57 fe ff ff       	call   802cd5 <ugetindex>
  802e7e:	83 c4 04             	add    $0x4,%esp
  802e81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802e84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e87:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  802e8e:	00 00 00 00 
	free(va);
  802e92:	83 ec 0c             	sub    $0xc,%esp
  802e95:	ff 75 08             	pushl  0x8(%ebp)
  802e98:	e8 4c 02 00 00       	call   8030e9 <free>
  802e9d:	83 c4 10             	add    $0x10,%esp
}
  802ea0:	90                   	nop
  802ea1:	c9                   	leave  
  802ea2:	c3                   	ret    

00802ea3 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802ea3:	55                   	push   %ebp
  802ea4:	89 e5                	mov    %esp,%ebp
  802ea6:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802ea9:	e8 e8 fd ff ff       	call   802c96 <uheap_init>
	if (size == 0) return NULL ;
  802eae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802eb2:	75 0a                	jne    802ebe <malloc+0x1b>
  802eb4:	b8 00 00 00 00       	mov    $0x0,%eax
  802eb9:	e9 29 02 00 00       	jmp    8030e7 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802ebe:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802ec5:	77 13                	ja     802eda <malloc+0x37>
  802ec7:	83 ec 0c             	sub    $0xc,%esp
  802eca:	ff 75 08             	pushl  0x8(%ebp)
  802ecd:	e8 ca 0b 00 00       	call   803a9c <alloc_block>
  802ed2:	83 c4 10             	add    $0x10,%esp
  802ed5:	e9 0d 02 00 00       	jmp    8030e7 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802eda:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802ee1:	76 0a                	jbe    802eed <malloc+0x4a>
  802ee3:	b8 00 00 00 00       	mov    $0x0,%eax
  802ee8:	e9 fa 01 00 00       	jmp    8030e7 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802eed:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802ef4:	8b 55 08             	mov    0x8(%ebp),%edx
  802ef7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802efa:	01 d0                	add    %edx,%eax
  802efc:	48                   	dec    %eax
  802efd:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f00:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f03:	ba 00 00 00 00       	mov    $0x0,%edx
  802f08:	f7 75 ec             	divl   -0x14(%ebp)
  802f0b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0e:	29 d0                	sub    %edx,%eax
  802f10:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802f13:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f1a:	a1 08 60 80 00       	mov    0x806008,%eax
  802f1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f22:	eb 4b                	jmp    802f6f <malloc+0xcc>
	{
		if(usz[cur] == size){
  802f24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f27:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f2e:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f31:	75 08                	jne    802f3b <malloc+0x98>
			mx = cur;
  802f33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f36:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802f39:	eb 3d                	jmp    802f78 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802f3b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f42:	74 18                	je     802f5c <malloc+0xb9>
  802f44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f47:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  802f4e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f51:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f58:	39 c2                	cmp    %eax,%edx
  802f5a:	73 06                	jae    802f62 <malloc+0xbf>
  802f5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f65:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f6f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802f76:	75 ac                	jne    802f24 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802f78:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f7f:	0f 84 a3 00 00 00    	je     803028 <malloc+0x185>
  802f85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f88:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f8f:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f92:	0f 86 90 00 00 00    	jbe    803028 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802f98:	83 ec 0c             	sub    $0xc,%esp
  802f9b:	ff 75 f0             	pushl  -0x10(%ebp)
  802f9e:	e8 51 fd ff ff       	call   802cf4 <ugetaddr>
  802fa3:	83 c4 10             	add    $0x10,%esp
  802fa6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802fa9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fac:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802fb3:	2b 45 08             	sub    0x8(%ebp),%eax
  802fb6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbc:	c1 e8 0c             	shr    $0xc,%eax
  802fbf:	89 c2                	mov    %eax,%edx
  802fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc4:	01 d0                	add    %edx,%eax
  802fc6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802fc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fcc:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802fd3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802fd6:	83 ec 0c             	sub    $0xc,%esp
  802fd9:	ff 75 f0             	pushl  -0x10(%ebp)
  802fdc:	e8 23 fd ff ff       	call   802d04 <uremgap>
  802fe1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802fe4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe7:	8b 55 08             	mov    0x8(%ebp),%edx
  802fea:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  802ff1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ff4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ff7:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  802ffe:	83 ec 08             	sub    $0x8,%esp
  803001:	ff 75 dc             	pushl  -0x24(%ebp)
  803004:	ff 75 d8             	pushl  -0x28(%ebp)
  803007:	e8 94 fd ff ff       	call   802da0 <uaddgap>
  80300c:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80300f:	83 ec 08             	sub    $0x8,%esp
  803012:	ff 75 08             	pushl  0x8(%ebp)
  803015:	ff 75 e4             	pushl  -0x1c(%ebp)
  803018:	e8 a9 09 00 00       	call   8039c6 <sys_allocate_user_mem>
  80301d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803020:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803023:	e9 bf 00 00 00       	jmp    8030e7 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803028:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80302f:	74 51                	je     803082 <malloc+0x1df>
  803031:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803034:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80303b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80303e:	75 42                	jne    803082 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803040:	83 ec 0c             	sub    $0xc,%esp
  803043:	ff 75 f0             	pushl  -0x10(%ebp)
  803046:	e8 a9 fc ff ff       	call   802cf4 <ugetaddr>
  80304b:	83 c4 10             	add    $0x10,%esp
  80304e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803051:	83 ec 0c             	sub    $0xc,%esp
  803054:	ff 75 f0             	pushl  -0x10(%ebp)
  803057:	e8 a8 fc ff ff       	call   802d04 <uremgap>
  80305c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80305f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803062:	8b 55 08             	mov    0x8(%ebp),%edx
  803065:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80306c:	83 ec 08             	sub    $0x8,%esp
  80306f:	ff 75 08             	pushl  0x8(%ebp)
  803072:	ff 75 d4             	pushl  -0x2c(%ebp)
  803075:	e8 4c 09 00 00       	call   8039c6 <sys_allocate_user_mem>
  80307a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80307d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803080:	eb 65                	jmp    8030e7 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803082:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803087:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80308c:	29 c2                	sub    %eax,%edx
  80308e:	89 d0                	mov    %edx,%eax
  803090:	3b 45 08             	cmp    0x8(%ebp),%eax
  803093:	73 07                	jae    80309c <malloc+0x1f9>
  803095:	b8 00 00 00 00       	mov    $0x0,%eax
  80309a:	eb 4b                	jmp    8030e7 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80309c:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8030a1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8030a4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030a7:	83 ec 0c             	sub    $0xc,%esp
  8030aa:	50                   	push   %eax
  8030ab:	e8 25 fc ff ff       	call   802cd5 <ugetindex>
  8030b0:	83 c4 10             	add    $0x10,%esp
  8030b3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8030b6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8030bc:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8030c3:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8030c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8030cc:	01 d0                	add    %edx,%eax
  8030ce:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8030d3:	83 ec 08             	sub    $0x8,%esp
  8030d6:	ff 75 08             	pushl  0x8(%ebp)
  8030d9:	ff 75 d0             	pushl  -0x30(%ebp)
  8030dc:	e8 e5 08 00 00       	call   8039c6 <sys_allocate_user_mem>
  8030e1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030e4:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8030e7:	c9                   	leave  
  8030e8:	c3                   	ret    

008030e9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8030e9:	55                   	push   %ebp
  8030ea:	89 e5                	mov    %esp,%ebp
  8030ec:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8030ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8030f5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030f8:	85 c0                	test   %eax,%eax
  8030fa:	0f 89 fd 01 00 00    	jns    8032fd <free+0x214>
  803100:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803105:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803108:	0f 83 ef 01 00 00    	jae    8032fd <free+0x214>
  80310e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803112:	0f 84 e5 01 00 00    	je     8032fd <free+0x214>
	uint32 index = ugetindex((void*)va);
  803118:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80311b:	50                   	push   %eax
  80311c:	e8 b4 fb ff ff       	call   802cd5 <ugetindex>
  803121:	83 c4 04             	add    $0x4,%esp
  803124:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803127:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80312a:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803131:	85 c0                	test   %eax,%eax
  803133:	74 13                	je     803148 <free+0x5f>
		free_block(virtual_address);
  803135:	83 ec 0c             	sub    $0xc,%esp
  803138:	ff 75 08             	pushl  0x8(%ebp)
  80313b:	e8 12 0e 00 00       	call   803f52 <free_block>
  803140:	83 c4 10             	add    $0x10,%esp
		return;
  803143:	e9 b9 01 00 00       	jmp    803301 <free+0x218>
	}
	uint32 size = usz[index];
  803148:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80314b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803152:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803155:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803158:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80315b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803162:	a1 08 60 80 00       	mov    0x806008,%eax
  803167:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80316a:	eb 1b                	jmp    803187 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80316c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803172:	73 1e                	jae    803192 <free+0xa9>
  803174:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803177:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80317a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317d:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803184:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803187:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80318e:	75 dc                	jne    80316c <free+0x83>
  803190:	eb 01                	jmp    803193 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803192:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803193:	83 ec 08             	sub    $0x8,%esp
  803196:	ff 75 e0             	pushl  -0x20(%ebp)
  803199:	ff 75 f0             	pushl  -0x10(%ebp)
  80319c:	e8 ff fb ff ff       	call   802da0 <uaddgap>
  8031a1:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8031a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a7:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031ae:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8031b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b4:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8031bb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8031be:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8031c5:	74 55                	je     80321c <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8031c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ca:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031d1:	c1 e8 0c             	shr    $0xc,%eax
  8031d4:	89 c2                	mov    %eax,%edx
  8031d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031d9:	01 d0                	add    %edx,%eax
  8031db:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031de:	75 3c                	jne    80321c <free+0x133>
			usz[cur] += usz[nxt];
  8031e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e3:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8031ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031ed:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031f4:	01 c2                	add    %eax,%edx
  8031f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f9:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803200:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803203:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80320a:	00 00 00 00 
			uremgap(nxt);
  80320e:	83 ec 0c             	sub    $0xc,%esp
  803211:	ff 75 dc             	pushl  -0x24(%ebp)
  803214:	e8 eb fa ff ff       	call   802d04 <uremgap>
  803219:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80321c:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803223:	74 5b                	je     803280 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803225:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803228:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80322f:	c1 e8 0c             	shr    $0xc,%eax
  803232:	89 c2                	mov    %eax,%edx
  803234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803237:	01 d0                	add    %edx,%eax
  803239:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80323c:	75 42                	jne    803280 <free+0x197>
			usz[prv] += usz[cur];
  80323e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803241:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803248:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80324b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803252:	01 c2                	add    %eax,%edx
  803254:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803257:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  80325e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803261:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803268:	00 00 00 00 
			uremgap(cur);
  80326c:	83 ec 0c             	sub    $0xc,%esp
  80326f:	ff 75 e0             	pushl  -0x20(%ebp)
  803272:	e8 8d fa ff ff       	call   802d04 <uremgap>
  803277:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80327a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80327d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803280:	83 ec 08             	sub    $0x8,%esp
  803283:	ff 75 e4             	pushl  -0x1c(%ebp)
  803286:	ff 75 ec             	pushl  -0x14(%ebp)
  803289:	e8 1c 07 00 00       	call   8039aa <sys_free_user_mem>
  80328e:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803291:	eb 5c                	jmp    8032ef <free+0x206>
		uint32 tmp = ULastGap;
  803293:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803298:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80329b:	83 ec 0c             	sub    $0xc,%esp
  80329e:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032a1:	e8 4e fa ff ff       	call   802cf4 <ugetaddr>
  8032a6:	83 c4 10             	add    $0x10,%esp
  8032a9:	89 c2                	mov    %eax,%edx
  8032ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ae:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032b5:	01 c2                	add    %eax,%edx
  8032b7:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032bc:	39 c2                	cmp    %eax,%edx
  8032be:	75 40                	jne    803300 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8032c0:	83 ec 0c             	sub    $0xc,%esp
  8032c3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032c6:	e8 29 fa ff ff       	call   802cf4 <ugetaddr>
  8032cb:	83 c4 10             	add    $0x10,%esp
  8032ce:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8032d3:	83 ec 0c             	sub    $0xc,%esp
  8032d6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032d9:	e8 26 fa ff ff       	call   802d04 <uremgap>
  8032de:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8032e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e4:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8032eb:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8032ef:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8032f4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032f9:	75 98                	jne    803293 <free+0x1aa>
  8032fb:	eb 04                	jmp    803301 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8032fd:	90                   	nop
  8032fe:	eb 01                	jmp    803301 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803300:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803301:	c9                   	leave  
  803302:	c3                   	ret    

00803303 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803303:	55                   	push   %ebp
  803304:	89 e5                	mov    %esp,%ebp
  803306:	83 ec 38             	sub    $0x38,%esp
  803309:	8b 45 10             	mov    0x10(%ebp),%eax
  80330c:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80330f:	e8 82 f9 ff ff       	call   802c96 <uheap_init>
	if (size == 0) return NULL ;
  803314:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803318:	75 0a                	jne    803324 <smalloc+0x21>
  80331a:	b8 00 00 00 00       	mov    $0x0,%eax
  80331f:	e9 87 00 00 00       	jmp    8033ab <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803324:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80332b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80332e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803331:	01 d0                	add    %edx,%eax
  803333:	48                   	dec    %eax
  803334:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803337:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80333a:	ba 00 00 00 00       	mov    $0x0,%edx
  80333f:	f7 75 f4             	divl   -0xc(%ebp)
  803342:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803345:	29 d0                	sub    %edx,%eax
  803347:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80334a:	83 ec 0c             	sub    $0xc,%esp
  80334d:	ff 75 ec             	pushl  -0x14(%ebp)
  803350:	e8 4e fb ff ff       	call   802ea3 <malloc>
  803355:	83 c4 10             	add    $0x10,%esp
  803358:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80335b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80335f:	75 07                	jne    803368 <smalloc+0x65>
  803361:	b8 00 00 00 00       	mov    $0x0,%eax
  803366:	eb 43                	jmp    8033ab <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803368:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80336c:	ff 75 e8             	pushl  -0x18(%ebp)
  80336f:	50                   	push   %eax
  803370:	ff 75 0c             	pushl  0xc(%ebp)
  803373:	ff 75 08             	pushl  0x8(%ebp)
  803376:	e8 eb 02 00 00       	call   803666 <sys_create_shared_object>
  80337b:	83 c4 10             	add    $0x10,%esp
  80337e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803381:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803385:	74 0c                	je     803393 <smalloc+0x90>
  803387:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80338b:	74 06                	je     803393 <smalloc+0x90>
  80338d:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803391:	75 15                	jne    8033a8 <smalloc+0xa5>
		free(va);
  803393:	83 ec 0c             	sub    $0xc,%esp
  803396:	ff 75 e8             	pushl  -0x18(%ebp)
  803399:	e8 4b fd ff ff       	call   8030e9 <free>
  80339e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8033a6:	eb 03                	jmp    8033ab <smalloc+0xa8>
	}
	return va;
  8033a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8033ab:	c9                   	leave  
  8033ac:	c3                   	ret    

008033ad <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8033ad:	55                   	push   %ebp
  8033ae:	89 e5                	mov    %esp,%ebp
  8033b0:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033b3:	e8 de f8 ff ff       	call   802c96 <uheap_init>
	//==============================================================
	int size = 0;
  8033b8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8033bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c2:	83 ec 04             	sub    $0x4,%esp
  8033c5:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8033c8:	52                   	push   %edx
  8033c9:	ff 75 0c             	pushl  0xc(%ebp)
  8033cc:	50                   	push   %eax
  8033cd:	e8 be 02 00 00       	call   803690 <sys_get_share_info>
  8033d2:	83 c4 10             	add    $0x10,%esp
  8033d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8033d8:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8033dc:	75 07                	jne    8033e5 <sget+0x38>
  8033de:	b8 00 00 00 00       	mov    $0x0,%eax
  8033e3:	eb 6b                	jmp    803450 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8033e5:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8033ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ef:	89 c2                	mov    %eax,%edx
  8033f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f4:	01 d0                	add    %edx,%eax
  8033f6:	48                   	dec    %eax
  8033f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8033fa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033fd:	ba 00 00 00 00       	mov    $0x0,%edx
  803402:	f7 75 f0             	divl   -0x10(%ebp)
  803405:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803408:	29 d0                	sub    %edx,%eax
  80340a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80340d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803410:	83 ec 0c             	sub    $0xc,%esp
  803413:	50                   	push   %eax
  803414:	e8 8a fa ff ff       	call   802ea3 <malloc>
  803419:	83 c4 10             	add    $0x10,%esp
  80341c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80341f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803423:	75 07                	jne    80342c <sget+0x7f>
  803425:	b8 00 00 00 00       	mov    $0x0,%eax
  80342a:	eb 24                	jmp    803450 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80342c:	83 ec 08             	sub    $0x8,%esp
  80342f:	ff 75 e8             	pushl  -0x18(%ebp)
  803432:	ff 75 f4             	pushl  -0xc(%ebp)
  803435:	e8 74 02 00 00       	call   8036ae <sys_get_shared_object>
  80343a:	83 c4 10             	add    $0x10,%esp
  80343d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803440:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803444:	75 05                	jne    80344b <sget+0x9e>
  803446:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803449:	eb 05                	jmp    803450 <sget+0xa3>
	else return NULL;
  80344b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803450:	c9                   	leave  
  803451:	c3                   	ret    

00803452 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803452:	55                   	push   %ebp
  803453:	89 e5                	mov    %esp,%ebp
  803455:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803458:	83 ec 04             	sub    $0x4,%esp
  80345b:	68 e8 53 80 00       	push   $0x8053e8
  803460:	68 0b 01 00 00       	push   $0x10b
  803465:	68 0c 54 80 00       	push   $0x80540c
  80346a:	e8 74 e6 ff ff       	call   801ae3 <_panic>

0080346f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80346f:	55                   	push   %ebp
  803470:	89 e5                	mov    %esp,%ebp
  803472:	57                   	push   %edi
  803473:	56                   	push   %esi
  803474:	53                   	push   %ebx
  803475:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803478:	8b 45 08             	mov    0x8(%ebp),%eax
  80347b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80347e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803481:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803484:	8b 7d 18             	mov    0x18(%ebp),%edi
  803487:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80348a:	cd 30                	int    $0x30
  80348c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80348f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803492:	83 c4 10             	add    $0x10,%esp
  803495:	5b                   	pop    %ebx
  803496:	5e                   	pop    %esi
  803497:	5f                   	pop    %edi
  803498:	5d                   	pop    %ebp
  803499:	c3                   	ret    

0080349a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80349a:	55                   	push   %ebp
  80349b:	89 e5                	mov    %esp,%ebp
  80349d:	83 ec 04             	sub    $0x4,%esp
  8034a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8034a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8034a6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8034a9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8034ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b0:	6a 00                	push   $0x0
  8034b2:	51                   	push   %ecx
  8034b3:	52                   	push   %edx
  8034b4:	ff 75 0c             	pushl  0xc(%ebp)
  8034b7:	50                   	push   %eax
  8034b8:	6a 00                	push   $0x0
  8034ba:	e8 b0 ff ff ff       	call   80346f <syscall>
  8034bf:	83 c4 18             	add    $0x18,%esp
}
  8034c2:	90                   	nop
  8034c3:	c9                   	leave  
  8034c4:	c3                   	ret    

008034c5 <sys_cgetc>:

int
sys_cgetc(void)
{
  8034c5:	55                   	push   %ebp
  8034c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8034c8:	6a 00                	push   $0x0
  8034ca:	6a 00                	push   $0x0
  8034cc:	6a 00                	push   $0x0
  8034ce:	6a 00                	push   $0x0
  8034d0:	6a 00                	push   $0x0
  8034d2:	6a 02                	push   $0x2
  8034d4:	e8 96 ff ff ff       	call   80346f <syscall>
  8034d9:	83 c4 18             	add    $0x18,%esp
}
  8034dc:	c9                   	leave  
  8034dd:	c3                   	ret    

008034de <sys_lock_cons>:

void sys_lock_cons(void)
{
  8034de:	55                   	push   %ebp
  8034df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8034e1:	6a 00                	push   $0x0
  8034e3:	6a 00                	push   $0x0
  8034e5:	6a 00                	push   $0x0
  8034e7:	6a 00                	push   $0x0
  8034e9:	6a 00                	push   $0x0
  8034eb:	6a 03                	push   $0x3
  8034ed:	e8 7d ff ff ff       	call   80346f <syscall>
  8034f2:	83 c4 18             	add    $0x18,%esp
}
  8034f5:	90                   	nop
  8034f6:	c9                   	leave  
  8034f7:	c3                   	ret    

008034f8 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8034f8:	55                   	push   %ebp
  8034f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8034fb:	6a 00                	push   $0x0
  8034fd:	6a 00                	push   $0x0
  8034ff:	6a 00                	push   $0x0
  803501:	6a 00                	push   $0x0
  803503:	6a 00                	push   $0x0
  803505:	6a 04                	push   $0x4
  803507:	e8 63 ff ff ff       	call   80346f <syscall>
  80350c:	83 c4 18             	add    $0x18,%esp
}
  80350f:	90                   	nop
  803510:	c9                   	leave  
  803511:	c3                   	ret    

00803512 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803512:	55                   	push   %ebp
  803513:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803515:	8b 55 0c             	mov    0xc(%ebp),%edx
  803518:	8b 45 08             	mov    0x8(%ebp),%eax
  80351b:	6a 00                	push   $0x0
  80351d:	6a 00                	push   $0x0
  80351f:	6a 00                	push   $0x0
  803521:	52                   	push   %edx
  803522:	50                   	push   %eax
  803523:	6a 08                	push   $0x8
  803525:	e8 45 ff ff ff       	call   80346f <syscall>
  80352a:	83 c4 18             	add    $0x18,%esp
}
  80352d:	c9                   	leave  
  80352e:	c3                   	ret    

0080352f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80352f:	55                   	push   %ebp
  803530:	89 e5                	mov    %esp,%ebp
  803532:	56                   	push   %esi
  803533:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803534:	8b 75 18             	mov    0x18(%ebp),%esi
  803537:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80353a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80353d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803540:	8b 45 08             	mov    0x8(%ebp),%eax
  803543:	56                   	push   %esi
  803544:	53                   	push   %ebx
  803545:	51                   	push   %ecx
  803546:	52                   	push   %edx
  803547:	50                   	push   %eax
  803548:	6a 09                	push   $0x9
  80354a:	e8 20 ff ff ff       	call   80346f <syscall>
  80354f:	83 c4 18             	add    $0x18,%esp
}
  803552:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803555:	5b                   	pop    %ebx
  803556:	5e                   	pop    %esi
  803557:	5d                   	pop    %ebp
  803558:	c3                   	ret    

00803559 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803559:	55                   	push   %ebp
  80355a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80355c:	6a 00                	push   $0x0
  80355e:	6a 00                	push   $0x0
  803560:	6a 00                	push   $0x0
  803562:	6a 00                	push   $0x0
  803564:	ff 75 08             	pushl  0x8(%ebp)
  803567:	6a 0a                	push   $0xa
  803569:	e8 01 ff ff ff       	call   80346f <syscall>
  80356e:	83 c4 18             	add    $0x18,%esp
}
  803571:	c9                   	leave  
  803572:	c3                   	ret    

00803573 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803573:	55                   	push   %ebp
  803574:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803576:	6a 00                	push   $0x0
  803578:	6a 00                	push   $0x0
  80357a:	6a 00                	push   $0x0
  80357c:	ff 75 0c             	pushl  0xc(%ebp)
  80357f:	ff 75 08             	pushl  0x8(%ebp)
  803582:	6a 0b                	push   $0xb
  803584:	e8 e6 fe ff ff       	call   80346f <syscall>
  803589:	83 c4 18             	add    $0x18,%esp
}
  80358c:	c9                   	leave  
  80358d:	c3                   	ret    

0080358e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80358e:	55                   	push   %ebp
  80358f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803591:	6a 00                	push   $0x0
  803593:	6a 00                	push   $0x0
  803595:	6a 00                	push   $0x0
  803597:	6a 00                	push   $0x0
  803599:	6a 00                	push   $0x0
  80359b:	6a 0c                	push   $0xc
  80359d:	e8 cd fe ff ff       	call   80346f <syscall>
  8035a2:	83 c4 18             	add    $0x18,%esp
}
  8035a5:	c9                   	leave  
  8035a6:	c3                   	ret    

008035a7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8035a7:	55                   	push   %ebp
  8035a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8035aa:	6a 00                	push   $0x0
  8035ac:	6a 00                	push   $0x0
  8035ae:	6a 00                	push   $0x0
  8035b0:	6a 00                	push   $0x0
  8035b2:	6a 00                	push   $0x0
  8035b4:	6a 0d                	push   $0xd
  8035b6:	e8 b4 fe ff ff       	call   80346f <syscall>
  8035bb:	83 c4 18             	add    $0x18,%esp
}
  8035be:	c9                   	leave  
  8035bf:	c3                   	ret    

008035c0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8035c0:	55                   	push   %ebp
  8035c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8035c3:	6a 00                	push   $0x0
  8035c5:	6a 00                	push   $0x0
  8035c7:	6a 00                	push   $0x0
  8035c9:	6a 00                	push   $0x0
  8035cb:	6a 00                	push   $0x0
  8035cd:	6a 0e                	push   $0xe
  8035cf:	e8 9b fe ff ff       	call   80346f <syscall>
  8035d4:	83 c4 18             	add    $0x18,%esp
}
  8035d7:	c9                   	leave  
  8035d8:	c3                   	ret    

008035d9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8035d9:	55                   	push   %ebp
  8035da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8035dc:	6a 00                	push   $0x0
  8035de:	6a 00                	push   $0x0
  8035e0:	6a 00                	push   $0x0
  8035e2:	6a 00                	push   $0x0
  8035e4:	6a 00                	push   $0x0
  8035e6:	6a 0f                	push   $0xf
  8035e8:	e8 82 fe ff ff       	call   80346f <syscall>
  8035ed:	83 c4 18             	add    $0x18,%esp
}
  8035f0:	c9                   	leave  
  8035f1:	c3                   	ret    

008035f2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8035f2:	55                   	push   %ebp
  8035f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8035f5:	6a 00                	push   $0x0
  8035f7:	6a 00                	push   $0x0
  8035f9:	6a 00                	push   $0x0
  8035fb:	6a 00                	push   $0x0
  8035fd:	ff 75 08             	pushl  0x8(%ebp)
  803600:	6a 10                	push   $0x10
  803602:	e8 68 fe ff ff       	call   80346f <syscall>
  803607:	83 c4 18             	add    $0x18,%esp
}
  80360a:	c9                   	leave  
  80360b:	c3                   	ret    

0080360c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80360c:	55                   	push   %ebp
  80360d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80360f:	6a 00                	push   $0x0
  803611:	6a 00                	push   $0x0
  803613:	6a 00                	push   $0x0
  803615:	6a 00                	push   $0x0
  803617:	6a 00                	push   $0x0
  803619:	6a 11                	push   $0x11
  80361b:	e8 4f fe ff ff       	call   80346f <syscall>
  803620:	83 c4 18             	add    $0x18,%esp
}
  803623:	90                   	nop
  803624:	c9                   	leave  
  803625:	c3                   	ret    

00803626 <sys_cputc>:

void
sys_cputc(const char c)
{
  803626:	55                   	push   %ebp
  803627:	89 e5                	mov    %esp,%ebp
  803629:	83 ec 04             	sub    $0x4,%esp
  80362c:	8b 45 08             	mov    0x8(%ebp),%eax
  80362f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803632:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803636:	6a 00                	push   $0x0
  803638:	6a 00                	push   $0x0
  80363a:	6a 00                	push   $0x0
  80363c:	6a 00                	push   $0x0
  80363e:	50                   	push   %eax
  80363f:	6a 01                	push   $0x1
  803641:	e8 29 fe ff ff       	call   80346f <syscall>
  803646:	83 c4 18             	add    $0x18,%esp
}
  803649:	90                   	nop
  80364a:	c9                   	leave  
  80364b:	c3                   	ret    

0080364c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80364c:	55                   	push   %ebp
  80364d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80364f:	6a 00                	push   $0x0
  803651:	6a 00                	push   $0x0
  803653:	6a 00                	push   $0x0
  803655:	6a 00                	push   $0x0
  803657:	6a 00                	push   $0x0
  803659:	6a 14                	push   $0x14
  80365b:	e8 0f fe ff ff       	call   80346f <syscall>
  803660:	83 c4 18             	add    $0x18,%esp
}
  803663:	90                   	nop
  803664:	c9                   	leave  
  803665:	c3                   	ret    

00803666 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803666:	55                   	push   %ebp
  803667:	89 e5                	mov    %esp,%ebp
  803669:	83 ec 04             	sub    $0x4,%esp
  80366c:	8b 45 10             	mov    0x10(%ebp),%eax
  80366f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803672:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803675:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803679:	8b 45 08             	mov    0x8(%ebp),%eax
  80367c:	6a 00                	push   $0x0
  80367e:	51                   	push   %ecx
  80367f:	52                   	push   %edx
  803680:	ff 75 0c             	pushl  0xc(%ebp)
  803683:	50                   	push   %eax
  803684:	6a 15                	push   $0x15
  803686:	e8 e4 fd ff ff       	call   80346f <syscall>
  80368b:	83 c4 18             	add    $0x18,%esp
}
  80368e:	c9                   	leave  
  80368f:	c3                   	ret    

00803690 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803690:	55                   	push   %ebp
  803691:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803693:	8b 55 10             	mov    0x10(%ebp),%edx
  803696:	8b 45 0c             	mov    0xc(%ebp),%eax
  803699:	6a 00                	push   $0x0
  80369b:	6a 00                	push   $0x0
  80369d:	52                   	push   %edx
  80369e:	50                   	push   %eax
  80369f:	ff 75 08             	pushl  0x8(%ebp)
  8036a2:	6a 16                	push   $0x16
  8036a4:	e8 c6 fd ff ff       	call   80346f <syscall>
  8036a9:	83 c4 18             	add    $0x18,%esp
}
  8036ac:	c9                   	leave  
  8036ad:	c3                   	ret    

008036ae <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8036ae:	55                   	push   %ebp
  8036af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8036b7:	6a 00                	push   $0x0
  8036b9:	6a 00                	push   $0x0
  8036bb:	6a 00                	push   $0x0
  8036bd:	52                   	push   %edx
  8036be:	50                   	push   %eax
  8036bf:	6a 17                	push   $0x17
  8036c1:	e8 a9 fd ff ff       	call   80346f <syscall>
  8036c6:	83 c4 18             	add    $0x18,%esp
}
  8036c9:	c9                   	leave  
  8036ca:	c3                   	ret    

008036cb <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8036cb:	55                   	push   %ebp
  8036cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8036d4:	6a 00                	push   $0x0
  8036d6:	6a 00                	push   $0x0
  8036d8:	6a 00                	push   $0x0
  8036da:	52                   	push   %edx
  8036db:	50                   	push   %eax
  8036dc:	6a 18                	push   $0x18
  8036de:	e8 8c fd ff ff       	call   80346f <syscall>
  8036e3:	83 c4 18             	add    $0x18,%esp
}
  8036e6:	c9                   	leave  
  8036e7:	c3                   	ret    

008036e8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8036e8:	55                   	push   %ebp
  8036e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8036eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8036ee:	6a 00                	push   $0x0
  8036f0:	ff 75 14             	pushl  0x14(%ebp)
  8036f3:	ff 75 10             	pushl  0x10(%ebp)
  8036f6:	ff 75 0c             	pushl  0xc(%ebp)
  8036f9:	50                   	push   %eax
  8036fa:	6a 19                	push   $0x19
  8036fc:	e8 6e fd ff ff       	call   80346f <syscall>
  803701:	83 c4 18             	add    $0x18,%esp
}
  803704:	c9                   	leave  
  803705:	c3                   	ret    

00803706 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803706:	55                   	push   %ebp
  803707:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803709:	8b 45 08             	mov    0x8(%ebp),%eax
  80370c:	6a 00                	push   $0x0
  80370e:	6a 00                	push   $0x0
  803710:	6a 00                	push   $0x0
  803712:	6a 00                	push   $0x0
  803714:	50                   	push   %eax
  803715:	6a 1a                	push   $0x1a
  803717:	e8 53 fd ff ff       	call   80346f <syscall>
  80371c:	83 c4 18             	add    $0x18,%esp
}
  80371f:	90                   	nop
  803720:	c9                   	leave  
  803721:	c3                   	ret    

00803722 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803722:	55                   	push   %ebp
  803723:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803725:	8b 45 08             	mov    0x8(%ebp),%eax
  803728:	6a 00                	push   $0x0
  80372a:	6a 00                	push   $0x0
  80372c:	6a 00                	push   $0x0
  80372e:	6a 00                	push   $0x0
  803730:	50                   	push   %eax
  803731:	6a 1b                	push   $0x1b
  803733:	e8 37 fd ff ff       	call   80346f <syscall>
  803738:	83 c4 18             	add    $0x18,%esp
}
  80373b:	c9                   	leave  
  80373c:	c3                   	ret    

0080373d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80373d:	55                   	push   %ebp
  80373e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803740:	6a 00                	push   $0x0
  803742:	6a 00                	push   $0x0
  803744:	6a 00                	push   $0x0
  803746:	6a 00                	push   $0x0
  803748:	6a 00                	push   $0x0
  80374a:	6a 05                	push   $0x5
  80374c:	e8 1e fd ff ff       	call   80346f <syscall>
  803751:	83 c4 18             	add    $0x18,%esp
}
  803754:	c9                   	leave  
  803755:	c3                   	ret    

00803756 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803756:	55                   	push   %ebp
  803757:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803759:	6a 00                	push   $0x0
  80375b:	6a 00                	push   $0x0
  80375d:	6a 00                	push   $0x0
  80375f:	6a 00                	push   $0x0
  803761:	6a 00                	push   $0x0
  803763:	6a 06                	push   $0x6
  803765:	e8 05 fd ff ff       	call   80346f <syscall>
  80376a:	83 c4 18             	add    $0x18,%esp
}
  80376d:	c9                   	leave  
  80376e:	c3                   	ret    

0080376f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80376f:	55                   	push   %ebp
  803770:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803772:	6a 00                	push   $0x0
  803774:	6a 00                	push   $0x0
  803776:	6a 00                	push   $0x0
  803778:	6a 00                	push   $0x0
  80377a:	6a 00                	push   $0x0
  80377c:	6a 07                	push   $0x7
  80377e:	e8 ec fc ff ff       	call   80346f <syscall>
  803783:	83 c4 18             	add    $0x18,%esp
}
  803786:	c9                   	leave  
  803787:	c3                   	ret    

00803788 <sys_exit_env>:


void sys_exit_env(void)
{
  803788:	55                   	push   %ebp
  803789:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80378b:	6a 00                	push   $0x0
  80378d:	6a 00                	push   $0x0
  80378f:	6a 00                	push   $0x0
  803791:	6a 00                	push   $0x0
  803793:	6a 00                	push   $0x0
  803795:	6a 1c                	push   $0x1c
  803797:	e8 d3 fc ff ff       	call   80346f <syscall>
  80379c:	83 c4 18             	add    $0x18,%esp
}
  80379f:	90                   	nop
  8037a0:	c9                   	leave  
  8037a1:	c3                   	ret    

008037a2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8037a2:	55                   	push   %ebp
  8037a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8037a5:	6a 00                	push   $0x0
  8037a7:	6a 00                	push   $0x0
  8037a9:	ff 75 10             	pushl  0x10(%ebp)
  8037ac:	ff 75 0c             	pushl  0xc(%ebp)
  8037af:	ff 75 08             	pushl  0x8(%ebp)
  8037b2:	6a 13                	push   $0x13
  8037b4:	e8 b6 fc ff ff       	call   80346f <syscall>
  8037b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8037bc:	90                   	nop
}
  8037bd:	c9                   	leave  
  8037be:	c3                   	ret    

008037bf <sys_rcr2>:
uint32 sys_rcr2()
{
  8037bf:	55                   	push   %ebp
  8037c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8037c2:	6a 00                	push   $0x0
  8037c4:	6a 00                	push   $0x0
  8037c6:	6a 00                	push   $0x0
  8037c8:	6a 00                	push   $0x0
  8037ca:	6a 00                	push   $0x0
  8037cc:	6a 1e                	push   $0x1e
  8037ce:	e8 9c fc ff ff       	call   80346f <syscall>
  8037d3:	83 c4 18             	add    $0x18,%esp
}
  8037d6:	c9                   	leave  
  8037d7:	c3                   	ret    

008037d8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8037d8:	55                   	push   %ebp
  8037d9:	89 e5                	mov    %esp,%ebp
  8037db:	83 ec 04             	sub    $0x4,%esp
  8037de:	8b 45 08             	mov    0x8(%ebp),%eax
  8037e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8037e4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8037e8:	6a 00                	push   $0x0
  8037ea:	6a 00                	push   $0x0
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	50                   	push   %eax
  8037f1:	6a 1f                	push   $0x1f
  8037f3:	e8 77 fc ff ff       	call   80346f <syscall>
  8037f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8037fb:	90                   	nop
}
  8037fc:	c9                   	leave  
  8037fd:	c3                   	ret    

008037fe <rsttst>:
void rsttst()
{
  8037fe:	55                   	push   %ebp
  8037ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803801:	6a 00                	push   $0x0
  803803:	6a 00                	push   $0x0
  803805:	6a 00                	push   $0x0
  803807:	6a 00                	push   $0x0
  803809:	6a 00                	push   $0x0
  80380b:	6a 21                	push   $0x21
  80380d:	e8 5d fc ff ff       	call   80346f <syscall>
  803812:	83 c4 18             	add    $0x18,%esp
	return ;
  803815:	90                   	nop
}
  803816:	c9                   	leave  
  803817:	c3                   	ret    

00803818 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803818:	55                   	push   %ebp
  803819:	89 e5                	mov    %esp,%ebp
  80381b:	83 ec 04             	sub    $0x4,%esp
  80381e:	8b 45 14             	mov    0x14(%ebp),%eax
  803821:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803824:	8b 55 18             	mov    0x18(%ebp),%edx
  803827:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80382b:	52                   	push   %edx
  80382c:	50                   	push   %eax
  80382d:	ff 75 10             	pushl  0x10(%ebp)
  803830:	ff 75 0c             	pushl  0xc(%ebp)
  803833:	ff 75 08             	pushl  0x8(%ebp)
  803836:	6a 20                	push   $0x20
  803838:	e8 32 fc ff ff       	call   80346f <syscall>
  80383d:	83 c4 18             	add    $0x18,%esp
	return ;
  803840:	90                   	nop
}
  803841:	c9                   	leave  
  803842:	c3                   	ret    

00803843 <chktst>:
void chktst(uint32 n)
{
  803843:	55                   	push   %ebp
  803844:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803846:	6a 00                	push   $0x0
  803848:	6a 00                	push   $0x0
  80384a:	6a 00                	push   $0x0
  80384c:	6a 00                	push   $0x0
  80384e:	ff 75 08             	pushl  0x8(%ebp)
  803851:	6a 22                	push   $0x22
  803853:	e8 17 fc ff ff       	call   80346f <syscall>
  803858:	83 c4 18             	add    $0x18,%esp
	return ;
  80385b:	90                   	nop
}
  80385c:	c9                   	leave  
  80385d:	c3                   	ret    

0080385e <inctst>:

void inctst()
{
  80385e:	55                   	push   %ebp
  80385f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803861:	6a 00                	push   $0x0
  803863:	6a 00                	push   $0x0
  803865:	6a 00                	push   $0x0
  803867:	6a 00                	push   $0x0
  803869:	6a 00                	push   $0x0
  80386b:	6a 23                	push   $0x23
  80386d:	e8 fd fb ff ff       	call   80346f <syscall>
  803872:	83 c4 18             	add    $0x18,%esp
	return ;
  803875:	90                   	nop
}
  803876:	c9                   	leave  
  803877:	c3                   	ret    

00803878 <gettst>:
uint32 gettst()
{
  803878:	55                   	push   %ebp
  803879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80387b:	6a 00                	push   $0x0
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	6a 00                	push   $0x0
  803885:	6a 24                	push   $0x24
  803887:	e8 e3 fb ff ff       	call   80346f <syscall>
  80388c:	83 c4 18             	add    $0x18,%esp
}
  80388f:	c9                   	leave  
  803890:	c3                   	ret    

00803891 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803891:	55                   	push   %ebp
  803892:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803894:	6a 00                	push   $0x0
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 00                	push   $0x0
  80389e:	6a 25                	push   $0x25
  8038a0:	e8 ca fb ff ff       	call   80346f <syscall>
  8038a5:	83 c4 18             	add    $0x18,%esp
  8038a8:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  8038ad:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  8038b2:	c9                   	leave  
  8038b3:	c3                   	ret    

008038b4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8038b4:	55                   	push   %ebp
  8038b5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8038b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8038ba:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8038bf:	6a 00                	push   $0x0
  8038c1:	6a 00                	push   $0x0
  8038c3:	6a 00                	push   $0x0
  8038c5:	6a 00                	push   $0x0
  8038c7:	ff 75 08             	pushl  0x8(%ebp)
  8038ca:	6a 26                	push   $0x26
  8038cc:	e8 9e fb ff ff       	call   80346f <syscall>
  8038d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8038d4:	90                   	nop
}
  8038d5:	c9                   	leave  
  8038d6:	c3                   	ret    

008038d7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8038d7:	55                   	push   %ebp
  8038d8:	89 e5                	mov    %esp,%ebp
  8038da:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8038db:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038de:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8038e7:	6a 00                	push   $0x0
  8038e9:	53                   	push   %ebx
  8038ea:	51                   	push   %ecx
  8038eb:	52                   	push   %edx
  8038ec:	50                   	push   %eax
  8038ed:	6a 27                	push   $0x27
  8038ef:	e8 7b fb ff ff       	call   80346f <syscall>
  8038f4:	83 c4 18             	add    $0x18,%esp
}
  8038f7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8038fa:	c9                   	leave  
  8038fb:	c3                   	ret    

008038fc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8038fc:	55                   	push   %ebp
  8038fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8038ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  803902:	8b 45 08             	mov    0x8(%ebp),%eax
  803905:	6a 00                	push   $0x0
  803907:	6a 00                	push   $0x0
  803909:	6a 00                	push   $0x0
  80390b:	52                   	push   %edx
  80390c:	50                   	push   %eax
  80390d:	6a 28                	push   $0x28
  80390f:	e8 5b fb ff ff       	call   80346f <syscall>
  803914:	83 c4 18             	add    $0x18,%esp
}
  803917:	c9                   	leave  
  803918:	c3                   	ret    

00803919 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803919:	55                   	push   %ebp
  80391a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80391c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80391f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803922:	8b 45 08             	mov    0x8(%ebp),%eax
  803925:	6a 00                	push   $0x0
  803927:	51                   	push   %ecx
  803928:	ff 75 10             	pushl  0x10(%ebp)
  80392b:	52                   	push   %edx
  80392c:	50                   	push   %eax
  80392d:	6a 29                	push   $0x29
  80392f:	e8 3b fb ff ff       	call   80346f <syscall>
  803934:	83 c4 18             	add    $0x18,%esp
}
  803937:	c9                   	leave  
  803938:	c3                   	ret    

00803939 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803939:	55                   	push   %ebp
  80393a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80393c:	6a 00                	push   $0x0
  80393e:	6a 00                	push   $0x0
  803940:	ff 75 10             	pushl  0x10(%ebp)
  803943:	ff 75 0c             	pushl  0xc(%ebp)
  803946:	ff 75 08             	pushl  0x8(%ebp)
  803949:	6a 12                	push   $0x12
  80394b:	e8 1f fb ff ff       	call   80346f <syscall>
  803950:	83 c4 18             	add    $0x18,%esp
	return ;
  803953:	90                   	nop
}
  803954:	c9                   	leave  
  803955:	c3                   	ret    

00803956 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803956:	55                   	push   %ebp
  803957:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803959:	8b 55 0c             	mov    0xc(%ebp),%edx
  80395c:	8b 45 08             	mov    0x8(%ebp),%eax
  80395f:	6a 00                	push   $0x0
  803961:	6a 00                	push   $0x0
  803963:	6a 00                	push   $0x0
  803965:	52                   	push   %edx
  803966:	50                   	push   %eax
  803967:	6a 2a                	push   $0x2a
  803969:	e8 01 fb ff ff       	call   80346f <syscall>
  80396e:	83 c4 18             	add    $0x18,%esp
	return;
  803971:	90                   	nop
}
  803972:	c9                   	leave  
  803973:	c3                   	ret    

00803974 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803974:	55                   	push   %ebp
  803975:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803977:	6a 00                	push   $0x0
  803979:	6a 00                	push   $0x0
  80397b:	6a 00                	push   $0x0
  80397d:	6a 00                	push   $0x0
  80397f:	6a 00                	push   $0x0
  803981:	6a 2b                	push   $0x2b
  803983:	e8 e7 fa ff ff       	call   80346f <syscall>
  803988:	83 c4 18             	add    $0x18,%esp
}
  80398b:	c9                   	leave  
  80398c:	c3                   	ret    

0080398d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80398d:	55                   	push   %ebp
  80398e:	89 e5                	mov    %esp,%ebp
  803990:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803993:	83 ec 04             	sub    $0x4,%esp
  803996:	68 18 54 80 00       	push   $0x805418
  80399b:	68 0a 01 00 00       	push   $0x10a
  8039a0:	68 28 54 80 00       	push   $0x805428
  8039a5:	e8 39 e1 ff ff       	call   801ae3 <_panic>

008039aa <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8039aa:	55                   	push   %ebp
  8039ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8039ad:	6a 00                	push   $0x0
  8039af:	6a 00                	push   $0x0
  8039b1:	6a 00                	push   $0x0
  8039b3:	ff 75 0c             	pushl  0xc(%ebp)
  8039b6:	ff 75 08             	pushl  0x8(%ebp)
  8039b9:	6a 33                	push   $0x33
  8039bb:	e8 af fa ff ff       	call   80346f <syscall>
  8039c0:	83 c4 18             	add    $0x18,%esp
	return;
  8039c3:	90                   	nop
}
  8039c4:	c9                   	leave  
  8039c5:	c3                   	ret    

008039c6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8039c6:	55                   	push   %ebp
  8039c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8039c9:	6a 00                	push   $0x0
  8039cb:	6a 00                	push   $0x0
  8039cd:	6a 00                	push   $0x0
  8039cf:	ff 75 0c             	pushl  0xc(%ebp)
  8039d2:	ff 75 08             	pushl  0x8(%ebp)
  8039d5:	6a 34                	push   $0x34
  8039d7:	e8 93 fa ff ff       	call   80346f <syscall>
  8039dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8039df:	90                   	nop
}
  8039e0:	c9                   	leave  
  8039e1:	c3                   	ret    

008039e2 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8039e2:	55                   	push   %ebp
  8039e3:	89 e5                	mov    %esp,%ebp
  8039e5:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8039e8:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8039ef:	eb 36                	jmp    803a27 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8039f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8039f4:	c1 e0 04             	shl    $0x4,%eax
  8039f7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8039fc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a05:	c1 e0 04             	shl    $0x4,%eax
  803a08:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803a0d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a16:	c1 e0 04             	shl    $0x4,%eax
  803a19:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803a24:	ff 45 fc             	incl   -0x4(%ebp)
  803a27:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803a2b:	7e c4                	jle    8039f1 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803a2d:	90                   	nop
  803a2e:	c9                   	leave  
  803a2f:	c3                   	ret    

00803a30 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803a30:	55                   	push   %ebp
  803a31:	89 e5                	mov    %esp,%ebp
  803a33:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a36:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803a3d:	eb 24                	jmp    803a63 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803a3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a42:	c1 e0 04             	shl    $0x4,%eax
  803a45:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a4a:	8b 00                	mov    (%eax),%eax
  803a4c:	83 ec 04             	sub    $0x4,%esp
  803a4f:	50                   	push   %eax
  803a50:	ff 75 f4             	pushl  -0xc(%ebp)
  803a53:	68 38 54 80 00       	push   $0x805438
  803a58:	e8 54 e3 ff ff       	call   801db1 <cprintf>
  803a5d:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a60:	ff 45 f4             	incl   -0xc(%ebp)
  803a63:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803a67:	7e d6                	jle    803a3f <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803a69:	90                   	nop
  803a6a:	c9                   	leave  
  803a6b:	c3                   	ret    

00803a6c <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803a6c:	55                   	push   %ebp
  803a6d:	89 e5                	mov    %esp,%ebp
  803a6f:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803a72:	8b 45 08             	mov    0x8(%ebp),%eax
  803a75:	83 e8 0a             	sub    $0xa,%eax
  803a78:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803a7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a7e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803a81:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803a84:	8a 00                	mov    (%eax),%al
  803a86:	0f b6 c0             	movzbl %al,%eax
  803a89:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803a8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a8f:	ba 01 00 00 00       	mov    $0x1,%edx
  803a94:	88 c1                	mov    %al,%cl
  803a96:	d3 e2                	shl    %cl,%edx
  803a98:	89 d0                	mov    %edx,%eax

}
  803a9a:	c9                   	leave  
  803a9b:	c3                   	ret    

00803a9c <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803a9c:	55                   	push   %ebp
  803a9d:	89 e5                	mov    %esp,%ebp
  803a9f:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803aa2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803aa6:	75 0a                	jne    803ab2 <alloc_block+0x16>
  803aa8:	b8 00 00 00 00       	mov    $0x0,%eax
  803aad:	e9 9e 04 00 00       	jmp    803f50 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  803ab5:	83 c0 0a             	add    $0xa,%eax
  803ab8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803abb:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803ac2:	eb 1e                	jmp    803ae2 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803ac4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ac7:	ba 01 00 00 00       	mov    $0x1,%edx
  803acc:	88 c1                	mov    %al,%cl
  803ace:	d3 e2                	shl    %cl,%edx
  803ad0:	89 d0                	mov    %edx,%eax
  803ad2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ad5:	72 08                	jb     803adf <alloc_block+0x43>
			level=i;
  803ad7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ada:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803add:	eb 09                	jmp    803ae8 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803adf:	ff 45 f0             	incl   -0x10(%ebp)
  803ae2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803ae6:	7e dc                	jle    803ac4 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803ae8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803aef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803af5:	eb 23                	jmp    803b1a <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803af7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803afa:	c1 e0 04             	shl    $0x4,%eax
  803afd:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803b02:	8b 00                	mov    (%eax),%eax
  803b04:	85 c0                	test   %eax,%eax
  803b06:	74 0f                	je     803b17 <alloc_block+0x7b>
			found = 1;
  803b08:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803b0f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b12:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803b15:	eb 09                	jmp    803b20 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803b17:	ff 45 e4             	incl   -0x1c(%ebp)
  803b1a:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803b1e:	7e d7                	jle    803af7 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803b20:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b24:	0f 85 4e 03 00 00    	jne    803e78 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803b2a:	e8 f7 f2 ff ff       	call   802e26 <create_buddy_space>
  803b2f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803b32:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803b36:	75 0a                	jne    803b42 <alloc_block+0xa6>
  803b38:	b8 00 00 00 00       	mov    $0x0,%eax
  803b3d:	e9 0e 04 00 00       	jmp    803f50 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803b42:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b45:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803b48:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b4b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803b4e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803b51:	05 00 08 00 00       	add    $0x800,%eax
  803b56:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803b59:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803b5c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803b5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b62:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803b66:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b69:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803b6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b6f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803b73:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b76:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803b79:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803b7d:	75 14                	jne    803b93 <alloc_block+0xf7>
  803b7f:	83 ec 04             	sub    $0x4,%esp
  803b82:	68 48 54 80 00       	push   $0x805448
  803b87:	6a 5a                	push   $0x5a
  803b89:	68 6b 54 80 00       	push   $0x80546b
  803b8e:	e8 50 df ff ff       	call   801ae3 <_panic>
  803b93:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803b99:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b9c:	89 50 02             	mov    %edx,0x2(%eax)
  803b9f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ba2:	8b 40 02             	mov    0x2(%eax),%eax
  803ba5:	85 c0                	test   %eax,%eax
  803ba7:	74 0d                	je     803bb6 <alloc_block+0x11a>
  803ba9:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803bae:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803bb1:	89 50 06             	mov    %edx,0x6(%eax)
  803bb4:	eb 08                	jmp    803bbe <alloc_block+0x122>
  803bb6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bb9:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803bbe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bc1:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803bc6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bc9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803bd0:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803bd5:	40                   	inc    %eax
  803bd6:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803bdb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803bdf:	75 14                	jne    803bf5 <alloc_block+0x159>
  803be1:	83 ec 04             	sub    $0x4,%esp
  803be4:	68 48 54 80 00       	push   $0x805448
  803be9:	6a 5b                	push   $0x5b
  803beb:	68 6b 54 80 00       	push   $0x80546b
  803bf0:	e8 ee de ff ff       	call   801ae3 <_panic>
  803bf5:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803bfb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803bfe:	89 50 02             	mov    %edx,0x2(%eax)
  803c01:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c04:	8b 40 02             	mov    0x2(%eax),%eax
  803c07:	85 c0                	test   %eax,%eax
  803c09:	74 0d                	je     803c18 <alloc_block+0x17c>
  803c0b:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803c10:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c13:	89 50 06             	mov    %edx,0x6(%eax)
  803c16:	eb 08                	jmp    803c20 <alloc_block+0x184>
  803c18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c1b:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803c20:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c23:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803c28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c32:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803c37:	40                   	inc    %eax
  803c38:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803c3d:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803c44:	e9 2f 02 00 00       	jmp    803e78 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803c49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c4c:	c1 e0 04             	shl    $0x4,%eax
  803c4f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c54:	8b 00                	mov    (%eax),%eax
  803c56:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803c59:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803c5d:	75 14                	jne    803c73 <alloc_block+0x1d7>
  803c5f:	83 ec 04             	sub    $0x4,%esp
  803c62:	68 83 54 80 00       	push   $0x805483
  803c67:	6a 62                	push   $0x62
  803c69:	68 6b 54 80 00       	push   $0x80546b
  803c6e:	e8 70 de ff ff       	call   801ae3 <_panic>
  803c73:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c76:	8b 40 02             	mov    0x2(%eax),%eax
  803c79:	85 c0                	test   %eax,%eax
  803c7b:	74 11                	je     803c8e <alloc_block+0x1f2>
  803c7d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c80:	8b 40 02             	mov    0x2(%eax),%eax
  803c83:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803c86:	8b 52 06             	mov    0x6(%edx),%edx
  803c89:	89 50 06             	mov    %edx,0x6(%eax)
  803c8c:	eb 14                	jmp    803ca2 <alloc_block+0x206>
  803c8e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c91:	8b 40 06             	mov    0x6(%eax),%eax
  803c94:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803c97:	c1 e2 04             	shl    $0x4,%edx
  803c9a:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ca0:	89 02                	mov    %eax,(%edx)
  803ca2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ca5:	8b 40 06             	mov    0x6(%eax),%eax
  803ca8:	85 c0                	test   %eax,%eax
  803caa:	74 11                	je     803cbd <alloc_block+0x221>
  803cac:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803caf:	8b 40 06             	mov    0x6(%eax),%eax
  803cb2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803cb5:	8b 52 02             	mov    0x2(%edx),%edx
  803cb8:	89 50 02             	mov    %edx,0x2(%eax)
  803cbb:	eb 14                	jmp    803cd1 <alloc_block+0x235>
  803cbd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cc0:	8b 40 02             	mov    0x2(%eax),%eax
  803cc3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803cc6:	c1 e2 04             	shl    $0x4,%edx
  803cc9:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803ccf:	89 02                	mov    %eax,(%edx)
  803cd1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cd4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803cdb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cde:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ce5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ce8:	c1 e0 04             	shl    $0x4,%eax
  803ceb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803cf0:	8b 00                	mov    (%eax),%eax
  803cf2:	8d 50 ff             	lea    -0x1(%eax),%edx
  803cf5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803cf8:	c1 e0 04             	shl    $0x4,%eax
  803cfb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d00:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803d02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d05:	48                   	dec    %eax
  803d06:	ba 01 00 00 00       	mov    $0x1,%edx
  803d0b:	88 c1                	mov    %al,%cl
  803d0d:	d3 e2                	shl    %cl,%edx
  803d0f:	89 d0                	mov    %edx,%eax
  803d11:	89 c2                	mov    %eax,%edx
  803d13:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d16:	31 d0                	xor    %edx,%eax
  803d18:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803d1b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d1e:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803d21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d24:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d27:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d2a:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803d2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d2f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803d33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d36:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803d3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d3d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d40:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d43:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803d45:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803d49:	75 14                	jne    803d5f <alloc_block+0x2c3>
  803d4b:	83 ec 04             	sub    $0x4,%esp
  803d4e:	68 48 54 80 00       	push   $0x805448
  803d53:	6a 69                	push   $0x69
  803d55:	68 6b 54 80 00       	push   $0x80546b
  803d5a:	e8 84 dd ff ff       	call   801ae3 <_panic>
  803d5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d62:	48                   	dec    %eax
  803d63:	c1 e0 04             	shl    $0x4,%eax
  803d66:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d6b:	8b 10                	mov    (%eax),%edx
  803d6d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d70:	89 50 02             	mov    %edx,0x2(%eax)
  803d73:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d76:	8b 40 02             	mov    0x2(%eax),%eax
  803d79:	85 c0                	test   %eax,%eax
  803d7b:	74 16                	je     803d93 <alloc_block+0x2f7>
  803d7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d80:	48                   	dec    %eax
  803d81:	c1 e0 04             	shl    $0x4,%eax
  803d84:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d89:	8b 00                	mov    (%eax),%eax
  803d8b:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803d8e:	89 50 06             	mov    %edx,0x6(%eax)
  803d91:	eb 12                	jmp    803da5 <alloc_block+0x309>
  803d93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d96:	48                   	dec    %eax
  803d97:	c1 e0 04             	shl    $0x4,%eax
  803d9a:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803da0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803da3:	89 02                	mov    %eax,(%edx)
  803da5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803da8:	48                   	dec    %eax
  803da9:	c1 e0 04             	shl    $0x4,%eax
  803dac:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803db2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803db5:	89 02                	mov    %eax,(%edx)
  803db7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dba:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dc4:	48                   	dec    %eax
  803dc5:	89 c2                	mov    %eax,%edx
  803dc7:	c1 e2 04             	shl    $0x4,%edx
  803dca:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803dd0:	8b 12                	mov    (%edx),%edx
  803dd2:	42                   	inc    %edx
  803dd3:	c1 e0 04             	shl    $0x4,%eax
  803dd6:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ddb:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803ddd:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803de1:	75 14                	jne    803df7 <alloc_block+0x35b>
  803de3:	83 ec 04             	sub    $0x4,%esp
  803de6:	68 48 54 80 00       	push   $0x805448
  803deb:	6a 6a                	push   $0x6a
  803ded:	68 6b 54 80 00       	push   $0x80546b
  803df2:	e8 ec dc ff ff       	call   801ae3 <_panic>
  803df7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dfa:	48                   	dec    %eax
  803dfb:	c1 e0 04             	shl    $0x4,%eax
  803dfe:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e03:	8b 10                	mov    (%eax),%edx
  803e05:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e08:	89 50 02             	mov    %edx,0x2(%eax)
  803e0b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e0e:	8b 40 02             	mov    0x2(%eax),%eax
  803e11:	85 c0                	test   %eax,%eax
  803e13:	74 16                	je     803e2b <alloc_block+0x38f>
  803e15:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e18:	48                   	dec    %eax
  803e19:	c1 e0 04             	shl    $0x4,%eax
  803e1c:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e21:	8b 00                	mov    (%eax),%eax
  803e23:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e26:	89 50 06             	mov    %edx,0x6(%eax)
  803e29:	eb 12                	jmp    803e3d <alloc_block+0x3a1>
  803e2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e2e:	48                   	dec    %eax
  803e2f:	c1 e0 04             	shl    $0x4,%eax
  803e32:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803e38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e3b:	89 02                	mov    %eax,(%edx)
  803e3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e40:	48                   	dec    %eax
  803e41:	c1 e0 04             	shl    $0x4,%eax
  803e44:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803e4a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e4d:	89 02                	mov    %eax,(%edx)
  803e4f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e52:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e5c:	48                   	dec    %eax
  803e5d:	89 c2                	mov    %eax,%edx
  803e5f:	c1 e2 04             	shl    $0x4,%edx
  803e62:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803e68:	8b 12                	mov    (%edx),%edx
  803e6a:	42                   	inc    %edx
  803e6b:	c1 e0 04             	shl    $0x4,%eax
  803e6e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e73:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803e75:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803e78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e7b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803e7e:	0f 87 c5 fd ff ff    	ja     803c49 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803e84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e87:	c1 e0 04             	shl    $0x4,%eax
  803e8a:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e8f:	8b 00                	mov    (%eax),%eax
  803e91:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803e94:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803e98:	75 14                	jne    803eae <alloc_block+0x412>
  803e9a:	83 ec 04             	sub    $0x4,%esp
  803e9d:	68 83 54 80 00       	push   $0x805483
  803ea2:	6a 6e                	push   $0x6e
  803ea4:	68 6b 54 80 00       	push   $0x80546b
  803ea9:	e8 35 dc ff ff       	call   801ae3 <_panic>
  803eae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eb1:	8b 40 02             	mov    0x2(%eax),%eax
  803eb4:	85 c0                	test   %eax,%eax
  803eb6:	74 11                	je     803ec9 <alloc_block+0x42d>
  803eb8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ebb:	8b 40 02             	mov    0x2(%eax),%eax
  803ebe:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ec1:	8b 52 06             	mov    0x6(%edx),%edx
  803ec4:	89 50 06             	mov    %edx,0x6(%eax)
  803ec7:	eb 14                	jmp    803edd <alloc_block+0x441>
  803ec9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ecc:	8b 40 06             	mov    0x6(%eax),%eax
  803ecf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ed2:	c1 e2 04             	shl    $0x4,%edx
  803ed5:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803edb:	89 02                	mov    %eax,(%edx)
  803edd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ee0:	8b 40 06             	mov    0x6(%eax),%eax
  803ee3:	85 c0                	test   %eax,%eax
  803ee5:	74 11                	je     803ef8 <alloc_block+0x45c>
  803ee7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eea:	8b 40 06             	mov    0x6(%eax),%eax
  803eed:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ef0:	8b 52 02             	mov    0x2(%edx),%edx
  803ef3:	89 50 02             	mov    %edx,0x2(%eax)
  803ef6:	eb 14                	jmp    803f0c <alloc_block+0x470>
  803ef8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803efb:	8b 40 02             	mov    0x2(%eax),%eax
  803efe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803f01:	c1 e2 04             	shl    $0x4,%edx
  803f04:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803f0a:	89 02                	mov    %eax,(%edx)
  803f0c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f0f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f16:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f19:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f23:	c1 e0 04             	shl    $0x4,%eax
  803f26:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f2b:	8b 00                	mov    (%eax),%eax
  803f2d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f33:	c1 e0 04             	shl    $0x4,%eax
  803f36:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f3b:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803f3d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f40:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803f44:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f47:	83 c0 0a             	add    $0xa,%eax
  803f4a:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803f4d:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803f50:	c9                   	leave  
  803f51:	c3                   	ret    

00803f52 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803f52:	55                   	push   %ebp
  803f53:	89 e5                	mov    %esp,%ebp
  803f55:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803f58:	8b 45 08             	mov    0x8(%ebp),%eax
  803f5b:	83 e8 0a             	sub    $0xa,%eax
  803f5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803f61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f64:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803f67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f6a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803f6e:	e9 1a 01 00 00       	jmp    80408d <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803f73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f76:	83 c0 0a             	add    $0xa,%eax
  803f79:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803f7c:	ff 75 ec             	pushl  -0x14(%ebp)
  803f7f:	e8 e8 fa ff ff       	call   803a6c <get_block_size>
  803f84:	83 c4 04             	add    $0x4,%esp
  803f87:	33 45 f4             	xor    -0xc(%ebp),%eax
  803f8a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803f8d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803f90:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803f93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f96:	8a 40 01             	mov    0x1(%eax),%al
  803f99:	3c 01                	cmp    $0x1,%al
  803f9b:	0f 85 f9 00 00 00    	jne    80409a <free_block+0x148>
  803fa1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fa4:	8a 10                	mov    (%eax),%dl
  803fa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fa9:	8a 00                	mov    (%eax),%al
  803fab:	38 c2                	cmp    %al,%dl
  803fad:	0f 85 e7 00 00 00    	jne    80409a <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803fb3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fb6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803fb9:	73 06                	jae    803fc1 <free_block+0x6f>
  803fbb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803fc1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803fc5:	75 17                	jne    803fde <free_block+0x8c>
  803fc7:	83 ec 04             	sub    $0x4,%esp
  803fca:	68 83 54 80 00       	push   $0x805483
  803fcf:	68 83 00 00 00       	push   $0x83
  803fd4:	68 6b 54 80 00       	push   $0x80546b
  803fd9:	e8 05 db ff ff       	call   801ae3 <_panic>
  803fde:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fe1:	8b 40 02             	mov    0x2(%eax),%eax
  803fe4:	85 c0                	test   %eax,%eax
  803fe6:	74 11                	je     803ff9 <free_block+0xa7>
  803fe8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803feb:	8b 40 02             	mov    0x2(%eax),%eax
  803fee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803ff1:	8b 52 06             	mov    0x6(%edx),%edx
  803ff4:	89 50 06             	mov    %edx,0x6(%eax)
  803ff7:	eb 19                	jmp    804012 <free_block+0xc0>
  803ff9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ffc:	8a 00                	mov    (%eax),%al
  803ffe:	0f b6 d0             	movzbl %al,%edx
  804001:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804004:	8b 40 06             	mov    0x6(%eax),%eax
  804007:	c1 e2 04             	shl    $0x4,%edx
  80400a:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804010:	89 02                	mov    %eax,(%edx)
  804012:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804015:	8b 40 06             	mov    0x6(%eax),%eax
  804018:	85 c0                	test   %eax,%eax
  80401a:	74 11                	je     80402d <free_block+0xdb>
  80401c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80401f:	8b 40 06             	mov    0x6(%eax),%eax
  804022:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804025:	8b 52 02             	mov    0x2(%edx),%edx
  804028:	89 50 02             	mov    %edx,0x2(%eax)
  80402b:	eb 19                	jmp    804046 <free_block+0xf4>
  80402d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804030:	8a 00                	mov    (%eax),%al
  804032:	0f b6 d0             	movzbl %al,%edx
  804035:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804038:	8b 40 02             	mov    0x2(%eax),%eax
  80403b:	c1 e2 04             	shl    $0x4,%edx
  80403e:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804044:	89 02                	mov    %eax,(%edx)
  804046:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804049:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804050:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804053:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80405a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80405d:	8a 00                	mov    (%eax),%al
  80405f:	0f b6 c0             	movzbl %al,%eax
  804062:	89 c2                	mov    %eax,%edx
  804064:	c1 e2 04             	shl    $0x4,%edx
  804067:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80406d:	8b 12                	mov    (%edx),%edx
  80406f:	4a                   	dec    %edx
  804070:	c1 e0 04             	shl    $0x4,%eax
  804073:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804078:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80407a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80407d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804080:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804083:	8a 00                	mov    (%eax),%al
  804085:	8d 50 01             	lea    0x1(%eax),%edx
  804088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80408b:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80408d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804090:	8a 00                	mov    (%eax),%al
  804092:	3c 0b                	cmp    $0xb,%al
  804094:	0f 86 d9 fe ff ff    	jbe    803f73 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80409a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80409d:	8a 00                	mov    (%eax),%al
  80409f:	3c 0b                	cmp    $0xb,%al
  8040a1:	76 1c                	jbe    8040bf <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8040a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040a6:	83 c0 0a             	add    $0xa,%eax
  8040a9:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8040ac:	83 ec 0c             	sub    $0xc,%esp
  8040af:	ff 75 e0             	pushl  -0x20(%ebp)
  8040b2:	e8 b9 ed ff ff       	call   802e70 <delete_buddy_space>
  8040b7:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8040ba:	e9 af 00 00 00       	jmp    80416e <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8040bf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8040c3:	75 17                	jne    8040dc <free_block+0x18a>
  8040c5:	83 ec 04             	sub    $0x4,%esp
  8040c8:	68 48 54 80 00       	push   $0x805448
  8040cd:	68 8d 00 00 00       	push   $0x8d
  8040d2:	68 6b 54 80 00       	push   $0x80546b
  8040d7:	e8 07 da ff ff       	call   801ae3 <_panic>
  8040dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040df:	8a 00                	mov    (%eax),%al
  8040e1:	0f b6 c0             	movzbl %al,%eax
  8040e4:	c1 e0 04             	shl    $0x4,%eax
  8040e7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040ec:	8b 10                	mov    (%eax),%edx
  8040ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f1:	89 50 02             	mov    %edx,0x2(%eax)
  8040f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f7:	8b 40 02             	mov    0x2(%eax),%eax
  8040fa:	85 c0                	test   %eax,%eax
  8040fc:	74 1a                	je     804118 <free_block+0x1c6>
  8040fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804101:	8a 00                	mov    (%eax),%al
  804103:	0f b6 c0             	movzbl %al,%eax
  804106:	c1 e0 04             	shl    $0x4,%eax
  804109:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80410e:	8b 00                	mov    (%eax),%eax
  804110:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804113:	89 50 06             	mov    %edx,0x6(%eax)
  804116:	eb 16                	jmp    80412e <free_block+0x1dc>
  804118:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80411b:	8a 00                	mov    (%eax),%al
  80411d:	0f b6 c0             	movzbl %al,%eax
  804120:	c1 e0 04             	shl    $0x4,%eax
  804123:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804129:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80412c:	89 02                	mov    %eax,(%edx)
  80412e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804131:	8a 00                	mov    (%eax),%al
  804133:	0f b6 c0             	movzbl %al,%eax
  804136:	c1 e0 04             	shl    $0x4,%eax
  804139:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80413f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804142:	89 02                	mov    %eax,(%edx)
  804144:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804147:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80414e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804151:	8a 00                	mov    (%eax),%al
  804153:	0f b6 c0             	movzbl %al,%eax
  804156:	89 c2                	mov    %eax,%edx
  804158:	c1 e2 04             	shl    $0x4,%edx
  80415b:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804161:	8b 12                	mov    (%edx),%edx
  804163:	42                   	inc    %edx
  804164:	c1 e0 04             	shl    $0x4,%eax
  804167:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80416c:	89 10                	mov    %edx,(%eax)
}
  80416e:	90                   	nop
  80416f:	c9                   	leave  
  804170:	c3                   	ret    

00804171 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804171:	55                   	push   %ebp
  804172:	89 e5                	mov    %esp,%ebp
  804174:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804177:	83 ec 04             	sub    $0x4,%esp
  80417a:	68 a4 54 80 00       	push   $0x8054a4
  80417f:	68 9c 00 00 00       	push   $0x9c
  804184:	68 6b 54 80 00       	push   $0x80546b
  804189:	e8 55 d9 ff ff       	call   801ae3 <_panic>
  80418e:	66 90                	xchg   %ax,%ax

00804190 <__udivdi3>:
  804190:	55                   	push   %ebp
  804191:	57                   	push   %edi
  804192:	56                   	push   %esi
  804193:	53                   	push   %ebx
  804194:	83 ec 1c             	sub    $0x1c,%esp
  804197:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80419b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80419f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8041a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8041a7:	89 ca                	mov    %ecx,%edx
  8041a9:	89 f8                	mov    %edi,%eax
  8041ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8041af:	85 f6                	test   %esi,%esi
  8041b1:	75 2d                	jne    8041e0 <__udivdi3+0x50>
  8041b3:	39 cf                	cmp    %ecx,%edi
  8041b5:	77 65                	ja     80421c <__udivdi3+0x8c>
  8041b7:	89 fd                	mov    %edi,%ebp
  8041b9:	85 ff                	test   %edi,%edi
  8041bb:	75 0b                	jne    8041c8 <__udivdi3+0x38>
  8041bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8041c2:	31 d2                	xor    %edx,%edx
  8041c4:	f7 f7                	div    %edi
  8041c6:	89 c5                	mov    %eax,%ebp
  8041c8:	31 d2                	xor    %edx,%edx
  8041ca:	89 c8                	mov    %ecx,%eax
  8041cc:	f7 f5                	div    %ebp
  8041ce:	89 c1                	mov    %eax,%ecx
  8041d0:	89 d8                	mov    %ebx,%eax
  8041d2:	f7 f5                	div    %ebp
  8041d4:	89 cf                	mov    %ecx,%edi
  8041d6:	89 fa                	mov    %edi,%edx
  8041d8:	83 c4 1c             	add    $0x1c,%esp
  8041db:	5b                   	pop    %ebx
  8041dc:	5e                   	pop    %esi
  8041dd:	5f                   	pop    %edi
  8041de:	5d                   	pop    %ebp
  8041df:	c3                   	ret    
  8041e0:	39 ce                	cmp    %ecx,%esi
  8041e2:	77 28                	ja     80420c <__udivdi3+0x7c>
  8041e4:	0f bd fe             	bsr    %esi,%edi
  8041e7:	83 f7 1f             	xor    $0x1f,%edi
  8041ea:	75 40                	jne    80422c <__udivdi3+0x9c>
  8041ec:	39 ce                	cmp    %ecx,%esi
  8041ee:	72 0a                	jb     8041fa <__udivdi3+0x6a>
  8041f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8041f4:	0f 87 9e 00 00 00    	ja     804298 <__udivdi3+0x108>
  8041fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8041ff:	89 fa                	mov    %edi,%edx
  804201:	83 c4 1c             	add    $0x1c,%esp
  804204:	5b                   	pop    %ebx
  804205:	5e                   	pop    %esi
  804206:	5f                   	pop    %edi
  804207:	5d                   	pop    %ebp
  804208:	c3                   	ret    
  804209:	8d 76 00             	lea    0x0(%esi),%esi
  80420c:	31 ff                	xor    %edi,%edi
  80420e:	31 c0                	xor    %eax,%eax
  804210:	89 fa                	mov    %edi,%edx
  804212:	83 c4 1c             	add    $0x1c,%esp
  804215:	5b                   	pop    %ebx
  804216:	5e                   	pop    %esi
  804217:	5f                   	pop    %edi
  804218:	5d                   	pop    %ebp
  804219:	c3                   	ret    
  80421a:	66 90                	xchg   %ax,%ax
  80421c:	89 d8                	mov    %ebx,%eax
  80421e:	f7 f7                	div    %edi
  804220:	31 ff                	xor    %edi,%edi
  804222:	89 fa                	mov    %edi,%edx
  804224:	83 c4 1c             	add    $0x1c,%esp
  804227:	5b                   	pop    %ebx
  804228:	5e                   	pop    %esi
  804229:	5f                   	pop    %edi
  80422a:	5d                   	pop    %ebp
  80422b:	c3                   	ret    
  80422c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804231:	89 eb                	mov    %ebp,%ebx
  804233:	29 fb                	sub    %edi,%ebx
  804235:	89 f9                	mov    %edi,%ecx
  804237:	d3 e6                	shl    %cl,%esi
  804239:	89 c5                	mov    %eax,%ebp
  80423b:	88 d9                	mov    %bl,%cl
  80423d:	d3 ed                	shr    %cl,%ebp
  80423f:	89 e9                	mov    %ebp,%ecx
  804241:	09 f1                	or     %esi,%ecx
  804243:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804247:	89 f9                	mov    %edi,%ecx
  804249:	d3 e0                	shl    %cl,%eax
  80424b:	89 c5                	mov    %eax,%ebp
  80424d:	89 d6                	mov    %edx,%esi
  80424f:	88 d9                	mov    %bl,%cl
  804251:	d3 ee                	shr    %cl,%esi
  804253:	89 f9                	mov    %edi,%ecx
  804255:	d3 e2                	shl    %cl,%edx
  804257:	8b 44 24 08          	mov    0x8(%esp),%eax
  80425b:	88 d9                	mov    %bl,%cl
  80425d:	d3 e8                	shr    %cl,%eax
  80425f:	09 c2                	or     %eax,%edx
  804261:	89 d0                	mov    %edx,%eax
  804263:	89 f2                	mov    %esi,%edx
  804265:	f7 74 24 0c          	divl   0xc(%esp)
  804269:	89 d6                	mov    %edx,%esi
  80426b:	89 c3                	mov    %eax,%ebx
  80426d:	f7 e5                	mul    %ebp
  80426f:	39 d6                	cmp    %edx,%esi
  804271:	72 19                	jb     80428c <__udivdi3+0xfc>
  804273:	74 0b                	je     804280 <__udivdi3+0xf0>
  804275:	89 d8                	mov    %ebx,%eax
  804277:	31 ff                	xor    %edi,%edi
  804279:	e9 58 ff ff ff       	jmp    8041d6 <__udivdi3+0x46>
  80427e:	66 90                	xchg   %ax,%ax
  804280:	8b 54 24 08          	mov    0x8(%esp),%edx
  804284:	89 f9                	mov    %edi,%ecx
  804286:	d3 e2                	shl    %cl,%edx
  804288:	39 c2                	cmp    %eax,%edx
  80428a:	73 e9                	jae    804275 <__udivdi3+0xe5>
  80428c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80428f:	31 ff                	xor    %edi,%edi
  804291:	e9 40 ff ff ff       	jmp    8041d6 <__udivdi3+0x46>
  804296:	66 90                	xchg   %ax,%ax
  804298:	31 c0                	xor    %eax,%eax
  80429a:	e9 37 ff ff ff       	jmp    8041d6 <__udivdi3+0x46>
  80429f:	90                   	nop

008042a0 <__umoddi3>:
  8042a0:	55                   	push   %ebp
  8042a1:	57                   	push   %edi
  8042a2:	56                   	push   %esi
  8042a3:	53                   	push   %ebx
  8042a4:	83 ec 1c             	sub    $0x1c,%esp
  8042a7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8042ab:	8b 74 24 34          	mov    0x34(%esp),%esi
  8042af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8042b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8042b7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8042bb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8042bf:	89 f3                	mov    %esi,%ebx
  8042c1:	89 fa                	mov    %edi,%edx
  8042c3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8042c7:	89 34 24             	mov    %esi,(%esp)
  8042ca:	85 c0                	test   %eax,%eax
  8042cc:	75 1a                	jne    8042e8 <__umoddi3+0x48>
  8042ce:	39 f7                	cmp    %esi,%edi
  8042d0:	0f 86 a2 00 00 00    	jbe    804378 <__umoddi3+0xd8>
  8042d6:	89 c8                	mov    %ecx,%eax
  8042d8:	89 f2                	mov    %esi,%edx
  8042da:	f7 f7                	div    %edi
  8042dc:	89 d0                	mov    %edx,%eax
  8042de:	31 d2                	xor    %edx,%edx
  8042e0:	83 c4 1c             	add    $0x1c,%esp
  8042e3:	5b                   	pop    %ebx
  8042e4:	5e                   	pop    %esi
  8042e5:	5f                   	pop    %edi
  8042e6:	5d                   	pop    %ebp
  8042e7:	c3                   	ret    
  8042e8:	39 f0                	cmp    %esi,%eax
  8042ea:	0f 87 ac 00 00 00    	ja     80439c <__umoddi3+0xfc>
  8042f0:	0f bd e8             	bsr    %eax,%ebp
  8042f3:	83 f5 1f             	xor    $0x1f,%ebp
  8042f6:	0f 84 ac 00 00 00    	je     8043a8 <__umoddi3+0x108>
  8042fc:	bf 20 00 00 00       	mov    $0x20,%edi
  804301:	29 ef                	sub    %ebp,%edi
  804303:	89 fe                	mov    %edi,%esi
  804305:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804309:	89 e9                	mov    %ebp,%ecx
  80430b:	d3 e0                	shl    %cl,%eax
  80430d:	89 d7                	mov    %edx,%edi
  80430f:	89 f1                	mov    %esi,%ecx
  804311:	d3 ef                	shr    %cl,%edi
  804313:	09 c7                	or     %eax,%edi
  804315:	89 e9                	mov    %ebp,%ecx
  804317:	d3 e2                	shl    %cl,%edx
  804319:	89 14 24             	mov    %edx,(%esp)
  80431c:	89 d8                	mov    %ebx,%eax
  80431e:	d3 e0                	shl    %cl,%eax
  804320:	89 c2                	mov    %eax,%edx
  804322:	8b 44 24 08          	mov    0x8(%esp),%eax
  804326:	d3 e0                	shl    %cl,%eax
  804328:	89 44 24 04          	mov    %eax,0x4(%esp)
  80432c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804330:	89 f1                	mov    %esi,%ecx
  804332:	d3 e8                	shr    %cl,%eax
  804334:	09 d0                	or     %edx,%eax
  804336:	d3 eb                	shr    %cl,%ebx
  804338:	89 da                	mov    %ebx,%edx
  80433a:	f7 f7                	div    %edi
  80433c:	89 d3                	mov    %edx,%ebx
  80433e:	f7 24 24             	mull   (%esp)
  804341:	89 c6                	mov    %eax,%esi
  804343:	89 d1                	mov    %edx,%ecx
  804345:	39 d3                	cmp    %edx,%ebx
  804347:	0f 82 87 00 00 00    	jb     8043d4 <__umoddi3+0x134>
  80434d:	0f 84 91 00 00 00    	je     8043e4 <__umoddi3+0x144>
  804353:	8b 54 24 04          	mov    0x4(%esp),%edx
  804357:	29 f2                	sub    %esi,%edx
  804359:	19 cb                	sbb    %ecx,%ebx
  80435b:	89 d8                	mov    %ebx,%eax
  80435d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804361:	d3 e0                	shl    %cl,%eax
  804363:	89 e9                	mov    %ebp,%ecx
  804365:	d3 ea                	shr    %cl,%edx
  804367:	09 d0                	or     %edx,%eax
  804369:	89 e9                	mov    %ebp,%ecx
  80436b:	d3 eb                	shr    %cl,%ebx
  80436d:	89 da                	mov    %ebx,%edx
  80436f:	83 c4 1c             	add    $0x1c,%esp
  804372:	5b                   	pop    %ebx
  804373:	5e                   	pop    %esi
  804374:	5f                   	pop    %edi
  804375:	5d                   	pop    %ebp
  804376:	c3                   	ret    
  804377:	90                   	nop
  804378:	89 fd                	mov    %edi,%ebp
  80437a:	85 ff                	test   %edi,%edi
  80437c:	75 0b                	jne    804389 <__umoddi3+0xe9>
  80437e:	b8 01 00 00 00       	mov    $0x1,%eax
  804383:	31 d2                	xor    %edx,%edx
  804385:	f7 f7                	div    %edi
  804387:	89 c5                	mov    %eax,%ebp
  804389:	89 f0                	mov    %esi,%eax
  80438b:	31 d2                	xor    %edx,%edx
  80438d:	f7 f5                	div    %ebp
  80438f:	89 c8                	mov    %ecx,%eax
  804391:	f7 f5                	div    %ebp
  804393:	89 d0                	mov    %edx,%eax
  804395:	e9 44 ff ff ff       	jmp    8042de <__umoddi3+0x3e>
  80439a:	66 90                	xchg   %ax,%ax
  80439c:	89 c8                	mov    %ecx,%eax
  80439e:	89 f2                	mov    %esi,%edx
  8043a0:	83 c4 1c             	add    $0x1c,%esp
  8043a3:	5b                   	pop    %ebx
  8043a4:	5e                   	pop    %esi
  8043a5:	5f                   	pop    %edi
  8043a6:	5d                   	pop    %ebp
  8043a7:	c3                   	ret    
  8043a8:	3b 04 24             	cmp    (%esp),%eax
  8043ab:	72 06                	jb     8043b3 <__umoddi3+0x113>
  8043ad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8043b1:	77 0f                	ja     8043c2 <__umoddi3+0x122>
  8043b3:	89 f2                	mov    %esi,%edx
  8043b5:	29 f9                	sub    %edi,%ecx
  8043b7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8043bb:	89 14 24             	mov    %edx,(%esp)
  8043be:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8043c2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8043c6:	8b 14 24             	mov    (%esp),%edx
  8043c9:	83 c4 1c             	add    $0x1c,%esp
  8043cc:	5b                   	pop    %ebx
  8043cd:	5e                   	pop    %esi
  8043ce:	5f                   	pop    %edi
  8043cf:	5d                   	pop    %ebp
  8043d0:	c3                   	ret    
  8043d1:	8d 76 00             	lea    0x0(%esi),%esi
  8043d4:	2b 04 24             	sub    (%esp),%eax
  8043d7:	19 fa                	sbb    %edi,%edx
  8043d9:	89 d1                	mov    %edx,%ecx
  8043db:	89 c6                	mov    %eax,%esi
  8043dd:	e9 71 ff ff ff       	jmp    804353 <__umoddi3+0xb3>
  8043e2:	66 90                	xchg   %ax,%ax
  8043e4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8043e8:	72 ea                	jb     8043d4 <__umoddi3+0x134>
  8043ea:	89 d9                	mov    %ebx,%ecx
  8043ec:	e9 62 ff ff ff       	jmp    804353 <__umoddi3+0xb3>
