
obj/user/sc_qs_leakage_small:     file format elf32-i386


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
  800031:	e8 a3 05 00 00       	call   8005d9 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void QuickSort(int *Elements, int NumOfElements);
void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex);
uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	char Line[255] ;
	char Chose ;
	do
	{
		//2012: lock the interrupt
		sys_lock_cons();
  800041:	e8 bc 22 00 00       	call   802302 <sys_lock_cons>
		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 35 80 00       	push   $0x8035e0
  80004e:	e8 d1 0a 00 00       	call   800b24 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 35 80 00       	push   $0x8035e2
  80005e:	e8 c1 0a 00 00       	call   800b24 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 fb 35 80 00       	push   $0x8035fb
  80006e:	e8 b1 0a 00 00       	call   800b24 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 35 80 00       	push   $0x8035e2
  80007e:	e8 a1 0a 00 00       	call   800b24 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 35 80 00       	push   $0x8035e0
  80008e:	e8 91 0a 00 00       	call   800b24 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

		int NumOfElements = 20000 ;
  800096:	c7 45 f4 20 4e 00 00 	movl   $0x4e20,-0xc(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 14 36 80 00       	push   $0x803614
  8000a8:	e8 77 0a 00 00       	call   800b24 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 38 36 80 00       	push   $0x803638
  8000b8:	e8 67 0a 00 00       	call   800b24 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 5a 36 80 00       	push   $0x80365a
  8000c8:	e8 57 0a 00 00       	call   800b24 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 68 36 80 00       	push   $0x803668
  8000d8:	e8 47 0a 00 00       	call   800b24 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 77 36 80 00       	push   $0x803677
  8000e8:	e8 37 0a 00 00       	call   800b24 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 87 36 80 00       	push   $0x803687
  8000f8:	e8 27 0a 00 00       	call   800b24 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
			cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 86 04 00 00       	call   800597 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 79 04 00 00       	call   800597 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		//2012: lock the interrupt
		sys_unlock_cons();
  800133:	e8 e4 21 00 00       	call   80231c <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 e0 1a 00 00       	call   801c27 <malloc>
  800147:	83 c4 10             	add    $0x10,%esp
  80014a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80014d:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800151:	83 f8 62             	cmp    $0x62,%eax
  800154:	74 1d                	je     800173 <_main+0x13b>
  800156:	83 f8 63             	cmp    $0x63,%eax
  800159:	74 2b                	je     800186 <_main+0x14e>
  80015b:	83 f8 61             	cmp    $0x61,%eax
  80015e:	75 39                	jne    800199 <_main+0x161>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 f4             	pushl  -0xc(%ebp)
  800166:	ff 75 ec             	pushl  -0x14(%ebp)
  800169:	e8 e4 02 00 00       	call   800452 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f4             	pushl  -0xc(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 02 03 00 00       	call   800483 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f4             	pushl  -0xc(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 24 03 00 00       	call   8004b8 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f4             	pushl  -0xc(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 11 03 00 00       	call   8004b8 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001aa:	83 ec 08             	sub    $0x8,%esp
  8001ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8001b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b3:	e8 df 00 00 00       	call   800297 <QuickSort>
  8001b8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bb:	e8 42 21 00 00       	call   802302 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 90 36 80 00       	push   $0x803690
  8001c8:	e8 57 09 00 00       	call   800b24 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		//		PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d0:	e8 47 21 00 00       	call   80231c <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8001db:	ff 75 ec             	pushl  -0x14(%ebp)
  8001de:	e8 c5 01 00 00       	call   8003a8 <CheckSorted>
  8001e3:	83 c4 10             	add    $0x10,%esp
  8001e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ed:	75 14                	jne    800203 <_main+0x1cb>
  8001ef:	83 ec 04             	sub    $0x4,%esp
  8001f2:	68 c4 36 80 00       	push   $0x8036c4
  8001f7:	6a 4a                	push   $0x4a
  8001f9:	68 e6 36 80 00       	push   $0x8036e6
  8001fe:	e8 53 06 00 00       	call   800856 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 fa 20 00 00       	call   802302 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 04 37 80 00       	push   $0x803704
  800210:	e8 0f 09 00 00       	call   800b24 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 38 37 80 00       	push   $0x803738
  800220:	e8 ff 08 00 00       	call   800b24 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 6c 37 80 00       	push   $0x80376c
  800230:	e8 ef 08 00 00       	call   800b24 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800238:	e8 df 20 00 00       	call   80231c <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80023d:	e8 c0 20 00 00       	call   802302 <sys_lock_cons>

		cprintf("Do you want to repeat (y/n): ") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 9e 37 80 00       	push   $0x80379e
  80024a:	e8 d5 08 00 00       	call   800b24 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
		Chose = 'n' ;
  800252:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
		cputchar(Chose);
  800256:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  80025a:	83 ec 0c             	sub    $0xc,%esp
  80025d:	50                   	push   %eax
  80025e:	e8 34 03 00 00       	call   800597 <cputchar>
  800263:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  800266:	83 ec 0c             	sub    $0xc,%esp
  800269:	6a 0a                	push   $0xa
  80026b:	e8 27 03 00 00       	call   800597 <cputchar>
  800270:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  800273:	83 ec 0c             	sub    $0xc,%esp
  800276:	6a 0a                	push   $0xa
  800278:	e8 1a 03 00 00       	call   800597 <cputchar>
  80027d:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  800280:	e8 97 20 00 00       	call   80231c <sys_unlock_cons>

	} while (Chose == 'y');
  800285:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800289:	0f 84 b2 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80028f:	e8 ee 23 00 00       	call   802682 <inctst>
}
  800294:	90                   	nop
  800295:	c9                   	leave  
  800296:	c3                   	ret    

00800297 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  800297:	55                   	push   %ebp
  800298:	89 e5                	mov    %esp,%ebp
  80029a:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  80029d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002a0:	48                   	dec    %eax
  8002a1:	50                   	push   %eax
  8002a2:	6a 00                	push   $0x0
  8002a4:	ff 75 0c             	pushl  0xc(%ebp)
  8002a7:	ff 75 08             	pushl  0x8(%ebp)
  8002aa:	e8 06 00 00 00       	call   8002b5 <QSort>
  8002af:	83 c4 10             	add    $0x10,%esp
}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8002be:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002c1:	0f 8d de 00 00 00    	jge    8003a5 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8002ca:	40                   	inc    %eax
  8002cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8002d1:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002d4:	e9 80 00 00 00       	jmp    800359 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002d9:	ff 45 f4             	incl   -0xc(%ebp)
  8002dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002df:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002e2:	7f 2b                	jg     80030f <QSort+0x5a>
  8002e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f1:	01 d0                	add    %edx,%eax
  8002f3:	8b 10                	mov    (%eax),%edx
  8002f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002f8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800302:	01 c8                	add    %ecx,%eax
  800304:	8b 00                	mov    (%eax),%eax
  800306:	39 c2                	cmp    %eax,%edx
  800308:	7d cf                	jge    8002d9 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  80030a:	eb 03                	jmp    80030f <QSort+0x5a>
  80030c:	ff 4d f0             	decl   -0x10(%ebp)
  80030f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800312:	3b 45 10             	cmp    0x10(%ebp),%eax
  800315:	7e 26                	jle    80033d <QSort+0x88>
  800317:	8b 45 10             	mov    0x10(%ebp),%eax
  80031a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800321:	8b 45 08             	mov    0x8(%ebp),%eax
  800324:	01 d0                	add    %edx,%eax
  800326:	8b 10                	mov    (%eax),%edx
  800328:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80032b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800332:	8b 45 08             	mov    0x8(%ebp),%eax
  800335:	01 c8                	add    %ecx,%eax
  800337:	8b 00                	mov    (%eax),%eax
  800339:	39 c2                	cmp    %eax,%edx
  80033b:	7e cf                	jle    80030c <QSort+0x57>

		if (i <= j)
  80033d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800340:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800343:	7f 14                	jg     800359 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800345:	83 ec 04             	sub    $0x4,%esp
  800348:	ff 75 f0             	pushl  -0x10(%ebp)
  80034b:	ff 75 f4             	pushl  -0xc(%ebp)
  80034e:	ff 75 08             	pushl  0x8(%ebp)
  800351:	e8 a9 00 00 00       	call   8003ff <Swap>
  800356:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800359:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80035c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80035f:	0f 8e 77 ff ff ff    	jle    8002dc <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800365:	83 ec 04             	sub    $0x4,%esp
  800368:	ff 75 f0             	pushl  -0x10(%ebp)
  80036b:	ff 75 10             	pushl  0x10(%ebp)
  80036e:	ff 75 08             	pushl  0x8(%ebp)
  800371:	e8 89 00 00 00       	call   8003ff <Swap>
  800376:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  800379:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80037c:	48                   	dec    %eax
  80037d:	50                   	push   %eax
  80037e:	ff 75 10             	pushl  0x10(%ebp)
  800381:	ff 75 0c             	pushl  0xc(%ebp)
  800384:	ff 75 08             	pushl  0x8(%ebp)
  800387:	e8 29 ff ff ff       	call   8002b5 <QSort>
  80038c:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  80038f:	ff 75 14             	pushl  0x14(%ebp)
  800392:	ff 75 f4             	pushl  -0xc(%ebp)
  800395:	ff 75 0c             	pushl  0xc(%ebp)
  800398:	ff 75 08             	pushl  0x8(%ebp)
  80039b:	e8 15 ff ff ff       	call   8002b5 <QSort>
  8003a0:	83 c4 10             	add    $0x10,%esp
  8003a3:	eb 01                	jmp    8003a6 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003a5:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003b5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003bc:	eb 33                	jmp    8003f1 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cb:	01 d0                	add    %edx,%eax
  8003cd:	8b 10                	mov    (%eax),%edx
  8003cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003d2:	40                   	inc    %eax
  8003d3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003da:	8b 45 08             	mov    0x8(%ebp),%eax
  8003dd:	01 c8                	add    %ecx,%eax
  8003df:	8b 00                	mov    (%eax),%eax
  8003e1:	39 c2                	cmp    %eax,%edx
  8003e3:	7e 09                	jle    8003ee <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003ec:	eb 0c                	jmp    8003fa <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003ee:	ff 45 f8             	incl   -0x8(%ebp)
  8003f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003f4:	48                   	dec    %eax
  8003f5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8003f8:	7f c4                	jg     8003be <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8003fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8003fd:	c9                   	leave  
  8003fe:	c3                   	ret    

008003ff <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8003ff:	55                   	push   %ebp
  800400:	89 e5                	mov    %esp,%ebp
  800402:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800405:	8b 45 0c             	mov    0xc(%ebp),%eax
  800408:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80040f:	8b 45 08             	mov    0x8(%ebp),%eax
  800412:	01 d0                	add    %edx,%eax
  800414:	8b 00                	mov    (%eax),%eax
  800416:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800423:	8b 45 08             	mov    0x8(%ebp),%eax
  800426:	01 c2                	add    %eax,%edx
  800428:	8b 45 10             	mov    0x10(%ebp),%eax
  80042b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800432:	8b 45 08             	mov    0x8(%ebp),%eax
  800435:	01 c8                	add    %ecx,%eax
  800437:	8b 00                	mov    (%eax),%eax
  800439:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80043b:	8b 45 10             	mov    0x10(%ebp),%eax
  80043e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800445:	8b 45 08             	mov    0x8(%ebp),%eax
  800448:	01 c2                	add    %eax,%edx
  80044a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80044d:	89 02                	mov    %eax,(%edx)
}
  80044f:	90                   	nop
  800450:	c9                   	leave  
  800451:	c3                   	ret    

00800452 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800452:	55                   	push   %ebp
  800453:	89 e5                	mov    %esp,%ebp
  800455:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800458:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80045f:	eb 17                	jmp    800478 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800461:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800464:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046b:	8b 45 08             	mov    0x8(%ebp),%eax
  80046e:	01 c2                	add    %eax,%edx
  800470:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800473:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800475:	ff 45 fc             	incl   -0x4(%ebp)
  800478:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80047b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80047e:	7c e1                	jl     800461 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800480:	90                   	nop
  800481:	c9                   	leave  
  800482:	c3                   	ret    

00800483 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800483:	55                   	push   %ebp
  800484:	89 e5                	mov    %esp,%ebp
  800486:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800489:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800490:	eb 1b                	jmp    8004ad <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800492:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800495:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049c:	8b 45 08             	mov    0x8(%ebp),%eax
  80049f:	01 c2                	add    %eax,%edx
  8004a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a4:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004a7:	48                   	dec    %eax
  8004a8:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004aa:	ff 45 fc             	incl   -0x4(%ebp)
  8004ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004b0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004b3:	7c dd                	jl     800492 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004b5:	90                   	nop
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004be:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004c1:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004c6:	f7 e9                	imul   %ecx
  8004c8:	c1 f9 1f             	sar    $0x1f,%ecx
  8004cb:	89 d0                	mov    %edx,%eax
  8004cd:	29 c8                	sub    %ecx,%eax
  8004cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004d2:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004d6:	75 07                	jne    8004df <InitializeSemiRandom+0x27>
			Repetition = 3;
  8004d8:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004e6:	eb 1e                	jmp    800506 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f5:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8004f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004fb:	99                   	cltd   
  8004fc:	f7 7d f8             	idivl  -0x8(%ebp)
  8004ff:	89 d0                	mov    %edx,%eax
  800501:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800503:	ff 45 fc             	incl   -0x4(%ebp)
  800506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800509:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80050c:	7c da                	jl     8004e8 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800517:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80051e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800525:	eb 42                	jmp    800569 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800527:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80052a:	99                   	cltd   
  80052b:	f7 7d f0             	idivl  -0x10(%ebp)
  80052e:	89 d0                	mov    %edx,%eax
  800530:	85 c0                	test   %eax,%eax
  800532:	75 10                	jne    800544 <PrintElements+0x33>
			cprintf("\n");
  800534:	83 ec 0c             	sub    $0xc,%esp
  800537:	68 e0 35 80 00       	push   $0x8035e0
  80053c:	e8 e3 05 00 00       	call   800b24 <cprintf>
  800541:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800544:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800547:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80054e:	8b 45 08             	mov    0x8(%ebp),%eax
  800551:	01 d0                	add    %edx,%eax
  800553:	8b 00                	mov    (%eax),%eax
  800555:	83 ec 08             	sub    $0x8,%esp
  800558:	50                   	push   %eax
  800559:	68 bc 37 80 00       	push   $0x8037bc
  80055e:	e8 c1 05 00 00       	call   800b24 <cprintf>
  800563:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800566:	ff 45 f4             	incl   -0xc(%ebp)
  800569:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056c:	48                   	dec    %eax
  80056d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800570:	7f b5                	jg     800527 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800572:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800575:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	01 d0                	add    %edx,%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	83 ec 08             	sub    $0x8,%esp
  800586:	50                   	push   %eax
  800587:	68 c1 37 80 00       	push   $0x8037c1
  80058c:	e8 93 05 00 00       	call   800b24 <cprintf>
  800591:	83 c4 10             	add    $0x10,%esp

}
  800594:	90                   	nop
  800595:	c9                   	leave  
  800596:	c3                   	ret    

00800597 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800597:	55                   	push   %ebp
  800598:	89 e5                	mov    %esp,%ebp
  80059a:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80059d:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a0:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005a3:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005a7:	83 ec 0c             	sub    $0xc,%esp
  8005aa:	50                   	push   %eax
  8005ab:	e8 9a 1e 00 00       	call   80244a <sys_cputc>
  8005b0:	83 c4 10             	add    $0x10,%esp
}
  8005b3:	90                   	nop
  8005b4:	c9                   	leave  
  8005b5:	c3                   	ret    

008005b6 <getchar>:


int
getchar(void)
{
  8005b6:	55                   	push   %ebp
  8005b7:	89 e5                	mov    %esp,%ebp
  8005b9:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005bc:	e8 28 1d 00 00       	call   8022e9 <sys_cgetc>
  8005c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005c4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005c8:	74 f2                	je     8005bc <getchar+0x6>
	return c;
  8005ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005cd:	c9                   	leave  
  8005ce:	c3                   	ret    

008005cf <iscons>:

int iscons(int fdnum)
{
  8005cf:	55                   	push   %ebp
  8005d0:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005d2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005d7:	5d                   	pop    %ebp
  8005d8:	c3                   	ret    

008005d9 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005d9:	55                   	push   %ebp
  8005da:	89 e5                	mov    %esp,%ebp
  8005dc:	57                   	push   %edi
  8005dd:	56                   	push   %esi
  8005de:	53                   	push   %ebx
  8005df:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005e5:	e8 90 1f 00 00       	call   80257a <sys_getenvindex>
  8005ea:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005ed:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005f0:	89 d0                	mov    %edx,%eax
  8005f2:	c1 e0 03             	shl    $0x3,%eax
  8005f5:	01 d0                	add    %edx,%eax
  8005f7:	c1 e0 07             	shl    $0x7,%eax
  8005fa:	01 d0                	add    %edx,%eax
  8005fc:	c1 e0 02             	shl    $0x2,%eax
  8005ff:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800604:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800609:	a1 24 40 80 00       	mov    0x804024,%eax
  80060e:	8a 40 18             	mov    0x18(%eax),%al
  800611:	84 c0                	test   %al,%al
  800613:	74 0d                	je     800622 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800615:	a1 24 40 80 00       	mov    0x804024,%eax
  80061a:	83 c0 18             	add    $0x18,%eax
  80061d:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800622:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800626:	7e 0a                	jle    800632 <libmain+0x59>
		binaryname = argv[0];
  800628:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800632:	83 ec 08             	sub    $0x8,%esp
  800635:	ff 75 0c             	pushl  0xc(%ebp)
  800638:	ff 75 08             	pushl  0x8(%ebp)
  80063b:	e8 f8 f9 ff ff       	call   800038 <_main>
  800640:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800643:	a1 00 40 80 00       	mov    0x804000,%eax
  800648:	85 c0                	test   %eax,%eax
  80064a:	0f 84 d4 01 00 00    	je     800824 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800650:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800656:	bb 43 39 80 00       	mov    $0x803943,%ebx
  80065b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800660:	89 c7                	mov    %eax,%edi
  800662:	89 de                	mov    %ebx,%esi
  800664:	89 d1                	mov    %edx,%ecx
  800666:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800668:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80066e:	b9 56 00 00 00       	mov    $0x56,%ecx
  800673:	b0 00                	mov    $0x0,%al
  800675:	89 d7                	mov    %edx,%edi
  800677:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800679:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800680:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800683:	83 ec 08             	sub    $0x8,%esp
  800686:	50                   	push   %eax
  800687:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068d:	50                   	push   %eax
  80068e:	e8 e7 20 00 00       	call   80277a <sys_utilities>
  800693:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800696:	e8 67 1c 00 00       	call   802302 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80069b:	83 ec 0c             	sub    $0xc,%esp
  80069e:	68 e0 37 80 00       	push   $0x8037e0
  8006a3:	e8 7c 04 00 00       	call   800b24 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ae:	85 c0                	test   %eax,%eax
  8006b0:	74 58                	je     80070a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006b2:	e8 e1 20 00 00       	call   802798 <sys_get_optimal_num_faults>
  8006b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ba:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006c0:	bb a7 39 80 00       	mov    $0x8039a7,%ebx
  8006c5:	ba 11 00 00 00       	mov    $0x11,%edx
  8006ca:	89 c7                	mov    %eax,%edi
  8006cc:	89 de                	mov    %ebx,%esi
  8006ce:	89 d1                	mov    %edx,%ecx
  8006d0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006d2:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006d5:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006da:	b0 00                	mov    $0x0,%al
  8006dc:	89 d7                	mov    %edx,%edi
  8006de:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	ff 75 dc             	pushl  -0x24(%ebp)
  8006e6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ec:	50                   	push   %eax
  8006ed:	e8 88 20 00 00       	call   80277a <sys_utilities>
  8006f2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8006fb:	68 08 38 80 00       	push   $0x803808
  800700:	e8 1f 04 00 00       	call   800b24 <cprintf>
  800705:	83 c4 10             	add    $0x10,%esp
  800708:	eb 59                	jmp    800763 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80070a:	a1 24 40 80 00       	mov    0x804024,%eax
  80070f:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800715:	a1 24 40 80 00       	mov    0x804024,%eax
  80071a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800720:	83 ec 04             	sub    $0x4,%esp
  800723:	52                   	push   %edx
  800724:	50                   	push   %eax
  800725:	68 2c 38 80 00       	push   $0x80382c
  80072a:	e8 f5 03 00 00       	call   800b24 <cprintf>
  80072f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800732:	a1 24 40 80 00       	mov    0x804024,%eax
  800737:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80073d:	a1 24 40 80 00       	mov    0x804024,%eax
  800742:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800748:	a1 24 40 80 00       	mov    0x804024,%eax
  80074d:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800753:	51                   	push   %ecx
  800754:	52                   	push   %edx
  800755:	50                   	push   %eax
  800756:	68 58 38 80 00       	push   $0x803858
  80075b:	e8 c4 03 00 00       	call   800b24 <cprintf>
  800760:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800763:	a1 24 40 80 00       	mov    0x804024,%eax
  800768:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	68 b5 38 80 00       	push   $0x8038b5
  800777:	e8 a8 03 00 00       	call   800b24 <cprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80077f:	83 ec 0c             	sub    $0xc,%esp
  800782:	68 ce 38 80 00       	push   $0x8038ce
  800787:	e8 98 03 00 00       	call   800b24 <cprintf>
  80078c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80078f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800796:	eb 29                	jmp    8007c1 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800798:	a1 24 40 80 00       	mov    0x804024,%eax
  80079d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007a0:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007a6:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007aa:	83 ec 04             	sub    $0x4,%esp
  8007ad:	50                   	push   %eax
  8007ae:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007b1:	68 ea 38 80 00       	push   $0x8038ea
  8007b6:	e8 69 03 00 00       	call   800b24 <cprintf>
  8007bb:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007be:	ff 45 e4             	incl   -0x1c(%ebp)
  8007c1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c5:	7e d1                	jle    800798 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007c7:	83 ec 0c             	sub    $0xc,%esp
  8007ca:	68 f9 38 80 00       	push   $0x8038f9
  8007cf:	e8 50 03 00 00       	call   800b24 <cprintf>
  8007d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007d7:	a1 24 40 80 00       	mov    0x804024,%eax
  8007dc:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	50                   	push   %eax
  8007e6:	68 00 39 80 00       	push   $0x803900
  8007eb:	e8 34 03 00 00       	call   800b24 <cprintf>
  8007f0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8007f3:	a1 24 40 80 00       	mov    0x804024,%eax
  8007f8:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8007fe:	83 ec 08             	sub    $0x8,%esp
  800801:	50                   	push   %eax
  800802:	68 20 39 80 00       	push   $0x803920
  800807:	e8 18 03 00 00       	call   800b24 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80080f:	83 ec 0c             	sub    $0xc,%esp
  800812:	68 e0 37 80 00       	push   $0x8037e0
  800817:	e8 08 03 00 00       	call   800b24 <cprintf>
  80081c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80081f:	e8 f8 1a 00 00       	call   80231c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800824:	e8 1f 00 00 00       	call   800848 <exit>
}
  800829:	90                   	nop
  80082a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80082d:	5b                   	pop    %ebx
  80082e:	5e                   	pop    %esi
  80082f:	5f                   	pop    %edi
  800830:	5d                   	pop    %ebp
  800831:	c3                   	ret    

00800832 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800832:	55                   	push   %ebp
  800833:	89 e5                	mov    %esp,%ebp
  800835:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800838:	83 ec 0c             	sub    $0xc,%esp
  80083b:	6a 00                	push   $0x0
  80083d:	e8 04 1d 00 00       	call   802546 <sys_destroy_env>
  800842:	83 c4 10             	add    $0x10,%esp
}
  800845:	90                   	nop
  800846:	c9                   	leave  
  800847:	c3                   	ret    

00800848 <exit>:

void
exit(void)
{
  800848:	55                   	push   %ebp
  800849:	89 e5                	mov    %esp,%ebp
  80084b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80084e:	e8 59 1d 00 00       	call   8025ac <sys_exit_env>
}
  800853:	90                   	nop
  800854:	c9                   	leave  
  800855:	c3                   	ret    

00800856 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800856:	55                   	push   %ebp
  800857:	89 e5                	mov    %esp,%ebp
  800859:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80085c:	8d 45 10             	lea    0x10(%ebp),%eax
  80085f:	83 c0 04             	add    $0x4,%eax
  800862:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800865:	a1 28 41 80 00       	mov    0x804128,%eax
  80086a:	85 c0                	test   %eax,%eax
  80086c:	74 16                	je     800884 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80086e:	a1 28 41 80 00       	mov    0x804128,%eax
  800873:	83 ec 08             	sub    $0x8,%esp
  800876:	50                   	push   %eax
  800877:	68 0c 3a 80 00       	push   $0x803a0c
  80087c:	e8 a3 02 00 00       	call   800b24 <cprintf>
  800881:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800884:	a1 04 40 80 00       	mov    0x804004,%eax
  800889:	83 ec 0c             	sub    $0xc,%esp
  80088c:	ff 75 0c             	pushl  0xc(%ebp)
  80088f:	ff 75 08             	pushl  0x8(%ebp)
  800892:	50                   	push   %eax
  800893:	68 14 3a 80 00       	push   $0x803a14
  800898:	6a 74                	push   $0x74
  80089a:	e8 b2 02 00 00       	call   800b51 <cprintf_colored>
  80089f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a5:	83 ec 08             	sub    $0x8,%esp
  8008a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8008ab:	50                   	push   %eax
  8008ac:	e8 04 02 00 00       	call   800ab5 <vcprintf>
  8008b1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008b4:	83 ec 08             	sub    $0x8,%esp
  8008b7:	6a 00                	push   $0x0
  8008b9:	68 3c 3a 80 00       	push   $0x803a3c
  8008be:	e8 f2 01 00 00       	call   800ab5 <vcprintf>
  8008c3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008c6:	e8 7d ff ff ff       	call   800848 <exit>

	// should not return here
	while (1) ;
  8008cb:	eb fe                	jmp    8008cb <_panic+0x75>

008008cd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008cd:	55                   	push   %ebp
  8008ce:	89 e5                	mov    %esp,%ebp
  8008d0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008d3:	a1 24 40 80 00       	mov    0x804024,%eax
  8008d8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008e1:	39 c2                	cmp    %eax,%edx
  8008e3:	74 14                	je     8008f9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008e5:	83 ec 04             	sub    $0x4,%esp
  8008e8:	68 40 3a 80 00       	push   $0x803a40
  8008ed:	6a 26                	push   $0x26
  8008ef:	68 8c 3a 80 00       	push   $0x803a8c
  8008f4:	e8 5d ff ff ff       	call   800856 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008f9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800900:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800907:	e9 c5 00 00 00       	jmp    8009d1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80090c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80090f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	01 d0                	add    %edx,%eax
  80091b:	8b 00                	mov    (%eax),%eax
  80091d:	85 c0                	test   %eax,%eax
  80091f:	75 08                	jne    800929 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800921:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800924:	e9 a5 00 00 00       	jmp    8009ce <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800929:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800930:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800937:	eb 69                	jmp    8009a2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800939:	a1 24 40 80 00       	mov    0x804024,%eax
  80093e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800944:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800947:	89 d0                	mov    %edx,%eax
  800949:	01 c0                	add    %eax,%eax
  80094b:	01 d0                	add    %edx,%eax
  80094d:	c1 e0 03             	shl    $0x3,%eax
  800950:	01 c8                	add    %ecx,%eax
  800952:	8a 40 04             	mov    0x4(%eax),%al
  800955:	84 c0                	test   %al,%al
  800957:	75 46                	jne    80099f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800959:	a1 24 40 80 00       	mov    0x804024,%eax
  80095e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800964:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800967:	89 d0                	mov    %edx,%eax
  800969:	01 c0                	add    %eax,%eax
  80096b:	01 d0                	add    %edx,%eax
  80096d:	c1 e0 03             	shl    $0x3,%eax
  800970:	01 c8                	add    %ecx,%eax
  800972:	8b 00                	mov    (%eax),%eax
  800974:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800977:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80097a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80097f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800984:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80098b:	8b 45 08             	mov    0x8(%ebp),%eax
  80098e:	01 c8                	add    %ecx,%eax
  800990:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800992:	39 c2                	cmp    %eax,%edx
  800994:	75 09                	jne    80099f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800996:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80099d:	eb 15                	jmp    8009b4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80099f:	ff 45 e8             	incl   -0x18(%ebp)
  8009a2:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009b0:	39 c2                	cmp    %eax,%edx
  8009b2:	77 85                	ja     800939 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009b4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009b8:	75 14                	jne    8009ce <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009ba:	83 ec 04             	sub    $0x4,%esp
  8009bd:	68 98 3a 80 00       	push   $0x803a98
  8009c2:	6a 3a                	push   $0x3a
  8009c4:	68 8c 3a 80 00       	push   $0x803a8c
  8009c9:	e8 88 fe ff ff       	call   800856 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009ce:	ff 45 f0             	incl   -0x10(%ebp)
  8009d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009d4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d7:	0f 8c 2f ff ff ff    	jl     80090c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009dd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009e4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009eb:	eb 26                	jmp    800a13 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009ed:	a1 24 40 80 00       	mov    0x804024,%eax
  8009f2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009f8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009fb:	89 d0                	mov    %edx,%eax
  8009fd:	01 c0                	add    %eax,%eax
  8009ff:	01 d0                	add    %edx,%eax
  800a01:	c1 e0 03             	shl    $0x3,%eax
  800a04:	01 c8                	add    %ecx,%eax
  800a06:	8a 40 04             	mov    0x4(%eax),%al
  800a09:	3c 01                	cmp    $0x1,%al
  800a0b:	75 03                	jne    800a10 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a0d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a10:	ff 45 e0             	incl   -0x20(%ebp)
  800a13:	a1 24 40 80 00       	mov    0x804024,%eax
  800a18:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a21:	39 c2                	cmp    %eax,%edx
  800a23:	77 c8                	ja     8009ed <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a28:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a2b:	74 14                	je     800a41 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a2d:	83 ec 04             	sub    $0x4,%esp
  800a30:	68 ec 3a 80 00       	push   $0x803aec
  800a35:	6a 44                	push   $0x44
  800a37:	68 8c 3a 80 00       	push   $0x803a8c
  800a3c:	e8 15 fe ff ff       	call   800856 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a41:	90                   	nop
  800a42:	c9                   	leave  
  800a43:	c3                   	ret    

00800a44 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a44:	55                   	push   %ebp
  800a45:	89 e5                	mov    %esp,%ebp
  800a47:	53                   	push   %ebx
  800a48:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4e:	8b 00                	mov    (%eax),%eax
  800a50:	8d 48 01             	lea    0x1(%eax),%ecx
  800a53:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a56:	89 0a                	mov    %ecx,(%edx)
  800a58:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5b:	88 d1                	mov    %dl,%cl
  800a5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a60:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a67:	8b 00                	mov    (%eax),%eax
  800a69:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a6e:	75 30                	jne    800aa0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a70:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a76:	a0 40 40 80 00       	mov    0x804040,%al
  800a7b:	0f b6 c0             	movzbl %al,%eax
  800a7e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a81:	8b 09                	mov    (%ecx),%ecx
  800a83:	89 cb                	mov    %ecx,%ebx
  800a85:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a88:	83 c1 08             	add    $0x8,%ecx
  800a8b:	52                   	push   %edx
  800a8c:	50                   	push   %eax
  800a8d:	53                   	push   %ebx
  800a8e:	51                   	push   %ecx
  800a8f:	e8 2a 18 00 00       	call   8022be <sys_cputs>
  800a94:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aa0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa3:	8b 40 04             	mov    0x4(%eax),%eax
  800aa6:	8d 50 01             	lea    0x1(%eax),%edx
  800aa9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aac:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aaf:	90                   	nop
  800ab0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ab3:	c9                   	leave  
  800ab4:	c3                   	ret    

00800ab5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ab5:	55                   	push   %ebp
  800ab6:	89 e5                	mov    %esp,%ebp
  800ab8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800abe:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ac5:	00 00 00 
	b.cnt = 0;
  800ac8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800acf:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ad2:	ff 75 0c             	pushl  0xc(%ebp)
  800ad5:	ff 75 08             	pushl  0x8(%ebp)
  800ad8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ade:	50                   	push   %eax
  800adf:	68 44 0a 80 00       	push   $0x800a44
  800ae4:	e8 5a 02 00 00       	call   800d43 <vprintfmt>
  800ae9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800aec:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800af2:	a0 40 40 80 00       	mov    0x804040,%al
  800af7:	0f b6 c0             	movzbl %al,%eax
  800afa:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b00:	52                   	push   %edx
  800b01:	50                   	push   %eax
  800b02:	51                   	push   %ecx
  800b03:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b09:	83 c0 08             	add    $0x8,%eax
  800b0c:	50                   	push   %eax
  800b0d:	e8 ac 17 00 00       	call   8022be <sys_cputs>
  800b12:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b15:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b1c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b22:	c9                   	leave  
  800b23:	c3                   	ret    

00800b24 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b24:	55                   	push   %ebp
  800b25:	89 e5                	mov    %esp,%ebp
  800b27:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b2a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b31:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b34:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b37:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3a:	83 ec 08             	sub    $0x8,%esp
  800b3d:	ff 75 f4             	pushl  -0xc(%ebp)
  800b40:	50                   	push   %eax
  800b41:	e8 6f ff ff ff       	call   800ab5 <vcprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b4f:	c9                   	leave  
  800b50:	c3                   	ret    

00800b51 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b51:	55                   	push   %ebp
  800b52:	89 e5                	mov    %esp,%ebp
  800b54:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b57:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b61:	c1 e0 08             	shl    $0x8,%eax
  800b64:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b69:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6c:	83 c0 04             	add    $0x4,%eax
  800b6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b75:	83 ec 08             	sub    $0x8,%esp
  800b78:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7b:	50                   	push   %eax
  800b7c:	e8 34 ff ff ff       	call   800ab5 <vcprintf>
  800b81:	83 c4 10             	add    $0x10,%esp
  800b84:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b87:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800b8e:	07 00 00 

	return cnt;
  800b91:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b94:	c9                   	leave  
  800b95:	c3                   	ret    

00800b96 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b96:	55                   	push   %ebp
  800b97:	89 e5                	mov    %esp,%ebp
  800b99:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b9c:	e8 61 17 00 00       	call   802302 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ba1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	83 ec 08             	sub    $0x8,%esp
  800bad:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb0:	50                   	push   %eax
  800bb1:	e8 ff fe ff ff       	call   800ab5 <vcprintf>
  800bb6:	83 c4 10             	add    $0x10,%esp
  800bb9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bbc:	e8 5b 17 00 00       	call   80231c <sys_unlock_cons>
	return cnt;
  800bc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bc4:	c9                   	leave  
  800bc5:	c3                   	ret    

00800bc6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bc6:	55                   	push   %ebp
  800bc7:	89 e5                	mov    %esp,%ebp
  800bc9:	53                   	push   %ebx
  800bca:	83 ec 14             	sub    $0x14,%esp
  800bcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bd9:	8b 45 18             	mov    0x18(%ebp),%eax
  800bdc:	ba 00 00 00 00       	mov    $0x0,%edx
  800be1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800be4:	77 55                	ja     800c3b <printnum+0x75>
  800be6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800be9:	72 05                	jb     800bf0 <printnum+0x2a>
  800beb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bee:	77 4b                	ja     800c3b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bf0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800bf3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800bf6:	8b 45 18             	mov    0x18(%ebp),%eax
  800bf9:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfe:	52                   	push   %edx
  800bff:	50                   	push   %eax
  800c00:	ff 75 f4             	pushl  -0xc(%ebp)
  800c03:	ff 75 f0             	pushl  -0x10(%ebp)
  800c06:	e8 55 27 00 00       	call   803360 <__udivdi3>
  800c0b:	83 c4 10             	add    $0x10,%esp
  800c0e:	83 ec 04             	sub    $0x4,%esp
  800c11:	ff 75 20             	pushl  0x20(%ebp)
  800c14:	53                   	push   %ebx
  800c15:	ff 75 18             	pushl  0x18(%ebp)
  800c18:	52                   	push   %edx
  800c19:	50                   	push   %eax
  800c1a:	ff 75 0c             	pushl  0xc(%ebp)
  800c1d:	ff 75 08             	pushl  0x8(%ebp)
  800c20:	e8 a1 ff ff ff       	call   800bc6 <printnum>
  800c25:	83 c4 20             	add    $0x20,%esp
  800c28:	eb 1a                	jmp    800c44 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c2a:	83 ec 08             	sub    $0x8,%esp
  800c2d:	ff 75 0c             	pushl  0xc(%ebp)
  800c30:	ff 75 20             	pushl  0x20(%ebp)
  800c33:	8b 45 08             	mov    0x8(%ebp),%eax
  800c36:	ff d0                	call   *%eax
  800c38:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c3b:	ff 4d 1c             	decl   0x1c(%ebp)
  800c3e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c42:	7f e6                	jg     800c2a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c44:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c47:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c52:	53                   	push   %ebx
  800c53:	51                   	push   %ecx
  800c54:	52                   	push   %edx
  800c55:	50                   	push   %eax
  800c56:	e8 15 28 00 00       	call   803470 <__umoddi3>
  800c5b:	83 c4 10             	add    $0x10,%esp
  800c5e:	05 54 3d 80 00       	add    $0x803d54,%eax
  800c63:	8a 00                	mov    (%eax),%al
  800c65:	0f be c0             	movsbl %al,%eax
  800c68:	83 ec 08             	sub    $0x8,%esp
  800c6b:	ff 75 0c             	pushl  0xc(%ebp)
  800c6e:	50                   	push   %eax
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	ff d0                	call   *%eax
  800c74:	83 c4 10             	add    $0x10,%esp
}
  800c77:	90                   	nop
  800c78:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c7b:	c9                   	leave  
  800c7c:	c3                   	ret    

00800c7d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c7d:	55                   	push   %ebp
  800c7e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c80:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c84:	7e 1c                	jle    800ca2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c86:	8b 45 08             	mov    0x8(%ebp),%eax
  800c89:	8b 00                	mov    (%eax),%eax
  800c8b:	8d 50 08             	lea    0x8(%eax),%edx
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	89 10                	mov    %edx,(%eax)
  800c93:	8b 45 08             	mov    0x8(%ebp),%eax
  800c96:	8b 00                	mov    (%eax),%eax
  800c98:	83 e8 08             	sub    $0x8,%eax
  800c9b:	8b 50 04             	mov    0x4(%eax),%edx
  800c9e:	8b 00                	mov    (%eax),%eax
  800ca0:	eb 40                	jmp    800ce2 <getuint+0x65>
	else if (lflag)
  800ca2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ca6:	74 1e                	je     800cc6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cab:	8b 00                	mov    (%eax),%eax
  800cad:	8d 50 04             	lea    0x4(%eax),%edx
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	89 10                	mov    %edx,(%eax)
  800cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb8:	8b 00                	mov    (%eax),%eax
  800cba:	83 e8 04             	sub    $0x4,%eax
  800cbd:	8b 00                	mov    (%eax),%eax
  800cbf:	ba 00 00 00 00       	mov    $0x0,%edx
  800cc4:	eb 1c                	jmp    800ce2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc9:	8b 00                	mov    (%eax),%eax
  800ccb:	8d 50 04             	lea    0x4(%eax),%edx
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	89 10                	mov    %edx,(%eax)
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	8b 00                	mov    (%eax),%eax
  800cd8:	83 e8 04             	sub    $0x4,%eax
  800cdb:	8b 00                	mov    (%eax),%eax
  800cdd:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ce2:	5d                   	pop    %ebp
  800ce3:	c3                   	ret    

00800ce4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ce4:	55                   	push   %ebp
  800ce5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ce7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ceb:	7e 1c                	jle    800d09 <getint+0x25>
		return va_arg(*ap, long long);
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	8b 00                	mov    (%eax),%eax
  800cf2:	8d 50 08             	lea    0x8(%eax),%edx
  800cf5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf8:	89 10                	mov    %edx,(%eax)
  800cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfd:	8b 00                	mov    (%eax),%eax
  800cff:	83 e8 08             	sub    $0x8,%eax
  800d02:	8b 50 04             	mov    0x4(%eax),%edx
  800d05:	8b 00                	mov    (%eax),%eax
  800d07:	eb 38                	jmp    800d41 <getint+0x5d>
	else if (lflag)
  800d09:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0d:	74 1a                	je     800d29 <getint+0x45>
		return va_arg(*ap, long);
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	8b 00                	mov    (%eax),%eax
  800d14:	8d 50 04             	lea    0x4(%eax),%edx
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	89 10                	mov    %edx,(%eax)
  800d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1f:	8b 00                	mov    (%eax),%eax
  800d21:	83 e8 04             	sub    $0x4,%eax
  800d24:	8b 00                	mov    (%eax),%eax
  800d26:	99                   	cltd   
  800d27:	eb 18                	jmp    800d41 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d29:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2c:	8b 00                	mov    (%eax),%eax
  800d2e:	8d 50 04             	lea    0x4(%eax),%edx
  800d31:	8b 45 08             	mov    0x8(%ebp),%eax
  800d34:	89 10                	mov    %edx,(%eax)
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	8b 00                	mov    (%eax),%eax
  800d3b:	83 e8 04             	sub    $0x4,%eax
  800d3e:	8b 00                	mov    (%eax),%eax
  800d40:	99                   	cltd   
}
  800d41:	5d                   	pop    %ebp
  800d42:	c3                   	ret    

00800d43 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d43:	55                   	push   %ebp
  800d44:	89 e5                	mov    %esp,%ebp
  800d46:	56                   	push   %esi
  800d47:	53                   	push   %ebx
  800d48:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d4b:	eb 17                	jmp    800d64 <vprintfmt+0x21>
			if (ch == '\0')
  800d4d:	85 db                	test   %ebx,%ebx
  800d4f:	0f 84 c1 03 00 00    	je     801116 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d55:	83 ec 08             	sub    $0x8,%esp
  800d58:	ff 75 0c             	pushl  0xc(%ebp)
  800d5b:	53                   	push   %ebx
  800d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5f:	ff d0                	call   *%eax
  800d61:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d64:	8b 45 10             	mov    0x10(%ebp),%eax
  800d67:	8d 50 01             	lea    0x1(%eax),%edx
  800d6a:	89 55 10             	mov    %edx,0x10(%ebp)
  800d6d:	8a 00                	mov    (%eax),%al
  800d6f:	0f b6 d8             	movzbl %al,%ebx
  800d72:	83 fb 25             	cmp    $0x25,%ebx
  800d75:	75 d6                	jne    800d4d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d77:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d7b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d82:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d89:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d90:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d97:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9a:	8d 50 01             	lea    0x1(%eax),%edx
  800d9d:	89 55 10             	mov    %edx,0x10(%ebp)
  800da0:	8a 00                	mov    (%eax),%al
  800da2:	0f b6 d8             	movzbl %al,%ebx
  800da5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800da8:	83 f8 5b             	cmp    $0x5b,%eax
  800dab:	0f 87 3d 03 00 00    	ja     8010ee <vprintfmt+0x3ab>
  800db1:	8b 04 85 78 3d 80 00 	mov    0x803d78(,%eax,4),%eax
  800db8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dba:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dbe:	eb d7                	jmp    800d97 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dc0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dc4:	eb d1                	jmp    800d97 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dc6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dcd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dd0:	89 d0                	mov    %edx,%eax
  800dd2:	c1 e0 02             	shl    $0x2,%eax
  800dd5:	01 d0                	add    %edx,%eax
  800dd7:	01 c0                	add    %eax,%eax
  800dd9:	01 d8                	add    %ebx,%eax
  800ddb:	83 e8 30             	sub    $0x30,%eax
  800dde:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800de1:	8b 45 10             	mov    0x10(%ebp),%eax
  800de4:	8a 00                	mov    (%eax),%al
  800de6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800de9:	83 fb 2f             	cmp    $0x2f,%ebx
  800dec:	7e 3e                	jle    800e2c <vprintfmt+0xe9>
  800dee:	83 fb 39             	cmp    $0x39,%ebx
  800df1:	7f 39                	jg     800e2c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800df3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800df6:	eb d5                	jmp    800dcd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800df8:	8b 45 14             	mov    0x14(%ebp),%eax
  800dfb:	83 c0 04             	add    $0x4,%eax
  800dfe:	89 45 14             	mov    %eax,0x14(%ebp)
  800e01:	8b 45 14             	mov    0x14(%ebp),%eax
  800e04:	83 e8 04             	sub    $0x4,%eax
  800e07:	8b 00                	mov    (%eax),%eax
  800e09:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e0c:	eb 1f                	jmp    800e2d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e0e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e12:	79 83                	jns    800d97 <vprintfmt+0x54>
				width = 0;
  800e14:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e1b:	e9 77 ff ff ff       	jmp    800d97 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e20:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e27:	e9 6b ff ff ff       	jmp    800d97 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e2c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e2d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e31:	0f 89 60 ff ff ff    	jns    800d97 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e3a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e3d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e44:	e9 4e ff ff ff       	jmp    800d97 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e49:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e4c:	e9 46 ff ff ff       	jmp    800d97 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e51:	8b 45 14             	mov    0x14(%ebp),%eax
  800e54:	83 c0 04             	add    $0x4,%eax
  800e57:	89 45 14             	mov    %eax,0x14(%ebp)
  800e5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e5d:	83 e8 04             	sub    $0x4,%eax
  800e60:	8b 00                	mov    (%eax),%eax
  800e62:	83 ec 08             	sub    $0x8,%esp
  800e65:	ff 75 0c             	pushl  0xc(%ebp)
  800e68:	50                   	push   %eax
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	ff d0                	call   *%eax
  800e6e:	83 c4 10             	add    $0x10,%esp
			break;
  800e71:	e9 9b 02 00 00       	jmp    801111 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e76:	8b 45 14             	mov    0x14(%ebp),%eax
  800e79:	83 c0 04             	add    $0x4,%eax
  800e7c:	89 45 14             	mov    %eax,0x14(%ebp)
  800e7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800e82:	83 e8 04             	sub    $0x4,%eax
  800e85:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e87:	85 db                	test   %ebx,%ebx
  800e89:	79 02                	jns    800e8d <vprintfmt+0x14a>
				err = -err;
  800e8b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e8d:	83 fb 64             	cmp    $0x64,%ebx
  800e90:	7f 0b                	jg     800e9d <vprintfmt+0x15a>
  800e92:	8b 34 9d c0 3b 80 00 	mov    0x803bc0(,%ebx,4),%esi
  800e99:	85 f6                	test   %esi,%esi
  800e9b:	75 19                	jne    800eb6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e9d:	53                   	push   %ebx
  800e9e:	68 65 3d 80 00       	push   $0x803d65
  800ea3:	ff 75 0c             	pushl  0xc(%ebp)
  800ea6:	ff 75 08             	pushl  0x8(%ebp)
  800ea9:	e8 70 02 00 00       	call   80111e <printfmt>
  800eae:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800eb1:	e9 5b 02 00 00       	jmp    801111 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800eb6:	56                   	push   %esi
  800eb7:	68 6e 3d 80 00       	push   $0x803d6e
  800ebc:	ff 75 0c             	pushl  0xc(%ebp)
  800ebf:	ff 75 08             	pushl  0x8(%ebp)
  800ec2:	e8 57 02 00 00       	call   80111e <printfmt>
  800ec7:	83 c4 10             	add    $0x10,%esp
			break;
  800eca:	e9 42 02 00 00       	jmp    801111 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ecf:	8b 45 14             	mov    0x14(%ebp),%eax
  800ed2:	83 c0 04             	add    $0x4,%eax
  800ed5:	89 45 14             	mov    %eax,0x14(%ebp)
  800ed8:	8b 45 14             	mov    0x14(%ebp),%eax
  800edb:	83 e8 04             	sub    $0x4,%eax
  800ede:	8b 30                	mov    (%eax),%esi
  800ee0:	85 f6                	test   %esi,%esi
  800ee2:	75 05                	jne    800ee9 <vprintfmt+0x1a6>
				p = "(null)";
  800ee4:	be 71 3d 80 00       	mov    $0x803d71,%esi
			if (width > 0 && padc != '-')
  800ee9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800eed:	7e 6d                	jle    800f5c <vprintfmt+0x219>
  800eef:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ef3:	74 67                	je     800f5c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ef5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ef8:	83 ec 08             	sub    $0x8,%esp
  800efb:	50                   	push   %eax
  800efc:	56                   	push   %esi
  800efd:	e8 1e 03 00 00       	call   801220 <strnlen>
  800f02:	83 c4 10             	add    $0x10,%esp
  800f05:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f08:	eb 16                	jmp    800f20 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f0a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f0e:	83 ec 08             	sub    $0x8,%esp
  800f11:	ff 75 0c             	pushl  0xc(%ebp)
  800f14:	50                   	push   %eax
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	ff d0                	call   *%eax
  800f1a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f1d:	ff 4d e4             	decl   -0x1c(%ebp)
  800f20:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f24:	7f e4                	jg     800f0a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f26:	eb 34                	jmp    800f5c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f28:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f2c:	74 1c                	je     800f4a <vprintfmt+0x207>
  800f2e:	83 fb 1f             	cmp    $0x1f,%ebx
  800f31:	7e 05                	jle    800f38 <vprintfmt+0x1f5>
  800f33:	83 fb 7e             	cmp    $0x7e,%ebx
  800f36:	7e 12                	jle    800f4a <vprintfmt+0x207>
					putch('?', putdat);
  800f38:	83 ec 08             	sub    $0x8,%esp
  800f3b:	ff 75 0c             	pushl  0xc(%ebp)
  800f3e:	6a 3f                	push   $0x3f
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	ff d0                	call   *%eax
  800f45:	83 c4 10             	add    $0x10,%esp
  800f48:	eb 0f                	jmp    800f59 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f4a:	83 ec 08             	sub    $0x8,%esp
  800f4d:	ff 75 0c             	pushl  0xc(%ebp)
  800f50:	53                   	push   %ebx
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	ff d0                	call   *%eax
  800f56:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f59:	ff 4d e4             	decl   -0x1c(%ebp)
  800f5c:	89 f0                	mov    %esi,%eax
  800f5e:	8d 70 01             	lea    0x1(%eax),%esi
  800f61:	8a 00                	mov    (%eax),%al
  800f63:	0f be d8             	movsbl %al,%ebx
  800f66:	85 db                	test   %ebx,%ebx
  800f68:	74 24                	je     800f8e <vprintfmt+0x24b>
  800f6a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f6e:	78 b8                	js     800f28 <vprintfmt+0x1e5>
  800f70:	ff 4d e0             	decl   -0x20(%ebp)
  800f73:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f77:	79 af                	jns    800f28 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f79:	eb 13                	jmp    800f8e <vprintfmt+0x24b>
				putch(' ', putdat);
  800f7b:	83 ec 08             	sub    $0x8,%esp
  800f7e:	ff 75 0c             	pushl  0xc(%ebp)
  800f81:	6a 20                	push   $0x20
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	ff d0                	call   *%eax
  800f88:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f8b:	ff 4d e4             	decl   -0x1c(%ebp)
  800f8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f92:	7f e7                	jg     800f7b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f94:	e9 78 01 00 00       	jmp    801111 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f99:	83 ec 08             	sub    $0x8,%esp
  800f9c:	ff 75 e8             	pushl  -0x18(%ebp)
  800f9f:	8d 45 14             	lea    0x14(%ebp),%eax
  800fa2:	50                   	push   %eax
  800fa3:	e8 3c fd ff ff       	call   800ce4 <getint>
  800fa8:	83 c4 10             	add    $0x10,%esp
  800fab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb7:	85 d2                	test   %edx,%edx
  800fb9:	79 23                	jns    800fde <vprintfmt+0x29b>
				putch('-', putdat);
  800fbb:	83 ec 08             	sub    $0x8,%esp
  800fbe:	ff 75 0c             	pushl  0xc(%ebp)
  800fc1:	6a 2d                	push   $0x2d
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	ff d0                	call   *%eax
  800fc8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd1:	f7 d8                	neg    %eax
  800fd3:	83 d2 00             	adc    $0x0,%edx
  800fd6:	f7 da                	neg    %edx
  800fd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fdb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fde:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fe5:	e9 bc 00 00 00       	jmp    8010a6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fea:	83 ec 08             	sub    $0x8,%esp
  800fed:	ff 75 e8             	pushl  -0x18(%ebp)
  800ff0:	8d 45 14             	lea    0x14(%ebp),%eax
  800ff3:	50                   	push   %eax
  800ff4:	e8 84 fc ff ff       	call   800c7d <getuint>
  800ff9:	83 c4 10             	add    $0x10,%esp
  800ffc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fff:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801002:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801009:	e9 98 00 00 00       	jmp    8010a6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80100e:	83 ec 08             	sub    $0x8,%esp
  801011:	ff 75 0c             	pushl  0xc(%ebp)
  801014:	6a 58                	push   $0x58
  801016:	8b 45 08             	mov    0x8(%ebp),%eax
  801019:	ff d0                	call   *%eax
  80101b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80101e:	83 ec 08             	sub    $0x8,%esp
  801021:	ff 75 0c             	pushl  0xc(%ebp)
  801024:	6a 58                	push   $0x58
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	ff d0                	call   *%eax
  80102b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102e:	83 ec 08             	sub    $0x8,%esp
  801031:	ff 75 0c             	pushl  0xc(%ebp)
  801034:	6a 58                	push   $0x58
  801036:	8b 45 08             	mov    0x8(%ebp),%eax
  801039:	ff d0                	call   *%eax
  80103b:	83 c4 10             	add    $0x10,%esp
			break;
  80103e:	e9 ce 00 00 00       	jmp    801111 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801043:	83 ec 08             	sub    $0x8,%esp
  801046:	ff 75 0c             	pushl  0xc(%ebp)
  801049:	6a 30                	push   $0x30
  80104b:	8b 45 08             	mov    0x8(%ebp),%eax
  80104e:	ff d0                	call   *%eax
  801050:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801053:	83 ec 08             	sub    $0x8,%esp
  801056:	ff 75 0c             	pushl  0xc(%ebp)
  801059:	6a 78                	push   $0x78
  80105b:	8b 45 08             	mov    0x8(%ebp),%eax
  80105e:	ff d0                	call   *%eax
  801060:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801063:	8b 45 14             	mov    0x14(%ebp),%eax
  801066:	83 c0 04             	add    $0x4,%eax
  801069:	89 45 14             	mov    %eax,0x14(%ebp)
  80106c:	8b 45 14             	mov    0x14(%ebp),%eax
  80106f:	83 e8 04             	sub    $0x4,%eax
  801072:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801074:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801077:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80107e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801085:	eb 1f                	jmp    8010a6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801087:	83 ec 08             	sub    $0x8,%esp
  80108a:	ff 75 e8             	pushl  -0x18(%ebp)
  80108d:	8d 45 14             	lea    0x14(%ebp),%eax
  801090:	50                   	push   %eax
  801091:	e8 e7 fb ff ff       	call   800c7d <getuint>
  801096:	83 c4 10             	add    $0x10,%esp
  801099:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80109c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80109f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010a6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010ad:	83 ec 04             	sub    $0x4,%esp
  8010b0:	52                   	push   %edx
  8010b1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010b4:	50                   	push   %eax
  8010b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8010b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8010bb:	ff 75 0c             	pushl  0xc(%ebp)
  8010be:	ff 75 08             	pushl  0x8(%ebp)
  8010c1:	e8 00 fb ff ff       	call   800bc6 <printnum>
  8010c6:	83 c4 20             	add    $0x20,%esp
			break;
  8010c9:	eb 46                	jmp    801111 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010cb:	83 ec 08             	sub    $0x8,%esp
  8010ce:	ff 75 0c             	pushl  0xc(%ebp)
  8010d1:	53                   	push   %ebx
  8010d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d5:	ff d0                	call   *%eax
  8010d7:	83 c4 10             	add    $0x10,%esp
			break;
  8010da:	eb 35                	jmp    801111 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010dc:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010e3:	eb 2c                	jmp    801111 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010e5:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010ec:	eb 23                	jmp    801111 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010ee:	83 ec 08             	sub    $0x8,%esp
  8010f1:	ff 75 0c             	pushl  0xc(%ebp)
  8010f4:	6a 25                	push   $0x25
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f9:	ff d0                	call   *%eax
  8010fb:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010fe:	ff 4d 10             	decl   0x10(%ebp)
  801101:	eb 03                	jmp    801106 <vprintfmt+0x3c3>
  801103:	ff 4d 10             	decl   0x10(%ebp)
  801106:	8b 45 10             	mov    0x10(%ebp),%eax
  801109:	48                   	dec    %eax
  80110a:	8a 00                	mov    (%eax),%al
  80110c:	3c 25                	cmp    $0x25,%al
  80110e:	75 f3                	jne    801103 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801110:	90                   	nop
		}
	}
  801111:	e9 35 fc ff ff       	jmp    800d4b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801116:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801117:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80111a:	5b                   	pop    %ebx
  80111b:	5e                   	pop    %esi
  80111c:	5d                   	pop    %ebp
  80111d:	c3                   	ret    

0080111e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80111e:	55                   	push   %ebp
  80111f:	89 e5                	mov    %esp,%ebp
  801121:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801124:	8d 45 10             	lea    0x10(%ebp),%eax
  801127:	83 c0 04             	add    $0x4,%eax
  80112a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80112d:	8b 45 10             	mov    0x10(%ebp),%eax
  801130:	ff 75 f4             	pushl  -0xc(%ebp)
  801133:	50                   	push   %eax
  801134:	ff 75 0c             	pushl  0xc(%ebp)
  801137:	ff 75 08             	pushl  0x8(%ebp)
  80113a:	e8 04 fc ff ff       	call   800d43 <vprintfmt>
  80113f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801142:	90                   	nop
  801143:	c9                   	leave  
  801144:	c3                   	ret    

00801145 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801145:	55                   	push   %ebp
  801146:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801148:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114b:	8b 40 08             	mov    0x8(%eax),%eax
  80114e:	8d 50 01             	lea    0x1(%eax),%edx
  801151:	8b 45 0c             	mov    0xc(%ebp),%eax
  801154:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801157:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115a:	8b 10                	mov    (%eax),%edx
  80115c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115f:	8b 40 04             	mov    0x4(%eax),%eax
  801162:	39 c2                	cmp    %eax,%edx
  801164:	73 12                	jae    801178 <sprintputch+0x33>
		*b->buf++ = ch;
  801166:	8b 45 0c             	mov    0xc(%ebp),%eax
  801169:	8b 00                	mov    (%eax),%eax
  80116b:	8d 48 01             	lea    0x1(%eax),%ecx
  80116e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801171:	89 0a                	mov    %ecx,(%edx)
  801173:	8b 55 08             	mov    0x8(%ebp),%edx
  801176:	88 10                	mov    %dl,(%eax)
}
  801178:	90                   	nop
  801179:	5d                   	pop    %ebp
  80117a:	c3                   	ret    

0080117b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80117b:	55                   	push   %ebp
  80117c:	89 e5                	mov    %esp,%ebp
  80117e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801181:	8b 45 08             	mov    0x8(%ebp),%eax
  801184:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	01 d0                	add    %edx,%eax
  801192:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801195:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80119c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011a0:	74 06                	je     8011a8 <vsnprintf+0x2d>
  8011a2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011a6:	7f 07                	jg     8011af <vsnprintf+0x34>
		return -E_INVAL;
  8011a8:	b8 03 00 00 00       	mov    $0x3,%eax
  8011ad:	eb 20                	jmp    8011cf <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011af:	ff 75 14             	pushl  0x14(%ebp)
  8011b2:	ff 75 10             	pushl  0x10(%ebp)
  8011b5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011b8:	50                   	push   %eax
  8011b9:	68 45 11 80 00       	push   $0x801145
  8011be:	e8 80 fb ff ff       	call   800d43 <vprintfmt>
  8011c3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011c9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011cf:	c9                   	leave  
  8011d0:	c3                   	ret    

008011d1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011d1:	55                   	push   %ebp
  8011d2:	89 e5                	mov    %esp,%ebp
  8011d4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011d7:	8d 45 10             	lea    0x10(%ebp),%eax
  8011da:	83 c0 04             	add    $0x4,%eax
  8011dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8011e6:	50                   	push   %eax
  8011e7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ea:	ff 75 08             	pushl  0x8(%ebp)
  8011ed:	e8 89 ff ff ff       	call   80117b <vsnprintf>
  8011f2:	83 c4 10             	add    $0x10,%esp
  8011f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011fb:	c9                   	leave  
  8011fc:	c3                   	ret    

008011fd <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011fd:	55                   	push   %ebp
  8011fe:	89 e5                	mov    %esp,%ebp
  801200:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801203:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80120a:	eb 06                	jmp    801212 <strlen+0x15>
		n++;
  80120c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80120f:	ff 45 08             	incl   0x8(%ebp)
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	84 c0                	test   %al,%al
  801219:	75 f1                	jne    80120c <strlen+0xf>
		n++;
	return n;
  80121b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80121e:	c9                   	leave  
  80121f:	c3                   	ret    

00801220 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801220:	55                   	push   %ebp
  801221:	89 e5                	mov    %esp,%ebp
  801223:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801226:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80122d:	eb 09                	jmp    801238 <strnlen+0x18>
		n++;
  80122f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801232:	ff 45 08             	incl   0x8(%ebp)
  801235:	ff 4d 0c             	decl   0xc(%ebp)
  801238:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80123c:	74 09                	je     801247 <strnlen+0x27>
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	8a 00                	mov    (%eax),%al
  801243:	84 c0                	test   %al,%al
  801245:	75 e8                	jne    80122f <strnlen+0xf>
		n++;
	return n;
  801247:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80124a:	c9                   	leave  
  80124b:	c3                   	ret    

0080124c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80124c:	55                   	push   %ebp
  80124d:	89 e5                	mov    %esp,%ebp
  80124f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801258:	90                   	nop
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8d 50 01             	lea    0x1(%eax),%edx
  80125f:	89 55 08             	mov    %edx,0x8(%ebp)
  801262:	8b 55 0c             	mov    0xc(%ebp),%edx
  801265:	8d 4a 01             	lea    0x1(%edx),%ecx
  801268:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80126b:	8a 12                	mov    (%edx),%dl
  80126d:	88 10                	mov    %dl,(%eax)
  80126f:	8a 00                	mov    (%eax),%al
  801271:	84 c0                	test   %al,%al
  801273:	75 e4                	jne    801259 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801275:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801278:	c9                   	leave  
  801279:	c3                   	ret    

0080127a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80127a:	55                   	push   %ebp
  80127b:	89 e5                	mov    %esp,%ebp
  80127d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801286:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80128d:	eb 1f                	jmp    8012ae <strncpy+0x34>
		*dst++ = *src;
  80128f:	8b 45 08             	mov    0x8(%ebp),%eax
  801292:	8d 50 01             	lea    0x1(%eax),%edx
  801295:	89 55 08             	mov    %edx,0x8(%ebp)
  801298:	8b 55 0c             	mov    0xc(%ebp),%edx
  80129b:	8a 12                	mov    (%edx),%dl
  80129d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80129f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a2:	8a 00                	mov    (%eax),%al
  8012a4:	84 c0                	test   %al,%al
  8012a6:	74 03                	je     8012ab <strncpy+0x31>
			src++;
  8012a8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012ab:	ff 45 fc             	incl   -0x4(%ebp)
  8012ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012b4:	72 d9                	jb     80128f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012b9:	c9                   	leave  
  8012ba:	c3                   	ret    

008012bb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012bb:	55                   	push   %ebp
  8012bc:	89 e5                	mov    %esp,%ebp
  8012be:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012c7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012cb:	74 30                	je     8012fd <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012cd:	eb 16                	jmp    8012e5 <strlcpy+0x2a>
			*dst++ = *src++;
  8012cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d2:	8d 50 01             	lea    0x1(%eax),%edx
  8012d5:	89 55 08             	mov    %edx,0x8(%ebp)
  8012d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012de:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012e1:	8a 12                	mov    (%edx),%dl
  8012e3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012e5:	ff 4d 10             	decl   0x10(%ebp)
  8012e8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ec:	74 09                	je     8012f7 <strlcpy+0x3c>
  8012ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f1:	8a 00                	mov    (%eax),%al
  8012f3:	84 c0                	test   %al,%al
  8012f5:	75 d8                	jne    8012cf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012fd:	8b 55 08             	mov    0x8(%ebp),%edx
  801300:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801303:	29 c2                	sub    %eax,%edx
  801305:	89 d0                	mov    %edx,%eax
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80130c:	eb 06                	jmp    801314 <strcmp+0xb>
		p++, q++;
  80130e:	ff 45 08             	incl   0x8(%ebp)
  801311:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801314:	8b 45 08             	mov    0x8(%ebp),%eax
  801317:	8a 00                	mov    (%eax),%al
  801319:	84 c0                	test   %al,%al
  80131b:	74 0e                	je     80132b <strcmp+0x22>
  80131d:	8b 45 08             	mov    0x8(%ebp),%eax
  801320:	8a 10                	mov    (%eax),%dl
  801322:	8b 45 0c             	mov    0xc(%ebp),%eax
  801325:	8a 00                	mov    (%eax),%al
  801327:	38 c2                	cmp    %al,%dl
  801329:	74 e3                	je     80130e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80132b:	8b 45 08             	mov    0x8(%ebp),%eax
  80132e:	8a 00                	mov    (%eax),%al
  801330:	0f b6 d0             	movzbl %al,%edx
  801333:	8b 45 0c             	mov    0xc(%ebp),%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	0f b6 c0             	movzbl %al,%eax
  80133b:	29 c2                	sub    %eax,%edx
  80133d:	89 d0                	mov    %edx,%eax
}
  80133f:	5d                   	pop    %ebp
  801340:	c3                   	ret    

00801341 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801341:	55                   	push   %ebp
  801342:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801344:	eb 09                	jmp    80134f <strncmp+0xe>
		n--, p++, q++;
  801346:	ff 4d 10             	decl   0x10(%ebp)
  801349:	ff 45 08             	incl   0x8(%ebp)
  80134c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80134f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801353:	74 17                	je     80136c <strncmp+0x2b>
  801355:	8b 45 08             	mov    0x8(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	84 c0                	test   %al,%al
  80135c:	74 0e                	je     80136c <strncmp+0x2b>
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8a 10                	mov    (%eax),%dl
  801363:	8b 45 0c             	mov    0xc(%ebp),%eax
  801366:	8a 00                	mov    (%eax),%al
  801368:	38 c2                	cmp    %al,%dl
  80136a:	74 da                	je     801346 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80136c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801370:	75 07                	jne    801379 <strncmp+0x38>
		return 0;
  801372:	b8 00 00 00 00       	mov    $0x0,%eax
  801377:	eb 14                	jmp    80138d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	0f b6 d0             	movzbl %al,%edx
  801381:	8b 45 0c             	mov    0xc(%ebp),%eax
  801384:	8a 00                	mov    (%eax),%al
  801386:	0f b6 c0             	movzbl %al,%eax
  801389:	29 c2                	sub    %eax,%edx
  80138b:	89 d0                	mov    %edx,%eax
}
  80138d:	5d                   	pop    %ebp
  80138e:	c3                   	ret    

0080138f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80138f:	55                   	push   %ebp
  801390:	89 e5                	mov    %esp,%ebp
  801392:	83 ec 04             	sub    $0x4,%esp
  801395:	8b 45 0c             	mov    0xc(%ebp),%eax
  801398:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80139b:	eb 12                	jmp    8013af <strchr+0x20>
		if (*s == c)
  80139d:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a0:	8a 00                	mov    (%eax),%al
  8013a2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013a5:	75 05                	jne    8013ac <strchr+0x1d>
			return (char *) s;
  8013a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013aa:	eb 11                	jmp    8013bd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013ac:	ff 45 08             	incl   0x8(%ebp)
  8013af:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b2:	8a 00                	mov    (%eax),%al
  8013b4:	84 c0                	test   %al,%al
  8013b6:	75 e5                	jne    80139d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013b8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013bd:	c9                   	leave  
  8013be:	c3                   	ret    

008013bf <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013bf:	55                   	push   %ebp
  8013c0:	89 e5                	mov    %esp,%ebp
  8013c2:	83 ec 04             	sub    $0x4,%esp
  8013c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013cb:	eb 0d                	jmp    8013da <strfind+0x1b>
		if (*s == c)
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013d5:	74 0e                	je     8013e5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013d7:	ff 45 08             	incl   0x8(%ebp)
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8a 00                	mov    (%eax),%al
  8013df:	84 c0                	test   %al,%al
  8013e1:	75 ea                	jne    8013cd <strfind+0xe>
  8013e3:	eb 01                	jmp    8013e6 <strfind+0x27>
		if (*s == c)
			break;
  8013e5:	90                   	nop
	return (char *) s;
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013e9:	c9                   	leave  
  8013ea:	c3                   	ret    

008013eb <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013eb:	55                   	push   %ebp
  8013ec:	89 e5                	mov    %esp,%ebp
  8013ee:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013fb:	76 63                	jbe    801460 <memset+0x75>
		uint64 data_block = c;
  8013fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801400:	99                   	cltd   
  801401:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801404:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801407:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80140a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80140d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801411:	c1 e0 08             	shl    $0x8,%eax
  801414:	09 45 f0             	or     %eax,-0x10(%ebp)
  801417:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80141a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80141d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801420:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801424:	c1 e0 10             	shl    $0x10,%eax
  801427:	09 45 f0             	or     %eax,-0x10(%ebp)
  80142a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80142d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801430:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801433:	89 c2                	mov    %eax,%edx
  801435:	b8 00 00 00 00       	mov    $0x0,%eax
  80143a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80143d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801440:	eb 18                	jmp    80145a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801442:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801445:	8d 41 08             	lea    0x8(%ecx),%eax
  801448:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80144b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80144e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801451:	89 01                	mov    %eax,(%ecx)
  801453:	89 51 04             	mov    %edx,0x4(%ecx)
  801456:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80145a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80145e:	77 e2                	ja     801442 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801460:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801464:	74 23                	je     801489 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801466:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801469:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80146c:	eb 0e                	jmp    80147c <memset+0x91>
			*p8++ = (uint8)c;
  80146e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801471:	8d 50 01             	lea    0x1(%eax),%edx
  801474:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801477:	8b 55 0c             	mov    0xc(%ebp),%edx
  80147a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80147c:	8b 45 10             	mov    0x10(%ebp),%eax
  80147f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801482:	89 55 10             	mov    %edx,0x10(%ebp)
  801485:	85 c0                	test   %eax,%eax
  801487:	75 e5                	jne    80146e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80148c:	c9                   	leave  
  80148d:	c3                   	ret    

0080148e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80148e:	55                   	push   %ebp
  80148f:	89 e5                	mov    %esp,%ebp
  801491:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801494:	8b 45 0c             	mov    0xc(%ebp),%eax
  801497:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014a4:	76 24                	jbe    8014ca <memcpy+0x3c>
		while(n >= 8){
  8014a6:	eb 1c                	jmp    8014c4 <memcpy+0x36>
			*d64 = *s64;
  8014a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ab:	8b 50 04             	mov    0x4(%eax),%edx
  8014ae:	8b 00                	mov    (%eax),%eax
  8014b0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014b3:	89 01                	mov    %eax,(%ecx)
  8014b5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014b8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014bc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014c0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014c4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014c8:	77 de                	ja     8014a8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014ca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ce:	74 31                	je     801501 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014dc:	eb 16                	jmp    8014f4 <memcpy+0x66>
			*d8++ = *s8++;
  8014de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014e1:	8d 50 01             	lea    0x1(%eax),%edx
  8014e4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ea:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014ed:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014f0:	8a 12                	mov    (%edx),%dl
  8014f2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8014fd:	85 c0                	test   %eax,%eax
  8014ff:	75 dd                	jne    8014de <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801504:	c9                   	leave  
  801505:	c3                   	ret    

00801506 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
  801509:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80150c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801518:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80151e:	73 50                	jae    801570 <memmove+0x6a>
  801520:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801523:	8b 45 10             	mov    0x10(%ebp),%eax
  801526:	01 d0                	add    %edx,%eax
  801528:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80152b:	76 43                	jbe    801570 <memmove+0x6a>
		s += n;
  80152d:	8b 45 10             	mov    0x10(%ebp),%eax
  801530:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801533:	8b 45 10             	mov    0x10(%ebp),%eax
  801536:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801539:	eb 10                	jmp    80154b <memmove+0x45>
			*--d = *--s;
  80153b:	ff 4d f8             	decl   -0x8(%ebp)
  80153e:	ff 4d fc             	decl   -0x4(%ebp)
  801541:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801544:	8a 10                	mov    (%eax),%dl
  801546:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801549:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80154b:	8b 45 10             	mov    0x10(%ebp),%eax
  80154e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801551:	89 55 10             	mov    %edx,0x10(%ebp)
  801554:	85 c0                	test   %eax,%eax
  801556:	75 e3                	jne    80153b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801558:	eb 23                	jmp    80157d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80155a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80155d:	8d 50 01             	lea    0x1(%eax),%edx
  801560:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801563:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801566:	8d 4a 01             	lea    0x1(%edx),%ecx
  801569:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80156c:	8a 12                	mov    (%edx),%dl
  80156e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801570:	8b 45 10             	mov    0x10(%ebp),%eax
  801573:	8d 50 ff             	lea    -0x1(%eax),%edx
  801576:	89 55 10             	mov    %edx,0x10(%ebp)
  801579:	85 c0                	test   %eax,%eax
  80157b:	75 dd                	jne    80155a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80157d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801580:	c9                   	leave  
  801581:	c3                   	ret    

00801582 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801582:	55                   	push   %ebp
  801583:	89 e5                	mov    %esp,%ebp
  801585:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801588:	8b 45 08             	mov    0x8(%ebp),%eax
  80158b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80158e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801591:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801594:	eb 2a                	jmp    8015c0 <memcmp+0x3e>
		if (*s1 != *s2)
  801596:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801599:	8a 10                	mov    (%eax),%dl
  80159b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80159e:	8a 00                	mov    (%eax),%al
  8015a0:	38 c2                	cmp    %al,%dl
  8015a2:	74 16                	je     8015ba <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a7:	8a 00                	mov    (%eax),%al
  8015a9:	0f b6 d0             	movzbl %al,%edx
  8015ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	0f b6 c0             	movzbl %al,%eax
  8015b4:	29 c2                	sub    %eax,%edx
  8015b6:	89 d0                	mov    %edx,%eax
  8015b8:	eb 18                	jmp    8015d2 <memcmp+0x50>
		s1++, s2++;
  8015ba:	ff 45 fc             	incl   -0x4(%ebp)
  8015bd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015c6:	89 55 10             	mov    %edx,0x10(%ebp)
  8015c9:	85 c0                	test   %eax,%eax
  8015cb:	75 c9                	jne    801596 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015cd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015d2:	c9                   	leave  
  8015d3:	c3                   	ret    

008015d4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015d4:	55                   	push   %ebp
  8015d5:	89 e5                	mov    %esp,%ebp
  8015d7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015da:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e0:	01 d0                	add    %edx,%eax
  8015e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015e5:	eb 15                	jmp    8015fc <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	8a 00                	mov    (%eax),%al
  8015ec:	0f b6 d0             	movzbl %al,%edx
  8015ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f2:	0f b6 c0             	movzbl %al,%eax
  8015f5:	39 c2                	cmp    %eax,%edx
  8015f7:	74 0d                	je     801606 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015f9:	ff 45 08             	incl   0x8(%ebp)
  8015fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801602:	72 e3                	jb     8015e7 <memfind+0x13>
  801604:	eb 01                	jmp    801607 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801606:	90                   	nop
	return (void *) s;
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80160a:	c9                   	leave  
  80160b:	c3                   	ret    

0080160c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
  80160f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801612:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801619:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801620:	eb 03                	jmp    801625 <strtol+0x19>
		s++;
  801622:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801625:	8b 45 08             	mov    0x8(%ebp),%eax
  801628:	8a 00                	mov    (%eax),%al
  80162a:	3c 20                	cmp    $0x20,%al
  80162c:	74 f4                	je     801622 <strtol+0x16>
  80162e:	8b 45 08             	mov    0x8(%ebp),%eax
  801631:	8a 00                	mov    (%eax),%al
  801633:	3c 09                	cmp    $0x9,%al
  801635:	74 eb                	je     801622 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801637:	8b 45 08             	mov    0x8(%ebp),%eax
  80163a:	8a 00                	mov    (%eax),%al
  80163c:	3c 2b                	cmp    $0x2b,%al
  80163e:	75 05                	jne    801645 <strtol+0x39>
		s++;
  801640:	ff 45 08             	incl   0x8(%ebp)
  801643:	eb 13                	jmp    801658 <strtol+0x4c>
	else if (*s == '-')
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	8a 00                	mov    (%eax),%al
  80164a:	3c 2d                	cmp    $0x2d,%al
  80164c:	75 0a                	jne    801658 <strtol+0x4c>
		s++, neg = 1;
  80164e:	ff 45 08             	incl   0x8(%ebp)
  801651:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801658:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165c:	74 06                	je     801664 <strtol+0x58>
  80165e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801662:	75 20                	jne    801684 <strtol+0x78>
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	8a 00                	mov    (%eax),%al
  801669:	3c 30                	cmp    $0x30,%al
  80166b:	75 17                	jne    801684 <strtol+0x78>
  80166d:	8b 45 08             	mov    0x8(%ebp),%eax
  801670:	40                   	inc    %eax
  801671:	8a 00                	mov    (%eax),%al
  801673:	3c 78                	cmp    $0x78,%al
  801675:	75 0d                	jne    801684 <strtol+0x78>
		s += 2, base = 16;
  801677:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80167b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801682:	eb 28                	jmp    8016ac <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801684:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801688:	75 15                	jne    80169f <strtol+0x93>
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	8a 00                	mov    (%eax),%al
  80168f:	3c 30                	cmp    $0x30,%al
  801691:	75 0c                	jne    80169f <strtol+0x93>
		s++, base = 8;
  801693:	ff 45 08             	incl   0x8(%ebp)
  801696:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80169d:	eb 0d                	jmp    8016ac <strtol+0xa0>
	else if (base == 0)
  80169f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a3:	75 07                	jne    8016ac <strtol+0xa0>
		base = 10;
  8016a5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	8a 00                	mov    (%eax),%al
  8016b1:	3c 2f                	cmp    $0x2f,%al
  8016b3:	7e 19                	jle    8016ce <strtol+0xc2>
  8016b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b8:	8a 00                	mov    (%eax),%al
  8016ba:	3c 39                	cmp    $0x39,%al
  8016bc:	7f 10                	jg     8016ce <strtol+0xc2>
			dig = *s - '0';
  8016be:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c1:	8a 00                	mov    (%eax),%al
  8016c3:	0f be c0             	movsbl %al,%eax
  8016c6:	83 e8 30             	sub    $0x30,%eax
  8016c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016cc:	eb 42                	jmp    801710 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d1:	8a 00                	mov    (%eax),%al
  8016d3:	3c 60                	cmp    $0x60,%al
  8016d5:	7e 19                	jle    8016f0 <strtol+0xe4>
  8016d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016da:	8a 00                	mov    (%eax),%al
  8016dc:	3c 7a                	cmp    $0x7a,%al
  8016de:	7f 10                	jg     8016f0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e3:	8a 00                	mov    (%eax),%al
  8016e5:	0f be c0             	movsbl %al,%eax
  8016e8:	83 e8 57             	sub    $0x57,%eax
  8016eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016ee:	eb 20                	jmp    801710 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f3:	8a 00                	mov    (%eax),%al
  8016f5:	3c 40                	cmp    $0x40,%al
  8016f7:	7e 39                	jle    801732 <strtol+0x126>
  8016f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fc:	8a 00                	mov    (%eax),%al
  8016fe:	3c 5a                	cmp    $0x5a,%al
  801700:	7f 30                	jg     801732 <strtol+0x126>
			dig = *s - 'A' + 10;
  801702:	8b 45 08             	mov    0x8(%ebp),%eax
  801705:	8a 00                	mov    (%eax),%al
  801707:	0f be c0             	movsbl %al,%eax
  80170a:	83 e8 37             	sub    $0x37,%eax
  80170d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801710:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801713:	3b 45 10             	cmp    0x10(%ebp),%eax
  801716:	7d 19                	jge    801731 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801718:	ff 45 08             	incl   0x8(%ebp)
  80171b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801722:	89 c2                	mov    %eax,%edx
  801724:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801727:	01 d0                	add    %edx,%eax
  801729:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80172c:	e9 7b ff ff ff       	jmp    8016ac <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801731:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801732:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801736:	74 08                	je     801740 <strtol+0x134>
		*endptr = (char *) s;
  801738:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173b:	8b 55 08             	mov    0x8(%ebp),%edx
  80173e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801740:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801744:	74 07                	je     80174d <strtol+0x141>
  801746:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801749:	f7 d8                	neg    %eax
  80174b:	eb 03                	jmp    801750 <strtol+0x144>
  80174d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801750:	c9                   	leave  
  801751:	c3                   	ret    

00801752 <ltostr>:

void
ltostr(long value, char *str)
{
  801752:	55                   	push   %ebp
  801753:	89 e5                	mov    %esp,%ebp
  801755:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801758:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80175f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801766:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80176a:	79 13                	jns    80177f <ltostr+0x2d>
	{
		neg = 1;
  80176c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801773:	8b 45 0c             	mov    0xc(%ebp),%eax
  801776:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801779:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80177c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801787:	99                   	cltd   
  801788:	f7 f9                	idiv   %ecx
  80178a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80178d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801790:	8d 50 01             	lea    0x1(%eax),%edx
  801793:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801796:	89 c2                	mov    %eax,%edx
  801798:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179b:	01 d0                	add    %edx,%eax
  80179d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017a0:	83 c2 30             	add    $0x30,%edx
  8017a3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017a5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017a8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017ad:	f7 e9                	imul   %ecx
  8017af:	c1 fa 02             	sar    $0x2,%edx
  8017b2:	89 c8                	mov    %ecx,%eax
  8017b4:	c1 f8 1f             	sar    $0x1f,%eax
  8017b7:	29 c2                	sub    %eax,%edx
  8017b9:	89 d0                	mov    %edx,%eax
  8017bb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017be:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017c2:	75 bb                	jne    80177f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017c4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017ce:	48                   	dec    %eax
  8017cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017d6:	74 3d                	je     801815 <ltostr+0xc3>
		start = 1 ;
  8017d8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017df:	eb 34                	jmp    801815 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e7:	01 d0                	add    %edx,%eax
  8017e9:	8a 00                	mov    (%eax),%al
  8017eb:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f4:	01 c2                	add    %eax,%edx
  8017f6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fc:	01 c8                	add    %ecx,%eax
  8017fe:	8a 00                	mov    (%eax),%al
  801800:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801802:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801805:	8b 45 0c             	mov    0xc(%ebp),%eax
  801808:	01 c2                	add    %eax,%edx
  80180a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80180d:	88 02                	mov    %al,(%edx)
		start++ ;
  80180f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801812:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801815:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801818:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80181b:	7c c4                	jl     8017e1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80181d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801820:	8b 45 0c             	mov    0xc(%ebp),%eax
  801823:	01 d0                	add    %edx,%eax
  801825:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801828:	90                   	nop
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
  80182e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801831:	ff 75 08             	pushl  0x8(%ebp)
  801834:	e8 c4 f9 ff ff       	call   8011fd <strlen>
  801839:	83 c4 04             	add    $0x4,%esp
  80183c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80183f:	ff 75 0c             	pushl  0xc(%ebp)
  801842:	e8 b6 f9 ff ff       	call   8011fd <strlen>
  801847:	83 c4 04             	add    $0x4,%esp
  80184a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80184d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801854:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80185b:	eb 17                	jmp    801874 <strcconcat+0x49>
		final[s] = str1[s] ;
  80185d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801860:	8b 45 10             	mov    0x10(%ebp),%eax
  801863:	01 c2                	add    %eax,%edx
  801865:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801868:	8b 45 08             	mov    0x8(%ebp),%eax
  80186b:	01 c8                	add    %ecx,%eax
  80186d:	8a 00                	mov    (%eax),%al
  80186f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801871:	ff 45 fc             	incl   -0x4(%ebp)
  801874:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801877:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80187a:	7c e1                	jl     80185d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80187c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801883:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80188a:	eb 1f                	jmp    8018ab <strcconcat+0x80>
		final[s++] = str2[i] ;
  80188c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80188f:	8d 50 01             	lea    0x1(%eax),%edx
  801892:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801895:	89 c2                	mov    %eax,%edx
  801897:	8b 45 10             	mov    0x10(%ebp),%eax
  80189a:	01 c2                	add    %eax,%edx
  80189c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80189f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a2:	01 c8                	add    %ecx,%eax
  8018a4:	8a 00                	mov    (%eax),%al
  8018a6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018a8:	ff 45 f8             	incl   -0x8(%ebp)
  8018ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ae:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018b1:	7c d9                	jl     80188c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b9:	01 d0                	add    %edx,%eax
  8018bb:	c6 00 00             	movb   $0x0,(%eax)
}
  8018be:	90                   	nop
  8018bf:	c9                   	leave  
  8018c0:	c3                   	ret    

008018c1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018c1:	55                   	push   %ebp
  8018c2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d0:	8b 00                	mov    (%eax),%eax
  8018d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8018dc:	01 d0                	add    %edx,%eax
  8018de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018e4:	eb 0c                	jmp    8018f2 <strsplit+0x31>
			*string++ = 0;
  8018e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e9:	8d 50 01             	lea    0x1(%eax),%edx
  8018ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8018ef:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f5:	8a 00                	mov    (%eax),%al
  8018f7:	84 c0                	test   %al,%al
  8018f9:	74 18                	je     801913 <strsplit+0x52>
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	8a 00                	mov    (%eax),%al
  801900:	0f be c0             	movsbl %al,%eax
  801903:	50                   	push   %eax
  801904:	ff 75 0c             	pushl  0xc(%ebp)
  801907:	e8 83 fa ff ff       	call   80138f <strchr>
  80190c:	83 c4 08             	add    $0x8,%esp
  80190f:	85 c0                	test   %eax,%eax
  801911:	75 d3                	jne    8018e6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801913:	8b 45 08             	mov    0x8(%ebp),%eax
  801916:	8a 00                	mov    (%eax),%al
  801918:	84 c0                	test   %al,%al
  80191a:	74 5a                	je     801976 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80191c:	8b 45 14             	mov    0x14(%ebp),%eax
  80191f:	8b 00                	mov    (%eax),%eax
  801921:	83 f8 0f             	cmp    $0xf,%eax
  801924:	75 07                	jne    80192d <strsplit+0x6c>
		{
			return 0;
  801926:	b8 00 00 00 00       	mov    $0x0,%eax
  80192b:	eb 66                	jmp    801993 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80192d:	8b 45 14             	mov    0x14(%ebp),%eax
  801930:	8b 00                	mov    (%eax),%eax
  801932:	8d 48 01             	lea    0x1(%eax),%ecx
  801935:	8b 55 14             	mov    0x14(%ebp),%edx
  801938:	89 0a                	mov    %ecx,(%edx)
  80193a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801941:	8b 45 10             	mov    0x10(%ebp),%eax
  801944:	01 c2                	add    %eax,%edx
  801946:	8b 45 08             	mov    0x8(%ebp),%eax
  801949:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80194b:	eb 03                	jmp    801950 <strsplit+0x8f>
			string++;
  80194d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	8a 00                	mov    (%eax),%al
  801955:	84 c0                	test   %al,%al
  801957:	74 8b                	je     8018e4 <strsplit+0x23>
  801959:	8b 45 08             	mov    0x8(%ebp),%eax
  80195c:	8a 00                	mov    (%eax),%al
  80195e:	0f be c0             	movsbl %al,%eax
  801961:	50                   	push   %eax
  801962:	ff 75 0c             	pushl  0xc(%ebp)
  801965:	e8 25 fa ff ff       	call   80138f <strchr>
  80196a:	83 c4 08             	add    $0x8,%esp
  80196d:	85 c0                	test   %eax,%eax
  80196f:	74 dc                	je     80194d <strsplit+0x8c>
			string++;
	}
  801971:	e9 6e ff ff ff       	jmp    8018e4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801976:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801977:	8b 45 14             	mov    0x14(%ebp),%eax
  80197a:	8b 00                	mov    (%eax),%eax
  80197c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801983:	8b 45 10             	mov    0x10(%ebp),%eax
  801986:	01 d0                	add    %edx,%eax
  801988:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80198e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801993:	c9                   	leave  
  801994:	c3                   	ret    

00801995 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801995:	55                   	push   %ebp
  801996:	89 e5                	mov    %esp,%ebp
  801998:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80199b:	8b 45 08             	mov    0x8(%ebp),%eax
  80199e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019a8:	eb 4a                	jmp    8019f4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019aa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b0:	01 c2                	add    %eax,%edx
  8019b2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b8:	01 c8                	add    %ecx,%eax
  8019ba:	8a 00                	mov    (%eax),%al
  8019bc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c4:	01 d0                	add    %edx,%eax
  8019c6:	8a 00                	mov    (%eax),%al
  8019c8:	3c 40                	cmp    $0x40,%al
  8019ca:	7e 25                	jle    8019f1 <str2lower+0x5c>
  8019cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d2:	01 d0                	add    %edx,%eax
  8019d4:	8a 00                	mov    (%eax),%al
  8019d6:	3c 5a                	cmp    $0x5a,%al
  8019d8:	7f 17                	jg     8019f1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e0:	01 d0                	add    %edx,%eax
  8019e2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e8:	01 ca                	add    %ecx,%edx
  8019ea:	8a 12                	mov    (%edx),%dl
  8019ec:	83 c2 20             	add    $0x20,%edx
  8019ef:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019f1:	ff 45 fc             	incl   -0x4(%ebp)
  8019f4:	ff 75 0c             	pushl  0xc(%ebp)
  8019f7:	e8 01 f8 ff ff       	call   8011fd <strlen>
  8019fc:	83 c4 04             	add    $0x4,%esp
  8019ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a02:	7f a6                	jg     8019aa <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a04:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a07:	c9                   	leave  
  801a08:	c3                   	ret    

00801a09 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801a09:	55                   	push   %ebp
  801a0a:	89 e5                	mov    %esp,%ebp
  801a0c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a0f:	a1 10 40 80 00       	mov    0x804010,%eax
  801a14:	85 c0                	test   %eax,%eax
  801a16:	74 2d                	je     801a45 <uheap_init+0x3c>
	{
		buddy_init();
  801a18:	e8 e9 0d 00 00       	call   802806 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a1d:	e8 93 0c 00 00       	call   8026b5 <sys_get_uheap_strategy>
  801a22:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801a27:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801a2e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a31:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801a38:	00 00 80 
		__firstTimeFlag = 0;
  801a3b:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801a42:	00 00 00 
	}
}
  801a45:	90                   	nop
  801a46:	c9                   	leave  
  801a47:	c3                   	ret    

00801a48 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801a48:	55                   	push   %ebp
  801a49:	89 e5                	mov    %esp,%ebp
  801a4b:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a51:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801a54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a57:	05 00 00 00 80       	add    $0x80000000,%eax
  801a5c:	c1 e8 0c             	shr    $0xc,%eax
  801a5f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801a62:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6d:	05 00 00 08 00       	add    $0x80000,%eax
  801a72:	c1 e0 0c             	shl    $0xc,%eax
}
  801a75:	5d                   	pop    %ebp
  801a76:	c3                   	ret    

00801a77 <uremgap>:

void uremgap(uint32 curgap)
{
  801a77:	55                   	push   %ebp
  801a78:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a84:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801a89:	74 1d                	je     801aa8 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a95:	8b 55 08             	mov    0x8(%ebp),%edx
  801a98:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801a9f:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801aa6:	eb 0f                	jmp    801ab7 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ab2:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aba:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ac1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ac6:	74 1d                	je     801ae5 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  801acb:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ad2:	8b 55 08             	mov    0x8(%ebp),%edx
  801ad5:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801adc:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801ae3:	eb 0f                	jmp    801af4 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801aef:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801af4:	8b 45 08             	mov    0x8(%ebp),%eax
  801af7:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801afe:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801b02:	8b 45 08             	mov    0x8(%ebp),%eax
  801b05:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
  801b0c:	00 00 00 a0 
}
  801b10:	90                   	nop
  801b11:	5d                   	pop    %ebp
  801b12:	c3                   	ret    

00801b13 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801b13:	55                   	push   %ebp
  801b14:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801b16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b19:	8b 55 08             	mov    0x8(%ebp),%edx
  801b1c:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  801b23:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801b2a:	75 1a                	jne    801b46 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801b2c:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801b32:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b35:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  801b3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b3f:	a3 08 40 80 00       	mov    %eax,0x804008
  801b44:	eb 21                	jmp    801b67 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801b46:	8b 45 08             	mov    0x8(%ebp),%eax
  801b49:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  801b50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b53:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  801b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b60:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801b67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6a:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b71:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b76:	74 16                	je     801b8e <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801b78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b82:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b85:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801b8c:	eb 08                	jmp    801b96 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801b8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b91:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801b96:	90                   	nop
  801b97:	5d                   	pop    %ebp
  801b98:	c3                   	ret    

00801b99 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801b99:	55                   	push   %ebp
  801b9a:	89 e5                	mov    %esp,%ebp
  801b9c:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801b9f:	83 ec 0c             	sub    $0xc,%esp
  801ba2:	68 00 10 00 00       	push   $0x1000
  801ba7:	e8 7b 00 00 00       	call   801c27 <malloc>
  801bac:	83 c4 10             	add    $0x10,%esp
  801baf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801bb2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bb6:	75 07                	jne    801bbf <create_buddy_space+0x26>
  801bb8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bbd:	eb 22                	jmp    801be1 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801bbf:	83 ec 0c             	sub    $0xc,%esp
  801bc2:	ff 75 f4             	pushl  -0xc(%ebp)
  801bc5:	e8 7e fe ff ff       	call   801a48 <ugetindex>
  801bca:	83 c4 10             	add    $0x10,%esp
  801bcd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801bd0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bd3:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
  801bda:	01 00 00 00 
	return va;
  801bde:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801be1:	c9                   	leave  
  801be2:	c3                   	ret    

00801be3 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801be3:	55                   	push   %ebp
  801be4:	89 e5                	mov    %esp,%ebp
  801be6:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801be9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801bef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801bf7:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801bfa:	ff 75 08             	pushl  0x8(%ebp)
  801bfd:	e8 46 fe ff ff       	call   801a48 <ugetindex>
  801c02:	83 c4 04             	add    $0x4,%esp
  801c05:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801c08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c0b:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  801c12:	00 00 00 00 
	free(va);
  801c16:	83 ec 0c             	sub    $0xc,%esp
  801c19:	ff 75 08             	pushl  0x8(%ebp)
  801c1c:	e8 50 02 00 00       	call   801e71 <free>
  801c21:	83 c4 10             	add    $0x10,%esp
}
  801c24:	90                   	nop
  801c25:	c9                   	leave  
  801c26:	c3                   	ret    

00801c27 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801c27:	55                   	push   %ebp
  801c28:	89 e5                	mov    %esp,%ebp
  801c2a:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c2d:	e8 d7 fd ff ff       	call   801a09 <uheap_init>
	if (size == 0) return NULL ;
  801c32:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c36:	75 0a                	jne    801c42 <malloc+0x1b>
  801c38:	b8 00 00 00 00       	mov    $0x0,%eax
  801c3d:	e9 2d 02 00 00       	jmp    801e6f <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c42:	8b 45 08             	mov    0x8(%ebp),%eax
  801c45:	83 c0 0a             	add    $0xa,%eax
  801c48:	3d 00 08 00 00       	cmp    $0x800,%eax
  801c4d:	77 13                	ja     801c62 <malloc+0x3b>
  801c4f:	83 ec 0c             	sub    $0xc,%esp
  801c52:	ff 75 08             	pushl  0x8(%ebp)
  801c55:	e8 66 0c 00 00       	call   8028c0 <alloc_block>
  801c5a:	83 c4 10             	add    $0x10,%esp
  801c5d:	e9 0d 02 00 00       	jmp    801e6f <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801c62:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801c69:	8b 55 08             	mov    0x8(%ebp),%edx
  801c6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c6f:	01 d0                	add    %edx,%eax
  801c71:	48                   	dec    %eax
  801c72:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c78:	ba 00 00 00 00       	mov    $0x0,%edx
  801c7d:	f7 75 ec             	divl   -0x14(%ebp)
  801c80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c83:	29 d0                	sub    %edx,%eax
  801c85:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c88:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c8f:	76 0a                	jbe    801c9b <malloc+0x74>
  801c91:	b8 00 00 00 00       	mov    $0x0,%eax
  801c96:	e9 d4 01 00 00       	jmp    801e6f <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801c9b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ca2:	a1 08 40 80 00       	mov    0x804008,%eax
  801ca7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801caa:	eb 4b                	jmp    801cf7 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801cac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801caf:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cb6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cb9:	75 08                	jne    801cc3 <malloc+0x9c>
			mx = cur;
  801cbb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801cc1:	eb 3d                	jmp    801d00 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801cc3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cca:	74 18                	je     801ce4 <malloc+0xbd>
  801ccc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ccf:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801cd6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd9:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ce0:	39 c2                	cmp    %eax,%edx
  801ce2:	73 06                	jae    801cea <malloc+0xc3>
  801ce4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801cea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ced:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801cf4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801cf7:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801cfe:	75 ac                	jne    801cac <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801d00:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d07:	0f 84 a3 00 00 00    	je     801db0 <malloc+0x189>
  801d0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d10:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801d17:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d1a:	0f 86 90 00 00 00    	jbe    801db0 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801d20:	83 ec 0c             	sub    $0xc,%esp
  801d23:	ff 75 f0             	pushl  -0x10(%ebp)
  801d26:	e8 3c fd ff ff       	call   801a67 <ugetaddr>
  801d2b:	83 c4 10             	add    $0x10,%esp
  801d2e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d31:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d34:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801d3b:	2b 45 08             	sub    0x8(%ebp),%eax
  801d3e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d41:	8b 45 08             	mov    0x8(%ebp),%eax
  801d44:	c1 e8 0c             	shr    $0xc,%eax
  801d47:	89 c2                	mov    %eax,%edx
  801d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4c:	01 d0                	add    %edx,%eax
  801d4e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d54:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801d5b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d5e:	83 ec 0c             	sub    $0xc,%esp
  801d61:	ff 75 f0             	pushl  -0x10(%ebp)
  801d64:	e8 0e fd ff ff       	call   801a77 <uremgap>
  801d69:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6f:	8b 55 08             	mov    0x8(%ebp),%edx
  801d72:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  801d79:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d7c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d7f:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801d86:	83 ec 08             	sub    $0x8,%esp
  801d89:	ff 75 dc             	pushl  -0x24(%ebp)
  801d8c:	ff 75 d8             	pushl  -0x28(%ebp)
  801d8f:	e8 7f fd ff ff       	call   801b13 <uaddgap>
  801d94:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d97:	83 ec 08             	sub    $0x8,%esp
  801d9a:	ff 75 08             	pushl  0x8(%ebp)
  801d9d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801da0:	e8 45 0a 00 00       	call   8027ea <sys_allocate_user_mem>
  801da5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801da8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dab:	e9 bf 00 00 00       	jmp    801e6f <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801db0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801db7:	74 51                	je     801e0a <malloc+0x1e3>
  801db9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dbc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801dc3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dc6:	75 42                	jne    801e0a <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801dc8:	83 ec 0c             	sub    $0xc,%esp
  801dcb:	ff 75 f0             	pushl  -0x10(%ebp)
  801dce:	e8 94 fc ff ff       	call   801a67 <ugetaddr>
  801dd3:	83 c4 10             	add    $0x10,%esp
  801dd6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801dd9:	83 ec 0c             	sub    $0xc,%esp
  801ddc:	ff 75 f0             	pushl  -0x10(%ebp)
  801ddf:	e8 93 fc ff ff       	call   801a77 <uremgap>
  801de4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801de7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dea:	8b 55 08             	mov    0x8(%ebp),%edx
  801ded:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801df4:	83 ec 08             	sub    $0x8,%esp
  801df7:	ff 75 08             	pushl  0x8(%ebp)
  801dfa:	ff 75 d4             	pushl  -0x2c(%ebp)
  801dfd:	e8 e8 09 00 00       	call   8027ea <sys_allocate_user_mem>
  801e02:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e05:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e08:	eb 65                	jmp    801e6f <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801e0a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e0f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e14:	29 c2                	sub    %eax,%edx
  801e16:	89 d0                	mov    %edx,%eax
  801e18:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e1b:	73 07                	jae    801e24 <malloc+0x1fd>
  801e1d:	b8 00 00 00 00       	mov    $0x0,%eax
  801e22:	eb 4b                	jmp    801e6f <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801e24:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e29:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801e2c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e2f:	83 ec 0c             	sub    $0xc,%esp
  801e32:	50                   	push   %eax
  801e33:	e8 10 fc ff ff       	call   801a48 <ugetindex>
  801e38:	83 c4 10             	add    $0x10,%esp
  801e3b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e41:	8b 55 08             	mov    0x8(%ebp),%edx
  801e44:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801e4b:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801e51:	8b 45 08             	mov    0x8(%ebp),%eax
  801e54:	01 d0                	add    %edx,%eax
  801e56:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801e5b:	83 ec 08             	sub    $0x8,%esp
  801e5e:	ff 75 08             	pushl  0x8(%ebp)
  801e61:	ff 75 d0             	pushl  -0x30(%ebp)
  801e64:	e8 81 09 00 00       	call   8027ea <sys_allocate_user_mem>
  801e69:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e6c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e6f:	c9                   	leave  
  801e70:	c3                   	ret    

00801e71 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e71:	55                   	push   %ebp
  801e72:	89 e5                	mov    %esp,%ebp
  801e74:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e77:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e80:	85 c0                	test   %eax,%eax
  801e82:	0f 89 fd 01 00 00    	jns    802085 <free+0x214>
  801e88:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e8d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e90:	0f 83 ef 01 00 00    	jae    802085 <free+0x214>
  801e96:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e9a:	0f 84 e5 01 00 00    	je     802085 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801ea0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ea3:	50                   	push   %eax
  801ea4:	e8 9f fb ff ff       	call   801a48 <ugetindex>
  801ea9:	83 c4 04             	add    $0x4,%esp
  801eac:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801eaf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb2:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801eb9:	85 c0                	test   %eax,%eax
  801ebb:	74 13                	je     801ed0 <free+0x5f>
		free_block(virtual_address);
  801ebd:	83 ec 0c             	sub    $0xc,%esp
  801ec0:	ff 75 08             	pushl  0x8(%ebp)
  801ec3:	e8 ae 0e 00 00       	call   802d76 <free_block>
  801ec8:	83 c4 10             	add    $0x10,%esp
		return;
  801ecb:	e9 b9 01 00 00       	jmp    802089 <free+0x218>
	}
	uint32 size = usz[index];
  801ed0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ed3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801eda:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801edd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ee0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ee3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801eea:	a1 08 40 80 00       	mov    0x804008,%eax
  801eef:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ef2:	eb 1b                	jmp    801f0f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ef4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801efa:	73 1e                	jae    801f1a <free+0xa9>
  801efc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eff:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801f02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f05:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f0f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f16:	75 dc                	jne    801ef4 <free+0x83>
  801f18:	eb 01                	jmp    801f1b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801f1a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801f1b:	83 ec 08             	sub    $0x8,%esp
  801f1e:	ff 75 e0             	pushl  -0x20(%ebp)
  801f21:	ff 75 f0             	pushl  -0x10(%ebp)
  801f24:	e8 ea fb ff ff       	call   801b13 <uaddgap>
  801f29:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801f2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f36:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3c:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801f43:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f46:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f4d:	74 55                	je     801fa4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f4f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f52:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f59:	c1 e8 0c             	shr    $0xc,%eax
  801f5c:	89 c2                	mov    %eax,%edx
  801f5e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f61:	01 d0                	add    %edx,%eax
  801f63:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f66:	75 3c                	jne    801fa4 <free+0x133>
			usz[cur] += usz[nxt];
  801f68:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f6b:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801f72:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f75:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f7c:	01 c2                	add    %eax,%edx
  801f7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f81:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801f88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f8b:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801f92:	00 00 00 00 
			uremgap(nxt);
  801f96:	83 ec 0c             	sub    $0xc,%esp
  801f99:	ff 75 dc             	pushl  -0x24(%ebp)
  801f9c:	e8 d6 fa ff ff       	call   801a77 <uremgap>
  801fa1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801fa4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801fab:	74 5b                	je     802008 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801fad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fb0:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801fb7:	c1 e8 0c             	shr    $0xc,%eax
  801fba:	89 c2                	mov    %eax,%edx
  801fbc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fbf:	01 d0                	add    %edx,%eax
  801fc1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fc4:	75 42                	jne    802008 <free+0x197>
			usz[prv] += usz[cur];
  801fc6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fc9:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801fd0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801fda:	01 c2                	add    %eax,%edx
  801fdc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fdf:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801fe6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe9:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801ff0:	00 00 00 00 
			uremgap(cur);
  801ff4:	83 ec 0c             	sub    $0xc,%esp
  801ff7:	ff 75 e0             	pushl  -0x20(%ebp)
  801ffa:	e8 78 fa ff ff       	call   801a77 <uremgap>
  801fff:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802002:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802005:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802008:	83 ec 08             	sub    $0x8,%esp
  80200b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80200e:	ff 75 ec             	pushl  -0x14(%ebp)
  802011:	e8 b8 07 00 00       	call   8027ce <sys_free_user_mem>
  802016:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802019:	eb 5c                	jmp    802077 <free+0x206>
		uint32 tmp = ULastGap;
  80201b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802020:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802023:	83 ec 0c             	sub    $0xc,%esp
  802026:	ff 75 d4             	pushl  -0x2c(%ebp)
  802029:	e8 39 fa ff ff       	call   801a67 <ugetaddr>
  80202e:	83 c4 10             	add    $0x10,%esp
  802031:	89 c2                	mov    %eax,%edx
  802033:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802036:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80203d:	01 c2                	add    %eax,%edx
  80203f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802044:	39 c2                	cmp    %eax,%edx
  802046:	75 40                	jne    802088 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802048:	83 ec 0c             	sub    $0xc,%esp
  80204b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80204e:	e8 14 fa ff ff       	call   801a67 <ugetaddr>
  802053:	83 c4 10             	add    $0x10,%esp
  802056:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  80205b:	83 ec 0c             	sub    $0xc,%esp
  80205e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802061:	e8 11 fa ff ff       	call   801a77 <uremgap>
  802066:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802069:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80206c:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  802073:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802077:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80207c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802081:	75 98                	jne    80201b <free+0x1aa>
  802083:	eb 04                	jmp    802089 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802085:	90                   	nop
  802086:	eb 01                	jmp    802089 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802088:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802089:	c9                   	leave  
  80208a:	c3                   	ret    

0080208b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80208b:	55                   	push   %ebp
  80208c:	89 e5                	mov    %esp,%ebp
  80208e:	83 ec 38             	sub    $0x38,%esp
  802091:	8b 45 10             	mov    0x10(%ebp),%eax
  802094:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802097:	e8 6d f9 ff ff       	call   801a09 <uheap_init>
	if (size == 0) return NULL ;
  80209c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020a0:	75 0a                	jne    8020ac <smalloc+0x21>
  8020a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8020a7:	e9 93 00 00 00       	jmp    80213f <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8020ac:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8020b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b9:	01 d0                	add    %edx,%eax
  8020bb:	48                   	dec    %eax
  8020bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020c2:	ba 00 00 00 00       	mov    $0x0,%edx
  8020c7:	f7 75 f4             	divl   -0xc(%ebp)
  8020ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020cd:	29 d0                	sub    %edx,%eax
  8020cf:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020d2:	83 ec 0c             	sub    $0xc,%esp
  8020d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8020d8:	e8 4a fb ff ff       	call   801c27 <malloc>
  8020dd:	83 c4 10             	add    $0x10,%esp
  8020e0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020e3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020e7:	75 07                	jne    8020f0 <smalloc+0x65>
  8020e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8020ee:	eb 4f                	jmp    80213f <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020f0:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020f4:	ff 75 e8             	pushl  -0x18(%ebp)
  8020f7:	50                   	push   %eax
  8020f8:	ff 75 0c             	pushl  0xc(%ebp)
  8020fb:	ff 75 08             	pushl  0x8(%ebp)
  8020fe:	e8 87 03 00 00       	call   80248a <sys_create_shared_object>
  802103:	83 c4 10             	add    $0x10,%esp
  802106:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802109:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80210d:	7f 15                	jg     802124 <smalloc+0x99>
		free(va);
  80210f:	83 ec 0c             	sub    $0xc,%esp
  802112:	ff 75 e8             	pushl  -0x18(%ebp)
  802115:	e8 57 fd ff ff       	call   801e71 <free>
  80211a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80211d:	b8 00 00 00 00       	mov    $0x0,%eax
  802122:	eb 1b                	jmp    80213f <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802124:	83 ec 0c             	sub    $0xc,%esp
  802127:	ff 75 e8             	pushl  -0x18(%ebp)
  80212a:	e8 19 f9 ff ff       	call   801a48 <ugetindex>
  80212f:	83 c4 10             	add    $0x10,%esp
  802132:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802135:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  80213c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80213f:	c9                   	leave  
  802140:	c3                   	ret    

00802141 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802141:	55                   	push   %ebp
  802142:	89 e5                	mov    %esp,%ebp
  802144:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802147:	e8 bd f8 ff ff       	call   801a09 <uheap_init>
	//==============================================================
	int size = 0;
  80214c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802153:	8b 45 08             	mov    0x8(%ebp),%eax
  802156:	83 ec 04             	sub    $0x4,%esp
  802159:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80215c:	52                   	push   %edx
  80215d:	ff 75 0c             	pushl  0xc(%ebp)
  802160:	50                   	push   %eax
  802161:	e8 4e 03 00 00       	call   8024b4 <sys_get_share_info>
  802166:	83 c4 10             	add    $0x10,%esp
  802169:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80216c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802170:	7f 0a                	jg     80217c <sget+0x3b>
  802172:	b8 00 00 00 00       	mov    $0x0,%eax
  802177:	e9 91 00 00 00       	jmp    80220d <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80217c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802183:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802186:	89 c2                	mov    %eax,%edx
  802188:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80218b:	01 d0                	add    %edx,%eax
  80218d:	48                   	dec    %eax
  80218e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802191:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802194:	ba 00 00 00 00       	mov    $0x0,%edx
  802199:	f7 75 f0             	divl   -0x10(%ebp)
  80219c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80219f:	29 d0                	sub    %edx,%eax
  8021a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8021a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a7:	83 ec 0c             	sub    $0xc,%esp
  8021aa:	50                   	push   %eax
  8021ab:	e8 77 fa ff ff       	call   801c27 <malloc>
  8021b0:	83 c4 10             	add    $0x10,%esp
  8021b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8021b6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8021ba:	75 07                	jne    8021c3 <sget+0x82>
  8021bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8021c1:	eb 4a                	jmp    80220d <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8021c3:	83 ec 08             	sub    $0x8,%esp
  8021c6:	ff 75 e8             	pushl  -0x18(%ebp)
  8021c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8021cc:	e8 01 03 00 00       	call   8024d2 <sys_get_shared_object>
  8021d1:	83 c4 10             	add    $0x10,%esp
  8021d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8021d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021db:	74 15                	je     8021f2 <sget+0xb1>
		free(va);
  8021dd:	83 ec 0c             	sub    $0xc,%esp
  8021e0:	ff 75 e8             	pushl  -0x18(%ebp)
  8021e3:	e8 89 fc ff ff       	call   801e71 <free>
  8021e8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8021eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8021f0:	eb 1b                	jmp    80220d <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8021f2:	83 ec 0c             	sub    $0xc,%esp
  8021f5:	ff 75 e8             	pushl  -0x18(%ebp)
  8021f8:	e8 4b f8 ff ff       	call   801a48 <ugetindex>
  8021fd:	83 c4 10             	add    $0x10,%esp
  802200:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802203:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  80220a:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80220d:	c9                   	leave  
  80220e:	c3                   	ret    

0080220f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80220f:	55                   	push   %ebp
  802210:	89 e5                	mov    %esp,%ebp
  802212:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802215:	8b 45 08             	mov    0x8(%ebp),%eax
  802218:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80221b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221e:	85 c0                	test   %eax,%eax
  802220:	79 6b                	jns    80228d <sfree+0x7e>
  802222:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802227:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80222a:	73 61                	jae    80228d <sfree+0x7e>
  80222c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80222f:	25 ff 0f 00 00       	and    $0xfff,%eax
  802234:	85 c0                	test   %eax,%eax
  802236:	75 55                	jne    80228d <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802238:	ff 75 08             	pushl  0x8(%ebp)
  80223b:	e8 08 f8 ff ff       	call   801a48 <ugetindex>
  802240:	83 c4 04             	add    $0x4,%esp
  802243:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802246:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802249:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802250:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802253:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802257:	74 37                	je     802290 <sfree+0x81>
  802259:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80225c:	83 ec 08             	sub    $0x8,%esp
  80225f:	ff 75 08             	pushl  0x8(%ebp)
  802262:	50                   	push   %eax
  802263:	e8 87 02 00 00       	call   8024ef <sys_delete_shared_object>
  802268:	83 c4 10             	add    $0x10,%esp
  80226b:	85 c0                	test   %eax,%eax
  80226d:	75 21                	jne    802290 <sfree+0x81>
	Shared_ID[i]=0;
  80226f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802272:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802279:	00 00 00 00 
	free(virtual_address);
  80227d:	83 ec 0c             	sub    $0xc,%esp
  802280:	ff 75 08             	pushl  0x8(%ebp)
  802283:	e8 e9 fb ff ff       	call   801e71 <free>
  802288:	83 c4 10             	add    $0x10,%esp
  80228b:	eb 04                	jmp    802291 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80228d:	90                   	nop
  80228e:	eb 01                	jmp    802291 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802290:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802291:	c9                   	leave  
  802292:	c3                   	ret    

00802293 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802293:	55                   	push   %ebp
  802294:	89 e5                	mov    %esp,%ebp
  802296:	57                   	push   %edi
  802297:	56                   	push   %esi
  802298:	53                   	push   %ebx
  802299:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80229c:	8b 45 08             	mov    0x8(%ebp),%eax
  80229f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022a8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8022ab:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8022ae:	cd 30                	int    $0x30
  8022b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8022b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022b6:	83 c4 10             	add    $0x10,%esp
  8022b9:	5b                   	pop    %ebx
  8022ba:	5e                   	pop    %esi
  8022bb:	5f                   	pop    %edi
  8022bc:	5d                   	pop    %ebp
  8022bd:	c3                   	ret    

008022be <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
  8022c1:	83 ec 04             	sub    $0x4,%esp
  8022c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8022c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8022ca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022cd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8022d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d4:	6a 00                	push   $0x0
  8022d6:	51                   	push   %ecx
  8022d7:	52                   	push   %edx
  8022d8:	ff 75 0c             	pushl  0xc(%ebp)
  8022db:	50                   	push   %eax
  8022dc:	6a 00                	push   $0x0
  8022de:	e8 b0 ff ff ff       	call   802293 <syscall>
  8022e3:	83 c4 18             	add    $0x18,%esp
}
  8022e6:	90                   	nop
  8022e7:	c9                   	leave  
  8022e8:	c3                   	ret    

008022e9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8022e9:	55                   	push   %ebp
  8022ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8022ec:	6a 00                	push   $0x0
  8022ee:	6a 00                	push   $0x0
  8022f0:	6a 00                	push   $0x0
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 02                	push   $0x2
  8022f8:	e8 96 ff ff ff       	call   802293 <syscall>
  8022fd:	83 c4 18             	add    $0x18,%esp
}
  802300:	c9                   	leave  
  802301:	c3                   	ret    

00802302 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802302:	55                   	push   %ebp
  802303:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802305:	6a 00                	push   $0x0
  802307:	6a 00                	push   $0x0
  802309:	6a 00                	push   $0x0
  80230b:	6a 00                	push   $0x0
  80230d:	6a 00                	push   $0x0
  80230f:	6a 03                	push   $0x3
  802311:	e8 7d ff ff ff       	call   802293 <syscall>
  802316:	83 c4 18             	add    $0x18,%esp
}
  802319:	90                   	nop
  80231a:	c9                   	leave  
  80231b:	c3                   	ret    

0080231c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80231c:	55                   	push   %ebp
  80231d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 04                	push   $0x4
  80232b:	e8 63 ff ff ff       	call   802293 <syscall>
  802330:	83 c4 18             	add    $0x18,%esp
}
  802333:	90                   	nop
  802334:	c9                   	leave  
  802335:	c3                   	ret    

00802336 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802336:	55                   	push   %ebp
  802337:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80233c:	8b 45 08             	mov    0x8(%ebp),%eax
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	52                   	push   %edx
  802346:	50                   	push   %eax
  802347:	6a 08                	push   $0x8
  802349:	e8 45 ff ff ff       	call   802293 <syscall>
  80234e:	83 c4 18             	add    $0x18,%esp
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
  802356:	56                   	push   %esi
  802357:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802358:	8b 75 18             	mov    0x18(%ebp),%esi
  80235b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80235e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802361:	8b 55 0c             	mov    0xc(%ebp),%edx
  802364:	8b 45 08             	mov    0x8(%ebp),%eax
  802367:	56                   	push   %esi
  802368:	53                   	push   %ebx
  802369:	51                   	push   %ecx
  80236a:	52                   	push   %edx
  80236b:	50                   	push   %eax
  80236c:	6a 09                	push   $0x9
  80236e:	e8 20 ff ff ff       	call   802293 <syscall>
  802373:	83 c4 18             	add    $0x18,%esp
}
  802376:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802379:	5b                   	pop    %ebx
  80237a:	5e                   	pop    %esi
  80237b:	5d                   	pop    %ebp
  80237c:	c3                   	ret    

0080237d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80237d:	55                   	push   %ebp
  80237e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802380:	6a 00                	push   $0x0
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	ff 75 08             	pushl  0x8(%ebp)
  80238b:	6a 0a                	push   $0xa
  80238d:	e8 01 ff ff ff       	call   802293 <syscall>
  802392:	83 c4 18             	add    $0x18,%esp
}
  802395:	c9                   	leave  
  802396:	c3                   	ret    

00802397 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802397:	55                   	push   %ebp
  802398:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	ff 75 0c             	pushl  0xc(%ebp)
  8023a3:	ff 75 08             	pushl  0x8(%ebp)
  8023a6:	6a 0b                	push   $0xb
  8023a8:	e8 e6 fe ff ff       	call   802293 <syscall>
  8023ad:	83 c4 18             	add    $0x18,%esp
}
  8023b0:	c9                   	leave  
  8023b1:	c3                   	ret    

008023b2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8023b2:	55                   	push   %ebp
  8023b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 0c                	push   $0xc
  8023c1:	e8 cd fe ff ff       	call   802293 <syscall>
  8023c6:	83 c4 18             	add    $0x18,%esp
}
  8023c9:	c9                   	leave  
  8023ca:	c3                   	ret    

008023cb <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 0d                	push   $0xd
  8023da:	e8 b4 fe ff ff       	call   802293 <syscall>
  8023df:	83 c4 18             	add    $0x18,%esp
}
  8023e2:	c9                   	leave  
  8023e3:	c3                   	ret    

008023e4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8023e4:	55                   	push   %ebp
  8023e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8023e7:	6a 00                	push   $0x0
  8023e9:	6a 00                	push   $0x0
  8023eb:	6a 00                	push   $0x0
  8023ed:	6a 00                	push   $0x0
  8023ef:	6a 00                	push   $0x0
  8023f1:	6a 0e                	push   $0xe
  8023f3:	e8 9b fe ff ff       	call   802293 <syscall>
  8023f8:	83 c4 18             	add    $0x18,%esp
}
  8023fb:	c9                   	leave  
  8023fc:	c3                   	ret    

008023fd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8023fd:	55                   	push   %ebp
  8023fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802400:	6a 00                	push   $0x0
  802402:	6a 00                	push   $0x0
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	6a 0f                	push   $0xf
  80240c:	e8 82 fe ff ff       	call   802293 <syscall>
  802411:	83 c4 18             	add    $0x18,%esp
}
  802414:	c9                   	leave  
  802415:	c3                   	ret    

00802416 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802416:	55                   	push   %ebp
  802417:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802419:	6a 00                	push   $0x0
  80241b:	6a 00                	push   $0x0
  80241d:	6a 00                	push   $0x0
  80241f:	6a 00                	push   $0x0
  802421:	ff 75 08             	pushl  0x8(%ebp)
  802424:	6a 10                	push   $0x10
  802426:	e8 68 fe ff ff       	call   802293 <syscall>
  80242b:	83 c4 18             	add    $0x18,%esp
}
  80242e:	c9                   	leave  
  80242f:	c3                   	ret    

00802430 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802430:	55                   	push   %ebp
  802431:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802433:	6a 00                	push   $0x0
  802435:	6a 00                	push   $0x0
  802437:	6a 00                	push   $0x0
  802439:	6a 00                	push   $0x0
  80243b:	6a 00                	push   $0x0
  80243d:	6a 11                	push   $0x11
  80243f:	e8 4f fe ff ff       	call   802293 <syscall>
  802444:	83 c4 18             	add    $0x18,%esp
}
  802447:	90                   	nop
  802448:	c9                   	leave  
  802449:	c3                   	ret    

0080244a <sys_cputc>:

void
sys_cputc(const char c)
{
  80244a:	55                   	push   %ebp
  80244b:	89 e5                	mov    %esp,%ebp
  80244d:	83 ec 04             	sub    $0x4,%esp
  802450:	8b 45 08             	mov    0x8(%ebp),%eax
  802453:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802456:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	50                   	push   %eax
  802463:	6a 01                	push   $0x1
  802465:	e8 29 fe ff ff       	call   802293 <syscall>
  80246a:	83 c4 18             	add    $0x18,%esp
}
  80246d:	90                   	nop
  80246e:	c9                   	leave  
  80246f:	c3                   	ret    

00802470 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802470:	55                   	push   %ebp
  802471:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802473:	6a 00                	push   $0x0
  802475:	6a 00                	push   $0x0
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 14                	push   $0x14
  80247f:	e8 0f fe ff ff       	call   802293 <syscall>
  802484:	83 c4 18             	add    $0x18,%esp
}
  802487:	90                   	nop
  802488:	c9                   	leave  
  802489:	c3                   	ret    

0080248a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80248a:	55                   	push   %ebp
  80248b:	89 e5                	mov    %esp,%ebp
  80248d:	83 ec 04             	sub    $0x4,%esp
  802490:	8b 45 10             	mov    0x10(%ebp),%eax
  802493:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802496:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802499:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80249d:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a0:	6a 00                	push   $0x0
  8024a2:	51                   	push   %ecx
  8024a3:	52                   	push   %edx
  8024a4:	ff 75 0c             	pushl  0xc(%ebp)
  8024a7:	50                   	push   %eax
  8024a8:	6a 15                	push   $0x15
  8024aa:	e8 e4 fd ff ff       	call   802293 <syscall>
  8024af:	83 c4 18             	add    $0x18,%esp
}
  8024b2:	c9                   	leave  
  8024b3:	c3                   	ret    

008024b4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8024b4:	55                   	push   %ebp
  8024b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8024b7:	8b 55 10             	mov    0x10(%ebp),%edx
  8024ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	52                   	push   %edx
  8024c2:	50                   	push   %eax
  8024c3:	ff 75 08             	pushl  0x8(%ebp)
  8024c6:	6a 16                	push   $0x16
  8024c8:	e8 c6 fd ff ff       	call   802293 <syscall>
  8024cd:	83 c4 18             	add    $0x18,%esp
}
  8024d0:	c9                   	leave  
  8024d1:	c3                   	ret    

008024d2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8024d2:	55                   	push   %ebp
  8024d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024db:	6a 00                	push   $0x0
  8024dd:	6a 00                	push   $0x0
  8024df:	6a 00                	push   $0x0
  8024e1:	52                   	push   %edx
  8024e2:	50                   	push   %eax
  8024e3:	6a 17                	push   $0x17
  8024e5:	e8 a9 fd ff ff       	call   802293 <syscall>
  8024ea:	83 c4 18             	add    $0x18,%esp
}
  8024ed:	c9                   	leave  
  8024ee:	c3                   	ret    

008024ef <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8024ef:	55                   	push   %ebp
  8024f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	52                   	push   %edx
  8024ff:	50                   	push   %eax
  802500:	6a 18                	push   $0x18
  802502:	e8 8c fd ff ff       	call   802293 <syscall>
  802507:	83 c4 18             	add    $0x18,%esp
}
  80250a:	c9                   	leave  
  80250b:	c3                   	ret    

0080250c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80250c:	55                   	push   %ebp
  80250d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80250f:	8b 45 08             	mov    0x8(%ebp),%eax
  802512:	6a 00                	push   $0x0
  802514:	ff 75 14             	pushl  0x14(%ebp)
  802517:	ff 75 10             	pushl  0x10(%ebp)
  80251a:	ff 75 0c             	pushl  0xc(%ebp)
  80251d:	50                   	push   %eax
  80251e:	6a 19                	push   $0x19
  802520:	e8 6e fd ff ff       	call   802293 <syscall>
  802525:	83 c4 18             	add    $0x18,%esp
}
  802528:	c9                   	leave  
  802529:	c3                   	ret    

0080252a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80252a:	55                   	push   %ebp
  80252b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80252d:	8b 45 08             	mov    0x8(%ebp),%eax
  802530:	6a 00                	push   $0x0
  802532:	6a 00                	push   $0x0
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	50                   	push   %eax
  802539:	6a 1a                	push   $0x1a
  80253b:	e8 53 fd ff ff       	call   802293 <syscall>
  802540:	83 c4 18             	add    $0x18,%esp
}
  802543:	90                   	nop
  802544:	c9                   	leave  
  802545:	c3                   	ret    

00802546 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802546:	55                   	push   %ebp
  802547:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802549:	8b 45 08             	mov    0x8(%ebp),%eax
  80254c:	6a 00                	push   $0x0
  80254e:	6a 00                	push   $0x0
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	50                   	push   %eax
  802555:	6a 1b                	push   $0x1b
  802557:	e8 37 fd ff ff       	call   802293 <syscall>
  80255c:	83 c4 18             	add    $0x18,%esp
}
  80255f:	c9                   	leave  
  802560:	c3                   	ret    

00802561 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802561:	55                   	push   %ebp
  802562:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 05                	push   $0x5
  802570:	e8 1e fd ff ff       	call   802293 <syscall>
  802575:	83 c4 18             	add    $0x18,%esp
}
  802578:	c9                   	leave  
  802579:	c3                   	ret    

0080257a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80257a:	55                   	push   %ebp
  80257b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 00                	push   $0x0
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 06                	push   $0x6
  802589:	e8 05 fd ff ff       	call   802293 <syscall>
  80258e:	83 c4 18             	add    $0x18,%esp
}
  802591:	c9                   	leave  
  802592:	c3                   	ret    

00802593 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802593:	55                   	push   %ebp
  802594:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802596:	6a 00                	push   $0x0
  802598:	6a 00                	push   $0x0
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 07                	push   $0x7
  8025a2:	e8 ec fc ff ff       	call   802293 <syscall>
  8025a7:	83 c4 18             	add    $0x18,%esp
}
  8025aa:	c9                   	leave  
  8025ab:	c3                   	ret    

008025ac <sys_exit_env>:


void sys_exit_env(void)
{
  8025ac:	55                   	push   %ebp
  8025ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 1c                	push   $0x1c
  8025bb:	e8 d3 fc ff ff       	call   802293 <syscall>
  8025c0:	83 c4 18             	add    $0x18,%esp
}
  8025c3:	90                   	nop
  8025c4:	c9                   	leave  
  8025c5:	c3                   	ret    

008025c6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8025c6:	55                   	push   %ebp
  8025c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	ff 75 10             	pushl  0x10(%ebp)
  8025d0:	ff 75 0c             	pushl  0xc(%ebp)
  8025d3:	ff 75 08             	pushl  0x8(%ebp)
  8025d6:	6a 13                	push   $0x13
  8025d8:	e8 b6 fc ff ff       	call   802293 <syscall>
  8025dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e0:	90                   	nop
}
  8025e1:	c9                   	leave  
  8025e2:	c3                   	ret    

008025e3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8025e3:	55                   	push   %ebp
  8025e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 1e                	push   $0x1e
  8025f2:	e8 9c fc ff ff       	call   802293 <syscall>
  8025f7:	83 c4 18             	add    $0x18,%esp
}
  8025fa:	c9                   	leave  
  8025fb:	c3                   	ret    

008025fc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8025fc:	55                   	push   %ebp
  8025fd:	89 e5                	mov    %esp,%ebp
  8025ff:	83 ec 04             	sub    $0x4,%esp
  802602:	8b 45 08             	mov    0x8(%ebp),%eax
  802605:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802608:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	6a 00                	push   $0x0
  802614:	50                   	push   %eax
  802615:	6a 1f                	push   $0x1f
  802617:	e8 77 fc ff ff       	call   802293 <syscall>
  80261c:	83 c4 18             	add    $0x18,%esp
	return ;
  80261f:	90                   	nop
}
  802620:	c9                   	leave  
  802621:	c3                   	ret    

00802622 <rsttst>:
void rsttst()
{
  802622:	55                   	push   %ebp
  802623:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 21                	push   $0x21
  802631:	e8 5d fc ff ff       	call   802293 <syscall>
  802636:	83 c4 18             	add    $0x18,%esp
	return ;
  802639:	90                   	nop
}
  80263a:	c9                   	leave  
  80263b:	c3                   	ret    

0080263c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
  80263f:	83 ec 04             	sub    $0x4,%esp
  802642:	8b 45 14             	mov    0x14(%ebp),%eax
  802645:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802648:	8b 55 18             	mov    0x18(%ebp),%edx
  80264b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80264f:	52                   	push   %edx
  802650:	50                   	push   %eax
  802651:	ff 75 10             	pushl  0x10(%ebp)
  802654:	ff 75 0c             	pushl  0xc(%ebp)
  802657:	ff 75 08             	pushl  0x8(%ebp)
  80265a:	6a 20                	push   $0x20
  80265c:	e8 32 fc ff ff       	call   802293 <syscall>
  802661:	83 c4 18             	add    $0x18,%esp
	return ;
  802664:	90                   	nop
}
  802665:	c9                   	leave  
  802666:	c3                   	ret    

00802667 <chktst>:
void chktst(uint32 n)
{
  802667:	55                   	push   %ebp
  802668:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	ff 75 08             	pushl  0x8(%ebp)
  802675:	6a 22                	push   $0x22
  802677:	e8 17 fc ff ff       	call   802293 <syscall>
  80267c:	83 c4 18             	add    $0x18,%esp
	return ;
  80267f:	90                   	nop
}
  802680:	c9                   	leave  
  802681:	c3                   	ret    

00802682 <inctst>:

void inctst()
{
  802682:	55                   	push   %ebp
  802683:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 23                	push   $0x23
  802691:	e8 fd fb ff ff       	call   802293 <syscall>
  802696:	83 c4 18             	add    $0x18,%esp
	return ;
  802699:	90                   	nop
}
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <gettst>:
uint32 gettst()
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 24                	push   $0x24
  8026ab:	e8 e3 fb ff ff       	call   802293 <syscall>
  8026b0:	83 c4 18             	add    $0x18,%esp
}
  8026b3:	c9                   	leave  
  8026b4:	c3                   	ret    

008026b5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8026b5:	55                   	push   %ebp
  8026b6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8026b8:	6a 00                	push   $0x0
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 25                	push   $0x25
  8026c4:	e8 ca fb ff ff       	call   802293 <syscall>
  8026c9:	83 c4 18             	add    $0x18,%esp
  8026cc:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8026d1:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8026d6:	c9                   	leave  
  8026d7:	c3                   	ret    

008026d8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8026d8:	55                   	push   %ebp
  8026d9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8026db:	8b 45 08             	mov    0x8(%ebp),%eax
  8026de:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	ff 75 08             	pushl  0x8(%ebp)
  8026ee:	6a 26                	push   $0x26
  8026f0:	e8 9e fb ff ff       	call   802293 <syscall>
  8026f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8026f8:	90                   	nop
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
  8026fe:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8026ff:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802702:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802705:	8b 55 0c             	mov    0xc(%ebp),%edx
  802708:	8b 45 08             	mov    0x8(%ebp),%eax
  80270b:	6a 00                	push   $0x0
  80270d:	53                   	push   %ebx
  80270e:	51                   	push   %ecx
  80270f:	52                   	push   %edx
  802710:	50                   	push   %eax
  802711:	6a 27                	push   $0x27
  802713:	e8 7b fb ff ff       	call   802293 <syscall>
  802718:	83 c4 18             	add    $0x18,%esp
}
  80271b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802723:	8b 55 0c             	mov    0xc(%ebp),%edx
  802726:	8b 45 08             	mov    0x8(%ebp),%eax
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	52                   	push   %edx
  802730:	50                   	push   %eax
  802731:	6a 28                	push   $0x28
  802733:	e8 5b fb ff ff       	call   802293 <syscall>
  802738:	83 c4 18             	add    $0x18,%esp
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802740:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802743:	8b 55 0c             	mov    0xc(%ebp),%edx
  802746:	8b 45 08             	mov    0x8(%ebp),%eax
  802749:	6a 00                	push   $0x0
  80274b:	51                   	push   %ecx
  80274c:	ff 75 10             	pushl  0x10(%ebp)
  80274f:	52                   	push   %edx
  802750:	50                   	push   %eax
  802751:	6a 29                	push   $0x29
  802753:	e8 3b fb ff ff       	call   802293 <syscall>
  802758:	83 c4 18             	add    $0x18,%esp
}
  80275b:	c9                   	leave  
  80275c:	c3                   	ret    

0080275d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80275d:	55                   	push   %ebp
  80275e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	ff 75 10             	pushl  0x10(%ebp)
  802767:	ff 75 0c             	pushl  0xc(%ebp)
  80276a:	ff 75 08             	pushl  0x8(%ebp)
  80276d:	6a 12                	push   $0x12
  80276f:	e8 1f fb ff ff       	call   802293 <syscall>
  802774:	83 c4 18             	add    $0x18,%esp
	return ;
  802777:	90                   	nop
}
  802778:	c9                   	leave  
  802779:	c3                   	ret    

0080277a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80277a:	55                   	push   %ebp
  80277b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80277d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802780:	8b 45 08             	mov    0x8(%ebp),%eax
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	52                   	push   %edx
  80278a:	50                   	push   %eax
  80278b:	6a 2a                	push   $0x2a
  80278d:	e8 01 fb ff ff       	call   802293 <syscall>
  802792:	83 c4 18             	add    $0x18,%esp
	return;
  802795:	90                   	nop
}
  802796:	c9                   	leave  
  802797:	c3                   	ret    

00802798 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802798:	55                   	push   %ebp
  802799:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 2b                	push   $0x2b
  8027a7:	e8 e7 fa ff ff       	call   802293 <syscall>
  8027ac:	83 c4 18             	add    $0x18,%esp
}
  8027af:	c9                   	leave  
  8027b0:	c3                   	ret    

008027b1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8027b1:	55                   	push   %ebp
  8027b2:	89 e5                	mov    %esp,%ebp
  8027b4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8027b7:	83 ec 04             	sub    $0x4,%esp
  8027ba:	68 e8 3e 80 00       	push   $0x803ee8
  8027bf:	68 0a 01 00 00       	push   $0x10a
  8027c4:	68 f8 3e 80 00       	push   $0x803ef8
  8027c9:	e8 88 e0 ff ff       	call   800856 <_panic>

008027ce <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8027ce:	55                   	push   %ebp
  8027cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8027d1:	6a 00                	push   $0x0
  8027d3:	6a 00                	push   $0x0
  8027d5:	6a 00                	push   $0x0
  8027d7:	ff 75 0c             	pushl  0xc(%ebp)
  8027da:	ff 75 08             	pushl  0x8(%ebp)
  8027dd:	6a 33                	push   $0x33
  8027df:	e8 af fa ff ff       	call   802293 <syscall>
  8027e4:	83 c4 18             	add    $0x18,%esp
	return;
  8027e7:	90                   	nop
}
  8027e8:	c9                   	leave  
  8027e9:	c3                   	ret    

008027ea <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8027ea:	55                   	push   %ebp
  8027eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	ff 75 0c             	pushl  0xc(%ebp)
  8027f6:	ff 75 08             	pushl  0x8(%ebp)
  8027f9:	6a 34                	push   $0x34
  8027fb:	e8 93 fa ff ff       	call   802293 <syscall>
  802800:	83 c4 18             	add    $0x18,%esp
	return ;
  802803:	90                   	nop
}
  802804:	c9                   	leave  
  802805:	c3                   	ret    

00802806 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802806:	55                   	push   %ebp
  802807:	89 e5                	mov    %esp,%ebp
  802809:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80280c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802813:	eb 36                	jmp    80284b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802815:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802818:	c1 e0 04             	shl    $0x4,%eax
  80281b:	05 60 40 80 00       	add    $0x804060,%eax
  802820:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802826:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802829:	c1 e0 04             	shl    $0x4,%eax
  80282c:	05 64 40 80 00       	add    $0x804064,%eax
  802831:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802837:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80283a:	c1 e0 04             	shl    $0x4,%eax
  80283d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802842:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802848:	ff 45 fc             	incl   -0x4(%ebp)
  80284b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80284f:	7e c4                	jle    802815 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802851:	90                   	nop
  802852:	c9                   	leave  
  802853:	c3                   	ret    

00802854 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802854:	55                   	push   %ebp
  802855:	89 e5                	mov    %esp,%ebp
  802857:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80285a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802861:	eb 24                	jmp    802887 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802863:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802866:	c1 e0 04             	shl    $0x4,%eax
  802869:	05 6c 40 80 00       	add    $0x80406c,%eax
  80286e:	8b 00                	mov    (%eax),%eax
  802870:	83 ec 04             	sub    $0x4,%esp
  802873:	50                   	push   %eax
  802874:	ff 75 f4             	pushl  -0xc(%ebp)
  802877:	68 08 3f 80 00       	push   $0x803f08
  80287c:	e8 a3 e2 ff ff       	call   800b24 <cprintf>
  802881:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802884:	ff 45 f4             	incl   -0xc(%ebp)
  802887:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80288b:	7e d6                	jle    802863 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80288d:	90                   	nop
  80288e:	c9                   	leave  
  80288f:	c3                   	ret    

00802890 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802890:	55                   	push   %ebp
  802891:	89 e5                	mov    %esp,%ebp
  802893:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802896:	8b 45 08             	mov    0x8(%ebp),%eax
  802899:	83 e8 0a             	sub    $0xa,%eax
  80289c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80289f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8028a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028a8:	8a 00                	mov    (%eax),%al
  8028aa:	0f b6 c0             	movzbl %al,%eax
  8028ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8028b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8028b8:	88 c1                	mov    %al,%cl
  8028ba:	d3 e2                	shl    %cl,%edx
  8028bc:	89 d0                	mov    %edx,%eax

}
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
  8028c3:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8028c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028ca:	75 0a                	jne    8028d6 <alloc_block+0x16>
  8028cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8028d1:	e9 9e 04 00 00       	jmp    802d74 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	83 c0 0a             	add    $0xa,%eax
  8028dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028df:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8028e6:	eb 1e                	jmp    802906 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8028e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028eb:	ba 01 00 00 00       	mov    $0x1,%edx
  8028f0:	88 c1                	mov    %al,%cl
  8028f2:	d3 e2                	shl    %cl,%edx
  8028f4:	89 d0                	mov    %edx,%eax
  8028f6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8028f9:	72 08                	jb     802903 <alloc_block+0x43>
			level=i;
  8028fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802901:	eb 09                	jmp    80290c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802903:	ff 45 f0             	incl   -0x10(%ebp)
  802906:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80290a:	7e dc                	jle    8028e8 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80290c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802913:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802916:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802919:	eb 23                	jmp    80293e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80291b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291e:	c1 e0 04             	shl    $0x4,%eax
  802921:	05 6c 40 80 00       	add    $0x80406c,%eax
  802926:	8b 00                	mov    (%eax),%eax
  802928:	85 c0                	test   %eax,%eax
  80292a:	74 0f                	je     80293b <alloc_block+0x7b>
			found = 1;
  80292c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802933:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802936:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802939:	eb 09                	jmp    802944 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80293b:	ff 45 e4             	incl   -0x1c(%ebp)
  80293e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802942:	7e d7                	jle    80291b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802944:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802948:	0f 85 4e 03 00 00    	jne    802c9c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80294e:	e8 46 f2 ff ff       	call   801b99 <create_buddy_space>
  802953:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802956:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80295a:	75 0a                	jne    802966 <alloc_block+0xa6>
  80295c:	b8 00 00 00 00       	mov    $0x0,%eax
  802961:	e9 0e 04 00 00       	jmp    802d74 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802966:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802969:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80296c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80296f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802972:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802975:	05 00 08 00 00       	add    $0x800,%eax
  80297a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80297d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802980:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802983:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802986:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80298a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80298d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802990:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802993:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802997:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80299a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80299d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8029a1:	75 14                	jne    8029b7 <alloc_block+0xf7>
  8029a3:	83 ec 04             	sub    $0x4,%esp
  8029a6:	68 18 3f 80 00       	push   $0x803f18
  8029ab:	6a 5a                	push   $0x5a
  8029ad:	68 3b 3f 80 00       	push   $0x803f3b
  8029b2:	e8 9f de ff ff       	call   800856 <_panic>
  8029b7:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8029bd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029c0:	89 50 02             	mov    %edx,0x2(%eax)
  8029c3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029c6:	8b 40 02             	mov    0x2(%eax),%eax
  8029c9:	85 c0                	test   %eax,%eax
  8029cb:	74 0d                	je     8029da <alloc_block+0x11a>
  8029cd:	a1 10 41 80 00       	mov    0x804110,%eax
  8029d2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8029d5:	89 50 06             	mov    %edx,0x6(%eax)
  8029d8:	eb 08                	jmp    8029e2 <alloc_block+0x122>
  8029da:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029dd:	a3 14 41 80 00       	mov    %eax,0x804114
  8029e2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029e5:	a3 10 41 80 00       	mov    %eax,0x804110
  8029ea:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029f4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8029f9:	40                   	inc    %eax
  8029fa:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8029ff:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a03:	75 14                	jne    802a19 <alloc_block+0x159>
  802a05:	83 ec 04             	sub    $0x4,%esp
  802a08:	68 18 3f 80 00       	push   $0x803f18
  802a0d:	6a 5b                	push   $0x5b
  802a0f:	68 3b 3f 80 00       	push   $0x803f3b
  802a14:	e8 3d de ff ff       	call   800856 <_panic>
  802a19:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802a1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a22:	89 50 02             	mov    %edx,0x2(%eax)
  802a25:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a28:	8b 40 02             	mov    0x2(%eax),%eax
  802a2b:	85 c0                	test   %eax,%eax
  802a2d:	74 0d                	je     802a3c <alloc_block+0x17c>
  802a2f:	a1 10 41 80 00       	mov    0x804110,%eax
  802a34:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a37:	89 50 06             	mov    %edx,0x6(%eax)
  802a3a:	eb 08                	jmp    802a44 <alloc_block+0x184>
  802a3c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a3f:	a3 14 41 80 00       	mov    %eax,0x804114
  802a44:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a47:	a3 10 41 80 00       	mov    %eax,0x804110
  802a4c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a56:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a5b:	40                   	inc    %eax
  802a5c:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802a61:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802a68:	e9 2f 02 00 00       	jmp    802c9c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802a6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a70:	c1 e0 04             	shl    $0x4,%eax
  802a73:	05 60 40 80 00       	add    $0x804060,%eax
  802a78:	8b 00                	mov    (%eax),%eax
  802a7a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802a7d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802a81:	75 14                	jne    802a97 <alloc_block+0x1d7>
  802a83:	83 ec 04             	sub    $0x4,%esp
  802a86:	68 53 3f 80 00       	push   $0x803f53
  802a8b:	6a 62                	push   $0x62
  802a8d:	68 3b 3f 80 00       	push   $0x803f3b
  802a92:	e8 bf dd ff ff       	call   800856 <_panic>
  802a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9a:	8b 40 02             	mov    0x2(%eax),%eax
  802a9d:	85 c0                	test   %eax,%eax
  802a9f:	74 11                	je     802ab2 <alloc_block+0x1f2>
  802aa1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa4:	8b 40 02             	mov    0x2(%eax),%eax
  802aa7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802aaa:	8b 52 06             	mov    0x6(%edx),%edx
  802aad:	89 50 06             	mov    %edx,0x6(%eax)
  802ab0:	eb 14                	jmp    802ac6 <alloc_block+0x206>
  802ab2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ab5:	8b 40 06             	mov    0x6(%eax),%eax
  802ab8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802abb:	c1 e2 04             	shl    $0x4,%edx
  802abe:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ac4:	89 02                	mov    %eax,(%edx)
  802ac6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ac9:	8b 40 06             	mov    0x6(%eax),%eax
  802acc:	85 c0                	test   %eax,%eax
  802ace:	74 11                	je     802ae1 <alloc_block+0x221>
  802ad0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ad3:	8b 40 06             	mov    0x6(%eax),%eax
  802ad6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ad9:	8b 52 02             	mov    0x2(%edx),%edx
  802adc:	89 50 02             	mov    %edx,0x2(%eax)
  802adf:	eb 14                	jmp    802af5 <alloc_block+0x235>
  802ae1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ae4:	8b 40 02             	mov    0x2(%eax),%eax
  802ae7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802aea:	c1 e2 04             	shl    $0x4,%edx
  802aed:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802af3:	89 02                	mov    %eax,(%edx)
  802af5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802af8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802aff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b02:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b0c:	c1 e0 04             	shl    $0x4,%eax
  802b0f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b14:	8b 00                	mov    (%eax),%eax
  802b16:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1c:	c1 e0 04             	shl    $0x4,%eax
  802b1f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b24:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802b26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b29:	48                   	dec    %eax
  802b2a:	ba 01 00 00 00       	mov    $0x1,%edx
  802b2f:	88 c1                	mov    %al,%cl
  802b31:	d3 e2                	shl    %cl,%edx
  802b33:	89 d0                	mov    %edx,%eax
  802b35:	89 c2                	mov    %eax,%edx
  802b37:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b3a:	31 d0                	xor    %edx,%eax
  802b3c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802b3f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b42:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802b45:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b48:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b4b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b4e:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802b50:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b53:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802b57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802b5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b61:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b64:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b67:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802b69:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802b6d:	75 14                	jne    802b83 <alloc_block+0x2c3>
  802b6f:	83 ec 04             	sub    $0x4,%esp
  802b72:	68 18 3f 80 00       	push   $0x803f18
  802b77:	6a 69                	push   $0x69
  802b79:	68 3b 3f 80 00       	push   $0x803f3b
  802b7e:	e8 d3 dc ff ff       	call   800856 <_panic>
  802b83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b86:	48                   	dec    %eax
  802b87:	c1 e0 04             	shl    $0x4,%eax
  802b8a:	05 60 40 80 00       	add    $0x804060,%eax
  802b8f:	8b 10                	mov    (%eax),%edx
  802b91:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b94:	89 50 02             	mov    %edx,0x2(%eax)
  802b97:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b9a:	8b 40 02             	mov    0x2(%eax),%eax
  802b9d:	85 c0                	test   %eax,%eax
  802b9f:	74 16                	je     802bb7 <alloc_block+0x2f7>
  802ba1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba4:	48                   	dec    %eax
  802ba5:	c1 e0 04             	shl    $0x4,%eax
  802ba8:	05 60 40 80 00       	add    $0x804060,%eax
  802bad:	8b 00                	mov    (%eax),%eax
  802baf:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802bb2:	89 50 06             	mov    %edx,0x6(%eax)
  802bb5:	eb 12                	jmp    802bc9 <alloc_block+0x309>
  802bb7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bba:	48                   	dec    %eax
  802bbb:	c1 e0 04             	shl    $0x4,%eax
  802bbe:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bc4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bc7:	89 02                	mov    %eax,(%edx)
  802bc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bcc:	48                   	dec    %eax
  802bcd:	c1 e0 04             	shl    $0x4,%eax
  802bd0:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bd6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bd9:	89 02                	mov    %eax,(%edx)
  802bdb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bde:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be8:	48                   	dec    %eax
  802be9:	89 c2                	mov    %eax,%edx
  802beb:	c1 e2 04             	shl    $0x4,%edx
  802bee:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bf4:	8b 12                	mov    (%edx),%edx
  802bf6:	42                   	inc    %edx
  802bf7:	c1 e0 04             	shl    $0x4,%eax
  802bfa:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bff:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802c01:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c05:	75 14                	jne    802c1b <alloc_block+0x35b>
  802c07:	83 ec 04             	sub    $0x4,%esp
  802c0a:	68 18 3f 80 00       	push   $0x803f18
  802c0f:	6a 6a                	push   $0x6a
  802c11:	68 3b 3f 80 00       	push   $0x803f3b
  802c16:	e8 3b dc ff ff       	call   800856 <_panic>
  802c1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1e:	48                   	dec    %eax
  802c1f:	c1 e0 04             	shl    $0x4,%eax
  802c22:	05 60 40 80 00       	add    $0x804060,%eax
  802c27:	8b 10                	mov    (%eax),%edx
  802c29:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2c:	89 50 02             	mov    %edx,0x2(%eax)
  802c2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c32:	8b 40 02             	mov    0x2(%eax),%eax
  802c35:	85 c0                	test   %eax,%eax
  802c37:	74 16                	je     802c4f <alloc_block+0x38f>
  802c39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3c:	48                   	dec    %eax
  802c3d:	c1 e0 04             	shl    $0x4,%eax
  802c40:	05 60 40 80 00       	add    $0x804060,%eax
  802c45:	8b 00                	mov    (%eax),%eax
  802c47:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c4a:	89 50 06             	mov    %edx,0x6(%eax)
  802c4d:	eb 12                	jmp    802c61 <alloc_block+0x3a1>
  802c4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c52:	48                   	dec    %eax
  802c53:	c1 e0 04             	shl    $0x4,%eax
  802c56:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5f:	89 02                	mov    %eax,(%edx)
  802c61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c64:	48                   	dec    %eax
  802c65:	c1 e0 04             	shl    $0x4,%eax
  802c68:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c71:	89 02                	mov    %eax,(%edx)
  802c73:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c76:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c80:	48                   	dec    %eax
  802c81:	89 c2                	mov    %eax,%edx
  802c83:	c1 e2 04             	shl    $0x4,%edx
  802c86:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c8c:	8b 12                	mov    (%edx),%edx
  802c8e:	42                   	inc    %edx
  802c8f:	c1 e0 04             	shl    $0x4,%eax
  802c92:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c97:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802c99:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802c9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ca2:	0f 87 c5 fd ff ff    	ja     802a6d <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802ca8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cab:	c1 e0 04             	shl    $0x4,%eax
  802cae:	05 60 40 80 00       	add    $0x804060,%eax
  802cb3:	8b 00                	mov    (%eax),%eax
  802cb5:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802cb8:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802cbc:	75 14                	jne    802cd2 <alloc_block+0x412>
  802cbe:	83 ec 04             	sub    $0x4,%esp
  802cc1:	68 53 3f 80 00       	push   $0x803f53
  802cc6:	6a 6e                	push   $0x6e
  802cc8:	68 3b 3f 80 00       	push   $0x803f3b
  802ccd:	e8 84 db ff ff       	call   800856 <_panic>
  802cd2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd5:	8b 40 02             	mov    0x2(%eax),%eax
  802cd8:	85 c0                	test   %eax,%eax
  802cda:	74 11                	je     802ced <alloc_block+0x42d>
  802cdc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cdf:	8b 40 02             	mov    0x2(%eax),%eax
  802ce2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ce5:	8b 52 06             	mov    0x6(%edx),%edx
  802ce8:	89 50 06             	mov    %edx,0x6(%eax)
  802ceb:	eb 14                	jmp    802d01 <alloc_block+0x441>
  802ced:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cf0:	8b 40 06             	mov    0x6(%eax),%eax
  802cf3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cf6:	c1 e2 04             	shl    $0x4,%edx
  802cf9:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802cff:	89 02                	mov    %eax,(%edx)
  802d01:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d04:	8b 40 06             	mov    0x6(%eax),%eax
  802d07:	85 c0                	test   %eax,%eax
  802d09:	74 11                	je     802d1c <alloc_block+0x45c>
  802d0b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d0e:	8b 40 06             	mov    0x6(%eax),%eax
  802d11:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d14:	8b 52 02             	mov    0x2(%edx),%edx
  802d17:	89 50 02             	mov    %edx,0x2(%eax)
  802d1a:	eb 14                	jmp    802d30 <alloc_block+0x470>
  802d1c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d1f:	8b 40 02             	mov    0x2(%eax),%eax
  802d22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d25:	c1 e2 04             	shl    $0x4,%edx
  802d28:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d2e:	89 02                	mov    %eax,(%edx)
  802d30:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d33:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d3a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d3d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d44:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d47:	c1 e0 04             	shl    $0x4,%eax
  802d4a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d4f:	8b 00                	mov    (%eax),%eax
  802d51:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d57:	c1 e0 04             	shl    $0x4,%eax
  802d5a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d5f:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802d61:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d64:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802d68:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d6b:	83 c0 0a             	add    $0xa,%eax
  802d6e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802d71:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802d74:	c9                   	leave  
  802d75:	c3                   	ret    

00802d76 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802d76:	55                   	push   %ebp
  802d77:	89 e5                	mov    %esp,%ebp
  802d79:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7f:	83 e8 0a             	sub    $0xa,%eax
  802d82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802d85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d88:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802d8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d8e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802d92:	e9 1a 01 00 00       	jmp    802eb1 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802d97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9a:	83 c0 0a             	add    $0xa,%eax
  802d9d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802da0:	ff 75 ec             	pushl  -0x14(%ebp)
  802da3:	e8 e8 fa ff ff       	call   802890 <get_block_size>
  802da8:	83 c4 04             	add    $0x4,%esp
  802dab:	33 45 f4             	xor    -0xc(%ebp),%eax
  802dae:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802db1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802db4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802db7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dba:	8a 40 01             	mov    0x1(%eax),%al
  802dbd:	3c 01                	cmp    $0x1,%al
  802dbf:	0f 85 f9 00 00 00    	jne    802ebe <free_block+0x148>
  802dc5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc8:	8a 10                	mov    (%eax),%dl
  802dca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dcd:	8a 00                	mov    (%eax),%al
  802dcf:	38 c2                	cmp    %al,%dl
  802dd1:	0f 85 e7 00 00 00    	jne    802ebe <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802dd7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dda:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ddd:	73 06                	jae    802de5 <free_block+0x6f>
  802ddf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802de2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802de5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802de9:	75 17                	jne    802e02 <free_block+0x8c>
  802deb:	83 ec 04             	sub    $0x4,%esp
  802dee:	68 53 3f 80 00       	push   $0x803f53
  802df3:	68 83 00 00 00       	push   $0x83
  802df8:	68 3b 3f 80 00       	push   $0x803f3b
  802dfd:	e8 54 da ff ff       	call   800856 <_panic>
  802e02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e05:	8b 40 02             	mov    0x2(%eax),%eax
  802e08:	85 c0                	test   %eax,%eax
  802e0a:	74 11                	je     802e1d <free_block+0xa7>
  802e0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e0f:	8b 40 02             	mov    0x2(%eax),%eax
  802e12:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e15:	8b 52 06             	mov    0x6(%edx),%edx
  802e18:	89 50 06             	mov    %edx,0x6(%eax)
  802e1b:	eb 19                	jmp    802e36 <free_block+0xc0>
  802e1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e20:	8a 00                	mov    (%eax),%al
  802e22:	0f b6 d0             	movzbl %al,%edx
  802e25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e28:	8b 40 06             	mov    0x6(%eax),%eax
  802e2b:	c1 e2 04             	shl    $0x4,%edx
  802e2e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802e34:	89 02                	mov    %eax,(%edx)
  802e36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e39:	8b 40 06             	mov    0x6(%eax),%eax
  802e3c:	85 c0                	test   %eax,%eax
  802e3e:	74 11                	je     802e51 <free_block+0xdb>
  802e40:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e43:	8b 40 06             	mov    0x6(%eax),%eax
  802e46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e49:	8b 52 02             	mov    0x2(%edx),%edx
  802e4c:	89 50 02             	mov    %edx,0x2(%eax)
  802e4f:	eb 19                	jmp    802e6a <free_block+0xf4>
  802e51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e54:	8a 00                	mov    (%eax),%al
  802e56:	0f b6 d0             	movzbl %al,%edx
  802e59:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e5c:	8b 40 02             	mov    0x2(%eax),%eax
  802e5f:	c1 e2 04             	shl    $0x4,%edx
  802e62:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e68:	89 02                	mov    %eax,(%edx)
  802e6a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e6d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e74:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e77:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e7e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e81:	8a 00                	mov    (%eax),%al
  802e83:	0f b6 c0             	movzbl %al,%eax
  802e86:	89 c2                	mov    %eax,%edx
  802e88:	c1 e2 04             	shl    $0x4,%edx
  802e8b:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e91:	8b 12                	mov    (%edx),%edx
  802e93:	4a                   	dec    %edx
  802e94:	c1 e0 04             	shl    $0x4,%eax
  802e97:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e9c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802e9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802ea4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ea7:	8a 00                	mov    (%eax),%al
  802ea9:	8d 50 01             	lea    0x1(%eax),%edx
  802eac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eaf:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802eb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb4:	8a 00                	mov    (%eax),%al
  802eb6:	3c 0b                	cmp    $0xb,%al
  802eb8:	0f 86 d9 fe ff ff    	jbe    802d97 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ebe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec1:	8a 00                	mov    (%eax),%al
  802ec3:	3c 0b                	cmp    $0xb,%al
  802ec5:	76 1c                	jbe    802ee3 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ec7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eca:	83 c0 0a             	add    $0xa,%eax
  802ecd:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ed0:	83 ec 0c             	sub    $0xc,%esp
  802ed3:	ff 75 e0             	pushl  -0x20(%ebp)
  802ed6:	e8 08 ed ff ff       	call   801be3 <delete_buddy_space>
  802edb:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802ede:	e9 af 00 00 00       	jmp    802f92 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802ee3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802ee7:	75 17                	jne    802f00 <free_block+0x18a>
  802ee9:	83 ec 04             	sub    $0x4,%esp
  802eec:	68 18 3f 80 00       	push   $0x803f18
  802ef1:	68 8d 00 00 00       	push   $0x8d
  802ef6:	68 3b 3f 80 00       	push   $0x803f3b
  802efb:	e8 56 d9 ff ff       	call   800856 <_panic>
  802f00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f03:	8a 00                	mov    (%eax),%al
  802f05:	0f b6 c0             	movzbl %al,%eax
  802f08:	c1 e0 04             	shl    $0x4,%eax
  802f0b:	05 60 40 80 00       	add    $0x804060,%eax
  802f10:	8b 10                	mov    (%eax),%edx
  802f12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f15:	89 50 02             	mov    %edx,0x2(%eax)
  802f18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1b:	8b 40 02             	mov    0x2(%eax),%eax
  802f1e:	85 c0                	test   %eax,%eax
  802f20:	74 1a                	je     802f3c <free_block+0x1c6>
  802f22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f25:	8a 00                	mov    (%eax),%al
  802f27:	0f b6 c0             	movzbl %al,%eax
  802f2a:	c1 e0 04             	shl    $0x4,%eax
  802f2d:	05 60 40 80 00       	add    $0x804060,%eax
  802f32:	8b 00                	mov    (%eax),%eax
  802f34:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f37:	89 50 06             	mov    %edx,0x6(%eax)
  802f3a:	eb 16                	jmp    802f52 <free_block+0x1dc>
  802f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3f:	8a 00                	mov    (%eax),%al
  802f41:	0f b6 c0             	movzbl %al,%eax
  802f44:	c1 e0 04             	shl    $0x4,%eax
  802f47:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802f4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f50:	89 02                	mov    %eax,(%edx)
  802f52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f55:	8a 00                	mov    (%eax),%al
  802f57:	0f b6 c0             	movzbl %al,%eax
  802f5a:	c1 e0 04             	shl    $0x4,%eax
  802f5d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802f63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f66:	89 02                	mov    %eax,(%edx)
  802f68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f75:	8a 00                	mov    (%eax),%al
  802f77:	0f b6 c0             	movzbl %al,%eax
  802f7a:	89 c2                	mov    %eax,%edx
  802f7c:	c1 e2 04             	shl    $0x4,%edx
  802f7f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802f85:	8b 12                	mov    (%edx),%edx
  802f87:	42                   	inc    %edx
  802f88:	c1 e0 04             	shl    $0x4,%eax
  802f8b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f90:	89 10                	mov    %edx,(%eax)
}
  802f92:	90                   	nop
  802f93:	c9                   	leave  
  802f94:	c3                   	ret    

00802f95 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f95:	55                   	push   %ebp
  802f96:	89 e5                	mov    %esp,%ebp
  802f98:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802f9b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f9f:	75 13                	jne    802fb4 <realloc_block+0x1f>
  802fa1:	83 ec 0c             	sub    $0xc,%esp
  802fa4:	ff 75 0c             	pushl  0xc(%ebp)
  802fa7:	e8 14 f9 ff ff       	call   8028c0 <alloc_block>
  802fac:	83 c4 10             	add    $0x10,%esp
  802faf:	e9 a7 03 00 00       	jmp    80335b <realloc_block+0x3c6>
	if(newSize==0){
  802fb4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802fb8:	75 18                	jne    802fd2 <realloc_block+0x3d>
		free_block(va);
  802fba:	83 ec 0c             	sub    $0xc,%esp
  802fbd:	ff 75 08             	pushl  0x8(%ebp)
  802fc0:	e8 b1 fd ff ff       	call   802d76 <free_block>
  802fc5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802fc8:	b8 00 00 00 00       	mov    $0x0,%eax
  802fcd:	e9 89 03 00 00       	jmp    80335b <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd5:	83 e8 0a             	sub    $0xa,%eax
  802fd8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802fdb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fde:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802fe1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe4:	83 c0 0a             	add    $0xa,%eax
  802fe7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802fea:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ff1:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ff8:	eb 1e                	jmp    803018 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802ffa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffd:	ba 01 00 00 00       	mov    $0x1,%edx
  803002:	88 c1                	mov    %al,%cl
  803004:	d3 e2                	shl    %cl,%edx
  803006:	89 d0                	mov    %edx,%eax
  803008:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80300b:	72 08                	jb     803015 <realloc_block+0x80>
			needed_level=i;
  80300d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803010:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803013:	eb 09                	jmp    80301e <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803015:	ff 45 f0             	incl   -0x10(%ebp)
  803018:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80301c:	7e dc                	jle    802ffa <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80301e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803022:	75 0a                	jne    80302e <realloc_block+0x99>
  803024:	b8 00 00 00 00       	mov    $0x0,%eax
  803029:	e9 2d 03 00 00       	jmp    80335b <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80302e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803031:	8a 00                	mov    (%eax),%al
  803033:	0f b6 c0             	movzbl %al,%eax
  803036:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803039:	0f 8c 0b 01 00 00    	jl     80314a <realloc_block+0x1b5>
		while(cur->level>needed_level){
  80303f:	e9 ed 00 00 00       	jmp    803131 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803044:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803047:	8a 00                	mov    (%eax),%al
  803049:	0f b6 c0             	movzbl %al,%eax
  80304c:	48                   	dec    %eax
  80304d:	ba 01 00 00 00       	mov    $0x1,%edx
  803052:	88 c1                	mov    %al,%cl
  803054:	d3 e2                	shl    %cl,%edx
  803056:	89 d0                	mov    %edx,%eax
  803058:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80305b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80305e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803061:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803064:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803067:	8a 00                	mov    (%eax),%al
  803069:	8d 50 ff             	lea    -0x1(%eax),%edx
  80306c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80306f:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803071:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803074:	8a 10                	mov    (%eax),%dl
  803076:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803079:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80307b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80307e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803082:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803086:	75 17                	jne    80309f <realloc_block+0x10a>
  803088:	83 ec 04             	sub    $0x4,%esp
  80308b:	68 18 3f 80 00       	push   $0x803f18
  803090:	68 b4 00 00 00       	push   $0xb4
  803095:	68 3b 3f 80 00       	push   $0x803f3b
  80309a:	e8 b7 d7 ff ff       	call   800856 <_panic>
  80309f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030a2:	8a 00                	mov    (%eax),%al
  8030a4:	0f b6 c0             	movzbl %al,%eax
  8030a7:	c1 e0 04             	shl    $0x4,%eax
  8030aa:	05 60 40 80 00       	add    $0x804060,%eax
  8030af:	8b 10                	mov    (%eax),%edx
  8030b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030b4:	89 50 02             	mov    %edx,0x2(%eax)
  8030b7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030ba:	8b 40 02             	mov    0x2(%eax),%eax
  8030bd:	85 c0                	test   %eax,%eax
  8030bf:	74 1a                	je     8030db <realloc_block+0x146>
  8030c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030c4:	8a 00                	mov    (%eax),%al
  8030c6:	0f b6 c0             	movzbl %al,%eax
  8030c9:	c1 e0 04             	shl    $0x4,%eax
  8030cc:	05 60 40 80 00       	add    $0x804060,%eax
  8030d1:	8b 00                	mov    (%eax),%eax
  8030d3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8030d6:	89 50 06             	mov    %edx,0x6(%eax)
  8030d9:	eb 16                	jmp    8030f1 <realloc_block+0x15c>
  8030db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030de:	8a 00                	mov    (%eax),%al
  8030e0:	0f b6 c0             	movzbl %al,%eax
  8030e3:	c1 e0 04             	shl    $0x4,%eax
  8030e6:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8030ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030ef:	89 02                	mov    %eax,(%edx)
  8030f1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030f4:	8a 00                	mov    (%eax),%al
  8030f6:	0f b6 c0             	movzbl %al,%eax
  8030f9:	c1 e0 04             	shl    $0x4,%eax
  8030fc:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  803102:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803105:	89 02                	mov    %eax,(%edx)
  803107:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80310a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803111:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803114:	8a 00                	mov    (%eax),%al
  803116:	0f b6 c0             	movzbl %al,%eax
  803119:	89 c2                	mov    %eax,%edx
  80311b:	c1 e2 04             	shl    $0x4,%edx
  80311e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  803124:	8b 12                	mov    (%edx),%edx
  803126:	42                   	inc    %edx
  803127:	c1 e0 04             	shl    $0x4,%eax
  80312a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80312f:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803131:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803134:	8a 00                	mov    (%eax),%al
  803136:	0f b6 c0             	movzbl %al,%eax
  803139:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80313c:	0f 8f 02 ff ff ff    	jg     803044 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803142:	8b 45 08             	mov    0x8(%ebp),%eax
  803145:	e9 11 02 00 00       	jmp    80335b <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80314a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80314d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803150:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803153:	8a 00                	mov    (%eax),%al
  803155:	0f b6 c0             	movzbl %al,%eax
  803158:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80315b:	eb 42                	jmp    80319f <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80315d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803160:	ba 01 00 00 00       	mov    $0x1,%edx
  803165:	88 c1                	mov    %al,%cl
  803167:	d3 e2                	shl    %cl,%edx
  803169:	89 d0                	mov    %edx,%eax
  80316b:	33 45 ec             	xor    -0x14(%ebp),%eax
  80316e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803171:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803174:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803177:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80317a:	8a 40 01             	mov    0x1(%eax),%al
  80317d:	3c 01                	cmp    $0x1,%al
  80317f:	75 26                	jne    8031a7 <realloc_block+0x212>
  803181:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803184:	8a 00                	mov    (%eax),%al
  803186:	0f b6 c0             	movzbl %al,%eax
  803189:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80318c:	75 19                	jne    8031a7 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80318e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803191:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803194:	73 06                	jae    80319c <realloc_block+0x207>
  803196:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803199:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80319c:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80319f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031a2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031a5:	7c b6                	jl     80315d <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8031a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031aa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031ad:	0f 85 56 01 00 00    	jne    803309 <realloc_block+0x374>
		check_address=address;
  8031b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8031b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031bc:	8a 00                	mov    (%eax),%al
  8031be:	0f b6 c0             	movzbl %al,%eax
  8031c1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8031c4:	e9 e4 00 00 00       	jmp    8032ad <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8031c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031cc:	ba 01 00 00 00       	mov    $0x1,%edx
  8031d1:	88 c1                	mov    %al,%cl
  8031d3:	d3 e2                	shl    %cl,%edx
  8031d5:	89 d0                	mov    %edx,%eax
  8031d7:	33 45 ec             	xor    -0x14(%ebp),%eax
  8031da:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8031dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031e0:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8031e3:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8031e7:	75 17                	jne    803200 <realloc_block+0x26b>
  8031e9:	83 ec 04             	sub    $0x4,%esp
  8031ec:	68 53 3f 80 00       	push   $0x803f53
  8031f1:	68 ca 00 00 00       	push   $0xca
  8031f6:	68 3b 3f 80 00       	push   $0x803f3b
  8031fb:	e8 56 d6 ff ff       	call   800856 <_panic>
  803200:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803203:	8b 40 02             	mov    0x2(%eax),%eax
  803206:	85 c0                	test   %eax,%eax
  803208:	74 11                	je     80321b <realloc_block+0x286>
  80320a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80320d:	8b 40 02             	mov    0x2(%eax),%eax
  803210:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803213:	8b 52 06             	mov    0x6(%edx),%edx
  803216:	89 50 06             	mov    %edx,0x6(%eax)
  803219:	eb 19                	jmp    803234 <realloc_block+0x29f>
  80321b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80321e:	8a 00                	mov    (%eax),%al
  803220:	0f b6 d0             	movzbl %al,%edx
  803223:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803226:	8b 40 06             	mov    0x6(%eax),%eax
  803229:	c1 e2 04             	shl    $0x4,%edx
  80322c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  803232:	89 02                	mov    %eax,(%edx)
  803234:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803237:	8b 40 06             	mov    0x6(%eax),%eax
  80323a:	85 c0                	test   %eax,%eax
  80323c:	74 11                	je     80324f <realloc_block+0x2ba>
  80323e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803241:	8b 40 06             	mov    0x6(%eax),%eax
  803244:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803247:	8b 52 02             	mov    0x2(%edx),%edx
  80324a:	89 50 02             	mov    %edx,0x2(%eax)
  80324d:	eb 19                	jmp    803268 <realloc_block+0x2d3>
  80324f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803252:	8a 00                	mov    (%eax),%al
  803254:	0f b6 d0             	movzbl %al,%edx
  803257:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80325a:	8b 40 02             	mov    0x2(%eax),%eax
  80325d:	c1 e2 04             	shl    $0x4,%edx
  803260:	81 c2 60 40 80 00    	add    $0x804060,%edx
  803266:	89 02                	mov    %eax,(%edx)
  803268:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80326b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803272:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803275:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80327c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80327f:	8a 00                	mov    (%eax),%al
  803281:	0f b6 c0             	movzbl %al,%eax
  803284:	89 c2                	mov    %eax,%edx
  803286:	c1 e2 04             	shl    $0x4,%edx
  803289:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80328f:	8b 12                	mov    (%edx),%edx
  803291:	4a                   	dec    %edx
  803292:	c1 e0 04             	shl    $0x4,%eax
  803295:	05 6c 40 80 00       	add    $0x80406c,%eax
  80329a:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80329c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80329f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032a2:	73 06                	jae    8032aa <realloc_block+0x315>
  8032a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032a7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032aa:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8032ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032b3:	0f 8c 10 ff ff ff    	jl     8031c9 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8032b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032bc:	83 c0 0a             	add    $0xa,%eax
  8032bf:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8032c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c5:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8032c8:	74 23                	je     8032ed <realloc_block+0x358>
  8032ca:	83 ec 0c             	sub    $0xc,%esp
  8032cd:	ff 75 08             	pushl  0x8(%ebp)
  8032d0:	e8 bb f5 ff ff       	call   802890 <get_block_size>
  8032d5:	83 c4 10             	add    $0x10,%esp
  8032d8:	83 e8 0a             	sub    $0xa,%eax
  8032db:	83 ec 04             	sub    $0x4,%esp
  8032de:	50                   	push   %eax
  8032df:	ff 75 08             	pushl  0x8(%ebp)
  8032e2:	ff 75 c0             	pushl  -0x40(%ebp)
  8032e5:	e8 1c e2 ff ff       	call   801506 <memmove>
  8032ea:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8032ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f0:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8032f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f6:	88 c2                	mov    %al,%dl
  8032f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8032fb:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8032fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803300:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803304:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803307:	eb 52                	jmp    80335b <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803309:	83 ec 0c             	sub    $0xc,%esp
  80330c:	ff 75 0c             	pushl  0xc(%ebp)
  80330f:	e8 ac f5 ff ff       	call   8028c0 <alloc_block>
  803314:	83 c4 10             	add    $0x10,%esp
  803317:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80331a:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80331e:	74 36                	je     803356 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803320:	83 ec 0c             	sub    $0xc,%esp
  803323:	ff 75 08             	pushl  0x8(%ebp)
  803326:	e8 65 f5 ff ff       	call   802890 <get_block_size>
  80332b:	83 c4 10             	add    $0x10,%esp
  80332e:	83 e8 0a             	sub    $0xa,%eax
  803331:	83 ec 04             	sub    $0x4,%esp
  803334:	50                   	push   %eax
  803335:	ff 75 08             	pushl  0x8(%ebp)
  803338:	ff 75 b8             	pushl  -0x48(%ebp)
  80333b:	e8 4e e1 ff ff       	call   80148e <memcpy>
  803340:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803343:	83 ec 0c             	sub    $0xc,%esp
  803346:	ff 75 08             	pushl  0x8(%ebp)
  803349:	e8 28 fa ff ff       	call   802d76 <free_block>
  80334e:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803351:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803354:	eb 05                	jmp    80335b <realloc_block+0x3c6>
	}
	return NULL;
  803356:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80335b:	c9                   	leave  
  80335c:	c3                   	ret    
  80335d:	66 90                	xchg   %ax,%ax
  80335f:	90                   	nop

00803360 <__udivdi3>:
  803360:	55                   	push   %ebp
  803361:	57                   	push   %edi
  803362:	56                   	push   %esi
  803363:	53                   	push   %ebx
  803364:	83 ec 1c             	sub    $0x1c,%esp
  803367:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80336b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80336f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803373:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803377:	89 ca                	mov    %ecx,%edx
  803379:	89 f8                	mov    %edi,%eax
  80337b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80337f:	85 f6                	test   %esi,%esi
  803381:	75 2d                	jne    8033b0 <__udivdi3+0x50>
  803383:	39 cf                	cmp    %ecx,%edi
  803385:	77 65                	ja     8033ec <__udivdi3+0x8c>
  803387:	89 fd                	mov    %edi,%ebp
  803389:	85 ff                	test   %edi,%edi
  80338b:	75 0b                	jne    803398 <__udivdi3+0x38>
  80338d:	b8 01 00 00 00       	mov    $0x1,%eax
  803392:	31 d2                	xor    %edx,%edx
  803394:	f7 f7                	div    %edi
  803396:	89 c5                	mov    %eax,%ebp
  803398:	31 d2                	xor    %edx,%edx
  80339a:	89 c8                	mov    %ecx,%eax
  80339c:	f7 f5                	div    %ebp
  80339e:	89 c1                	mov    %eax,%ecx
  8033a0:	89 d8                	mov    %ebx,%eax
  8033a2:	f7 f5                	div    %ebp
  8033a4:	89 cf                	mov    %ecx,%edi
  8033a6:	89 fa                	mov    %edi,%edx
  8033a8:	83 c4 1c             	add    $0x1c,%esp
  8033ab:	5b                   	pop    %ebx
  8033ac:	5e                   	pop    %esi
  8033ad:	5f                   	pop    %edi
  8033ae:	5d                   	pop    %ebp
  8033af:	c3                   	ret    
  8033b0:	39 ce                	cmp    %ecx,%esi
  8033b2:	77 28                	ja     8033dc <__udivdi3+0x7c>
  8033b4:	0f bd fe             	bsr    %esi,%edi
  8033b7:	83 f7 1f             	xor    $0x1f,%edi
  8033ba:	75 40                	jne    8033fc <__udivdi3+0x9c>
  8033bc:	39 ce                	cmp    %ecx,%esi
  8033be:	72 0a                	jb     8033ca <__udivdi3+0x6a>
  8033c0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8033c4:	0f 87 9e 00 00 00    	ja     803468 <__udivdi3+0x108>
  8033ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8033cf:	89 fa                	mov    %edi,%edx
  8033d1:	83 c4 1c             	add    $0x1c,%esp
  8033d4:	5b                   	pop    %ebx
  8033d5:	5e                   	pop    %esi
  8033d6:	5f                   	pop    %edi
  8033d7:	5d                   	pop    %ebp
  8033d8:	c3                   	ret    
  8033d9:	8d 76 00             	lea    0x0(%esi),%esi
  8033dc:	31 ff                	xor    %edi,%edi
  8033de:	31 c0                	xor    %eax,%eax
  8033e0:	89 fa                	mov    %edi,%edx
  8033e2:	83 c4 1c             	add    $0x1c,%esp
  8033e5:	5b                   	pop    %ebx
  8033e6:	5e                   	pop    %esi
  8033e7:	5f                   	pop    %edi
  8033e8:	5d                   	pop    %ebp
  8033e9:	c3                   	ret    
  8033ea:	66 90                	xchg   %ax,%ax
  8033ec:	89 d8                	mov    %ebx,%eax
  8033ee:	f7 f7                	div    %edi
  8033f0:	31 ff                	xor    %edi,%edi
  8033f2:	89 fa                	mov    %edi,%edx
  8033f4:	83 c4 1c             	add    $0x1c,%esp
  8033f7:	5b                   	pop    %ebx
  8033f8:	5e                   	pop    %esi
  8033f9:	5f                   	pop    %edi
  8033fa:	5d                   	pop    %ebp
  8033fb:	c3                   	ret    
  8033fc:	bd 20 00 00 00       	mov    $0x20,%ebp
  803401:	89 eb                	mov    %ebp,%ebx
  803403:	29 fb                	sub    %edi,%ebx
  803405:	89 f9                	mov    %edi,%ecx
  803407:	d3 e6                	shl    %cl,%esi
  803409:	89 c5                	mov    %eax,%ebp
  80340b:	88 d9                	mov    %bl,%cl
  80340d:	d3 ed                	shr    %cl,%ebp
  80340f:	89 e9                	mov    %ebp,%ecx
  803411:	09 f1                	or     %esi,%ecx
  803413:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803417:	89 f9                	mov    %edi,%ecx
  803419:	d3 e0                	shl    %cl,%eax
  80341b:	89 c5                	mov    %eax,%ebp
  80341d:	89 d6                	mov    %edx,%esi
  80341f:	88 d9                	mov    %bl,%cl
  803421:	d3 ee                	shr    %cl,%esi
  803423:	89 f9                	mov    %edi,%ecx
  803425:	d3 e2                	shl    %cl,%edx
  803427:	8b 44 24 08          	mov    0x8(%esp),%eax
  80342b:	88 d9                	mov    %bl,%cl
  80342d:	d3 e8                	shr    %cl,%eax
  80342f:	09 c2                	or     %eax,%edx
  803431:	89 d0                	mov    %edx,%eax
  803433:	89 f2                	mov    %esi,%edx
  803435:	f7 74 24 0c          	divl   0xc(%esp)
  803439:	89 d6                	mov    %edx,%esi
  80343b:	89 c3                	mov    %eax,%ebx
  80343d:	f7 e5                	mul    %ebp
  80343f:	39 d6                	cmp    %edx,%esi
  803441:	72 19                	jb     80345c <__udivdi3+0xfc>
  803443:	74 0b                	je     803450 <__udivdi3+0xf0>
  803445:	89 d8                	mov    %ebx,%eax
  803447:	31 ff                	xor    %edi,%edi
  803449:	e9 58 ff ff ff       	jmp    8033a6 <__udivdi3+0x46>
  80344e:	66 90                	xchg   %ax,%ax
  803450:	8b 54 24 08          	mov    0x8(%esp),%edx
  803454:	89 f9                	mov    %edi,%ecx
  803456:	d3 e2                	shl    %cl,%edx
  803458:	39 c2                	cmp    %eax,%edx
  80345a:	73 e9                	jae    803445 <__udivdi3+0xe5>
  80345c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80345f:	31 ff                	xor    %edi,%edi
  803461:	e9 40 ff ff ff       	jmp    8033a6 <__udivdi3+0x46>
  803466:	66 90                	xchg   %ax,%ax
  803468:	31 c0                	xor    %eax,%eax
  80346a:	e9 37 ff ff ff       	jmp    8033a6 <__udivdi3+0x46>
  80346f:	90                   	nop

00803470 <__umoddi3>:
  803470:	55                   	push   %ebp
  803471:	57                   	push   %edi
  803472:	56                   	push   %esi
  803473:	53                   	push   %ebx
  803474:	83 ec 1c             	sub    $0x1c,%esp
  803477:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80347b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80347f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803483:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803487:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80348b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80348f:	89 f3                	mov    %esi,%ebx
  803491:	89 fa                	mov    %edi,%edx
  803493:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803497:	89 34 24             	mov    %esi,(%esp)
  80349a:	85 c0                	test   %eax,%eax
  80349c:	75 1a                	jne    8034b8 <__umoddi3+0x48>
  80349e:	39 f7                	cmp    %esi,%edi
  8034a0:	0f 86 a2 00 00 00    	jbe    803548 <__umoddi3+0xd8>
  8034a6:	89 c8                	mov    %ecx,%eax
  8034a8:	89 f2                	mov    %esi,%edx
  8034aa:	f7 f7                	div    %edi
  8034ac:	89 d0                	mov    %edx,%eax
  8034ae:	31 d2                	xor    %edx,%edx
  8034b0:	83 c4 1c             	add    $0x1c,%esp
  8034b3:	5b                   	pop    %ebx
  8034b4:	5e                   	pop    %esi
  8034b5:	5f                   	pop    %edi
  8034b6:	5d                   	pop    %ebp
  8034b7:	c3                   	ret    
  8034b8:	39 f0                	cmp    %esi,%eax
  8034ba:	0f 87 ac 00 00 00    	ja     80356c <__umoddi3+0xfc>
  8034c0:	0f bd e8             	bsr    %eax,%ebp
  8034c3:	83 f5 1f             	xor    $0x1f,%ebp
  8034c6:	0f 84 ac 00 00 00    	je     803578 <__umoddi3+0x108>
  8034cc:	bf 20 00 00 00       	mov    $0x20,%edi
  8034d1:	29 ef                	sub    %ebp,%edi
  8034d3:	89 fe                	mov    %edi,%esi
  8034d5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8034d9:	89 e9                	mov    %ebp,%ecx
  8034db:	d3 e0                	shl    %cl,%eax
  8034dd:	89 d7                	mov    %edx,%edi
  8034df:	89 f1                	mov    %esi,%ecx
  8034e1:	d3 ef                	shr    %cl,%edi
  8034e3:	09 c7                	or     %eax,%edi
  8034e5:	89 e9                	mov    %ebp,%ecx
  8034e7:	d3 e2                	shl    %cl,%edx
  8034e9:	89 14 24             	mov    %edx,(%esp)
  8034ec:	89 d8                	mov    %ebx,%eax
  8034ee:	d3 e0                	shl    %cl,%eax
  8034f0:	89 c2                	mov    %eax,%edx
  8034f2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8034f6:	d3 e0                	shl    %cl,%eax
  8034f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8034fc:	8b 44 24 08          	mov    0x8(%esp),%eax
  803500:	89 f1                	mov    %esi,%ecx
  803502:	d3 e8                	shr    %cl,%eax
  803504:	09 d0                	or     %edx,%eax
  803506:	d3 eb                	shr    %cl,%ebx
  803508:	89 da                	mov    %ebx,%edx
  80350a:	f7 f7                	div    %edi
  80350c:	89 d3                	mov    %edx,%ebx
  80350e:	f7 24 24             	mull   (%esp)
  803511:	89 c6                	mov    %eax,%esi
  803513:	89 d1                	mov    %edx,%ecx
  803515:	39 d3                	cmp    %edx,%ebx
  803517:	0f 82 87 00 00 00    	jb     8035a4 <__umoddi3+0x134>
  80351d:	0f 84 91 00 00 00    	je     8035b4 <__umoddi3+0x144>
  803523:	8b 54 24 04          	mov    0x4(%esp),%edx
  803527:	29 f2                	sub    %esi,%edx
  803529:	19 cb                	sbb    %ecx,%ebx
  80352b:	89 d8                	mov    %ebx,%eax
  80352d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803531:	d3 e0                	shl    %cl,%eax
  803533:	89 e9                	mov    %ebp,%ecx
  803535:	d3 ea                	shr    %cl,%edx
  803537:	09 d0                	or     %edx,%eax
  803539:	89 e9                	mov    %ebp,%ecx
  80353b:	d3 eb                	shr    %cl,%ebx
  80353d:	89 da                	mov    %ebx,%edx
  80353f:	83 c4 1c             	add    $0x1c,%esp
  803542:	5b                   	pop    %ebx
  803543:	5e                   	pop    %esi
  803544:	5f                   	pop    %edi
  803545:	5d                   	pop    %ebp
  803546:	c3                   	ret    
  803547:	90                   	nop
  803548:	89 fd                	mov    %edi,%ebp
  80354a:	85 ff                	test   %edi,%edi
  80354c:	75 0b                	jne    803559 <__umoddi3+0xe9>
  80354e:	b8 01 00 00 00       	mov    $0x1,%eax
  803553:	31 d2                	xor    %edx,%edx
  803555:	f7 f7                	div    %edi
  803557:	89 c5                	mov    %eax,%ebp
  803559:	89 f0                	mov    %esi,%eax
  80355b:	31 d2                	xor    %edx,%edx
  80355d:	f7 f5                	div    %ebp
  80355f:	89 c8                	mov    %ecx,%eax
  803561:	f7 f5                	div    %ebp
  803563:	89 d0                	mov    %edx,%eax
  803565:	e9 44 ff ff ff       	jmp    8034ae <__umoddi3+0x3e>
  80356a:	66 90                	xchg   %ax,%ax
  80356c:	89 c8                	mov    %ecx,%eax
  80356e:	89 f2                	mov    %esi,%edx
  803570:	83 c4 1c             	add    $0x1c,%esp
  803573:	5b                   	pop    %ebx
  803574:	5e                   	pop    %esi
  803575:	5f                   	pop    %edi
  803576:	5d                   	pop    %ebp
  803577:	c3                   	ret    
  803578:	3b 04 24             	cmp    (%esp),%eax
  80357b:	72 06                	jb     803583 <__umoddi3+0x113>
  80357d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803581:	77 0f                	ja     803592 <__umoddi3+0x122>
  803583:	89 f2                	mov    %esi,%edx
  803585:	29 f9                	sub    %edi,%ecx
  803587:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80358b:	89 14 24             	mov    %edx,(%esp)
  80358e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803592:	8b 44 24 04          	mov    0x4(%esp),%eax
  803596:	8b 14 24             	mov    (%esp),%edx
  803599:	83 c4 1c             	add    $0x1c,%esp
  80359c:	5b                   	pop    %ebx
  80359d:	5e                   	pop    %esi
  80359e:	5f                   	pop    %edi
  80359f:	5d                   	pop    %ebp
  8035a0:	c3                   	ret    
  8035a1:	8d 76 00             	lea    0x0(%esi),%esi
  8035a4:	2b 04 24             	sub    (%esp),%eax
  8035a7:	19 fa                	sbb    %edi,%edx
  8035a9:	89 d1                	mov    %edx,%ecx
  8035ab:	89 c6                	mov    %eax,%esi
  8035ad:	e9 71 ff ff ff       	jmp    803523 <__umoddi3+0xb3>
  8035b2:	66 90                	xchg   %ax,%ax
  8035b4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8035b8:	72 ea                	jb     8035a4 <__umoddi3+0x134>
  8035ba:	89 d9                	mov    %ebx,%ecx
  8035bc:	e9 62 ff ff ff       	jmp    803523 <__umoddi3+0xb3>
