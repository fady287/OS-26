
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
  800067:	e8 26 35 00 00       	call   803592 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 69 35 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 e0 2d 00 00       	call   802ea7 <malloc>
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
  8000df:	e8 ae 34 00 00       	call   803592 <sys_calculate_free_frames>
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
  80012c:	e8 b1 1c 00 00       	call   801de2 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 a4 34 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 7c 44 80 00       	push   $0x80447c
  800150:	6a 0c                	push   $0xc
  800152:	e8 8b 1c 00 00       	call   801de2 <cprintf_colored>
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
  800174:	e8 19 34 00 00       	call   803592 <sys_calculate_free_frames>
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
  8001b9:	e8 d4 33 00 00       	call   803592 <sys_calculate_free_frames>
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
  8001ff:	e8 de 1b 00 00       	call   801de2 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 d1 33 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 80 45 80 00       	push   $0x804580
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 b1 1b 00 00       	call   801de2 <cprintf_colored>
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
  800270:	e8 a8 36 00 00       	call   80391d <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 f8 45 80 00       	push   $0x8045f8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 4c 1b 00 00       	call   801de2 <cprintf_colored>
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
  8002ae:	e8 df 32 00 00       	call   803592 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 22 33 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 1c 2e 00 00       	call   8030ed <free>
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
  8002fc:	e8 dc 32 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 30 46 80 00       	push   $0x804630
  800318:	6a 0c                	push   $0xc
  80031a:	e8 c3 1a 00 00       	call   801de2 <cprintf_colored>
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
  8003bb:	e8 22 1a 00 00       	call   801de2 <cprintf_colored>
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
  8003d8:	e8 40 35 00 00       	call   80391d <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 b8 46 80 00       	push   $0x8046b8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 e4 19 00 00       	call   801de2 <cprintf_colored>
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
  80041b:	e8 c2 19 00 00       	call   801de2 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 7a 2a 00 00       	call   802ea7 <malloc>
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
  800480:	e8 5d 19 00 00       	call   801de2 <cprintf_colored>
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
  800549:	e8 94 18 00 00       	call   801de2 <cprintf_colored>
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
  800623:	e8 ba 17 00 00       	call   801de2 <cprintf_colored>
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
  8006fd:	e8 e0 16 00 00       	call   801de2 <cprintf_colored>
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
  8007d7:	e8 06 16 00 00       	call   801de2 <cprintf_colored>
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
  8008b1:	e8 2c 15 00 00       	call   801de2 <cprintf_colored>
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
  80098b:	e8 52 14 00 00       	call   801de2 <cprintf_colored>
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
  800a89:	e8 54 13 00 00       	call   801de2 <cprintf_colored>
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
  800b87:	e8 56 12 00 00       	call   801de2 <cprintf_colored>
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
  800c85:	e8 58 11 00 00       	call   801de2 <cprintf_colored>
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
  800d83:	e8 5a 10 00 00       	call   801de2 <cprintf_colored>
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
  800e70:	e8 6d 0f 00 00       	call   801de2 <cprintf_colored>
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
  800f5d:	e8 80 0e 00 00       	call   801de2 <cprintf_colored>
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
  80104a:	e8 93 0d 00 00       	call   801de2 <cprintf_colored>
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
  80106d:	e8 70 0d 00 00       	call   801de2 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 07 25 00 00       	call   803592 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 47 25 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 e1 1d 00 00       	call   802ea7 <malloc>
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
  8010f7:	e8 e6 0c 00 00       	call   801de2 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 d9 24 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 18 48 80 00       	push   $0x804818
  801121:	6a 0c                	push   $0xc
  801123:	e8 ba 0c 00 00       	call   801de2 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 62 24 00 00       	call   803592 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 88 48 80 00       	push   $0x804888
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 8e 0c 00 00       	call   801de2 <cprintf_colored>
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
  80117e:	e8 24 1d 00 00       	call   802ea7 <malloc>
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
  80122c:	e8 b1 0b 00 00       	call   801de2 <cprintf_colored>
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
  801256:	e8 c2 26 00 00       	call   80391d <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 30 49 80 00       	push   $0x804930
  801275:	6a 0c                	push   $0xc
  801277:	e8 66 0b 00 00       	call   801de2 <cprintf_colored>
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
  801297:	e8 e0 13 00 00       	call   80267c <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 d6 22 00 00       	call   803592 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 19 23 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 f0 0a 00 00       	call   801de2 <cprintf_colored>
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
  801348:	e8 9a 07 00 00       	call   801ae7 <_panic>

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
  8013a0:	e8 42 07 00 00       	call   801ae7 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 08 4a 80 00       	push   $0x804a08
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 2e 0a 00 00       	call   801de2 <cprintf_colored>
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
  8013ea:	e8 f3 09 00 00       	call   801de2 <cprintf_colored>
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
  801427:	e8 b6 09 00 00       	call   801de2 <cprintf_colored>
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
  8014a6:	e8 37 09 00 00       	call   801de2 <cprintf_colored>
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
  801561:	e8 7c 08 00 00       	call   801de2 <cprintf_colored>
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
  801605:	e8 d8 07 00 00       	call   801de2 <cprintf_colored>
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
  801632:	e8 ab 07 00 00       	call   801de2 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 90 1f 00 00       	call   8035dd <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ac 4b 80 00       	push   $0x804bac
  801667:	6a 0c                	push   $0xc
  801669:	e8 74 07 00 00       	call   801de2 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 19 1f 00 00       	call   803592 <sys_calculate_free_frames>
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
  8016d4:	e8 09 07 00 00       	call   801de2 <cprintf_colored>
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
  8016fd:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801703:	a1 38 62 94 00       	mov    0x946238,%eax
  801708:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170e:	39 c2                	cmp    %eax,%edx
  801710:	72 14                	jb     801726 <_main+0x38>
			panic("InitialWSError1: Please increase the WS size");
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	68 70 4c 80 00       	push   $0x804c70
  80171a:	6a 12                	push   $0x12
  80171c:	68 9d 4c 80 00       	push   $0x804c9d
  801721:	e8 c1 03 00 00       	call   801ae7 <_panic>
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
  80181e:	e8 bf 05 00 00       	call   801de2 <cprintf_colored>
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
  80183e:	e8 1f 20 00 00       	call   803862 <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 33 20 00 00       	call   80387c <gettst>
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
  801868:	e8 f5 1f 00 00       	call   803862 <inctst>
		panic("tst_free_1_slave1 failed: The env must be killed and shouldn't return here.");
  80186d:	83 ec 04             	sub    $0x4,%esp
  801870:	68 b8 4c 80 00       	push   $0x804cb8
  801875:	6a 4c                	push   $0x4c
  801877:	68 9d 4c 80 00       	push   $0x804c9d
  80187c:	e8 66 02 00 00       	call   801ae7 <_panic>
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
  801893:	e8 c2 1e 00 00       	call   80375a <sys_getenvindex>
  801898:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80189b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80189e:	89 d0                	mov    %edx,%eax
  8018a0:	c1 e0 03             	shl    $0x3,%eax
  8018a3:	01 d0                	add    %edx,%eax
  8018a5:	c1 e0 07             	shl    $0x7,%eax
  8018a8:	29 d0                	sub    %edx,%eax
  8018aa:	c1 e0 02             	shl    $0x2,%eax
  8018ad:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8018b2:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8018b7:	a1 38 62 94 00       	mov    0x946238,%eax
  8018bc:	8a 40 10             	mov    0x10(%eax),%al
  8018bf:	84 c0                	test   %al,%al
  8018c1:	74 0d                	je     8018d0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8018c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8018c8:	83 c0 10             	add    $0x10,%eax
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
  8018f8:	0f 84 b7 01 00 00    	je     801ab5 <libmain+0x22e>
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
  80193c:	e8 19 20 00 00       	call   80395a <sys_utilities>
  801941:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801944:	e8 99 1b 00 00       	call   8034e2 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801949:	83 ec 0c             	sub    $0xc,%esp
  80194c:	68 1c 4d 80 00       	push   $0x804d1c
  801951:	e8 5f 04 00 00       	call   801db5 <cprintf>
  801956:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801959:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80195c:	85 c0                	test   %eax,%eax
  80195e:	74 58                	je     8019b8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801960:	e8 13 20 00 00       	call   803978 <sys_get_optimal_num_faults>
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
  80199b:	e8 ba 1f 00 00       	call   80395a <sys_utilities>
  8019a0:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8019a3:	83 ec 08             	sub    $0x8,%esp
  8019a6:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a9:	68 44 4d 80 00       	push   $0x804d44
  8019ae:	e8 02 04 00 00       	call   801db5 <cprintf>
  8019b3:	83 c4 10             	add    $0x10,%esp
  8019b6:	eb 59                	jmp    801a11 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b8:	a1 38 62 94 00       	mov    0x946238,%eax
  8019bd:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8019c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c8:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8019ce:	83 ec 04             	sub    $0x4,%esp
  8019d1:	52                   	push   %edx
  8019d2:	50                   	push   %eax
  8019d3:	68 68 4d 80 00       	push   $0x804d68
  8019d8:	e8 d8 03 00 00       	call   801db5 <cprintf>
  8019dd:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019e0:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e5:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8019eb:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f0:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8019f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019fb:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801a01:	51                   	push   %ecx
  801a02:	52                   	push   %edx
  801a03:	50                   	push   %eax
  801a04:	68 90 4d 80 00       	push   $0x804d90
  801a09:	e8 a7 03 00 00       	call   801db5 <cprintf>
  801a0e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801a11:	a1 38 62 94 00       	mov    0x946238,%eax
  801a16:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801a1c:	83 ec 08             	sub    $0x8,%esp
  801a1f:	50                   	push   %eax
  801a20:	68 e8 4d 80 00       	push   $0x804de8
  801a25:	e8 8b 03 00 00       	call   801db5 <cprintf>
  801a2a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801a2d:	83 ec 0c             	sub    $0xc,%esp
  801a30:	68 fc 4d 80 00       	push   $0x804dfc
  801a35:	e8 7b 03 00 00       	call   801db5 <cprintf>
  801a3a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a3d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801a44:	eb 28                	jmp    801a6e <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801a46:	a1 38 62 94 00       	mov    0x946238,%eax
  801a4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a4e:	81 c2 74 04 00 00    	add    $0x474,%edx
  801a54:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801a57:	83 ec 04             	sub    $0x4,%esp
  801a5a:	50                   	push   %eax
  801a5b:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a5e:	68 13 4e 80 00       	push   $0x804e13
  801a63:	e8 4d 03 00 00       	call   801db5 <cprintf>
  801a68:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a6b:	ff 45 e4             	incl   -0x1c(%ebp)
  801a6e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801a72:	7e d2                	jle    801a46 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a74:	83 ec 0c             	sub    $0xc,%esp
  801a77:	68 22 4e 80 00       	push   $0x804e22
  801a7c:	e8 34 03 00 00       	call   801db5 <cprintf>
  801a81:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801a84:	a1 38 62 94 00       	mov    0x946238,%eax
  801a89:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801a8f:	83 ec 08             	sub    $0x8,%esp
  801a92:	50                   	push   %eax
  801a93:	68 26 4e 80 00       	push   $0x804e26
  801a98:	e8 18 03 00 00       	call   801db5 <cprintf>
  801a9d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801aa0:	83 ec 0c             	sub    $0xc,%esp
  801aa3:	68 1c 4d 80 00       	push   $0x804d1c
  801aa8:	e8 08 03 00 00       	call   801db5 <cprintf>
  801aad:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ab0:	e8 47 1a 00 00       	call   8034fc <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ab5:	e8 1f 00 00 00       	call   801ad9 <exit>
}
  801aba:	90                   	nop
  801abb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801abe:	5b                   	pop    %ebx
  801abf:	5e                   	pop    %esi
  801ac0:	5f                   	pop    %edi
  801ac1:	5d                   	pop    %ebp
  801ac2:	c3                   	ret    

00801ac3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801ac3:	55                   	push   %ebp
  801ac4:	89 e5                	mov    %esp,%ebp
  801ac6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ac9:	83 ec 0c             	sub    $0xc,%esp
  801acc:	6a 00                	push   $0x0
  801ace:	e8 53 1c 00 00       	call   803726 <sys_destroy_env>
  801ad3:	83 c4 10             	add    $0x10,%esp
}
  801ad6:	90                   	nop
  801ad7:	c9                   	leave  
  801ad8:	c3                   	ret    

00801ad9 <exit>:

void
exit(void)
{
  801ad9:	55                   	push   %ebp
  801ada:	89 e5                	mov    %esp,%ebp
  801adc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801adf:	e8 a8 1c 00 00       	call   80378c <sys_exit_env>
}
  801ae4:	90                   	nop
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
  801aea:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801aed:	8d 45 10             	lea    0x10(%ebp),%eax
  801af0:	83 c0 04             	add    $0x4,%eax
  801af3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801af6:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801afb:	85 c0                	test   %eax,%eax
  801afd:	74 16                	je     801b15 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801aff:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801b04:	83 ec 08             	sub    $0x8,%esp
  801b07:	50                   	push   %eax
  801b08:	68 08 4f 80 00       	push   $0x804f08
  801b0d:	e8 a3 02 00 00       	call   801db5 <cprintf>
  801b12:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b15:	a1 04 60 80 00       	mov    0x806004,%eax
  801b1a:	83 ec 0c             	sub    $0xc,%esp
  801b1d:	ff 75 0c             	pushl  0xc(%ebp)
  801b20:	ff 75 08             	pushl  0x8(%ebp)
  801b23:	50                   	push   %eax
  801b24:	68 10 4f 80 00       	push   $0x804f10
  801b29:	6a 74                	push   $0x74
  801b2b:	e8 b2 02 00 00       	call   801de2 <cprintf_colored>
  801b30:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b33:	8b 45 10             	mov    0x10(%ebp),%eax
  801b36:	83 ec 08             	sub    $0x8,%esp
  801b39:	ff 75 f4             	pushl  -0xc(%ebp)
  801b3c:	50                   	push   %eax
  801b3d:	e8 04 02 00 00       	call   801d46 <vcprintf>
  801b42:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b45:	83 ec 08             	sub    $0x8,%esp
  801b48:	6a 00                	push   $0x0
  801b4a:	68 38 4f 80 00       	push   $0x804f38
  801b4f:	e8 f2 01 00 00       	call   801d46 <vcprintf>
  801b54:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b57:	e8 7d ff ff ff       	call   801ad9 <exit>

	// should not return here
	while (1) ;
  801b5c:	eb fe                	jmp    801b5c <_panic+0x75>

00801b5e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b5e:	55                   	push   %ebp
  801b5f:	89 e5                	mov    %esp,%ebp
  801b61:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b64:	a1 38 62 94 00       	mov    0x946238,%eax
  801b69:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801b6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b72:	39 c2                	cmp    %eax,%edx
  801b74:	74 14                	je     801b8a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b76:	83 ec 04             	sub    $0x4,%esp
  801b79:	68 3c 4f 80 00       	push   $0x804f3c
  801b7e:	6a 26                	push   $0x26
  801b80:	68 88 4f 80 00       	push   $0x804f88
  801b85:	e8 5d ff ff ff       	call   801ae7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b8a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b91:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b98:	e9 c5 00 00 00       	jmp    801c62 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801b9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ba0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  801baa:	01 d0                	add    %edx,%eax
  801bac:	8b 00                	mov    (%eax),%eax
  801bae:	85 c0                	test   %eax,%eax
  801bb0:	75 08                	jne    801bba <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bb2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bb5:	e9 a5 00 00 00       	jmp    801c5f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bba:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bc1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bc8:	eb 69                	jmp    801c33 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bca:	a1 38 62 94 00       	mov    0x946238,%eax
  801bcf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bd5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bd8:	89 d0                	mov    %edx,%eax
  801bda:	01 c0                	add    %eax,%eax
  801bdc:	01 d0                	add    %edx,%eax
  801bde:	c1 e0 03             	shl    $0x3,%eax
  801be1:	01 c8                	add    %ecx,%eax
  801be3:	8a 40 04             	mov    0x4(%eax),%al
  801be6:	84 c0                	test   %al,%al
  801be8:	75 46                	jne    801c30 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801bea:	a1 38 62 94 00       	mov    0x946238,%eax
  801bef:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bf5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf8:	89 d0                	mov    %edx,%eax
  801bfa:	01 c0                	add    %eax,%eax
  801bfc:	01 d0                	add    %edx,%eax
  801bfe:	c1 e0 03             	shl    $0x3,%eax
  801c01:	01 c8                	add    %ecx,%eax
  801c03:	8b 00                	mov    (%eax),%eax
  801c05:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c08:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c0b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c10:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c15:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1f:	01 c8                	add    %ecx,%eax
  801c21:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c23:	39 c2                	cmp    %eax,%edx
  801c25:	75 09                	jne    801c30 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c27:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c2e:	eb 15                	jmp    801c45 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c30:	ff 45 e8             	incl   -0x18(%ebp)
  801c33:	a1 38 62 94 00       	mov    0x946238,%eax
  801c38:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c41:	39 c2                	cmp    %eax,%edx
  801c43:	77 85                	ja     801bca <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c45:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c49:	75 14                	jne    801c5f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c4b:	83 ec 04             	sub    $0x4,%esp
  801c4e:	68 94 4f 80 00       	push   $0x804f94
  801c53:	6a 3a                	push   $0x3a
  801c55:	68 88 4f 80 00       	push   $0x804f88
  801c5a:	e8 88 fe ff ff       	call   801ae7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c5f:	ff 45 f0             	incl   -0x10(%ebp)
  801c62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c65:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c68:	0f 8c 2f ff ff ff    	jl     801b9d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c6e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c75:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c7c:	eb 26                	jmp    801ca4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c7e:	a1 38 62 94 00       	mov    0x946238,%eax
  801c83:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c89:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c8c:	89 d0                	mov    %edx,%eax
  801c8e:	01 c0                	add    %eax,%eax
  801c90:	01 d0                	add    %edx,%eax
  801c92:	c1 e0 03             	shl    $0x3,%eax
  801c95:	01 c8                	add    %ecx,%eax
  801c97:	8a 40 04             	mov    0x4(%eax),%al
  801c9a:	3c 01                	cmp    $0x1,%al
  801c9c:	75 03                	jne    801ca1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801c9e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ca1:	ff 45 e0             	incl   -0x20(%ebp)
  801ca4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ca9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801caf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb2:	39 c2                	cmp    %eax,%edx
  801cb4:	77 c8                	ja     801c7e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cbc:	74 14                	je     801cd2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cbe:	83 ec 04             	sub    $0x4,%esp
  801cc1:	68 e8 4f 80 00       	push   $0x804fe8
  801cc6:	6a 44                	push   $0x44
  801cc8:	68 88 4f 80 00       	push   $0x804f88
  801ccd:	e8 15 fe ff ff       	call   801ae7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cd2:	90                   	nop
  801cd3:	c9                   	leave  
  801cd4:	c3                   	ret    

00801cd5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cd5:	55                   	push   %ebp
  801cd6:	89 e5                	mov    %esp,%ebp
  801cd8:	53                   	push   %ebx
  801cd9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cdf:	8b 00                	mov    (%eax),%eax
  801ce1:	8d 48 01             	lea    0x1(%eax),%ecx
  801ce4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce7:	89 0a                	mov    %ecx,(%edx)
  801ce9:	8b 55 08             	mov    0x8(%ebp),%edx
  801cec:	88 d1                	mov    %dl,%cl
  801cee:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cf1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801cf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf8:	8b 00                	mov    (%eax),%eax
  801cfa:	3d ff 00 00 00       	cmp    $0xff,%eax
  801cff:	75 30                	jne    801d31 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801d01:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d07:	a0 40 62 94 00       	mov    0x946240,%al
  801d0c:	0f b6 c0             	movzbl %al,%eax
  801d0f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d12:	8b 09                	mov    (%ecx),%ecx
  801d14:	89 cb                	mov    %ecx,%ebx
  801d16:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d19:	83 c1 08             	add    $0x8,%ecx
  801d1c:	52                   	push   %edx
  801d1d:	50                   	push   %eax
  801d1e:	53                   	push   %ebx
  801d1f:	51                   	push   %ecx
  801d20:	e8 79 17 00 00       	call   80349e <sys_cputs>
  801d25:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d28:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d34:	8b 40 04             	mov    0x4(%eax),%eax
  801d37:	8d 50 01             	lea    0x1(%eax),%edx
  801d3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3d:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d40:	90                   	nop
  801d41:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d44:	c9                   	leave  
  801d45:	c3                   	ret    

00801d46 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d46:	55                   	push   %ebp
  801d47:	89 e5                	mov    %esp,%ebp
  801d49:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d4f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d56:	00 00 00 
	b.cnt = 0;
  801d59:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d60:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d63:	ff 75 0c             	pushl  0xc(%ebp)
  801d66:	ff 75 08             	pushl  0x8(%ebp)
  801d69:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d6f:	50                   	push   %eax
  801d70:	68 d5 1c 80 00       	push   $0x801cd5
  801d75:	e8 5a 02 00 00       	call   801fd4 <vprintfmt>
  801d7a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d7d:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801d83:	a0 40 62 94 00       	mov    0x946240,%al
  801d88:	0f b6 c0             	movzbl %al,%eax
  801d8b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801d91:	52                   	push   %edx
  801d92:	50                   	push   %eax
  801d93:	51                   	push   %ecx
  801d94:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d9a:	83 c0 08             	add    $0x8,%eax
  801d9d:	50                   	push   %eax
  801d9e:	e8 fb 16 00 00       	call   80349e <sys_cputs>
  801da3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801da6:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801dad:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801db3:	c9                   	leave  
  801db4:	c3                   	ret    

00801db5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801db5:	55                   	push   %ebp
  801db6:	89 e5                	mov    %esp,%ebp
  801db8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dbb:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801dc2:	8d 45 0c             	lea    0xc(%ebp),%eax
  801dc5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801dc8:	8b 45 08             	mov    0x8(%ebp),%eax
  801dcb:	83 ec 08             	sub    $0x8,%esp
  801dce:	ff 75 f4             	pushl  -0xc(%ebp)
  801dd1:	50                   	push   %eax
  801dd2:	e8 6f ff ff ff       	call   801d46 <vcprintf>
  801dd7:	83 c4 10             	add    $0x10,%esp
  801dda:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ddd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801de0:	c9                   	leave  
  801de1:	c3                   	ret    

00801de2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801de2:	55                   	push   %ebp
  801de3:	89 e5                	mov    %esp,%ebp
  801de5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801de8:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801def:	8b 45 08             	mov    0x8(%ebp),%eax
  801df2:	c1 e0 08             	shl    $0x8,%eax
  801df5:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801dfa:	8d 45 0c             	lea    0xc(%ebp),%eax
  801dfd:	83 c0 04             	add    $0x4,%eax
  801e00:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e03:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e06:	83 ec 08             	sub    $0x8,%esp
  801e09:	ff 75 f4             	pushl  -0xc(%ebp)
  801e0c:	50                   	push   %eax
  801e0d:	e8 34 ff ff ff       	call   801d46 <vcprintf>
  801e12:	83 c4 10             	add    $0x10,%esp
  801e15:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e18:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801e1f:	07 00 00 

	return cnt;
  801e22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e25:	c9                   	leave  
  801e26:	c3                   	ret    

00801e27 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e27:	55                   	push   %ebp
  801e28:	89 e5                	mov    %esp,%ebp
  801e2a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e2d:	e8 b0 16 00 00       	call   8034e2 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e32:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e35:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e38:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3b:	83 ec 08             	sub    $0x8,%esp
  801e3e:	ff 75 f4             	pushl  -0xc(%ebp)
  801e41:	50                   	push   %eax
  801e42:	e8 ff fe ff ff       	call   801d46 <vcprintf>
  801e47:	83 c4 10             	add    $0x10,%esp
  801e4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e4d:	e8 aa 16 00 00       	call   8034fc <sys_unlock_cons>
	return cnt;
  801e52:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e55:	c9                   	leave  
  801e56:	c3                   	ret    

00801e57 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e57:	55                   	push   %ebp
  801e58:	89 e5                	mov    %esp,%ebp
  801e5a:	53                   	push   %ebx
  801e5b:	83 ec 14             	sub    $0x14,%esp
  801e5e:	8b 45 10             	mov    0x10(%ebp),%eax
  801e61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e64:	8b 45 14             	mov    0x14(%ebp),%eax
  801e67:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e6a:	8b 45 18             	mov    0x18(%ebp),%eax
  801e6d:	ba 00 00 00 00       	mov    $0x0,%edx
  801e72:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e75:	77 55                	ja     801ecc <printnum+0x75>
  801e77:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e7a:	72 05                	jb     801e81 <printnum+0x2a>
  801e7c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e7f:	77 4b                	ja     801ecc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e81:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801e84:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801e87:	8b 45 18             	mov    0x18(%ebp),%eax
  801e8a:	ba 00 00 00 00       	mov    $0x0,%edx
  801e8f:	52                   	push   %edx
  801e90:	50                   	push   %eax
  801e91:	ff 75 f4             	pushl  -0xc(%ebp)
  801e94:	ff 75 f0             	pushl  -0x10(%ebp)
  801e97:	e8 f8 22 00 00       	call   804194 <__udivdi3>
  801e9c:	83 c4 10             	add    $0x10,%esp
  801e9f:	83 ec 04             	sub    $0x4,%esp
  801ea2:	ff 75 20             	pushl  0x20(%ebp)
  801ea5:	53                   	push   %ebx
  801ea6:	ff 75 18             	pushl  0x18(%ebp)
  801ea9:	52                   	push   %edx
  801eaa:	50                   	push   %eax
  801eab:	ff 75 0c             	pushl  0xc(%ebp)
  801eae:	ff 75 08             	pushl  0x8(%ebp)
  801eb1:	e8 a1 ff ff ff       	call   801e57 <printnum>
  801eb6:	83 c4 20             	add    $0x20,%esp
  801eb9:	eb 1a                	jmp    801ed5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801ebb:	83 ec 08             	sub    $0x8,%esp
  801ebe:	ff 75 0c             	pushl  0xc(%ebp)
  801ec1:	ff 75 20             	pushl  0x20(%ebp)
  801ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec7:	ff d0                	call   *%eax
  801ec9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ecc:	ff 4d 1c             	decl   0x1c(%ebp)
  801ecf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801ed3:	7f e6                	jg     801ebb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801ed5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ed8:	bb 00 00 00 00       	mov    $0x0,%ebx
  801edd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ee3:	53                   	push   %ebx
  801ee4:	51                   	push   %ecx
  801ee5:	52                   	push   %edx
  801ee6:	50                   	push   %eax
  801ee7:	e8 b8 23 00 00       	call   8042a4 <__umoddi3>
  801eec:	83 c4 10             	add    $0x10,%esp
  801eef:	05 54 52 80 00       	add    $0x805254,%eax
  801ef4:	8a 00                	mov    (%eax),%al
  801ef6:	0f be c0             	movsbl %al,%eax
  801ef9:	83 ec 08             	sub    $0x8,%esp
  801efc:	ff 75 0c             	pushl  0xc(%ebp)
  801eff:	50                   	push   %eax
  801f00:	8b 45 08             	mov    0x8(%ebp),%eax
  801f03:	ff d0                	call   *%eax
  801f05:	83 c4 10             	add    $0x10,%esp
}
  801f08:	90                   	nop
  801f09:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f0c:	c9                   	leave  
  801f0d:	c3                   	ret    

00801f0e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f0e:	55                   	push   %ebp
  801f0f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f11:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f15:	7e 1c                	jle    801f33 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f17:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1a:	8b 00                	mov    (%eax),%eax
  801f1c:	8d 50 08             	lea    0x8(%eax),%edx
  801f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f22:	89 10                	mov    %edx,(%eax)
  801f24:	8b 45 08             	mov    0x8(%ebp),%eax
  801f27:	8b 00                	mov    (%eax),%eax
  801f29:	83 e8 08             	sub    $0x8,%eax
  801f2c:	8b 50 04             	mov    0x4(%eax),%edx
  801f2f:	8b 00                	mov    (%eax),%eax
  801f31:	eb 40                	jmp    801f73 <getuint+0x65>
	else if (lflag)
  801f33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f37:	74 1e                	je     801f57 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f39:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3c:	8b 00                	mov    (%eax),%eax
  801f3e:	8d 50 04             	lea    0x4(%eax),%edx
  801f41:	8b 45 08             	mov    0x8(%ebp),%eax
  801f44:	89 10                	mov    %edx,(%eax)
  801f46:	8b 45 08             	mov    0x8(%ebp),%eax
  801f49:	8b 00                	mov    (%eax),%eax
  801f4b:	83 e8 04             	sub    $0x4,%eax
  801f4e:	8b 00                	mov    (%eax),%eax
  801f50:	ba 00 00 00 00       	mov    $0x0,%edx
  801f55:	eb 1c                	jmp    801f73 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f57:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5a:	8b 00                	mov    (%eax),%eax
  801f5c:	8d 50 04             	lea    0x4(%eax),%edx
  801f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f62:	89 10                	mov    %edx,(%eax)
  801f64:	8b 45 08             	mov    0x8(%ebp),%eax
  801f67:	8b 00                	mov    (%eax),%eax
  801f69:	83 e8 04             	sub    $0x4,%eax
  801f6c:	8b 00                	mov    (%eax),%eax
  801f6e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f73:	5d                   	pop    %ebp
  801f74:	c3                   	ret    

00801f75 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f75:	55                   	push   %ebp
  801f76:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f78:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f7c:	7e 1c                	jle    801f9a <getint+0x25>
		return va_arg(*ap, long long);
  801f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f81:	8b 00                	mov    (%eax),%eax
  801f83:	8d 50 08             	lea    0x8(%eax),%edx
  801f86:	8b 45 08             	mov    0x8(%ebp),%eax
  801f89:	89 10                	mov    %edx,(%eax)
  801f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8e:	8b 00                	mov    (%eax),%eax
  801f90:	83 e8 08             	sub    $0x8,%eax
  801f93:	8b 50 04             	mov    0x4(%eax),%edx
  801f96:	8b 00                	mov    (%eax),%eax
  801f98:	eb 38                	jmp    801fd2 <getint+0x5d>
	else if (lflag)
  801f9a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f9e:	74 1a                	je     801fba <getint+0x45>
		return va_arg(*ap, long);
  801fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa3:	8b 00                	mov    (%eax),%eax
  801fa5:	8d 50 04             	lea    0x4(%eax),%edx
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	89 10                	mov    %edx,(%eax)
  801fad:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb0:	8b 00                	mov    (%eax),%eax
  801fb2:	83 e8 04             	sub    $0x4,%eax
  801fb5:	8b 00                	mov    (%eax),%eax
  801fb7:	99                   	cltd   
  801fb8:	eb 18                	jmp    801fd2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fba:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbd:	8b 00                	mov    (%eax),%eax
  801fbf:	8d 50 04             	lea    0x4(%eax),%edx
  801fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc5:	89 10                	mov    %edx,(%eax)
  801fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fca:	8b 00                	mov    (%eax),%eax
  801fcc:	83 e8 04             	sub    $0x4,%eax
  801fcf:	8b 00                	mov    (%eax),%eax
  801fd1:	99                   	cltd   
}
  801fd2:	5d                   	pop    %ebp
  801fd3:	c3                   	ret    

00801fd4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801fd4:	55                   	push   %ebp
  801fd5:	89 e5                	mov    %esp,%ebp
  801fd7:	56                   	push   %esi
  801fd8:	53                   	push   %ebx
  801fd9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801fdc:	eb 17                	jmp    801ff5 <vprintfmt+0x21>
			if (ch == '\0')
  801fde:	85 db                	test   %ebx,%ebx
  801fe0:	0f 84 c1 03 00 00    	je     8023a7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801fe6:	83 ec 08             	sub    $0x8,%esp
  801fe9:	ff 75 0c             	pushl  0xc(%ebp)
  801fec:	53                   	push   %ebx
  801fed:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff0:	ff d0                	call   *%eax
  801ff2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff5:	8b 45 10             	mov    0x10(%ebp),%eax
  801ff8:	8d 50 01             	lea    0x1(%eax),%edx
  801ffb:	89 55 10             	mov    %edx,0x10(%ebp)
  801ffe:	8a 00                	mov    (%eax),%al
  802000:	0f b6 d8             	movzbl %al,%ebx
  802003:	83 fb 25             	cmp    $0x25,%ebx
  802006:	75 d6                	jne    801fde <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802008:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80200c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802013:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80201a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802021:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802028:	8b 45 10             	mov    0x10(%ebp),%eax
  80202b:	8d 50 01             	lea    0x1(%eax),%edx
  80202e:	89 55 10             	mov    %edx,0x10(%ebp)
  802031:	8a 00                	mov    (%eax),%al
  802033:	0f b6 d8             	movzbl %al,%ebx
  802036:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802039:	83 f8 5b             	cmp    $0x5b,%eax
  80203c:	0f 87 3d 03 00 00    	ja     80237f <vprintfmt+0x3ab>
  802042:	8b 04 85 78 52 80 00 	mov    0x805278(,%eax,4),%eax
  802049:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80204b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80204f:	eb d7                	jmp    802028 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802051:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802055:	eb d1                	jmp    802028 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802057:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80205e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802061:	89 d0                	mov    %edx,%eax
  802063:	c1 e0 02             	shl    $0x2,%eax
  802066:	01 d0                	add    %edx,%eax
  802068:	01 c0                	add    %eax,%eax
  80206a:	01 d8                	add    %ebx,%eax
  80206c:	83 e8 30             	sub    $0x30,%eax
  80206f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802072:	8b 45 10             	mov    0x10(%ebp),%eax
  802075:	8a 00                	mov    (%eax),%al
  802077:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80207a:	83 fb 2f             	cmp    $0x2f,%ebx
  80207d:	7e 3e                	jle    8020bd <vprintfmt+0xe9>
  80207f:	83 fb 39             	cmp    $0x39,%ebx
  802082:	7f 39                	jg     8020bd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802084:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802087:	eb d5                	jmp    80205e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802089:	8b 45 14             	mov    0x14(%ebp),%eax
  80208c:	83 c0 04             	add    $0x4,%eax
  80208f:	89 45 14             	mov    %eax,0x14(%ebp)
  802092:	8b 45 14             	mov    0x14(%ebp),%eax
  802095:	83 e8 04             	sub    $0x4,%eax
  802098:	8b 00                	mov    (%eax),%eax
  80209a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80209d:	eb 1f                	jmp    8020be <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80209f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020a3:	79 83                	jns    802028 <vprintfmt+0x54>
				width = 0;
  8020a5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020ac:	e9 77 ff ff ff       	jmp    802028 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020b1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020b8:	e9 6b ff ff ff       	jmp    802028 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020bd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020be:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020c2:	0f 89 60 ff ff ff    	jns    802028 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020ce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020d5:	e9 4e ff ff ff       	jmp    802028 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020da:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020dd:	e9 46 ff ff ff       	jmp    802028 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8020e5:	83 c0 04             	add    $0x4,%eax
  8020e8:	89 45 14             	mov    %eax,0x14(%ebp)
  8020eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ee:	83 e8 04             	sub    $0x4,%eax
  8020f1:	8b 00                	mov    (%eax),%eax
  8020f3:	83 ec 08             	sub    $0x8,%esp
  8020f6:	ff 75 0c             	pushl  0xc(%ebp)
  8020f9:	50                   	push   %eax
  8020fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8020fd:	ff d0                	call   *%eax
  8020ff:	83 c4 10             	add    $0x10,%esp
			break;
  802102:	e9 9b 02 00 00       	jmp    8023a2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802107:	8b 45 14             	mov    0x14(%ebp),%eax
  80210a:	83 c0 04             	add    $0x4,%eax
  80210d:	89 45 14             	mov    %eax,0x14(%ebp)
  802110:	8b 45 14             	mov    0x14(%ebp),%eax
  802113:	83 e8 04             	sub    $0x4,%eax
  802116:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802118:	85 db                	test   %ebx,%ebx
  80211a:	79 02                	jns    80211e <vprintfmt+0x14a>
				err = -err;
  80211c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80211e:	83 fb 64             	cmp    $0x64,%ebx
  802121:	7f 0b                	jg     80212e <vprintfmt+0x15a>
  802123:	8b 34 9d c0 50 80 00 	mov    0x8050c0(,%ebx,4),%esi
  80212a:	85 f6                	test   %esi,%esi
  80212c:	75 19                	jne    802147 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80212e:	53                   	push   %ebx
  80212f:	68 65 52 80 00       	push   $0x805265
  802134:	ff 75 0c             	pushl  0xc(%ebp)
  802137:	ff 75 08             	pushl  0x8(%ebp)
  80213a:	e8 70 02 00 00       	call   8023af <printfmt>
  80213f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802142:	e9 5b 02 00 00       	jmp    8023a2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802147:	56                   	push   %esi
  802148:	68 6e 52 80 00       	push   $0x80526e
  80214d:	ff 75 0c             	pushl  0xc(%ebp)
  802150:	ff 75 08             	pushl  0x8(%ebp)
  802153:	e8 57 02 00 00       	call   8023af <printfmt>
  802158:	83 c4 10             	add    $0x10,%esp
			break;
  80215b:	e9 42 02 00 00       	jmp    8023a2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802160:	8b 45 14             	mov    0x14(%ebp),%eax
  802163:	83 c0 04             	add    $0x4,%eax
  802166:	89 45 14             	mov    %eax,0x14(%ebp)
  802169:	8b 45 14             	mov    0x14(%ebp),%eax
  80216c:	83 e8 04             	sub    $0x4,%eax
  80216f:	8b 30                	mov    (%eax),%esi
  802171:	85 f6                	test   %esi,%esi
  802173:	75 05                	jne    80217a <vprintfmt+0x1a6>
				p = "(null)";
  802175:	be 71 52 80 00       	mov    $0x805271,%esi
			if (width > 0 && padc != '-')
  80217a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80217e:	7e 6d                	jle    8021ed <vprintfmt+0x219>
  802180:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802184:	74 67                	je     8021ed <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802186:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802189:	83 ec 08             	sub    $0x8,%esp
  80218c:	50                   	push   %eax
  80218d:	56                   	push   %esi
  80218e:	e8 1e 03 00 00       	call   8024b1 <strnlen>
  802193:	83 c4 10             	add    $0x10,%esp
  802196:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802199:	eb 16                	jmp    8021b1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80219b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80219f:	83 ec 08             	sub    $0x8,%esp
  8021a2:	ff 75 0c             	pushl  0xc(%ebp)
  8021a5:	50                   	push   %eax
  8021a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a9:	ff d0                	call   *%eax
  8021ab:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021ae:	ff 4d e4             	decl   -0x1c(%ebp)
  8021b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021b5:	7f e4                	jg     80219b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021b7:	eb 34                	jmp    8021ed <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021b9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021bd:	74 1c                	je     8021db <vprintfmt+0x207>
  8021bf:	83 fb 1f             	cmp    $0x1f,%ebx
  8021c2:	7e 05                	jle    8021c9 <vprintfmt+0x1f5>
  8021c4:	83 fb 7e             	cmp    $0x7e,%ebx
  8021c7:	7e 12                	jle    8021db <vprintfmt+0x207>
					putch('?', putdat);
  8021c9:	83 ec 08             	sub    $0x8,%esp
  8021cc:	ff 75 0c             	pushl  0xc(%ebp)
  8021cf:	6a 3f                	push   $0x3f
  8021d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d4:	ff d0                	call   *%eax
  8021d6:	83 c4 10             	add    $0x10,%esp
  8021d9:	eb 0f                	jmp    8021ea <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021db:	83 ec 08             	sub    $0x8,%esp
  8021de:	ff 75 0c             	pushl  0xc(%ebp)
  8021e1:	53                   	push   %ebx
  8021e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e5:	ff d0                	call   *%eax
  8021e7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021ea:	ff 4d e4             	decl   -0x1c(%ebp)
  8021ed:	89 f0                	mov    %esi,%eax
  8021ef:	8d 70 01             	lea    0x1(%eax),%esi
  8021f2:	8a 00                	mov    (%eax),%al
  8021f4:	0f be d8             	movsbl %al,%ebx
  8021f7:	85 db                	test   %ebx,%ebx
  8021f9:	74 24                	je     80221f <vprintfmt+0x24b>
  8021fb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8021ff:	78 b8                	js     8021b9 <vprintfmt+0x1e5>
  802201:	ff 4d e0             	decl   -0x20(%ebp)
  802204:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802208:	79 af                	jns    8021b9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80220a:	eb 13                	jmp    80221f <vprintfmt+0x24b>
				putch(' ', putdat);
  80220c:	83 ec 08             	sub    $0x8,%esp
  80220f:	ff 75 0c             	pushl  0xc(%ebp)
  802212:	6a 20                	push   $0x20
  802214:	8b 45 08             	mov    0x8(%ebp),%eax
  802217:	ff d0                	call   *%eax
  802219:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80221c:	ff 4d e4             	decl   -0x1c(%ebp)
  80221f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802223:	7f e7                	jg     80220c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802225:	e9 78 01 00 00       	jmp    8023a2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80222a:	83 ec 08             	sub    $0x8,%esp
  80222d:	ff 75 e8             	pushl  -0x18(%ebp)
  802230:	8d 45 14             	lea    0x14(%ebp),%eax
  802233:	50                   	push   %eax
  802234:	e8 3c fd ff ff       	call   801f75 <getint>
  802239:	83 c4 10             	add    $0x10,%esp
  80223c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80223f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802242:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802245:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802248:	85 d2                	test   %edx,%edx
  80224a:	79 23                	jns    80226f <vprintfmt+0x29b>
				putch('-', putdat);
  80224c:	83 ec 08             	sub    $0x8,%esp
  80224f:	ff 75 0c             	pushl  0xc(%ebp)
  802252:	6a 2d                	push   $0x2d
  802254:	8b 45 08             	mov    0x8(%ebp),%eax
  802257:	ff d0                	call   *%eax
  802259:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80225c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802262:	f7 d8                	neg    %eax
  802264:	83 d2 00             	adc    $0x0,%edx
  802267:	f7 da                	neg    %edx
  802269:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80226c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80226f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802276:	e9 bc 00 00 00       	jmp    802337 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80227b:	83 ec 08             	sub    $0x8,%esp
  80227e:	ff 75 e8             	pushl  -0x18(%ebp)
  802281:	8d 45 14             	lea    0x14(%ebp),%eax
  802284:	50                   	push   %eax
  802285:	e8 84 fc ff ff       	call   801f0e <getuint>
  80228a:	83 c4 10             	add    $0x10,%esp
  80228d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802290:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802293:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80229a:	e9 98 00 00 00       	jmp    802337 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80229f:	83 ec 08             	sub    $0x8,%esp
  8022a2:	ff 75 0c             	pushl  0xc(%ebp)
  8022a5:	6a 58                	push   $0x58
  8022a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022aa:	ff d0                	call   *%eax
  8022ac:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022af:	83 ec 08             	sub    $0x8,%esp
  8022b2:	ff 75 0c             	pushl  0xc(%ebp)
  8022b5:	6a 58                	push   $0x58
  8022b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ba:	ff d0                	call   *%eax
  8022bc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022bf:	83 ec 08             	sub    $0x8,%esp
  8022c2:	ff 75 0c             	pushl  0xc(%ebp)
  8022c5:	6a 58                	push   $0x58
  8022c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ca:	ff d0                	call   *%eax
  8022cc:	83 c4 10             	add    $0x10,%esp
			break;
  8022cf:	e9 ce 00 00 00       	jmp    8023a2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022d4:	83 ec 08             	sub    $0x8,%esp
  8022d7:	ff 75 0c             	pushl  0xc(%ebp)
  8022da:	6a 30                	push   $0x30
  8022dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8022df:	ff d0                	call   *%eax
  8022e1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8022e4:	83 ec 08             	sub    $0x8,%esp
  8022e7:	ff 75 0c             	pushl  0xc(%ebp)
  8022ea:	6a 78                	push   $0x78
  8022ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ef:	ff d0                	call   *%eax
  8022f1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8022f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f7:	83 c0 04             	add    $0x4,%eax
  8022fa:	89 45 14             	mov    %eax,0x14(%ebp)
  8022fd:	8b 45 14             	mov    0x14(%ebp),%eax
  802300:	83 e8 04             	sub    $0x4,%eax
  802303:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802305:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802308:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80230f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802316:	eb 1f                	jmp    802337 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802318:	83 ec 08             	sub    $0x8,%esp
  80231b:	ff 75 e8             	pushl  -0x18(%ebp)
  80231e:	8d 45 14             	lea    0x14(%ebp),%eax
  802321:	50                   	push   %eax
  802322:	e8 e7 fb ff ff       	call   801f0e <getuint>
  802327:	83 c4 10             	add    $0x10,%esp
  80232a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80232d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802330:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802337:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80233b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80233e:	83 ec 04             	sub    $0x4,%esp
  802341:	52                   	push   %edx
  802342:	ff 75 e4             	pushl  -0x1c(%ebp)
  802345:	50                   	push   %eax
  802346:	ff 75 f4             	pushl  -0xc(%ebp)
  802349:	ff 75 f0             	pushl  -0x10(%ebp)
  80234c:	ff 75 0c             	pushl  0xc(%ebp)
  80234f:	ff 75 08             	pushl  0x8(%ebp)
  802352:	e8 00 fb ff ff       	call   801e57 <printnum>
  802357:	83 c4 20             	add    $0x20,%esp
			break;
  80235a:	eb 46                	jmp    8023a2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80235c:	83 ec 08             	sub    $0x8,%esp
  80235f:	ff 75 0c             	pushl  0xc(%ebp)
  802362:	53                   	push   %ebx
  802363:	8b 45 08             	mov    0x8(%ebp),%eax
  802366:	ff d0                	call   *%eax
  802368:	83 c4 10             	add    $0x10,%esp
			break;
  80236b:	eb 35                	jmp    8023a2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80236d:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802374:	eb 2c                	jmp    8023a2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802376:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80237d:	eb 23                	jmp    8023a2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80237f:	83 ec 08             	sub    $0x8,%esp
  802382:	ff 75 0c             	pushl  0xc(%ebp)
  802385:	6a 25                	push   $0x25
  802387:	8b 45 08             	mov    0x8(%ebp),%eax
  80238a:	ff d0                	call   *%eax
  80238c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80238f:	ff 4d 10             	decl   0x10(%ebp)
  802392:	eb 03                	jmp    802397 <vprintfmt+0x3c3>
  802394:	ff 4d 10             	decl   0x10(%ebp)
  802397:	8b 45 10             	mov    0x10(%ebp),%eax
  80239a:	48                   	dec    %eax
  80239b:	8a 00                	mov    (%eax),%al
  80239d:	3c 25                	cmp    $0x25,%al
  80239f:	75 f3                	jne    802394 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8023a1:	90                   	nop
		}
	}
  8023a2:	e9 35 fc ff ff       	jmp    801fdc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023a7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023a8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023ab:	5b                   	pop    %ebx
  8023ac:	5e                   	pop    %esi
  8023ad:	5d                   	pop    %ebp
  8023ae:	c3                   	ret    

008023af <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023af:	55                   	push   %ebp
  8023b0:	89 e5                	mov    %esp,%ebp
  8023b2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023b5:	8d 45 10             	lea    0x10(%ebp),%eax
  8023b8:	83 c0 04             	add    $0x4,%eax
  8023bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023be:	8b 45 10             	mov    0x10(%ebp),%eax
  8023c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8023c4:	50                   	push   %eax
  8023c5:	ff 75 0c             	pushl  0xc(%ebp)
  8023c8:	ff 75 08             	pushl  0x8(%ebp)
  8023cb:	e8 04 fc ff ff       	call   801fd4 <vprintfmt>
  8023d0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023d3:	90                   	nop
  8023d4:	c9                   	leave  
  8023d5:	c3                   	ret    

008023d6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023d6:	55                   	push   %ebp
  8023d7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023dc:	8b 40 08             	mov    0x8(%eax),%eax
  8023df:	8d 50 01             	lea    0x1(%eax),%edx
  8023e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023e5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8023e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023eb:	8b 10                	mov    (%eax),%edx
  8023ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f0:	8b 40 04             	mov    0x4(%eax),%eax
  8023f3:	39 c2                	cmp    %eax,%edx
  8023f5:	73 12                	jae    802409 <sprintputch+0x33>
		*b->buf++ = ch;
  8023f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023fa:	8b 00                	mov    (%eax),%eax
  8023fc:	8d 48 01             	lea    0x1(%eax),%ecx
  8023ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802402:	89 0a                	mov    %ecx,(%edx)
  802404:	8b 55 08             	mov    0x8(%ebp),%edx
  802407:	88 10                	mov    %dl,(%eax)
}
  802409:	90                   	nop
  80240a:	5d                   	pop    %ebp
  80240b:	c3                   	ret    

0080240c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
  80240f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802412:	8b 45 08             	mov    0x8(%ebp),%eax
  802415:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802418:	8b 45 0c             	mov    0xc(%ebp),%eax
  80241b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	01 d0                	add    %edx,%eax
  802423:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802426:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80242d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802431:	74 06                	je     802439 <vsnprintf+0x2d>
  802433:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802437:	7f 07                	jg     802440 <vsnprintf+0x34>
		return -E_INVAL;
  802439:	b8 03 00 00 00       	mov    $0x3,%eax
  80243e:	eb 20                	jmp    802460 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802440:	ff 75 14             	pushl  0x14(%ebp)
  802443:	ff 75 10             	pushl  0x10(%ebp)
  802446:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802449:	50                   	push   %eax
  80244a:	68 d6 23 80 00       	push   $0x8023d6
  80244f:	e8 80 fb ff ff       	call   801fd4 <vprintfmt>
  802454:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802457:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80245a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80245d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802460:	c9                   	leave  
  802461:	c3                   	ret    

00802462 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802462:	55                   	push   %ebp
  802463:	89 e5                	mov    %esp,%ebp
  802465:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802468:	8d 45 10             	lea    0x10(%ebp),%eax
  80246b:	83 c0 04             	add    $0x4,%eax
  80246e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802471:	8b 45 10             	mov    0x10(%ebp),%eax
  802474:	ff 75 f4             	pushl  -0xc(%ebp)
  802477:	50                   	push   %eax
  802478:	ff 75 0c             	pushl  0xc(%ebp)
  80247b:	ff 75 08             	pushl  0x8(%ebp)
  80247e:	e8 89 ff ff ff       	call   80240c <vsnprintf>
  802483:	83 c4 10             	add    $0x10,%esp
  802486:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802489:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80248c:	c9                   	leave  
  80248d:	c3                   	ret    

0080248e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80248e:	55                   	push   %ebp
  80248f:	89 e5                	mov    %esp,%ebp
  802491:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802494:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80249b:	eb 06                	jmp    8024a3 <strlen+0x15>
		n++;
  80249d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8024a0:	ff 45 08             	incl   0x8(%ebp)
  8024a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a6:	8a 00                	mov    (%eax),%al
  8024a8:	84 c0                	test   %al,%al
  8024aa:	75 f1                	jne    80249d <strlen+0xf>
		n++;
	return n;
  8024ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024af:	c9                   	leave  
  8024b0:	c3                   	ret    

008024b1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024b1:	55                   	push   %ebp
  8024b2:	89 e5                	mov    %esp,%ebp
  8024b4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024b7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024be:	eb 09                	jmp    8024c9 <strnlen+0x18>
		n++;
  8024c0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024c3:	ff 45 08             	incl   0x8(%ebp)
  8024c6:	ff 4d 0c             	decl   0xc(%ebp)
  8024c9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024cd:	74 09                	je     8024d8 <strnlen+0x27>
  8024cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d2:	8a 00                	mov    (%eax),%al
  8024d4:	84 c0                	test   %al,%al
  8024d6:	75 e8                	jne    8024c0 <strnlen+0xf>
		n++;
	return n;
  8024d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024db:	c9                   	leave  
  8024dc:	c3                   	ret    

008024dd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024dd:	55                   	push   %ebp
  8024de:	89 e5                	mov    %esp,%ebp
  8024e0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8024e9:	90                   	nop
  8024ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ed:	8d 50 01             	lea    0x1(%eax),%edx
  8024f0:	89 55 08             	mov    %edx,0x8(%ebp)
  8024f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8024f9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8024fc:	8a 12                	mov    (%edx),%dl
  8024fe:	88 10                	mov    %dl,(%eax)
  802500:	8a 00                	mov    (%eax),%al
  802502:	84 c0                	test   %al,%al
  802504:	75 e4                	jne    8024ea <strcpy+0xd>
		/* do nothing */;
	return ret;
  802506:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802509:	c9                   	leave  
  80250a:	c3                   	ret    

0080250b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80250b:	55                   	push   %ebp
  80250c:	89 e5                	mov    %esp,%ebp
  80250e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802511:	8b 45 08             	mov    0x8(%ebp),%eax
  802514:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802517:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80251e:	eb 1f                	jmp    80253f <strncpy+0x34>
		*dst++ = *src;
  802520:	8b 45 08             	mov    0x8(%ebp),%eax
  802523:	8d 50 01             	lea    0x1(%eax),%edx
  802526:	89 55 08             	mov    %edx,0x8(%ebp)
  802529:	8b 55 0c             	mov    0xc(%ebp),%edx
  80252c:	8a 12                	mov    (%edx),%dl
  80252e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802530:	8b 45 0c             	mov    0xc(%ebp),%eax
  802533:	8a 00                	mov    (%eax),%al
  802535:	84 c0                	test   %al,%al
  802537:	74 03                	je     80253c <strncpy+0x31>
			src++;
  802539:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80253c:	ff 45 fc             	incl   -0x4(%ebp)
  80253f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802542:	3b 45 10             	cmp    0x10(%ebp),%eax
  802545:	72 d9                	jb     802520 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802547:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80254a:	c9                   	leave  
  80254b:	c3                   	ret    

0080254c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80254c:	55                   	push   %ebp
  80254d:	89 e5                	mov    %esp,%ebp
  80254f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802552:	8b 45 08             	mov    0x8(%ebp),%eax
  802555:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802558:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80255c:	74 30                	je     80258e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80255e:	eb 16                	jmp    802576 <strlcpy+0x2a>
			*dst++ = *src++;
  802560:	8b 45 08             	mov    0x8(%ebp),%eax
  802563:	8d 50 01             	lea    0x1(%eax),%edx
  802566:	89 55 08             	mov    %edx,0x8(%ebp)
  802569:	8b 55 0c             	mov    0xc(%ebp),%edx
  80256c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80256f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802572:	8a 12                	mov    (%edx),%dl
  802574:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802576:	ff 4d 10             	decl   0x10(%ebp)
  802579:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80257d:	74 09                	je     802588 <strlcpy+0x3c>
  80257f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802582:	8a 00                	mov    (%eax),%al
  802584:	84 c0                	test   %al,%al
  802586:	75 d8                	jne    802560 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802588:	8b 45 08             	mov    0x8(%ebp),%eax
  80258b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80258e:	8b 55 08             	mov    0x8(%ebp),%edx
  802591:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802594:	29 c2                	sub    %eax,%edx
  802596:	89 d0                	mov    %edx,%eax
}
  802598:	c9                   	leave  
  802599:	c3                   	ret    

0080259a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80259a:	55                   	push   %ebp
  80259b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80259d:	eb 06                	jmp    8025a5 <strcmp+0xb>
		p++, q++;
  80259f:	ff 45 08             	incl   0x8(%ebp)
  8025a2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a8:	8a 00                	mov    (%eax),%al
  8025aa:	84 c0                	test   %al,%al
  8025ac:	74 0e                	je     8025bc <strcmp+0x22>
  8025ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b1:	8a 10                	mov    (%eax),%dl
  8025b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025b6:	8a 00                	mov    (%eax),%al
  8025b8:	38 c2                	cmp    %al,%dl
  8025ba:	74 e3                	je     80259f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bf:	8a 00                	mov    (%eax),%al
  8025c1:	0f b6 d0             	movzbl %al,%edx
  8025c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025c7:	8a 00                	mov    (%eax),%al
  8025c9:	0f b6 c0             	movzbl %al,%eax
  8025cc:	29 c2                	sub    %eax,%edx
  8025ce:	89 d0                	mov    %edx,%eax
}
  8025d0:	5d                   	pop    %ebp
  8025d1:	c3                   	ret    

008025d2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025d2:	55                   	push   %ebp
  8025d3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025d5:	eb 09                	jmp    8025e0 <strncmp+0xe>
		n--, p++, q++;
  8025d7:	ff 4d 10             	decl   0x10(%ebp)
  8025da:	ff 45 08             	incl   0x8(%ebp)
  8025dd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025e4:	74 17                	je     8025fd <strncmp+0x2b>
  8025e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e9:	8a 00                	mov    (%eax),%al
  8025eb:	84 c0                	test   %al,%al
  8025ed:	74 0e                	je     8025fd <strncmp+0x2b>
  8025ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f2:	8a 10                	mov    (%eax),%dl
  8025f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f7:	8a 00                	mov    (%eax),%al
  8025f9:	38 c2                	cmp    %al,%dl
  8025fb:	74 da                	je     8025d7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8025fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802601:	75 07                	jne    80260a <strncmp+0x38>
		return 0;
  802603:	b8 00 00 00 00       	mov    $0x0,%eax
  802608:	eb 14                	jmp    80261e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80260a:	8b 45 08             	mov    0x8(%ebp),%eax
  80260d:	8a 00                	mov    (%eax),%al
  80260f:	0f b6 d0             	movzbl %al,%edx
  802612:	8b 45 0c             	mov    0xc(%ebp),%eax
  802615:	8a 00                	mov    (%eax),%al
  802617:	0f b6 c0             	movzbl %al,%eax
  80261a:	29 c2                	sub    %eax,%edx
  80261c:	89 d0                	mov    %edx,%eax
}
  80261e:	5d                   	pop    %ebp
  80261f:	c3                   	ret    

00802620 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802620:	55                   	push   %ebp
  802621:	89 e5                	mov    %esp,%ebp
  802623:	83 ec 04             	sub    $0x4,%esp
  802626:	8b 45 0c             	mov    0xc(%ebp),%eax
  802629:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80262c:	eb 12                	jmp    802640 <strchr+0x20>
		if (*s == c)
  80262e:	8b 45 08             	mov    0x8(%ebp),%eax
  802631:	8a 00                	mov    (%eax),%al
  802633:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802636:	75 05                	jne    80263d <strchr+0x1d>
			return (char *) s;
  802638:	8b 45 08             	mov    0x8(%ebp),%eax
  80263b:	eb 11                	jmp    80264e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80263d:	ff 45 08             	incl   0x8(%ebp)
  802640:	8b 45 08             	mov    0x8(%ebp),%eax
  802643:	8a 00                	mov    (%eax),%al
  802645:	84 c0                	test   %al,%al
  802647:	75 e5                	jne    80262e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802649:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80264e:	c9                   	leave  
  80264f:	c3                   	ret    

00802650 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802650:	55                   	push   %ebp
  802651:	89 e5                	mov    %esp,%ebp
  802653:	83 ec 04             	sub    $0x4,%esp
  802656:	8b 45 0c             	mov    0xc(%ebp),%eax
  802659:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80265c:	eb 0d                	jmp    80266b <strfind+0x1b>
		if (*s == c)
  80265e:	8b 45 08             	mov    0x8(%ebp),%eax
  802661:	8a 00                	mov    (%eax),%al
  802663:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802666:	74 0e                	je     802676 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802668:	ff 45 08             	incl   0x8(%ebp)
  80266b:	8b 45 08             	mov    0x8(%ebp),%eax
  80266e:	8a 00                	mov    (%eax),%al
  802670:	84 c0                	test   %al,%al
  802672:	75 ea                	jne    80265e <strfind+0xe>
  802674:	eb 01                	jmp    802677 <strfind+0x27>
		if (*s == c)
			break;
  802676:	90                   	nop
	return (char *) s;
  802677:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80267a:	c9                   	leave  
  80267b:	c3                   	ret    

0080267c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
  80267f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802682:	8b 45 08             	mov    0x8(%ebp),%eax
  802685:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802688:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80268c:	76 63                	jbe    8026f1 <memset+0x75>
		uint64 data_block = c;
  80268e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802691:	99                   	cltd   
  802692:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802695:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802698:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80269b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80269e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8026a2:	c1 e0 08             	shl    $0x8,%eax
  8026a5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026a8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026b1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026b5:	c1 e0 10             	shl    $0x10,%eax
  8026b8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026bb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026c4:	89 c2                	mov    %eax,%edx
  8026c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8026cb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026ce:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026d1:	eb 18                	jmp    8026eb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026d6:	8d 41 08             	lea    0x8(%ecx),%eax
  8026d9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026e2:	89 01                	mov    %eax,(%ecx)
  8026e4:	89 51 04             	mov    %edx,0x4(%ecx)
  8026e7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8026eb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026ef:	77 e2                	ja     8026d3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8026f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026f5:	74 23                	je     80271a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8026f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8026fd:	eb 0e                	jmp    80270d <memset+0x91>
			*p8++ = (uint8)c;
  8026ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802702:	8d 50 01             	lea    0x1(%eax),%edx
  802705:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802708:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80270d:	8b 45 10             	mov    0x10(%ebp),%eax
  802710:	8d 50 ff             	lea    -0x1(%eax),%edx
  802713:	89 55 10             	mov    %edx,0x10(%ebp)
  802716:	85 c0                	test   %eax,%eax
  802718:	75 e5                	jne    8026ff <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80271a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80271d:	c9                   	leave  
  80271e:	c3                   	ret    

0080271f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80271f:	55                   	push   %ebp
  802720:	89 e5                	mov    %esp,%ebp
  802722:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802725:	8b 45 0c             	mov    0xc(%ebp),%eax
  802728:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80272b:	8b 45 08             	mov    0x8(%ebp),%eax
  80272e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802731:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802735:	76 24                	jbe    80275b <memcpy+0x3c>
		while(n >= 8){
  802737:	eb 1c                	jmp    802755 <memcpy+0x36>
			*d64 = *s64;
  802739:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80273c:	8b 50 04             	mov    0x4(%eax),%edx
  80273f:	8b 00                	mov    (%eax),%eax
  802741:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802744:	89 01                	mov    %eax,(%ecx)
  802746:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802749:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80274d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802751:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802755:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802759:	77 de                	ja     802739 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80275b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80275f:	74 31                	je     802792 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802761:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802764:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802767:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80276a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80276d:	eb 16                	jmp    802785 <memcpy+0x66>
			*d8++ = *s8++;
  80276f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802772:	8d 50 01             	lea    0x1(%eax),%edx
  802775:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802778:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80277b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80277e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802781:	8a 12                	mov    (%edx),%dl
  802783:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802785:	8b 45 10             	mov    0x10(%ebp),%eax
  802788:	8d 50 ff             	lea    -0x1(%eax),%edx
  80278b:	89 55 10             	mov    %edx,0x10(%ebp)
  80278e:	85 c0                	test   %eax,%eax
  802790:	75 dd                	jne    80276f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802792:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802795:	c9                   	leave  
  802796:	c3                   	ret    

00802797 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802797:	55                   	push   %ebp
  802798:	89 e5                	mov    %esp,%ebp
  80279a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80279d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8027a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ac:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027af:	73 50                	jae    802801 <memmove+0x6a>
  8027b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8027b7:	01 d0                	add    %edx,%eax
  8027b9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027bc:	76 43                	jbe    802801 <memmove+0x6a>
		s += n;
  8027be:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8027c7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027ca:	eb 10                	jmp    8027dc <memmove+0x45>
			*--d = *--s;
  8027cc:	ff 4d f8             	decl   -0x8(%ebp)
  8027cf:	ff 4d fc             	decl   -0x4(%ebp)
  8027d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d5:	8a 10                	mov    (%eax),%dl
  8027d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027da:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8027df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8027e5:	85 c0                	test   %eax,%eax
  8027e7:	75 e3                	jne    8027cc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8027e9:	eb 23                	jmp    80280e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8027eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027ee:	8d 50 01             	lea    0x1(%eax),%edx
  8027f1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027f4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027fa:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8027fd:	8a 12                	mov    (%edx),%dl
  8027ff:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802801:	8b 45 10             	mov    0x10(%ebp),%eax
  802804:	8d 50 ff             	lea    -0x1(%eax),%edx
  802807:	89 55 10             	mov    %edx,0x10(%ebp)
  80280a:	85 c0                	test   %eax,%eax
  80280c:	75 dd                	jne    8027eb <memmove+0x54>
			*d++ = *s++;

	return dst;
  80280e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802811:	c9                   	leave  
  802812:	c3                   	ret    

00802813 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802813:	55                   	push   %ebp
  802814:	89 e5                	mov    %esp,%ebp
  802816:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802819:	8b 45 08             	mov    0x8(%ebp),%eax
  80281c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80281f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802822:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802825:	eb 2a                	jmp    802851 <memcmp+0x3e>
		if (*s1 != *s2)
  802827:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80282a:	8a 10                	mov    (%eax),%dl
  80282c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80282f:	8a 00                	mov    (%eax),%al
  802831:	38 c2                	cmp    %al,%dl
  802833:	74 16                	je     80284b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802835:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802838:	8a 00                	mov    (%eax),%al
  80283a:	0f b6 d0             	movzbl %al,%edx
  80283d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802840:	8a 00                	mov    (%eax),%al
  802842:	0f b6 c0             	movzbl %al,%eax
  802845:	29 c2                	sub    %eax,%edx
  802847:	89 d0                	mov    %edx,%eax
  802849:	eb 18                	jmp    802863 <memcmp+0x50>
		s1++, s2++;
  80284b:	ff 45 fc             	incl   -0x4(%ebp)
  80284e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802851:	8b 45 10             	mov    0x10(%ebp),%eax
  802854:	8d 50 ff             	lea    -0x1(%eax),%edx
  802857:	89 55 10             	mov    %edx,0x10(%ebp)
  80285a:	85 c0                	test   %eax,%eax
  80285c:	75 c9                	jne    802827 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80285e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802863:	c9                   	leave  
  802864:	c3                   	ret    

00802865 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802865:	55                   	push   %ebp
  802866:	89 e5                	mov    %esp,%ebp
  802868:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80286b:	8b 55 08             	mov    0x8(%ebp),%edx
  80286e:	8b 45 10             	mov    0x10(%ebp),%eax
  802871:	01 d0                	add    %edx,%eax
  802873:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802876:	eb 15                	jmp    80288d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802878:	8b 45 08             	mov    0x8(%ebp),%eax
  80287b:	8a 00                	mov    (%eax),%al
  80287d:	0f b6 d0             	movzbl %al,%edx
  802880:	8b 45 0c             	mov    0xc(%ebp),%eax
  802883:	0f b6 c0             	movzbl %al,%eax
  802886:	39 c2                	cmp    %eax,%edx
  802888:	74 0d                	je     802897 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80288a:	ff 45 08             	incl   0x8(%ebp)
  80288d:	8b 45 08             	mov    0x8(%ebp),%eax
  802890:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802893:	72 e3                	jb     802878 <memfind+0x13>
  802895:	eb 01                	jmp    802898 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802897:	90                   	nop
	return (void *) s;
  802898:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80289b:	c9                   	leave  
  80289c:	c3                   	ret    

0080289d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80289d:	55                   	push   %ebp
  80289e:	89 e5                	mov    %esp,%ebp
  8028a0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8028a3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028aa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028b1:	eb 03                	jmp    8028b6 <strtol+0x19>
		s++;
  8028b3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b9:	8a 00                	mov    (%eax),%al
  8028bb:	3c 20                	cmp    $0x20,%al
  8028bd:	74 f4                	je     8028b3 <strtol+0x16>
  8028bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c2:	8a 00                	mov    (%eax),%al
  8028c4:	3c 09                	cmp    $0x9,%al
  8028c6:	74 eb                	je     8028b3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cb:	8a 00                	mov    (%eax),%al
  8028cd:	3c 2b                	cmp    $0x2b,%al
  8028cf:	75 05                	jne    8028d6 <strtol+0x39>
		s++;
  8028d1:	ff 45 08             	incl   0x8(%ebp)
  8028d4:	eb 13                	jmp    8028e9 <strtol+0x4c>
	else if (*s == '-')
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	8a 00                	mov    (%eax),%al
  8028db:	3c 2d                	cmp    $0x2d,%al
  8028dd:	75 0a                	jne    8028e9 <strtol+0x4c>
		s++, neg = 1;
  8028df:	ff 45 08             	incl   0x8(%ebp)
  8028e2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8028e9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028ed:	74 06                	je     8028f5 <strtol+0x58>
  8028ef:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8028f3:	75 20                	jne    802915 <strtol+0x78>
  8028f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f8:	8a 00                	mov    (%eax),%al
  8028fa:	3c 30                	cmp    $0x30,%al
  8028fc:	75 17                	jne    802915 <strtol+0x78>
  8028fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802901:	40                   	inc    %eax
  802902:	8a 00                	mov    (%eax),%al
  802904:	3c 78                	cmp    $0x78,%al
  802906:	75 0d                	jne    802915 <strtol+0x78>
		s += 2, base = 16;
  802908:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80290c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802913:	eb 28                	jmp    80293d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802915:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802919:	75 15                	jne    802930 <strtol+0x93>
  80291b:	8b 45 08             	mov    0x8(%ebp),%eax
  80291e:	8a 00                	mov    (%eax),%al
  802920:	3c 30                	cmp    $0x30,%al
  802922:	75 0c                	jne    802930 <strtol+0x93>
		s++, base = 8;
  802924:	ff 45 08             	incl   0x8(%ebp)
  802927:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80292e:	eb 0d                	jmp    80293d <strtol+0xa0>
	else if (base == 0)
  802930:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802934:	75 07                	jne    80293d <strtol+0xa0>
		base = 10;
  802936:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80293d:	8b 45 08             	mov    0x8(%ebp),%eax
  802940:	8a 00                	mov    (%eax),%al
  802942:	3c 2f                	cmp    $0x2f,%al
  802944:	7e 19                	jle    80295f <strtol+0xc2>
  802946:	8b 45 08             	mov    0x8(%ebp),%eax
  802949:	8a 00                	mov    (%eax),%al
  80294b:	3c 39                	cmp    $0x39,%al
  80294d:	7f 10                	jg     80295f <strtol+0xc2>
			dig = *s - '0';
  80294f:	8b 45 08             	mov    0x8(%ebp),%eax
  802952:	8a 00                	mov    (%eax),%al
  802954:	0f be c0             	movsbl %al,%eax
  802957:	83 e8 30             	sub    $0x30,%eax
  80295a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80295d:	eb 42                	jmp    8029a1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80295f:	8b 45 08             	mov    0x8(%ebp),%eax
  802962:	8a 00                	mov    (%eax),%al
  802964:	3c 60                	cmp    $0x60,%al
  802966:	7e 19                	jle    802981 <strtol+0xe4>
  802968:	8b 45 08             	mov    0x8(%ebp),%eax
  80296b:	8a 00                	mov    (%eax),%al
  80296d:	3c 7a                	cmp    $0x7a,%al
  80296f:	7f 10                	jg     802981 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802971:	8b 45 08             	mov    0x8(%ebp),%eax
  802974:	8a 00                	mov    (%eax),%al
  802976:	0f be c0             	movsbl %al,%eax
  802979:	83 e8 57             	sub    $0x57,%eax
  80297c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80297f:	eb 20                	jmp    8029a1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802981:	8b 45 08             	mov    0x8(%ebp),%eax
  802984:	8a 00                	mov    (%eax),%al
  802986:	3c 40                	cmp    $0x40,%al
  802988:	7e 39                	jle    8029c3 <strtol+0x126>
  80298a:	8b 45 08             	mov    0x8(%ebp),%eax
  80298d:	8a 00                	mov    (%eax),%al
  80298f:	3c 5a                	cmp    $0x5a,%al
  802991:	7f 30                	jg     8029c3 <strtol+0x126>
			dig = *s - 'A' + 10;
  802993:	8b 45 08             	mov    0x8(%ebp),%eax
  802996:	8a 00                	mov    (%eax),%al
  802998:	0f be c0             	movsbl %al,%eax
  80299b:	83 e8 37             	sub    $0x37,%eax
  80299e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8029a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029a7:	7d 19                	jge    8029c2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029a9:	ff 45 08             	incl   0x8(%ebp)
  8029ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029af:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029b3:	89 c2                	mov    %eax,%edx
  8029b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b8:	01 d0                	add    %edx,%eax
  8029ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029bd:	e9 7b ff ff ff       	jmp    80293d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029c2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029c3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029c7:	74 08                	je     8029d1 <strtol+0x134>
		*endptr = (char *) s;
  8029c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8029cf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029d1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029d5:	74 07                	je     8029de <strtol+0x141>
  8029d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029da:	f7 d8                	neg    %eax
  8029dc:	eb 03                	jmp    8029e1 <strtol+0x144>
  8029de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029e1:	c9                   	leave  
  8029e2:	c3                   	ret    

008029e3 <ltostr>:

void
ltostr(long value, char *str)
{
  8029e3:	55                   	push   %ebp
  8029e4:	89 e5                	mov    %esp,%ebp
  8029e6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8029e9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8029f0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8029f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029fb:	79 13                	jns    802a10 <ltostr+0x2d>
	{
		neg = 1;
  8029fd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a04:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a07:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a0a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a0d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a10:	8b 45 08             	mov    0x8(%ebp),%eax
  802a13:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a18:	99                   	cltd   
  802a19:	f7 f9                	idiv   %ecx
  802a1b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a1e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a21:	8d 50 01             	lea    0x1(%eax),%edx
  802a24:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a27:	89 c2                	mov    %eax,%edx
  802a29:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a2c:	01 d0                	add    %edx,%eax
  802a2e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a31:	83 c2 30             	add    $0x30,%edx
  802a34:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a36:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a39:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a3e:	f7 e9                	imul   %ecx
  802a40:	c1 fa 02             	sar    $0x2,%edx
  802a43:	89 c8                	mov    %ecx,%eax
  802a45:	c1 f8 1f             	sar    $0x1f,%eax
  802a48:	29 c2                	sub    %eax,%edx
  802a4a:	89 d0                	mov    %edx,%eax
  802a4c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a4f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a53:	75 bb                	jne    802a10 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a55:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a5c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a5f:	48                   	dec    %eax
  802a60:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a63:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a67:	74 3d                	je     802aa6 <ltostr+0xc3>
		start = 1 ;
  802a69:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a70:	eb 34                	jmp    802aa6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a72:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a75:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a78:	01 d0                	add    %edx,%eax
  802a7a:	8a 00                	mov    (%eax),%al
  802a7c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a7f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a85:	01 c2                	add    %eax,%edx
  802a87:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802a8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a8d:	01 c8                	add    %ecx,%eax
  802a8f:	8a 00                	mov    (%eax),%al
  802a91:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802a93:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a96:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a99:	01 c2                	add    %eax,%edx
  802a9b:	8a 45 eb             	mov    -0x15(%ebp),%al
  802a9e:	88 02                	mov    %al,(%edx)
		start++ ;
  802aa0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802aa3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802aa6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802aac:	7c c4                	jl     802a72 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802aae:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab4:	01 d0                	add    %edx,%eax
  802ab6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ab9:	90                   	nop
  802aba:	c9                   	leave  
  802abb:	c3                   	ret    

00802abc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802abc:	55                   	push   %ebp
  802abd:	89 e5                	mov    %esp,%ebp
  802abf:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ac2:	ff 75 08             	pushl  0x8(%ebp)
  802ac5:	e8 c4 f9 ff ff       	call   80248e <strlen>
  802aca:	83 c4 04             	add    $0x4,%esp
  802acd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ad0:	ff 75 0c             	pushl  0xc(%ebp)
  802ad3:	e8 b6 f9 ff ff       	call   80248e <strlen>
  802ad8:	83 c4 04             	add    $0x4,%esp
  802adb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802ade:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802ae5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802aec:	eb 17                	jmp    802b05 <strcconcat+0x49>
		final[s] = str1[s] ;
  802aee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802af1:	8b 45 10             	mov    0x10(%ebp),%eax
  802af4:	01 c2                	add    %eax,%edx
  802af6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802af9:	8b 45 08             	mov    0x8(%ebp),%eax
  802afc:	01 c8                	add    %ecx,%eax
  802afe:	8a 00                	mov    (%eax),%al
  802b00:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802b02:	ff 45 fc             	incl   -0x4(%ebp)
  802b05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b08:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b0b:	7c e1                	jl     802aee <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b0d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b14:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b1b:	eb 1f                	jmp    802b3c <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b20:	8d 50 01             	lea    0x1(%eax),%edx
  802b23:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b26:	89 c2                	mov    %eax,%edx
  802b28:	8b 45 10             	mov    0x10(%ebp),%eax
  802b2b:	01 c2                	add    %eax,%edx
  802b2d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b30:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b33:	01 c8                	add    %ecx,%eax
  802b35:	8a 00                	mov    (%eax),%al
  802b37:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b39:	ff 45 f8             	incl   -0x8(%ebp)
  802b3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b3f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b42:	7c d9                	jl     802b1d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b44:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b47:	8b 45 10             	mov    0x10(%ebp),%eax
  802b4a:	01 d0                	add    %edx,%eax
  802b4c:	c6 00 00             	movb   $0x0,(%eax)
}
  802b4f:	90                   	nop
  802b50:	c9                   	leave  
  802b51:	c3                   	ret    

00802b52 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b52:	55                   	push   %ebp
  802b53:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b55:	8b 45 14             	mov    0x14(%ebp),%eax
  802b58:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b5e:	8b 45 14             	mov    0x14(%ebp),%eax
  802b61:	8b 00                	mov    (%eax),%eax
  802b63:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b6a:	8b 45 10             	mov    0x10(%ebp),%eax
  802b6d:	01 d0                	add    %edx,%eax
  802b6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b75:	eb 0c                	jmp    802b83 <strsplit+0x31>
			*string++ = 0;
  802b77:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7a:	8d 50 01             	lea    0x1(%eax),%edx
  802b7d:	89 55 08             	mov    %edx,0x8(%ebp)
  802b80:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b83:	8b 45 08             	mov    0x8(%ebp),%eax
  802b86:	8a 00                	mov    (%eax),%al
  802b88:	84 c0                	test   %al,%al
  802b8a:	74 18                	je     802ba4 <strsplit+0x52>
  802b8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8f:	8a 00                	mov    (%eax),%al
  802b91:	0f be c0             	movsbl %al,%eax
  802b94:	50                   	push   %eax
  802b95:	ff 75 0c             	pushl  0xc(%ebp)
  802b98:	e8 83 fa ff ff       	call   802620 <strchr>
  802b9d:	83 c4 08             	add    $0x8,%esp
  802ba0:	85 c0                	test   %eax,%eax
  802ba2:	75 d3                	jne    802b77 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba7:	8a 00                	mov    (%eax),%al
  802ba9:	84 c0                	test   %al,%al
  802bab:	74 5a                	je     802c07 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802bad:	8b 45 14             	mov    0x14(%ebp),%eax
  802bb0:	8b 00                	mov    (%eax),%eax
  802bb2:	83 f8 0f             	cmp    $0xf,%eax
  802bb5:	75 07                	jne    802bbe <strsplit+0x6c>
		{
			return 0;
  802bb7:	b8 00 00 00 00       	mov    $0x0,%eax
  802bbc:	eb 66                	jmp    802c24 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bbe:	8b 45 14             	mov    0x14(%ebp),%eax
  802bc1:	8b 00                	mov    (%eax),%eax
  802bc3:	8d 48 01             	lea    0x1(%eax),%ecx
  802bc6:	8b 55 14             	mov    0x14(%ebp),%edx
  802bc9:	89 0a                	mov    %ecx,(%edx)
  802bcb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bd2:	8b 45 10             	mov    0x10(%ebp),%eax
  802bd5:	01 c2                	add    %eax,%edx
  802bd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802bda:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bdc:	eb 03                	jmp    802be1 <strsplit+0x8f>
			string++;
  802bde:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802be1:	8b 45 08             	mov    0x8(%ebp),%eax
  802be4:	8a 00                	mov    (%eax),%al
  802be6:	84 c0                	test   %al,%al
  802be8:	74 8b                	je     802b75 <strsplit+0x23>
  802bea:	8b 45 08             	mov    0x8(%ebp),%eax
  802bed:	8a 00                	mov    (%eax),%al
  802bef:	0f be c0             	movsbl %al,%eax
  802bf2:	50                   	push   %eax
  802bf3:	ff 75 0c             	pushl  0xc(%ebp)
  802bf6:	e8 25 fa ff ff       	call   802620 <strchr>
  802bfb:	83 c4 08             	add    $0x8,%esp
  802bfe:	85 c0                	test   %eax,%eax
  802c00:	74 dc                	je     802bde <strsplit+0x8c>
			string++;
	}
  802c02:	e9 6e ff ff ff       	jmp    802b75 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c07:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c08:	8b 45 14             	mov    0x14(%ebp),%eax
  802c0b:	8b 00                	mov    (%eax),%eax
  802c0d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c14:	8b 45 10             	mov    0x10(%ebp),%eax
  802c17:	01 d0                	add    %edx,%eax
  802c19:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c1f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c24:	c9                   	leave  
  802c25:	c3                   	ret    

00802c26 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c26:	55                   	push   %ebp
  802c27:	89 e5                	mov    %esp,%ebp
  802c29:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c32:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c39:	eb 4a                	jmp    802c85 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c41:	01 c2                	add    %eax,%edx
  802c43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c46:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c49:	01 c8                	add    %ecx,%eax
  802c4b:	8a 00                	mov    (%eax),%al
  802c4d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c4f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c55:	01 d0                	add    %edx,%eax
  802c57:	8a 00                	mov    (%eax),%al
  802c59:	3c 40                	cmp    $0x40,%al
  802c5b:	7e 25                	jle    802c82 <str2lower+0x5c>
  802c5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c60:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c63:	01 d0                	add    %edx,%eax
  802c65:	8a 00                	mov    (%eax),%al
  802c67:	3c 5a                	cmp    $0x5a,%al
  802c69:	7f 17                	jg     802c82 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c6b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c71:	01 d0                	add    %edx,%eax
  802c73:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c76:	8b 55 08             	mov    0x8(%ebp),%edx
  802c79:	01 ca                	add    %ecx,%edx
  802c7b:	8a 12                	mov    (%edx),%dl
  802c7d:	83 c2 20             	add    $0x20,%edx
  802c80:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c82:	ff 45 fc             	incl   -0x4(%ebp)
  802c85:	ff 75 0c             	pushl  0xc(%ebp)
  802c88:	e8 01 f8 ff ff       	call   80248e <strlen>
  802c8d:	83 c4 04             	add    $0x4,%esp
  802c90:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802c93:	7f a6                	jg     802c3b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802c95:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c98:	c9                   	leave  
  802c99:	c3                   	ret    

00802c9a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802c9a:	55                   	push   %ebp
  802c9b:	89 e5                	mov    %esp,%ebp
  802c9d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802ca0:	a1 10 60 80 00       	mov    0x806010,%eax
  802ca5:	85 c0                	test   %eax,%eax
  802ca7:	74 2d                	je     802cd6 <uheap_init+0x3c>
	{
		buddy_init();
  802ca9:	e8 38 0d 00 00       	call   8039e6 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802cae:	e8 e2 0b 00 00       	call   803895 <sys_get_uheap_strategy>
  802cb3:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802cb8:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802cbf:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cc2:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802cc9:	00 00 80 
		__firstTimeFlag = 0;
  802ccc:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802cd3:	00 00 00 
	}
}
  802cd6:	90                   	nop
  802cd7:	c9                   	leave  
  802cd8:	c3                   	ret    

00802cd9 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802cd9:	55                   	push   %ebp
  802cda:	89 e5                	mov    %esp,%ebp
  802cdc:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802ce5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ce8:	05 00 00 00 80       	add    $0x80000000,%eax
  802ced:	c1 e8 0c             	shr    $0xc,%eax
  802cf0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802cf3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cf6:	c9                   	leave  
  802cf7:	c3                   	ret    

00802cf8 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802cf8:	55                   	push   %ebp
  802cf9:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfe:	05 00 00 08 00       	add    $0x80000,%eax
  802d03:	c1 e0 0c             	shl    $0xc,%eax
}
  802d06:	5d                   	pop    %ebp
  802d07:	c3                   	ret    

00802d08 <uremgap>:

void uremgap(uint32 curgap)
{
  802d08:	55                   	push   %ebp
  802d09:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0e:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d15:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d1a:	74 1d                	je     802d39 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d26:	8b 55 08             	mov    0x8(%ebp),%edx
  802d29:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802d30:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802d37:	eb 0f                	jmp    802d48 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802d39:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3c:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d43:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802d48:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4b:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d52:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802d57:	74 1d                	je     802d76 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802d59:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5c:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802d63:	8b 55 08             	mov    0x8(%ebp),%edx
  802d66:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802d6d:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802d74:	eb 0f                	jmp    802d85 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802d76:	8b 45 08             	mov    0x8(%ebp),%eax
  802d79:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802d80:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802d85:	8b 45 08             	mov    0x8(%ebp),%eax
  802d88:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802d8f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802d93:	8b 45 08             	mov    0x8(%ebp),%eax
  802d96:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802d9d:	00 00 00 a0 
}
  802da1:	90                   	nop
  802da2:	5d                   	pop    %ebp
  802da3:	c3                   	ret    

00802da4 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802da4:	55                   	push   %ebp
  802da5:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802da7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802daa:	8b 55 08             	mov    0x8(%ebp),%edx
  802dad:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802db4:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802dbb:	75 1a                	jne    802dd7 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802dbd:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802dc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc6:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802dcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd0:	a3 08 60 80 00       	mov    %eax,0x806008
  802dd5:	eb 21                	jmp    802df8 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dda:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802de1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de4:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802deb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dee:	8b 55 0c             	mov    0xc(%ebp),%edx
  802df1:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802df8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dfb:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e02:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e07:	74 16                	je     802e1f <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802e09:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e0c:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e13:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e16:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802e1d:	eb 08                	jmp    802e27 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e22:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802e27:	90                   	nop
  802e28:	5d                   	pop    %ebp
  802e29:	c3                   	ret    

00802e2a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e2a:	55                   	push   %ebp
  802e2b:	89 e5                	mov    %esp,%ebp
  802e2d:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802e30:	83 ec 0c             	sub    $0xc,%esp
  802e33:	68 00 10 00 00       	push   $0x1000
  802e38:	e8 6a 00 00 00       	call   802ea7 <malloc>
  802e3d:	83 c4 10             	add    $0x10,%esp
  802e40:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802e43:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e47:	75 07                	jne    802e50 <create_buddy_space+0x26>
  802e49:	b8 00 00 00 00       	mov    $0x0,%eax
  802e4e:	eb 22                	jmp    802e72 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802e50:	83 ec 0c             	sub    $0xc,%esp
  802e53:	ff 75 f4             	pushl  -0xc(%ebp)
  802e56:	e8 7e fe ff ff       	call   802cd9 <ugetindex>
  802e5b:	83 c4 10             	add    $0x10,%esp
  802e5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802e61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e64:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802e6b:	01 00 00 00 
	return va;
  802e6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e72:	c9                   	leave  
  802e73:	c3                   	ret    

00802e74 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e74:	55                   	push   %ebp
  802e75:	89 e5                	mov    %esp,%ebp
  802e77:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802e7a:	ff 75 08             	pushl  0x8(%ebp)
  802e7d:	e8 57 fe ff ff       	call   802cd9 <ugetindex>
  802e82:	83 c4 04             	add    $0x4,%esp
  802e85:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802e88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8b:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  802e92:	00 00 00 00 
	free(va);
  802e96:	83 ec 0c             	sub    $0xc,%esp
  802e99:	ff 75 08             	pushl  0x8(%ebp)
  802e9c:	e8 4c 02 00 00       	call   8030ed <free>
  802ea1:	83 c4 10             	add    $0x10,%esp
}
  802ea4:	90                   	nop
  802ea5:	c9                   	leave  
  802ea6:	c3                   	ret    

00802ea7 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802ea7:	55                   	push   %ebp
  802ea8:	89 e5                	mov    %esp,%ebp
  802eaa:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802ead:	e8 e8 fd ff ff       	call   802c9a <uheap_init>
	if (size == 0) return NULL ;
  802eb2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802eb6:	75 0a                	jne    802ec2 <malloc+0x1b>
  802eb8:	b8 00 00 00 00       	mov    $0x0,%eax
  802ebd:	e9 29 02 00 00       	jmp    8030eb <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802ec2:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802ec9:	77 13                	ja     802ede <malloc+0x37>
  802ecb:	83 ec 0c             	sub    $0xc,%esp
  802ece:	ff 75 08             	pushl  0x8(%ebp)
  802ed1:	e8 ca 0b 00 00       	call   803aa0 <alloc_block>
  802ed6:	83 c4 10             	add    $0x10,%esp
  802ed9:	e9 0d 02 00 00       	jmp    8030eb <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802ede:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802ee5:	76 0a                	jbe    802ef1 <malloc+0x4a>
  802ee7:	b8 00 00 00 00       	mov    $0x0,%eax
  802eec:	e9 fa 01 00 00       	jmp    8030eb <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802ef1:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802ef8:	8b 55 08             	mov    0x8(%ebp),%edx
  802efb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802efe:	01 d0                	add    %edx,%eax
  802f00:	48                   	dec    %eax
  802f01:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f07:	ba 00 00 00 00       	mov    $0x0,%edx
  802f0c:	f7 75 ec             	divl   -0x14(%ebp)
  802f0f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f12:	29 d0                	sub    %edx,%eax
  802f14:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802f17:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f1e:	a1 08 60 80 00       	mov    0x806008,%eax
  802f23:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f26:	eb 4b                	jmp    802f73 <malloc+0xcc>
	{
		if(usz[cur] == size){
  802f28:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f32:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f35:	75 08                	jne    802f3f <malloc+0x98>
			mx = cur;
  802f37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802f3d:	eb 3d                	jmp    802f7c <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802f3f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f46:	74 18                	je     802f60 <malloc+0xb9>
  802f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4b:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  802f52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f55:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f5c:	39 c2                	cmp    %eax,%edx
  802f5e:	73 06                	jae    802f66 <malloc+0xbf>
  802f60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f63:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802f66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f69:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f70:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f73:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802f7a:	75 ac                	jne    802f28 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802f7c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802f83:	0f 84 a3 00 00 00    	je     80302c <malloc+0x185>
  802f89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f8c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802f93:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f96:	0f 86 90 00 00 00    	jbe    80302c <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802f9c:	83 ec 0c             	sub    $0xc,%esp
  802f9f:	ff 75 f0             	pushl  -0x10(%ebp)
  802fa2:	e8 51 fd ff ff       	call   802cf8 <ugetaddr>
  802fa7:	83 c4 10             	add    $0x10,%esp
  802faa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802fad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb0:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802fb7:	2b 45 08             	sub    0x8(%ebp),%eax
  802fba:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc0:	c1 e8 0c             	shr    $0xc,%eax
  802fc3:	89 c2                	mov    %eax,%edx
  802fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc8:	01 d0                	add    %edx,%eax
  802fca:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802fcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd0:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802fd7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802fda:	83 ec 0c             	sub    $0xc,%esp
  802fdd:	ff 75 f0             	pushl  -0x10(%ebp)
  802fe0:	e8 23 fd ff ff       	call   802d08 <uremgap>
  802fe5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802fe8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802feb:	8b 55 08             	mov    0x8(%ebp),%edx
  802fee:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  802ff5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ff8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ffb:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803002:	83 ec 08             	sub    $0x8,%esp
  803005:	ff 75 dc             	pushl  -0x24(%ebp)
  803008:	ff 75 d8             	pushl  -0x28(%ebp)
  80300b:	e8 94 fd ff ff       	call   802da4 <uaddgap>
  803010:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803013:	83 ec 08             	sub    $0x8,%esp
  803016:	ff 75 08             	pushl  0x8(%ebp)
  803019:	ff 75 e4             	pushl  -0x1c(%ebp)
  80301c:	e8 a9 09 00 00       	call   8039ca <sys_allocate_user_mem>
  803021:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803024:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803027:	e9 bf 00 00 00       	jmp    8030eb <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80302c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803033:	74 51                	je     803086 <malloc+0x1df>
  803035:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803038:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80303f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803042:	75 42                	jne    803086 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803044:	83 ec 0c             	sub    $0xc,%esp
  803047:	ff 75 f0             	pushl  -0x10(%ebp)
  80304a:	e8 a9 fc ff ff       	call   802cf8 <ugetaddr>
  80304f:	83 c4 10             	add    $0x10,%esp
  803052:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803055:	83 ec 0c             	sub    $0xc,%esp
  803058:	ff 75 f0             	pushl  -0x10(%ebp)
  80305b:	e8 a8 fc ff ff       	call   802d08 <uremgap>
  803060:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803063:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803066:	8b 55 08             	mov    0x8(%ebp),%edx
  803069:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803070:	83 ec 08             	sub    $0x8,%esp
  803073:	ff 75 08             	pushl  0x8(%ebp)
  803076:	ff 75 d4             	pushl  -0x2c(%ebp)
  803079:	e8 4c 09 00 00       	call   8039ca <sys_allocate_user_mem>
  80307e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803081:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803084:	eb 65                	jmp    8030eb <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803086:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80308b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803090:	29 c2                	sub    %eax,%edx
  803092:	89 d0                	mov    %edx,%eax
  803094:	3b 45 08             	cmp    0x8(%ebp),%eax
  803097:	73 07                	jae    8030a0 <malloc+0x1f9>
  803099:	b8 00 00 00 00       	mov    $0x0,%eax
  80309e:	eb 4b                	jmp    8030eb <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8030a0:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8030a5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8030a8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030ab:	83 ec 0c             	sub    $0xc,%esp
  8030ae:	50                   	push   %eax
  8030af:	e8 25 fc ff ff       	call   802cd9 <ugetindex>
  8030b4:	83 c4 10             	add    $0x10,%esp
  8030b7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8030ba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8030c0:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8030c7:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8030cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d0:	01 d0                	add    %edx,%eax
  8030d2:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8030d7:	83 ec 08             	sub    $0x8,%esp
  8030da:	ff 75 08             	pushl  0x8(%ebp)
  8030dd:	ff 75 d0             	pushl  -0x30(%ebp)
  8030e0:	e8 e5 08 00 00       	call   8039ca <sys_allocate_user_mem>
  8030e5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8030eb:	c9                   	leave  
  8030ec:	c3                   	ret    

008030ed <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8030ed:	55                   	push   %ebp
  8030ee:	89 e5                	mov    %esp,%ebp
  8030f0:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8030f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8030f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030fc:	85 c0                	test   %eax,%eax
  8030fe:	0f 89 fd 01 00 00    	jns    803301 <free+0x214>
  803104:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803109:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80310c:	0f 83 ef 01 00 00    	jae    803301 <free+0x214>
  803112:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803116:	0f 84 e5 01 00 00    	je     803301 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80311c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80311f:	50                   	push   %eax
  803120:	e8 b4 fb ff ff       	call   802cd9 <ugetindex>
  803125:	83 c4 04             	add    $0x4,%esp
  803128:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80312b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80312e:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803135:	85 c0                	test   %eax,%eax
  803137:	74 13                	je     80314c <free+0x5f>
		free_block(virtual_address);
  803139:	83 ec 0c             	sub    $0xc,%esp
  80313c:	ff 75 08             	pushl  0x8(%ebp)
  80313f:	e8 12 0e 00 00       	call   803f56 <free_block>
  803144:	83 c4 10             	add    $0x10,%esp
		return;
  803147:	e9 b9 01 00 00       	jmp    803305 <free+0x218>
	}
	uint32 size = usz[index];
  80314c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80314f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803156:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803159:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80315c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80315f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803166:	a1 08 60 80 00       	mov    0x806008,%eax
  80316b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80316e:	eb 1b                	jmp    80318b <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803170:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803173:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803176:	73 1e                	jae    803196 <free+0xa9>
  803178:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80317e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803181:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803188:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80318b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803192:	75 dc                	jne    803170 <free+0x83>
  803194:	eb 01                	jmp    803197 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803196:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803197:	83 ec 08             	sub    $0x8,%esp
  80319a:	ff 75 e0             	pushl  -0x20(%ebp)
  80319d:	ff 75 f0             	pushl  -0x10(%ebp)
  8031a0:	e8 ff fb ff ff       	call   802da4 <uaddgap>
  8031a5:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8031a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ab:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031b2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8031b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b8:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8031bf:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8031c2:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8031c9:	74 55                	je     803220 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8031cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ce:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031d5:	c1 e8 0c             	shr    $0xc,%eax
  8031d8:	89 c2                	mov    %eax,%edx
  8031da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031dd:	01 d0                	add    %edx,%eax
  8031df:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031e2:	75 3c                	jne    803220 <free+0x133>
			usz[cur] += usz[nxt];
  8031e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e7:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8031ee:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031f1:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031f8:	01 c2                	add    %eax,%edx
  8031fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031fd:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803204:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803207:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80320e:	00 00 00 00 
			uremgap(nxt);
  803212:	83 ec 0c             	sub    $0xc,%esp
  803215:	ff 75 dc             	pushl  -0x24(%ebp)
  803218:	e8 eb fa ff ff       	call   802d08 <uremgap>
  80321d:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803220:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803227:	74 5b                	je     803284 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803229:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80322c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803233:	c1 e8 0c             	shr    $0xc,%eax
  803236:	89 c2                	mov    %eax,%edx
  803238:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80323b:	01 d0                	add    %edx,%eax
  80323d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803240:	75 42                	jne    803284 <free+0x197>
			usz[prv] += usz[cur];
  803242:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803245:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80324c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80324f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803256:	01 c2                	add    %eax,%edx
  803258:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80325b:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803262:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803265:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80326c:	00 00 00 00 
			uremgap(cur);
  803270:	83 ec 0c             	sub    $0xc,%esp
  803273:	ff 75 e0             	pushl  -0x20(%ebp)
  803276:	e8 8d fa ff ff       	call   802d08 <uremgap>
  80327b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80327e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803281:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803284:	83 ec 08             	sub    $0x8,%esp
  803287:	ff 75 e4             	pushl  -0x1c(%ebp)
  80328a:	ff 75 ec             	pushl  -0x14(%ebp)
  80328d:	e8 1c 07 00 00       	call   8039ae <sys_free_user_mem>
  803292:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803295:	eb 5c                	jmp    8032f3 <free+0x206>
		uint32 tmp = ULastGap;
  803297:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80329c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80329f:	83 ec 0c             	sub    $0xc,%esp
  8032a2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032a5:	e8 4e fa ff ff       	call   802cf8 <ugetaddr>
  8032aa:	83 c4 10             	add    $0x10,%esp
  8032ad:	89 c2                	mov    %eax,%edx
  8032af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b2:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032b9:	01 c2                	add    %eax,%edx
  8032bb:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8032c0:	39 c2                	cmp    %eax,%edx
  8032c2:	75 40                	jne    803304 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8032c4:	83 ec 0c             	sub    $0xc,%esp
  8032c7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032ca:	e8 29 fa ff ff       	call   802cf8 <ugetaddr>
  8032cf:	83 c4 10             	add    $0x10,%esp
  8032d2:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8032d7:	83 ec 0c             	sub    $0xc,%esp
  8032da:	ff 75 d4             	pushl  -0x2c(%ebp)
  8032dd:	e8 26 fa ff ff       	call   802d08 <uremgap>
  8032e2:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8032e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e8:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8032ef:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8032f3:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8032f8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032fd:	75 98                	jne    803297 <free+0x1aa>
  8032ff:	eb 04                	jmp    803305 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803301:	90                   	nop
  803302:	eb 01                	jmp    803305 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803304:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803305:	c9                   	leave  
  803306:	c3                   	ret    

00803307 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803307:	55                   	push   %ebp
  803308:	89 e5                	mov    %esp,%ebp
  80330a:	83 ec 38             	sub    $0x38,%esp
  80330d:	8b 45 10             	mov    0x10(%ebp),%eax
  803310:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803313:	e8 82 f9 ff ff       	call   802c9a <uheap_init>
	if (size == 0) return NULL ;
  803318:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80331c:	75 0a                	jne    803328 <smalloc+0x21>
  80331e:	b8 00 00 00 00       	mov    $0x0,%eax
  803323:	e9 87 00 00 00       	jmp    8033af <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803328:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80332f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803332:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803335:	01 d0                	add    %edx,%eax
  803337:	48                   	dec    %eax
  803338:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80333b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80333e:	ba 00 00 00 00       	mov    $0x0,%edx
  803343:	f7 75 f4             	divl   -0xc(%ebp)
  803346:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803349:	29 d0                	sub    %edx,%eax
  80334b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80334e:	83 ec 0c             	sub    $0xc,%esp
  803351:	ff 75 ec             	pushl  -0x14(%ebp)
  803354:	e8 4e fb ff ff       	call   802ea7 <malloc>
  803359:	83 c4 10             	add    $0x10,%esp
  80335c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80335f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803363:	75 07                	jne    80336c <smalloc+0x65>
  803365:	b8 00 00 00 00       	mov    $0x0,%eax
  80336a:	eb 43                	jmp    8033af <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80336c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803370:	ff 75 e8             	pushl  -0x18(%ebp)
  803373:	50                   	push   %eax
  803374:	ff 75 0c             	pushl  0xc(%ebp)
  803377:	ff 75 08             	pushl  0x8(%ebp)
  80337a:	e8 eb 02 00 00       	call   80366a <sys_create_shared_object>
  80337f:	83 c4 10             	add    $0x10,%esp
  803382:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803385:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803389:	74 0c                	je     803397 <smalloc+0x90>
  80338b:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80338f:	74 06                	je     803397 <smalloc+0x90>
  803391:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803395:	75 15                	jne    8033ac <smalloc+0xa5>
		free(va);
  803397:	83 ec 0c             	sub    $0xc,%esp
  80339a:	ff 75 e8             	pushl  -0x18(%ebp)
  80339d:	e8 4b fd ff ff       	call   8030ed <free>
  8033a2:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8033aa:	eb 03                	jmp    8033af <smalloc+0xa8>
	}
	return va;
  8033ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8033af:	c9                   	leave  
  8033b0:	c3                   	ret    

008033b1 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8033b1:	55                   	push   %ebp
  8033b2:	89 e5                	mov    %esp,%ebp
  8033b4:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033b7:	e8 de f8 ff ff       	call   802c9a <uheap_init>
	//==============================================================
	int size = 0;
  8033bc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8033c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c6:	83 ec 04             	sub    $0x4,%esp
  8033c9:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8033cc:	52                   	push   %edx
  8033cd:	ff 75 0c             	pushl  0xc(%ebp)
  8033d0:	50                   	push   %eax
  8033d1:	e8 be 02 00 00       	call   803694 <sys_get_share_info>
  8033d6:	83 c4 10             	add    $0x10,%esp
  8033d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8033dc:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8033e0:	75 07                	jne    8033e9 <sget+0x38>
  8033e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8033e7:	eb 6b                	jmp    803454 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8033e9:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8033f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033f3:	89 c2                	mov    %eax,%edx
  8033f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f8:	01 d0                	add    %edx,%eax
  8033fa:	48                   	dec    %eax
  8033fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8033fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803401:	ba 00 00 00 00       	mov    $0x0,%edx
  803406:	f7 75 f0             	divl   -0x10(%ebp)
  803409:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80340c:	29 d0                	sub    %edx,%eax
  80340e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803411:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803414:	83 ec 0c             	sub    $0xc,%esp
  803417:	50                   	push   %eax
  803418:	e8 8a fa ff ff       	call   802ea7 <malloc>
  80341d:	83 c4 10             	add    $0x10,%esp
  803420:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803423:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803427:	75 07                	jne    803430 <sget+0x7f>
  803429:	b8 00 00 00 00       	mov    $0x0,%eax
  80342e:	eb 24                	jmp    803454 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803430:	83 ec 08             	sub    $0x8,%esp
  803433:	ff 75 e8             	pushl  -0x18(%ebp)
  803436:	ff 75 f4             	pushl  -0xc(%ebp)
  803439:	e8 74 02 00 00       	call   8036b2 <sys_get_shared_object>
  80343e:	83 c4 10             	add    $0x10,%esp
  803441:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803444:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803448:	75 05                	jne    80344f <sget+0x9e>
  80344a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80344d:	eb 05                	jmp    803454 <sget+0xa3>
	else return NULL;
  80344f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803454:	c9                   	leave  
  803455:	c3                   	ret    

00803456 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803456:	55                   	push   %ebp
  803457:	89 e5                	mov    %esp,%ebp
  803459:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80345c:	83 ec 04             	sub    $0x4,%esp
  80345f:	68 e8 53 80 00       	push   $0x8053e8
  803464:	68 0b 01 00 00       	push   $0x10b
  803469:	68 0c 54 80 00       	push   $0x80540c
  80346e:	e8 74 e6 ff ff       	call   801ae7 <_panic>

00803473 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803473:	55                   	push   %ebp
  803474:	89 e5                	mov    %esp,%ebp
  803476:	57                   	push   %edi
  803477:	56                   	push   %esi
  803478:	53                   	push   %ebx
  803479:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80347c:	8b 45 08             	mov    0x8(%ebp),%eax
  80347f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803482:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803485:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803488:	8b 7d 18             	mov    0x18(%ebp),%edi
  80348b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80348e:	cd 30                	int    $0x30
  803490:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803493:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803496:	83 c4 10             	add    $0x10,%esp
  803499:	5b                   	pop    %ebx
  80349a:	5e                   	pop    %esi
  80349b:	5f                   	pop    %edi
  80349c:	5d                   	pop    %ebp
  80349d:	c3                   	ret    

0080349e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80349e:	55                   	push   %ebp
  80349f:	89 e5                	mov    %esp,%ebp
  8034a1:	83 ec 04             	sub    $0x4,%esp
  8034a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8034a7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8034aa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8034ad:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8034b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b4:	6a 00                	push   $0x0
  8034b6:	51                   	push   %ecx
  8034b7:	52                   	push   %edx
  8034b8:	ff 75 0c             	pushl  0xc(%ebp)
  8034bb:	50                   	push   %eax
  8034bc:	6a 00                	push   $0x0
  8034be:	e8 b0 ff ff ff       	call   803473 <syscall>
  8034c3:	83 c4 18             	add    $0x18,%esp
}
  8034c6:	90                   	nop
  8034c7:	c9                   	leave  
  8034c8:	c3                   	ret    

008034c9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8034c9:	55                   	push   %ebp
  8034ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8034cc:	6a 00                	push   $0x0
  8034ce:	6a 00                	push   $0x0
  8034d0:	6a 00                	push   $0x0
  8034d2:	6a 00                	push   $0x0
  8034d4:	6a 00                	push   $0x0
  8034d6:	6a 02                	push   $0x2
  8034d8:	e8 96 ff ff ff       	call   803473 <syscall>
  8034dd:	83 c4 18             	add    $0x18,%esp
}
  8034e0:	c9                   	leave  
  8034e1:	c3                   	ret    

008034e2 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8034e2:	55                   	push   %ebp
  8034e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8034e5:	6a 00                	push   $0x0
  8034e7:	6a 00                	push   $0x0
  8034e9:	6a 00                	push   $0x0
  8034eb:	6a 00                	push   $0x0
  8034ed:	6a 00                	push   $0x0
  8034ef:	6a 03                	push   $0x3
  8034f1:	e8 7d ff ff ff       	call   803473 <syscall>
  8034f6:	83 c4 18             	add    $0x18,%esp
}
  8034f9:	90                   	nop
  8034fa:	c9                   	leave  
  8034fb:	c3                   	ret    

008034fc <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8034fc:	55                   	push   %ebp
  8034fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8034ff:	6a 00                	push   $0x0
  803501:	6a 00                	push   $0x0
  803503:	6a 00                	push   $0x0
  803505:	6a 00                	push   $0x0
  803507:	6a 00                	push   $0x0
  803509:	6a 04                	push   $0x4
  80350b:	e8 63 ff ff ff       	call   803473 <syscall>
  803510:	83 c4 18             	add    $0x18,%esp
}
  803513:	90                   	nop
  803514:	c9                   	leave  
  803515:	c3                   	ret    

00803516 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803516:	55                   	push   %ebp
  803517:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803519:	8b 55 0c             	mov    0xc(%ebp),%edx
  80351c:	8b 45 08             	mov    0x8(%ebp),%eax
  80351f:	6a 00                	push   $0x0
  803521:	6a 00                	push   $0x0
  803523:	6a 00                	push   $0x0
  803525:	52                   	push   %edx
  803526:	50                   	push   %eax
  803527:	6a 08                	push   $0x8
  803529:	e8 45 ff ff ff       	call   803473 <syscall>
  80352e:	83 c4 18             	add    $0x18,%esp
}
  803531:	c9                   	leave  
  803532:	c3                   	ret    

00803533 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803533:	55                   	push   %ebp
  803534:	89 e5                	mov    %esp,%ebp
  803536:	56                   	push   %esi
  803537:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803538:	8b 75 18             	mov    0x18(%ebp),%esi
  80353b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80353e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803541:	8b 55 0c             	mov    0xc(%ebp),%edx
  803544:	8b 45 08             	mov    0x8(%ebp),%eax
  803547:	56                   	push   %esi
  803548:	53                   	push   %ebx
  803549:	51                   	push   %ecx
  80354a:	52                   	push   %edx
  80354b:	50                   	push   %eax
  80354c:	6a 09                	push   $0x9
  80354e:	e8 20 ff ff ff       	call   803473 <syscall>
  803553:	83 c4 18             	add    $0x18,%esp
}
  803556:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803559:	5b                   	pop    %ebx
  80355a:	5e                   	pop    %esi
  80355b:	5d                   	pop    %ebp
  80355c:	c3                   	ret    

0080355d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80355d:	55                   	push   %ebp
  80355e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803560:	6a 00                	push   $0x0
  803562:	6a 00                	push   $0x0
  803564:	6a 00                	push   $0x0
  803566:	6a 00                	push   $0x0
  803568:	ff 75 08             	pushl  0x8(%ebp)
  80356b:	6a 0a                	push   $0xa
  80356d:	e8 01 ff ff ff       	call   803473 <syscall>
  803572:	83 c4 18             	add    $0x18,%esp
}
  803575:	c9                   	leave  
  803576:	c3                   	ret    

00803577 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803577:	55                   	push   %ebp
  803578:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80357a:	6a 00                	push   $0x0
  80357c:	6a 00                	push   $0x0
  80357e:	6a 00                	push   $0x0
  803580:	ff 75 0c             	pushl  0xc(%ebp)
  803583:	ff 75 08             	pushl  0x8(%ebp)
  803586:	6a 0b                	push   $0xb
  803588:	e8 e6 fe ff ff       	call   803473 <syscall>
  80358d:	83 c4 18             	add    $0x18,%esp
}
  803590:	c9                   	leave  
  803591:	c3                   	ret    

00803592 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803592:	55                   	push   %ebp
  803593:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803595:	6a 00                	push   $0x0
  803597:	6a 00                	push   $0x0
  803599:	6a 00                	push   $0x0
  80359b:	6a 00                	push   $0x0
  80359d:	6a 00                	push   $0x0
  80359f:	6a 0c                	push   $0xc
  8035a1:	e8 cd fe ff ff       	call   803473 <syscall>
  8035a6:	83 c4 18             	add    $0x18,%esp
}
  8035a9:	c9                   	leave  
  8035aa:	c3                   	ret    

008035ab <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8035ab:	55                   	push   %ebp
  8035ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8035ae:	6a 00                	push   $0x0
  8035b0:	6a 00                	push   $0x0
  8035b2:	6a 00                	push   $0x0
  8035b4:	6a 00                	push   $0x0
  8035b6:	6a 00                	push   $0x0
  8035b8:	6a 0d                	push   $0xd
  8035ba:	e8 b4 fe ff ff       	call   803473 <syscall>
  8035bf:	83 c4 18             	add    $0x18,%esp
}
  8035c2:	c9                   	leave  
  8035c3:	c3                   	ret    

008035c4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8035c4:	55                   	push   %ebp
  8035c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8035c7:	6a 00                	push   $0x0
  8035c9:	6a 00                	push   $0x0
  8035cb:	6a 00                	push   $0x0
  8035cd:	6a 00                	push   $0x0
  8035cf:	6a 00                	push   $0x0
  8035d1:	6a 0e                	push   $0xe
  8035d3:	e8 9b fe ff ff       	call   803473 <syscall>
  8035d8:	83 c4 18             	add    $0x18,%esp
}
  8035db:	c9                   	leave  
  8035dc:	c3                   	ret    

008035dd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8035dd:	55                   	push   %ebp
  8035de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8035e0:	6a 00                	push   $0x0
  8035e2:	6a 00                	push   $0x0
  8035e4:	6a 00                	push   $0x0
  8035e6:	6a 00                	push   $0x0
  8035e8:	6a 00                	push   $0x0
  8035ea:	6a 0f                	push   $0xf
  8035ec:	e8 82 fe ff ff       	call   803473 <syscall>
  8035f1:	83 c4 18             	add    $0x18,%esp
}
  8035f4:	c9                   	leave  
  8035f5:	c3                   	ret    

008035f6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8035f6:	55                   	push   %ebp
  8035f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8035f9:	6a 00                	push   $0x0
  8035fb:	6a 00                	push   $0x0
  8035fd:	6a 00                	push   $0x0
  8035ff:	6a 00                	push   $0x0
  803601:	ff 75 08             	pushl  0x8(%ebp)
  803604:	6a 10                	push   $0x10
  803606:	e8 68 fe ff ff       	call   803473 <syscall>
  80360b:	83 c4 18             	add    $0x18,%esp
}
  80360e:	c9                   	leave  
  80360f:	c3                   	ret    

00803610 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803610:	55                   	push   %ebp
  803611:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803613:	6a 00                	push   $0x0
  803615:	6a 00                	push   $0x0
  803617:	6a 00                	push   $0x0
  803619:	6a 00                	push   $0x0
  80361b:	6a 00                	push   $0x0
  80361d:	6a 11                	push   $0x11
  80361f:	e8 4f fe ff ff       	call   803473 <syscall>
  803624:	83 c4 18             	add    $0x18,%esp
}
  803627:	90                   	nop
  803628:	c9                   	leave  
  803629:	c3                   	ret    

0080362a <sys_cputc>:

void
sys_cputc(const char c)
{
  80362a:	55                   	push   %ebp
  80362b:	89 e5                	mov    %esp,%ebp
  80362d:	83 ec 04             	sub    $0x4,%esp
  803630:	8b 45 08             	mov    0x8(%ebp),%eax
  803633:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803636:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80363a:	6a 00                	push   $0x0
  80363c:	6a 00                	push   $0x0
  80363e:	6a 00                	push   $0x0
  803640:	6a 00                	push   $0x0
  803642:	50                   	push   %eax
  803643:	6a 01                	push   $0x1
  803645:	e8 29 fe ff ff       	call   803473 <syscall>
  80364a:	83 c4 18             	add    $0x18,%esp
}
  80364d:	90                   	nop
  80364e:	c9                   	leave  
  80364f:	c3                   	ret    

00803650 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803650:	55                   	push   %ebp
  803651:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803653:	6a 00                	push   $0x0
  803655:	6a 00                	push   $0x0
  803657:	6a 00                	push   $0x0
  803659:	6a 00                	push   $0x0
  80365b:	6a 00                	push   $0x0
  80365d:	6a 14                	push   $0x14
  80365f:	e8 0f fe ff ff       	call   803473 <syscall>
  803664:	83 c4 18             	add    $0x18,%esp
}
  803667:	90                   	nop
  803668:	c9                   	leave  
  803669:	c3                   	ret    

0080366a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80366a:	55                   	push   %ebp
  80366b:	89 e5                	mov    %esp,%ebp
  80366d:	83 ec 04             	sub    $0x4,%esp
  803670:	8b 45 10             	mov    0x10(%ebp),%eax
  803673:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803676:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803679:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80367d:	8b 45 08             	mov    0x8(%ebp),%eax
  803680:	6a 00                	push   $0x0
  803682:	51                   	push   %ecx
  803683:	52                   	push   %edx
  803684:	ff 75 0c             	pushl  0xc(%ebp)
  803687:	50                   	push   %eax
  803688:	6a 15                	push   $0x15
  80368a:	e8 e4 fd ff ff       	call   803473 <syscall>
  80368f:	83 c4 18             	add    $0x18,%esp
}
  803692:	c9                   	leave  
  803693:	c3                   	ret    

00803694 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803694:	55                   	push   %ebp
  803695:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803697:	8b 55 10             	mov    0x10(%ebp),%edx
  80369a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80369d:	6a 00                	push   $0x0
  80369f:	6a 00                	push   $0x0
  8036a1:	52                   	push   %edx
  8036a2:	50                   	push   %eax
  8036a3:	ff 75 08             	pushl  0x8(%ebp)
  8036a6:	6a 16                	push   $0x16
  8036a8:	e8 c6 fd ff ff       	call   803473 <syscall>
  8036ad:	83 c4 18             	add    $0x18,%esp
}
  8036b0:	c9                   	leave  
  8036b1:	c3                   	ret    

008036b2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8036b2:	55                   	push   %ebp
  8036b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8036bb:	6a 00                	push   $0x0
  8036bd:	6a 00                	push   $0x0
  8036bf:	6a 00                	push   $0x0
  8036c1:	52                   	push   %edx
  8036c2:	50                   	push   %eax
  8036c3:	6a 17                	push   $0x17
  8036c5:	e8 a9 fd ff ff       	call   803473 <syscall>
  8036ca:	83 c4 18             	add    $0x18,%esp
}
  8036cd:	c9                   	leave  
  8036ce:	c3                   	ret    

008036cf <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8036cf:	55                   	push   %ebp
  8036d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8036d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8036d8:	6a 00                	push   $0x0
  8036da:	6a 00                	push   $0x0
  8036dc:	6a 00                	push   $0x0
  8036de:	52                   	push   %edx
  8036df:	50                   	push   %eax
  8036e0:	6a 18                	push   $0x18
  8036e2:	e8 8c fd ff ff       	call   803473 <syscall>
  8036e7:	83 c4 18             	add    $0x18,%esp
}
  8036ea:	c9                   	leave  
  8036eb:	c3                   	ret    

008036ec <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8036ec:	55                   	push   %ebp
  8036ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8036ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f2:	6a 00                	push   $0x0
  8036f4:	ff 75 14             	pushl  0x14(%ebp)
  8036f7:	ff 75 10             	pushl  0x10(%ebp)
  8036fa:	ff 75 0c             	pushl  0xc(%ebp)
  8036fd:	50                   	push   %eax
  8036fe:	6a 19                	push   $0x19
  803700:	e8 6e fd ff ff       	call   803473 <syscall>
  803705:	83 c4 18             	add    $0x18,%esp
}
  803708:	c9                   	leave  
  803709:	c3                   	ret    

0080370a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80370a:	55                   	push   %ebp
  80370b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80370d:	8b 45 08             	mov    0x8(%ebp),%eax
  803710:	6a 00                	push   $0x0
  803712:	6a 00                	push   $0x0
  803714:	6a 00                	push   $0x0
  803716:	6a 00                	push   $0x0
  803718:	50                   	push   %eax
  803719:	6a 1a                	push   $0x1a
  80371b:	e8 53 fd ff ff       	call   803473 <syscall>
  803720:	83 c4 18             	add    $0x18,%esp
}
  803723:	90                   	nop
  803724:	c9                   	leave  
  803725:	c3                   	ret    

00803726 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803726:	55                   	push   %ebp
  803727:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803729:	8b 45 08             	mov    0x8(%ebp),%eax
  80372c:	6a 00                	push   $0x0
  80372e:	6a 00                	push   $0x0
  803730:	6a 00                	push   $0x0
  803732:	6a 00                	push   $0x0
  803734:	50                   	push   %eax
  803735:	6a 1b                	push   $0x1b
  803737:	e8 37 fd ff ff       	call   803473 <syscall>
  80373c:	83 c4 18             	add    $0x18,%esp
}
  80373f:	c9                   	leave  
  803740:	c3                   	ret    

00803741 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803741:	55                   	push   %ebp
  803742:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803744:	6a 00                	push   $0x0
  803746:	6a 00                	push   $0x0
  803748:	6a 00                	push   $0x0
  80374a:	6a 00                	push   $0x0
  80374c:	6a 00                	push   $0x0
  80374e:	6a 05                	push   $0x5
  803750:	e8 1e fd ff ff       	call   803473 <syscall>
  803755:	83 c4 18             	add    $0x18,%esp
}
  803758:	c9                   	leave  
  803759:	c3                   	ret    

0080375a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80375a:	55                   	push   %ebp
  80375b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80375d:	6a 00                	push   $0x0
  80375f:	6a 00                	push   $0x0
  803761:	6a 00                	push   $0x0
  803763:	6a 00                	push   $0x0
  803765:	6a 00                	push   $0x0
  803767:	6a 06                	push   $0x6
  803769:	e8 05 fd ff ff       	call   803473 <syscall>
  80376e:	83 c4 18             	add    $0x18,%esp
}
  803771:	c9                   	leave  
  803772:	c3                   	ret    

00803773 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803773:	55                   	push   %ebp
  803774:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803776:	6a 00                	push   $0x0
  803778:	6a 00                	push   $0x0
  80377a:	6a 00                	push   $0x0
  80377c:	6a 00                	push   $0x0
  80377e:	6a 00                	push   $0x0
  803780:	6a 07                	push   $0x7
  803782:	e8 ec fc ff ff       	call   803473 <syscall>
  803787:	83 c4 18             	add    $0x18,%esp
}
  80378a:	c9                   	leave  
  80378b:	c3                   	ret    

0080378c <sys_exit_env>:


void sys_exit_env(void)
{
  80378c:	55                   	push   %ebp
  80378d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80378f:	6a 00                	push   $0x0
  803791:	6a 00                	push   $0x0
  803793:	6a 00                	push   $0x0
  803795:	6a 00                	push   $0x0
  803797:	6a 00                	push   $0x0
  803799:	6a 1c                	push   $0x1c
  80379b:	e8 d3 fc ff ff       	call   803473 <syscall>
  8037a0:	83 c4 18             	add    $0x18,%esp
}
  8037a3:	90                   	nop
  8037a4:	c9                   	leave  
  8037a5:	c3                   	ret    

008037a6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8037a6:	55                   	push   %ebp
  8037a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8037a9:	6a 00                	push   $0x0
  8037ab:	6a 00                	push   $0x0
  8037ad:	ff 75 10             	pushl  0x10(%ebp)
  8037b0:	ff 75 0c             	pushl  0xc(%ebp)
  8037b3:	ff 75 08             	pushl  0x8(%ebp)
  8037b6:	6a 13                	push   $0x13
  8037b8:	e8 b6 fc ff ff       	call   803473 <syscall>
  8037bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8037c0:	90                   	nop
}
  8037c1:	c9                   	leave  
  8037c2:	c3                   	ret    

008037c3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8037c3:	55                   	push   %ebp
  8037c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8037c6:	6a 00                	push   $0x0
  8037c8:	6a 00                	push   $0x0
  8037ca:	6a 00                	push   $0x0
  8037cc:	6a 00                	push   $0x0
  8037ce:	6a 00                	push   $0x0
  8037d0:	6a 1e                	push   $0x1e
  8037d2:	e8 9c fc ff ff       	call   803473 <syscall>
  8037d7:	83 c4 18             	add    $0x18,%esp
}
  8037da:	c9                   	leave  
  8037db:	c3                   	ret    

008037dc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8037dc:	55                   	push   %ebp
  8037dd:	89 e5                	mov    %esp,%ebp
  8037df:	83 ec 04             	sub    $0x4,%esp
  8037e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8037e5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8037e8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	6a 00                	push   $0x0
  8037f2:	6a 00                	push   $0x0
  8037f4:	50                   	push   %eax
  8037f5:	6a 1f                	push   $0x1f
  8037f7:	e8 77 fc ff ff       	call   803473 <syscall>
  8037fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8037ff:	90                   	nop
}
  803800:	c9                   	leave  
  803801:	c3                   	ret    

00803802 <rsttst>:
void rsttst()
{
  803802:	55                   	push   %ebp
  803803:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803805:	6a 00                	push   $0x0
  803807:	6a 00                	push   $0x0
  803809:	6a 00                	push   $0x0
  80380b:	6a 00                	push   $0x0
  80380d:	6a 00                	push   $0x0
  80380f:	6a 21                	push   $0x21
  803811:	e8 5d fc ff ff       	call   803473 <syscall>
  803816:	83 c4 18             	add    $0x18,%esp
	return ;
  803819:	90                   	nop
}
  80381a:	c9                   	leave  
  80381b:	c3                   	ret    

0080381c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80381c:	55                   	push   %ebp
  80381d:	89 e5                	mov    %esp,%ebp
  80381f:	83 ec 04             	sub    $0x4,%esp
  803822:	8b 45 14             	mov    0x14(%ebp),%eax
  803825:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803828:	8b 55 18             	mov    0x18(%ebp),%edx
  80382b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80382f:	52                   	push   %edx
  803830:	50                   	push   %eax
  803831:	ff 75 10             	pushl  0x10(%ebp)
  803834:	ff 75 0c             	pushl  0xc(%ebp)
  803837:	ff 75 08             	pushl  0x8(%ebp)
  80383a:	6a 20                	push   $0x20
  80383c:	e8 32 fc ff ff       	call   803473 <syscall>
  803841:	83 c4 18             	add    $0x18,%esp
	return ;
  803844:	90                   	nop
}
  803845:	c9                   	leave  
  803846:	c3                   	ret    

00803847 <chktst>:
void chktst(uint32 n)
{
  803847:	55                   	push   %ebp
  803848:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80384a:	6a 00                	push   $0x0
  80384c:	6a 00                	push   $0x0
  80384e:	6a 00                	push   $0x0
  803850:	6a 00                	push   $0x0
  803852:	ff 75 08             	pushl  0x8(%ebp)
  803855:	6a 22                	push   $0x22
  803857:	e8 17 fc ff ff       	call   803473 <syscall>
  80385c:	83 c4 18             	add    $0x18,%esp
	return ;
  80385f:	90                   	nop
}
  803860:	c9                   	leave  
  803861:	c3                   	ret    

00803862 <inctst>:

void inctst()
{
  803862:	55                   	push   %ebp
  803863:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803865:	6a 00                	push   $0x0
  803867:	6a 00                	push   $0x0
  803869:	6a 00                	push   $0x0
  80386b:	6a 00                	push   $0x0
  80386d:	6a 00                	push   $0x0
  80386f:	6a 23                	push   $0x23
  803871:	e8 fd fb ff ff       	call   803473 <syscall>
  803876:	83 c4 18             	add    $0x18,%esp
	return ;
  803879:	90                   	nop
}
  80387a:	c9                   	leave  
  80387b:	c3                   	ret    

0080387c <gettst>:
uint32 gettst()
{
  80387c:	55                   	push   %ebp
  80387d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	6a 00                	push   $0x0
  803885:	6a 00                	push   $0x0
  803887:	6a 00                	push   $0x0
  803889:	6a 24                	push   $0x24
  80388b:	e8 e3 fb ff ff       	call   803473 <syscall>
  803890:	83 c4 18             	add    $0x18,%esp
}
  803893:	c9                   	leave  
  803894:	c3                   	ret    

00803895 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803895:	55                   	push   %ebp
  803896:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 00                	push   $0x0
  80389e:	6a 00                	push   $0x0
  8038a0:	6a 00                	push   $0x0
  8038a2:	6a 25                	push   $0x25
  8038a4:	e8 ca fb ff ff       	call   803473 <syscall>
  8038a9:	83 c4 18             	add    $0x18,%esp
  8038ac:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  8038b1:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  8038b6:	c9                   	leave  
  8038b7:	c3                   	ret    

008038b8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8038b8:	55                   	push   %ebp
  8038b9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8038bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8038be:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8038c3:	6a 00                	push   $0x0
  8038c5:	6a 00                	push   $0x0
  8038c7:	6a 00                	push   $0x0
  8038c9:	6a 00                	push   $0x0
  8038cb:	ff 75 08             	pushl  0x8(%ebp)
  8038ce:	6a 26                	push   $0x26
  8038d0:	e8 9e fb ff ff       	call   803473 <syscall>
  8038d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8038d8:	90                   	nop
}
  8038d9:	c9                   	leave  
  8038da:	c3                   	ret    

008038db <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8038db:	55                   	push   %ebp
  8038dc:	89 e5                	mov    %esp,%ebp
  8038de:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8038df:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038e2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8038eb:	6a 00                	push   $0x0
  8038ed:	53                   	push   %ebx
  8038ee:	51                   	push   %ecx
  8038ef:	52                   	push   %edx
  8038f0:	50                   	push   %eax
  8038f1:	6a 27                	push   $0x27
  8038f3:	e8 7b fb ff ff       	call   803473 <syscall>
  8038f8:	83 c4 18             	add    $0x18,%esp
}
  8038fb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8038fe:	c9                   	leave  
  8038ff:	c3                   	ret    

00803900 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803900:	55                   	push   %ebp
  803901:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803903:	8b 55 0c             	mov    0xc(%ebp),%edx
  803906:	8b 45 08             	mov    0x8(%ebp),%eax
  803909:	6a 00                	push   $0x0
  80390b:	6a 00                	push   $0x0
  80390d:	6a 00                	push   $0x0
  80390f:	52                   	push   %edx
  803910:	50                   	push   %eax
  803911:	6a 28                	push   $0x28
  803913:	e8 5b fb ff ff       	call   803473 <syscall>
  803918:	83 c4 18             	add    $0x18,%esp
}
  80391b:	c9                   	leave  
  80391c:	c3                   	ret    

0080391d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80391d:	55                   	push   %ebp
  80391e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803920:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803923:	8b 55 0c             	mov    0xc(%ebp),%edx
  803926:	8b 45 08             	mov    0x8(%ebp),%eax
  803929:	6a 00                	push   $0x0
  80392b:	51                   	push   %ecx
  80392c:	ff 75 10             	pushl  0x10(%ebp)
  80392f:	52                   	push   %edx
  803930:	50                   	push   %eax
  803931:	6a 29                	push   $0x29
  803933:	e8 3b fb ff ff       	call   803473 <syscall>
  803938:	83 c4 18             	add    $0x18,%esp
}
  80393b:	c9                   	leave  
  80393c:	c3                   	ret    

0080393d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80393d:	55                   	push   %ebp
  80393e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803940:	6a 00                	push   $0x0
  803942:	6a 00                	push   $0x0
  803944:	ff 75 10             	pushl  0x10(%ebp)
  803947:	ff 75 0c             	pushl  0xc(%ebp)
  80394a:	ff 75 08             	pushl  0x8(%ebp)
  80394d:	6a 12                	push   $0x12
  80394f:	e8 1f fb ff ff       	call   803473 <syscall>
  803954:	83 c4 18             	add    $0x18,%esp
	return ;
  803957:	90                   	nop
}
  803958:	c9                   	leave  
  803959:	c3                   	ret    

0080395a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80395a:	55                   	push   %ebp
  80395b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80395d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803960:	8b 45 08             	mov    0x8(%ebp),%eax
  803963:	6a 00                	push   $0x0
  803965:	6a 00                	push   $0x0
  803967:	6a 00                	push   $0x0
  803969:	52                   	push   %edx
  80396a:	50                   	push   %eax
  80396b:	6a 2a                	push   $0x2a
  80396d:	e8 01 fb ff ff       	call   803473 <syscall>
  803972:	83 c4 18             	add    $0x18,%esp
	return;
  803975:	90                   	nop
}
  803976:	c9                   	leave  
  803977:	c3                   	ret    

00803978 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803978:	55                   	push   %ebp
  803979:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80397b:	6a 00                	push   $0x0
  80397d:	6a 00                	push   $0x0
  80397f:	6a 00                	push   $0x0
  803981:	6a 00                	push   $0x0
  803983:	6a 00                	push   $0x0
  803985:	6a 2b                	push   $0x2b
  803987:	e8 e7 fa ff ff       	call   803473 <syscall>
  80398c:	83 c4 18             	add    $0x18,%esp
}
  80398f:	c9                   	leave  
  803990:	c3                   	ret    

00803991 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803991:	55                   	push   %ebp
  803992:	89 e5                	mov    %esp,%ebp
  803994:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803997:	83 ec 04             	sub    $0x4,%esp
  80399a:	68 18 54 80 00       	push   $0x805418
  80399f:	68 0a 01 00 00       	push   $0x10a
  8039a4:	68 28 54 80 00       	push   $0x805428
  8039a9:	e8 39 e1 ff ff       	call   801ae7 <_panic>

008039ae <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8039ae:	55                   	push   %ebp
  8039af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8039b1:	6a 00                	push   $0x0
  8039b3:	6a 00                	push   $0x0
  8039b5:	6a 00                	push   $0x0
  8039b7:	ff 75 0c             	pushl  0xc(%ebp)
  8039ba:	ff 75 08             	pushl  0x8(%ebp)
  8039bd:	6a 33                	push   $0x33
  8039bf:	e8 af fa ff ff       	call   803473 <syscall>
  8039c4:	83 c4 18             	add    $0x18,%esp
	return;
  8039c7:	90                   	nop
}
  8039c8:	c9                   	leave  
  8039c9:	c3                   	ret    

008039ca <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8039ca:	55                   	push   %ebp
  8039cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8039cd:	6a 00                	push   $0x0
  8039cf:	6a 00                	push   $0x0
  8039d1:	6a 00                	push   $0x0
  8039d3:	ff 75 0c             	pushl  0xc(%ebp)
  8039d6:	ff 75 08             	pushl  0x8(%ebp)
  8039d9:	6a 34                	push   $0x34
  8039db:	e8 93 fa ff ff       	call   803473 <syscall>
  8039e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8039e3:	90                   	nop
}
  8039e4:	c9                   	leave  
  8039e5:	c3                   	ret    

008039e6 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8039e6:	55                   	push   %ebp
  8039e7:	89 e5                	mov    %esp,%ebp
  8039e9:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8039ec:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8039f3:	eb 36                	jmp    803a2b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8039f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8039f8:	c1 e0 04             	shl    $0x4,%eax
  8039fb:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803a00:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a09:	c1 e0 04             	shl    $0x4,%eax
  803a0c:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803a11:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a17:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a1a:	c1 e0 04             	shl    $0x4,%eax
  803a1d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a22:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803a28:	ff 45 fc             	incl   -0x4(%ebp)
  803a2b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803a2f:	7e c4                	jle    8039f5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803a31:	90                   	nop
  803a32:	c9                   	leave  
  803a33:	c3                   	ret    

00803a34 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803a34:	55                   	push   %ebp
  803a35:	89 e5                	mov    %esp,%ebp
  803a37:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a3a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803a41:	eb 24                	jmp    803a67 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803a43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a46:	c1 e0 04             	shl    $0x4,%eax
  803a49:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803a4e:	8b 00                	mov    (%eax),%eax
  803a50:	83 ec 04             	sub    $0x4,%esp
  803a53:	50                   	push   %eax
  803a54:	ff 75 f4             	pushl  -0xc(%ebp)
  803a57:	68 38 54 80 00       	push   $0x805438
  803a5c:	e8 54 e3 ff ff       	call   801db5 <cprintf>
  803a61:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a64:	ff 45 f4             	incl   -0xc(%ebp)
  803a67:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803a6b:	7e d6                	jle    803a43 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803a6d:	90                   	nop
  803a6e:	c9                   	leave  
  803a6f:	c3                   	ret    

00803a70 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803a70:	55                   	push   %ebp
  803a71:	89 e5                	mov    %esp,%ebp
  803a73:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803a76:	8b 45 08             	mov    0x8(%ebp),%eax
  803a79:	83 e8 0a             	sub    $0xa,%eax
  803a7c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803a7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a82:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803a85:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803a88:	8a 00                	mov    (%eax),%al
  803a8a:	0f b6 c0             	movzbl %al,%eax
  803a8d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803a90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a93:	ba 01 00 00 00       	mov    $0x1,%edx
  803a98:	88 c1                	mov    %al,%cl
  803a9a:	d3 e2                	shl    %cl,%edx
  803a9c:	89 d0                	mov    %edx,%eax

}
  803a9e:	c9                   	leave  
  803a9f:	c3                   	ret    

00803aa0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803aa0:	55                   	push   %ebp
  803aa1:	89 e5                	mov    %esp,%ebp
  803aa3:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803aa6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803aaa:	75 0a                	jne    803ab6 <alloc_block+0x16>
  803aac:	b8 00 00 00 00       	mov    $0x0,%eax
  803ab1:	e9 9e 04 00 00       	jmp    803f54 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  803ab9:	83 c0 0a             	add    $0xa,%eax
  803abc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803abf:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803ac6:	eb 1e                	jmp    803ae6 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803ac8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803acb:	ba 01 00 00 00       	mov    $0x1,%edx
  803ad0:	88 c1                	mov    %al,%cl
  803ad2:	d3 e2                	shl    %cl,%edx
  803ad4:	89 d0                	mov    %edx,%eax
  803ad6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ad9:	72 08                	jb     803ae3 <alloc_block+0x43>
			level=i;
  803adb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ade:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803ae1:	eb 09                	jmp    803aec <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ae3:	ff 45 f0             	incl   -0x10(%ebp)
  803ae6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803aea:	7e dc                	jle    803ac8 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803aec:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803af3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803af9:	eb 23                	jmp    803b1e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803afb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803afe:	c1 e0 04             	shl    $0x4,%eax
  803b01:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803b06:	8b 00                	mov    (%eax),%eax
  803b08:	85 c0                	test   %eax,%eax
  803b0a:	74 0f                	je     803b1b <alloc_block+0x7b>
			found = 1;
  803b0c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803b13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b16:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803b19:	eb 09                	jmp    803b24 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803b1b:	ff 45 e4             	incl   -0x1c(%ebp)
  803b1e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803b22:	7e d7                	jle    803afb <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803b24:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b28:	0f 85 4e 03 00 00    	jne    803e7c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803b2e:	e8 f7 f2 ff ff       	call   802e2a <create_buddy_space>
  803b33:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803b36:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803b3a:	75 0a                	jne    803b46 <alloc_block+0xa6>
  803b3c:	b8 00 00 00 00       	mov    $0x0,%eax
  803b41:	e9 0e 04 00 00       	jmp    803f54 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803b46:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b49:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803b4c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b4f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803b52:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803b55:	05 00 08 00 00       	add    $0x800,%eax
  803b5a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803b5d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803b60:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803b63:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b66:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803b6a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b6d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803b70:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b73:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803b77:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803b7a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803b7d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803b81:	75 14                	jne    803b97 <alloc_block+0xf7>
  803b83:	83 ec 04             	sub    $0x4,%esp
  803b86:	68 48 54 80 00       	push   $0x805448
  803b8b:	6a 5a                	push   $0x5a
  803b8d:	68 6b 54 80 00       	push   $0x80546b
  803b92:	e8 50 df ff ff       	call   801ae7 <_panic>
  803b97:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803b9d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ba0:	89 50 02             	mov    %edx,0x2(%eax)
  803ba3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ba6:	8b 40 02             	mov    0x2(%eax),%eax
  803ba9:	85 c0                	test   %eax,%eax
  803bab:	74 0d                	je     803bba <alloc_block+0x11a>
  803bad:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803bb2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803bb5:	89 50 06             	mov    %edx,0x6(%eax)
  803bb8:	eb 08                	jmp    803bc2 <alloc_block+0x122>
  803bba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bbd:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803bc2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bc5:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803bca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803bcd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803bd4:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803bd9:	40                   	inc    %eax
  803bda:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803bdf:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803be3:	75 14                	jne    803bf9 <alloc_block+0x159>
  803be5:	83 ec 04             	sub    $0x4,%esp
  803be8:	68 48 54 80 00       	push   $0x805448
  803bed:	6a 5b                	push   $0x5b
  803bef:	68 6b 54 80 00       	push   $0x80546b
  803bf4:	e8 ee de ff ff       	call   801ae7 <_panic>
  803bf9:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803bff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c02:	89 50 02             	mov    %edx,0x2(%eax)
  803c05:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c08:	8b 40 02             	mov    0x2(%eax),%eax
  803c0b:	85 c0                	test   %eax,%eax
  803c0d:	74 0d                	je     803c1c <alloc_block+0x17c>
  803c0f:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803c14:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c17:	89 50 06             	mov    %edx,0x6(%eax)
  803c1a:	eb 08                	jmp    803c24 <alloc_block+0x184>
  803c1c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c1f:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803c24:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c27:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803c2c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c2f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c36:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803c3b:	40                   	inc    %eax
  803c3c:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803c41:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803c48:	e9 2f 02 00 00       	jmp    803e7c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803c4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c50:	c1 e0 04             	shl    $0x4,%eax
  803c53:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803c58:	8b 00                	mov    (%eax),%eax
  803c5a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803c5d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803c61:	75 14                	jne    803c77 <alloc_block+0x1d7>
  803c63:	83 ec 04             	sub    $0x4,%esp
  803c66:	68 83 54 80 00       	push   $0x805483
  803c6b:	6a 62                	push   $0x62
  803c6d:	68 6b 54 80 00       	push   $0x80546b
  803c72:	e8 70 de ff ff       	call   801ae7 <_panic>
  803c77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c7a:	8b 40 02             	mov    0x2(%eax),%eax
  803c7d:	85 c0                	test   %eax,%eax
  803c7f:	74 11                	je     803c92 <alloc_block+0x1f2>
  803c81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c84:	8b 40 02             	mov    0x2(%eax),%eax
  803c87:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803c8a:	8b 52 06             	mov    0x6(%edx),%edx
  803c8d:	89 50 06             	mov    %edx,0x6(%eax)
  803c90:	eb 14                	jmp    803ca6 <alloc_block+0x206>
  803c92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803c95:	8b 40 06             	mov    0x6(%eax),%eax
  803c98:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803c9b:	c1 e2 04             	shl    $0x4,%edx
  803c9e:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803ca4:	89 02                	mov    %eax,(%edx)
  803ca6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ca9:	8b 40 06             	mov    0x6(%eax),%eax
  803cac:	85 c0                	test   %eax,%eax
  803cae:	74 11                	je     803cc1 <alloc_block+0x221>
  803cb0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cb3:	8b 40 06             	mov    0x6(%eax),%eax
  803cb6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803cb9:	8b 52 02             	mov    0x2(%edx),%edx
  803cbc:	89 50 02             	mov    %edx,0x2(%eax)
  803cbf:	eb 14                	jmp    803cd5 <alloc_block+0x235>
  803cc1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cc4:	8b 40 02             	mov    0x2(%eax),%eax
  803cc7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803cca:	c1 e2 04             	shl    $0x4,%edx
  803ccd:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803cd3:	89 02                	mov    %eax,(%edx)
  803cd5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cd8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803cdf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ce2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ce9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803cec:	c1 e0 04             	shl    $0x4,%eax
  803cef:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803cf4:	8b 00                	mov    (%eax),%eax
  803cf6:	8d 50 ff             	lea    -0x1(%eax),%edx
  803cf9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803cfc:	c1 e0 04             	shl    $0x4,%eax
  803cff:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803d04:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803d06:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d09:	48                   	dec    %eax
  803d0a:	ba 01 00 00 00       	mov    $0x1,%edx
  803d0f:	88 c1                	mov    %al,%cl
  803d11:	d3 e2                	shl    %cl,%edx
  803d13:	89 d0                	mov    %edx,%eax
  803d15:	89 c2                	mov    %eax,%edx
  803d17:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d1a:	31 d0                	xor    %edx,%eax
  803d1c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803d1f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d22:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803d25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d28:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d2b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d2e:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803d30:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d33:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803d37:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d3a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803d3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d41:	8d 50 ff             	lea    -0x1(%eax),%edx
  803d44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d47:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803d49:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803d4d:	75 14                	jne    803d63 <alloc_block+0x2c3>
  803d4f:	83 ec 04             	sub    $0x4,%esp
  803d52:	68 48 54 80 00       	push   $0x805448
  803d57:	6a 69                	push   $0x69
  803d59:	68 6b 54 80 00       	push   $0x80546b
  803d5e:	e8 84 dd ff ff       	call   801ae7 <_panic>
  803d63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d66:	48                   	dec    %eax
  803d67:	c1 e0 04             	shl    $0x4,%eax
  803d6a:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d6f:	8b 10                	mov    (%eax),%edx
  803d71:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d74:	89 50 02             	mov    %edx,0x2(%eax)
  803d77:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803d7a:	8b 40 02             	mov    0x2(%eax),%eax
  803d7d:	85 c0                	test   %eax,%eax
  803d7f:	74 16                	je     803d97 <alloc_block+0x2f7>
  803d81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d84:	48                   	dec    %eax
  803d85:	c1 e0 04             	shl    $0x4,%eax
  803d88:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d8d:	8b 00                	mov    (%eax),%eax
  803d8f:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803d92:	89 50 06             	mov    %edx,0x6(%eax)
  803d95:	eb 12                	jmp    803da9 <alloc_block+0x309>
  803d97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d9a:	48                   	dec    %eax
  803d9b:	c1 e0 04             	shl    $0x4,%eax
  803d9e:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803da4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803da7:	89 02                	mov    %eax,(%edx)
  803da9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dac:	48                   	dec    %eax
  803dad:	c1 e0 04             	shl    $0x4,%eax
  803db0:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803db6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803db9:	89 02                	mov    %eax,(%edx)
  803dbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dbe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dc8:	48                   	dec    %eax
  803dc9:	89 c2                	mov    %eax,%edx
  803dcb:	c1 e2 04             	shl    $0x4,%edx
  803dce:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803dd4:	8b 12                	mov    (%edx),%edx
  803dd6:	42                   	inc    %edx
  803dd7:	c1 e0 04             	shl    $0x4,%eax
  803dda:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ddf:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803de1:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803de5:	75 14                	jne    803dfb <alloc_block+0x35b>
  803de7:	83 ec 04             	sub    $0x4,%esp
  803dea:	68 48 54 80 00       	push   $0x805448
  803def:	6a 6a                	push   $0x6a
  803df1:	68 6b 54 80 00       	push   $0x80546b
  803df6:	e8 ec dc ff ff       	call   801ae7 <_panic>
  803dfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dfe:	48                   	dec    %eax
  803dff:	c1 e0 04             	shl    $0x4,%eax
  803e02:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e07:	8b 10                	mov    (%eax),%edx
  803e09:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e0c:	89 50 02             	mov    %edx,0x2(%eax)
  803e0f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e12:	8b 40 02             	mov    0x2(%eax),%eax
  803e15:	85 c0                	test   %eax,%eax
  803e17:	74 16                	je     803e2f <alloc_block+0x38f>
  803e19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e1c:	48                   	dec    %eax
  803e1d:	c1 e0 04             	shl    $0x4,%eax
  803e20:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e25:	8b 00                	mov    (%eax),%eax
  803e27:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e2a:	89 50 06             	mov    %edx,0x6(%eax)
  803e2d:	eb 12                	jmp    803e41 <alloc_block+0x3a1>
  803e2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e32:	48                   	dec    %eax
  803e33:	c1 e0 04             	shl    $0x4,%eax
  803e36:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803e3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e3f:	89 02                	mov    %eax,(%edx)
  803e41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e44:	48                   	dec    %eax
  803e45:	c1 e0 04             	shl    $0x4,%eax
  803e48:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803e4e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e51:	89 02                	mov    %eax,(%edx)
  803e53:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e56:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e5d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e60:	48                   	dec    %eax
  803e61:	89 c2                	mov    %eax,%edx
  803e63:	c1 e2 04             	shl    $0x4,%edx
  803e66:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803e6c:	8b 12                	mov    (%edx),%edx
  803e6e:	42                   	inc    %edx
  803e6f:	c1 e0 04             	shl    $0x4,%eax
  803e72:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e77:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803e79:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803e7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e7f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803e82:	0f 87 c5 fd ff ff    	ja     803c4d <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803e88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e8b:	c1 e0 04             	shl    $0x4,%eax
  803e8e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e93:	8b 00                	mov    (%eax),%eax
  803e95:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803e98:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803e9c:	75 14                	jne    803eb2 <alloc_block+0x412>
  803e9e:	83 ec 04             	sub    $0x4,%esp
  803ea1:	68 83 54 80 00       	push   $0x805483
  803ea6:	6a 6e                	push   $0x6e
  803ea8:	68 6b 54 80 00       	push   $0x80546b
  803ead:	e8 35 dc ff ff       	call   801ae7 <_panic>
  803eb2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eb5:	8b 40 02             	mov    0x2(%eax),%eax
  803eb8:	85 c0                	test   %eax,%eax
  803eba:	74 11                	je     803ecd <alloc_block+0x42d>
  803ebc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ebf:	8b 40 02             	mov    0x2(%eax),%eax
  803ec2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ec5:	8b 52 06             	mov    0x6(%edx),%edx
  803ec8:	89 50 06             	mov    %edx,0x6(%eax)
  803ecb:	eb 14                	jmp    803ee1 <alloc_block+0x441>
  803ecd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ed0:	8b 40 06             	mov    0x6(%eax),%eax
  803ed3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ed6:	c1 e2 04             	shl    $0x4,%edx
  803ed9:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803edf:	89 02                	mov    %eax,(%edx)
  803ee1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ee4:	8b 40 06             	mov    0x6(%eax),%eax
  803ee7:	85 c0                	test   %eax,%eax
  803ee9:	74 11                	je     803efc <alloc_block+0x45c>
  803eeb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eee:	8b 40 06             	mov    0x6(%eax),%eax
  803ef1:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803ef4:	8b 52 02             	mov    0x2(%edx),%edx
  803ef7:	89 50 02             	mov    %edx,0x2(%eax)
  803efa:	eb 14                	jmp    803f10 <alloc_block+0x470>
  803efc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803eff:	8b 40 02             	mov    0x2(%eax),%eax
  803f02:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803f05:	c1 e2 04             	shl    $0x4,%edx
  803f08:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803f0e:	89 02                	mov    %eax,(%edx)
  803f10:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f13:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f1a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f1d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f27:	c1 e0 04             	shl    $0x4,%eax
  803f2a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f2f:	8b 00                	mov    (%eax),%eax
  803f31:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f37:	c1 e0 04             	shl    $0x4,%eax
  803f3a:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f3f:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803f41:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f44:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803f48:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f4b:	83 c0 0a             	add    $0xa,%eax
  803f4e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803f51:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803f54:	c9                   	leave  
  803f55:	c3                   	ret    

00803f56 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803f56:	55                   	push   %ebp
  803f57:	89 e5                	mov    %esp,%ebp
  803f59:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803f5c:	8b 45 08             	mov    0x8(%ebp),%eax
  803f5f:	83 e8 0a             	sub    $0xa,%eax
  803f62:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803f65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f68:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803f6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f6e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803f72:	e9 1a 01 00 00       	jmp    804091 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803f77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f7a:	83 c0 0a             	add    $0xa,%eax
  803f7d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803f80:	ff 75 ec             	pushl  -0x14(%ebp)
  803f83:	e8 e8 fa ff ff       	call   803a70 <get_block_size>
  803f88:	83 c4 04             	add    $0x4,%esp
  803f8b:	33 45 f4             	xor    -0xc(%ebp),%eax
  803f8e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803f91:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803f94:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803f97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f9a:	8a 40 01             	mov    0x1(%eax),%al
  803f9d:	3c 01                	cmp    $0x1,%al
  803f9f:	0f 85 f9 00 00 00    	jne    80409e <free_block+0x148>
  803fa5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fa8:	8a 10                	mov    (%eax),%dl
  803faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fad:	8a 00                	mov    (%eax),%al
  803faf:	38 c2                	cmp    %al,%dl
  803fb1:	0f 85 e7 00 00 00    	jne    80409e <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803fb7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fba:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803fbd:	73 06                	jae    803fc5 <free_block+0x6f>
  803fbf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803fc5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803fc9:	75 17                	jne    803fe2 <free_block+0x8c>
  803fcb:	83 ec 04             	sub    $0x4,%esp
  803fce:	68 83 54 80 00       	push   $0x805483
  803fd3:	68 83 00 00 00       	push   $0x83
  803fd8:	68 6b 54 80 00       	push   $0x80546b
  803fdd:	e8 05 db ff ff       	call   801ae7 <_panic>
  803fe2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fe5:	8b 40 02             	mov    0x2(%eax),%eax
  803fe8:	85 c0                	test   %eax,%eax
  803fea:	74 11                	je     803ffd <free_block+0xa7>
  803fec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fef:	8b 40 02             	mov    0x2(%eax),%eax
  803ff2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803ff5:	8b 52 06             	mov    0x6(%edx),%edx
  803ff8:	89 50 06             	mov    %edx,0x6(%eax)
  803ffb:	eb 19                	jmp    804016 <free_block+0xc0>
  803ffd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804000:	8a 00                	mov    (%eax),%al
  804002:	0f b6 d0             	movzbl %al,%edx
  804005:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804008:	8b 40 06             	mov    0x6(%eax),%eax
  80400b:	c1 e2 04             	shl    $0x4,%edx
  80400e:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804014:	89 02                	mov    %eax,(%edx)
  804016:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804019:	8b 40 06             	mov    0x6(%eax),%eax
  80401c:	85 c0                	test   %eax,%eax
  80401e:	74 11                	je     804031 <free_block+0xdb>
  804020:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804023:	8b 40 06             	mov    0x6(%eax),%eax
  804026:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804029:	8b 52 02             	mov    0x2(%edx),%edx
  80402c:	89 50 02             	mov    %edx,0x2(%eax)
  80402f:	eb 19                	jmp    80404a <free_block+0xf4>
  804031:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804034:	8a 00                	mov    (%eax),%al
  804036:	0f b6 d0             	movzbl %al,%edx
  804039:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80403c:	8b 40 02             	mov    0x2(%eax),%eax
  80403f:	c1 e2 04             	shl    $0x4,%edx
  804042:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804048:	89 02                	mov    %eax,(%edx)
  80404a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80404d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804054:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804057:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80405e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804061:	8a 00                	mov    (%eax),%al
  804063:	0f b6 c0             	movzbl %al,%eax
  804066:	89 c2                	mov    %eax,%edx
  804068:	c1 e2 04             	shl    $0x4,%edx
  80406b:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804071:	8b 12                	mov    (%edx),%edx
  804073:	4a                   	dec    %edx
  804074:	c1 e0 04             	shl    $0x4,%eax
  804077:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80407c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80407e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804081:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804084:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804087:	8a 00                	mov    (%eax),%al
  804089:	8d 50 01             	lea    0x1(%eax),%edx
  80408c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80408f:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804091:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804094:	8a 00                	mov    (%eax),%al
  804096:	3c 0b                	cmp    $0xb,%al
  804098:	0f 86 d9 fe ff ff    	jbe    803f77 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80409e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040a1:	8a 00                	mov    (%eax),%al
  8040a3:	3c 0b                	cmp    $0xb,%al
  8040a5:	76 1c                	jbe    8040c3 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8040a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040aa:	83 c0 0a             	add    $0xa,%eax
  8040ad:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8040b0:	83 ec 0c             	sub    $0xc,%esp
  8040b3:	ff 75 e0             	pushl  -0x20(%ebp)
  8040b6:	e8 b9 ed ff ff       	call   802e74 <delete_buddy_space>
  8040bb:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8040be:	e9 af 00 00 00       	jmp    804172 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8040c3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8040c7:	75 17                	jne    8040e0 <free_block+0x18a>
  8040c9:	83 ec 04             	sub    $0x4,%esp
  8040cc:	68 48 54 80 00       	push   $0x805448
  8040d1:	68 8d 00 00 00       	push   $0x8d
  8040d6:	68 6b 54 80 00       	push   $0x80546b
  8040db:	e8 07 da ff ff       	call   801ae7 <_panic>
  8040e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040e3:	8a 00                	mov    (%eax),%al
  8040e5:	0f b6 c0             	movzbl %al,%eax
  8040e8:	c1 e0 04             	shl    $0x4,%eax
  8040eb:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8040f0:	8b 10                	mov    (%eax),%edx
  8040f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f5:	89 50 02             	mov    %edx,0x2(%eax)
  8040f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040fb:	8b 40 02             	mov    0x2(%eax),%eax
  8040fe:	85 c0                	test   %eax,%eax
  804100:	74 1a                	je     80411c <free_block+0x1c6>
  804102:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804105:	8a 00                	mov    (%eax),%al
  804107:	0f b6 c0             	movzbl %al,%eax
  80410a:	c1 e0 04             	shl    $0x4,%eax
  80410d:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804112:	8b 00                	mov    (%eax),%eax
  804114:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804117:	89 50 06             	mov    %edx,0x6(%eax)
  80411a:	eb 16                	jmp    804132 <free_block+0x1dc>
  80411c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80411f:	8a 00                	mov    (%eax),%al
  804121:	0f b6 c0             	movzbl %al,%eax
  804124:	c1 e0 04             	shl    $0x4,%eax
  804127:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80412d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804130:	89 02                	mov    %eax,(%edx)
  804132:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804135:	8a 00                	mov    (%eax),%al
  804137:	0f b6 c0             	movzbl %al,%eax
  80413a:	c1 e0 04             	shl    $0x4,%eax
  80413d:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804146:	89 02                	mov    %eax,(%edx)
  804148:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80414b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804155:	8a 00                	mov    (%eax),%al
  804157:	0f b6 c0             	movzbl %al,%eax
  80415a:	89 c2                	mov    %eax,%edx
  80415c:	c1 e2 04             	shl    $0x4,%edx
  80415f:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804165:	8b 12                	mov    (%edx),%edx
  804167:	42                   	inc    %edx
  804168:	c1 e0 04             	shl    $0x4,%eax
  80416b:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804170:	89 10                	mov    %edx,(%eax)
}
  804172:	90                   	nop
  804173:	c9                   	leave  
  804174:	c3                   	ret    

00804175 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804175:	55                   	push   %ebp
  804176:	89 e5                	mov    %esp,%ebp
  804178:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80417b:	83 ec 04             	sub    $0x4,%esp
  80417e:	68 a4 54 80 00       	push   $0x8054a4
  804183:	68 9c 00 00 00       	push   $0x9c
  804188:	68 6b 54 80 00       	push   $0x80546b
  80418d:	e8 55 d9 ff ff       	call   801ae7 <_panic>
  804192:	66 90                	xchg   %ax,%ax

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
