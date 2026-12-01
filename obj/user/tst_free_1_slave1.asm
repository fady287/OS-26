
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
  800067:	e8 27 35 00 00       	call   803593 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 6a 35 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 e1 2d 00 00       	call   802ea8 <malloc>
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
  8000df:	e8 af 34 00 00       	call   803593 <sys_calculate_free_frames>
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
  80012c:	e8 b2 1c 00 00       	call   801de3 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 a5 34 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 7c 44 80 00       	push   $0x80447c
  800150:	6a 0c                	push   $0xc
  800152:	e8 8c 1c 00 00       	call   801de3 <cprintf_colored>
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
  800174:	e8 1a 34 00 00       	call   803593 <sys_calculate_free_frames>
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
  8001b9:	e8 d5 33 00 00       	call   803593 <sys_calculate_free_frames>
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
  8001ff:	e8 df 1b 00 00       	call   801de3 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 d2 33 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 80 45 80 00       	push   $0x804580
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 b2 1b 00 00       	call   801de3 <cprintf_colored>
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
  800270:	e8 a9 36 00 00       	call   80391e <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 f8 45 80 00       	push   $0x8045f8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 4d 1b 00 00       	call   801de3 <cprintf_colored>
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
  8002ae:	e8 e0 32 00 00       	call   803593 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 23 33 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 1d 2e 00 00       	call   8030ee <free>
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
  8002fc:	e8 dd 32 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 30 46 80 00       	push   $0x804630
  800318:	6a 0c                	push   $0xc
  80031a:	e8 c4 1a 00 00       	call   801de3 <cprintf_colored>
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
  8003bb:	e8 23 1a 00 00       	call   801de3 <cprintf_colored>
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
  8003d8:	e8 41 35 00 00       	call   80391e <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 b8 46 80 00       	push   $0x8046b8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 e5 19 00 00       	call   801de3 <cprintf_colored>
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
  80041b:	e8 c3 19 00 00       	call   801de3 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 7b 2a 00 00       	call   802ea8 <malloc>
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
  800480:	e8 5e 19 00 00       	call   801de3 <cprintf_colored>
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
  800549:	e8 95 18 00 00       	call   801de3 <cprintf_colored>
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
  800623:	e8 bb 17 00 00       	call   801de3 <cprintf_colored>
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
  8006fd:	e8 e1 16 00 00       	call   801de3 <cprintf_colored>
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
  8007d7:	e8 07 16 00 00       	call   801de3 <cprintf_colored>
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
  8008b1:	e8 2d 15 00 00       	call   801de3 <cprintf_colored>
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
  80098b:	e8 53 14 00 00       	call   801de3 <cprintf_colored>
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
  800a89:	e8 55 13 00 00       	call   801de3 <cprintf_colored>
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
  800b87:	e8 57 12 00 00       	call   801de3 <cprintf_colored>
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
  800c85:	e8 59 11 00 00       	call   801de3 <cprintf_colored>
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
  800d83:	e8 5b 10 00 00       	call   801de3 <cprintf_colored>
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
  800e70:	e8 6e 0f 00 00       	call   801de3 <cprintf_colored>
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
  800f5d:	e8 81 0e 00 00       	call   801de3 <cprintf_colored>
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
  80104a:	e8 94 0d 00 00       	call   801de3 <cprintf_colored>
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
  80106d:	e8 71 0d 00 00       	call   801de3 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 08 25 00 00       	call   803593 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 48 25 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 e2 1d 00 00       	call   802ea8 <malloc>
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
  8010f7:	e8 e7 0c 00 00       	call   801de3 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 da 24 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 18 48 80 00       	push   $0x804818
  801121:	6a 0c                	push   $0xc
  801123:	e8 bb 0c 00 00       	call   801de3 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 63 24 00 00       	call   803593 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 88 48 80 00       	push   $0x804888
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 8f 0c 00 00       	call   801de3 <cprintf_colored>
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
  80117e:	e8 25 1d 00 00       	call   802ea8 <malloc>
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
  80122c:	e8 b2 0b 00 00       	call   801de3 <cprintf_colored>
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
  801256:	e8 c3 26 00 00       	call   80391e <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 30 49 80 00       	push   $0x804930
  801275:	6a 0c                	push   $0xc
  801277:	e8 67 0b 00 00       	call   801de3 <cprintf_colored>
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
  801297:	e8 e1 13 00 00       	call   80267d <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 d7 22 00 00       	call   803593 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 1a 23 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 f1 0a 00 00       	call   801de3 <cprintf_colored>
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
  801348:	e8 9b 07 00 00       	call   801ae8 <_panic>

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
  8013a0:	e8 43 07 00 00       	call   801ae8 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 08 4a 80 00       	push   $0x804a08
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 2f 0a 00 00       	call   801de3 <cprintf_colored>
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
  8013ea:	e8 f4 09 00 00       	call   801de3 <cprintf_colored>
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
  801427:	e8 b7 09 00 00       	call   801de3 <cprintf_colored>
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
  8014a6:	e8 38 09 00 00       	call   801de3 <cprintf_colored>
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
  801561:	e8 7d 08 00 00       	call   801de3 <cprintf_colored>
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
  801605:	e8 d9 07 00 00       	call   801de3 <cprintf_colored>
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
  801632:	e8 ac 07 00 00       	call   801de3 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 91 1f 00 00       	call   8035de <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ac 4b 80 00       	push   $0x804bac
  801667:	6a 0c                	push   $0xc
  801669:	e8 75 07 00 00       	call   801de3 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 1a 1f 00 00       	call   803593 <sys_calculate_free_frames>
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
  8016d4:	e8 0a 07 00 00       	call   801de3 <cprintf_colored>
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
  801715:	68 70 4c 80 00       	push   $0x804c70
  80171a:	6a 12                	push   $0x12
  80171c:	68 9d 4c 80 00       	push   $0x804c9d
  801721:	e8 c2 03 00 00       	call   801ae8 <_panic>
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
  80181e:	e8 c0 05 00 00       	call   801de3 <cprintf_colored>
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
  80183e:	e8 20 20 00 00       	call   803863 <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 34 20 00 00       	call   80387d <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area but NOT ACCESSED Before (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801853:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[8*kilo] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	05 00 20 00 00       	add    $0x2000,%eax
  801865:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801868:	e8 f6 1f 00 00       	call   803863 <inctst>
		panic("tst_free_1_slave1 failed: The env must be killed and shouldn't return here.");
  80186d:	83 ec 04             	sub    $0x4,%esp
  801870:	68 b8 4c 80 00       	push   $0x804cb8
  801875:	6a 4c                	push   $0x4c
  801877:	68 9d 4c 80 00       	push   $0x804c9d
  80187c:	e8 67 02 00 00       	call   801ae8 <_panic>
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
  801893:	e8 c3 1e 00 00       	call   80375b <sys_getenvindex>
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
  8018f8:	0f 84 b8 01 00 00    	je     801ab6 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018fe:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801904:	bb 40 4e 80 00       	mov    $0x804e40,%ebx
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
  80193c:	e8 1a 20 00 00       	call   80395b <sys_utilities>
  801941:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801944:	e8 9a 1b 00 00       	call   8034e3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801949:	83 ec 0c             	sub    $0xc,%esp
  80194c:	68 1c 4d 80 00       	push   $0x804d1c
  801951:	e8 60 04 00 00       	call   801db6 <cprintf>
  801956:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801959:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80195c:	85 c0                	test   %eax,%eax
  80195e:	74 58                	je     8019b8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801960:	e8 14 20 00 00       	call   803979 <sys_get_optimal_num_faults>
  801965:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801968:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80196e:	bb a4 4e 80 00       	mov    $0x804ea4,%ebx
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
  80199b:	e8 bb 1f 00 00       	call   80395b <sys_utilities>
  8019a0:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8019a3:	83 ec 08             	sub    $0x8,%esp
  8019a6:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a9:	68 44 4d 80 00       	push   $0x804d44
  8019ae:	e8 03 04 00 00       	call   801db6 <cprintf>
  8019b3:	83 c4 10             	add    $0x10,%esp
  8019b6:	eb 59                	jmp    801a11 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b8:	a1 38 62 94 00       	mov    0x946238,%eax
  8019bd:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8019c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8019ce:	83 ec 04             	sub    $0x4,%esp
  8019d1:	52                   	push   %edx
  8019d2:	50                   	push   %eax
  8019d3:	68 68 4d 80 00       	push   $0x804d68
  8019d8:	e8 d9 03 00 00       	call   801db6 <cprintf>
  8019dd:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019e0:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e5:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8019eb:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f0:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8019f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019fb:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801a01:	51                   	push   %ecx
  801a02:	52                   	push   %edx
  801a03:	50                   	push   %eax
  801a04:	68 90 4d 80 00       	push   $0x804d90
  801a09:	e8 a8 03 00 00       	call   801db6 <cprintf>
  801a0e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801a11:	a1 38 62 94 00       	mov    0x946238,%eax
  801a16:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801a1c:	83 ec 08             	sub    $0x8,%esp
  801a1f:	50                   	push   %eax
  801a20:	68 e8 4d 80 00       	push   $0x804de8
  801a25:	e8 8c 03 00 00       	call   801db6 <cprintf>
  801a2a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801a2d:	83 ec 0c             	sub    $0xc,%esp
  801a30:	68 fc 4d 80 00       	push   $0x804dfc
  801a35:	e8 7c 03 00 00       	call   801db6 <cprintf>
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
  801a5f:	68 13 4e 80 00       	push   $0x804e13
  801a64:	e8 4d 03 00 00       	call   801db6 <cprintf>
  801a69:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a6c:	ff 45 e4             	incl   -0x1c(%ebp)
  801a6f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a73:	7e d1                	jle    801a46 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a75:	83 ec 0c             	sub    $0xc,%esp
  801a78:	68 22 4e 80 00       	push   $0x804e22
  801a7d:	e8 34 03 00 00       	call   801db6 <cprintf>
  801a82:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801a85:	a1 38 62 94 00       	mov    0x946238,%eax
  801a8a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801a90:	83 ec 08             	sub    $0x8,%esp
  801a93:	50                   	push   %eax
  801a94:	68 26 4e 80 00       	push   $0x804e26
  801a99:	e8 18 03 00 00       	call   801db6 <cprintf>
  801a9e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801aa1:	83 ec 0c             	sub    $0xc,%esp
  801aa4:	68 1c 4d 80 00       	push   $0x804d1c
  801aa9:	e8 08 03 00 00       	call   801db6 <cprintf>
  801aae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ab1:	e8 47 1a 00 00       	call   8034fd <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ab6:	e8 1f 00 00 00       	call   801ada <exit>
}
  801abb:	90                   	nop
  801abc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801abf:	5b                   	pop    %ebx
  801ac0:	5e                   	pop    %esi
  801ac1:	5f                   	pop    %edi
  801ac2:	5d                   	pop    %ebp
  801ac3:	c3                   	ret    

00801ac4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801ac4:	55                   	push   %ebp
  801ac5:	89 e5                	mov    %esp,%ebp
  801ac7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801aca:	83 ec 0c             	sub    $0xc,%esp
  801acd:	6a 00                	push   $0x0
  801acf:	e8 53 1c 00 00       	call   803727 <sys_destroy_env>
  801ad4:	83 c4 10             	add    $0x10,%esp
}
  801ad7:	90                   	nop
  801ad8:	c9                   	leave  
  801ad9:	c3                   	ret    

00801ada <exit>:

void
exit(void)
{
  801ada:	55                   	push   %ebp
  801adb:	89 e5                	mov    %esp,%ebp
  801add:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801ae0:	e8 a8 1c 00 00       	call   80378d <sys_exit_env>
}
  801ae5:	90                   	nop
  801ae6:	c9                   	leave  
  801ae7:	c3                   	ret    

00801ae8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ae8:	55                   	push   %ebp
  801ae9:	89 e5                	mov    %esp,%ebp
  801aeb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801aee:	8d 45 10             	lea    0x10(%ebp),%eax
  801af1:	83 c0 04             	add    $0x4,%eax
  801af4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801af7:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801afc:	85 c0                	test   %eax,%eax
  801afe:	74 16                	je     801b16 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b00:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801b05:	83 ec 08             	sub    $0x8,%esp
  801b08:	50                   	push   %eax
  801b09:	68 08 4f 80 00       	push   $0x804f08
  801b0e:	e8 a3 02 00 00       	call   801db6 <cprintf>
  801b13:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b16:	a1 04 60 80 00       	mov    0x806004,%eax
  801b1b:	83 ec 0c             	sub    $0xc,%esp
  801b1e:	ff 75 0c             	pushl  0xc(%ebp)
  801b21:	ff 75 08             	pushl  0x8(%ebp)
  801b24:	50                   	push   %eax
  801b25:	68 10 4f 80 00       	push   $0x804f10
  801b2a:	6a 74                	push   $0x74
  801b2c:	e8 b2 02 00 00       	call   801de3 <cprintf_colored>
  801b31:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b34:	8b 45 10             	mov    0x10(%ebp),%eax
  801b37:	83 ec 08             	sub    $0x8,%esp
  801b3a:	ff 75 f4             	pushl  -0xc(%ebp)
  801b3d:	50                   	push   %eax
  801b3e:	e8 04 02 00 00       	call   801d47 <vcprintf>
  801b43:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b46:	83 ec 08             	sub    $0x8,%esp
  801b49:	6a 00                	push   $0x0
  801b4b:	68 38 4f 80 00       	push   $0x804f38
  801b50:	e8 f2 01 00 00       	call   801d47 <vcprintf>
  801b55:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b58:	e8 7d ff ff ff       	call   801ada <exit>

	// should not return here
	while (1) ;
  801b5d:	eb fe                	jmp    801b5d <_panic+0x75>

00801b5f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b5f:	55                   	push   %ebp
  801b60:	89 e5                	mov    %esp,%ebp
  801b62:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b65:	a1 38 62 94 00       	mov    0x946238,%eax
  801b6a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b70:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b73:	39 c2                	cmp    %eax,%edx
  801b75:	74 14                	je     801b8b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b77:	83 ec 04             	sub    $0x4,%esp
  801b7a:	68 3c 4f 80 00       	push   $0x804f3c
  801b7f:	6a 26                	push   $0x26
  801b81:	68 88 4f 80 00       	push   $0x804f88
  801b86:	e8 5d ff ff ff       	call   801ae8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b8b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b92:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b99:	e9 c5 00 00 00       	jmp    801c63 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801b9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ba1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bab:	01 d0                	add    %edx,%eax
  801bad:	8b 00                	mov    (%eax),%eax
  801baf:	85 c0                	test   %eax,%eax
  801bb1:	75 08                	jne    801bbb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bb3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bb6:	e9 a5 00 00 00       	jmp    801c60 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bbb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bc2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bc9:	eb 69                	jmp    801c34 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bcb:	a1 38 62 94 00       	mov    0x946238,%eax
  801bd0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bd6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bd9:	89 d0                	mov    %edx,%eax
  801bdb:	01 c0                	add    %eax,%eax
  801bdd:	01 d0                	add    %edx,%eax
  801bdf:	c1 e0 03             	shl    $0x3,%eax
  801be2:	01 c8                	add    %ecx,%eax
  801be4:	8a 40 04             	mov    0x4(%eax),%al
  801be7:	84 c0                	test   %al,%al
  801be9:	75 46                	jne    801c31 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801beb:	a1 38 62 94 00       	mov    0x946238,%eax
  801bf0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bf6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf9:	89 d0                	mov    %edx,%eax
  801bfb:	01 c0                	add    %eax,%eax
  801bfd:	01 d0                	add    %edx,%eax
  801bff:	c1 e0 03             	shl    $0x3,%eax
  801c02:	01 c8                	add    %ecx,%eax
  801c04:	8b 00                	mov    (%eax),%eax
  801c06:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c09:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c0c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c11:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c16:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	01 c8                	add    %ecx,%eax
  801c22:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c24:	39 c2                	cmp    %eax,%edx
  801c26:	75 09                	jne    801c31 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c28:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c2f:	eb 15                	jmp    801c46 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c31:	ff 45 e8             	incl   -0x18(%ebp)
  801c34:	a1 38 62 94 00       	mov    0x946238,%eax
  801c39:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c42:	39 c2                	cmp    %eax,%edx
  801c44:	77 85                	ja     801bcb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c46:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c4a:	75 14                	jne    801c60 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c4c:	83 ec 04             	sub    $0x4,%esp
  801c4f:	68 94 4f 80 00       	push   $0x804f94
  801c54:	6a 3a                	push   $0x3a
  801c56:	68 88 4f 80 00       	push   $0x804f88
  801c5b:	e8 88 fe ff ff       	call   801ae8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c60:	ff 45 f0             	incl   -0x10(%ebp)
  801c63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c66:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c69:	0f 8c 2f ff ff ff    	jl     801b9e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c6f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c76:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c7d:	eb 26                	jmp    801ca5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c7f:	a1 38 62 94 00       	mov    0x946238,%eax
  801c84:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c8a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c8d:	89 d0                	mov    %edx,%eax
  801c8f:	01 c0                	add    %eax,%eax
  801c91:	01 d0                	add    %edx,%eax
  801c93:	c1 e0 03             	shl    $0x3,%eax
  801c96:	01 c8                	add    %ecx,%eax
  801c98:	8a 40 04             	mov    0x4(%eax),%al
  801c9b:	3c 01                	cmp    $0x1,%al
  801c9d:	75 03                	jne    801ca2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801c9f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ca2:	ff 45 e0             	incl   -0x20(%ebp)
  801ca5:	a1 38 62 94 00       	mov    0x946238,%eax
  801caa:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cb0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb3:	39 c2                	cmp    %eax,%edx
  801cb5:	77 c8                	ja     801c7f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cba:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cbd:	74 14                	je     801cd3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cbf:	83 ec 04             	sub    $0x4,%esp
  801cc2:	68 e8 4f 80 00       	push   $0x804fe8
  801cc7:	6a 44                	push   $0x44
  801cc9:	68 88 4f 80 00       	push   $0x804f88
  801cce:	e8 15 fe ff ff       	call   801ae8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cd3:	90                   	nop
  801cd4:	c9                   	leave  
  801cd5:	c3                   	ret    

00801cd6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cd6:	55                   	push   %ebp
  801cd7:	89 e5                	mov    %esp,%ebp
  801cd9:	53                   	push   %ebx
  801cda:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce0:	8b 00                	mov    (%eax),%eax
  801ce2:	8d 48 01             	lea    0x1(%eax),%ecx
  801ce5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce8:	89 0a                	mov    %ecx,(%edx)
  801cea:	8b 55 08             	mov    0x8(%ebp),%edx
  801ced:	88 d1                	mov    %dl,%cl
  801cef:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cf2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801cf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf9:	8b 00                	mov    (%eax),%eax
  801cfb:	3d ff 00 00 00       	cmp    $0xff,%eax
  801d00:	75 30                	jne    801d32 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801d02:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d08:	a0 40 62 94 00       	mov    0x946240,%al
  801d0d:	0f b6 c0             	movzbl %al,%eax
  801d10:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d13:	8b 09                	mov    (%ecx),%ecx
  801d15:	89 cb                	mov    %ecx,%ebx
  801d17:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d1a:	83 c1 08             	add    $0x8,%ecx
  801d1d:	52                   	push   %edx
  801d1e:	50                   	push   %eax
  801d1f:	53                   	push   %ebx
  801d20:	51                   	push   %ecx
  801d21:	e8 79 17 00 00       	call   80349f <sys_cputs>
  801d26:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d32:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d35:	8b 40 04             	mov    0x4(%eax),%eax
  801d38:	8d 50 01             	lea    0x1(%eax),%edx
  801d3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3e:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d41:	90                   	nop
  801d42:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d45:	c9                   	leave  
  801d46:	c3                   	ret    

00801d47 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d47:	55                   	push   %ebp
  801d48:	89 e5                	mov    %esp,%ebp
  801d4a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d50:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d57:	00 00 00 
	b.cnt = 0;
  801d5a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d61:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d64:	ff 75 0c             	pushl  0xc(%ebp)
  801d67:	ff 75 08             	pushl  0x8(%ebp)
  801d6a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d70:	50                   	push   %eax
  801d71:	68 d6 1c 80 00       	push   $0x801cd6
  801d76:	e8 5a 02 00 00       	call   801fd5 <vprintfmt>
  801d7b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d7e:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d84:	a0 40 62 94 00       	mov    0x946240,%al
  801d89:	0f b6 c0             	movzbl %al,%eax
  801d8c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801d92:	52                   	push   %edx
  801d93:	50                   	push   %eax
  801d94:	51                   	push   %ecx
  801d95:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d9b:	83 c0 08             	add    $0x8,%eax
  801d9e:	50                   	push   %eax
  801d9f:	e8 fb 16 00 00       	call   80349f <sys_cputs>
  801da4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801da7:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801dae:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801db4:	c9                   	leave  
  801db5:	c3                   	ret    

00801db6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801db6:	55                   	push   %ebp
  801db7:	89 e5                	mov    %esp,%ebp
  801db9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dbc:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801dc3:	8d 45 0c             	lea    0xc(%ebp),%eax
  801dc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801dc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801dcc:	83 ec 08             	sub    $0x8,%esp
  801dcf:	ff 75 f4             	pushl  -0xc(%ebp)
  801dd2:	50                   	push   %eax
  801dd3:	e8 6f ff ff ff       	call   801d47 <vcprintf>
  801dd8:	83 c4 10             	add    $0x10,%esp
  801ddb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801dde:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801de1:	c9                   	leave  
  801de2:	c3                   	ret    

00801de3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801de3:	55                   	push   %ebp
  801de4:	89 e5                	mov    %esp,%ebp
  801de6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801de9:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801df0:	8b 45 08             	mov    0x8(%ebp),%eax
  801df3:	c1 e0 08             	shl    $0x8,%eax
  801df6:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801dfb:	8d 45 0c             	lea    0xc(%ebp),%eax
  801dfe:	83 c0 04             	add    $0x4,%eax
  801e01:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e07:	83 ec 08             	sub    $0x8,%esp
  801e0a:	ff 75 f4             	pushl  -0xc(%ebp)
  801e0d:	50                   	push   %eax
  801e0e:	e8 34 ff ff ff       	call   801d47 <vcprintf>
  801e13:	83 c4 10             	add    $0x10,%esp
  801e16:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e19:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801e20:	07 00 00 

	return cnt;
  801e23:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e26:	c9                   	leave  
  801e27:	c3                   	ret    

00801e28 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e28:	55                   	push   %ebp
  801e29:	89 e5                	mov    %esp,%ebp
  801e2b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e2e:	e8 b0 16 00 00       	call   8034e3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e33:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e36:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e39:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3c:	83 ec 08             	sub    $0x8,%esp
  801e3f:	ff 75 f4             	pushl  -0xc(%ebp)
  801e42:	50                   	push   %eax
  801e43:	e8 ff fe ff ff       	call   801d47 <vcprintf>
  801e48:	83 c4 10             	add    $0x10,%esp
  801e4b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e4e:	e8 aa 16 00 00       	call   8034fd <sys_unlock_cons>
	return cnt;
  801e53:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e56:	c9                   	leave  
  801e57:	c3                   	ret    

00801e58 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
  801e5b:	53                   	push   %ebx
  801e5c:	83 ec 14             	sub    $0x14,%esp
  801e5f:	8b 45 10             	mov    0x10(%ebp),%eax
  801e62:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e65:	8b 45 14             	mov    0x14(%ebp),%eax
  801e68:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e6b:	8b 45 18             	mov    0x18(%ebp),%eax
  801e6e:	ba 00 00 00 00       	mov    $0x0,%edx
  801e73:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e76:	77 55                	ja     801ecd <printnum+0x75>
  801e78:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e7b:	72 05                	jb     801e82 <printnum+0x2a>
  801e7d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e80:	77 4b                	ja     801ecd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e82:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801e85:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801e88:	8b 45 18             	mov    0x18(%ebp),%eax
  801e8b:	ba 00 00 00 00       	mov    $0x0,%edx
  801e90:	52                   	push   %edx
  801e91:	50                   	push   %eax
  801e92:	ff 75 f4             	pushl  -0xc(%ebp)
  801e95:	ff 75 f0             	pushl  -0x10(%ebp)
  801e98:	e8 f7 22 00 00       	call   804194 <__udivdi3>
  801e9d:	83 c4 10             	add    $0x10,%esp
  801ea0:	83 ec 04             	sub    $0x4,%esp
  801ea3:	ff 75 20             	pushl  0x20(%ebp)
  801ea6:	53                   	push   %ebx
  801ea7:	ff 75 18             	pushl  0x18(%ebp)
  801eaa:	52                   	push   %edx
  801eab:	50                   	push   %eax
  801eac:	ff 75 0c             	pushl  0xc(%ebp)
  801eaf:	ff 75 08             	pushl  0x8(%ebp)
  801eb2:	e8 a1 ff ff ff       	call   801e58 <printnum>
  801eb7:	83 c4 20             	add    $0x20,%esp
  801eba:	eb 1a                	jmp    801ed6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801ebc:	83 ec 08             	sub    $0x8,%esp
  801ebf:	ff 75 0c             	pushl  0xc(%ebp)
  801ec2:	ff 75 20             	pushl  0x20(%ebp)
  801ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec8:	ff d0                	call   *%eax
  801eca:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ecd:	ff 4d 1c             	decl   0x1c(%ebp)
  801ed0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801ed4:	7f e6                	jg     801ebc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801ed6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ed9:	bb 00 00 00 00       	mov    $0x0,%ebx
  801ede:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ee4:	53                   	push   %ebx
  801ee5:	51                   	push   %ecx
  801ee6:	52                   	push   %edx
  801ee7:	50                   	push   %eax
  801ee8:	e8 b7 23 00 00       	call   8042a4 <__umoddi3>
  801eed:	83 c4 10             	add    $0x10,%esp
  801ef0:	05 54 52 80 00       	add    $0x805254,%eax
  801ef5:	8a 00                	mov    (%eax),%al
  801ef7:	0f be c0             	movsbl %al,%eax
  801efa:	83 ec 08             	sub    $0x8,%esp
  801efd:	ff 75 0c             	pushl  0xc(%ebp)
  801f00:	50                   	push   %eax
  801f01:	8b 45 08             	mov    0x8(%ebp),%eax
  801f04:	ff d0                	call   *%eax
  801f06:	83 c4 10             	add    $0x10,%esp
}
  801f09:	90                   	nop
  801f0a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f0d:	c9                   	leave  
  801f0e:	c3                   	ret    

00801f0f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f0f:	55                   	push   %ebp
  801f10:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f12:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f16:	7e 1c                	jle    801f34 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f18:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1b:	8b 00                	mov    (%eax),%eax
  801f1d:	8d 50 08             	lea    0x8(%eax),%edx
  801f20:	8b 45 08             	mov    0x8(%ebp),%eax
  801f23:	89 10                	mov    %edx,(%eax)
  801f25:	8b 45 08             	mov    0x8(%ebp),%eax
  801f28:	8b 00                	mov    (%eax),%eax
  801f2a:	83 e8 08             	sub    $0x8,%eax
  801f2d:	8b 50 04             	mov    0x4(%eax),%edx
  801f30:	8b 00                	mov    (%eax),%eax
  801f32:	eb 40                	jmp    801f74 <getuint+0x65>
	else if (lflag)
  801f34:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f38:	74 1e                	je     801f58 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3d:	8b 00                	mov    (%eax),%eax
  801f3f:	8d 50 04             	lea    0x4(%eax),%edx
  801f42:	8b 45 08             	mov    0x8(%ebp),%eax
  801f45:	89 10                	mov    %edx,(%eax)
  801f47:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4a:	8b 00                	mov    (%eax),%eax
  801f4c:	83 e8 04             	sub    $0x4,%eax
  801f4f:	8b 00                	mov    (%eax),%eax
  801f51:	ba 00 00 00 00       	mov    $0x0,%edx
  801f56:	eb 1c                	jmp    801f74 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	8b 00                	mov    (%eax),%eax
  801f5d:	8d 50 04             	lea    0x4(%eax),%edx
  801f60:	8b 45 08             	mov    0x8(%ebp),%eax
  801f63:	89 10                	mov    %edx,(%eax)
  801f65:	8b 45 08             	mov    0x8(%ebp),%eax
  801f68:	8b 00                	mov    (%eax),%eax
  801f6a:	83 e8 04             	sub    $0x4,%eax
  801f6d:	8b 00                	mov    (%eax),%eax
  801f6f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f74:	5d                   	pop    %ebp
  801f75:	c3                   	ret    

00801f76 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f76:	55                   	push   %ebp
  801f77:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f79:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f7d:	7e 1c                	jle    801f9b <getint+0x25>
		return va_arg(*ap, long long);
  801f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f82:	8b 00                	mov    (%eax),%eax
  801f84:	8d 50 08             	lea    0x8(%eax),%edx
  801f87:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8a:	89 10                	mov    %edx,(%eax)
  801f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8f:	8b 00                	mov    (%eax),%eax
  801f91:	83 e8 08             	sub    $0x8,%eax
  801f94:	8b 50 04             	mov    0x4(%eax),%edx
  801f97:	8b 00                	mov    (%eax),%eax
  801f99:	eb 38                	jmp    801fd3 <getint+0x5d>
	else if (lflag)
  801f9b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f9f:	74 1a                	je     801fbb <getint+0x45>
		return va_arg(*ap, long);
  801fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa4:	8b 00                	mov    (%eax),%eax
  801fa6:	8d 50 04             	lea    0x4(%eax),%edx
  801fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fac:	89 10                	mov    %edx,(%eax)
  801fae:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb1:	8b 00                	mov    (%eax),%eax
  801fb3:	83 e8 04             	sub    $0x4,%eax
  801fb6:	8b 00                	mov    (%eax),%eax
  801fb8:	99                   	cltd   
  801fb9:	eb 18                	jmp    801fd3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbe:	8b 00                	mov    (%eax),%eax
  801fc0:	8d 50 04             	lea    0x4(%eax),%edx
  801fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc6:	89 10                	mov    %edx,(%eax)
  801fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcb:	8b 00                	mov    (%eax),%eax
  801fcd:	83 e8 04             	sub    $0x4,%eax
  801fd0:	8b 00                	mov    (%eax),%eax
  801fd2:	99                   	cltd   
}
  801fd3:	5d                   	pop    %ebp
  801fd4:	c3                   	ret    

00801fd5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801fd5:	55                   	push   %ebp
  801fd6:	89 e5                	mov    %esp,%ebp
  801fd8:	56                   	push   %esi
  801fd9:	53                   	push   %ebx
  801fda:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801fdd:	eb 17                	jmp    801ff6 <vprintfmt+0x21>
			if (ch == '\0')
  801fdf:	85 db                	test   %ebx,%ebx
  801fe1:	0f 84 c1 03 00 00    	je     8023a8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801fe7:	83 ec 08             	sub    $0x8,%esp
  801fea:	ff 75 0c             	pushl  0xc(%ebp)
  801fed:	53                   	push   %ebx
  801fee:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff1:	ff d0                	call   *%eax
  801ff3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff6:	8b 45 10             	mov    0x10(%ebp),%eax
  801ff9:	8d 50 01             	lea    0x1(%eax),%edx
  801ffc:	89 55 10             	mov    %edx,0x10(%ebp)
  801fff:	8a 00                	mov    (%eax),%al
  802001:	0f b6 d8             	movzbl %al,%ebx
  802004:	83 fb 25             	cmp    $0x25,%ebx
  802007:	75 d6                	jne    801fdf <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802009:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80200d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802014:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80201b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802022:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802029:	8b 45 10             	mov    0x10(%ebp),%eax
  80202c:	8d 50 01             	lea    0x1(%eax),%edx
  80202f:	89 55 10             	mov    %edx,0x10(%ebp)
  802032:	8a 00                	mov    (%eax),%al
  802034:	0f b6 d8             	movzbl %al,%ebx
  802037:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80203a:	83 f8 5b             	cmp    $0x5b,%eax
  80203d:	0f 87 3d 03 00 00    	ja     802380 <vprintfmt+0x3ab>
  802043:	8b 04 85 78 52 80 00 	mov    0x805278(,%eax,4),%eax
  80204a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80204c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802050:	eb d7                	jmp    802029 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802052:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802056:	eb d1                	jmp    802029 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802058:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80205f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802062:	89 d0                	mov    %edx,%eax
  802064:	c1 e0 02             	shl    $0x2,%eax
  802067:	01 d0                	add    %edx,%eax
  802069:	01 c0                	add    %eax,%eax
  80206b:	01 d8                	add    %ebx,%eax
  80206d:	83 e8 30             	sub    $0x30,%eax
  802070:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802073:	8b 45 10             	mov    0x10(%ebp),%eax
  802076:	8a 00                	mov    (%eax),%al
  802078:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80207b:	83 fb 2f             	cmp    $0x2f,%ebx
  80207e:	7e 3e                	jle    8020be <vprintfmt+0xe9>
  802080:	83 fb 39             	cmp    $0x39,%ebx
  802083:	7f 39                	jg     8020be <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802085:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802088:	eb d5                	jmp    80205f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80208a:	8b 45 14             	mov    0x14(%ebp),%eax
  80208d:	83 c0 04             	add    $0x4,%eax
  802090:	89 45 14             	mov    %eax,0x14(%ebp)
  802093:	8b 45 14             	mov    0x14(%ebp),%eax
  802096:	83 e8 04             	sub    $0x4,%eax
  802099:	8b 00                	mov    (%eax),%eax
  80209b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80209e:	eb 1f                	jmp    8020bf <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8020a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020a4:	79 83                	jns    802029 <vprintfmt+0x54>
				width = 0;
  8020a6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020ad:	e9 77 ff ff ff       	jmp    802029 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020b2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020b9:	e9 6b ff ff ff       	jmp    802029 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020be:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020bf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020c3:	0f 89 60 ff ff ff    	jns    802029 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020cf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020d6:	e9 4e ff ff ff       	jmp    802029 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020db:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020de:	e9 46 ff ff ff       	jmp    802029 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8020e6:	83 c0 04             	add    $0x4,%eax
  8020e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8020ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ef:	83 e8 04             	sub    $0x4,%eax
  8020f2:	8b 00                	mov    (%eax),%eax
  8020f4:	83 ec 08             	sub    $0x8,%esp
  8020f7:	ff 75 0c             	pushl  0xc(%ebp)
  8020fa:	50                   	push   %eax
  8020fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8020fe:	ff d0                	call   *%eax
  802100:	83 c4 10             	add    $0x10,%esp
			break;
  802103:	e9 9b 02 00 00       	jmp    8023a3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802108:	8b 45 14             	mov    0x14(%ebp),%eax
  80210b:	83 c0 04             	add    $0x4,%eax
  80210e:	89 45 14             	mov    %eax,0x14(%ebp)
  802111:	8b 45 14             	mov    0x14(%ebp),%eax
  802114:	83 e8 04             	sub    $0x4,%eax
  802117:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802119:	85 db                	test   %ebx,%ebx
  80211b:	79 02                	jns    80211f <vprintfmt+0x14a>
				err = -err;
  80211d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80211f:	83 fb 64             	cmp    $0x64,%ebx
  802122:	7f 0b                	jg     80212f <vprintfmt+0x15a>
  802124:	8b 34 9d c0 50 80 00 	mov    0x8050c0(,%ebx,4),%esi
  80212b:	85 f6                	test   %esi,%esi
  80212d:	75 19                	jne    802148 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80212f:	53                   	push   %ebx
  802130:	68 65 52 80 00       	push   $0x805265
  802135:	ff 75 0c             	pushl  0xc(%ebp)
  802138:	ff 75 08             	pushl  0x8(%ebp)
  80213b:	e8 70 02 00 00       	call   8023b0 <printfmt>
  802140:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802143:	e9 5b 02 00 00       	jmp    8023a3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802148:	56                   	push   %esi
  802149:	68 6e 52 80 00       	push   $0x80526e
  80214e:	ff 75 0c             	pushl  0xc(%ebp)
  802151:	ff 75 08             	pushl  0x8(%ebp)
  802154:	e8 57 02 00 00       	call   8023b0 <printfmt>
  802159:	83 c4 10             	add    $0x10,%esp
			break;
  80215c:	e9 42 02 00 00       	jmp    8023a3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802161:	8b 45 14             	mov    0x14(%ebp),%eax
  802164:	83 c0 04             	add    $0x4,%eax
  802167:	89 45 14             	mov    %eax,0x14(%ebp)
  80216a:	8b 45 14             	mov    0x14(%ebp),%eax
  80216d:	83 e8 04             	sub    $0x4,%eax
  802170:	8b 30                	mov    (%eax),%esi
  802172:	85 f6                	test   %esi,%esi
  802174:	75 05                	jne    80217b <vprintfmt+0x1a6>
				p = "(null)";
  802176:	be 71 52 80 00       	mov    $0x805271,%esi
			if (width > 0 && padc != '-')
  80217b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80217f:	7e 6d                	jle    8021ee <vprintfmt+0x219>
  802181:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802185:	74 67                	je     8021ee <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802187:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80218a:	83 ec 08             	sub    $0x8,%esp
  80218d:	50                   	push   %eax
  80218e:	56                   	push   %esi
  80218f:	e8 1e 03 00 00       	call   8024b2 <strnlen>
  802194:	83 c4 10             	add    $0x10,%esp
  802197:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80219a:	eb 16                	jmp    8021b2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80219c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8021a0:	83 ec 08             	sub    $0x8,%esp
  8021a3:	ff 75 0c             	pushl  0xc(%ebp)
  8021a6:	50                   	push   %eax
  8021a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021aa:	ff d0                	call   *%eax
  8021ac:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021af:	ff 4d e4             	decl   -0x1c(%ebp)
  8021b2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021b6:	7f e4                	jg     80219c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021b8:	eb 34                	jmp    8021ee <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021ba:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021be:	74 1c                	je     8021dc <vprintfmt+0x207>
  8021c0:	83 fb 1f             	cmp    $0x1f,%ebx
  8021c3:	7e 05                	jle    8021ca <vprintfmt+0x1f5>
  8021c5:	83 fb 7e             	cmp    $0x7e,%ebx
  8021c8:	7e 12                	jle    8021dc <vprintfmt+0x207>
					putch('?', putdat);
  8021ca:	83 ec 08             	sub    $0x8,%esp
  8021cd:	ff 75 0c             	pushl  0xc(%ebp)
  8021d0:	6a 3f                	push   $0x3f
  8021d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d5:	ff d0                	call   *%eax
  8021d7:	83 c4 10             	add    $0x10,%esp
  8021da:	eb 0f                	jmp    8021eb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021dc:	83 ec 08             	sub    $0x8,%esp
  8021df:	ff 75 0c             	pushl  0xc(%ebp)
  8021e2:	53                   	push   %ebx
  8021e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e6:	ff d0                	call   *%eax
  8021e8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021eb:	ff 4d e4             	decl   -0x1c(%ebp)
  8021ee:	89 f0                	mov    %esi,%eax
  8021f0:	8d 70 01             	lea    0x1(%eax),%esi
  8021f3:	8a 00                	mov    (%eax),%al
  8021f5:	0f be d8             	movsbl %al,%ebx
  8021f8:	85 db                	test   %ebx,%ebx
  8021fa:	74 24                	je     802220 <vprintfmt+0x24b>
  8021fc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802200:	78 b8                	js     8021ba <vprintfmt+0x1e5>
  802202:	ff 4d e0             	decl   -0x20(%ebp)
  802205:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802209:	79 af                	jns    8021ba <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80220b:	eb 13                	jmp    802220 <vprintfmt+0x24b>
				putch(' ', putdat);
  80220d:	83 ec 08             	sub    $0x8,%esp
  802210:	ff 75 0c             	pushl  0xc(%ebp)
  802213:	6a 20                	push   $0x20
  802215:	8b 45 08             	mov    0x8(%ebp),%eax
  802218:	ff d0                	call   *%eax
  80221a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80221d:	ff 4d e4             	decl   -0x1c(%ebp)
  802220:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802224:	7f e7                	jg     80220d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802226:	e9 78 01 00 00       	jmp    8023a3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80222b:	83 ec 08             	sub    $0x8,%esp
  80222e:	ff 75 e8             	pushl  -0x18(%ebp)
  802231:	8d 45 14             	lea    0x14(%ebp),%eax
  802234:	50                   	push   %eax
  802235:	e8 3c fd ff ff       	call   801f76 <getint>
  80223a:	83 c4 10             	add    $0x10,%esp
  80223d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802240:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802243:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802246:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802249:	85 d2                	test   %edx,%edx
  80224b:	79 23                	jns    802270 <vprintfmt+0x29b>
				putch('-', putdat);
  80224d:	83 ec 08             	sub    $0x8,%esp
  802250:	ff 75 0c             	pushl  0xc(%ebp)
  802253:	6a 2d                	push   $0x2d
  802255:	8b 45 08             	mov    0x8(%ebp),%eax
  802258:	ff d0                	call   *%eax
  80225a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80225d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802260:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802263:	f7 d8                	neg    %eax
  802265:	83 d2 00             	adc    $0x0,%edx
  802268:	f7 da                	neg    %edx
  80226a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80226d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802270:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802277:	e9 bc 00 00 00       	jmp    802338 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80227c:	83 ec 08             	sub    $0x8,%esp
  80227f:	ff 75 e8             	pushl  -0x18(%ebp)
  802282:	8d 45 14             	lea    0x14(%ebp),%eax
  802285:	50                   	push   %eax
  802286:	e8 84 fc ff ff       	call   801f0f <getuint>
  80228b:	83 c4 10             	add    $0x10,%esp
  80228e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802291:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802294:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80229b:	e9 98 00 00 00       	jmp    802338 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8022a0:	83 ec 08             	sub    $0x8,%esp
  8022a3:	ff 75 0c             	pushl  0xc(%ebp)
  8022a6:	6a 58                	push   $0x58
  8022a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ab:	ff d0                	call   *%eax
  8022ad:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022b0:	83 ec 08             	sub    $0x8,%esp
  8022b3:	ff 75 0c             	pushl  0xc(%ebp)
  8022b6:	6a 58                	push   $0x58
  8022b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bb:	ff d0                	call   *%eax
  8022bd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022c0:	83 ec 08             	sub    $0x8,%esp
  8022c3:	ff 75 0c             	pushl  0xc(%ebp)
  8022c6:	6a 58                	push   $0x58
  8022c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cb:	ff d0                	call   *%eax
  8022cd:	83 c4 10             	add    $0x10,%esp
			break;
  8022d0:	e9 ce 00 00 00       	jmp    8023a3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022d5:	83 ec 08             	sub    $0x8,%esp
  8022d8:	ff 75 0c             	pushl  0xc(%ebp)
  8022db:	6a 30                	push   $0x30
  8022dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e0:	ff d0                	call   *%eax
  8022e2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8022e5:	83 ec 08             	sub    $0x8,%esp
  8022e8:	ff 75 0c             	pushl  0xc(%ebp)
  8022eb:	6a 78                	push   $0x78
  8022ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f0:	ff d0                	call   *%eax
  8022f2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8022f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f8:	83 c0 04             	add    $0x4,%eax
  8022fb:	89 45 14             	mov    %eax,0x14(%ebp)
  8022fe:	8b 45 14             	mov    0x14(%ebp),%eax
  802301:	83 e8 04             	sub    $0x4,%eax
  802304:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802306:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802309:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802310:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802317:	eb 1f                	jmp    802338 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802319:	83 ec 08             	sub    $0x8,%esp
  80231c:	ff 75 e8             	pushl  -0x18(%ebp)
  80231f:	8d 45 14             	lea    0x14(%ebp),%eax
  802322:	50                   	push   %eax
  802323:	e8 e7 fb ff ff       	call   801f0f <getuint>
  802328:	83 c4 10             	add    $0x10,%esp
  80232b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80232e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802331:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802338:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80233c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80233f:	83 ec 04             	sub    $0x4,%esp
  802342:	52                   	push   %edx
  802343:	ff 75 e4             	pushl  -0x1c(%ebp)
  802346:	50                   	push   %eax
  802347:	ff 75 f4             	pushl  -0xc(%ebp)
  80234a:	ff 75 f0             	pushl  -0x10(%ebp)
  80234d:	ff 75 0c             	pushl  0xc(%ebp)
  802350:	ff 75 08             	pushl  0x8(%ebp)
  802353:	e8 00 fb ff ff       	call   801e58 <printnum>
  802358:	83 c4 20             	add    $0x20,%esp
			break;
  80235b:	eb 46                	jmp    8023a3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80235d:	83 ec 08             	sub    $0x8,%esp
  802360:	ff 75 0c             	pushl  0xc(%ebp)
  802363:	53                   	push   %ebx
  802364:	8b 45 08             	mov    0x8(%ebp),%eax
  802367:	ff d0                	call   *%eax
  802369:	83 c4 10             	add    $0x10,%esp
			break;
  80236c:	eb 35                	jmp    8023a3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80236e:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802375:	eb 2c                	jmp    8023a3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802377:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80237e:	eb 23                	jmp    8023a3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802380:	83 ec 08             	sub    $0x8,%esp
  802383:	ff 75 0c             	pushl  0xc(%ebp)
  802386:	6a 25                	push   $0x25
  802388:	8b 45 08             	mov    0x8(%ebp),%eax
  80238b:	ff d0                	call   *%eax
  80238d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802390:	ff 4d 10             	decl   0x10(%ebp)
  802393:	eb 03                	jmp    802398 <vprintfmt+0x3c3>
  802395:	ff 4d 10             	decl   0x10(%ebp)
  802398:	8b 45 10             	mov    0x10(%ebp),%eax
  80239b:	48                   	dec    %eax
  80239c:	8a 00                	mov    (%eax),%al
  80239e:	3c 25                	cmp    $0x25,%al
  8023a0:	75 f3                	jne    802395 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8023a2:	90                   	nop
		}
	}
  8023a3:	e9 35 fc ff ff       	jmp    801fdd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023a8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023a9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023ac:	5b                   	pop    %ebx
  8023ad:	5e                   	pop    %esi
  8023ae:	5d                   	pop    %ebp
  8023af:	c3                   	ret    

008023b0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023b0:	55                   	push   %ebp
  8023b1:	89 e5                	mov    %esp,%ebp
  8023b3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023b6:	8d 45 10             	lea    0x10(%ebp),%eax
  8023b9:	83 c0 04             	add    $0x4,%eax
  8023bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8023c2:	ff 75 f4             	pushl  -0xc(%ebp)
  8023c5:	50                   	push   %eax
  8023c6:	ff 75 0c             	pushl  0xc(%ebp)
  8023c9:	ff 75 08             	pushl  0x8(%ebp)
  8023cc:	e8 04 fc ff ff       	call   801fd5 <vprintfmt>
  8023d1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023d4:	90                   	nop
  8023d5:	c9                   	leave  
  8023d6:	c3                   	ret    

008023d7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023d7:	55                   	push   %ebp
  8023d8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023dd:	8b 40 08             	mov    0x8(%eax),%eax
  8023e0:	8d 50 01             	lea    0x1(%eax),%edx
  8023e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023e6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8023e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023ec:	8b 10                	mov    (%eax),%edx
  8023ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f1:	8b 40 04             	mov    0x4(%eax),%eax
  8023f4:	39 c2                	cmp    %eax,%edx
  8023f6:	73 12                	jae    80240a <sprintputch+0x33>
		*b->buf++ = ch;
  8023f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023fb:	8b 00                	mov    (%eax),%eax
  8023fd:	8d 48 01             	lea    0x1(%eax),%ecx
  802400:	8b 55 0c             	mov    0xc(%ebp),%edx
  802403:	89 0a                	mov    %ecx,(%edx)
  802405:	8b 55 08             	mov    0x8(%ebp),%edx
  802408:	88 10                	mov    %dl,(%eax)
}
  80240a:	90                   	nop
  80240b:	5d                   	pop    %ebp
  80240c:	c3                   	ret    

0080240d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80240d:	55                   	push   %ebp
  80240e:	89 e5                	mov    %esp,%ebp
  802410:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802413:	8b 45 08             	mov    0x8(%ebp),%eax
  802416:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80241c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80241f:	8b 45 08             	mov    0x8(%ebp),%eax
  802422:	01 d0                	add    %edx,%eax
  802424:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802427:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80242e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802432:	74 06                	je     80243a <vsnprintf+0x2d>
  802434:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802438:	7f 07                	jg     802441 <vsnprintf+0x34>
		return -E_INVAL;
  80243a:	b8 03 00 00 00       	mov    $0x3,%eax
  80243f:	eb 20                	jmp    802461 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802441:	ff 75 14             	pushl  0x14(%ebp)
  802444:	ff 75 10             	pushl  0x10(%ebp)
  802447:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80244a:	50                   	push   %eax
  80244b:	68 d7 23 80 00       	push   $0x8023d7
  802450:	e8 80 fb ff ff       	call   801fd5 <vprintfmt>
  802455:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802458:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80245b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80245e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802461:	c9                   	leave  
  802462:	c3                   	ret    

00802463 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802463:	55                   	push   %ebp
  802464:	89 e5                	mov    %esp,%ebp
  802466:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802469:	8d 45 10             	lea    0x10(%ebp),%eax
  80246c:	83 c0 04             	add    $0x4,%eax
  80246f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802472:	8b 45 10             	mov    0x10(%ebp),%eax
  802475:	ff 75 f4             	pushl  -0xc(%ebp)
  802478:	50                   	push   %eax
  802479:	ff 75 0c             	pushl  0xc(%ebp)
  80247c:	ff 75 08             	pushl  0x8(%ebp)
  80247f:	e8 89 ff ff ff       	call   80240d <vsnprintf>
  802484:	83 c4 10             	add    $0x10,%esp
  802487:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80248a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80248d:	c9                   	leave  
  80248e:	c3                   	ret    

0080248f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80248f:	55                   	push   %ebp
  802490:	89 e5                	mov    %esp,%ebp
  802492:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802495:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80249c:	eb 06                	jmp    8024a4 <strlen+0x15>
		n++;
  80249e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8024a1:	ff 45 08             	incl   0x8(%ebp)
  8024a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a7:	8a 00                	mov    (%eax),%al
  8024a9:	84 c0                	test   %al,%al
  8024ab:	75 f1                	jne    80249e <strlen+0xf>
		n++;
	return n;
  8024ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024b0:	c9                   	leave  
  8024b1:	c3                   	ret    

008024b2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024b2:	55                   	push   %ebp
  8024b3:	89 e5                	mov    %esp,%ebp
  8024b5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024b8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024bf:	eb 09                	jmp    8024ca <strnlen+0x18>
		n++;
  8024c1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024c4:	ff 45 08             	incl   0x8(%ebp)
  8024c7:	ff 4d 0c             	decl   0xc(%ebp)
  8024ca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024ce:	74 09                	je     8024d9 <strnlen+0x27>
  8024d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d3:	8a 00                	mov    (%eax),%al
  8024d5:	84 c0                	test   %al,%al
  8024d7:	75 e8                	jne    8024c1 <strnlen+0xf>
		n++;
	return n;
  8024d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024dc:	c9                   	leave  
  8024dd:	c3                   	ret    

008024de <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024de:	55                   	push   %ebp
  8024df:	89 e5                	mov    %esp,%ebp
  8024e1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8024ea:	90                   	nop
  8024eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ee:	8d 50 01             	lea    0x1(%eax),%edx
  8024f1:	89 55 08             	mov    %edx,0x8(%ebp)
  8024f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8024fa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8024fd:	8a 12                	mov    (%edx),%dl
  8024ff:	88 10                	mov    %dl,(%eax)
  802501:	8a 00                	mov    (%eax),%al
  802503:	84 c0                	test   %al,%al
  802505:	75 e4                	jne    8024eb <strcpy+0xd>
		/* do nothing */;
	return ret;
  802507:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80250a:	c9                   	leave  
  80250b:	c3                   	ret    

0080250c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80250c:	55                   	push   %ebp
  80250d:	89 e5                	mov    %esp,%ebp
  80250f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802512:	8b 45 08             	mov    0x8(%ebp),%eax
  802515:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802518:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80251f:	eb 1f                	jmp    802540 <strncpy+0x34>
		*dst++ = *src;
  802521:	8b 45 08             	mov    0x8(%ebp),%eax
  802524:	8d 50 01             	lea    0x1(%eax),%edx
  802527:	89 55 08             	mov    %edx,0x8(%ebp)
  80252a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80252d:	8a 12                	mov    (%edx),%dl
  80252f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802531:	8b 45 0c             	mov    0xc(%ebp),%eax
  802534:	8a 00                	mov    (%eax),%al
  802536:	84 c0                	test   %al,%al
  802538:	74 03                	je     80253d <strncpy+0x31>
			src++;
  80253a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80253d:	ff 45 fc             	incl   -0x4(%ebp)
  802540:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802543:	3b 45 10             	cmp    0x10(%ebp),%eax
  802546:	72 d9                	jb     802521 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802548:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80254b:	c9                   	leave  
  80254c:	c3                   	ret    

0080254d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80254d:	55                   	push   %ebp
  80254e:	89 e5                	mov    %esp,%ebp
  802550:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802553:	8b 45 08             	mov    0x8(%ebp),%eax
  802556:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802559:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80255d:	74 30                	je     80258f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80255f:	eb 16                	jmp    802577 <strlcpy+0x2a>
			*dst++ = *src++;
  802561:	8b 45 08             	mov    0x8(%ebp),%eax
  802564:	8d 50 01             	lea    0x1(%eax),%edx
  802567:	89 55 08             	mov    %edx,0x8(%ebp)
  80256a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80256d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802570:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802573:	8a 12                	mov    (%edx),%dl
  802575:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802577:	ff 4d 10             	decl   0x10(%ebp)
  80257a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80257e:	74 09                	je     802589 <strlcpy+0x3c>
  802580:	8b 45 0c             	mov    0xc(%ebp),%eax
  802583:	8a 00                	mov    (%eax),%al
  802585:	84 c0                	test   %al,%al
  802587:	75 d8                	jne    802561 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802589:	8b 45 08             	mov    0x8(%ebp),%eax
  80258c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80258f:	8b 55 08             	mov    0x8(%ebp),%edx
  802592:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802595:	29 c2                	sub    %eax,%edx
  802597:	89 d0                	mov    %edx,%eax
}
  802599:	c9                   	leave  
  80259a:	c3                   	ret    

0080259b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80259b:	55                   	push   %ebp
  80259c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80259e:	eb 06                	jmp    8025a6 <strcmp+0xb>
		p++, q++;
  8025a0:	ff 45 08             	incl   0x8(%ebp)
  8025a3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a9:	8a 00                	mov    (%eax),%al
  8025ab:	84 c0                	test   %al,%al
  8025ad:	74 0e                	je     8025bd <strcmp+0x22>
  8025af:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b2:	8a 10                	mov    (%eax),%dl
  8025b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025b7:	8a 00                	mov    (%eax),%al
  8025b9:	38 c2                	cmp    %al,%dl
  8025bb:	74 e3                	je     8025a0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c0:	8a 00                	mov    (%eax),%al
  8025c2:	0f b6 d0             	movzbl %al,%edx
  8025c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025c8:	8a 00                	mov    (%eax),%al
  8025ca:	0f b6 c0             	movzbl %al,%eax
  8025cd:	29 c2                	sub    %eax,%edx
  8025cf:	89 d0                	mov    %edx,%eax
}
  8025d1:	5d                   	pop    %ebp
  8025d2:	c3                   	ret    

008025d3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025d3:	55                   	push   %ebp
  8025d4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025d6:	eb 09                	jmp    8025e1 <strncmp+0xe>
		n--, p++, q++;
  8025d8:	ff 4d 10             	decl   0x10(%ebp)
  8025db:	ff 45 08             	incl   0x8(%ebp)
  8025de:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025e5:	74 17                	je     8025fe <strncmp+0x2b>
  8025e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ea:	8a 00                	mov    (%eax),%al
  8025ec:	84 c0                	test   %al,%al
  8025ee:	74 0e                	je     8025fe <strncmp+0x2b>
  8025f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f3:	8a 10                	mov    (%eax),%dl
  8025f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f8:	8a 00                	mov    (%eax),%al
  8025fa:	38 c2                	cmp    %al,%dl
  8025fc:	74 da                	je     8025d8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8025fe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802602:	75 07                	jne    80260b <strncmp+0x38>
		return 0;
  802604:	b8 00 00 00 00       	mov    $0x0,%eax
  802609:	eb 14                	jmp    80261f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80260b:	8b 45 08             	mov    0x8(%ebp),%eax
  80260e:	8a 00                	mov    (%eax),%al
  802610:	0f b6 d0             	movzbl %al,%edx
  802613:	8b 45 0c             	mov    0xc(%ebp),%eax
  802616:	8a 00                	mov    (%eax),%al
  802618:	0f b6 c0             	movzbl %al,%eax
  80261b:	29 c2                	sub    %eax,%edx
  80261d:	89 d0                	mov    %edx,%eax
}
  80261f:	5d                   	pop    %ebp
  802620:	c3                   	ret    

00802621 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802621:	55                   	push   %ebp
  802622:	89 e5                	mov    %esp,%ebp
  802624:	83 ec 04             	sub    $0x4,%esp
  802627:	8b 45 0c             	mov    0xc(%ebp),%eax
  80262a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80262d:	eb 12                	jmp    802641 <strchr+0x20>
		if (*s == c)
  80262f:	8b 45 08             	mov    0x8(%ebp),%eax
  802632:	8a 00                	mov    (%eax),%al
  802634:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802637:	75 05                	jne    80263e <strchr+0x1d>
			return (char *) s;
  802639:	8b 45 08             	mov    0x8(%ebp),%eax
  80263c:	eb 11                	jmp    80264f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80263e:	ff 45 08             	incl   0x8(%ebp)
  802641:	8b 45 08             	mov    0x8(%ebp),%eax
  802644:	8a 00                	mov    (%eax),%al
  802646:	84 c0                	test   %al,%al
  802648:	75 e5                	jne    80262f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80264a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80264f:	c9                   	leave  
  802650:	c3                   	ret    

00802651 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802651:	55                   	push   %ebp
  802652:	89 e5                	mov    %esp,%ebp
  802654:	83 ec 04             	sub    $0x4,%esp
  802657:	8b 45 0c             	mov    0xc(%ebp),%eax
  80265a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80265d:	eb 0d                	jmp    80266c <strfind+0x1b>
		if (*s == c)
  80265f:	8b 45 08             	mov    0x8(%ebp),%eax
  802662:	8a 00                	mov    (%eax),%al
  802664:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802667:	74 0e                	je     802677 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802669:	ff 45 08             	incl   0x8(%ebp)
  80266c:	8b 45 08             	mov    0x8(%ebp),%eax
  80266f:	8a 00                	mov    (%eax),%al
  802671:	84 c0                	test   %al,%al
  802673:	75 ea                	jne    80265f <strfind+0xe>
  802675:	eb 01                	jmp    802678 <strfind+0x27>
		if (*s == c)
			break;
  802677:	90                   	nop
	return (char *) s;
  802678:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
  802680:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802683:	8b 45 08             	mov    0x8(%ebp),%eax
  802686:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802689:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80268d:	76 63                	jbe    8026f2 <memset+0x75>
		uint64 data_block = c;
  80268f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802692:	99                   	cltd   
  802693:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802696:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802699:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80269c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80269f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8026a3:	c1 e0 08             	shl    $0x8,%eax
  8026a6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026a9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026b2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026b6:	c1 e0 10             	shl    $0x10,%eax
  8026b9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026bc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026c5:	89 c2                	mov    %eax,%edx
  8026c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8026cc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026cf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026d2:	eb 18                	jmp    8026ec <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026d4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026d7:	8d 41 08             	lea    0x8(%ecx),%eax
  8026da:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026e3:	89 01                	mov    %eax,(%ecx)
  8026e5:	89 51 04             	mov    %edx,0x4(%ecx)
  8026e8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8026ec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026f0:	77 e2                	ja     8026d4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8026f2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026f6:	74 23                	je     80271b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8026f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8026fe:	eb 0e                	jmp    80270e <memset+0x91>
			*p8++ = (uint8)c;
  802700:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802703:	8d 50 01             	lea    0x1(%eax),%edx
  802706:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802709:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80270e:	8b 45 10             	mov    0x10(%ebp),%eax
  802711:	8d 50 ff             	lea    -0x1(%eax),%edx
  802714:	89 55 10             	mov    %edx,0x10(%ebp)
  802717:	85 c0                	test   %eax,%eax
  802719:	75 e5                	jne    802700 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80271b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
  802723:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802726:	8b 45 0c             	mov    0xc(%ebp),%eax
  802729:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80272c:	8b 45 08             	mov    0x8(%ebp),%eax
  80272f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802732:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802736:	76 24                	jbe    80275c <memcpy+0x3c>
		while(n >= 8){
  802738:	eb 1c                	jmp    802756 <memcpy+0x36>
			*d64 = *s64;
  80273a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80273d:	8b 50 04             	mov    0x4(%eax),%edx
  802740:	8b 00                	mov    (%eax),%eax
  802742:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802745:	89 01                	mov    %eax,(%ecx)
  802747:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80274a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80274e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802752:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802756:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80275a:	77 de                	ja     80273a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80275c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802760:	74 31                	je     802793 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802762:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802765:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802768:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80276b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80276e:	eb 16                	jmp    802786 <memcpy+0x66>
			*d8++ = *s8++;
  802770:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802773:	8d 50 01             	lea    0x1(%eax),%edx
  802776:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802779:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80277c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80277f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802782:	8a 12                	mov    (%edx),%dl
  802784:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802786:	8b 45 10             	mov    0x10(%ebp),%eax
  802789:	8d 50 ff             	lea    -0x1(%eax),%edx
  80278c:	89 55 10             	mov    %edx,0x10(%ebp)
  80278f:	85 c0                	test   %eax,%eax
  802791:	75 dd                	jne    802770 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802793:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802796:	c9                   	leave  
  802797:	c3                   	ret    

00802798 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802798:	55                   	push   %ebp
  802799:	89 e5                	mov    %esp,%ebp
  80279b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80279e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8027a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ad:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027b0:	73 50                	jae    802802 <memmove+0x6a>
  8027b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8027b8:	01 d0                	add    %edx,%eax
  8027ba:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027bd:	76 43                	jbe    802802 <memmove+0x6a>
		s += n;
  8027bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027cb:	eb 10                	jmp    8027dd <memmove+0x45>
			*--d = *--s;
  8027cd:	ff 4d f8             	decl   -0x8(%ebp)
  8027d0:	ff 4d fc             	decl   -0x4(%ebp)
  8027d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d6:	8a 10                	mov    (%eax),%dl
  8027d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027db:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8027e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8027e6:	85 c0                	test   %eax,%eax
  8027e8:	75 e3                	jne    8027cd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8027ea:	eb 23                	jmp    80280f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8027ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027ef:	8d 50 01             	lea    0x1(%eax),%edx
  8027f2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027f8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027fb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8027fe:	8a 12                	mov    (%edx),%dl
  802800:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802802:	8b 45 10             	mov    0x10(%ebp),%eax
  802805:	8d 50 ff             	lea    -0x1(%eax),%edx
  802808:	89 55 10             	mov    %edx,0x10(%ebp)
  80280b:	85 c0                	test   %eax,%eax
  80280d:	75 dd                	jne    8027ec <memmove+0x54>
			*d++ = *s++;

	return dst;
  80280f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802812:	c9                   	leave  
  802813:	c3                   	ret    

00802814 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
  802817:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80281a:	8b 45 08             	mov    0x8(%ebp),%eax
  80281d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802820:	8b 45 0c             	mov    0xc(%ebp),%eax
  802823:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802826:	eb 2a                	jmp    802852 <memcmp+0x3e>
		if (*s1 != *s2)
  802828:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80282b:	8a 10                	mov    (%eax),%dl
  80282d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802830:	8a 00                	mov    (%eax),%al
  802832:	38 c2                	cmp    %al,%dl
  802834:	74 16                	je     80284c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802836:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802839:	8a 00                	mov    (%eax),%al
  80283b:	0f b6 d0             	movzbl %al,%edx
  80283e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802841:	8a 00                	mov    (%eax),%al
  802843:	0f b6 c0             	movzbl %al,%eax
  802846:	29 c2                	sub    %eax,%edx
  802848:	89 d0                	mov    %edx,%eax
  80284a:	eb 18                	jmp    802864 <memcmp+0x50>
		s1++, s2++;
  80284c:	ff 45 fc             	incl   -0x4(%ebp)
  80284f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802852:	8b 45 10             	mov    0x10(%ebp),%eax
  802855:	8d 50 ff             	lea    -0x1(%eax),%edx
  802858:	89 55 10             	mov    %edx,0x10(%ebp)
  80285b:	85 c0                	test   %eax,%eax
  80285d:	75 c9                	jne    802828 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80285f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
  802869:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80286c:	8b 55 08             	mov    0x8(%ebp),%edx
  80286f:	8b 45 10             	mov    0x10(%ebp),%eax
  802872:	01 d0                	add    %edx,%eax
  802874:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802877:	eb 15                	jmp    80288e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802879:	8b 45 08             	mov    0x8(%ebp),%eax
  80287c:	8a 00                	mov    (%eax),%al
  80287e:	0f b6 d0             	movzbl %al,%edx
  802881:	8b 45 0c             	mov    0xc(%ebp),%eax
  802884:	0f b6 c0             	movzbl %al,%eax
  802887:	39 c2                	cmp    %eax,%edx
  802889:	74 0d                	je     802898 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80288b:	ff 45 08             	incl   0x8(%ebp)
  80288e:	8b 45 08             	mov    0x8(%ebp),%eax
  802891:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802894:	72 e3                	jb     802879 <memfind+0x13>
  802896:	eb 01                	jmp    802899 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802898:	90                   	nop
	return (void *) s;
  802899:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80289c:	c9                   	leave  
  80289d:	c3                   	ret    

0080289e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80289e:	55                   	push   %ebp
  80289f:	89 e5                	mov    %esp,%ebp
  8028a1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8028a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028ab:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028b2:	eb 03                	jmp    8028b7 <strtol+0x19>
		s++;
  8028b4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ba:	8a 00                	mov    (%eax),%al
  8028bc:	3c 20                	cmp    $0x20,%al
  8028be:	74 f4                	je     8028b4 <strtol+0x16>
  8028c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c3:	8a 00                	mov    (%eax),%al
  8028c5:	3c 09                	cmp    $0x9,%al
  8028c7:	74 eb                	je     8028b4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cc:	8a 00                	mov    (%eax),%al
  8028ce:	3c 2b                	cmp    $0x2b,%al
  8028d0:	75 05                	jne    8028d7 <strtol+0x39>
		s++;
  8028d2:	ff 45 08             	incl   0x8(%ebp)
  8028d5:	eb 13                	jmp    8028ea <strtol+0x4c>
	else if (*s == '-')
  8028d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028da:	8a 00                	mov    (%eax),%al
  8028dc:	3c 2d                	cmp    $0x2d,%al
  8028de:	75 0a                	jne    8028ea <strtol+0x4c>
		s++, neg = 1;
  8028e0:	ff 45 08             	incl   0x8(%ebp)
  8028e3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8028ea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028ee:	74 06                	je     8028f6 <strtol+0x58>
  8028f0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8028f4:	75 20                	jne    802916 <strtol+0x78>
  8028f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f9:	8a 00                	mov    (%eax),%al
  8028fb:	3c 30                	cmp    $0x30,%al
  8028fd:	75 17                	jne    802916 <strtol+0x78>
  8028ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802902:	40                   	inc    %eax
  802903:	8a 00                	mov    (%eax),%al
  802905:	3c 78                	cmp    $0x78,%al
  802907:	75 0d                	jne    802916 <strtol+0x78>
		s += 2, base = 16;
  802909:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80290d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802914:	eb 28                	jmp    80293e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802916:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80291a:	75 15                	jne    802931 <strtol+0x93>
  80291c:	8b 45 08             	mov    0x8(%ebp),%eax
  80291f:	8a 00                	mov    (%eax),%al
  802921:	3c 30                	cmp    $0x30,%al
  802923:	75 0c                	jne    802931 <strtol+0x93>
		s++, base = 8;
  802925:	ff 45 08             	incl   0x8(%ebp)
  802928:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80292f:	eb 0d                	jmp    80293e <strtol+0xa0>
	else if (base == 0)
  802931:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802935:	75 07                	jne    80293e <strtol+0xa0>
		base = 10;
  802937:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80293e:	8b 45 08             	mov    0x8(%ebp),%eax
  802941:	8a 00                	mov    (%eax),%al
  802943:	3c 2f                	cmp    $0x2f,%al
  802945:	7e 19                	jle    802960 <strtol+0xc2>
  802947:	8b 45 08             	mov    0x8(%ebp),%eax
  80294a:	8a 00                	mov    (%eax),%al
  80294c:	3c 39                	cmp    $0x39,%al
  80294e:	7f 10                	jg     802960 <strtol+0xc2>
			dig = *s - '0';
  802950:	8b 45 08             	mov    0x8(%ebp),%eax
  802953:	8a 00                	mov    (%eax),%al
  802955:	0f be c0             	movsbl %al,%eax
  802958:	83 e8 30             	sub    $0x30,%eax
  80295b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80295e:	eb 42                	jmp    8029a2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802960:	8b 45 08             	mov    0x8(%ebp),%eax
  802963:	8a 00                	mov    (%eax),%al
  802965:	3c 60                	cmp    $0x60,%al
  802967:	7e 19                	jle    802982 <strtol+0xe4>
  802969:	8b 45 08             	mov    0x8(%ebp),%eax
  80296c:	8a 00                	mov    (%eax),%al
  80296e:	3c 7a                	cmp    $0x7a,%al
  802970:	7f 10                	jg     802982 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802972:	8b 45 08             	mov    0x8(%ebp),%eax
  802975:	8a 00                	mov    (%eax),%al
  802977:	0f be c0             	movsbl %al,%eax
  80297a:	83 e8 57             	sub    $0x57,%eax
  80297d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802980:	eb 20                	jmp    8029a2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802982:	8b 45 08             	mov    0x8(%ebp),%eax
  802985:	8a 00                	mov    (%eax),%al
  802987:	3c 40                	cmp    $0x40,%al
  802989:	7e 39                	jle    8029c4 <strtol+0x126>
  80298b:	8b 45 08             	mov    0x8(%ebp),%eax
  80298e:	8a 00                	mov    (%eax),%al
  802990:	3c 5a                	cmp    $0x5a,%al
  802992:	7f 30                	jg     8029c4 <strtol+0x126>
			dig = *s - 'A' + 10;
  802994:	8b 45 08             	mov    0x8(%ebp),%eax
  802997:	8a 00                	mov    (%eax),%al
  802999:	0f be c0             	movsbl %al,%eax
  80299c:	83 e8 37             	sub    $0x37,%eax
  80299f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8029a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029a8:	7d 19                	jge    8029c3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029aa:	ff 45 08             	incl   0x8(%ebp)
  8029ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029b0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029b4:	89 c2                	mov    %eax,%edx
  8029b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b9:	01 d0                	add    %edx,%eax
  8029bb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029be:	e9 7b ff ff ff       	jmp    80293e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029c3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029c4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029c8:	74 08                	je     8029d2 <strtol+0x134>
		*endptr = (char *) s;
  8029ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029cd:	8b 55 08             	mov    0x8(%ebp),%edx
  8029d0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029d6:	74 07                	je     8029df <strtol+0x141>
  8029d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029db:	f7 d8                	neg    %eax
  8029dd:	eb 03                	jmp    8029e2 <strtol+0x144>
  8029df:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029e2:	c9                   	leave  
  8029e3:	c3                   	ret    

008029e4 <ltostr>:

void
ltostr(long value, char *str)
{
  8029e4:	55                   	push   %ebp
  8029e5:	89 e5                	mov    %esp,%ebp
  8029e7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8029ea:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8029f1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8029f8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029fc:	79 13                	jns    802a11 <ltostr+0x2d>
	{
		neg = 1;
  8029fe:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a05:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a08:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a0b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a0e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a11:	8b 45 08             	mov    0x8(%ebp),%eax
  802a14:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a19:	99                   	cltd   
  802a1a:	f7 f9                	idiv   %ecx
  802a1c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a1f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a22:	8d 50 01             	lea    0x1(%eax),%edx
  802a25:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a28:	89 c2                	mov    %eax,%edx
  802a2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a2d:	01 d0                	add    %edx,%eax
  802a2f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a32:	83 c2 30             	add    $0x30,%edx
  802a35:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a37:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a3a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a3f:	f7 e9                	imul   %ecx
  802a41:	c1 fa 02             	sar    $0x2,%edx
  802a44:	89 c8                	mov    %ecx,%eax
  802a46:	c1 f8 1f             	sar    $0x1f,%eax
  802a49:	29 c2                	sub    %eax,%edx
  802a4b:	89 d0                	mov    %edx,%eax
  802a4d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a50:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a54:	75 bb                	jne    802a11 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a56:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a5d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a60:	48                   	dec    %eax
  802a61:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a64:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a68:	74 3d                	je     802aa7 <ltostr+0xc3>
		start = 1 ;
  802a6a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a71:	eb 34                	jmp    802aa7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a73:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a76:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a79:	01 d0                	add    %edx,%eax
  802a7b:	8a 00                	mov    (%eax),%al
  802a7d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a80:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a83:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a86:	01 c2                	add    %eax,%edx
  802a88:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802a8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a8e:	01 c8                	add    %ecx,%eax
  802a90:	8a 00                	mov    (%eax),%al
  802a92:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802a94:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a97:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9a:	01 c2                	add    %eax,%edx
  802a9c:	8a 45 eb             	mov    -0x15(%ebp),%al
  802a9f:	88 02                	mov    %al,(%edx)
		start++ ;
  802aa1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802aa4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802aa7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aaa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802aad:	7c c4                	jl     802a73 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802aaf:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ab2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab5:	01 d0                	add    %edx,%eax
  802ab7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802aba:	90                   	nop
  802abb:	c9                   	leave  
  802abc:	c3                   	ret    

00802abd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
  802ac0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ac3:	ff 75 08             	pushl  0x8(%ebp)
  802ac6:	e8 c4 f9 ff ff       	call   80248f <strlen>
  802acb:	83 c4 04             	add    $0x4,%esp
  802ace:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ad1:	ff 75 0c             	pushl  0xc(%ebp)
  802ad4:	e8 b6 f9 ff ff       	call   80248f <strlen>
  802ad9:	83 c4 04             	add    $0x4,%esp
  802adc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802adf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802ae6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802aed:	eb 17                	jmp    802b06 <strcconcat+0x49>
		final[s] = str1[s] ;
  802aef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802af2:	8b 45 10             	mov    0x10(%ebp),%eax
  802af5:	01 c2                	add    %eax,%edx
  802af7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802afa:	8b 45 08             	mov    0x8(%ebp),%eax
  802afd:	01 c8                	add    %ecx,%eax
  802aff:	8a 00                	mov    (%eax),%al
  802b01:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802b03:	ff 45 fc             	incl   -0x4(%ebp)
  802b06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b09:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b0c:	7c e1                	jl     802aef <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b0e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b15:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b1c:	eb 1f                	jmp    802b3d <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b21:	8d 50 01             	lea    0x1(%eax),%edx
  802b24:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b27:	89 c2                	mov    %eax,%edx
  802b29:	8b 45 10             	mov    0x10(%ebp),%eax
  802b2c:	01 c2                	add    %eax,%edx
  802b2e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b31:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b34:	01 c8                	add    %ecx,%eax
  802b36:	8a 00                	mov    (%eax),%al
  802b38:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b3a:	ff 45 f8             	incl   -0x8(%ebp)
  802b3d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b40:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b43:	7c d9                	jl     802b1e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b45:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b48:	8b 45 10             	mov    0x10(%ebp),%eax
  802b4b:	01 d0                	add    %edx,%eax
  802b4d:	c6 00 00             	movb   $0x0,(%eax)
}
  802b50:	90                   	nop
  802b51:	c9                   	leave  
  802b52:	c3                   	ret    

00802b53 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b53:	55                   	push   %ebp
  802b54:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b56:	8b 45 14             	mov    0x14(%ebp),%eax
  802b59:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b5f:	8b 45 14             	mov    0x14(%ebp),%eax
  802b62:	8b 00                	mov    (%eax),%eax
  802b64:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b6b:	8b 45 10             	mov    0x10(%ebp),%eax
  802b6e:	01 d0                	add    %edx,%eax
  802b70:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b76:	eb 0c                	jmp    802b84 <strsplit+0x31>
			*string++ = 0;
  802b78:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7b:	8d 50 01             	lea    0x1(%eax),%edx
  802b7e:	89 55 08             	mov    %edx,0x8(%ebp)
  802b81:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b84:	8b 45 08             	mov    0x8(%ebp),%eax
  802b87:	8a 00                	mov    (%eax),%al
  802b89:	84 c0                	test   %al,%al
  802b8b:	74 18                	je     802ba5 <strsplit+0x52>
  802b8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b90:	8a 00                	mov    (%eax),%al
  802b92:	0f be c0             	movsbl %al,%eax
  802b95:	50                   	push   %eax
  802b96:	ff 75 0c             	pushl  0xc(%ebp)
  802b99:	e8 83 fa ff ff       	call   802621 <strchr>
  802b9e:	83 c4 08             	add    $0x8,%esp
  802ba1:	85 c0                	test   %eax,%eax
  802ba3:	75 d3                	jne    802b78 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba8:	8a 00                	mov    (%eax),%al
  802baa:	84 c0                	test   %al,%al
  802bac:	74 5a                	je     802c08 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802bae:	8b 45 14             	mov    0x14(%ebp),%eax
  802bb1:	8b 00                	mov    (%eax),%eax
  802bb3:	83 f8 0f             	cmp    $0xf,%eax
  802bb6:	75 07                	jne    802bbf <strsplit+0x6c>
		{
			return 0;
  802bb8:	b8 00 00 00 00       	mov    $0x0,%eax
  802bbd:	eb 66                	jmp    802c25 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bbf:	8b 45 14             	mov    0x14(%ebp),%eax
  802bc2:	8b 00                	mov    (%eax),%eax
  802bc4:	8d 48 01             	lea    0x1(%eax),%ecx
  802bc7:	8b 55 14             	mov    0x14(%ebp),%edx
  802bca:	89 0a                	mov    %ecx,(%edx)
  802bcc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bd3:	8b 45 10             	mov    0x10(%ebp),%eax
  802bd6:	01 c2                	add    %eax,%edx
  802bd8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bdb:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bdd:	eb 03                	jmp    802be2 <strsplit+0x8f>
			string++;
  802bdf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802be2:	8b 45 08             	mov    0x8(%ebp),%eax
  802be5:	8a 00                	mov    (%eax),%al
  802be7:	84 c0                	test   %al,%al
  802be9:	74 8b                	je     802b76 <strsplit+0x23>
  802beb:	8b 45 08             	mov    0x8(%ebp),%eax
  802bee:	8a 00                	mov    (%eax),%al
  802bf0:	0f be c0             	movsbl %al,%eax
  802bf3:	50                   	push   %eax
  802bf4:	ff 75 0c             	pushl  0xc(%ebp)
  802bf7:	e8 25 fa ff ff       	call   802621 <strchr>
  802bfc:	83 c4 08             	add    $0x8,%esp
  802bff:	85 c0                	test   %eax,%eax
  802c01:	74 dc                	je     802bdf <strsplit+0x8c>
			string++;
	}
  802c03:	e9 6e ff ff ff       	jmp    802b76 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c08:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c09:	8b 45 14             	mov    0x14(%ebp),%eax
  802c0c:	8b 00                	mov    (%eax),%eax
  802c0e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c15:	8b 45 10             	mov    0x10(%ebp),%eax
  802c18:	01 d0                	add    %edx,%eax
  802c1a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c20:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c25:	c9                   	leave  
  802c26:	c3                   	ret    

00802c27 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c27:	55                   	push   %ebp
  802c28:	89 e5                	mov    %esp,%ebp
  802c2a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c30:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c33:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c3a:	eb 4a                	jmp    802c86 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c3c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c42:	01 c2                	add    %eax,%edx
  802c44:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c4a:	01 c8                	add    %ecx,%eax
  802c4c:	8a 00                	mov    (%eax),%al
  802c4e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c50:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c56:	01 d0                	add    %edx,%eax
  802c58:	8a 00                	mov    (%eax),%al
  802c5a:	3c 40                	cmp    $0x40,%al
  802c5c:	7e 25                	jle    802c83 <str2lower+0x5c>
  802c5e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c61:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c64:	01 d0                	add    %edx,%eax
  802c66:	8a 00                	mov    (%eax),%al
  802c68:	3c 5a                	cmp    $0x5a,%al
  802c6a:	7f 17                	jg     802c83 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c6c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c72:	01 d0                	add    %edx,%eax
  802c74:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c77:	8b 55 08             	mov    0x8(%ebp),%edx
  802c7a:	01 ca                	add    %ecx,%edx
  802c7c:	8a 12                	mov    (%edx),%dl
  802c7e:	83 c2 20             	add    $0x20,%edx
  802c81:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c83:	ff 45 fc             	incl   -0x4(%ebp)
  802c86:	ff 75 0c             	pushl  0xc(%ebp)
  802c89:	e8 01 f8 ff ff       	call   80248f <strlen>
  802c8e:	83 c4 04             	add    $0x4,%esp
  802c91:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802c94:	7f a6                	jg     802c3c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802c96:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c99:	c9                   	leave  
  802c9a:	c3                   	ret    

00802c9b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802c9b:	55                   	push   %ebp
  802c9c:	89 e5                	mov    %esp,%ebp
  802c9e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802ca1:	a1 10 60 80 00       	mov    0x806010,%eax
  802ca6:	85 c0                	test   %eax,%eax
  802ca8:	74 2d                	je     802cd7 <uheap_init+0x3c>
	{
		buddy_init();
  802caa:	e8 38 0d 00 00       	call   8039e7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802caf:	e8 e2 0b 00 00       	call   803896 <sys_get_uheap_strategy>
  802cb4:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802cb9:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802cc0:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cc3:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802cca:	00 00 80 
		__firstTimeFlag = 0;
  802ccd:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802cd4:	00 00 00 
	}
}
  802cd7:	90                   	nop
  802cd8:	c9                   	leave  
  802cd9:	c3                   	ret    

00802cda <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802cda:	55                   	push   %ebp
  802cdb:	89 e5                	mov    %esp,%ebp
  802cdd:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802ce6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ce9:	05 00 00 00 80       	add    $0x80000000,%eax
  802cee:	c1 e8 0c             	shr    $0xc,%eax
  802cf1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802cf4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cf7:	c9                   	leave  
  802cf8:	c3                   	ret    

00802cf9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802cf9:	55                   	push   %ebp
  802cfa:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802cff:	05 00 00 08 00       	add    $0x80000,%eax
  802d04:	c1 e0 0c             	shl    $0xc,%eax
}
  802d07:	5d                   	pop    %ebp
  802d08:	c3                   	ret    

00802d09 <uremgap>:

void uremgap(uint32 curgap)
{
  802d09:	55                   	push   %ebp
  802d0a:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d16:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d1b:	74 1d                	je     802d3a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d20:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d27:	8b 55 08             	mov    0x8(%ebp),%edx
  802d2a:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802d31:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802d38:	eb 0f                	jmp    802d49 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3d:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d44:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802d49:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4c:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d53:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d58:	74 1d                	je     802d77 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5d:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d64:	8b 55 08             	mov    0x8(%ebp),%edx
  802d67:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802d6e:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802d75:	eb 0f                	jmp    802d86 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802d77:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d81:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802d86:	8b 45 08             	mov    0x8(%ebp),%eax
  802d89:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802d90:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802d94:	8b 45 08             	mov    0x8(%ebp),%eax
  802d97:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802d9e:	00 00 00 a0 
}
  802da2:	90                   	nop
  802da3:	5d                   	pop    %ebp
  802da4:	c3                   	ret    

00802da5 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802da5:	55                   	push   %ebp
  802da6:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dab:	8b 55 08             	mov    0x8(%ebp),%edx
  802dae:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802db5:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802dbc:	75 1a                	jne    802dd8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802dbe:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc7:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802dce:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd1:	a3 08 60 80 00       	mov    %eax,0x806008
  802dd6:	eb 21                	jmp    802df9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802dd8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ddb:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802de2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de5:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802dec:	8b 45 08             	mov    0x8(%ebp),%eax
  802def:	8b 55 0c             	mov    0xc(%ebp),%edx
  802df2:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802df9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dfc:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e03:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e08:	74 16                	je     802e20 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802e0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e0d:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e14:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e17:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802e1e:	eb 08                	jmp    802e28 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e23:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802e28:	90                   	nop
  802e29:	5d                   	pop    %ebp
  802e2a:	c3                   	ret    

00802e2b <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e2b:	55                   	push   %ebp
  802e2c:	89 e5                	mov    %esp,%ebp
  802e2e:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802e31:	83 ec 0c             	sub    $0xc,%esp
  802e34:	68 00 10 00 00       	push   $0x1000
  802e39:	e8 6a 00 00 00       	call   802ea8 <malloc>
  802e3e:	83 c4 10             	add    $0x10,%esp
  802e41:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802e44:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e48:	75 07                	jne    802e51 <create_buddy_space+0x26>
  802e4a:	b8 00 00 00 00       	mov    $0x0,%eax
  802e4f:	eb 22                	jmp    802e73 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802e51:	83 ec 0c             	sub    $0xc,%esp
  802e54:	ff 75 f4             	pushl  -0xc(%ebp)
  802e57:	e8 7e fe ff ff       	call   802cda <ugetindex>
  802e5c:	83 c4 10             	add    $0x10,%esp
  802e5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802e62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e65:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802e6c:	01 00 00 00 
	return va;
  802e70:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e73:	c9                   	leave  
  802e74:	c3                   	ret    

00802e75 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e75:	55                   	push   %ebp
  802e76:	89 e5                	mov    %esp,%ebp
  802e78:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802e7b:	ff 75 08             	pushl  0x8(%ebp)
  802e7e:	e8 57 fe ff ff       	call   802cda <ugetindex>
  802e83:	83 c4 04             	add    $0x4,%esp
  802e86:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802e89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8c:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  802e93:	00 00 00 00 
	free(va);
  802e97:	83 ec 0c             	sub    $0xc,%esp
  802e9a:	ff 75 08             	pushl  0x8(%ebp)
  802e9d:	e8 4c 02 00 00       	call   8030ee <free>
  802ea2:	83 c4 10             	add    $0x10,%esp
}
  802ea5:	90                   	nop
  802ea6:	c9                   	leave  
  802ea7:	c3                   	ret    

00802ea8 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802ea8:	55                   	push   %ebp
  802ea9:	89 e5                	mov    %esp,%ebp
  802eab:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802eae:	e8 e8 fd ff ff       	call   802c9b <uheap_init>
	if (size == 0) return NULL ;
  802eb3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802eb7:	75 0a                	jne    802ec3 <malloc+0x1b>
  802eb9:	b8 00 00 00 00       	mov    $0x0,%eax
  802ebe:	e9 29 02 00 00       	jmp    8030ec <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802ec3:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802eca:	77 13                	ja     802edf <malloc+0x37>
  802ecc:	83 ec 0c             	sub    $0xc,%esp
  802ecf:	ff 75 08             	pushl  0x8(%ebp)
  802ed2:	e8 ca 0b 00 00       	call   803aa1 <alloc_block>
  802ed7:	83 c4 10             	add    $0x10,%esp
  802eda:	e9 0d 02 00 00       	jmp    8030ec <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802edf:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802ee6:	76 0a                	jbe    802ef2 <malloc+0x4a>
  802ee8:	b8 00 00 00 00       	mov    $0x0,%eax
  802eed:	e9 fa 01 00 00       	jmp    8030ec <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802ef2:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802ef9:	8b 55 08             	mov    0x8(%ebp),%edx
  802efc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eff:	01 d0                	add    %edx,%eax
  802f01:	48                   	dec    %eax
  802f02:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f08:	ba 00 00 00 00       	mov    $0x0,%edx
  802f0d:	f7 75 ec             	divl   -0x14(%ebp)
  802f10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f13:	29 d0                	sub    %edx,%eax
  802f15:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802f18:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f1f:	a1 08 60 80 00       	mov    0x806008,%eax
  802f24:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f27:	eb 4b                	jmp    802f74 <malloc+0xcc>
	{
		if(usz[cur] == size){
  802f29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f33:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f36:	75 08                	jne    802f40 <malloc+0x98>
			mx = cur;
  802f38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802f3e:	eb 3d                	jmp    802f7d <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802f40:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f47:	74 18                	je     802f61 <malloc+0xb9>
  802f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4c:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  802f53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f56:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f5d:	39 c2                	cmp    %eax,%edx
  802f5f:	73 06                	jae    802f67 <malloc+0xbf>
  802f61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f64:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f67:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f6a:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f71:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f74:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802f7b:	75 ac                	jne    802f29 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802f7d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f84:	0f 84 a3 00 00 00    	je     80302d <malloc+0x185>
  802f8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f8d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f94:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f97:	0f 86 90 00 00 00    	jbe    80302d <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802f9d:	83 ec 0c             	sub    $0xc,%esp
  802fa0:	ff 75 f0             	pushl  -0x10(%ebp)
  802fa3:	e8 51 fd ff ff       	call   802cf9 <ugetaddr>
  802fa8:	83 c4 10             	add    $0x10,%esp
  802fab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802fae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb1:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802fb8:	2b 45 08             	sub    0x8(%ebp),%eax
  802fbb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802fbe:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc1:	c1 e8 0c             	shr    $0xc,%eax
  802fc4:	89 c2                	mov    %eax,%edx
  802fc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc9:	01 d0                	add    %edx,%eax
  802fcb:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802fce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd1:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802fd8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802fdb:	83 ec 0c             	sub    $0xc,%esp
  802fde:	ff 75 f0             	pushl  -0x10(%ebp)
  802fe1:	e8 23 fd ff ff       	call   802d09 <uremgap>
  802fe6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fec:	8b 55 08             	mov    0x8(%ebp),%edx
  802fef:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  802ff6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ff9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ffc:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803003:	83 ec 08             	sub    $0x8,%esp
  803006:	ff 75 dc             	pushl  -0x24(%ebp)
  803009:	ff 75 d8             	pushl  -0x28(%ebp)
  80300c:	e8 94 fd ff ff       	call   802da5 <uaddgap>
  803011:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803014:	83 ec 08             	sub    $0x8,%esp
  803017:	ff 75 08             	pushl  0x8(%ebp)
  80301a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80301d:	e8 a9 09 00 00       	call   8039cb <sys_allocate_user_mem>
  803022:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803025:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803028:	e9 bf 00 00 00       	jmp    8030ec <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80302d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803034:	74 51                	je     803087 <malloc+0x1df>
  803036:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803039:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803040:	3b 45 08             	cmp    0x8(%ebp),%eax
  803043:	75 42                	jne    803087 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803045:	83 ec 0c             	sub    $0xc,%esp
  803048:	ff 75 f0             	pushl  -0x10(%ebp)
  80304b:	e8 a9 fc ff ff       	call   802cf9 <ugetaddr>
  803050:	83 c4 10             	add    $0x10,%esp
  803053:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803056:	83 ec 0c             	sub    $0xc,%esp
  803059:	ff 75 f0             	pushl  -0x10(%ebp)
  80305c:	e8 a8 fc ff ff       	call   802d09 <uremgap>
  803061:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803064:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803067:	8b 55 08             	mov    0x8(%ebp),%edx
  80306a:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803071:	83 ec 08             	sub    $0x8,%esp
  803074:	ff 75 08             	pushl  0x8(%ebp)
  803077:	ff 75 d4             	pushl  -0x2c(%ebp)
  80307a:	e8 4c 09 00 00       	call   8039cb <sys_allocate_user_mem>
  80307f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803082:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803085:	eb 65                	jmp    8030ec <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803087:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80308c:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803091:	29 c2                	sub    %eax,%edx
  803093:	89 d0                	mov    %edx,%eax
  803095:	3b 45 08             	cmp    0x8(%ebp),%eax
  803098:	73 07                	jae    8030a1 <malloc+0x1f9>
  80309a:	b8 00 00 00 00       	mov    $0x0,%eax
  80309f:	eb 4b                	jmp    8030ec <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8030a1:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8030a6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8030a9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030ac:	83 ec 0c             	sub    $0xc,%esp
  8030af:	50                   	push   %eax
  8030b0:	e8 25 fc ff ff       	call   802cda <ugetindex>
  8030b5:	83 c4 10             	add    $0x10,%esp
  8030b8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8030bb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030be:	8b 55 08             	mov    0x8(%ebp),%edx
  8030c1:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8030c8:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8030ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d1:	01 d0                	add    %edx,%eax
  8030d3:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8030d8:	83 ec 08             	sub    $0x8,%esp
  8030db:	ff 75 08             	pushl  0x8(%ebp)
  8030de:	ff 75 d0             	pushl  -0x30(%ebp)
  8030e1:	e8 e5 08 00 00       	call   8039cb <sys_allocate_user_mem>
  8030e6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030e9:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8030ec:	c9                   	leave  
  8030ed:	c3                   	ret    

008030ee <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8030ee:	55                   	push   %ebp
  8030ef:	89 e5                	mov    %esp,%ebp
  8030f1:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8030f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8030fa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030fd:	85 c0                	test   %eax,%eax
  8030ff:	0f 89 fd 01 00 00    	jns    803302 <free+0x214>
  803105:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80310a:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80310d:	0f 83 ef 01 00 00    	jae    803302 <free+0x214>
  803113:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803117:	0f 84 e5 01 00 00    	je     803302 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80311d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803120:	50                   	push   %eax
  803121:	e8 b4 fb ff ff       	call   802cda <ugetindex>
  803126:	83 c4 04             	add    $0x4,%esp
  803129:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80312c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80312f:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803136:	85 c0                	test   %eax,%eax
  803138:	74 13                	je     80314d <free+0x5f>
		free_block(virtual_address);
  80313a:	83 ec 0c             	sub    $0xc,%esp
  80313d:	ff 75 08             	pushl  0x8(%ebp)
  803140:	e8 12 0e 00 00       	call   803f57 <free_block>
  803145:	83 c4 10             	add    $0x10,%esp
		return;
  803148:	e9 b9 01 00 00       	jmp    803306 <free+0x218>
	}
	uint32 size = usz[index];
  80314d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803150:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803157:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80315a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80315d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803160:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803167:	a1 08 60 80 00       	mov    0x806008,%eax
  80316c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80316f:	eb 1b                	jmp    80318c <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803171:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803174:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803177:	73 1e                	jae    803197 <free+0xa9>
  803179:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80317f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803182:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803189:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80318c:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803193:	75 dc                	jne    803171 <free+0x83>
  803195:	eb 01                	jmp    803198 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803197:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803198:	83 ec 08             	sub    $0x8,%esp
  80319b:	ff 75 e0             	pushl  -0x20(%ebp)
  80319e:	ff 75 f0             	pushl  -0x10(%ebp)
  8031a1:	e8 ff fb ff ff       	call   802da5 <uaddgap>
  8031a6:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8031a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ac:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8031b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b9:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8031c0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8031c3:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8031ca:	74 55                	je     803221 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8031cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031cf:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031d6:	c1 e8 0c             	shr    $0xc,%eax
  8031d9:	89 c2                	mov    %eax,%edx
  8031db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031de:	01 d0                	add    %edx,%eax
  8031e0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031e3:	75 3c                	jne    803221 <free+0x133>
			usz[cur] += usz[nxt];
  8031e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e8:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8031ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031f2:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031f9:	01 c2                	add    %eax,%edx
  8031fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031fe:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803205:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803208:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80320f:	00 00 00 00 
			uremgap(nxt);
  803213:	83 ec 0c             	sub    $0xc,%esp
  803216:	ff 75 dc             	pushl  -0x24(%ebp)
  803219:	e8 eb fa ff ff       	call   802d09 <uremgap>
  80321e:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803221:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803228:	74 5b                	je     803285 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80322a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80322d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803234:	c1 e8 0c             	shr    $0xc,%eax
  803237:	89 c2                	mov    %eax,%edx
  803239:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80323c:	01 d0                	add    %edx,%eax
  80323e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803241:	75 42                	jne    803285 <free+0x197>
			usz[prv] += usz[cur];
  803243:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803246:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80324d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803250:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803257:	01 c2                	add    %eax,%edx
  803259:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80325c:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803263:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803266:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80326d:	00 00 00 00 
			uremgap(cur);
  803271:	83 ec 0c             	sub    $0xc,%esp
  803274:	ff 75 e0             	pushl  -0x20(%ebp)
  803277:	e8 8d fa ff ff       	call   802d09 <uremgap>
  80327c:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80327f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803282:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803285:	83 ec 08             	sub    $0x8,%esp
  803288:	ff 75 e4             	pushl  -0x1c(%ebp)
  80328b:	ff 75 ec             	pushl  -0x14(%ebp)
  80328e:	e8 1c 07 00 00       	call   8039af <sys_free_user_mem>
  803293:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803296:	eb 5c                	jmp    8032f4 <free+0x206>
		uint32 tmp = ULastGap;
  803298:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80329d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8032a0:	83 ec 0c             	sub    $0xc,%esp
  8032a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032a6:	e8 4e fa ff ff       	call   802cf9 <ugetaddr>
  8032ab:	83 c4 10             	add    $0x10,%esp
  8032ae:	89 c2                	mov    %eax,%edx
  8032b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b3:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032ba:	01 c2                	add    %eax,%edx
  8032bc:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032c1:	39 c2                	cmp    %eax,%edx
  8032c3:	75 40                	jne    803305 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8032c5:	83 ec 0c             	sub    $0xc,%esp
  8032c8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032cb:	e8 29 fa ff ff       	call   802cf9 <ugetaddr>
  8032d0:	83 c4 10             	add    $0x10,%esp
  8032d3:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8032d8:	83 ec 0c             	sub    $0xc,%esp
  8032db:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032de:	e8 26 fa ff ff       	call   802d09 <uremgap>
  8032e3:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8032e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e9:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8032f0:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8032f4:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8032f9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032fe:	75 98                	jne    803298 <free+0x1aa>
  803300:	eb 04                	jmp    803306 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803302:	90                   	nop
  803303:	eb 01                	jmp    803306 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803305:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803306:	c9                   	leave  
  803307:	c3                   	ret    

00803308 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803308:	55                   	push   %ebp
  803309:	89 e5                	mov    %esp,%ebp
  80330b:	83 ec 38             	sub    $0x38,%esp
  80330e:	8b 45 10             	mov    0x10(%ebp),%eax
  803311:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803314:	e8 82 f9 ff ff       	call   802c9b <uheap_init>
	if (size == 0) return NULL ;
  803319:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80331d:	75 0a                	jne    803329 <smalloc+0x21>
  80331f:	b8 00 00 00 00       	mov    $0x0,%eax
  803324:	e9 87 00 00 00       	jmp    8033b0 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803329:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803330:	8b 55 0c             	mov    0xc(%ebp),%edx
  803333:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803336:	01 d0                	add    %edx,%eax
  803338:	48                   	dec    %eax
  803339:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80333c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80333f:	ba 00 00 00 00       	mov    $0x0,%edx
  803344:	f7 75 f4             	divl   -0xc(%ebp)
  803347:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80334a:	29 d0                	sub    %edx,%eax
  80334c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80334f:	83 ec 0c             	sub    $0xc,%esp
  803352:	ff 75 ec             	pushl  -0x14(%ebp)
  803355:	e8 4e fb ff ff       	call   802ea8 <malloc>
  80335a:	83 c4 10             	add    $0x10,%esp
  80335d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803360:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803364:	75 07                	jne    80336d <smalloc+0x65>
  803366:	b8 00 00 00 00       	mov    $0x0,%eax
  80336b:	eb 43                	jmp    8033b0 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80336d:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803371:	ff 75 e8             	pushl  -0x18(%ebp)
  803374:	50                   	push   %eax
  803375:	ff 75 0c             	pushl  0xc(%ebp)
  803378:	ff 75 08             	pushl  0x8(%ebp)
  80337b:	e8 eb 02 00 00       	call   80366b <sys_create_shared_object>
  803380:	83 c4 10             	add    $0x10,%esp
  803383:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803386:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80338a:	74 0c                	je     803398 <smalloc+0x90>
  80338c:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803390:	74 06                	je     803398 <smalloc+0x90>
  803392:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803396:	75 15                	jne    8033ad <smalloc+0xa5>
		free(va);
  803398:	83 ec 0c             	sub    $0xc,%esp
  80339b:	ff 75 e8             	pushl  -0x18(%ebp)
  80339e:	e8 4b fd ff ff       	call   8030ee <free>
  8033a3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033a6:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ab:	eb 03                	jmp    8033b0 <smalloc+0xa8>
	}
	return va;
  8033ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8033b0:	c9                   	leave  
  8033b1:	c3                   	ret    

008033b2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8033b2:	55                   	push   %ebp
  8033b3:	89 e5                	mov    %esp,%ebp
  8033b5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033b8:	e8 de f8 ff ff       	call   802c9b <uheap_init>
	//==============================================================
	int size = 0;
  8033bd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8033c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c7:	83 ec 04             	sub    $0x4,%esp
  8033ca:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8033cd:	52                   	push   %edx
  8033ce:	ff 75 0c             	pushl  0xc(%ebp)
  8033d1:	50                   	push   %eax
  8033d2:	e8 be 02 00 00       	call   803695 <sys_get_share_info>
  8033d7:	83 c4 10             	add    $0x10,%esp
  8033da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8033dd:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8033e1:	75 07                	jne    8033ea <sget+0x38>
  8033e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8033e8:	eb 6b                	jmp    803455 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8033ea:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8033f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033f4:	89 c2                	mov    %eax,%edx
  8033f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f9:	01 d0                	add    %edx,%eax
  8033fb:	48                   	dec    %eax
  8033fc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8033ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803402:	ba 00 00 00 00       	mov    $0x0,%edx
  803407:	f7 75 f0             	divl   -0x10(%ebp)
  80340a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80340d:	29 d0                	sub    %edx,%eax
  80340f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803412:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803415:	83 ec 0c             	sub    $0xc,%esp
  803418:	50                   	push   %eax
  803419:	e8 8a fa ff ff       	call   802ea8 <malloc>
  80341e:	83 c4 10             	add    $0x10,%esp
  803421:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803424:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803428:	75 07                	jne    803431 <sget+0x7f>
  80342a:	b8 00 00 00 00       	mov    $0x0,%eax
  80342f:	eb 24                	jmp    803455 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803431:	83 ec 08             	sub    $0x8,%esp
  803434:	ff 75 e8             	pushl  -0x18(%ebp)
  803437:	ff 75 f4             	pushl  -0xc(%ebp)
  80343a:	e8 74 02 00 00       	call   8036b3 <sys_get_shared_object>
  80343f:	83 c4 10             	add    $0x10,%esp
  803442:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803445:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803449:	75 05                	jne    803450 <sget+0x9e>
  80344b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80344e:	eb 05                	jmp    803455 <sget+0xa3>
	else return NULL;
  803450:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803455:	c9                   	leave  
  803456:	c3                   	ret    

00803457 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803457:	55                   	push   %ebp
  803458:	89 e5                	mov    %esp,%ebp
  80345a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80345d:	83 ec 04             	sub    $0x4,%esp
  803460:	68 e8 53 80 00       	push   $0x8053e8
  803465:	68 0b 01 00 00       	push   $0x10b
  80346a:	68 0c 54 80 00       	push   $0x80540c
  80346f:	e8 74 e6 ff ff       	call   801ae8 <_panic>

00803474 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803474:	55                   	push   %ebp
  803475:	89 e5                	mov    %esp,%ebp
  803477:	57                   	push   %edi
  803478:	56                   	push   %esi
  803479:	53                   	push   %ebx
  80347a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80347d:	8b 45 08             	mov    0x8(%ebp),%eax
  803480:	8b 55 0c             	mov    0xc(%ebp),%edx
  803483:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803486:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803489:	8b 7d 18             	mov    0x18(%ebp),%edi
  80348c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80348f:	cd 30                	int    $0x30
  803491:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803494:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803497:	83 c4 10             	add    $0x10,%esp
  80349a:	5b                   	pop    %ebx
  80349b:	5e                   	pop    %esi
  80349c:	5f                   	pop    %edi
  80349d:	5d                   	pop    %ebp
  80349e:	c3                   	ret    

0080349f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80349f:	55                   	push   %ebp
  8034a0:	89 e5                	mov    %esp,%ebp
  8034a2:	83 ec 04             	sub    $0x4,%esp
  8034a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8034a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8034ab:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8034ae:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8034b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b5:	6a 00                	push   $0x0
  8034b7:	51                   	push   %ecx
  8034b8:	52                   	push   %edx
  8034b9:	ff 75 0c             	pushl  0xc(%ebp)
  8034bc:	50                   	push   %eax
  8034bd:	6a 00                	push   $0x0
  8034bf:	e8 b0 ff ff ff       	call   803474 <syscall>
  8034c4:	83 c4 18             	add    $0x18,%esp
}
  8034c7:	90                   	nop
  8034c8:	c9                   	leave  
  8034c9:	c3                   	ret    

008034ca <sys_cgetc>:

int
sys_cgetc(void)
{
  8034ca:	55                   	push   %ebp
  8034cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8034cd:	6a 00                	push   $0x0
  8034cf:	6a 00                	push   $0x0
  8034d1:	6a 00                	push   $0x0
  8034d3:	6a 00                	push   $0x0
  8034d5:	6a 00                	push   $0x0
  8034d7:	6a 02                	push   $0x2
  8034d9:	e8 96 ff ff ff       	call   803474 <syscall>
  8034de:	83 c4 18             	add    $0x18,%esp
}
  8034e1:	c9                   	leave  
  8034e2:	c3                   	ret    

008034e3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8034e3:	55                   	push   %ebp
  8034e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8034e6:	6a 00                	push   $0x0
  8034e8:	6a 00                	push   $0x0
  8034ea:	6a 00                	push   $0x0
  8034ec:	6a 00                	push   $0x0
  8034ee:	6a 00                	push   $0x0
  8034f0:	6a 03                	push   $0x3
  8034f2:	e8 7d ff ff ff       	call   803474 <syscall>
  8034f7:	83 c4 18             	add    $0x18,%esp
}
  8034fa:	90                   	nop
  8034fb:	c9                   	leave  
  8034fc:	c3                   	ret    

008034fd <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8034fd:	55                   	push   %ebp
  8034fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803500:	6a 00                	push   $0x0
  803502:	6a 00                	push   $0x0
  803504:	6a 00                	push   $0x0
  803506:	6a 00                	push   $0x0
  803508:	6a 00                	push   $0x0
  80350a:	6a 04                	push   $0x4
  80350c:	e8 63 ff ff ff       	call   803474 <syscall>
  803511:	83 c4 18             	add    $0x18,%esp
}
  803514:	90                   	nop
  803515:	c9                   	leave  
  803516:	c3                   	ret    

00803517 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803517:	55                   	push   %ebp
  803518:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80351a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80351d:	8b 45 08             	mov    0x8(%ebp),%eax
  803520:	6a 00                	push   $0x0
  803522:	6a 00                	push   $0x0
  803524:	6a 00                	push   $0x0
  803526:	52                   	push   %edx
  803527:	50                   	push   %eax
  803528:	6a 08                	push   $0x8
  80352a:	e8 45 ff ff ff       	call   803474 <syscall>
  80352f:	83 c4 18             	add    $0x18,%esp
}
  803532:	c9                   	leave  
  803533:	c3                   	ret    

00803534 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803534:	55                   	push   %ebp
  803535:	89 e5                	mov    %esp,%ebp
  803537:	56                   	push   %esi
  803538:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803539:	8b 75 18             	mov    0x18(%ebp),%esi
  80353c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80353f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803542:	8b 55 0c             	mov    0xc(%ebp),%edx
  803545:	8b 45 08             	mov    0x8(%ebp),%eax
  803548:	56                   	push   %esi
  803549:	53                   	push   %ebx
  80354a:	51                   	push   %ecx
  80354b:	52                   	push   %edx
  80354c:	50                   	push   %eax
  80354d:	6a 09                	push   $0x9
  80354f:	e8 20 ff ff ff       	call   803474 <syscall>
  803554:	83 c4 18             	add    $0x18,%esp
}
  803557:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80355a:	5b                   	pop    %ebx
  80355b:	5e                   	pop    %esi
  80355c:	5d                   	pop    %ebp
  80355d:	c3                   	ret    

0080355e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80355e:	55                   	push   %ebp
  80355f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803561:	6a 00                	push   $0x0
  803563:	6a 00                	push   $0x0
  803565:	6a 00                	push   $0x0
  803567:	6a 00                	push   $0x0
  803569:	ff 75 08             	pushl  0x8(%ebp)
  80356c:	6a 0a                	push   $0xa
  80356e:	e8 01 ff ff ff       	call   803474 <syscall>
  803573:	83 c4 18             	add    $0x18,%esp
}
  803576:	c9                   	leave  
  803577:	c3                   	ret    

00803578 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803578:	55                   	push   %ebp
  803579:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80357b:	6a 00                	push   $0x0
  80357d:	6a 00                	push   $0x0
  80357f:	6a 00                	push   $0x0
  803581:	ff 75 0c             	pushl  0xc(%ebp)
  803584:	ff 75 08             	pushl  0x8(%ebp)
  803587:	6a 0b                	push   $0xb
  803589:	e8 e6 fe ff ff       	call   803474 <syscall>
  80358e:	83 c4 18             	add    $0x18,%esp
}
  803591:	c9                   	leave  
  803592:	c3                   	ret    

00803593 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803593:	55                   	push   %ebp
  803594:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803596:	6a 00                	push   $0x0
  803598:	6a 00                	push   $0x0
  80359a:	6a 00                	push   $0x0
  80359c:	6a 00                	push   $0x0
  80359e:	6a 00                	push   $0x0
  8035a0:	6a 0c                	push   $0xc
  8035a2:	e8 cd fe ff ff       	call   803474 <syscall>
  8035a7:	83 c4 18             	add    $0x18,%esp
}
  8035aa:	c9                   	leave  
  8035ab:	c3                   	ret    

008035ac <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8035ac:	55                   	push   %ebp
  8035ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8035af:	6a 00                	push   $0x0
  8035b1:	6a 00                	push   $0x0
  8035b3:	6a 00                	push   $0x0
  8035b5:	6a 00                	push   $0x0
  8035b7:	6a 00                	push   $0x0
  8035b9:	6a 0d                	push   $0xd
  8035bb:	e8 b4 fe ff ff       	call   803474 <syscall>
  8035c0:	83 c4 18             	add    $0x18,%esp
}
  8035c3:	c9                   	leave  
  8035c4:	c3                   	ret    

008035c5 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8035c5:	55                   	push   %ebp
  8035c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8035c8:	6a 00                	push   $0x0
  8035ca:	6a 00                	push   $0x0
  8035cc:	6a 00                	push   $0x0
  8035ce:	6a 00                	push   $0x0
  8035d0:	6a 00                	push   $0x0
  8035d2:	6a 0e                	push   $0xe
  8035d4:	e8 9b fe ff ff       	call   803474 <syscall>
  8035d9:	83 c4 18             	add    $0x18,%esp
}
  8035dc:	c9                   	leave  
  8035dd:	c3                   	ret    

008035de <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8035de:	55                   	push   %ebp
  8035df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8035e1:	6a 00                	push   $0x0
  8035e3:	6a 00                	push   $0x0
  8035e5:	6a 00                	push   $0x0
  8035e7:	6a 00                	push   $0x0
  8035e9:	6a 00                	push   $0x0
  8035eb:	6a 0f                	push   $0xf
  8035ed:	e8 82 fe ff ff       	call   803474 <syscall>
  8035f2:	83 c4 18             	add    $0x18,%esp
}
  8035f5:	c9                   	leave  
  8035f6:	c3                   	ret    

008035f7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8035f7:	55                   	push   %ebp
  8035f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8035fa:	6a 00                	push   $0x0
  8035fc:	6a 00                	push   $0x0
  8035fe:	6a 00                	push   $0x0
  803600:	6a 00                	push   $0x0
  803602:	ff 75 08             	pushl  0x8(%ebp)
  803605:	6a 10                	push   $0x10
  803607:	e8 68 fe ff ff       	call   803474 <syscall>
  80360c:	83 c4 18             	add    $0x18,%esp
}
  80360f:	c9                   	leave  
  803610:	c3                   	ret    

00803611 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803611:	55                   	push   %ebp
  803612:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803614:	6a 00                	push   $0x0
  803616:	6a 00                	push   $0x0
  803618:	6a 00                	push   $0x0
  80361a:	6a 00                	push   $0x0
  80361c:	6a 00                	push   $0x0
  80361e:	6a 11                	push   $0x11
  803620:	e8 4f fe ff ff       	call   803474 <syscall>
  803625:	83 c4 18             	add    $0x18,%esp
}
  803628:	90                   	nop
  803629:	c9                   	leave  
  80362a:	c3                   	ret    

0080362b <sys_cputc>:

void
sys_cputc(const char c)
{
  80362b:	55                   	push   %ebp
  80362c:	89 e5                	mov    %esp,%ebp
  80362e:	83 ec 04             	sub    $0x4,%esp
  803631:	8b 45 08             	mov    0x8(%ebp),%eax
  803634:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803637:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80363b:	6a 00                	push   $0x0
  80363d:	6a 00                	push   $0x0
  80363f:	6a 00                	push   $0x0
  803641:	6a 00                	push   $0x0
  803643:	50                   	push   %eax
  803644:	6a 01                	push   $0x1
  803646:	e8 29 fe ff ff       	call   803474 <syscall>
  80364b:	83 c4 18             	add    $0x18,%esp
}
  80364e:	90                   	nop
  80364f:	c9                   	leave  
  803650:	c3                   	ret    

00803651 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803651:	55                   	push   %ebp
  803652:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803654:	6a 00                	push   $0x0
  803656:	6a 00                	push   $0x0
  803658:	6a 00                	push   $0x0
  80365a:	6a 00                	push   $0x0
  80365c:	6a 00                	push   $0x0
  80365e:	6a 14                	push   $0x14
  803660:	e8 0f fe ff ff       	call   803474 <syscall>
  803665:	83 c4 18             	add    $0x18,%esp
}
  803668:	90                   	nop
  803669:	c9                   	leave  
  80366a:	c3                   	ret    

0080366b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80366b:	55                   	push   %ebp
  80366c:	89 e5                	mov    %esp,%ebp
  80366e:	83 ec 04             	sub    $0x4,%esp
  803671:	8b 45 10             	mov    0x10(%ebp),%eax
  803674:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803677:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80367a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80367e:	8b 45 08             	mov    0x8(%ebp),%eax
  803681:	6a 00                	push   $0x0
  803683:	51                   	push   %ecx
  803684:	52                   	push   %edx
  803685:	ff 75 0c             	pushl  0xc(%ebp)
  803688:	50                   	push   %eax
  803689:	6a 15                	push   $0x15
  80368b:	e8 e4 fd ff ff       	call   803474 <syscall>
  803690:	83 c4 18             	add    $0x18,%esp
}
  803693:	c9                   	leave  
  803694:	c3                   	ret    

00803695 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803695:	55                   	push   %ebp
  803696:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803698:	8b 55 10             	mov    0x10(%ebp),%edx
  80369b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80369e:	6a 00                	push   $0x0
  8036a0:	6a 00                	push   $0x0
  8036a2:	52                   	push   %edx
  8036a3:	50                   	push   %eax
  8036a4:	ff 75 08             	pushl  0x8(%ebp)
  8036a7:	6a 16                	push   $0x16
  8036a9:	e8 c6 fd ff ff       	call   803474 <syscall>
  8036ae:	83 c4 18             	add    $0x18,%esp
}
  8036b1:	c9                   	leave  
  8036b2:	c3                   	ret    

008036b3 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8036b3:	55                   	push   %ebp
  8036b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8036bc:	6a 00                	push   $0x0
  8036be:	6a 00                	push   $0x0
  8036c0:	6a 00                	push   $0x0
  8036c2:	52                   	push   %edx
  8036c3:	50                   	push   %eax
  8036c4:	6a 17                	push   $0x17
  8036c6:	e8 a9 fd ff ff       	call   803474 <syscall>
  8036cb:	83 c4 18             	add    $0x18,%esp
}
  8036ce:	c9                   	leave  
  8036cf:	c3                   	ret    

008036d0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8036d0:	55                   	push   %ebp
  8036d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8036d9:	6a 00                	push   $0x0
  8036db:	6a 00                	push   $0x0
  8036dd:	6a 00                	push   $0x0
  8036df:	52                   	push   %edx
  8036e0:	50                   	push   %eax
  8036e1:	6a 18                	push   $0x18
  8036e3:	e8 8c fd ff ff       	call   803474 <syscall>
  8036e8:	83 c4 18             	add    $0x18,%esp
}
  8036eb:	c9                   	leave  
  8036ec:	c3                   	ret    

008036ed <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8036ed:	55                   	push   %ebp
  8036ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8036f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f3:	6a 00                	push   $0x0
  8036f5:	ff 75 14             	pushl  0x14(%ebp)
  8036f8:	ff 75 10             	pushl  0x10(%ebp)
  8036fb:	ff 75 0c             	pushl  0xc(%ebp)
  8036fe:	50                   	push   %eax
  8036ff:	6a 19                	push   $0x19
  803701:	e8 6e fd ff ff       	call   803474 <syscall>
  803706:	83 c4 18             	add    $0x18,%esp
}
  803709:	c9                   	leave  
  80370a:	c3                   	ret    

0080370b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80370b:	55                   	push   %ebp
  80370c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80370e:	8b 45 08             	mov    0x8(%ebp),%eax
  803711:	6a 00                	push   $0x0
  803713:	6a 00                	push   $0x0
  803715:	6a 00                	push   $0x0
  803717:	6a 00                	push   $0x0
  803719:	50                   	push   %eax
  80371a:	6a 1a                	push   $0x1a
  80371c:	e8 53 fd ff ff       	call   803474 <syscall>
  803721:	83 c4 18             	add    $0x18,%esp
}
  803724:	90                   	nop
  803725:	c9                   	leave  
  803726:	c3                   	ret    

00803727 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803727:	55                   	push   %ebp
  803728:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80372a:	8b 45 08             	mov    0x8(%ebp),%eax
  80372d:	6a 00                	push   $0x0
  80372f:	6a 00                	push   $0x0
  803731:	6a 00                	push   $0x0
  803733:	6a 00                	push   $0x0
  803735:	50                   	push   %eax
  803736:	6a 1b                	push   $0x1b
  803738:	e8 37 fd ff ff       	call   803474 <syscall>
  80373d:	83 c4 18             	add    $0x18,%esp
}
  803740:	c9                   	leave  
  803741:	c3                   	ret    

00803742 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803742:	55                   	push   %ebp
  803743:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803745:	6a 00                	push   $0x0
  803747:	6a 00                	push   $0x0
  803749:	6a 00                	push   $0x0
  80374b:	6a 00                	push   $0x0
  80374d:	6a 00                	push   $0x0
  80374f:	6a 05                	push   $0x5
  803751:	e8 1e fd ff ff       	call   803474 <syscall>
  803756:	83 c4 18             	add    $0x18,%esp
}
  803759:	c9                   	leave  
  80375a:	c3                   	ret    

0080375b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80375b:	55                   	push   %ebp
  80375c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80375e:	6a 00                	push   $0x0
  803760:	6a 00                	push   $0x0
  803762:	6a 00                	push   $0x0
  803764:	6a 00                	push   $0x0
  803766:	6a 00                	push   $0x0
  803768:	6a 06                	push   $0x6
  80376a:	e8 05 fd ff ff       	call   803474 <syscall>
  80376f:	83 c4 18             	add    $0x18,%esp
}
  803772:	c9                   	leave  
  803773:	c3                   	ret    

00803774 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803774:	55                   	push   %ebp
  803775:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803777:	6a 00                	push   $0x0
  803779:	6a 00                	push   $0x0
  80377b:	6a 00                	push   $0x0
  80377d:	6a 00                	push   $0x0
  80377f:	6a 00                	push   $0x0
  803781:	6a 07                	push   $0x7
  803783:	e8 ec fc ff ff       	call   803474 <syscall>
  803788:	83 c4 18             	add    $0x18,%esp
}
  80378b:	c9                   	leave  
  80378c:	c3                   	ret    

0080378d <sys_exit_env>:


void sys_exit_env(void)
{
  80378d:	55                   	push   %ebp
  80378e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803790:	6a 00                	push   $0x0
  803792:	6a 00                	push   $0x0
  803794:	6a 00                	push   $0x0
  803796:	6a 00                	push   $0x0
  803798:	6a 00                	push   $0x0
  80379a:	6a 1c                	push   $0x1c
  80379c:	e8 d3 fc ff ff       	call   803474 <syscall>
  8037a1:	83 c4 18             	add    $0x18,%esp
}
  8037a4:	90                   	nop
  8037a5:	c9                   	leave  
  8037a6:	c3                   	ret    

008037a7 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8037a7:	55                   	push   %ebp
  8037a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8037aa:	6a 00                	push   $0x0
  8037ac:	6a 00                	push   $0x0
  8037ae:	ff 75 10             	pushl  0x10(%ebp)
  8037b1:	ff 75 0c             	pushl  0xc(%ebp)
  8037b4:	ff 75 08             	pushl  0x8(%ebp)
  8037b7:	6a 13                	push   $0x13
  8037b9:	e8 b6 fc ff ff       	call   803474 <syscall>
  8037be:	83 c4 18             	add    $0x18,%esp
	return ;
  8037c1:	90                   	nop
}
  8037c2:	c9                   	leave  
  8037c3:	c3                   	ret    

008037c4 <sys_rcr2>:
uint32 sys_rcr2()
{
  8037c4:	55                   	push   %ebp
  8037c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8037c7:	6a 00                	push   $0x0
  8037c9:	6a 00                	push   $0x0
  8037cb:	6a 00                	push   $0x0
  8037cd:	6a 00                	push   $0x0
  8037cf:	6a 00                	push   $0x0
  8037d1:	6a 1e                	push   $0x1e
  8037d3:	e8 9c fc ff ff       	call   803474 <syscall>
  8037d8:	83 c4 18             	add    $0x18,%esp
}
  8037db:	c9                   	leave  
  8037dc:	c3                   	ret    

008037dd <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8037dd:	55                   	push   %ebp
  8037de:	89 e5                	mov    %esp,%ebp
  8037e0:	83 ec 04             	sub    $0x4,%esp
  8037e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8037e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8037e9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8037ed:	6a 00                	push   $0x0
  8037ef:	6a 00                	push   $0x0
  8037f1:	6a 00                	push   $0x0
  8037f3:	6a 00                	push   $0x0
  8037f5:	50                   	push   %eax
  8037f6:	6a 1f                	push   $0x1f
  8037f8:	e8 77 fc ff ff       	call   803474 <syscall>
  8037fd:	83 c4 18             	add    $0x18,%esp
	return ;
  803800:	90                   	nop
}
  803801:	c9                   	leave  
  803802:	c3                   	ret    

00803803 <rsttst>:
void rsttst()
{
  803803:	55                   	push   %ebp
  803804:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803806:	6a 00                	push   $0x0
  803808:	6a 00                	push   $0x0
  80380a:	6a 00                	push   $0x0
  80380c:	6a 00                	push   $0x0
  80380e:	6a 00                	push   $0x0
  803810:	6a 21                	push   $0x21
  803812:	e8 5d fc ff ff       	call   803474 <syscall>
  803817:	83 c4 18             	add    $0x18,%esp
	return ;
  80381a:	90                   	nop
}
  80381b:	c9                   	leave  
  80381c:	c3                   	ret    

0080381d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80381d:	55                   	push   %ebp
  80381e:	89 e5                	mov    %esp,%ebp
  803820:	83 ec 04             	sub    $0x4,%esp
  803823:	8b 45 14             	mov    0x14(%ebp),%eax
  803826:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803829:	8b 55 18             	mov    0x18(%ebp),%edx
  80382c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803830:	52                   	push   %edx
  803831:	50                   	push   %eax
  803832:	ff 75 10             	pushl  0x10(%ebp)
  803835:	ff 75 0c             	pushl  0xc(%ebp)
  803838:	ff 75 08             	pushl  0x8(%ebp)
  80383b:	6a 20                	push   $0x20
  80383d:	e8 32 fc ff ff       	call   803474 <syscall>
  803842:	83 c4 18             	add    $0x18,%esp
	return ;
  803845:	90                   	nop
}
  803846:	c9                   	leave  
  803847:	c3                   	ret    

00803848 <chktst>:
void chktst(uint32 n)
{
  803848:	55                   	push   %ebp
  803849:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80384b:	6a 00                	push   $0x0
  80384d:	6a 00                	push   $0x0
  80384f:	6a 00                	push   $0x0
  803851:	6a 00                	push   $0x0
  803853:	ff 75 08             	pushl  0x8(%ebp)
  803856:	6a 22                	push   $0x22
  803858:	e8 17 fc ff ff       	call   803474 <syscall>
  80385d:	83 c4 18             	add    $0x18,%esp
	return ;
  803860:	90                   	nop
}
  803861:	c9                   	leave  
  803862:	c3                   	ret    

00803863 <inctst>:

void inctst()
{
  803863:	55                   	push   %ebp
  803864:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803866:	6a 00                	push   $0x0
  803868:	6a 00                	push   $0x0
  80386a:	6a 00                	push   $0x0
  80386c:	6a 00                	push   $0x0
  80386e:	6a 00                	push   $0x0
  803870:	6a 23                	push   $0x23
  803872:	e8 fd fb ff ff       	call   803474 <syscall>
  803877:	83 c4 18             	add    $0x18,%esp
	return ;
  80387a:	90                   	nop
}
  80387b:	c9                   	leave  
  80387c:	c3                   	ret    

0080387d <gettst>:
uint32 gettst()
{
  80387d:	55                   	push   %ebp
  80387e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803880:	6a 00                	push   $0x0
  803882:	6a 00                	push   $0x0
  803884:	6a 00                	push   $0x0
  803886:	6a 00                	push   $0x0
  803888:	6a 00                	push   $0x0
  80388a:	6a 24                	push   $0x24
  80388c:	e8 e3 fb ff ff       	call   803474 <syscall>
  803891:	83 c4 18             	add    $0x18,%esp
}
  803894:	c9                   	leave  
  803895:	c3                   	ret    

00803896 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803896:	55                   	push   %ebp
  803897:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	6a 00                	push   $0x0
  80389f:	6a 00                	push   $0x0
  8038a1:	6a 00                	push   $0x0
  8038a3:	6a 25                	push   $0x25
  8038a5:	e8 ca fb ff ff       	call   803474 <syscall>
  8038aa:	83 c4 18             	add    $0x18,%esp
  8038ad:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  8038b2:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  8038b7:	c9                   	leave  
  8038b8:	c3                   	ret    

008038b9 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8038b9:	55                   	push   %ebp
  8038ba:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8038bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8038bf:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8038c4:	6a 00                	push   $0x0
  8038c6:	6a 00                	push   $0x0
  8038c8:	6a 00                	push   $0x0
  8038ca:	6a 00                	push   $0x0
  8038cc:	ff 75 08             	pushl  0x8(%ebp)
  8038cf:	6a 26                	push   $0x26
  8038d1:	e8 9e fb ff ff       	call   803474 <syscall>
  8038d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8038d9:	90                   	nop
}
  8038da:	c9                   	leave  
  8038db:	c3                   	ret    

008038dc <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8038dc:	55                   	push   %ebp
  8038dd:	89 e5                	mov    %esp,%ebp
  8038df:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8038e0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038e3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8038ec:	6a 00                	push   $0x0
  8038ee:	53                   	push   %ebx
  8038ef:	51                   	push   %ecx
  8038f0:	52                   	push   %edx
  8038f1:	50                   	push   %eax
  8038f2:	6a 27                	push   $0x27
  8038f4:	e8 7b fb ff ff       	call   803474 <syscall>
  8038f9:	83 c4 18             	add    $0x18,%esp
}
  8038fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8038ff:	c9                   	leave  
  803900:	c3                   	ret    

00803901 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803901:	55                   	push   %ebp
  803902:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803904:	8b 55 0c             	mov    0xc(%ebp),%edx
  803907:	8b 45 08             	mov    0x8(%ebp),%eax
  80390a:	6a 00                	push   $0x0
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	52                   	push   %edx
  803911:	50                   	push   %eax
  803912:	6a 28                	push   $0x28
  803914:	e8 5b fb ff ff       	call   803474 <syscall>
  803919:	83 c4 18             	add    $0x18,%esp
}
  80391c:	c9                   	leave  
  80391d:	c3                   	ret    

0080391e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80391e:	55                   	push   %ebp
  80391f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803921:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803924:	8b 55 0c             	mov    0xc(%ebp),%edx
  803927:	8b 45 08             	mov    0x8(%ebp),%eax
  80392a:	6a 00                	push   $0x0
  80392c:	51                   	push   %ecx
  80392d:	ff 75 10             	pushl  0x10(%ebp)
  803930:	52                   	push   %edx
  803931:	50                   	push   %eax
  803932:	6a 29                	push   $0x29
  803934:	e8 3b fb ff ff       	call   803474 <syscall>
  803939:	83 c4 18             	add    $0x18,%esp
}
  80393c:	c9                   	leave  
  80393d:	c3                   	ret    

0080393e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80393e:	55                   	push   %ebp
  80393f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803941:	6a 00                	push   $0x0
  803943:	6a 00                	push   $0x0
  803945:	ff 75 10             	pushl  0x10(%ebp)
  803948:	ff 75 0c             	pushl  0xc(%ebp)
  80394b:	ff 75 08             	pushl  0x8(%ebp)
  80394e:	6a 12                	push   $0x12
  803950:	e8 1f fb ff ff       	call   803474 <syscall>
  803955:	83 c4 18             	add    $0x18,%esp
	return ;
  803958:	90                   	nop
}
  803959:	c9                   	leave  
  80395a:	c3                   	ret    

0080395b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80395b:	55                   	push   %ebp
  80395c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80395e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803961:	8b 45 08             	mov    0x8(%ebp),%eax
  803964:	6a 00                	push   $0x0
  803966:	6a 00                	push   $0x0
  803968:	6a 00                	push   $0x0
  80396a:	52                   	push   %edx
  80396b:	50                   	push   %eax
  80396c:	6a 2a                	push   $0x2a
  80396e:	e8 01 fb ff ff       	call   803474 <syscall>
  803973:	83 c4 18             	add    $0x18,%esp
	return;
  803976:	90                   	nop
}
  803977:	c9                   	leave  
  803978:	c3                   	ret    

00803979 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803979:	55                   	push   %ebp
  80397a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80397c:	6a 00                	push   $0x0
  80397e:	6a 00                	push   $0x0
  803980:	6a 00                	push   $0x0
  803982:	6a 00                	push   $0x0
  803984:	6a 00                	push   $0x0
  803986:	6a 2b                	push   $0x2b
  803988:	e8 e7 fa ff ff       	call   803474 <syscall>
  80398d:	83 c4 18             	add    $0x18,%esp
}
  803990:	c9                   	leave  
  803991:	c3                   	ret    

00803992 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803992:	55                   	push   %ebp
  803993:	89 e5                	mov    %esp,%ebp
  803995:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803998:	83 ec 04             	sub    $0x4,%esp
  80399b:	68 18 54 80 00       	push   $0x805418
  8039a0:	68 0a 01 00 00       	push   $0x10a
  8039a5:	68 28 54 80 00       	push   $0x805428
  8039aa:	e8 39 e1 ff ff       	call   801ae8 <_panic>

008039af <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8039af:	55                   	push   %ebp
  8039b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8039b2:	6a 00                	push   $0x0
  8039b4:	6a 00                	push   $0x0
  8039b6:	6a 00                	push   $0x0
  8039b8:	ff 75 0c             	pushl  0xc(%ebp)
  8039bb:	ff 75 08             	pushl  0x8(%ebp)
  8039be:	6a 33                	push   $0x33
  8039c0:	e8 af fa ff ff       	call   803474 <syscall>
  8039c5:	83 c4 18             	add    $0x18,%esp
	return;
  8039c8:	90                   	nop
}
  8039c9:	c9                   	leave  
  8039ca:	c3                   	ret    

008039cb <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8039cb:	55                   	push   %ebp
  8039cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8039ce:	6a 00                	push   $0x0
  8039d0:	6a 00                	push   $0x0
  8039d2:	6a 00                	push   $0x0
  8039d4:	ff 75 0c             	pushl  0xc(%ebp)
  8039d7:	ff 75 08             	pushl  0x8(%ebp)
  8039da:	6a 34                	push   $0x34
  8039dc:	e8 93 fa ff ff       	call   803474 <syscall>
  8039e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8039e4:	90                   	nop
}
  8039e5:	c9                   	leave  
  8039e6:	c3                   	ret    

008039e7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8039e7:	55                   	push   %ebp
  8039e8:	89 e5                	mov    %esp,%ebp
  8039ea:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8039ed:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8039f4:	eb 36                	jmp    803a2c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8039f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8039f9:	c1 e0 04             	shl    $0x4,%eax
  8039fc:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803a01:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a07:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a0a:	c1 e0 04             	shl    $0x4,%eax
  803a0d:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803a12:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a1b:	c1 e0 04             	shl    $0x4,%eax
  803a1e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a23:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803a29:	ff 45 fc             	incl   -0x4(%ebp)
  803a2c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803a30:	7e c4                	jle    8039f6 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803a32:	90                   	nop
  803a33:	c9                   	leave  
  803a34:	c3                   	ret    

00803a35 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803a35:	55                   	push   %ebp
  803a36:	89 e5                	mov    %esp,%ebp
  803a38:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a3b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803a42:	eb 24                	jmp    803a68 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803a44:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a47:	c1 e0 04             	shl    $0x4,%eax
  803a4a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a4f:	8b 00                	mov    (%eax),%eax
  803a51:	83 ec 04             	sub    $0x4,%esp
  803a54:	50                   	push   %eax
  803a55:	ff 75 f4             	pushl  -0xc(%ebp)
  803a58:	68 38 54 80 00       	push   $0x805438
  803a5d:	e8 54 e3 ff ff       	call   801db6 <cprintf>
  803a62:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a65:	ff 45 f4             	incl   -0xc(%ebp)
  803a68:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803a6c:	7e d6                	jle    803a44 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803a6e:	90                   	nop
  803a6f:	c9                   	leave  
  803a70:	c3                   	ret    

00803a71 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803a71:	55                   	push   %ebp
  803a72:	89 e5                	mov    %esp,%ebp
  803a74:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803a77:	8b 45 08             	mov    0x8(%ebp),%eax
  803a7a:	83 e8 0a             	sub    $0xa,%eax
  803a7d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803a80:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803a86:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803a89:	8a 00                	mov    (%eax),%al
  803a8b:	0f b6 c0             	movzbl %al,%eax
  803a8e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803a91:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a94:	ba 01 00 00 00       	mov    $0x1,%edx
  803a99:	88 c1                	mov    %al,%cl
  803a9b:	d3 e2                	shl    %cl,%edx
  803a9d:	89 d0                	mov    %edx,%eax

}
  803a9f:	c9                   	leave  
  803aa0:	c3                   	ret    

00803aa1 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803aa1:	55                   	push   %ebp
  803aa2:	89 e5                	mov    %esp,%ebp
  803aa4:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803aa7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803aab:	75 0a                	jne    803ab7 <alloc_block+0x16>
  803aad:	b8 00 00 00 00       	mov    $0x0,%eax
  803ab2:	e9 9e 04 00 00       	jmp    803f55 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  803aba:	83 c0 0a             	add    $0xa,%eax
  803abd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ac0:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803ac7:	eb 1e                	jmp    803ae7 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803ac9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803acc:	ba 01 00 00 00       	mov    $0x1,%edx
  803ad1:	88 c1                	mov    %al,%cl
  803ad3:	d3 e2                	shl    %cl,%edx
  803ad5:	89 d0                	mov    %edx,%eax
  803ad7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ada:	72 08                	jb     803ae4 <alloc_block+0x43>
			level=i;
  803adc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803adf:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803ae2:	eb 09                	jmp    803aed <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ae4:	ff 45 f0             	incl   -0x10(%ebp)
  803ae7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803aeb:	7e dc                	jle    803ac9 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803aed:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803af4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803afa:	eb 23                	jmp    803b1f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803afc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803aff:	c1 e0 04             	shl    $0x4,%eax
  803b02:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803b07:	8b 00                	mov    (%eax),%eax
  803b09:	85 c0                	test   %eax,%eax
  803b0b:	74 0f                	je     803b1c <alloc_block+0x7b>
			found = 1;
  803b0d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803b14:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b17:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803b1a:	eb 09                	jmp    803b25 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803b1c:	ff 45 e4             	incl   -0x1c(%ebp)
  803b1f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803b23:	7e d7                	jle    803afc <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803b25:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b29:	0f 85 4e 03 00 00    	jne    803e7d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803b2f:	e8 f7 f2 ff ff       	call   802e2b <create_buddy_space>
  803b34:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803b37:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803b3b:	75 0a                	jne    803b47 <alloc_block+0xa6>
  803b3d:	b8 00 00 00 00       	mov    $0x0,%eax
  803b42:	e9 0e 04 00 00       	jmp    803f55 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803b47:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b4a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803b4d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b50:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803b53:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803b56:	05 00 08 00 00       	add    $0x800,%eax
  803b5b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803b5e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803b61:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803b64:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b67:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803b6b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b6e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803b71:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b74:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803b78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b7b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803b7e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803b82:	75 14                	jne    803b98 <alloc_block+0xf7>
  803b84:	83 ec 04             	sub    $0x4,%esp
  803b87:	68 48 54 80 00       	push   $0x805448
  803b8c:	6a 5a                	push   $0x5a
  803b8e:	68 6b 54 80 00       	push   $0x80546b
  803b93:	e8 50 df ff ff       	call   801ae8 <_panic>
  803b98:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803b9e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ba1:	89 50 02             	mov    %edx,0x2(%eax)
  803ba4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ba7:	8b 40 02             	mov    0x2(%eax),%eax
  803baa:	85 c0                	test   %eax,%eax
  803bac:	74 0d                	je     803bbb <alloc_block+0x11a>
  803bae:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803bb3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803bb6:	89 50 06             	mov    %edx,0x6(%eax)
  803bb9:	eb 08                	jmp    803bc3 <alloc_block+0x122>
  803bbb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bbe:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803bc3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bc6:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803bcb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803bd5:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803bda:	40                   	inc    %eax
  803bdb:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803be0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803be4:	75 14                	jne    803bfa <alloc_block+0x159>
  803be6:	83 ec 04             	sub    $0x4,%esp
  803be9:	68 48 54 80 00       	push   $0x805448
  803bee:	6a 5b                	push   $0x5b
  803bf0:	68 6b 54 80 00       	push   $0x80546b
  803bf5:	e8 ee de ff ff       	call   801ae8 <_panic>
  803bfa:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803c00:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c03:	89 50 02             	mov    %edx,0x2(%eax)
  803c06:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c09:	8b 40 02             	mov    0x2(%eax),%eax
  803c0c:	85 c0                	test   %eax,%eax
  803c0e:	74 0d                	je     803c1d <alloc_block+0x17c>
  803c10:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803c15:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c18:	89 50 06             	mov    %edx,0x6(%eax)
  803c1b:	eb 08                	jmp    803c25 <alloc_block+0x184>
  803c1d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c20:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803c25:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c28:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803c2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c30:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c37:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803c3c:	40                   	inc    %eax
  803c3d:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803c42:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803c49:	e9 2f 02 00 00       	jmp    803e7d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803c4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c51:	c1 e0 04             	shl    $0x4,%eax
  803c54:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c59:	8b 00                	mov    (%eax),%eax
  803c5b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803c5e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803c62:	75 14                	jne    803c78 <alloc_block+0x1d7>
  803c64:	83 ec 04             	sub    $0x4,%esp
  803c67:	68 83 54 80 00       	push   $0x805483
  803c6c:	6a 62                	push   $0x62
  803c6e:	68 6b 54 80 00       	push   $0x80546b
  803c73:	e8 70 de ff ff       	call   801ae8 <_panic>
  803c78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c7b:	8b 40 02             	mov    0x2(%eax),%eax
  803c7e:	85 c0                	test   %eax,%eax
  803c80:	74 11                	je     803c93 <alloc_block+0x1f2>
  803c82:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c85:	8b 40 02             	mov    0x2(%eax),%eax
  803c88:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803c8b:	8b 52 06             	mov    0x6(%edx),%edx
  803c8e:	89 50 06             	mov    %edx,0x6(%eax)
  803c91:	eb 14                	jmp    803ca7 <alloc_block+0x206>
  803c93:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c96:	8b 40 06             	mov    0x6(%eax),%eax
  803c99:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803c9c:	c1 e2 04             	shl    $0x4,%edx
  803c9f:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ca5:	89 02                	mov    %eax,(%edx)
  803ca7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803caa:	8b 40 06             	mov    0x6(%eax),%eax
  803cad:	85 c0                	test   %eax,%eax
  803caf:	74 11                	je     803cc2 <alloc_block+0x221>
  803cb1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cb4:	8b 40 06             	mov    0x6(%eax),%eax
  803cb7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803cba:	8b 52 02             	mov    0x2(%edx),%edx
  803cbd:	89 50 02             	mov    %edx,0x2(%eax)
  803cc0:	eb 14                	jmp    803cd6 <alloc_block+0x235>
  803cc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cc5:	8b 40 02             	mov    0x2(%eax),%eax
  803cc8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803ccb:	c1 e2 04             	shl    $0x4,%edx
  803cce:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803cd4:	89 02                	mov    %eax,(%edx)
  803cd6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cd9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803ce0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ce3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803cea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ced:	c1 e0 04             	shl    $0x4,%eax
  803cf0:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803cf5:	8b 00                	mov    (%eax),%eax
  803cf7:	8d 50 ff             	lea    -0x1(%eax),%edx
  803cfa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803cfd:	c1 e0 04             	shl    $0x4,%eax
  803d00:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d05:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803d07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d0a:	48                   	dec    %eax
  803d0b:	ba 01 00 00 00       	mov    $0x1,%edx
  803d10:	88 c1                	mov    %al,%cl
  803d12:	d3 e2                	shl    %cl,%edx
  803d14:	89 d0                	mov    %edx,%eax
  803d16:	89 c2                	mov    %eax,%edx
  803d18:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d1b:	31 d0                	xor    %edx,%eax
  803d1d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803d20:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d23:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803d26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d29:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d2f:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803d31:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d34:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803d38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d3b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803d3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d42:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d45:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d48:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803d4a:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803d4e:	75 14                	jne    803d64 <alloc_block+0x2c3>
  803d50:	83 ec 04             	sub    $0x4,%esp
  803d53:	68 48 54 80 00       	push   $0x805448
  803d58:	6a 69                	push   $0x69
  803d5a:	68 6b 54 80 00       	push   $0x80546b
  803d5f:	e8 84 dd ff ff       	call   801ae8 <_panic>
  803d64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d67:	48                   	dec    %eax
  803d68:	c1 e0 04             	shl    $0x4,%eax
  803d6b:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d70:	8b 10                	mov    (%eax),%edx
  803d72:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d75:	89 50 02             	mov    %edx,0x2(%eax)
  803d78:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d7b:	8b 40 02             	mov    0x2(%eax),%eax
  803d7e:	85 c0                	test   %eax,%eax
  803d80:	74 16                	je     803d98 <alloc_block+0x2f7>
  803d82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d85:	48                   	dec    %eax
  803d86:	c1 e0 04             	shl    $0x4,%eax
  803d89:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d8e:	8b 00                	mov    (%eax),%eax
  803d90:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803d93:	89 50 06             	mov    %edx,0x6(%eax)
  803d96:	eb 12                	jmp    803daa <alloc_block+0x309>
  803d98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d9b:	48                   	dec    %eax
  803d9c:	c1 e0 04             	shl    $0x4,%eax
  803d9f:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803da5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803da8:	89 02                	mov    %eax,(%edx)
  803daa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dad:	48                   	dec    %eax
  803dae:	c1 e0 04             	shl    $0x4,%eax
  803db1:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803db7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dba:	89 02                	mov    %eax,(%edx)
  803dbc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dbf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dc9:	48                   	dec    %eax
  803dca:	89 c2                	mov    %eax,%edx
  803dcc:	c1 e2 04             	shl    $0x4,%edx
  803dcf:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803dd5:	8b 12                	mov    (%edx),%edx
  803dd7:	42                   	inc    %edx
  803dd8:	c1 e0 04             	shl    $0x4,%eax
  803ddb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803de0:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803de2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803de6:	75 14                	jne    803dfc <alloc_block+0x35b>
  803de8:	83 ec 04             	sub    $0x4,%esp
  803deb:	68 48 54 80 00       	push   $0x805448
  803df0:	6a 6a                	push   $0x6a
  803df2:	68 6b 54 80 00       	push   $0x80546b
  803df7:	e8 ec dc ff ff       	call   801ae8 <_panic>
  803dfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dff:	48                   	dec    %eax
  803e00:	c1 e0 04             	shl    $0x4,%eax
  803e03:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e08:	8b 10                	mov    (%eax),%edx
  803e0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e0d:	89 50 02             	mov    %edx,0x2(%eax)
  803e10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e13:	8b 40 02             	mov    0x2(%eax),%eax
  803e16:	85 c0                	test   %eax,%eax
  803e18:	74 16                	je     803e30 <alloc_block+0x38f>
  803e1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e1d:	48                   	dec    %eax
  803e1e:	c1 e0 04             	shl    $0x4,%eax
  803e21:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e26:	8b 00                	mov    (%eax),%eax
  803e28:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e2b:	89 50 06             	mov    %edx,0x6(%eax)
  803e2e:	eb 12                	jmp    803e42 <alloc_block+0x3a1>
  803e30:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e33:	48                   	dec    %eax
  803e34:	c1 e0 04             	shl    $0x4,%eax
  803e37:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803e3d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e40:	89 02                	mov    %eax,(%edx)
  803e42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e45:	48                   	dec    %eax
  803e46:	c1 e0 04             	shl    $0x4,%eax
  803e49:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803e4f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e52:	89 02                	mov    %eax,(%edx)
  803e54:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e57:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e61:	48                   	dec    %eax
  803e62:	89 c2                	mov    %eax,%edx
  803e64:	c1 e2 04             	shl    $0x4,%edx
  803e67:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803e6d:	8b 12                	mov    (%edx),%edx
  803e6f:	42                   	inc    %edx
  803e70:	c1 e0 04             	shl    $0x4,%eax
  803e73:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e78:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803e7a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803e7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e80:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803e83:	0f 87 c5 fd ff ff    	ja     803c4e <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803e89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e8c:	c1 e0 04             	shl    $0x4,%eax
  803e8f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e94:	8b 00                	mov    (%eax),%eax
  803e96:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803e99:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803e9d:	75 14                	jne    803eb3 <alloc_block+0x412>
  803e9f:	83 ec 04             	sub    $0x4,%esp
  803ea2:	68 83 54 80 00       	push   $0x805483
  803ea7:	6a 6e                	push   $0x6e
  803ea9:	68 6b 54 80 00       	push   $0x80546b
  803eae:	e8 35 dc ff ff       	call   801ae8 <_panic>
  803eb3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eb6:	8b 40 02             	mov    0x2(%eax),%eax
  803eb9:	85 c0                	test   %eax,%eax
  803ebb:	74 11                	je     803ece <alloc_block+0x42d>
  803ebd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ec0:	8b 40 02             	mov    0x2(%eax),%eax
  803ec3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ec6:	8b 52 06             	mov    0x6(%edx),%edx
  803ec9:	89 50 06             	mov    %edx,0x6(%eax)
  803ecc:	eb 14                	jmp    803ee2 <alloc_block+0x441>
  803ece:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ed1:	8b 40 06             	mov    0x6(%eax),%eax
  803ed4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ed7:	c1 e2 04             	shl    $0x4,%edx
  803eda:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ee0:	89 02                	mov    %eax,(%edx)
  803ee2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ee5:	8b 40 06             	mov    0x6(%eax),%eax
  803ee8:	85 c0                	test   %eax,%eax
  803eea:	74 11                	je     803efd <alloc_block+0x45c>
  803eec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eef:	8b 40 06             	mov    0x6(%eax),%eax
  803ef2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ef5:	8b 52 02             	mov    0x2(%edx),%edx
  803ef8:	89 50 02             	mov    %edx,0x2(%eax)
  803efb:	eb 14                	jmp    803f11 <alloc_block+0x470>
  803efd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f00:	8b 40 02             	mov    0x2(%eax),%eax
  803f03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803f06:	c1 e2 04             	shl    $0x4,%edx
  803f09:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803f0f:	89 02                	mov    %eax,(%edx)
  803f11:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f14:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f1b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f1e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f28:	c1 e0 04             	shl    $0x4,%eax
  803f2b:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f30:	8b 00                	mov    (%eax),%eax
  803f32:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f38:	c1 e0 04             	shl    $0x4,%eax
  803f3b:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f40:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803f42:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f45:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803f49:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f4c:	83 c0 0a             	add    $0xa,%eax
  803f4f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803f52:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803f55:	c9                   	leave  
  803f56:	c3                   	ret    

00803f57 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803f57:	55                   	push   %ebp
  803f58:	89 e5                	mov    %esp,%ebp
  803f5a:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  803f60:	83 e8 0a             	sub    $0xa,%eax
  803f63:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803f66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f69:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f6f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803f73:	e9 1a 01 00 00       	jmp    804092 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803f78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f7b:	83 c0 0a             	add    $0xa,%eax
  803f7e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803f81:	ff 75 ec             	pushl  -0x14(%ebp)
  803f84:	e8 e8 fa ff ff       	call   803a71 <get_block_size>
  803f89:	83 c4 04             	add    $0x4,%esp
  803f8c:	33 45 f4             	xor    -0xc(%ebp),%eax
  803f8f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803f92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803f95:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803f98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f9b:	8a 40 01             	mov    0x1(%eax),%al
  803f9e:	3c 01                	cmp    $0x1,%al
  803fa0:	0f 85 f9 00 00 00    	jne    80409f <free_block+0x148>
  803fa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fa9:	8a 10                	mov    (%eax),%dl
  803fab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fae:	8a 00                	mov    (%eax),%al
  803fb0:	38 c2                	cmp    %al,%dl
  803fb2:	0f 85 e7 00 00 00    	jne    80409f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803fb8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fbb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803fbe:	73 06                	jae    803fc6 <free_block+0x6f>
  803fc0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803fc6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803fca:	75 17                	jne    803fe3 <free_block+0x8c>
  803fcc:	83 ec 04             	sub    $0x4,%esp
  803fcf:	68 83 54 80 00       	push   $0x805483
  803fd4:	68 83 00 00 00       	push   $0x83
  803fd9:	68 6b 54 80 00       	push   $0x80546b
  803fde:	e8 05 db ff ff       	call   801ae8 <_panic>
  803fe3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fe6:	8b 40 02             	mov    0x2(%eax),%eax
  803fe9:	85 c0                	test   %eax,%eax
  803feb:	74 11                	je     803ffe <free_block+0xa7>
  803fed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ff0:	8b 40 02             	mov    0x2(%eax),%eax
  803ff3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803ff6:	8b 52 06             	mov    0x6(%edx),%edx
  803ff9:	89 50 06             	mov    %edx,0x6(%eax)
  803ffc:	eb 19                	jmp    804017 <free_block+0xc0>
  803ffe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804001:	8a 00                	mov    (%eax),%al
  804003:	0f b6 d0             	movzbl %al,%edx
  804006:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804009:	8b 40 06             	mov    0x6(%eax),%eax
  80400c:	c1 e2 04             	shl    $0x4,%edx
  80400f:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804015:	89 02                	mov    %eax,(%edx)
  804017:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80401a:	8b 40 06             	mov    0x6(%eax),%eax
  80401d:	85 c0                	test   %eax,%eax
  80401f:	74 11                	je     804032 <free_block+0xdb>
  804021:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804024:	8b 40 06             	mov    0x6(%eax),%eax
  804027:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80402a:	8b 52 02             	mov    0x2(%edx),%edx
  80402d:	89 50 02             	mov    %edx,0x2(%eax)
  804030:	eb 19                	jmp    80404b <free_block+0xf4>
  804032:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804035:	8a 00                	mov    (%eax),%al
  804037:	0f b6 d0             	movzbl %al,%edx
  80403a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80403d:	8b 40 02             	mov    0x2(%eax),%eax
  804040:	c1 e2 04             	shl    $0x4,%edx
  804043:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804049:	89 02                	mov    %eax,(%edx)
  80404b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80404e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804055:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804058:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80405f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804062:	8a 00                	mov    (%eax),%al
  804064:	0f b6 c0             	movzbl %al,%eax
  804067:	89 c2                	mov    %eax,%edx
  804069:	c1 e2 04             	shl    $0x4,%edx
  80406c:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804072:	8b 12                	mov    (%edx),%edx
  804074:	4a                   	dec    %edx
  804075:	c1 e0 04             	shl    $0x4,%eax
  804078:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80407d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80407f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804082:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804085:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804088:	8a 00                	mov    (%eax),%al
  80408a:	8d 50 01             	lea    0x1(%eax),%edx
  80408d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804090:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804092:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804095:	8a 00                	mov    (%eax),%al
  804097:	3c 0b                	cmp    $0xb,%al
  804099:	0f 86 d9 fe ff ff    	jbe    803f78 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80409f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040a2:	8a 00                	mov    (%eax),%al
  8040a4:	3c 0b                	cmp    $0xb,%al
  8040a6:	76 1c                	jbe    8040c4 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8040a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040ab:	83 c0 0a             	add    $0xa,%eax
  8040ae:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8040b1:	83 ec 0c             	sub    $0xc,%esp
  8040b4:	ff 75 e0             	pushl  -0x20(%ebp)
  8040b7:	e8 b9 ed ff ff       	call   802e75 <delete_buddy_space>
  8040bc:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8040bf:	e9 af 00 00 00       	jmp    804173 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8040c4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8040c8:	75 17                	jne    8040e1 <free_block+0x18a>
  8040ca:	83 ec 04             	sub    $0x4,%esp
  8040cd:	68 48 54 80 00       	push   $0x805448
  8040d2:	68 8d 00 00 00       	push   $0x8d
  8040d7:	68 6b 54 80 00       	push   $0x80546b
  8040dc:	e8 07 da ff ff       	call   801ae8 <_panic>
  8040e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040e4:	8a 00                	mov    (%eax),%al
  8040e6:	0f b6 c0             	movzbl %al,%eax
  8040e9:	c1 e0 04             	shl    $0x4,%eax
  8040ec:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040f1:	8b 10                	mov    (%eax),%edx
  8040f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f6:	89 50 02             	mov    %edx,0x2(%eax)
  8040f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040fc:	8b 40 02             	mov    0x2(%eax),%eax
  8040ff:	85 c0                	test   %eax,%eax
  804101:	74 1a                	je     80411d <free_block+0x1c6>
  804103:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804106:	8a 00                	mov    (%eax),%al
  804108:	0f b6 c0             	movzbl %al,%eax
  80410b:	c1 e0 04             	shl    $0x4,%eax
  80410e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804113:	8b 00                	mov    (%eax),%eax
  804115:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804118:	89 50 06             	mov    %edx,0x6(%eax)
  80411b:	eb 16                	jmp    804133 <free_block+0x1dc>
  80411d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804120:	8a 00                	mov    (%eax),%al
  804122:	0f b6 c0             	movzbl %al,%eax
  804125:	c1 e0 04             	shl    $0x4,%eax
  804128:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80412e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804131:	89 02                	mov    %eax,(%edx)
  804133:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804136:	8a 00                	mov    (%eax),%al
  804138:	0f b6 c0             	movzbl %al,%eax
  80413b:	c1 e0 04             	shl    $0x4,%eax
  80413e:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804144:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804147:	89 02                	mov    %eax,(%edx)
  804149:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80414c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804153:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804156:	8a 00                	mov    (%eax),%al
  804158:	0f b6 c0             	movzbl %al,%eax
  80415b:	89 c2                	mov    %eax,%edx
  80415d:	c1 e2 04             	shl    $0x4,%edx
  804160:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804166:	8b 12                	mov    (%edx),%edx
  804168:	42                   	inc    %edx
  804169:	c1 e0 04             	shl    $0x4,%eax
  80416c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804171:	89 10                	mov    %edx,(%eax)
}
  804173:	90                   	nop
  804174:	c9                   	leave  
  804175:	c3                   	ret    

00804176 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804176:	55                   	push   %ebp
  804177:	89 e5                	mov    %esp,%ebp
  804179:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80417c:	83 ec 04             	sub    $0x4,%esp
  80417f:	68 a4 54 80 00       	push   $0x8054a4
  804184:	68 9c 00 00 00       	push   $0x9c
  804189:	68 6b 54 80 00       	push   $0x80546b
  80418e:	e8 55 d9 ff ff       	call   801ae8 <_panic>
  804193:	90                   	nop

00804194 <__udivdi3>:
  804194:	55                   	push   %ebp
  804195:	57                   	push   %edi
  804196:	56                   	push   %esi
  804197:	53                   	push   %ebx
  804198:	83 ec 1c             	sub    $0x1c,%esp
  80419b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80419f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8041a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8041a7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8041ab:	89 ca                	mov    %ecx,%edx
  8041ad:	89 f8                	mov    %edi,%eax
  8041af:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8041b3:	85 f6                	test   %esi,%esi
  8041b5:	75 2d                	jne    8041e4 <__udivdi3+0x50>
  8041b7:	39 cf                	cmp    %ecx,%edi
  8041b9:	77 65                	ja     804220 <__udivdi3+0x8c>
  8041bb:	89 fd                	mov    %edi,%ebp
  8041bd:	85 ff                	test   %edi,%edi
  8041bf:	75 0b                	jne    8041cc <__udivdi3+0x38>
  8041c1:	b8 01 00 00 00       	mov    $0x1,%eax
  8041c6:	31 d2                	xor    %edx,%edx
  8041c8:	f7 f7                	div    %edi
  8041ca:	89 c5                	mov    %eax,%ebp
  8041cc:	31 d2                	xor    %edx,%edx
  8041ce:	89 c8                	mov    %ecx,%eax
  8041d0:	f7 f5                	div    %ebp
  8041d2:	89 c1                	mov    %eax,%ecx
  8041d4:	89 d8                	mov    %ebx,%eax
  8041d6:	f7 f5                	div    %ebp
  8041d8:	89 cf                	mov    %ecx,%edi
  8041da:	89 fa                	mov    %edi,%edx
  8041dc:	83 c4 1c             	add    $0x1c,%esp
  8041df:	5b                   	pop    %ebx
  8041e0:	5e                   	pop    %esi
  8041e1:	5f                   	pop    %edi
  8041e2:	5d                   	pop    %ebp
  8041e3:	c3                   	ret    
  8041e4:	39 ce                	cmp    %ecx,%esi
  8041e6:	77 28                	ja     804210 <__udivdi3+0x7c>
  8041e8:	0f bd fe             	bsr    %esi,%edi
  8041eb:	83 f7 1f             	xor    $0x1f,%edi
  8041ee:	75 40                	jne    804230 <__udivdi3+0x9c>
  8041f0:	39 ce                	cmp    %ecx,%esi
  8041f2:	72 0a                	jb     8041fe <__udivdi3+0x6a>
  8041f4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8041f8:	0f 87 9e 00 00 00    	ja     80429c <__udivdi3+0x108>
  8041fe:	b8 01 00 00 00       	mov    $0x1,%eax
  804203:	89 fa                	mov    %edi,%edx
  804205:	83 c4 1c             	add    $0x1c,%esp
  804208:	5b                   	pop    %ebx
  804209:	5e                   	pop    %esi
  80420a:	5f                   	pop    %edi
  80420b:	5d                   	pop    %ebp
  80420c:	c3                   	ret    
  80420d:	8d 76 00             	lea    0x0(%esi),%esi
  804210:	31 ff                	xor    %edi,%edi
  804212:	31 c0                	xor    %eax,%eax
  804214:	89 fa                	mov    %edi,%edx
  804216:	83 c4 1c             	add    $0x1c,%esp
  804219:	5b                   	pop    %ebx
  80421a:	5e                   	pop    %esi
  80421b:	5f                   	pop    %edi
  80421c:	5d                   	pop    %ebp
  80421d:	c3                   	ret    
  80421e:	66 90                	xchg   %ax,%ax
  804220:	89 d8                	mov    %ebx,%eax
  804222:	f7 f7                	div    %edi
  804224:	31 ff                	xor    %edi,%edi
  804226:	89 fa                	mov    %edi,%edx
  804228:	83 c4 1c             	add    $0x1c,%esp
  80422b:	5b                   	pop    %ebx
  80422c:	5e                   	pop    %esi
  80422d:	5f                   	pop    %edi
  80422e:	5d                   	pop    %ebp
  80422f:	c3                   	ret    
  804230:	bd 20 00 00 00       	mov    $0x20,%ebp
  804235:	89 eb                	mov    %ebp,%ebx
  804237:	29 fb                	sub    %edi,%ebx
  804239:	89 f9                	mov    %edi,%ecx
  80423b:	d3 e6                	shl    %cl,%esi
  80423d:	89 c5                	mov    %eax,%ebp
  80423f:	88 d9                	mov    %bl,%cl
  804241:	d3 ed                	shr    %cl,%ebp
  804243:	89 e9                	mov    %ebp,%ecx
  804245:	09 f1                	or     %esi,%ecx
  804247:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80424b:	89 f9                	mov    %edi,%ecx
  80424d:	d3 e0                	shl    %cl,%eax
  80424f:	89 c5                	mov    %eax,%ebp
  804251:	89 d6                	mov    %edx,%esi
  804253:	88 d9                	mov    %bl,%cl
  804255:	d3 ee                	shr    %cl,%esi
  804257:	89 f9                	mov    %edi,%ecx
  804259:	d3 e2                	shl    %cl,%edx
  80425b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80425f:	88 d9                	mov    %bl,%cl
  804261:	d3 e8                	shr    %cl,%eax
  804263:	09 c2                	or     %eax,%edx
  804265:	89 d0                	mov    %edx,%eax
  804267:	89 f2                	mov    %esi,%edx
  804269:	f7 74 24 0c          	divl   0xc(%esp)
  80426d:	89 d6                	mov    %edx,%esi
  80426f:	89 c3                	mov    %eax,%ebx
  804271:	f7 e5                	mul    %ebp
  804273:	39 d6                	cmp    %edx,%esi
  804275:	72 19                	jb     804290 <__udivdi3+0xfc>
  804277:	74 0b                	je     804284 <__udivdi3+0xf0>
  804279:	89 d8                	mov    %ebx,%eax
  80427b:	31 ff                	xor    %edi,%edi
  80427d:	e9 58 ff ff ff       	jmp    8041da <__udivdi3+0x46>
  804282:	66 90                	xchg   %ax,%ax
  804284:	8b 54 24 08          	mov    0x8(%esp),%edx
  804288:	89 f9                	mov    %edi,%ecx
  80428a:	d3 e2                	shl    %cl,%edx
  80428c:	39 c2                	cmp    %eax,%edx
  80428e:	73 e9                	jae    804279 <__udivdi3+0xe5>
  804290:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804293:	31 ff                	xor    %edi,%edi
  804295:	e9 40 ff ff ff       	jmp    8041da <__udivdi3+0x46>
  80429a:	66 90                	xchg   %ax,%ax
  80429c:	31 c0                	xor    %eax,%eax
  80429e:	e9 37 ff ff ff       	jmp    8041da <__udivdi3+0x46>
  8042a3:	90                   	nop

008042a4 <__umoddi3>:
  8042a4:	55                   	push   %ebp
  8042a5:	57                   	push   %edi
  8042a6:	56                   	push   %esi
  8042a7:	53                   	push   %ebx
  8042a8:	83 ec 1c             	sub    $0x1c,%esp
  8042ab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8042af:	8b 74 24 34          	mov    0x34(%esp),%esi
  8042b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8042b7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8042bb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8042bf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8042c3:	89 f3                	mov    %esi,%ebx
  8042c5:	89 fa                	mov    %edi,%edx
  8042c7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8042cb:	89 34 24             	mov    %esi,(%esp)
  8042ce:	85 c0                	test   %eax,%eax
  8042d0:	75 1a                	jne    8042ec <__umoddi3+0x48>
  8042d2:	39 f7                	cmp    %esi,%edi
  8042d4:	0f 86 a2 00 00 00    	jbe    80437c <__umoddi3+0xd8>
  8042da:	89 c8                	mov    %ecx,%eax
  8042dc:	89 f2                	mov    %esi,%edx
  8042de:	f7 f7                	div    %edi
  8042e0:	89 d0                	mov    %edx,%eax
  8042e2:	31 d2                	xor    %edx,%edx
  8042e4:	83 c4 1c             	add    $0x1c,%esp
  8042e7:	5b                   	pop    %ebx
  8042e8:	5e                   	pop    %esi
  8042e9:	5f                   	pop    %edi
  8042ea:	5d                   	pop    %ebp
  8042eb:	c3                   	ret    
  8042ec:	39 f0                	cmp    %esi,%eax
  8042ee:	0f 87 ac 00 00 00    	ja     8043a0 <__umoddi3+0xfc>
  8042f4:	0f bd e8             	bsr    %eax,%ebp
  8042f7:	83 f5 1f             	xor    $0x1f,%ebp
  8042fa:	0f 84 ac 00 00 00    	je     8043ac <__umoddi3+0x108>
  804300:	bf 20 00 00 00       	mov    $0x20,%edi
  804305:	29 ef                	sub    %ebp,%edi
  804307:	89 fe                	mov    %edi,%esi
  804309:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80430d:	89 e9                	mov    %ebp,%ecx
  80430f:	d3 e0                	shl    %cl,%eax
  804311:	89 d7                	mov    %edx,%edi
  804313:	89 f1                	mov    %esi,%ecx
  804315:	d3 ef                	shr    %cl,%edi
  804317:	09 c7                	or     %eax,%edi
  804319:	89 e9                	mov    %ebp,%ecx
  80431b:	d3 e2                	shl    %cl,%edx
  80431d:	89 14 24             	mov    %edx,(%esp)
  804320:	89 d8                	mov    %ebx,%eax
  804322:	d3 e0                	shl    %cl,%eax
  804324:	89 c2                	mov    %eax,%edx
  804326:	8b 44 24 08          	mov    0x8(%esp),%eax
  80432a:	d3 e0                	shl    %cl,%eax
  80432c:	89 44 24 04          	mov    %eax,0x4(%esp)
  804330:	8b 44 24 08          	mov    0x8(%esp),%eax
  804334:	89 f1                	mov    %esi,%ecx
  804336:	d3 e8                	shr    %cl,%eax
  804338:	09 d0                	or     %edx,%eax
  80433a:	d3 eb                	shr    %cl,%ebx
  80433c:	89 da                	mov    %ebx,%edx
  80433e:	f7 f7                	div    %edi
  804340:	89 d3                	mov    %edx,%ebx
  804342:	f7 24 24             	mull   (%esp)
  804345:	89 c6                	mov    %eax,%esi
  804347:	89 d1                	mov    %edx,%ecx
  804349:	39 d3                	cmp    %edx,%ebx
  80434b:	0f 82 87 00 00 00    	jb     8043d8 <__umoddi3+0x134>
  804351:	0f 84 91 00 00 00    	je     8043e8 <__umoddi3+0x144>
  804357:	8b 54 24 04          	mov    0x4(%esp),%edx
  80435b:	29 f2                	sub    %esi,%edx
  80435d:	19 cb                	sbb    %ecx,%ebx
  80435f:	89 d8                	mov    %ebx,%eax
  804361:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804365:	d3 e0                	shl    %cl,%eax
  804367:	89 e9                	mov    %ebp,%ecx
  804369:	d3 ea                	shr    %cl,%edx
  80436b:	09 d0                	or     %edx,%eax
  80436d:	89 e9                	mov    %ebp,%ecx
  80436f:	d3 eb                	shr    %cl,%ebx
  804371:	89 da                	mov    %ebx,%edx
  804373:	83 c4 1c             	add    $0x1c,%esp
  804376:	5b                   	pop    %ebx
  804377:	5e                   	pop    %esi
  804378:	5f                   	pop    %edi
  804379:	5d                   	pop    %ebp
  80437a:	c3                   	ret    
  80437b:	90                   	nop
  80437c:	89 fd                	mov    %edi,%ebp
  80437e:	85 ff                	test   %edi,%edi
  804380:	75 0b                	jne    80438d <__umoddi3+0xe9>
  804382:	b8 01 00 00 00       	mov    $0x1,%eax
  804387:	31 d2                	xor    %edx,%edx
  804389:	f7 f7                	div    %edi
  80438b:	89 c5                	mov    %eax,%ebp
  80438d:	89 f0                	mov    %esi,%eax
  80438f:	31 d2                	xor    %edx,%edx
  804391:	f7 f5                	div    %ebp
  804393:	89 c8                	mov    %ecx,%eax
  804395:	f7 f5                	div    %ebp
  804397:	89 d0                	mov    %edx,%eax
  804399:	e9 44 ff ff ff       	jmp    8042e2 <__umoddi3+0x3e>
  80439e:	66 90                	xchg   %ax,%ax
  8043a0:	89 c8                	mov    %ecx,%eax
  8043a2:	89 f2                	mov    %esi,%edx
  8043a4:	83 c4 1c             	add    $0x1c,%esp
  8043a7:	5b                   	pop    %ebx
  8043a8:	5e                   	pop    %esi
  8043a9:	5f                   	pop    %edi
  8043aa:	5d                   	pop    %ebp
  8043ab:	c3                   	ret    
  8043ac:	3b 04 24             	cmp    (%esp),%eax
  8043af:	72 06                	jb     8043b7 <__umoddi3+0x113>
  8043b1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8043b5:	77 0f                	ja     8043c6 <__umoddi3+0x122>
  8043b7:	89 f2                	mov    %esi,%edx
  8043b9:	29 f9                	sub    %edi,%ecx
  8043bb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8043bf:	89 14 24             	mov    %edx,(%esp)
  8043c2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8043c6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8043ca:	8b 14 24             	mov    (%esp),%edx
  8043cd:	83 c4 1c             	add    $0x1c,%esp
  8043d0:	5b                   	pop    %ebx
  8043d1:	5e                   	pop    %esi
  8043d2:	5f                   	pop    %edi
  8043d3:	5d                   	pop    %ebp
  8043d4:	c3                   	ret    
  8043d5:	8d 76 00             	lea    0x0(%esi),%esi
  8043d8:	2b 04 24             	sub    (%esp),%eax
  8043db:	19 fa                	sbb    %edi,%edx
  8043dd:	89 d1                	mov    %edx,%ecx
  8043df:	89 c6                	mov    %eax,%esi
  8043e1:	e9 71 ff ff ff       	jmp    804357 <__umoddi3+0xb3>
  8043e6:	66 90                	xchg   %ax,%ax
  8043e8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8043ec:	72 ea                	jb     8043d8 <__umoddi3+0x134>
  8043ee:	89 d9                	mov    %ebx,%ecx
  8043f0:	e9 62 ff ff ff       	jmp    804357 <__umoddi3+0xb3>
