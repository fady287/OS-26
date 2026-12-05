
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
  800041:	e8 0b 22 00 00       	call   802251 <sys_lock_cons>
		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 34 80 00       	push   $0x8034e0
  80004e:	e8 d1 0a 00 00       	call   800b24 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 34 80 00       	push   $0x8034e2
  80005e:	e8 c1 0a 00 00       	call   800b24 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 fb 34 80 00       	push   $0x8034fb
  80006e:	e8 b1 0a 00 00       	call   800b24 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 34 80 00       	push   $0x8034e2
  80007e:	e8 a1 0a 00 00       	call   800b24 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 34 80 00       	push   $0x8034e0
  80008e:	e8 91 0a 00 00       	call   800b24 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

		int NumOfElements = 20000 ;
  800096:	c7 45 f4 20 4e 00 00 	movl   $0x4e20,-0xc(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 14 35 80 00       	push   $0x803514
  8000a8:	e8 77 0a 00 00       	call   800b24 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 38 35 80 00       	push   $0x803538
  8000b8:	e8 67 0a 00 00       	call   800b24 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 5a 35 80 00       	push   $0x80355a
  8000c8:	e8 57 0a 00 00       	call   800b24 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 68 35 80 00       	push   $0x803568
  8000d8:	e8 47 0a 00 00       	call   800b24 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 77 35 80 00       	push   $0x803577
  8000e8:	e8 37 0a 00 00       	call   800b24 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 87 35 80 00       	push   $0x803587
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
  800133:	e8 33 21 00 00       	call   80226b <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 cf 1a 00 00       	call   801c16 <malloc>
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
  8001bb:	e8 91 20 00 00       	call   802251 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 90 35 80 00       	push   $0x803590
  8001c8:	e8 57 09 00 00       	call   800b24 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		//		PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d0:	e8 96 20 00 00       	call   80226b <sys_unlock_cons>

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
  8001f2:	68 c4 35 80 00       	push   $0x8035c4
  8001f7:	6a 4a                	push   $0x4a
  8001f9:	68 e6 35 80 00       	push   $0x8035e6
  8001fe:	e8 53 06 00 00       	call   800856 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 49 20 00 00       	call   802251 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 04 36 80 00       	push   $0x803604
  800210:	e8 0f 09 00 00       	call   800b24 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 38 36 80 00       	push   $0x803638
  800220:	e8 ff 08 00 00       	call   800b24 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 6c 36 80 00       	push   $0x80366c
  800230:	e8 ef 08 00 00       	call   800b24 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800238:	e8 2e 20 00 00       	call   80226b <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80023d:	e8 0f 20 00 00       	call   802251 <sys_lock_cons>

		cprintf("Do you want to repeat (y/n): ") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 9e 36 80 00       	push   $0x80369e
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
  800280:	e8 e6 1f 00 00       	call   80226b <sys_unlock_cons>

	} while (Chose == 'y');
  800285:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800289:	0f 84 b2 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80028f:	e8 3d 23 00 00       	call   8025d1 <inctst>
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
  800537:	68 e0 34 80 00       	push   $0x8034e0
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
  800559:	68 bc 36 80 00       	push   $0x8036bc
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
  800587:	68 c1 36 80 00       	push   $0x8036c1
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
  8005ab:	e8 e9 1d 00 00       	call   802399 <sys_cputc>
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
  8005bc:	e8 77 1c 00 00       	call   802238 <sys_cgetc>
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
  8005e5:	e8 df 1e 00 00       	call   8024c9 <sys_getenvindex>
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
  800656:	bb 43 38 80 00       	mov    $0x803843,%ebx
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
  80068e:	e8 36 20 00 00       	call   8026c9 <sys_utilities>
  800693:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800696:	e8 b6 1b 00 00       	call   802251 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80069b:	83 ec 0c             	sub    $0xc,%esp
  80069e:	68 e0 36 80 00       	push   $0x8036e0
  8006a3:	e8 7c 04 00 00       	call   800b24 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ae:	85 c0                	test   %eax,%eax
  8006b0:	74 58                	je     80070a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006b2:	e8 30 20 00 00       	call   8026e7 <sys_get_optimal_num_faults>
  8006b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ba:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006c0:	bb a7 38 80 00       	mov    $0x8038a7,%ebx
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
  8006ed:	e8 d7 1f 00 00       	call   8026c9 <sys_utilities>
  8006f2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8006fb:	68 08 37 80 00       	push   $0x803708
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
  800725:	68 2c 37 80 00       	push   $0x80372c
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
  800756:	68 58 37 80 00       	push   $0x803758
  80075b:	e8 c4 03 00 00       	call   800b24 <cprintf>
  800760:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800763:	a1 24 40 80 00       	mov    0x804024,%eax
  800768:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	68 b5 37 80 00       	push   $0x8037b5
  800777:	e8 a8 03 00 00       	call   800b24 <cprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80077f:	83 ec 0c             	sub    $0xc,%esp
  800782:	68 ce 37 80 00       	push   $0x8037ce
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
  8007b1:	68 ea 37 80 00       	push   $0x8037ea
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
  8007ca:	68 f9 37 80 00       	push   $0x8037f9
  8007cf:	e8 50 03 00 00       	call   800b24 <cprintf>
  8007d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007d7:	a1 24 40 80 00       	mov    0x804024,%eax
  8007dc:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	50                   	push   %eax
  8007e6:	68 00 38 80 00       	push   $0x803800
  8007eb:	e8 34 03 00 00       	call   800b24 <cprintf>
  8007f0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8007f3:	a1 24 40 80 00       	mov    0x804024,%eax
  8007f8:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8007fe:	83 ec 08             	sub    $0x8,%esp
  800801:	50                   	push   %eax
  800802:	68 20 38 80 00       	push   $0x803820
  800807:	e8 18 03 00 00       	call   800b24 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80080f:	83 ec 0c             	sub    $0xc,%esp
  800812:	68 e0 36 80 00       	push   $0x8036e0
  800817:	e8 08 03 00 00       	call   800b24 <cprintf>
  80081c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80081f:	e8 47 1a 00 00       	call   80226b <sys_unlock_cons>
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
  80083d:	e8 53 1c 00 00       	call   802495 <sys_destroy_env>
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
  80084e:	e8 a8 1c 00 00       	call   8024fb <sys_exit_env>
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
  800877:	68 0c 39 80 00       	push   $0x80390c
  80087c:	e8 a3 02 00 00       	call   800b24 <cprintf>
  800881:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800884:	a1 04 40 80 00       	mov    0x804004,%eax
  800889:	83 ec 0c             	sub    $0xc,%esp
  80088c:	ff 75 0c             	pushl  0xc(%ebp)
  80088f:	ff 75 08             	pushl  0x8(%ebp)
  800892:	50                   	push   %eax
  800893:	68 14 39 80 00       	push   $0x803914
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
  8008b9:	68 3c 39 80 00       	push   $0x80393c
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
  8008e8:	68 40 39 80 00       	push   $0x803940
  8008ed:	6a 26                	push   $0x26
  8008ef:	68 8c 39 80 00       	push   $0x80398c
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
  8009bd:	68 98 39 80 00       	push   $0x803998
  8009c2:	6a 3a                	push   $0x3a
  8009c4:	68 8c 39 80 00       	push   $0x80398c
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
  800a30:	68 ec 39 80 00       	push   $0x8039ec
  800a35:	6a 44                	push   $0x44
  800a37:	68 8c 39 80 00       	push   $0x80398c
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
  800a8f:	e8 79 17 00 00       	call   80220d <sys_cputs>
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
  800b0d:	e8 fb 16 00 00       	call   80220d <sys_cputs>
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
  800b9c:	e8 b0 16 00 00       	call   802251 <sys_lock_cons>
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
  800bbc:	e8 aa 16 00 00       	call   80226b <sys_unlock_cons>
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
  800c06:	e8 55 26 00 00       	call   803260 <__udivdi3>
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
  800c56:	e8 15 27 00 00       	call   803370 <__umoddi3>
  800c5b:	83 c4 10             	add    $0x10,%esp
  800c5e:	05 54 3c 80 00       	add    $0x803c54,%eax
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
  800db1:	8b 04 85 78 3c 80 00 	mov    0x803c78(,%eax,4),%eax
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
  800e92:	8b 34 9d c0 3a 80 00 	mov    0x803ac0(,%ebx,4),%esi
  800e99:	85 f6                	test   %esi,%esi
  800e9b:	75 19                	jne    800eb6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e9d:	53                   	push   %ebx
  800e9e:	68 65 3c 80 00       	push   $0x803c65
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
  800eb7:	68 6e 3c 80 00       	push   $0x803c6e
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
  800ee4:	be 71 3c 80 00       	mov    $0x803c71,%esi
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
  801a18:	e8 38 0d 00 00       	call   802755 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a1d:	e8 e2 0b 00 00       	call   802604 <sys_get_uheap_strategy>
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
  801a7d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a84:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801a89:	74 1d                	je     801aa8 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a95:	8b 55 08             	mov    0x8(%ebp),%edx
  801a98:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801a9f:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801aa6:	eb 0f                	jmp    801ab7 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ab2:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aba:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ac6:	74 1d                	je     801ae5 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  801acb:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ad2:	8b 55 08             	mov    0x8(%ebp),%edx
  801ad5:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801adc:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801ae3:	eb 0f                	jmp    801af4 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aef:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801af4:	8b 45 08             	mov    0x8(%ebp),%eax
  801af7:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801afe:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801b02:	8b 45 08             	mov    0x8(%ebp),%eax
  801b05:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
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
  801b1c:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801b23:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801b2a:	75 1a                	jne    801b46 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801b2c:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801b32:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b35:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801b3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b3f:	a3 08 40 80 00       	mov    %eax,0x804008
  801b44:	eb 21                	jmp    801b67 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801b46:	8b 45 08             	mov    0x8(%ebp),%eax
  801b49:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b53:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b60:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801b67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b71:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b76:	74 16                	je     801b8e <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801b78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b82:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b85:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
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
  801ba7:	e8 6a 00 00 00       	call   801c16 <malloc>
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
  801bd3:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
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
	uint32 index = ugetindex(va);
  801be9:	ff 75 08             	pushl  0x8(%ebp)
  801bec:	e8 57 fe ff ff       	call   801a48 <ugetindex>
  801bf1:	83 c4 04             	add    $0x4,%esp
  801bf4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801bf7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bfa:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801c01:	00 00 00 00 
	free(va);
  801c05:	83 ec 0c             	sub    $0xc,%esp
  801c08:	ff 75 08             	pushl  0x8(%ebp)
  801c0b:	e8 4c 02 00 00       	call   801e5c <free>
  801c10:	83 c4 10             	add    $0x10,%esp
}
  801c13:	90                   	nop
  801c14:	c9                   	leave  
  801c15:	c3                   	ret    

00801c16 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801c16:	55                   	push   %ebp
  801c17:	89 e5                	mov    %esp,%ebp
  801c19:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c1c:	e8 e8 fd ff ff       	call   801a09 <uheap_init>
	if (size == 0) return NULL ;
  801c21:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c25:	75 0a                	jne    801c31 <malloc+0x1b>
  801c27:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2c:	e9 29 02 00 00       	jmp    801e5a <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c31:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c38:	77 13                	ja     801c4d <malloc+0x37>
  801c3a:	83 ec 0c             	sub    $0xc,%esp
  801c3d:	ff 75 08             	pushl  0x8(%ebp)
  801c40:	e8 ca 0b 00 00       	call   80280f <alloc_block>
  801c45:	83 c4 10             	add    $0x10,%esp
  801c48:	e9 0d 02 00 00       	jmp    801e5a <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c4d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c54:	76 0a                	jbe    801c60 <malloc+0x4a>
  801c56:	b8 00 00 00 00       	mov    $0x0,%eax
  801c5b:	e9 fa 01 00 00       	jmp    801e5a <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801c60:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801c67:	8b 55 08             	mov    0x8(%ebp),%edx
  801c6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c6d:	01 d0                	add    %edx,%eax
  801c6f:	48                   	dec    %eax
  801c70:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c76:	ba 00 00 00 00       	mov    $0x0,%edx
  801c7b:	f7 75 ec             	divl   -0x14(%ebp)
  801c7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c81:	29 d0                	sub    %edx,%eax
  801c83:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801c86:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801c8d:	a1 08 40 80 00       	mov    0x804008,%eax
  801c92:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c95:	eb 4b                	jmp    801ce2 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801c97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ca1:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ca4:	75 08                	jne    801cae <malloc+0x98>
			mx = cur;
  801ca6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801cac:	eb 3d                	jmp    801ceb <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801cae:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cb5:	74 18                	je     801ccf <malloc+0xb9>
  801cb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cba:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801cc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ccb:	39 c2                	cmp    %eax,%edx
  801ccd:	73 06                	jae    801cd5 <malloc+0xbf>
  801ccf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801cd5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ce2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ce9:	75 ac                	jne    801c97 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801ceb:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cf2:	0f 84 a3 00 00 00    	je     801d9b <malloc+0x185>
  801cf8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cfb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d02:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d05:	0f 86 90 00 00 00    	jbe    801d9b <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801d0b:	83 ec 0c             	sub    $0xc,%esp
  801d0e:	ff 75 f0             	pushl  -0x10(%ebp)
  801d11:	e8 51 fd ff ff       	call   801a67 <ugetaddr>
  801d16:	83 c4 10             	add    $0x10,%esp
  801d19:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d1f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d26:	2b 45 08             	sub    0x8(%ebp),%eax
  801d29:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2f:	c1 e8 0c             	shr    $0xc,%eax
  801d32:	89 c2                	mov    %eax,%edx
  801d34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d37:	01 d0                	add    %edx,%eax
  801d39:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801d46:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d49:	83 ec 0c             	sub    $0xc,%esp
  801d4c:	ff 75 f0             	pushl  -0x10(%ebp)
  801d4f:	e8 23 fd ff ff       	call   801a77 <uremgap>
  801d54:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d5a:	8b 55 08             	mov    0x8(%ebp),%edx
  801d5d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801d64:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d67:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d6a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801d71:	83 ec 08             	sub    $0x8,%esp
  801d74:	ff 75 dc             	pushl  -0x24(%ebp)
  801d77:	ff 75 d8             	pushl  -0x28(%ebp)
  801d7a:	e8 94 fd ff ff       	call   801b13 <uaddgap>
  801d7f:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d82:	83 ec 08             	sub    $0x8,%esp
  801d85:	ff 75 08             	pushl  0x8(%ebp)
  801d88:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d8b:	e8 a9 09 00 00       	call   802739 <sys_allocate_user_mem>
  801d90:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801d93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d96:	e9 bf 00 00 00       	jmp    801e5a <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801d9b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801da2:	74 51                	je     801df5 <malloc+0x1df>
  801da4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801da7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dae:	3b 45 08             	cmp    0x8(%ebp),%eax
  801db1:	75 42                	jne    801df5 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801db3:	83 ec 0c             	sub    $0xc,%esp
  801db6:	ff 75 f0             	pushl  -0x10(%ebp)
  801db9:	e8 a9 fc ff ff       	call   801a67 <ugetaddr>
  801dbe:	83 c4 10             	add    $0x10,%esp
  801dc1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801dc4:	83 ec 0c             	sub    $0xc,%esp
  801dc7:	ff 75 f0             	pushl  -0x10(%ebp)
  801dca:	e8 a8 fc ff ff       	call   801a77 <uremgap>
  801dcf:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801dd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dd5:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd8:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801ddf:	83 ec 08             	sub    $0x8,%esp
  801de2:	ff 75 08             	pushl  0x8(%ebp)
  801de5:	ff 75 d4             	pushl  -0x2c(%ebp)
  801de8:	e8 4c 09 00 00       	call   802739 <sys_allocate_user_mem>
  801ded:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801df0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801df3:	eb 65                	jmp    801e5a <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801df5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801dfa:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801dff:	29 c2                	sub    %eax,%edx
  801e01:	89 d0                	mov    %edx,%eax
  801e03:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e06:	73 07                	jae    801e0f <malloc+0x1f9>
  801e08:	b8 00 00 00 00       	mov    $0x0,%eax
  801e0d:	eb 4b                	jmp    801e5a <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801e0f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e14:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801e17:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e1a:	83 ec 0c             	sub    $0xc,%esp
  801e1d:	50                   	push   %eax
  801e1e:	e8 25 fc ff ff       	call   801a48 <ugetindex>
  801e23:	83 c4 10             	add    $0x10,%esp
  801e26:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e29:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e2c:	8b 55 08             	mov    0x8(%ebp),%edx
  801e2f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801e36:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801e3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3f:	01 d0                	add    %edx,%eax
  801e41:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801e46:	83 ec 08             	sub    $0x8,%esp
  801e49:	ff 75 08             	pushl  0x8(%ebp)
  801e4c:	ff 75 d0             	pushl  -0x30(%ebp)
  801e4f:	e8 e5 08 00 00       	call   802739 <sys_allocate_user_mem>
  801e54:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e57:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e5a:	c9                   	leave  
  801e5b:	c3                   	ret    

00801e5c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e5c:	55                   	push   %ebp
  801e5d:	89 e5                	mov    %esp,%ebp
  801e5f:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e62:	8b 45 08             	mov    0x8(%ebp),%eax
  801e65:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e6b:	85 c0                	test   %eax,%eax
  801e6d:	0f 89 fd 01 00 00    	jns    802070 <free+0x214>
  801e73:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e78:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e7b:	0f 83 ef 01 00 00    	jae    802070 <free+0x214>
  801e81:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e85:	0f 84 e5 01 00 00    	je     802070 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801e8b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e8e:	50                   	push   %eax
  801e8f:	e8 b4 fb ff ff       	call   801a48 <ugetindex>
  801e94:	83 c4 04             	add    $0x4,%esp
  801e97:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801e9a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e9d:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ea4:	85 c0                	test   %eax,%eax
  801ea6:	74 13                	je     801ebb <free+0x5f>
		free_block(virtual_address);
  801ea8:	83 ec 0c             	sub    $0xc,%esp
  801eab:	ff 75 08             	pushl  0x8(%ebp)
  801eae:	e8 12 0e 00 00       	call   802cc5 <free_block>
  801eb3:	83 c4 10             	add    $0x10,%esp
		return;
  801eb6:	e9 b9 01 00 00       	jmp    802074 <free+0x218>
	}
	uint32 size = usz[index];
  801ebb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebe:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ec5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801ec8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ecb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ece:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ed5:	a1 08 40 80 00       	mov    0x804008,%eax
  801eda:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801edd:	eb 1b                	jmp    801efa <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801edf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ee5:	73 1e                	jae    801f05 <free+0xa9>
  801ee7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eea:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801eed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef0:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ef7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801efa:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f01:	75 dc                	jne    801edf <free+0x83>
  801f03:	eb 01                	jmp    801f06 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801f05:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801f06:	83 ec 08             	sub    $0x8,%esp
  801f09:	ff 75 e0             	pushl  -0x20(%ebp)
  801f0c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f0f:	e8 ff fb ff ff       	call   801b13 <uaddgap>
  801f14:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801f17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f1a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f21:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f27:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f2e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f31:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f38:	74 55                	je     801f8f <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f44:	c1 e8 0c             	shr    $0xc,%eax
  801f47:	89 c2                	mov    %eax,%edx
  801f49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f4c:	01 d0                	add    %edx,%eax
  801f4e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f51:	75 3c                	jne    801f8f <free+0x133>
			usz[cur] += usz[nxt];
  801f53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f56:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801f5d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f60:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f67:	01 c2                	add    %eax,%edx
  801f69:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f6c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801f73:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f76:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f7d:	00 00 00 00 
			uremgap(nxt);
  801f81:	83 ec 0c             	sub    $0xc,%esp
  801f84:	ff 75 dc             	pushl  -0x24(%ebp)
  801f87:	e8 eb fa ff ff       	call   801a77 <uremgap>
  801f8c:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801f8f:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801f96:	74 5b                	je     801ff3 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801f98:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f9b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fa2:	c1 e8 0c             	shr    $0xc,%eax
  801fa5:	89 c2                	mov    %eax,%edx
  801fa7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801faa:	01 d0                	add    %edx,%eax
  801fac:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801faf:	75 42                	jne    801ff3 <free+0x197>
			usz[prv] += usz[cur];
  801fb1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fb4:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801fbb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fbe:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fc5:	01 c2                	add    %eax,%edx
  801fc7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fca:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801fd1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801fdb:	00 00 00 00 
			uremgap(cur);
  801fdf:	83 ec 0c             	sub    $0xc,%esp
  801fe2:	ff 75 e0             	pushl  -0x20(%ebp)
  801fe5:	e8 8d fa ff ff       	call   801a77 <uremgap>
  801fea:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801fed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ff0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ff3:	83 ec 08             	sub    $0x8,%esp
  801ff6:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ff9:	ff 75 ec             	pushl  -0x14(%ebp)
  801ffc:	e8 1c 07 00 00       	call   80271d <sys_free_user_mem>
  802001:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802004:	eb 5c                	jmp    802062 <free+0x206>
		uint32 tmp = ULastGap;
  802006:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80200b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80200e:	83 ec 0c             	sub    $0xc,%esp
  802011:	ff 75 d4             	pushl  -0x2c(%ebp)
  802014:	e8 4e fa ff ff       	call   801a67 <ugetaddr>
  802019:	83 c4 10             	add    $0x10,%esp
  80201c:	89 c2                	mov    %eax,%edx
  80201e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802021:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802028:	01 c2                	add    %eax,%edx
  80202a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80202f:	39 c2                	cmp    %eax,%edx
  802031:	75 40                	jne    802073 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802033:	83 ec 0c             	sub    $0xc,%esp
  802036:	ff 75 d4             	pushl  -0x2c(%ebp)
  802039:	e8 29 fa ff ff       	call   801a67 <ugetaddr>
  80203e:	83 c4 10             	add    $0x10,%esp
  802041:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  802046:	83 ec 0c             	sub    $0xc,%esp
  802049:	ff 75 d4             	pushl  -0x2c(%ebp)
  80204c:	e8 26 fa ff ff       	call   801a77 <uremgap>
  802051:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802054:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802057:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80205e:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802062:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802067:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80206c:	75 98                	jne    802006 <free+0x1aa>
  80206e:	eb 04                	jmp    802074 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802070:	90                   	nop
  802071:	eb 01                	jmp    802074 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802073:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
  802079:	83 ec 38             	sub    $0x38,%esp
  80207c:	8b 45 10             	mov    0x10(%ebp),%eax
  80207f:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802082:	e8 82 f9 ff ff       	call   801a09 <uheap_init>
	if (size == 0) return NULL ;
  802087:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80208b:	75 0a                	jne    802097 <smalloc+0x21>
  80208d:	b8 00 00 00 00       	mov    $0x0,%eax
  802092:	e9 87 00 00 00       	jmp    80211e <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802097:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80209e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a4:	01 d0                	add    %edx,%eax
  8020a6:	48                   	dec    %eax
  8020a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8020b2:	f7 75 f4             	divl   -0xc(%ebp)
  8020b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b8:	29 d0                	sub    %edx,%eax
  8020ba:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020bd:	83 ec 0c             	sub    $0xc,%esp
  8020c0:	ff 75 ec             	pushl  -0x14(%ebp)
  8020c3:	e8 4e fb ff ff       	call   801c16 <malloc>
  8020c8:	83 c4 10             	add    $0x10,%esp
  8020cb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020ce:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020d2:	75 07                	jne    8020db <smalloc+0x65>
  8020d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8020d9:	eb 43                	jmp    80211e <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020db:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020df:	ff 75 e8             	pushl  -0x18(%ebp)
  8020e2:	50                   	push   %eax
  8020e3:	ff 75 0c             	pushl  0xc(%ebp)
  8020e6:	ff 75 08             	pushl  0x8(%ebp)
  8020e9:	e8 eb 02 00 00       	call   8023d9 <sys_create_shared_object>
  8020ee:	83 c4 10             	add    $0x10,%esp
  8020f1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8020f4:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8020f8:	74 0c                	je     802106 <smalloc+0x90>
  8020fa:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8020fe:	74 06                	je     802106 <smalloc+0x90>
  802100:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802104:	75 15                	jne    80211b <smalloc+0xa5>
		free(va);
  802106:	83 ec 0c             	sub    $0xc,%esp
  802109:	ff 75 e8             	pushl  -0x18(%ebp)
  80210c:	e8 4b fd ff ff       	call   801e5c <free>
  802111:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802114:	b8 00 00 00 00       	mov    $0x0,%eax
  802119:	eb 03                	jmp    80211e <smalloc+0xa8>
	}
	return va;
  80211b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80211e:	c9                   	leave  
  80211f:	c3                   	ret    

00802120 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802120:	55                   	push   %ebp
  802121:	89 e5                	mov    %esp,%ebp
  802123:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802126:	e8 de f8 ff ff       	call   801a09 <uheap_init>
	//==============================================================
	int size = 0;
  80212b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802132:	8b 45 08             	mov    0x8(%ebp),%eax
  802135:	83 ec 04             	sub    $0x4,%esp
  802138:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80213b:	52                   	push   %edx
  80213c:	ff 75 0c             	pushl  0xc(%ebp)
  80213f:	50                   	push   %eax
  802140:	e8 be 02 00 00       	call   802403 <sys_get_share_info>
  802145:	83 c4 10             	add    $0x10,%esp
  802148:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80214b:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80214f:	75 07                	jne    802158 <sget+0x38>
  802151:	b8 00 00 00 00       	mov    $0x0,%eax
  802156:	eb 6b                	jmp    8021c3 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802158:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80215f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802162:	89 c2                	mov    %eax,%edx
  802164:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802167:	01 d0                	add    %edx,%eax
  802169:	48                   	dec    %eax
  80216a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80216d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802170:	ba 00 00 00 00       	mov    $0x0,%edx
  802175:	f7 75 f0             	divl   -0x10(%ebp)
  802178:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80217b:	29 d0                	sub    %edx,%eax
  80217d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802180:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802183:	83 ec 0c             	sub    $0xc,%esp
  802186:	50                   	push   %eax
  802187:	e8 8a fa ff ff       	call   801c16 <malloc>
  80218c:	83 c4 10             	add    $0x10,%esp
  80218f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802192:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802196:	75 07                	jne    80219f <sget+0x7f>
  802198:	b8 00 00 00 00       	mov    $0x0,%eax
  80219d:	eb 24                	jmp    8021c3 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80219f:	83 ec 08             	sub    $0x8,%esp
  8021a2:	ff 75 e8             	pushl  -0x18(%ebp)
  8021a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8021a8:	e8 74 02 00 00       	call   802421 <sys_get_shared_object>
  8021ad:	83 c4 10             	add    $0x10,%esp
  8021b0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8021b3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021b7:	75 05                	jne    8021be <sget+0x9e>
  8021b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021bc:	eb 05                	jmp    8021c3 <sget+0xa3>
	else return NULL;
  8021be:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
  8021c8:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8021cb:	83 ec 04             	sub    $0x4,%esp
  8021ce:	68 e8 3d 80 00       	push   $0x803de8
  8021d3:	68 0f 01 00 00       	push   $0x10f
  8021d8:	68 0c 3e 80 00       	push   $0x803e0c
  8021dd:	e8 74 e6 ff ff       	call   800856 <_panic>

008021e2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021e2:	55                   	push   %ebp
  8021e3:	89 e5                	mov    %esp,%ebp
  8021e5:	57                   	push   %edi
  8021e6:	56                   	push   %esi
  8021e7:	53                   	push   %ebx
  8021e8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021f4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021f7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021fa:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8021fd:	cd 30                	int    $0x30
  8021ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802202:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802205:	83 c4 10             	add    $0x10,%esp
  802208:	5b                   	pop    %ebx
  802209:	5e                   	pop    %esi
  80220a:	5f                   	pop    %edi
  80220b:	5d                   	pop    %ebp
  80220c:	c3                   	ret    

0080220d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80220d:	55                   	push   %ebp
  80220e:	89 e5                	mov    %esp,%ebp
  802210:	83 ec 04             	sub    $0x4,%esp
  802213:	8b 45 10             	mov    0x10(%ebp),%eax
  802216:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802219:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80221c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802220:	8b 45 08             	mov    0x8(%ebp),%eax
  802223:	6a 00                	push   $0x0
  802225:	51                   	push   %ecx
  802226:	52                   	push   %edx
  802227:	ff 75 0c             	pushl  0xc(%ebp)
  80222a:	50                   	push   %eax
  80222b:	6a 00                	push   $0x0
  80222d:	e8 b0 ff ff ff       	call   8021e2 <syscall>
  802232:	83 c4 18             	add    $0x18,%esp
}
  802235:	90                   	nop
  802236:	c9                   	leave  
  802237:	c3                   	ret    

00802238 <sys_cgetc>:

int
sys_cgetc(void)
{
  802238:	55                   	push   %ebp
  802239:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80223b:	6a 00                	push   $0x0
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	6a 02                	push   $0x2
  802247:	e8 96 ff ff ff       	call   8021e2 <syscall>
  80224c:	83 c4 18             	add    $0x18,%esp
}
  80224f:	c9                   	leave  
  802250:	c3                   	ret    

00802251 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802251:	55                   	push   %ebp
  802252:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	6a 00                	push   $0x0
  80225a:	6a 00                	push   $0x0
  80225c:	6a 00                	push   $0x0
  80225e:	6a 03                	push   $0x3
  802260:	e8 7d ff ff ff       	call   8021e2 <syscall>
  802265:	83 c4 18             	add    $0x18,%esp
}
  802268:	90                   	nop
  802269:	c9                   	leave  
  80226a:	c3                   	ret    

0080226b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80226b:	55                   	push   %ebp
  80226c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80226e:	6a 00                	push   $0x0
  802270:	6a 00                	push   $0x0
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 00                	push   $0x0
  802278:	6a 04                	push   $0x4
  80227a:	e8 63 ff ff ff       	call   8021e2 <syscall>
  80227f:	83 c4 18             	add    $0x18,%esp
}
  802282:	90                   	nop
  802283:	c9                   	leave  
  802284:	c3                   	ret    

00802285 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802285:	55                   	push   %ebp
  802286:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802288:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228b:	8b 45 08             	mov    0x8(%ebp),%eax
  80228e:	6a 00                	push   $0x0
  802290:	6a 00                	push   $0x0
  802292:	6a 00                	push   $0x0
  802294:	52                   	push   %edx
  802295:	50                   	push   %eax
  802296:	6a 08                	push   $0x8
  802298:	e8 45 ff ff ff       	call   8021e2 <syscall>
  80229d:	83 c4 18             	add    $0x18,%esp
}
  8022a0:	c9                   	leave  
  8022a1:	c3                   	ret    

008022a2 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022a2:	55                   	push   %ebp
  8022a3:	89 e5                	mov    %esp,%ebp
  8022a5:	56                   	push   %esi
  8022a6:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022a7:	8b 75 18             	mov    0x18(%ebp),%esi
  8022aa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022ad:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b6:	56                   	push   %esi
  8022b7:	53                   	push   %ebx
  8022b8:	51                   	push   %ecx
  8022b9:	52                   	push   %edx
  8022ba:	50                   	push   %eax
  8022bb:	6a 09                	push   $0x9
  8022bd:	e8 20 ff ff ff       	call   8021e2 <syscall>
  8022c2:	83 c4 18             	add    $0x18,%esp
}
  8022c5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022c8:	5b                   	pop    %ebx
  8022c9:	5e                   	pop    %esi
  8022ca:	5d                   	pop    %ebp
  8022cb:	c3                   	ret    

008022cc <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022cc:	55                   	push   %ebp
  8022cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022cf:	6a 00                	push   $0x0
  8022d1:	6a 00                	push   $0x0
  8022d3:	6a 00                	push   $0x0
  8022d5:	6a 00                	push   $0x0
  8022d7:	ff 75 08             	pushl  0x8(%ebp)
  8022da:	6a 0a                	push   $0xa
  8022dc:	e8 01 ff ff ff       	call   8021e2 <syscall>
  8022e1:	83 c4 18             	add    $0x18,%esp
}
  8022e4:	c9                   	leave  
  8022e5:	c3                   	ret    

008022e6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022e6:	55                   	push   %ebp
  8022e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022e9:	6a 00                	push   $0x0
  8022eb:	6a 00                	push   $0x0
  8022ed:	6a 00                	push   $0x0
  8022ef:	ff 75 0c             	pushl  0xc(%ebp)
  8022f2:	ff 75 08             	pushl  0x8(%ebp)
  8022f5:	6a 0b                	push   $0xb
  8022f7:	e8 e6 fe ff ff       	call   8021e2 <syscall>
  8022fc:	83 c4 18             	add    $0x18,%esp
}
  8022ff:	c9                   	leave  
  802300:	c3                   	ret    

00802301 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802301:	55                   	push   %ebp
  802302:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802304:	6a 00                	push   $0x0
  802306:	6a 00                	push   $0x0
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 0c                	push   $0xc
  802310:	e8 cd fe ff ff       	call   8021e2 <syscall>
  802315:	83 c4 18             	add    $0x18,%esp
}
  802318:	c9                   	leave  
  802319:	c3                   	ret    

0080231a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80231a:	55                   	push   %ebp
  80231b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80231d:	6a 00                	push   $0x0
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 0d                	push   $0xd
  802329:	e8 b4 fe ff ff       	call   8021e2 <syscall>
  80232e:	83 c4 18             	add    $0x18,%esp
}
  802331:	c9                   	leave  
  802332:	c3                   	ret    

00802333 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802333:	55                   	push   %ebp
  802334:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802336:	6a 00                	push   $0x0
  802338:	6a 00                	push   $0x0
  80233a:	6a 00                	push   $0x0
  80233c:	6a 00                	push   $0x0
  80233e:	6a 00                	push   $0x0
  802340:	6a 0e                	push   $0xe
  802342:	e8 9b fe ff ff       	call   8021e2 <syscall>
  802347:	83 c4 18             	add    $0x18,%esp
}
  80234a:	c9                   	leave  
  80234b:	c3                   	ret    

0080234c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80234c:	55                   	push   %ebp
  80234d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80234f:	6a 00                	push   $0x0
  802351:	6a 00                	push   $0x0
  802353:	6a 00                	push   $0x0
  802355:	6a 00                	push   $0x0
  802357:	6a 00                	push   $0x0
  802359:	6a 0f                	push   $0xf
  80235b:	e8 82 fe ff ff       	call   8021e2 <syscall>
  802360:	83 c4 18             	add    $0x18,%esp
}
  802363:	c9                   	leave  
  802364:	c3                   	ret    

00802365 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802365:	55                   	push   %ebp
  802366:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802368:	6a 00                	push   $0x0
  80236a:	6a 00                	push   $0x0
  80236c:	6a 00                	push   $0x0
  80236e:	6a 00                	push   $0x0
  802370:	ff 75 08             	pushl  0x8(%ebp)
  802373:	6a 10                	push   $0x10
  802375:	e8 68 fe ff ff       	call   8021e2 <syscall>
  80237a:	83 c4 18             	add    $0x18,%esp
}
  80237d:	c9                   	leave  
  80237e:	c3                   	ret    

0080237f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80237f:	55                   	push   %ebp
  802380:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	6a 00                	push   $0x0
  80238a:	6a 00                	push   $0x0
  80238c:	6a 11                	push   $0x11
  80238e:	e8 4f fe ff ff       	call   8021e2 <syscall>
  802393:	83 c4 18             	add    $0x18,%esp
}
  802396:	90                   	nop
  802397:	c9                   	leave  
  802398:	c3                   	ret    

00802399 <sys_cputc>:

void
sys_cputc(const char c)
{
  802399:	55                   	push   %ebp
  80239a:	89 e5                	mov    %esp,%ebp
  80239c:	83 ec 04             	sub    $0x4,%esp
  80239f:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023a5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023a9:	6a 00                	push   $0x0
  8023ab:	6a 00                	push   $0x0
  8023ad:	6a 00                	push   $0x0
  8023af:	6a 00                	push   $0x0
  8023b1:	50                   	push   %eax
  8023b2:	6a 01                	push   $0x1
  8023b4:	e8 29 fe ff ff       	call   8021e2 <syscall>
  8023b9:	83 c4 18             	add    $0x18,%esp
}
  8023bc:	90                   	nop
  8023bd:	c9                   	leave  
  8023be:	c3                   	ret    

008023bf <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023bf:	55                   	push   %ebp
  8023c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023c2:	6a 00                	push   $0x0
  8023c4:	6a 00                	push   $0x0
  8023c6:	6a 00                	push   $0x0
  8023c8:	6a 00                	push   $0x0
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 14                	push   $0x14
  8023ce:	e8 0f fe ff ff       	call   8021e2 <syscall>
  8023d3:	83 c4 18             	add    $0x18,%esp
}
  8023d6:	90                   	nop
  8023d7:	c9                   	leave  
  8023d8:	c3                   	ret    

008023d9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023d9:	55                   	push   %ebp
  8023da:	89 e5                	mov    %esp,%ebp
  8023dc:	83 ec 04             	sub    $0x4,%esp
  8023df:	8b 45 10             	mov    0x10(%ebp),%eax
  8023e2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023e5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023e8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ef:	6a 00                	push   $0x0
  8023f1:	51                   	push   %ecx
  8023f2:	52                   	push   %edx
  8023f3:	ff 75 0c             	pushl  0xc(%ebp)
  8023f6:	50                   	push   %eax
  8023f7:	6a 15                	push   $0x15
  8023f9:	e8 e4 fd ff ff       	call   8021e2 <syscall>
  8023fe:	83 c4 18             	add    $0x18,%esp
}
  802401:	c9                   	leave  
  802402:	c3                   	ret    

00802403 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802403:	55                   	push   %ebp
  802404:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802406:	8b 55 10             	mov    0x10(%ebp),%edx
  802409:	8b 45 0c             	mov    0xc(%ebp),%eax
  80240c:	6a 00                	push   $0x0
  80240e:	6a 00                	push   $0x0
  802410:	52                   	push   %edx
  802411:	50                   	push   %eax
  802412:	ff 75 08             	pushl  0x8(%ebp)
  802415:	6a 16                	push   $0x16
  802417:	e8 c6 fd ff ff       	call   8021e2 <syscall>
  80241c:	83 c4 18             	add    $0x18,%esp
}
  80241f:	c9                   	leave  
  802420:	c3                   	ret    

00802421 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802421:	55                   	push   %ebp
  802422:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802424:	8b 55 0c             	mov    0xc(%ebp),%edx
  802427:	8b 45 08             	mov    0x8(%ebp),%eax
  80242a:	6a 00                	push   $0x0
  80242c:	6a 00                	push   $0x0
  80242e:	6a 00                	push   $0x0
  802430:	52                   	push   %edx
  802431:	50                   	push   %eax
  802432:	6a 17                	push   $0x17
  802434:	e8 a9 fd ff ff       	call   8021e2 <syscall>
  802439:	83 c4 18             	add    $0x18,%esp
}
  80243c:	c9                   	leave  
  80243d:	c3                   	ret    

0080243e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80243e:	55                   	push   %ebp
  80243f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802441:	8b 55 0c             	mov    0xc(%ebp),%edx
  802444:	8b 45 08             	mov    0x8(%ebp),%eax
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 00                	push   $0x0
  80244d:	52                   	push   %edx
  80244e:	50                   	push   %eax
  80244f:	6a 18                	push   $0x18
  802451:	e8 8c fd ff ff       	call   8021e2 <syscall>
  802456:	83 c4 18             	add    $0x18,%esp
}
  802459:	c9                   	leave  
  80245a:	c3                   	ret    

0080245b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80245b:	55                   	push   %ebp
  80245c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80245e:	8b 45 08             	mov    0x8(%ebp),%eax
  802461:	6a 00                	push   $0x0
  802463:	ff 75 14             	pushl  0x14(%ebp)
  802466:	ff 75 10             	pushl  0x10(%ebp)
  802469:	ff 75 0c             	pushl  0xc(%ebp)
  80246c:	50                   	push   %eax
  80246d:	6a 19                	push   $0x19
  80246f:	e8 6e fd ff ff       	call   8021e2 <syscall>
  802474:	83 c4 18             	add    $0x18,%esp
}
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80247c:	8b 45 08             	mov    0x8(%ebp),%eax
  80247f:	6a 00                	push   $0x0
  802481:	6a 00                	push   $0x0
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	50                   	push   %eax
  802488:	6a 1a                	push   $0x1a
  80248a:	e8 53 fd ff ff       	call   8021e2 <syscall>
  80248f:	83 c4 18             	add    $0x18,%esp
}
  802492:	90                   	nop
  802493:	c9                   	leave  
  802494:	c3                   	ret    

00802495 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802495:	55                   	push   %ebp
  802496:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802498:	8b 45 08             	mov    0x8(%ebp),%eax
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	6a 00                	push   $0x0
  8024a1:	6a 00                	push   $0x0
  8024a3:	50                   	push   %eax
  8024a4:	6a 1b                	push   $0x1b
  8024a6:	e8 37 fd ff ff       	call   8021e2 <syscall>
  8024ab:	83 c4 18             	add    $0x18,%esp
}
  8024ae:	c9                   	leave  
  8024af:	c3                   	ret    

008024b0 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024b0:	55                   	push   %ebp
  8024b1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 05                	push   $0x5
  8024bf:	e8 1e fd ff ff       	call   8021e2 <syscall>
  8024c4:	83 c4 18             	add    $0x18,%esp
}
  8024c7:	c9                   	leave  
  8024c8:	c3                   	ret    

008024c9 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024c9:	55                   	push   %ebp
  8024ca:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	6a 06                	push   $0x6
  8024d8:	e8 05 fd ff ff       	call   8021e2 <syscall>
  8024dd:	83 c4 18             	add    $0x18,%esp
}
  8024e0:	c9                   	leave  
  8024e1:	c3                   	ret    

008024e2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024e2:	55                   	push   %ebp
  8024e3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	6a 00                	push   $0x0
  8024ef:	6a 07                	push   $0x7
  8024f1:	e8 ec fc ff ff       	call   8021e2 <syscall>
  8024f6:	83 c4 18             	add    $0x18,%esp
}
  8024f9:	c9                   	leave  
  8024fa:	c3                   	ret    

008024fb <sys_exit_env>:


void sys_exit_env(void)
{
  8024fb:	55                   	push   %ebp
  8024fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 1c                	push   $0x1c
  80250a:	e8 d3 fc ff ff       	call   8021e2 <syscall>
  80250f:	83 c4 18             	add    $0x18,%esp
}
  802512:	90                   	nop
  802513:	c9                   	leave  
  802514:	c3                   	ret    

00802515 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802515:	55                   	push   %ebp
  802516:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	ff 75 10             	pushl  0x10(%ebp)
  80251f:	ff 75 0c             	pushl  0xc(%ebp)
  802522:	ff 75 08             	pushl  0x8(%ebp)
  802525:	6a 13                	push   $0x13
  802527:	e8 b6 fc ff ff       	call   8021e2 <syscall>
  80252c:	83 c4 18             	add    $0x18,%esp
	return ;
  80252f:	90                   	nop
}
  802530:	c9                   	leave  
  802531:	c3                   	ret    

00802532 <sys_rcr2>:
uint32 sys_rcr2()
{
  802532:	55                   	push   %ebp
  802533:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 1e                	push   $0x1e
  802541:	e8 9c fc ff ff       	call   8021e2 <syscall>
  802546:	83 c4 18             	add    $0x18,%esp
}
  802549:	c9                   	leave  
  80254a:	c3                   	ret    

0080254b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80254b:	55                   	push   %ebp
  80254c:	89 e5                	mov    %esp,%ebp
  80254e:	83 ec 04             	sub    $0x4,%esp
  802551:	8b 45 08             	mov    0x8(%ebp),%eax
  802554:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802557:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80255b:	6a 00                	push   $0x0
  80255d:	6a 00                	push   $0x0
  80255f:	6a 00                	push   $0x0
  802561:	6a 00                	push   $0x0
  802563:	50                   	push   %eax
  802564:	6a 1f                	push   $0x1f
  802566:	e8 77 fc ff ff       	call   8021e2 <syscall>
  80256b:	83 c4 18             	add    $0x18,%esp
	return ;
  80256e:	90                   	nop
}
  80256f:	c9                   	leave  
  802570:	c3                   	ret    

00802571 <rsttst>:
void rsttst()
{
  802571:	55                   	push   %ebp
  802572:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802574:	6a 00                	push   $0x0
  802576:	6a 00                	push   $0x0
  802578:	6a 00                	push   $0x0
  80257a:	6a 00                	push   $0x0
  80257c:	6a 00                	push   $0x0
  80257e:	6a 21                	push   $0x21
  802580:	e8 5d fc ff ff       	call   8021e2 <syscall>
  802585:	83 c4 18             	add    $0x18,%esp
	return ;
  802588:	90                   	nop
}
  802589:	c9                   	leave  
  80258a:	c3                   	ret    

0080258b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80258b:	55                   	push   %ebp
  80258c:	89 e5                	mov    %esp,%ebp
  80258e:	83 ec 04             	sub    $0x4,%esp
  802591:	8b 45 14             	mov    0x14(%ebp),%eax
  802594:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802597:	8b 55 18             	mov    0x18(%ebp),%edx
  80259a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80259e:	52                   	push   %edx
  80259f:	50                   	push   %eax
  8025a0:	ff 75 10             	pushl  0x10(%ebp)
  8025a3:	ff 75 0c             	pushl  0xc(%ebp)
  8025a6:	ff 75 08             	pushl  0x8(%ebp)
  8025a9:	6a 20                	push   $0x20
  8025ab:	e8 32 fc ff ff       	call   8021e2 <syscall>
  8025b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8025b3:	90                   	nop
}
  8025b4:	c9                   	leave  
  8025b5:	c3                   	ret    

008025b6 <chktst>:
void chktst(uint32 n)
{
  8025b6:	55                   	push   %ebp
  8025b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025b9:	6a 00                	push   $0x0
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 00                	push   $0x0
  8025c1:	ff 75 08             	pushl  0x8(%ebp)
  8025c4:	6a 22                	push   $0x22
  8025c6:	e8 17 fc ff ff       	call   8021e2 <syscall>
  8025cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8025ce:	90                   	nop
}
  8025cf:	c9                   	leave  
  8025d0:	c3                   	ret    

008025d1 <inctst>:

void inctst()
{
  8025d1:	55                   	push   %ebp
  8025d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025d4:	6a 00                	push   $0x0
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 23                	push   $0x23
  8025e0:	e8 fd fb ff ff       	call   8021e2 <syscall>
  8025e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e8:	90                   	nop
}
  8025e9:	c9                   	leave  
  8025ea:	c3                   	ret    

008025eb <gettst>:
uint32 gettst()
{
  8025eb:	55                   	push   %ebp
  8025ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 24                	push   $0x24
  8025fa:	e8 e3 fb ff ff       	call   8021e2 <syscall>
  8025ff:	83 c4 18             	add    $0x18,%esp
}
  802602:	c9                   	leave  
  802603:	c3                   	ret    

00802604 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802604:	55                   	push   %ebp
  802605:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802607:	6a 00                	push   $0x0
  802609:	6a 00                	push   $0x0
  80260b:	6a 00                	push   $0x0
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 25                	push   $0x25
  802613:	e8 ca fb ff ff       	call   8021e2 <syscall>
  802618:	83 c4 18             	add    $0x18,%esp
  80261b:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802620:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802625:	c9                   	leave  
  802626:	c3                   	ret    

00802627 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802627:	55                   	push   %ebp
  802628:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80262a:	8b 45 08             	mov    0x8(%ebp),%eax
  80262d:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	6a 00                	push   $0x0
  802638:	6a 00                	push   $0x0
  80263a:	ff 75 08             	pushl  0x8(%ebp)
  80263d:	6a 26                	push   $0x26
  80263f:	e8 9e fb ff ff       	call   8021e2 <syscall>
  802644:	83 c4 18             	add    $0x18,%esp
	return ;
  802647:	90                   	nop
}
  802648:	c9                   	leave  
  802649:	c3                   	ret    

0080264a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80264a:	55                   	push   %ebp
  80264b:	89 e5                	mov    %esp,%ebp
  80264d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80264e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802651:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802654:	8b 55 0c             	mov    0xc(%ebp),%edx
  802657:	8b 45 08             	mov    0x8(%ebp),%eax
  80265a:	6a 00                	push   $0x0
  80265c:	53                   	push   %ebx
  80265d:	51                   	push   %ecx
  80265e:	52                   	push   %edx
  80265f:	50                   	push   %eax
  802660:	6a 27                	push   $0x27
  802662:	e8 7b fb ff ff       	call   8021e2 <syscall>
  802667:	83 c4 18             	add    $0x18,%esp
}
  80266a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80266d:	c9                   	leave  
  80266e:	c3                   	ret    

0080266f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80266f:	55                   	push   %ebp
  802670:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802672:	8b 55 0c             	mov    0xc(%ebp),%edx
  802675:	8b 45 08             	mov    0x8(%ebp),%eax
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	52                   	push   %edx
  80267f:	50                   	push   %eax
  802680:	6a 28                	push   $0x28
  802682:	e8 5b fb ff ff       	call   8021e2 <syscall>
  802687:	83 c4 18             	add    $0x18,%esp
}
  80268a:	c9                   	leave  
  80268b:	c3                   	ret    

0080268c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80268c:	55                   	push   %ebp
  80268d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80268f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802692:	8b 55 0c             	mov    0xc(%ebp),%edx
  802695:	8b 45 08             	mov    0x8(%ebp),%eax
  802698:	6a 00                	push   $0x0
  80269a:	51                   	push   %ecx
  80269b:	ff 75 10             	pushl  0x10(%ebp)
  80269e:	52                   	push   %edx
  80269f:	50                   	push   %eax
  8026a0:	6a 29                	push   $0x29
  8026a2:	e8 3b fb ff ff       	call   8021e2 <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	ff 75 10             	pushl  0x10(%ebp)
  8026b6:	ff 75 0c             	pushl  0xc(%ebp)
  8026b9:	ff 75 08             	pushl  0x8(%ebp)
  8026bc:	6a 12                	push   $0x12
  8026be:	e8 1f fb ff ff       	call   8021e2 <syscall>
  8026c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c6:	90                   	nop
}
  8026c7:	c9                   	leave  
  8026c8:	c3                   	ret    

008026c9 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026c9:	55                   	push   %ebp
  8026ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	52                   	push   %edx
  8026d9:	50                   	push   %eax
  8026da:	6a 2a                	push   $0x2a
  8026dc:	e8 01 fb ff ff       	call   8021e2 <syscall>
  8026e1:	83 c4 18             	add    $0x18,%esp
	return;
  8026e4:	90                   	nop
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 2b                	push   $0x2b
  8026f6:	e8 e7 fa ff ff       	call   8021e2 <syscall>
  8026fb:	83 c4 18             	add    $0x18,%esp
}
  8026fe:	c9                   	leave  
  8026ff:	c3                   	ret    

00802700 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802700:	55                   	push   %ebp
  802701:	89 e5                	mov    %esp,%ebp
  802703:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802706:	83 ec 04             	sub    $0x4,%esp
  802709:	68 18 3e 80 00       	push   $0x803e18
  80270e:	68 0a 01 00 00       	push   $0x10a
  802713:	68 28 3e 80 00       	push   $0x803e28
  802718:	e8 39 e1 ff ff       	call   800856 <_panic>

0080271d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802720:	6a 00                	push   $0x0
  802722:	6a 00                	push   $0x0
  802724:	6a 00                	push   $0x0
  802726:	ff 75 0c             	pushl  0xc(%ebp)
  802729:	ff 75 08             	pushl  0x8(%ebp)
  80272c:	6a 33                	push   $0x33
  80272e:	e8 af fa ff ff       	call   8021e2 <syscall>
  802733:	83 c4 18             	add    $0x18,%esp
	return;
  802736:	90                   	nop
}
  802737:	c9                   	leave  
  802738:	c3                   	ret    

00802739 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802739:	55                   	push   %ebp
  80273a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	ff 75 0c             	pushl  0xc(%ebp)
  802745:	ff 75 08             	pushl  0x8(%ebp)
  802748:	6a 34                	push   $0x34
  80274a:	e8 93 fa ff ff       	call   8021e2 <syscall>
  80274f:	83 c4 18             	add    $0x18,%esp
	return ;
  802752:	90                   	nop
}
  802753:	c9                   	leave  
  802754:	c3                   	ret    

00802755 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802755:	55                   	push   %ebp
  802756:	89 e5                	mov    %esp,%ebp
  802758:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80275b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802762:	eb 36                	jmp    80279a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802764:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802767:	c1 e0 04             	shl    $0x4,%eax
  80276a:	05 60 40 80 00       	add    $0x804060,%eax
  80276f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802775:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802778:	c1 e0 04             	shl    $0x4,%eax
  80277b:	05 64 40 80 00       	add    $0x804064,%eax
  802780:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802786:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802789:	c1 e0 04             	shl    $0x4,%eax
  80278c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802791:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802797:	ff 45 fc             	incl   -0x4(%ebp)
  80279a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80279e:	7e c4                	jle    802764 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027a0:	90                   	nop
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    

008027a3 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
  8027a6:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027a9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027b0:	eb 24                	jmp    8027d6 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b5:	c1 e0 04             	shl    $0x4,%eax
  8027b8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027bd:	8b 00                	mov    (%eax),%eax
  8027bf:	83 ec 04             	sub    $0x4,%esp
  8027c2:	50                   	push   %eax
  8027c3:	ff 75 f4             	pushl  -0xc(%ebp)
  8027c6:	68 38 3e 80 00       	push   $0x803e38
  8027cb:	e8 54 e3 ff ff       	call   800b24 <cprintf>
  8027d0:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027d3:	ff 45 f4             	incl   -0xc(%ebp)
  8027d6:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027da:	7e d6                	jle    8027b2 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027dc:	90                   	nop
  8027dd:	c9                   	leave  
  8027de:	c3                   	ret    

008027df <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8027df:	55                   	push   %ebp
  8027e0:	89 e5                	mov    %esp,%ebp
  8027e2:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8027e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e8:	83 e8 0a             	sub    $0xa,%eax
  8027eb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8027ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8027f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027f7:	8a 00                	mov    (%eax),%al
  8027f9:	0f b6 c0             	movzbl %al,%eax
  8027fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8027ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802802:	ba 01 00 00 00       	mov    $0x1,%edx
  802807:	88 c1                	mov    %al,%cl
  802809:	d3 e2                	shl    %cl,%edx
  80280b:	89 d0                	mov    %edx,%eax

}
  80280d:	c9                   	leave  
  80280e:	c3                   	ret    

0080280f <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80280f:	55                   	push   %ebp
  802810:	89 e5                	mov    %esp,%ebp
  802812:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802815:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802819:	75 0a                	jne    802825 <alloc_block+0x16>
  80281b:	b8 00 00 00 00       	mov    $0x0,%eax
  802820:	e9 9e 04 00 00       	jmp    802cc3 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802825:	8b 45 08             	mov    0x8(%ebp),%eax
  802828:	83 c0 0a             	add    $0xa,%eax
  80282b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80282e:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802835:	eb 1e                	jmp    802855 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802837:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283a:	ba 01 00 00 00       	mov    $0x1,%edx
  80283f:	88 c1                	mov    %al,%cl
  802841:	d3 e2                	shl    %cl,%edx
  802843:	89 d0                	mov    %edx,%eax
  802845:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802848:	72 08                	jb     802852 <alloc_block+0x43>
			level=i;
  80284a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80284d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802850:	eb 09                	jmp    80285b <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802852:	ff 45 f0             	incl   -0x10(%ebp)
  802855:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802859:	7e dc                	jle    802837 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80285b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802862:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802865:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802868:	eb 23                	jmp    80288d <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80286a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286d:	c1 e0 04             	shl    $0x4,%eax
  802870:	05 6c 40 80 00       	add    $0x80406c,%eax
  802875:	8b 00                	mov    (%eax),%eax
  802877:	85 c0                	test   %eax,%eax
  802879:	74 0f                	je     80288a <alloc_block+0x7b>
			found = 1;
  80287b:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802882:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802885:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802888:	eb 09                	jmp    802893 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80288a:	ff 45 e4             	incl   -0x1c(%ebp)
  80288d:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802891:	7e d7                	jle    80286a <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802893:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802897:	0f 85 4e 03 00 00    	jne    802beb <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80289d:	e8 f7 f2 ff ff       	call   801b99 <create_buddy_space>
  8028a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8028a5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8028a9:	75 0a                	jne    8028b5 <alloc_block+0xa6>
  8028ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8028b0:	e9 0e 04 00 00       	jmp    802cc3 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8028b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028b8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8028bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028be:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028c4:	05 00 08 00 00       	add    $0x800,%eax
  8028c9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8028cc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028cf:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8028d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028d5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8028d9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028dc:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8028df:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028e2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8028e6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028e9:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8028ec:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8028f0:	75 14                	jne    802906 <alloc_block+0xf7>
  8028f2:	83 ec 04             	sub    $0x4,%esp
  8028f5:	68 48 3e 80 00       	push   $0x803e48
  8028fa:	6a 5a                	push   $0x5a
  8028fc:	68 6b 3e 80 00       	push   $0x803e6b
  802901:	e8 50 df ff ff       	call   800856 <_panic>
  802906:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80290c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80290f:	89 50 02             	mov    %edx,0x2(%eax)
  802912:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802915:	8b 40 02             	mov    0x2(%eax),%eax
  802918:	85 c0                	test   %eax,%eax
  80291a:	74 0d                	je     802929 <alloc_block+0x11a>
  80291c:	a1 10 41 80 00       	mov    0x804110,%eax
  802921:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802924:	89 50 06             	mov    %edx,0x6(%eax)
  802927:	eb 08                	jmp    802931 <alloc_block+0x122>
  802929:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80292c:	a3 14 41 80 00       	mov    %eax,0x804114
  802931:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802934:	a3 10 41 80 00       	mov    %eax,0x804110
  802939:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80293c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802943:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802948:	40                   	inc    %eax
  802949:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80294e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802952:	75 14                	jne    802968 <alloc_block+0x159>
  802954:	83 ec 04             	sub    $0x4,%esp
  802957:	68 48 3e 80 00       	push   $0x803e48
  80295c:	6a 5b                	push   $0x5b
  80295e:	68 6b 3e 80 00       	push   $0x803e6b
  802963:	e8 ee de ff ff       	call   800856 <_panic>
  802968:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80296e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802971:	89 50 02             	mov    %edx,0x2(%eax)
  802974:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802977:	8b 40 02             	mov    0x2(%eax),%eax
  80297a:	85 c0                	test   %eax,%eax
  80297c:	74 0d                	je     80298b <alloc_block+0x17c>
  80297e:	a1 10 41 80 00       	mov    0x804110,%eax
  802983:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802986:	89 50 06             	mov    %edx,0x6(%eax)
  802989:	eb 08                	jmp    802993 <alloc_block+0x184>
  80298b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80298e:	a3 14 41 80 00       	mov    %eax,0x804114
  802993:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802996:	a3 10 41 80 00       	mov    %eax,0x804110
  80299b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80299e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029a5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8029aa:	40                   	inc    %eax
  8029ab:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8029b0:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8029b7:	e9 2f 02 00 00       	jmp    802beb <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8029bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029bf:	c1 e0 04             	shl    $0x4,%eax
  8029c2:	05 60 40 80 00       	add    $0x804060,%eax
  8029c7:	8b 00                	mov    (%eax),%eax
  8029c9:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8029cc:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8029d0:	75 14                	jne    8029e6 <alloc_block+0x1d7>
  8029d2:	83 ec 04             	sub    $0x4,%esp
  8029d5:	68 83 3e 80 00       	push   $0x803e83
  8029da:	6a 62                	push   $0x62
  8029dc:	68 6b 3e 80 00       	push   $0x803e6b
  8029e1:	e8 70 de ff ff       	call   800856 <_panic>
  8029e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029e9:	8b 40 02             	mov    0x2(%eax),%eax
  8029ec:	85 c0                	test   %eax,%eax
  8029ee:	74 11                	je     802a01 <alloc_block+0x1f2>
  8029f0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029f3:	8b 40 02             	mov    0x2(%eax),%eax
  8029f6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8029f9:	8b 52 06             	mov    0x6(%edx),%edx
  8029fc:	89 50 06             	mov    %edx,0x6(%eax)
  8029ff:	eb 14                	jmp    802a15 <alloc_block+0x206>
  802a01:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a04:	8b 40 06             	mov    0x6(%eax),%eax
  802a07:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a0a:	c1 e2 04             	shl    $0x4,%edx
  802a0d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a13:	89 02                	mov    %eax,(%edx)
  802a15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a18:	8b 40 06             	mov    0x6(%eax),%eax
  802a1b:	85 c0                	test   %eax,%eax
  802a1d:	74 11                	je     802a30 <alloc_block+0x221>
  802a1f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a22:	8b 40 06             	mov    0x6(%eax),%eax
  802a25:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a28:	8b 52 02             	mov    0x2(%edx),%edx
  802a2b:	89 50 02             	mov    %edx,0x2(%eax)
  802a2e:	eb 14                	jmp    802a44 <alloc_block+0x235>
  802a30:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a33:	8b 40 02             	mov    0x2(%eax),%eax
  802a36:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a39:	c1 e2 04             	shl    $0x4,%edx
  802a3c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a42:	89 02                	mov    %eax,(%edx)
  802a44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a47:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a4e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a51:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a5b:	c1 e0 04             	shl    $0x4,%eax
  802a5e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a63:	8b 00                	mov    (%eax),%eax
  802a65:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a6b:	c1 e0 04             	shl    $0x4,%eax
  802a6e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a73:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802a75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a78:	48                   	dec    %eax
  802a79:	ba 01 00 00 00       	mov    $0x1,%edx
  802a7e:	88 c1                	mov    %al,%cl
  802a80:	d3 e2                	shl    %cl,%edx
  802a82:	89 d0                	mov    %edx,%eax
  802a84:	89 c2                	mov    %eax,%edx
  802a86:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a89:	31 d0                	xor    %edx,%eax
  802a8b:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802a8e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a91:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802a94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a97:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a9a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a9d:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802a9f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802aa2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802aa6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802aad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ab0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ab3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ab6:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ab8:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802abc:	75 14                	jne    802ad2 <alloc_block+0x2c3>
  802abe:	83 ec 04             	sub    $0x4,%esp
  802ac1:	68 48 3e 80 00       	push   $0x803e48
  802ac6:	6a 69                	push   $0x69
  802ac8:	68 6b 3e 80 00       	push   $0x803e6b
  802acd:	e8 84 dd ff ff       	call   800856 <_panic>
  802ad2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ad5:	48                   	dec    %eax
  802ad6:	c1 e0 04             	shl    $0x4,%eax
  802ad9:	05 60 40 80 00       	add    $0x804060,%eax
  802ade:	8b 10                	mov    (%eax),%edx
  802ae0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ae3:	89 50 02             	mov    %edx,0x2(%eax)
  802ae6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ae9:	8b 40 02             	mov    0x2(%eax),%eax
  802aec:	85 c0                	test   %eax,%eax
  802aee:	74 16                	je     802b06 <alloc_block+0x2f7>
  802af0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802af3:	48                   	dec    %eax
  802af4:	c1 e0 04             	shl    $0x4,%eax
  802af7:	05 60 40 80 00       	add    $0x804060,%eax
  802afc:	8b 00                	mov    (%eax),%eax
  802afe:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802b01:	89 50 06             	mov    %edx,0x6(%eax)
  802b04:	eb 12                	jmp    802b18 <alloc_block+0x309>
  802b06:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b09:	48                   	dec    %eax
  802b0a:	c1 e0 04             	shl    $0x4,%eax
  802b0d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b13:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b16:	89 02                	mov    %eax,(%edx)
  802b18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1b:	48                   	dec    %eax
  802b1c:	c1 e0 04             	shl    $0x4,%eax
  802b1f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b25:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b28:	89 02                	mov    %eax,(%edx)
  802b2a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b2d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b37:	48                   	dec    %eax
  802b38:	89 c2                	mov    %eax,%edx
  802b3a:	c1 e2 04             	shl    $0x4,%edx
  802b3d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b43:	8b 12                	mov    (%edx),%edx
  802b45:	42                   	inc    %edx
  802b46:	c1 e0 04             	shl    $0x4,%eax
  802b49:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b4e:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b50:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b54:	75 14                	jne    802b6a <alloc_block+0x35b>
  802b56:	83 ec 04             	sub    $0x4,%esp
  802b59:	68 48 3e 80 00       	push   $0x803e48
  802b5e:	6a 6a                	push   $0x6a
  802b60:	68 6b 3e 80 00       	push   $0x803e6b
  802b65:	e8 ec dc ff ff       	call   800856 <_panic>
  802b6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6d:	48                   	dec    %eax
  802b6e:	c1 e0 04             	shl    $0x4,%eax
  802b71:	05 60 40 80 00       	add    $0x804060,%eax
  802b76:	8b 10                	mov    (%eax),%edx
  802b78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7b:	89 50 02             	mov    %edx,0x2(%eax)
  802b7e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b81:	8b 40 02             	mov    0x2(%eax),%eax
  802b84:	85 c0                	test   %eax,%eax
  802b86:	74 16                	je     802b9e <alloc_block+0x38f>
  802b88:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b8b:	48                   	dec    %eax
  802b8c:	c1 e0 04             	shl    $0x4,%eax
  802b8f:	05 60 40 80 00       	add    $0x804060,%eax
  802b94:	8b 00                	mov    (%eax),%eax
  802b96:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b99:	89 50 06             	mov    %edx,0x6(%eax)
  802b9c:	eb 12                	jmp    802bb0 <alloc_block+0x3a1>
  802b9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba1:	48                   	dec    %eax
  802ba2:	c1 e0 04             	shl    $0x4,%eax
  802ba5:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bae:	89 02                	mov    %eax,(%edx)
  802bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb3:	48                   	dec    %eax
  802bb4:	c1 e0 04             	shl    $0x4,%eax
  802bb7:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bbd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc0:	89 02                	mov    %eax,(%edx)
  802bc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bcc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bcf:	48                   	dec    %eax
  802bd0:	89 c2                	mov    %eax,%edx
  802bd2:	c1 e2 04             	shl    $0x4,%edx
  802bd5:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bdb:	8b 12                	mov    (%edx),%edx
  802bdd:	42                   	inc    %edx
  802bde:	c1 e0 04             	shl    $0x4,%eax
  802be1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802be6:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802be8:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802beb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bee:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf1:	0f 87 c5 fd ff ff    	ja     8029bc <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802bf7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfa:	c1 e0 04             	shl    $0x4,%eax
  802bfd:	05 60 40 80 00       	add    $0x804060,%eax
  802c02:	8b 00                	mov    (%eax),%eax
  802c04:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802c07:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802c0b:	75 14                	jne    802c21 <alloc_block+0x412>
  802c0d:	83 ec 04             	sub    $0x4,%esp
  802c10:	68 83 3e 80 00       	push   $0x803e83
  802c15:	6a 6e                	push   $0x6e
  802c17:	68 6b 3e 80 00       	push   $0x803e6b
  802c1c:	e8 35 dc ff ff       	call   800856 <_panic>
  802c21:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c24:	8b 40 02             	mov    0x2(%eax),%eax
  802c27:	85 c0                	test   %eax,%eax
  802c29:	74 11                	je     802c3c <alloc_block+0x42d>
  802c2b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c2e:	8b 40 02             	mov    0x2(%eax),%eax
  802c31:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c34:	8b 52 06             	mov    0x6(%edx),%edx
  802c37:	89 50 06             	mov    %edx,0x6(%eax)
  802c3a:	eb 14                	jmp    802c50 <alloc_block+0x441>
  802c3c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c3f:	8b 40 06             	mov    0x6(%eax),%eax
  802c42:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c45:	c1 e2 04             	shl    $0x4,%edx
  802c48:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c4e:	89 02                	mov    %eax,(%edx)
  802c50:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c53:	8b 40 06             	mov    0x6(%eax),%eax
  802c56:	85 c0                	test   %eax,%eax
  802c58:	74 11                	je     802c6b <alloc_block+0x45c>
  802c5a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c5d:	8b 40 06             	mov    0x6(%eax),%eax
  802c60:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c63:	8b 52 02             	mov    0x2(%edx),%edx
  802c66:	89 50 02             	mov    %edx,0x2(%eax)
  802c69:	eb 14                	jmp    802c7f <alloc_block+0x470>
  802c6b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c6e:	8b 40 02             	mov    0x2(%eax),%eax
  802c71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c74:	c1 e2 04             	shl    $0x4,%edx
  802c77:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c7d:	89 02                	mov    %eax,(%edx)
  802c7f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c82:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c89:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c8c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c96:	c1 e0 04             	shl    $0x4,%eax
  802c99:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c9e:	8b 00                	mov    (%eax),%eax
  802ca0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ca3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca6:	c1 e0 04             	shl    $0x4,%eax
  802ca9:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cae:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802cb0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cb3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802cb7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cba:	83 c0 0a             	add    $0xa,%eax
  802cbd:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802cc0:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802cc3:	c9                   	leave  
  802cc4:	c3                   	ret    

00802cc5 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802cc5:	55                   	push   %ebp
  802cc6:	89 e5                	mov    %esp,%ebp
  802cc8:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cce:	83 e8 0a             	sub    $0xa,%eax
  802cd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802cd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cdd:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ce1:	e9 1a 01 00 00       	jmp    802e00 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ce6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce9:	83 c0 0a             	add    $0xa,%eax
  802cec:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802cef:	ff 75 ec             	pushl  -0x14(%ebp)
  802cf2:	e8 e8 fa ff ff       	call   8027df <get_block_size>
  802cf7:	83 c4 04             	add    $0x4,%esp
  802cfa:	33 45 f4             	xor    -0xc(%ebp),%eax
  802cfd:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802d00:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d03:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802d06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d09:	8a 40 01             	mov    0x1(%eax),%al
  802d0c:	3c 01                	cmp    $0x1,%al
  802d0e:	0f 85 f9 00 00 00    	jne    802e0d <free_block+0x148>
  802d14:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d17:	8a 10                	mov    (%eax),%dl
  802d19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d1c:	8a 00                	mov    (%eax),%al
  802d1e:	38 c2                	cmp    %al,%dl
  802d20:	0f 85 e7 00 00 00    	jne    802e0d <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d26:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d29:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d2c:	73 06                	jae    802d34 <free_block+0x6f>
  802d2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d31:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d34:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d38:	75 17                	jne    802d51 <free_block+0x8c>
  802d3a:	83 ec 04             	sub    $0x4,%esp
  802d3d:	68 83 3e 80 00       	push   $0x803e83
  802d42:	68 83 00 00 00       	push   $0x83
  802d47:	68 6b 3e 80 00       	push   $0x803e6b
  802d4c:	e8 05 db ff ff       	call   800856 <_panic>
  802d51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d54:	8b 40 02             	mov    0x2(%eax),%eax
  802d57:	85 c0                	test   %eax,%eax
  802d59:	74 11                	je     802d6c <free_block+0xa7>
  802d5b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d5e:	8b 40 02             	mov    0x2(%eax),%eax
  802d61:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d64:	8b 52 06             	mov    0x6(%edx),%edx
  802d67:	89 50 06             	mov    %edx,0x6(%eax)
  802d6a:	eb 19                	jmp    802d85 <free_block+0xc0>
  802d6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d6f:	8a 00                	mov    (%eax),%al
  802d71:	0f b6 d0             	movzbl %al,%edx
  802d74:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d77:	8b 40 06             	mov    0x6(%eax),%eax
  802d7a:	c1 e2 04             	shl    $0x4,%edx
  802d7d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d83:	89 02                	mov    %eax,(%edx)
  802d85:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d88:	8b 40 06             	mov    0x6(%eax),%eax
  802d8b:	85 c0                	test   %eax,%eax
  802d8d:	74 11                	je     802da0 <free_block+0xdb>
  802d8f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d92:	8b 40 06             	mov    0x6(%eax),%eax
  802d95:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d98:	8b 52 02             	mov    0x2(%edx),%edx
  802d9b:	89 50 02             	mov    %edx,0x2(%eax)
  802d9e:	eb 19                	jmp    802db9 <free_block+0xf4>
  802da0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da3:	8a 00                	mov    (%eax),%al
  802da5:	0f b6 d0             	movzbl %al,%edx
  802da8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dab:	8b 40 02             	mov    0x2(%eax),%eax
  802dae:	c1 e2 04             	shl    $0x4,%edx
  802db1:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802db7:	89 02                	mov    %eax,(%edx)
  802db9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dbc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dc3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dcd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dd0:	8a 00                	mov    (%eax),%al
  802dd2:	0f b6 c0             	movzbl %al,%eax
  802dd5:	89 c2                	mov    %eax,%edx
  802dd7:	c1 e2 04             	shl    $0x4,%edx
  802dda:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802de0:	8b 12                	mov    (%edx),%edx
  802de2:	4a                   	dec    %edx
  802de3:	c1 e0 04             	shl    $0x4,%eax
  802de6:	05 6c 40 80 00       	add    $0x80406c,%eax
  802deb:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ded:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802df3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802df6:	8a 00                	mov    (%eax),%al
  802df8:	8d 50 01             	lea    0x1(%eax),%edx
  802dfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dfe:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e03:	8a 00                	mov    (%eax),%al
  802e05:	3c 0b                	cmp    $0xb,%al
  802e07:	0f 86 d9 fe ff ff    	jbe    802ce6 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802e0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e10:	8a 00                	mov    (%eax),%al
  802e12:	3c 0b                	cmp    $0xb,%al
  802e14:	76 1c                	jbe    802e32 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e19:	83 c0 0a             	add    $0xa,%eax
  802e1c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e1f:	83 ec 0c             	sub    $0xc,%esp
  802e22:	ff 75 e0             	pushl  -0x20(%ebp)
  802e25:	e8 b9 ed ff ff       	call   801be3 <delete_buddy_space>
  802e2a:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e2d:	e9 af 00 00 00       	jmp    802ee1 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e32:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e36:	75 17                	jne    802e4f <free_block+0x18a>
  802e38:	83 ec 04             	sub    $0x4,%esp
  802e3b:	68 48 3e 80 00       	push   $0x803e48
  802e40:	68 8d 00 00 00       	push   $0x8d
  802e45:	68 6b 3e 80 00       	push   $0x803e6b
  802e4a:	e8 07 da ff ff       	call   800856 <_panic>
  802e4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e52:	8a 00                	mov    (%eax),%al
  802e54:	0f b6 c0             	movzbl %al,%eax
  802e57:	c1 e0 04             	shl    $0x4,%eax
  802e5a:	05 60 40 80 00       	add    $0x804060,%eax
  802e5f:	8b 10                	mov    (%eax),%edx
  802e61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e64:	89 50 02             	mov    %edx,0x2(%eax)
  802e67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e6a:	8b 40 02             	mov    0x2(%eax),%eax
  802e6d:	85 c0                	test   %eax,%eax
  802e6f:	74 1a                	je     802e8b <free_block+0x1c6>
  802e71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e74:	8a 00                	mov    (%eax),%al
  802e76:	0f b6 c0             	movzbl %al,%eax
  802e79:	c1 e0 04             	shl    $0x4,%eax
  802e7c:	05 60 40 80 00       	add    $0x804060,%eax
  802e81:	8b 00                	mov    (%eax),%eax
  802e83:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e86:	89 50 06             	mov    %edx,0x6(%eax)
  802e89:	eb 16                	jmp    802ea1 <free_block+0x1dc>
  802e8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e8e:	8a 00                	mov    (%eax),%al
  802e90:	0f b6 c0             	movzbl %al,%eax
  802e93:	c1 e0 04             	shl    $0x4,%eax
  802e96:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802e9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9f:	89 02                	mov    %eax,(%edx)
  802ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea4:	8a 00                	mov    (%eax),%al
  802ea6:	0f b6 c0             	movzbl %al,%eax
  802ea9:	c1 e0 04             	shl    $0x4,%eax
  802eac:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802eb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb5:	89 02                	mov    %eax,(%edx)
  802eb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eba:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ec1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec4:	8a 00                	mov    (%eax),%al
  802ec6:	0f b6 c0             	movzbl %al,%eax
  802ec9:	89 c2                	mov    %eax,%edx
  802ecb:	c1 e2 04             	shl    $0x4,%edx
  802ece:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ed4:	8b 12                	mov    (%edx),%edx
  802ed6:	42                   	inc    %edx
  802ed7:	c1 e0 04             	shl    $0x4,%eax
  802eda:	05 6c 40 80 00       	add    $0x80406c,%eax
  802edf:	89 10                	mov    %edx,(%eax)
}
  802ee1:	90                   	nop
  802ee2:	c9                   	leave  
  802ee3:	c3                   	ret    

00802ee4 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ee4:	55                   	push   %ebp
  802ee5:	89 e5                	mov    %esp,%ebp
  802ee7:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  802eea:	8b 45 08             	mov    0x8(%ebp),%eax
  802eed:	83 e8 0a             	sub    $0xa,%eax
  802ef0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802ef3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802ef9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802efc:	83 c0 0a             	add    $0xa,%eax
  802eff:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802f02:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802f09:	eb 1e                	jmp    802f29 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  802f0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f0e:	ba 01 00 00 00       	mov    $0x1,%edx
  802f13:	88 c1                	mov    %al,%cl
  802f15:	d3 e2                	shl    %cl,%edx
  802f17:	89 d0                	mov    %edx,%eax
  802f19:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802f1c:	72 08                	jb     802f26 <realloc_block+0x42>
			needed_level=i;
  802f1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f21:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802f24:	eb 09                	jmp    802f2f <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802f26:	ff 45 f0             	incl   -0x10(%ebp)
  802f29:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802f2d:	7e dc                	jle    802f0b <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802f2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f32:	8a 00                	mov    (%eax),%al
  802f34:	0f b6 c0             	movzbl %al,%eax
  802f37:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f3a:	0f 8c 0b 01 00 00    	jl     80304b <realloc_block+0x167>
		while(cur->level>needed_level){
  802f40:	e9 ed 00 00 00       	jmp    803032 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802f45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f48:	8a 00                	mov    (%eax),%al
  802f4a:	0f b6 c0             	movzbl %al,%eax
  802f4d:	48                   	dec    %eax
  802f4e:	ba 01 00 00 00       	mov    $0x1,%edx
  802f53:	88 c1                	mov    %al,%cl
  802f55:	d3 e2                	shl    %cl,%edx
  802f57:	89 d0                	mov    %edx,%eax
  802f59:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802f5c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802f5f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f62:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802f65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f68:	8a 00                	mov    (%eax),%al
  802f6a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f70:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802f72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f75:	8a 10                	mov    (%eax),%dl
  802f77:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f7a:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802f7c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f7f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802f83:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802f87:	75 17                	jne    802fa0 <realloc_block+0xbc>
  802f89:	83 ec 04             	sub    $0x4,%esp
  802f8c:	68 48 3e 80 00       	push   $0x803e48
  802f91:	68 ae 00 00 00       	push   $0xae
  802f96:	68 6b 3e 80 00       	push   $0x803e6b
  802f9b:	e8 b6 d8 ff ff       	call   800856 <_panic>
  802fa0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fa3:	8a 00                	mov    (%eax),%al
  802fa5:	0f b6 c0             	movzbl %al,%eax
  802fa8:	c1 e0 04             	shl    $0x4,%eax
  802fab:	05 60 40 80 00       	add    $0x804060,%eax
  802fb0:	8b 10                	mov    (%eax),%edx
  802fb2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fb5:	89 50 02             	mov    %edx,0x2(%eax)
  802fb8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fbb:	8b 40 02             	mov    0x2(%eax),%eax
  802fbe:	85 c0                	test   %eax,%eax
  802fc0:	74 1a                	je     802fdc <realloc_block+0xf8>
  802fc2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fc5:	8a 00                	mov    (%eax),%al
  802fc7:	0f b6 c0             	movzbl %al,%eax
  802fca:	c1 e0 04             	shl    $0x4,%eax
  802fcd:	05 60 40 80 00       	add    $0x804060,%eax
  802fd2:	8b 00                	mov    (%eax),%eax
  802fd4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802fd7:	89 50 06             	mov    %edx,0x6(%eax)
  802fda:	eb 16                	jmp    802ff2 <realloc_block+0x10e>
  802fdc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fdf:	8a 00                	mov    (%eax),%al
  802fe1:	0f b6 c0             	movzbl %al,%eax
  802fe4:	c1 e0 04             	shl    $0x4,%eax
  802fe7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802fed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ff0:	89 02                	mov    %eax,(%edx)
  802ff2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ff5:	8a 00                	mov    (%eax),%al
  802ff7:	0f b6 c0             	movzbl %al,%eax
  802ffa:	c1 e0 04             	shl    $0x4,%eax
  802ffd:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  803003:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803006:	89 02                	mov    %eax,(%edx)
  803008:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80300b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803012:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803015:	8a 00                	mov    (%eax),%al
  803017:	0f b6 c0             	movzbl %al,%eax
  80301a:	89 c2                	mov    %eax,%edx
  80301c:	c1 e2 04             	shl    $0x4,%edx
  80301f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  803025:	8b 12                	mov    (%edx),%edx
  803027:	42                   	inc    %edx
  803028:	c1 e0 04             	shl    $0x4,%eax
  80302b:	05 6c 40 80 00       	add    $0x80406c,%eax
  803030:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803032:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803035:	8a 00                	mov    (%eax),%al
  803037:	0f b6 c0             	movzbl %al,%eax
  80303a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80303d:	0f 8f 02 ff ff ff    	jg     802f45 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803043:	8b 45 08             	mov    0x8(%ebp),%eax
  803046:	e9 11 02 00 00       	jmp    80325c <realloc_block+0x378>
	}
	uint32 check_address=address;
  80304b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80304e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803051:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803054:	8a 00                	mov    (%eax),%al
  803056:	0f b6 c0             	movzbl %al,%eax
  803059:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80305c:	eb 42                	jmp    8030a0 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80305e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803061:	ba 01 00 00 00       	mov    $0x1,%edx
  803066:	88 c1                	mov    %al,%cl
  803068:	d3 e2                	shl    %cl,%edx
  80306a:	89 d0                	mov    %edx,%eax
  80306c:	33 45 ec             	xor    -0x14(%ebp),%eax
  80306f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803072:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803075:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803078:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80307b:	8a 40 01             	mov    0x1(%eax),%al
  80307e:	3c 01                	cmp    $0x1,%al
  803080:	75 26                	jne    8030a8 <realloc_block+0x1c4>
  803082:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803085:	8a 00                	mov    (%eax),%al
  803087:	0f b6 c0             	movzbl %al,%eax
  80308a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80308d:	75 19                	jne    8030a8 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  80308f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803092:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803095:	73 06                	jae    80309d <realloc_block+0x1b9>
  803097:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80309a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80309d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8030a0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030a3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030a6:	7c b6                	jl     80305e <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8030a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030ab:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030ae:	0f 85 56 01 00 00    	jne    80320a <realloc_block+0x326>
		check_address=address;
  8030b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030b7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8030ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030bd:	8a 00                	mov    (%eax),%al
  8030bf:	0f b6 c0             	movzbl %al,%eax
  8030c2:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8030c5:	e9 e4 00 00 00       	jmp    8031ae <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8030ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8030d2:	88 c1                	mov    %al,%cl
  8030d4:	d3 e2                	shl    %cl,%edx
  8030d6:	89 d0                	mov    %edx,%eax
  8030d8:	33 45 ec             	xor    -0x14(%ebp),%eax
  8030db:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8030de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030e1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8030e4:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8030e8:	75 17                	jne    803101 <realloc_block+0x21d>
  8030ea:	83 ec 04             	sub    $0x4,%esp
  8030ed:	68 83 3e 80 00       	push   $0x803e83
  8030f2:	68 c4 00 00 00       	push   $0xc4
  8030f7:	68 6b 3e 80 00       	push   $0x803e6b
  8030fc:	e8 55 d7 ff ff       	call   800856 <_panic>
  803101:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803104:	8b 40 02             	mov    0x2(%eax),%eax
  803107:	85 c0                	test   %eax,%eax
  803109:	74 11                	je     80311c <realloc_block+0x238>
  80310b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80310e:	8b 40 02             	mov    0x2(%eax),%eax
  803111:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803114:	8b 52 06             	mov    0x6(%edx),%edx
  803117:	89 50 06             	mov    %edx,0x6(%eax)
  80311a:	eb 19                	jmp    803135 <realloc_block+0x251>
  80311c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80311f:	8a 00                	mov    (%eax),%al
  803121:	0f b6 d0             	movzbl %al,%edx
  803124:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803127:	8b 40 06             	mov    0x6(%eax),%eax
  80312a:	c1 e2 04             	shl    $0x4,%edx
  80312d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  803133:	89 02                	mov    %eax,(%edx)
  803135:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803138:	8b 40 06             	mov    0x6(%eax),%eax
  80313b:	85 c0                	test   %eax,%eax
  80313d:	74 11                	je     803150 <realloc_block+0x26c>
  80313f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803142:	8b 40 06             	mov    0x6(%eax),%eax
  803145:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803148:	8b 52 02             	mov    0x2(%edx),%edx
  80314b:	89 50 02             	mov    %edx,0x2(%eax)
  80314e:	eb 19                	jmp    803169 <realloc_block+0x285>
  803150:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803153:	8a 00                	mov    (%eax),%al
  803155:	0f b6 d0             	movzbl %al,%edx
  803158:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80315b:	8b 40 02             	mov    0x2(%eax),%eax
  80315e:	c1 e2 04             	shl    $0x4,%edx
  803161:	81 c2 60 40 80 00    	add    $0x804060,%edx
  803167:	89 02                	mov    %eax,(%edx)
  803169:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80316c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803173:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803176:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80317d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803180:	8a 00                	mov    (%eax),%al
  803182:	0f b6 c0             	movzbl %al,%eax
  803185:	89 c2                	mov    %eax,%edx
  803187:	c1 e2 04             	shl    $0x4,%edx
  80318a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  803190:	8b 12                	mov    (%edx),%edx
  803192:	4a                   	dec    %edx
  803193:	c1 e0 04             	shl    $0x4,%eax
  803196:	05 6c 40 80 00       	add    $0x80406c,%eax
  80319b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80319d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031a0:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8031a3:	73 06                	jae    8031ab <realloc_block+0x2c7>
  8031a5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031a8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8031ab:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8031ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031b1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031b4:	0f 8c 10 ff ff ff    	jl     8030ca <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8031ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031bd:	83 c0 0a             	add    $0xa,%eax
  8031c0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8031c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c6:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8031c9:	74 23                	je     8031ee <realloc_block+0x30a>
  8031cb:	83 ec 0c             	sub    $0xc,%esp
  8031ce:	ff 75 08             	pushl  0x8(%ebp)
  8031d1:	e8 09 f6 ff ff       	call   8027df <get_block_size>
  8031d6:	83 c4 10             	add    $0x10,%esp
  8031d9:	83 e8 0a             	sub    $0xa,%eax
  8031dc:	83 ec 04             	sub    $0x4,%esp
  8031df:	50                   	push   %eax
  8031e0:	ff 75 08             	pushl  0x8(%ebp)
  8031e3:	ff 75 c0             	pushl  -0x40(%ebp)
  8031e6:	e8 1b e3 ff ff       	call   801506 <memmove>
  8031eb:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8031ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031f1:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8031f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f7:	88 c2                	mov    %al,%dl
  8031f9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031fc:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8031fe:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803201:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803205:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803208:	eb 52                	jmp    80325c <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  80320a:	83 ec 0c             	sub    $0xc,%esp
  80320d:	ff 75 0c             	pushl  0xc(%ebp)
  803210:	e8 fa f5 ff ff       	call   80280f <alloc_block>
  803215:	83 c4 10             	add    $0x10,%esp
  803218:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80321b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80321f:	74 36                	je     803257 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803221:	83 ec 0c             	sub    $0xc,%esp
  803224:	ff 75 08             	pushl  0x8(%ebp)
  803227:	e8 b3 f5 ff ff       	call   8027df <get_block_size>
  80322c:	83 c4 10             	add    $0x10,%esp
  80322f:	83 e8 0a             	sub    $0xa,%eax
  803232:	83 ec 04             	sub    $0x4,%esp
  803235:	50                   	push   %eax
  803236:	ff 75 08             	pushl  0x8(%ebp)
  803239:	ff 75 b8             	pushl  -0x48(%ebp)
  80323c:	e8 4d e2 ff ff       	call   80148e <memcpy>
  803241:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803244:	83 ec 0c             	sub    $0xc,%esp
  803247:	ff 75 08             	pushl  0x8(%ebp)
  80324a:	e8 76 fa ff ff       	call   802cc5 <free_block>
  80324f:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803252:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803255:	eb 05                	jmp    80325c <realloc_block+0x378>
	}
	return NULL;
  803257:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80325c:	c9                   	leave  
  80325d:	c3                   	ret    
  80325e:	66 90                	xchg   %ax,%ax

00803260 <__udivdi3>:
  803260:	55                   	push   %ebp
  803261:	57                   	push   %edi
  803262:	56                   	push   %esi
  803263:	53                   	push   %ebx
  803264:	83 ec 1c             	sub    $0x1c,%esp
  803267:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80326b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80326f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803273:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803277:	89 ca                	mov    %ecx,%edx
  803279:	89 f8                	mov    %edi,%eax
  80327b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80327f:	85 f6                	test   %esi,%esi
  803281:	75 2d                	jne    8032b0 <__udivdi3+0x50>
  803283:	39 cf                	cmp    %ecx,%edi
  803285:	77 65                	ja     8032ec <__udivdi3+0x8c>
  803287:	89 fd                	mov    %edi,%ebp
  803289:	85 ff                	test   %edi,%edi
  80328b:	75 0b                	jne    803298 <__udivdi3+0x38>
  80328d:	b8 01 00 00 00       	mov    $0x1,%eax
  803292:	31 d2                	xor    %edx,%edx
  803294:	f7 f7                	div    %edi
  803296:	89 c5                	mov    %eax,%ebp
  803298:	31 d2                	xor    %edx,%edx
  80329a:	89 c8                	mov    %ecx,%eax
  80329c:	f7 f5                	div    %ebp
  80329e:	89 c1                	mov    %eax,%ecx
  8032a0:	89 d8                	mov    %ebx,%eax
  8032a2:	f7 f5                	div    %ebp
  8032a4:	89 cf                	mov    %ecx,%edi
  8032a6:	89 fa                	mov    %edi,%edx
  8032a8:	83 c4 1c             	add    $0x1c,%esp
  8032ab:	5b                   	pop    %ebx
  8032ac:	5e                   	pop    %esi
  8032ad:	5f                   	pop    %edi
  8032ae:	5d                   	pop    %ebp
  8032af:	c3                   	ret    
  8032b0:	39 ce                	cmp    %ecx,%esi
  8032b2:	77 28                	ja     8032dc <__udivdi3+0x7c>
  8032b4:	0f bd fe             	bsr    %esi,%edi
  8032b7:	83 f7 1f             	xor    $0x1f,%edi
  8032ba:	75 40                	jne    8032fc <__udivdi3+0x9c>
  8032bc:	39 ce                	cmp    %ecx,%esi
  8032be:	72 0a                	jb     8032ca <__udivdi3+0x6a>
  8032c0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032c4:	0f 87 9e 00 00 00    	ja     803368 <__udivdi3+0x108>
  8032ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8032cf:	89 fa                	mov    %edi,%edx
  8032d1:	83 c4 1c             	add    $0x1c,%esp
  8032d4:	5b                   	pop    %ebx
  8032d5:	5e                   	pop    %esi
  8032d6:	5f                   	pop    %edi
  8032d7:	5d                   	pop    %ebp
  8032d8:	c3                   	ret    
  8032d9:	8d 76 00             	lea    0x0(%esi),%esi
  8032dc:	31 ff                	xor    %edi,%edi
  8032de:	31 c0                	xor    %eax,%eax
  8032e0:	89 fa                	mov    %edi,%edx
  8032e2:	83 c4 1c             	add    $0x1c,%esp
  8032e5:	5b                   	pop    %ebx
  8032e6:	5e                   	pop    %esi
  8032e7:	5f                   	pop    %edi
  8032e8:	5d                   	pop    %ebp
  8032e9:	c3                   	ret    
  8032ea:	66 90                	xchg   %ax,%ax
  8032ec:	89 d8                	mov    %ebx,%eax
  8032ee:	f7 f7                	div    %edi
  8032f0:	31 ff                	xor    %edi,%edi
  8032f2:	89 fa                	mov    %edi,%edx
  8032f4:	83 c4 1c             	add    $0x1c,%esp
  8032f7:	5b                   	pop    %ebx
  8032f8:	5e                   	pop    %esi
  8032f9:	5f                   	pop    %edi
  8032fa:	5d                   	pop    %ebp
  8032fb:	c3                   	ret    
  8032fc:	bd 20 00 00 00       	mov    $0x20,%ebp
  803301:	89 eb                	mov    %ebp,%ebx
  803303:	29 fb                	sub    %edi,%ebx
  803305:	89 f9                	mov    %edi,%ecx
  803307:	d3 e6                	shl    %cl,%esi
  803309:	89 c5                	mov    %eax,%ebp
  80330b:	88 d9                	mov    %bl,%cl
  80330d:	d3 ed                	shr    %cl,%ebp
  80330f:	89 e9                	mov    %ebp,%ecx
  803311:	09 f1                	or     %esi,%ecx
  803313:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803317:	89 f9                	mov    %edi,%ecx
  803319:	d3 e0                	shl    %cl,%eax
  80331b:	89 c5                	mov    %eax,%ebp
  80331d:	89 d6                	mov    %edx,%esi
  80331f:	88 d9                	mov    %bl,%cl
  803321:	d3 ee                	shr    %cl,%esi
  803323:	89 f9                	mov    %edi,%ecx
  803325:	d3 e2                	shl    %cl,%edx
  803327:	8b 44 24 08          	mov    0x8(%esp),%eax
  80332b:	88 d9                	mov    %bl,%cl
  80332d:	d3 e8                	shr    %cl,%eax
  80332f:	09 c2                	or     %eax,%edx
  803331:	89 d0                	mov    %edx,%eax
  803333:	89 f2                	mov    %esi,%edx
  803335:	f7 74 24 0c          	divl   0xc(%esp)
  803339:	89 d6                	mov    %edx,%esi
  80333b:	89 c3                	mov    %eax,%ebx
  80333d:	f7 e5                	mul    %ebp
  80333f:	39 d6                	cmp    %edx,%esi
  803341:	72 19                	jb     80335c <__udivdi3+0xfc>
  803343:	74 0b                	je     803350 <__udivdi3+0xf0>
  803345:	89 d8                	mov    %ebx,%eax
  803347:	31 ff                	xor    %edi,%edi
  803349:	e9 58 ff ff ff       	jmp    8032a6 <__udivdi3+0x46>
  80334e:	66 90                	xchg   %ax,%ax
  803350:	8b 54 24 08          	mov    0x8(%esp),%edx
  803354:	89 f9                	mov    %edi,%ecx
  803356:	d3 e2                	shl    %cl,%edx
  803358:	39 c2                	cmp    %eax,%edx
  80335a:	73 e9                	jae    803345 <__udivdi3+0xe5>
  80335c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80335f:	31 ff                	xor    %edi,%edi
  803361:	e9 40 ff ff ff       	jmp    8032a6 <__udivdi3+0x46>
  803366:	66 90                	xchg   %ax,%ax
  803368:	31 c0                	xor    %eax,%eax
  80336a:	e9 37 ff ff ff       	jmp    8032a6 <__udivdi3+0x46>
  80336f:	90                   	nop

00803370 <__umoddi3>:
  803370:	55                   	push   %ebp
  803371:	57                   	push   %edi
  803372:	56                   	push   %esi
  803373:	53                   	push   %ebx
  803374:	83 ec 1c             	sub    $0x1c,%esp
  803377:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80337b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80337f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803383:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803387:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80338b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80338f:	89 f3                	mov    %esi,%ebx
  803391:	89 fa                	mov    %edi,%edx
  803393:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803397:	89 34 24             	mov    %esi,(%esp)
  80339a:	85 c0                	test   %eax,%eax
  80339c:	75 1a                	jne    8033b8 <__umoddi3+0x48>
  80339e:	39 f7                	cmp    %esi,%edi
  8033a0:	0f 86 a2 00 00 00    	jbe    803448 <__umoddi3+0xd8>
  8033a6:	89 c8                	mov    %ecx,%eax
  8033a8:	89 f2                	mov    %esi,%edx
  8033aa:	f7 f7                	div    %edi
  8033ac:	89 d0                	mov    %edx,%eax
  8033ae:	31 d2                	xor    %edx,%edx
  8033b0:	83 c4 1c             	add    $0x1c,%esp
  8033b3:	5b                   	pop    %ebx
  8033b4:	5e                   	pop    %esi
  8033b5:	5f                   	pop    %edi
  8033b6:	5d                   	pop    %ebp
  8033b7:	c3                   	ret    
  8033b8:	39 f0                	cmp    %esi,%eax
  8033ba:	0f 87 ac 00 00 00    	ja     80346c <__umoddi3+0xfc>
  8033c0:	0f bd e8             	bsr    %eax,%ebp
  8033c3:	83 f5 1f             	xor    $0x1f,%ebp
  8033c6:	0f 84 ac 00 00 00    	je     803478 <__umoddi3+0x108>
  8033cc:	bf 20 00 00 00       	mov    $0x20,%edi
  8033d1:	29 ef                	sub    %ebp,%edi
  8033d3:	89 fe                	mov    %edi,%esi
  8033d5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8033d9:	89 e9                	mov    %ebp,%ecx
  8033db:	d3 e0                	shl    %cl,%eax
  8033dd:	89 d7                	mov    %edx,%edi
  8033df:	89 f1                	mov    %esi,%ecx
  8033e1:	d3 ef                	shr    %cl,%edi
  8033e3:	09 c7                	or     %eax,%edi
  8033e5:	89 e9                	mov    %ebp,%ecx
  8033e7:	d3 e2                	shl    %cl,%edx
  8033e9:	89 14 24             	mov    %edx,(%esp)
  8033ec:	89 d8                	mov    %ebx,%eax
  8033ee:	d3 e0                	shl    %cl,%eax
  8033f0:	89 c2                	mov    %eax,%edx
  8033f2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033f6:	d3 e0                	shl    %cl,%eax
  8033f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033fc:	8b 44 24 08          	mov    0x8(%esp),%eax
  803400:	89 f1                	mov    %esi,%ecx
  803402:	d3 e8                	shr    %cl,%eax
  803404:	09 d0                	or     %edx,%eax
  803406:	d3 eb                	shr    %cl,%ebx
  803408:	89 da                	mov    %ebx,%edx
  80340a:	f7 f7                	div    %edi
  80340c:	89 d3                	mov    %edx,%ebx
  80340e:	f7 24 24             	mull   (%esp)
  803411:	89 c6                	mov    %eax,%esi
  803413:	89 d1                	mov    %edx,%ecx
  803415:	39 d3                	cmp    %edx,%ebx
  803417:	0f 82 87 00 00 00    	jb     8034a4 <__umoddi3+0x134>
  80341d:	0f 84 91 00 00 00    	je     8034b4 <__umoddi3+0x144>
  803423:	8b 54 24 04          	mov    0x4(%esp),%edx
  803427:	29 f2                	sub    %esi,%edx
  803429:	19 cb                	sbb    %ecx,%ebx
  80342b:	89 d8                	mov    %ebx,%eax
  80342d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803431:	d3 e0                	shl    %cl,%eax
  803433:	89 e9                	mov    %ebp,%ecx
  803435:	d3 ea                	shr    %cl,%edx
  803437:	09 d0                	or     %edx,%eax
  803439:	89 e9                	mov    %ebp,%ecx
  80343b:	d3 eb                	shr    %cl,%ebx
  80343d:	89 da                	mov    %ebx,%edx
  80343f:	83 c4 1c             	add    $0x1c,%esp
  803442:	5b                   	pop    %ebx
  803443:	5e                   	pop    %esi
  803444:	5f                   	pop    %edi
  803445:	5d                   	pop    %ebp
  803446:	c3                   	ret    
  803447:	90                   	nop
  803448:	89 fd                	mov    %edi,%ebp
  80344a:	85 ff                	test   %edi,%edi
  80344c:	75 0b                	jne    803459 <__umoddi3+0xe9>
  80344e:	b8 01 00 00 00       	mov    $0x1,%eax
  803453:	31 d2                	xor    %edx,%edx
  803455:	f7 f7                	div    %edi
  803457:	89 c5                	mov    %eax,%ebp
  803459:	89 f0                	mov    %esi,%eax
  80345b:	31 d2                	xor    %edx,%edx
  80345d:	f7 f5                	div    %ebp
  80345f:	89 c8                	mov    %ecx,%eax
  803461:	f7 f5                	div    %ebp
  803463:	89 d0                	mov    %edx,%eax
  803465:	e9 44 ff ff ff       	jmp    8033ae <__umoddi3+0x3e>
  80346a:	66 90                	xchg   %ax,%ax
  80346c:	89 c8                	mov    %ecx,%eax
  80346e:	89 f2                	mov    %esi,%edx
  803470:	83 c4 1c             	add    $0x1c,%esp
  803473:	5b                   	pop    %ebx
  803474:	5e                   	pop    %esi
  803475:	5f                   	pop    %edi
  803476:	5d                   	pop    %ebp
  803477:	c3                   	ret    
  803478:	3b 04 24             	cmp    (%esp),%eax
  80347b:	72 06                	jb     803483 <__umoddi3+0x113>
  80347d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803481:	77 0f                	ja     803492 <__umoddi3+0x122>
  803483:	89 f2                	mov    %esi,%edx
  803485:	29 f9                	sub    %edi,%ecx
  803487:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80348b:	89 14 24             	mov    %edx,(%esp)
  80348e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803492:	8b 44 24 04          	mov    0x4(%esp),%eax
  803496:	8b 14 24             	mov    (%esp),%edx
  803499:	83 c4 1c             	add    $0x1c,%esp
  80349c:	5b                   	pop    %ebx
  80349d:	5e                   	pop    %esi
  80349e:	5f                   	pop    %edi
  80349f:	5d                   	pop    %ebp
  8034a0:	c3                   	ret    
  8034a1:	8d 76 00             	lea    0x0(%esi),%esi
  8034a4:	2b 04 24             	sub    (%esp),%eax
  8034a7:	19 fa                	sbb    %edi,%edx
  8034a9:	89 d1                	mov    %edx,%ecx
  8034ab:	89 c6                	mov    %eax,%esi
  8034ad:	e9 71 ff ff ff       	jmp    803423 <__umoddi3+0xb3>
  8034b2:	66 90                	xchg   %ax,%ax
  8034b4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034b8:	72 ea                	jb     8034a4 <__umoddi3+0x134>
  8034ba:	89 d9                	mov    %ebx,%ecx
  8034bc:	e9 62 ff ff ff       	jmp    803423 <__umoddi3+0xb3>
