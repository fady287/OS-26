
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
  800041:	e8 ef 21 00 00       	call   802235 <sys_lock_cons>
		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 60 31 80 00       	push   $0x803160
  80004e:	e8 b5 0a 00 00       	call   800b08 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 62 31 80 00       	push   $0x803162
  80005e:	e8 a5 0a 00 00       	call   800b08 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 7b 31 80 00       	push   $0x80317b
  80006e:	e8 95 0a 00 00       	call   800b08 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 62 31 80 00       	push   $0x803162
  80007e:	e8 85 0a 00 00       	call   800b08 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 60 31 80 00       	push   $0x803160
  80008e:	e8 75 0a 00 00       	call   800b08 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

		int NumOfElements = 20000 ;
  800096:	c7 45 f4 20 4e 00 00 	movl   $0x4e20,-0xc(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 94 31 80 00       	push   $0x803194
  8000a8:	e8 5b 0a 00 00       	call   800b08 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 b8 31 80 00       	push   $0x8031b8
  8000b8:	e8 4b 0a 00 00       	call   800b08 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 da 31 80 00       	push   $0x8031da
  8000c8:	e8 3b 0a 00 00       	call   800b08 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 e8 31 80 00       	push   $0x8031e8
  8000d8:	e8 2b 0a 00 00       	call   800b08 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 f7 31 80 00       	push   $0x8031f7
  8000e8:	e8 1b 0a 00 00       	call   800b08 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 07 32 80 00       	push   $0x803207
  8000f8:	e8 0b 0a 00 00       	call   800b08 <cprintf>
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
  800133:	e8 17 21 00 00       	call   80224f <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 b3 1a 00 00       	call   801bfa <malloc>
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
  8001bb:	e8 75 20 00 00       	call   802235 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 10 32 80 00       	push   $0x803210
  8001c8:	e8 3b 09 00 00       	call   800b08 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		//		PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d0:	e8 7a 20 00 00       	call   80224f <sys_unlock_cons>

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
  8001f2:	68 44 32 80 00       	push   $0x803244
  8001f7:	6a 4a                	push   $0x4a
  8001f9:	68 66 32 80 00       	push   $0x803266
  8001fe:	e8 37 06 00 00       	call   80083a <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 2d 20 00 00       	call   802235 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 84 32 80 00       	push   $0x803284
  800210:	e8 f3 08 00 00       	call   800b08 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 b8 32 80 00       	push   $0x8032b8
  800220:	e8 e3 08 00 00       	call   800b08 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 ec 32 80 00       	push   $0x8032ec
  800230:	e8 d3 08 00 00       	call   800b08 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800238:	e8 12 20 00 00       	call   80224f <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80023d:	e8 f3 1f 00 00       	call   802235 <sys_lock_cons>

		cprintf("Do you want to repeat (y/n): ") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 1e 33 80 00       	push   $0x80331e
  80024a:	e8 b9 08 00 00       	call   800b08 <cprintf>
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
  800280:	e8 ca 1f 00 00       	call   80224f <sys_unlock_cons>

	} while (Chose == 'y');
  800285:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800289:	0f 84 b2 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80028f:	e8 21 23 00 00       	call   8025b5 <inctst>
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
  800537:	68 60 31 80 00       	push   $0x803160
  80053c:	e8 c7 05 00 00       	call   800b08 <cprintf>
  800541:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800544:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800547:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80054e:	8b 45 08             	mov    0x8(%ebp),%eax
  800551:	01 d0                	add    %edx,%eax
  800553:	8b 00                	mov    (%eax),%eax
  800555:	83 ec 08             	sub    $0x8,%esp
  800558:	50                   	push   %eax
  800559:	68 3c 33 80 00       	push   $0x80333c
  80055e:	e8 a5 05 00 00       	call   800b08 <cprintf>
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
  800587:	68 41 33 80 00       	push   $0x803341
  80058c:	e8 77 05 00 00       	call   800b08 <cprintf>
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
  8005ab:	e8 cd 1d 00 00       	call   80237d <sys_cputc>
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
  8005bc:	e8 5b 1c 00 00       	call   80221c <sys_cgetc>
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
  8005e5:	e8 c3 1e 00 00       	call   8024ad <sys_getenvindex>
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
  80064a:	0f 84 b8 01 00 00    	je     800808 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800650:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800656:	bb 84 34 80 00       	mov    $0x803484,%ebx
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
  80068e:	e8 1a 20 00 00       	call   8026ad <sys_utilities>
  800693:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800696:	e8 9a 1b 00 00       	call   802235 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80069b:	83 ec 0c             	sub    $0xc,%esp
  80069e:	68 60 33 80 00       	push   $0x803360
  8006a3:	e8 60 04 00 00       	call   800b08 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ae:	85 c0                	test   %eax,%eax
  8006b0:	74 58                	je     80070a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006b2:	e8 14 20 00 00       	call   8026cb <sys_get_optimal_num_faults>
  8006b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ba:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006c0:	bb e8 34 80 00       	mov    $0x8034e8,%ebx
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
  8006ed:	e8 bb 1f 00 00       	call   8026ad <sys_utilities>
  8006f2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8006fb:	68 88 33 80 00       	push   $0x803388
  800700:	e8 03 04 00 00       	call   800b08 <cprintf>
  800705:	83 c4 10             	add    $0x10,%esp
  800708:	eb 59                	jmp    800763 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80070a:	a1 24 40 80 00       	mov    0x804024,%eax
  80070f:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800715:	a1 24 40 80 00       	mov    0x804024,%eax
  80071a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800720:	83 ec 04             	sub    $0x4,%esp
  800723:	52                   	push   %edx
  800724:	50                   	push   %eax
  800725:	68 ac 33 80 00       	push   $0x8033ac
  80072a:	e8 d9 03 00 00       	call   800b08 <cprintf>
  80072f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800732:	a1 24 40 80 00       	mov    0x804024,%eax
  800737:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80073d:	a1 24 40 80 00       	mov    0x804024,%eax
  800742:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800748:	a1 24 40 80 00       	mov    0x804024,%eax
  80074d:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800753:	51                   	push   %ecx
  800754:	52                   	push   %edx
  800755:	50                   	push   %eax
  800756:	68 d4 33 80 00       	push   $0x8033d4
  80075b:	e8 a8 03 00 00       	call   800b08 <cprintf>
  800760:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800763:	a1 24 40 80 00       	mov    0x804024,%eax
  800768:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	68 2c 34 80 00       	push   $0x80342c
  800777:	e8 8c 03 00 00       	call   800b08 <cprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80077f:	83 ec 0c             	sub    $0xc,%esp
  800782:	68 40 34 80 00       	push   $0x803440
  800787:	e8 7c 03 00 00       	call   800b08 <cprintf>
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
  8007b1:	68 57 34 80 00       	push   $0x803457
  8007b6:	e8 4d 03 00 00       	call   800b08 <cprintf>
  8007bb:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007be:	ff 45 e4             	incl   -0x1c(%ebp)
  8007c1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c5:	7e d1                	jle    800798 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007c7:	83 ec 0c             	sub    $0xc,%esp
  8007ca:	68 66 34 80 00       	push   $0x803466
  8007cf:	e8 34 03 00 00       	call   800b08 <cprintf>
  8007d4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8007d7:	a1 24 40 80 00       	mov    0x804024,%eax
  8007dc:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	50                   	push   %eax
  8007e6:	68 6a 34 80 00       	push   $0x80346a
  8007eb:	e8 18 03 00 00       	call   800b08 <cprintf>
  8007f0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 60 33 80 00       	push   $0x803360
  8007fb:	e8 08 03 00 00       	call   800b08 <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800803:	e8 47 1a 00 00       	call   80224f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800808:	e8 1f 00 00 00       	call   80082c <exit>
}
  80080d:	90                   	nop
  80080e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800811:	5b                   	pop    %ebx
  800812:	5e                   	pop    %esi
  800813:	5f                   	pop    %edi
  800814:	5d                   	pop    %ebp
  800815:	c3                   	ret    

00800816 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800816:	55                   	push   %ebp
  800817:	89 e5                	mov    %esp,%ebp
  800819:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80081c:	83 ec 0c             	sub    $0xc,%esp
  80081f:	6a 00                	push   $0x0
  800821:	e8 53 1c 00 00       	call   802479 <sys_destroy_env>
  800826:	83 c4 10             	add    $0x10,%esp
}
  800829:	90                   	nop
  80082a:	c9                   	leave  
  80082b:	c3                   	ret    

0080082c <exit>:

void
exit(void)
{
  80082c:	55                   	push   %ebp
  80082d:	89 e5                	mov    %esp,%ebp
  80082f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800832:	e8 a8 1c 00 00       	call   8024df <sys_exit_env>
}
  800837:	90                   	nop
  800838:	c9                   	leave  
  800839:	c3                   	ret    

0080083a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80083a:	55                   	push   %ebp
  80083b:	89 e5                	mov    %esp,%ebp
  80083d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800840:	8d 45 10             	lea    0x10(%ebp),%eax
  800843:	83 c0 04             	add    $0x4,%eax
  800846:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800849:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  80084e:	85 c0                	test   %eax,%eax
  800850:	74 16                	je     800868 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800852:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	50                   	push   %eax
  80085b:	68 4c 35 80 00       	push   $0x80354c
  800860:	e8 a3 02 00 00       	call   800b08 <cprintf>
  800865:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800868:	a1 04 40 80 00       	mov    0x804004,%eax
  80086d:	83 ec 0c             	sub    $0xc,%esp
  800870:	ff 75 0c             	pushl  0xc(%ebp)
  800873:	ff 75 08             	pushl  0x8(%ebp)
  800876:	50                   	push   %eax
  800877:	68 54 35 80 00       	push   $0x803554
  80087c:	6a 74                	push   $0x74
  80087e:	e8 b2 02 00 00       	call   800b35 <cprintf_colored>
  800883:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800886:	8b 45 10             	mov    0x10(%ebp),%eax
  800889:	83 ec 08             	sub    $0x8,%esp
  80088c:	ff 75 f4             	pushl  -0xc(%ebp)
  80088f:	50                   	push   %eax
  800890:	e8 04 02 00 00       	call   800a99 <vcprintf>
  800895:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800898:	83 ec 08             	sub    $0x8,%esp
  80089b:	6a 00                	push   $0x0
  80089d:	68 7c 35 80 00       	push   $0x80357c
  8008a2:	e8 f2 01 00 00       	call   800a99 <vcprintf>
  8008a7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008aa:	e8 7d ff ff ff       	call   80082c <exit>

	// should not return here
	while (1) ;
  8008af:	eb fe                	jmp    8008af <_panic+0x75>

008008b1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008b1:	55                   	push   %ebp
  8008b2:	89 e5                	mov    %esp,%ebp
  8008b4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008b7:	a1 24 40 80 00       	mov    0x804024,%eax
  8008bc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008c5:	39 c2                	cmp    %eax,%edx
  8008c7:	74 14                	je     8008dd <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008c9:	83 ec 04             	sub    $0x4,%esp
  8008cc:	68 80 35 80 00       	push   $0x803580
  8008d1:	6a 26                	push   $0x26
  8008d3:	68 cc 35 80 00       	push   $0x8035cc
  8008d8:	e8 5d ff ff ff       	call   80083a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008dd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008e4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8008eb:	e9 c5 00 00 00       	jmp    8009b5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8008f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008f3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fd:	01 d0                	add    %edx,%eax
  8008ff:	8b 00                	mov    (%eax),%eax
  800901:	85 c0                	test   %eax,%eax
  800903:	75 08                	jne    80090d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800905:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800908:	e9 a5 00 00 00       	jmp    8009b2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80090d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800914:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80091b:	eb 69                	jmp    800986 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80091d:	a1 24 40 80 00       	mov    0x804024,%eax
  800922:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800928:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80092b:	89 d0                	mov    %edx,%eax
  80092d:	01 c0                	add    %eax,%eax
  80092f:	01 d0                	add    %edx,%eax
  800931:	c1 e0 03             	shl    $0x3,%eax
  800934:	01 c8                	add    %ecx,%eax
  800936:	8a 40 04             	mov    0x4(%eax),%al
  800939:	84 c0                	test   %al,%al
  80093b:	75 46                	jne    800983 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80093d:	a1 24 40 80 00       	mov    0x804024,%eax
  800942:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800948:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80094b:	89 d0                	mov    %edx,%eax
  80094d:	01 c0                	add    %eax,%eax
  80094f:	01 d0                	add    %edx,%eax
  800951:	c1 e0 03             	shl    $0x3,%eax
  800954:	01 c8                	add    %ecx,%eax
  800956:	8b 00                	mov    (%eax),%eax
  800958:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80095b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80095e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800963:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800965:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800968:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	01 c8                	add    %ecx,%eax
  800974:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800976:	39 c2                	cmp    %eax,%edx
  800978:	75 09                	jne    800983 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80097a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800981:	eb 15                	jmp    800998 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800983:	ff 45 e8             	incl   -0x18(%ebp)
  800986:	a1 24 40 80 00       	mov    0x804024,%eax
  80098b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800991:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800994:	39 c2                	cmp    %eax,%edx
  800996:	77 85                	ja     80091d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800998:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80099c:	75 14                	jne    8009b2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80099e:	83 ec 04             	sub    $0x4,%esp
  8009a1:	68 d8 35 80 00       	push   $0x8035d8
  8009a6:	6a 3a                	push   $0x3a
  8009a8:	68 cc 35 80 00       	push   $0x8035cc
  8009ad:	e8 88 fe ff ff       	call   80083a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009b2:	ff 45 f0             	incl   -0x10(%ebp)
  8009b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009b8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009bb:	0f 8c 2f ff ff ff    	jl     8008f0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009c1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009c8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009cf:	eb 26                	jmp    8009f7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009d1:	a1 24 40 80 00       	mov    0x804024,%eax
  8009d6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009dc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009df:	89 d0                	mov    %edx,%eax
  8009e1:	01 c0                	add    %eax,%eax
  8009e3:	01 d0                	add    %edx,%eax
  8009e5:	c1 e0 03             	shl    $0x3,%eax
  8009e8:	01 c8                	add    %ecx,%eax
  8009ea:	8a 40 04             	mov    0x4(%eax),%al
  8009ed:	3c 01                	cmp    $0x1,%al
  8009ef:	75 03                	jne    8009f4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8009f1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009f4:	ff 45 e0             	incl   -0x20(%ebp)
  8009f7:	a1 24 40 80 00       	mov    0x804024,%eax
  8009fc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a05:	39 c2                	cmp    %eax,%edx
  800a07:	77 c8                	ja     8009d1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a0c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a0f:	74 14                	je     800a25 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a11:	83 ec 04             	sub    $0x4,%esp
  800a14:	68 2c 36 80 00       	push   $0x80362c
  800a19:	6a 44                	push   $0x44
  800a1b:	68 cc 35 80 00       	push   $0x8035cc
  800a20:	e8 15 fe ff ff       	call   80083a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a25:	90                   	nop
  800a26:	c9                   	leave  
  800a27:	c3                   	ret    

00800a28 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a28:	55                   	push   %ebp
  800a29:	89 e5                	mov    %esp,%ebp
  800a2b:	53                   	push   %ebx
  800a2c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a32:	8b 00                	mov    (%eax),%eax
  800a34:	8d 48 01             	lea    0x1(%eax),%ecx
  800a37:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a3a:	89 0a                	mov    %ecx,(%edx)
  800a3c:	8b 55 08             	mov    0x8(%ebp),%edx
  800a3f:	88 d1                	mov    %dl,%cl
  800a41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a44:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4b:	8b 00                	mov    (%eax),%eax
  800a4d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a52:	75 30                	jne    800a84 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a54:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800a5a:	a0 40 40 80 00       	mov    0x804040,%al
  800a5f:	0f b6 c0             	movzbl %al,%eax
  800a62:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a65:	8b 09                	mov    (%ecx),%ecx
  800a67:	89 cb                	mov    %ecx,%ebx
  800a69:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a6c:	83 c1 08             	add    $0x8,%ecx
  800a6f:	52                   	push   %edx
  800a70:	50                   	push   %eax
  800a71:	53                   	push   %ebx
  800a72:	51                   	push   %ecx
  800a73:	e8 79 17 00 00       	call   8021f1 <sys_cputs>
  800a78:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a87:	8b 40 04             	mov    0x4(%eax),%eax
  800a8a:	8d 50 01             	lea    0x1(%eax),%edx
  800a8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a90:	89 50 04             	mov    %edx,0x4(%eax)
}
  800a93:	90                   	nop
  800a94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a97:	c9                   	leave  
  800a98:	c3                   	ret    

00800a99 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800a99:	55                   	push   %ebp
  800a9a:	89 e5                	mov    %esp,%ebp
  800a9c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800aa2:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800aa9:	00 00 00 
	b.cnt = 0;
  800aac:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ab3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ab6:	ff 75 0c             	pushl  0xc(%ebp)
  800ab9:	ff 75 08             	pushl  0x8(%ebp)
  800abc:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ac2:	50                   	push   %eax
  800ac3:	68 28 0a 80 00       	push   $0x800a28
  800ac8:	e8 5a 02 00 00       	call   800d27 <vprintfmt>
  800acd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800ad0:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800ad6:	a0 40 40 80 00       	mov    0x804040,%al
  800adb:	0f b6 c0             	movzbl %al,%eax
  800ade:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800ae4:	52                   	push   %edx
  800ae5:	50                   	push   %eax
  800ae6:	51                   	push   %ecx
  800ae7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800aed:	83 c0 08             	add    $0x8,%eax
  800af0:	50                   	push   %eax
  800af1:	e8 fb 16 00 00       	call   8021f1 <sys_cputs>
  800af6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800af9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b00:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b06:	c9                   	leave  
  800b07:	c3                   	ret    

00800b08 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b08:	55                   	push   %ebp
  800b09:	89 e5                	mov    %esp,%ebp
  800b0b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b0e:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b15:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b18:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1e:	83 ec 08             	sub    $0x8,%esp
  800b21:	ff 75 f4             	pushl  -0xc(%ebp)
  800b24:	50                   	push   %eax
  800b25:	e8 6f ff ff ff       	call   800a99 <vcprintf>
  800b2a:	83 c4 10             	add    $0x10,%esp
  800b2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b30:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b33:	c9                   	leave  
  800b34:	c3                   	ret    

00800b35 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b35:	55                   	push   %ebp
  800b36:	89 e5                	mov    %esp,%ebp
  800b38:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b3b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b42:	8b 45 08             	mov    0x8(%ebp),%eax
  800b45:	c1 e0 08             	shl    $0x8,%eax
  800b48:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800b4d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b50:	83 c0 04             	add    $0x4,%eax
  800b53:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b59:	83 ec 08             	sub    $0x8,%esp
  800b5c:	ff 75 f4             	pushl  -0xc(%ebp)
  800b5f:	50                   	push   %eax
  800b60:	e8 34 ff ff ff       	call   800a99 <vcprintf>
  800b65:	83 c4 10             	add    $0x10,%esp
  800b68:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b6b:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800b72:	07 00 00 

	return cnt;
  800b75:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b78:	c9                   	leave  
  800b79:	c3                   	ret    

00800b7a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b7a:	55                   	push   %ebp
  800b7b:	89 e5                	mov    %esp,%ebp
  800b7d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b80:	e8 b0 16 00 00       	call   802235 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b85:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b88:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8e:	83 ec 08             	sub    $0x8,%esp
  800b91:	ff 75 f4             	pushl  -0xc(%ebp)
  800b94:	50                   	push   %eax
  800b95:	e8 ff fe ff ff       	call   800a99 <vcprintf>
  800b9a:	83 c4 10             	add    $0x10,%esp
  800b9d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800ba0:	e8 aa 16 00 00       	call   80224f <sys_unlock_cons>
	return cnt;
  800ba5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ba8:	c9                   	leave  
  800ba9:	c3                   	ret    

00800baa <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800baa:	55                   	push   %ebp
  800bab:	89 e5                	mov    %esp,%ebp
  800bad:	53                   	push   %ebx
  800bae:	83 ec 14             	sub    $0x14,%esp
  800bb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800bb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bb7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bbd:	8b 45 18             	mov    0x18(%ebp),%eax
  800bc0:	ba 00 00 00 00       	mov    $0x0,%edx
  800bc5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bc8:	77 55                	ja     800c1f <printnum+0x75>
  800bca:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bcd:	72 05                	jb     800bd4 <printnum+0x2a>
  800bcf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bd2:	77 4b                	ja     800c1f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bd4:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800bd7:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800bda:	8b 45 18             	mov    0x18(%ebp),%eax
  800bdd:	ba 00 00 00 00       	mov    $0x0,%edx
  800be2:	52                   	push   %edx
  800be3:	50                   	push   %eax
  800be4:	ff 75 f4             	pushl  -0xc(%ebp)
  800be7:	ff 75 f0             	pushl  -0x10(%ebp)
  800bea:	e8 f9 22 00 00       	call   802ee8 <__udivdi3>
  800bef:	83 c4 10             	add    $0x10,%esp
  800bf2:	83 ec 04             	sub    $0x4,%esp
  800bf5:	ff 75 20             	pushl  0x20(%ebp)
  800bf8:	53                   	push   %ebx
  800bf9:	ff 75 18             	pushl  0x18(%ebp)
  800bfc:	52                   	push   %edx
  800bfd:	50                   	push   %eax
  800bfe:	ff 75 0c             	pushl  0xc(%ebp)
  800c01:	ff 75 08             	pushl  0x8(%ebp)
  800c04:	e8 a1 ff ff ff       	call   800baa <printnum>
  800c09:	83 c4 20             	add    $0x20,%esp
  800c0c:	eb 1a                	jmp    800c28 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c0e:	83 ec 08             	sub    $0x8,%esp
  800c11:	ff 75 0c             	pushl  0xc(%ebp)
  800c14:	ff 75 20             	pushl  0x20(%ebp)
  800c17:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1a:	ff d0                	call   *%eax
  800c1c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c1f:	ff 4d 1c             	decl   0x1c(%ebp)
  800c22:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c26:	7f e6                	jg     800c0e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c28:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c2b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c33:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c36:	53                   	push   %ebx
  800c37:	51                   	push   %ecx
  800c38:	52                   	push   %edx
  800c39:	50                   	push   %eax
  800c3a:	e8 b9 23 00 00       	call   802ff8 <__umoddi3>
  800c3f:	83 c4 10             	add    $0x10,%esp
  800c42:	05 94 38 80 00       	add    $0x803894,%eax
  800c47:	8a 00                	mov    (%eax),%al
  800c49:	0f be c0             	movsbl %al,%eax
  800c4c:	83 ec 08             	sub    $0x8,%esp
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	50                   	push   %eax
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
}
  800c5b:	90                   	nop
  800c5c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c5f:	c9                   	leave  
  800c60:	c3                   	ret    

00800c61 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c61:	55                   	push   %ebp
  800c62:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c64:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c68:	7e 1c                	jle    800c86 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6d:	8b 00                	mov    (%eax),%eax
  800c6f:	8d 50 08             	lea    0x8(%eax),%edx
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
  800c75:	89 10                	mov    %edx,(%eax)
  800c77:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7a:	8b 00                	mov    (%eax),%eax
  800c7c:	83 e8 08             	sub    $0x8,%eax
  800c7f:	8b 50 04             	mov    0x4(%eax),%edx
  800c82:	8b 00                	mov    (%eax),%eax
  800c84:	eb 40                	jmp    800cc6 <getuint+0x65>
	else if (lflag)
  800c86:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c8a:	74 1e                	je     800caa <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8f:	8b 00                	mov    (%eax),%eax
  800c91:	8d 50 04             	lea    0x4(%eax),%edx
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	89 10                	mov    %edx,(%eax)
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	8b 00                	mov    (%eax),%eax
  800c9e:	83 e8 04             	sub    $0x4,%eax
  800ca1:	8b 00                	mov    (%eax),%eax
  800ca3:	ba 00 00 00 00       	mov    $0x0,%edx
  800ca8:	eb 1c                	jmp    800cc6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800caa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cad:	8b 00                	mov    (%eax),%eax
  800caf:	8d 50 04             	lea    0x4(%eax),%edx
  800cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb5:	89 10                	mov    %edx,(%eax)
  800cb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cba:	8b 00                	mov    (%eax),%eax
  800cbc:	83 e8 04             	sub    $0x4,%eax
  800cbf:	8b 00                	mov    (%eax),%eax
  800cc1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cc6:	5d                   	pop    %ebp
  800cc7:	c3                   	ret    

00800cc8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cc8:	55                   	push   %ebp
  800cc9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ccb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ccf:	7e 1c                	jle    800ced <getint+0x25>
		return va_arg(*ap, long long);
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	8b 00                	mov    (%eax),%eax
  800cd6:	8d 50 08             	lea    0x8(%eax),%edx
  800cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdc:	89 10                	mov    %edx,(%eax)
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	8b 00                	mov    (%eax),%eax
  800ce3:	83 e8 08             	sub    $0x8,%eax
  800ce6:	8b 50 04             	mov    0x4(%eax),%edx
  800ce9:	8b 00                	mov    (%eax),%eax
  800ceb:	eb 38                	jmp    800d25 <getint+0x5d>
	else if (lflag)
  800ced:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf1:	74 1a                	je     800d0d <getint+0x45>
		return va_arg(*ap, long);
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	8b 00                	mov    (%eax),%eax
  800cf8:	8d 50 04             	lea    0x4(%eax),%edx
  800cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfe:	89 10                	mov    %edx,(%eax)
  800d00:	8b 45 08             	mov    0x8(%ebp),%eax
  800d03:	8b 00                	mov    (%eax),%eax
  800d05:	83 e8 04             	sub    $0x4,%eax
  800d08:	8b 00                	mov    (%eax),%eax
  800d0a:	99                   	cltd   
  800d0b:	eb 18                	jmp    800d25 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	8b 00                	mov    (%eax),%eax
  800d12:	8d 50 04             	lea    0x4(%eax),%edx
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	89 10                	mov    %edx,(%eax)
  800d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1d:	8b 00                	mov    (%eax),%eax
  800d1f:	83 e8 04             	sub    $0x4,%eax
  800d22:	8b 00                	mov    (%eax),%eax
  800d24:	99                   	cltd   
}
  800d25:	5d                   	pop    %ebp
  800d26:	c3                   	ret    

00800d27 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	56                   	push   %esi
  800d2b:	53                   	push   %ebx
  800d2c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d2f:	eb 17                	jmp    800d48 <vprintfmt+0x21>
			if (ch == '\0')
  800d31:	85 db                	test   %ebx,%ebx
  800d33:	0f 84 c1 03 00 00    	je     8010fa <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d39:	83 ec 08             	sub    $0x8,%esp
  800d3c:	ff 75 0c             	pushl  0xc(%ebp)
  800d3f:	53                   	push   %ebx
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	ff d0                	call   *%eax
  800d45:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d48:	8b 45 10             	mov    0x10(%ebp),%eax
  800d4b:	8d 50 01             	lea    0x1(%eax),%edx
  800d4e:	89 55 10             	mov    %edx,0x10(%ebp)
  800d51:	8a 00                	mov    (%eax),%al
  800d53:	0f b6 d8             	movzbl %al,%ebx
  800d56:	83 fb 25             	cmp    $0x25,%ebx
  800d59:	75 d6                	jne    800d31 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d5b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d5f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d66:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d6d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d74:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d7b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d7e:	8d 50 01             	lea    0x1(%eax),%edx
  800d81:	89 55 10             	mov    %edx,0x10(%ebp)
  800d84:	8a 00                	mov    (%eax),%al
  800d86:	0f b6 d8             	movzbl %al,%ebx
  800d89:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d8c:	83 f8 5b             	cmp    $0x5b,%eax
  800d8f:	0f 87 3d 03 00 00    	ja     8010d2 <vprintfmt+0x3ab>
  800d95:	8b 04 85 b8 38 80 00 	mov    0x8038b8(,%eax,4),%eax
  800d9c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800d9e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800da2:	eb d7                	jmp    800d7b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800da4:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800da8:	eb d1                	jmp    800d7b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800daa:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800db1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800db4:	89 d0                	mov    %edx,%eax
  800db6:	c1 e0 02             	shl    $0x2,%eax
  800db9:	01 d0                	add    %edx,%eax
  800dbb:	01 c0                	add    %eax,%eax
  800dbd:	01 d8                	add    %ebx,%eax
  800dbf:	83 e8 30             	sub    $0x30,%eax
  800dc2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dc5:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc8:	8a 00                	mov    (%eax),%al
  800dca:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800dcd:	83 fb 2f             	cmp    $0x2f,%ebx
  800dd0:	7e 3e                	jle    800e10 <vprintfmt+0xe9>
  800dd2:	83 fb 39             	cmp    $0x39,%ebx
  800dd5:	7f 39                	jg     800e10 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dd7:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800dda:	eb d5                	jmp    800db1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ddc:	8b 45 14             	mov    0x14(%ebp),%eax
  800ddf:	83 c0 04             	add    $0x4,%eax
  800de2:	89 45 14             	mov    %eax,0x14(%ebp)
  800de5:	8b 45 14             	mov    0x14(%ebp),%eax
  800de8:	83 e8 04             	sub    $0x4,%eax
  800deb:	8b 00                	mov    (%eax),%eax
  800ded:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800df0:	eb 1f                	jmp    800e11 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800df2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800df6:	79 83                	jns    800d7b <vprintfmt+0x54>
				width = 0;
  800df8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800dff:	e9 77 ff ff ff       	jmp    800d7b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e04:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e0b:	e9 6b ff ff ff       	jmp    800d7b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e10:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e11:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e15:	0f 89 60 ff ff ff    	jns    800d7b <vprintfmt+0x54>
				width = precision, precision = -1;
  800e1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e1e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e21:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e28:	e9 4e ff ff ff       	jmp    800d7b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e2d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e30:	e9 46 ff ff ff       	jmp    800d7b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e35:	8b 45 14             	mov    0x14(%ebp),%eax
  800e38:	83 c0 04             	add    $0x4,%eax
  800e3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e41:	83 e8 04             	sub    $0x4,%eax
  800e44:	8b 00                	mov    (%eax),%eax
  800e46:	83 ec 08             	sub    $0x8,%esp
  800e49:	ff 75 0c             	pushl  0xc(%ebp)
  800e4c:	50                   	push   %eax
  800e4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e50:	ff d0                	call   *%eax
  800e52:	83 c4 10             	add    $0x10,%esp
			break;
  800e55:	e9 9b 02 00 00       	jmp    8010f5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e5d:	83 c0 04             	add    $0x4,%eax
  800e60:	89 45 14             	mov    %eax,0x14(%ebp)
  800e63:	8b 45 14             	mov    0x14(%ebp),%eax
  800e66:	83 e8 04             	sub    $0x4,%eax
  800e69:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e6b:	85 db                	test   %ebx,%ebx
  800e6d:	79 02                	jns    800e71 <vprintfmt+0x14a>
				err = -err;
  800e6f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e71:	83 fb 64             	cmp    $0x64,%ebx
  800e74:	7f 0b                	jg     800e81 <vprintfmt+0x15a>
  800e76:	8b 34 9d 00 37 80 00 	mov    0x803700(,%ebx,4),%esi
  800e7d:	85 f6                	test   %esi,%esi
  800e7f:	75 19                	jne    800e9a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e81:	53                   	push   %ebx
  800e82:	68 a5 38 80 00       	push   $0x8038a5
  800e87:	ff 75 0c             	pushl  0xc(%ebp)
  800e8a:	ff 75 08             	pushl  0x8(%ebp)
  800e8d:	e8 70 02 00 00       	call   801102 <printfmt>
  800e92:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800e95:	e9 5b 02 00 00       	jmp    8010f5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800e9a:	56                   	push   %esi
  800e9b:	68 ae 38 80 00       	push   $0x8038ae
  800ea0:	ff 75 0c             	pushl  0xc(%ebp)
  800ea3:	ff 75 08             	pushl  0x8(%ebp)
  800ea6:	e8 57 02 00 00       	call   801102 <printfmt>
  800eab:	83 c4 10             	add    $0x10,%esp
			break;
  800eae:	e9 42 02 00 00       	jmp    8010f5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800eb3:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb6:	83 c0 04             	add    $0x4,%eax
  800eb9:	89 45 14             	mov    %eax,0x14(%ebp)
  800ebc:	8b 45 14             	mov    0x14(%ebp),%eax
  800ebf:	83 e8 04             	sub    $0x4,%eax
  800ec2:	8b 30                	mov    (%eax),%esi
  800ec4:	85 f6                	test   %esi,%esi
  800ec6:	75 05                	jne    800ecd <vprintfmt+0x1a6>
				p = "(null)";
  800ec8:	be b1 38 80 00       	mov    $0x8038b1,%esi
			if (width > 0 && padc != '-')
  800ecd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ed1:	7e 6d                	jle    800f40 <vprintfmt+0x219>
  800ed3:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ed7:	74 67                	je     800f40 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ed9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800edc:	83 ec 08             	sub    $0x8,%esp
  800edf:	50                   	push   %eax
  800ee0:	56                   	push   %esi
  800ee1:	e8 1e 03 00 00       	call   801204 <strnlen>
  800ee6:	83 c4 10             	add    $0x10,%esp
  800ee9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800eec:	eb 16                	jmp    800f04 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800eee:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ef2:	83 ec 08             	sub    $0x8,%esp
  800ef5:	ff 75 0c             	pushl  0xc(%ebp)
  800ef8:	50                   	push   %eax
  800ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  800efc:	ff d0                	call   *%eax
  800efe:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f01:	ff 4d e4             	decl   -0x1c(%ebp)
  800f04:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f08:	7f e4                	jg     800eee <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f0a:	eb 34                	jmp    800f40 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f0c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f10:	74 1c                	je     800f2e <vprintfmt+0x207>
  800f12:	83 fb 1f             	cmp    $0x1f,%ebx
  800f15:	7e 05                	jle    800f1c <vprintfmt+0x1f5>
  800f17:	83 fb 7e             	cmp    $0x7e,%ebx
  800f1a:	7e 12                	jle    800f2e <vprintfmt+0x207>
					putch('?', putdat);
  800f1c:	83 ec 08             	sub    $0x8,%esp
  800f1f:	ff 75 0c             	pushl  0xc(%ebp)
  800f22:	6a 3f                	push   $0x3f
  800f24:	8b 45 08             	mov    0x8(%ebp),%eax
  800f27:	ff d0                	call   *%eax
  800f29:	83 c4 10             	add    $0x10,%esp
  800f2c:	eb 0f                	jmp    800f3d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f2e:	83 ec 08             	sub    $0x8,%esp
  800f31:	ff 75 0c             	pushl  0xc(%ebp)
  800f34:	53                   	push   %ebx
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	ff d0                	call   *%eax
  800f3a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f3d:	ff 4d e4             	decl   -0x1c(%ebp)
  800f40:	89 f0                	mov    %esi,%eax
  800f42:	8d 70 01             	lea    0x1(%eax),%esi
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	0f be d8             	movsbl %al,%ebx
  800f4a:	85 db                	test   %ebx,%ebx
  800f4c:	74 24                	je     800f72 <vprintfmt+0x24b>
  800f4e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f52:	78 b8                	js     800f0c <vprintfmt+0x1e5>
  800f54:	ff 4d e0             	decl   -0x20(%ebp)
  800f57:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f5b:	79 af                	jns    800f0c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f5d:	eb 13                	jmp    800f72 <vprintfmt+0x24b>
				putch(' ', putdat);
  800f5f:	83 ec 08             	sub    $0x8,%esp
  800f62:	ff 75 0c             	pushl  0xc(%ebp)
  800f65:	6a 20                	push   $0x20
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	ff d0                	call   *%eax
  800f6c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f6f:	ff 4d e4             	decl   -0x1c(%ebp)
  800f72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f76:	7f e7                	jg     800f5f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f78:	e9 78 01 00 00       	jmp    8010f5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f7d:	83 ec 08             	sub    $0x8,%esp
  800f80:	ff 75 e8             	pushl  -0x18(%ebp)
  800f83:	8d 45 14             	lea    0x14(%ebp),%eax
  800f86:	50                   	push   %eax
  800f87:	e8 3c fd ff ff       	call   800cc8 <getint>
  800f8c:	83 c4 10             	add    $0x10,%esp
  800f8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f92:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800f95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9b:	85 d2                	test   %edx,%edx
  800f9d:	79 23                	jns    800fc2 <vprintfmt+0x29b>
				putch('-', putdat);
  800f9f:	83 ec 08             	sub    $0x8,%esp
  800fa2:	ff 75 0c             	pushl  0xc(%ebp)
  800fa5:	6a 2d                	push   $0x2d
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	ff d0                	call   *%eax
  800fac:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb5:	f7 d8                	neg    %eax
  800fb7:	83 d2 00             	adc    $0x0,%edx
  800fba:	f7 da                	neg    %edx
  800fbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fc2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fc9:	e9 bc 00 00 00       	jmp    80108a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fce:	83 ec 08             	sub    $0x8,%esp
  800fd1:	ff 75 e8             	pushl  -0x18(%ebp)
  800fd4:	8d 45 14             	lea    0x14(%ebp),%eax
  800fd7:	50                   	push   %eax
  800fd8:	e8 84 fc ff ff       	call   800c61 <getuint>
  800fdd:	83 c4 10             	add    $0x10,%esp
  800fe0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800fe6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fed:	e9 98 00 00 00       	jmp    80108a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ff2:	83 ec 08             	sub    $0x8,%esp
  800ff5:	ff 75 0c             	pushl  0xc(%ebp)
  800ff8:	6a 58                	push   $0x58
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	ff d0                	call   *%eax
  800fff:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801002:	83 ec 08             	sub    $0x8,%esp
  801005:	ff 75 0c             	pushl  0xc(%ebp)
  801008:	6a 58                	push   $0x58
  80100a:	8b 45 08             	mov    0x8(%ebp),%eax
  80100d:	ff d0                	call   *%eax
  80100f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801012:	83 ec 08             	sub    $0x8,%esp
  801015:	ff 75 0c             	pushl  0xc(%ebp)
  801018:	6a 58                	push   $0x58
  80101a:	8b 45 08             	mov    0x8(%ebp),%eax
  80101d:	ff d0                	call   *%eax
  80101f:	83 c4 10             	add    $0x10,%esp
			break;
  801022:	e9 ce 00 00 00       	jmp    8010f5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801027:	83 ec 08             	sub    $0x8,%esp
  80102a:	ff 75 0c             	pushl  0xc(%ebp)
  80102d:	6a 30                	push   $0x30
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	ff d0                	call   *%eax
  801034:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801037:	83 ec 08             	sub    $0x8,%esp
  80103a:	ff 75 0c             	pushl  0xc(%ebp)
  80103d:	6a 78                	push   $0x78
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
  801042:	ff d0                	call   *%eax
  801044:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801047:	8b 45 14             	mov    0x14(%ebp),%eax
  80104a:	83 c0 04             	add    $0x4,%eax
  80104d:	89 45 14             	mov    %eax,0x14(%ebp)
  801050:	8b 45 14             	mov    0x14(%ebp),%eax
  801053:	83 e8 04             	sub    $0x4,%eax
  801056:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801058:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80105b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801062:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801069:	eb 1f                	jmp    80108a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80106b:	83 ec 08             	sub    $0x8,%esp
  80106e:	ff 75 e8             	pushl  -0x18(%ebp)
  801071:	8d 45 14             	lea    0x14(%ebp),%eax
  801074:	50                   	push   %eax
  801075:	e8 e7 fb ff ff       	call   800c61 <getuint>
  80107a:	83 c4 10             	add    $0x10,%esp
  80107d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801080:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801083:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80108a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80108e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801091:	83 ec 04             	sub    $0x4,%esp
  801094:	52                   	push   %edx
  801095:	ff 75 e4             	pushl  -0x1c(%ebp)
  801098:	50                   	push   %eax
  801099:	ff 75 f4             	pushl  -0xc(%ebp)
  80109c:	ff 75 f0             	pushl  -0x10(%ebp)
  80109f:	ff 75 0c             	pushl  0xc(%ebp)
  8010a2:	ff 75 08             	pushl  0x8(%ebp)
  8010a5:	e8 00 fb ff ff       	call   800baa <printnum>
  8010aa:	83 c4 20             	add    $0x20,%esp
			break;
  8010ad:	eb 46                	jmp    8010f5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010af:	83 ec 08             	sub    $0x8,%esp
  8010b2:	ff 75 0c             	pushl  0xc(%ebp)
  8010b5:	53                   	push   %ebx
  8010b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b9:	ff d0                	call   *%eax
  8010bb:	83 c4 10             	add    $0x10,%esp
			break;
  8010be:	eb 35                	jmp    8010f5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010c0:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010c7:	eb 2c                	jmp    8010f5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010c9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010d0:	eb 23                	jmp    8010f5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010d2:	83 ec 08             	sub    $0x8,%esp
  8010d5:	ff 75 0c             	pushl  0xc(%ebp)
  8010d8:	6a 25                	push   $0x25
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dd:	ff d0                	call   *%eax
  8010df:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010e2:	ff 4d 10             	decl   0x10(%ebp)
  8010e5:	eb 03                	jmp    8010ea <vprintfmt+0x3c3>
  8010e7:	ff 4d 10             	decl   0x10(%ebp)
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	48                   	dec    %eax
  8010ee:	8a 00                	mov    (%eax),%al
  8010f0:	3c 25                	cmp    $0x25,%al
  8010f2:	75 f3                	jne    8010e7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8010f4:	90                   	nop
		}
	}
  8010f5:	e9 35 fc ff ff       	jmp    800d2f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8010fa:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8010fb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8010fe:	5b                   	pop    %ebx
  8010ff:	5e                   	pop    %esi
  801100:	5d                   	pop    %ebp
  801101:	c3                   	ret    

00801102 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801102:	55                   	push   %ebp
  801103:	89 e5                	mov    %esp,%ebp
  801105:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801108:	8d 45 10             	lea    0x10(%ebp),%eax
  80110b:	83 c0 04             	add    $0x4,%eax
  80110e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801111:	8b 45 10             	mov    0x10(%ebp),%eax
  801114:	ff 75 f4             	pushl  -0xc(%ebp)
  801117:	50                   	push   %eax
  801118:	ff 75 0c             	pushl  0xc(%ebp)
  80111b:	ff 75 08             	pushl  0x8(%ebp)
  80111e:	e8 04 fc ff ff       	call   800d27 <vprintfmt>
  801123:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801126:	90                   	nop
  801127:	c9                   	leave  
  801128:	c3                   	ret    

00801129 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801129:	55                   	push   %ebp
  80112a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80112c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112f:	8b 40 08             	mov    0x8(%eax),%eax
  801132:	8d 50 01             	lea    0x1(%eax),%edx
  801135:	8b 45 0c             	mov    0xc(%ebp),%eax
  801138:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80113b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113e:	8b 10                	mov    (%eax),%edx
  801140:	8b 45 0c             	mov    0xc(%ebp),%eax
  801143:	8b 40 04             	mov    0x4(%eax),%eax
  801146:	39 c2                	cmp    %eax,%edx
  801148:	73 12                	jae    80115c <sprintputch+0x33>
		*b->buf++ = ch;
  80114a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114d:	8b 00                	mov    (%eax),%eax
  80114f:	8d 48 01             	lea    0x1(%eax),%ecx
  801152:	8b 55 0c             	mov    0xc(%ebp),%edx
  801155:	89 0a                	mov    %ecx,(%edx)
  801157:	8b 55 08             	mov    0x8(%ebp),%edx
  80115a:	88 10                	mov    %dl,(%eax)
}
  80115c:	90                   	nop
  80115d:	5d                   	pop    %ebp
  80115e:	c3                   	ret    

0080115f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80115f:	55                   	push   %ebp
  801160:	89 e5                	mov    %esp,%ebp
  801162:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80116b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	01 d0                	add    %edx,%eax
  801176:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801179:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801180:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801184:	74 06                	je     80118c <vsnprintf+0x2d>
  801186:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80118a:	7f 07                	jg     801193 <vsnprintf+0x34>
		return -E_INVAL;
  80118c:	b8 03 00 00 00       	mov    $0x3,%eax
  801191:	eb 20                	jmp    8011b3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801193:	ff 75 14             	pushl  0x14(%ebp)
  801196:	ff 75 10             	pushl  0x10(%ebp)
  801199:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80119c:	50                   	push   %eax
  80119d:	68 29 11 80 00       	push   $0x801129
  8011a2:	e8 80 fb ff ff       	call   800d27 <vprintfmt>
  8011a7:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011ad:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011b3:	c9                   	leave  
  8011b4:	c3                   	ret    

008011b5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011b5:	55                   	push   %ebp
  8011b6:	89 e5                	mov    %esp,%ebp
  8011b8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011bb:	8d 45 10             	lea    0x10(%ebp),%eax
  8011be:	83 c0 04             	add    $0x4,%eax
  8011c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8011ca:	50                   	push   %eax
  8011cb:	ff 75 0c             	pushl  0xc(%ebp)
  8011ce:	ff 75 08             	pushl  0x8(%ebp)
  8011d1:	e8 89 ff ff ff       	call   80115f <vsnprintf>
  8011d6:	83 c4 10             	add    $0x10,%esp
  8011d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011df:	c9                   	leave  
  8011e0:	c3                   	ret    

008011e1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011e1:	55                   	push   %ebp
  8011e2:	89 e5                	mov    %esp,%ebp
  8011e4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011ee:	eb 06                	jmp    8011f6 <strlen+0x15>
		n++;
  8011f0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8011f3:	ff 45 08             	incl   0x8(%ebp)
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	8a 00                	mov    (%eax),%al
  8011fb:	84 c0                	test   %al,%al
  8011fd:	75 f1                	jne    8011f0 <strlen+0xf>
		n++;
	return n;
  8011ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801202:	c9                   	leave  
  801203:	c3                   	ret    

00801204 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801204:	55                   	push   %ebp
  801205:	89 e5                	mov    %esp,%ebp
  801207:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80120a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801211:	eb 09                	jmp    80121c <strnlen+0x18>
		n++;
  801213:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801216:	ff 45 08             	incl   0x8(%ebp)
  801219:	ff 4d 0c             	decl   0xc(%ebp)
  80121c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801220:	74 09                	je     80122b <strnlen+0x27>
  801222:	8b 45 08             	mov    0x8(%ebp),%eax
  801225:	8a 00                	mov    (%eax),%al
  801227:	84 c0                	test   %al,%al
  801229:	75 e8                	jne    801213 <strnlen+0xf>
		n++;
	return n;
  80122b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80122e:	c9                   	leave  
  80122f:	c3                   	ret    

00801230 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801230:	55                   	push   %ebp
  801231:	89 e5                	mov    %esp,%ebp
  801233:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80123c:	90                   	nop
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8d 50 01             	lea    0x1(%eax),%edx
  801243:	89 55 08             	mov    %edx,0x8(%ebp)
  801246:	8b 55 0c             	mov    0xc(%ebp),%edx
  801249:	8d 4a 01             	lea    0x1(%edx),%ecx
  80124c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80124f:	8a 12                	mov    (%edx),%dl
  801251:	88 10                	mov    %dl,(%eax)
  801253:	8a 00                	mov    (%eax),%al
  801255:	84 c0                	test   %al,%al
  801257:	75 e4                	jne    80123d <strcpy+0xd>
		/* do nothing */;
	return ret;
  801259:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80125c:	c9                   	leave  
  80125d:	c3                   	ret    

0080125e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80125e:	55                   	push   %ebp
  80125f:	89 e5                	mov    %esp,%ebp
  801261:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801264:	8b 45 08             	mov    0x8(%ebp),%eax
  801267:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80126a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801271:	eb 1f                	jmp    801292 <strncpy+0x34>
		*dst++ = *src;
  801273:	8b 45 08             	mov    0x8(%ebp),%eax
  801276:	8d 50 01             	lea    0x1(%eax),%edx
  801279:	89 55 08             	mov    %edx,0x8(%ebp)
  80127c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80127f:	8a 12                	mov    (%edx),%dl
  801281:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801283:	8b 45 0c             	mov    0xc(%ebp),%eax
  801286:	8a 00                	mov    (%eax),%al
  801288:	84 c0                	test   %al,%al
  80128a:	74 03                	je     80128f <strncpy+0x31>
			src++;
  80128c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80128f:	ff 45 fc             	incl   -0x4(%ebp)
  801292:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801295:	3b 45 10             	cmp    0x10(%ebp),%eax
  801298:	72 d9                	jb     801273 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80129a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80129d:	c9                   	leave  
  80129e:	c3                   	ret    

0080129f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80129f:	55                   	push   %ebp
  8012a0:	89 e5                	mov    %esp,%ebp
  8012a2:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012ab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012af:	74 30                	je     8012e1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012b1:	eb 16                	jmp    8012c9 <strlcpy+0x2a>
			*dst++ = *src++;
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	8d 50 01             	lea    0x1(%eax),%edx
  8012b9:	89 55 08             	mov    %edx,0x8(%ebp)
  8012bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012c2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012c5:	8a 12                	mov    (%edx),%dl
  8012c7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012c9:	ff 4d 10             	decl   0x10(%ebp)
  8012cc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d0:	74 09                	je     8012db <strlcpy+0x3c>
  8012d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	84 c0                	test   %al,%al
  8012d9:	75 d8                	jne    8012b3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012e1:	8b 55 08             	mov    0x8(%ebp),%edx
  8012e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012e7:	29 c2                	sub    %eax,%edx
  8012e9:	89 d0                	mov    %edx,%eax
}
  8012eb:	c9                   	leave  
  8012ec:	c3                   	ret    

008012ed <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012ed:	55                   	push   %ebp
  8012ee:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012f0:	eb 06                	jmp    8012f8 <strcmp+0xb>
		p++, q++;
  8012f2:	ff 45 08             	incl   0x8(%ebp)
  8012f5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	84 c0                	test   %al,%al
  8012ff:	74 0e                	je     80130f <strcmp+0x22>
  801301:	8b 45 08             	mov    0x8(%ebp),%eax
  801304:	8a 10                	mov    (%eax),%dl
  801306:	8b 45 0c             	mov    0xc(%ebp),%eax
  801309:	8a 00                	mov    (%eax),%al
  80130b:	38 c2                	cmp    %al,%dl
  80130d:	74 e3                	je     8012f2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	8a 00                	mov    (%eax),%al
  801314:	0f b6 d0             	movzbl %al,%edx
  801317:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131a:	8a 00                	mov    (%eax),%al
  80131c:	0f b6 c0             	movzbl %al,%eax
  80131f:	29 c2                	sub    %eax,%edx
  801321:	89 d0                	mov    %edx,%eax
}
  801323:	5d                   	pop    %ebp
  801324:	c3                   	ret    

00801325 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801325:	55                   	push   %ebp
  801326:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801328:	eb 09                	jmp    801333 <strncmp+0xe>
		n--, p++, q++;
  80132a:	ff 4d 10             	decl   0x10(%ebp)
  80132d:	ff 45 08             	incl   0x8(%ebp)
  801330:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801333:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801337:	74 17                	je     801350 <strncmp+0x2b>
  801339:	8b 45 08             	mov    0x8(%ebp),%eax
  80133c:	8a 00                	mov    (%eax),%al
  80133e:	84 c0                	test   %al,%al
  801340:	74 0e                	je     801350 <strncmp+0x2b>
  801342:	8b 45 08             	mov    0x8(%ebp),%eax
  801345:	8a 10                	mov    (%eax),%dl
  801347:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	38 c2                	cmp    %al,%dl
  80134e:	74 da                	je     80132a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801350:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801354:	75 07                	jne    80135d <strncmp+0x38>
		return 0;
  801356:	b8 00 00 00 00       	mov    $0x0,%eax
  80135b:	eb 14                	jmp    801371 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80135d:	8b 45 08             	mov    0x8(%ebp),%eax
  801360:	8a 00                	mov    (%eax),%al
  801362:	0f b6 d0             	movzbl %al,%edx
  801365:	8b 45 0c             	mov    0xc(%ebp),%eax
  801368:	8a 00                	mov    (%eax),%al
  80136a:	0f b6 c0             	movzbl %al,%eax
  80136d:	29 c2                	sub    %eax,%edx
  80136f:	89 d0                	mov    %edx,%eax
}
  801371:	5d                   	pop    %ebp
  801372:	c3                   	ret    

00801373 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801373:	55                   	push   %ebp
  801374:	89 e5                	mov    %esp,%ebp
  801376:	83 ec 04             	sub    $0x4,%esp
  801379:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80137f:	eb 12                	jmp    801393 <strchr+0x20>
		if (*s == c)
  801381:	8b 45 08             	mov    0x8(%ebp),%eax
  801384:	8a 00                	mov    (%eax),%al
  801386:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801389:	75 05                	jne    801390 <strchr+0x1d>
			return (char *) s;
  80138b:	8b 45 08             	mov    0x8(%ebp),%eax
  80138e:	eb 11                	jmp    8013a1 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801390:	ff 45 08             	incl   0x8(%ebp)
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	8a 00                	mov    (%eax),%al
  801398:	84 c0                	test   %al,%al
  80139a:	75 e5                	jne    801381 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80139c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013a1:	c9                   	leave  
  8013a2:	c3                   	ret    

008013a3 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013a3:	55                   	push   %ebp
  8013a4:	89 e5                	mov    %esp,%ebp
  8013a6:	83 ec 04             	sub    $0x4,%esp
  8013a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013af:	eb 0d                	jmp    8013be <strfind+0x1b>
		if (*s == c)
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013b9:	74 0e                	je     8013c9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013bb:	ff 45 08             	incl   0x8(%ebp)
  8013be:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c1:	8a 00                	mov    (%eax),%al
  8013c3:	84 c0                	test   %al,%al
  8013c5:	75 ea                	jne    8013b1 <strfind+0xe>
  8013c7:	eb 01                	jmp    8013ca <strfind+0x27>
		if (*s == c)
			break;
  8013c9:	90                   	nop
	return (char *) s;
  8013ca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013cd:	c9                   	leave  
  8013ce:	c3                   	ret    

008013cf <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013cf:	55                   	push   %ebp
  8013d0:	89 e5                	mov    %esp,%ebp
  8013d2:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013df:	76 63                	jbe    801444 <memset+0x75>
		uint64 data_block = c;
  8013e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e4:	99                   	cltd   
  8013e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013e8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8013eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013f1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8013f5:	c1 e0 08             	shl    $0x8,%eax
  8013f8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8013fb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8013fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801401:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801404:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801408:	c1 e0 10             	shl    $0x10,%eax
  80140b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80140e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801411:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801414:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801417:	89 c2                	mov    %eax,%edx
  801419:	b8 00 00 00 00       	mov    $0x0,%eax
  80141e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801421:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801424:	eb 18                	jmp    80143e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801426:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801429:	8d 41 08             	lea    0x8(%ecx),%eax
  80142c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80142f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801432:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801435:	89 01                	mov    %eax,(%ecx)
  801437:	89 51 04             	mov    %edx,0x4(%ecx)
  80143a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80143e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801442:	77 e2                	ja     801426 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801444:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801448:	74 23                	je     80146d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80144a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80144d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801450:	eb 0e                	jmp    801460 <memset+0x91>
			*p8++ = (uint8)c;
  801452:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801455:	8d 50 01             	lea    0x1(%eax),%edx
  801458:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80145b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80145e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801460:	8b 45 10             	mov    0x10(%ebp),%eax
  801463:	8d 50 ff             	lea    -0x1(%eax),%edx
  801466:	89 55 10             	mov    %edx,0x10(%ebp)
  801469:	85 c0                	test   %eax,%eax
  80146b:	75 e5                	jne    801452 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801470:	c9                   	leave  
  801471:	c3                   	ret    

00801472 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801472:	55                   	push   %ebp
  801473:	89 e5                	mov    %esp,%ebp
  801475:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801484:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801488:	76 24                	jbe    8014ae <memcpy+0x3c>
		while(n >= 8){
  80148a:	eb 1c                	jmp    8014a8 <memcpy+0x36>
			*d64 = *s64;
  80148c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80148f:	8b 50 04             	mov    0x4(%eax),%edx
  801492:	8b 00                	mov    (%eax),%eax
  801494:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801497:	89 01                	mov    %eax,(%ecx)
  801499:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80149c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014a0:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014a4:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014a8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014ac:	77 de                	ja     80148c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014ae:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b2:	74 31                	je     8014e5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014b4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014c0:	eb 16                	jmp    8014d8 <memcpy+0x66>
			*d8++ = *s8++;
  8014c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014c5:	8d 50 01             	lea    0x1(%eax),%edx
  8014c8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ce:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014d1:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014d4:	8a 12                	mov    (%edx),%dl
  8014d6:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014de:	89 55 10             	mov    %edx,0x10(%ebp)
  8014e1:	85 c0                	test   %eax,%eax
  8014e3:	75 dd                	jne    8014c2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014e8:	c9                   	leave  
  8014e9:	c3                   	ret    

008014ea <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8014ea:	55                   	push   %ebp
  8014eb:	89 e5                	mov    %esp,%ebp
  8014ed:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8014f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8014f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8014fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ff:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801502:	73 50                	jae    801554 <memmove+0x6a>
  801504:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801507:	8b 45 10             	mov    0x10(%ebp),%eax
  80150a:	01 d0                	add    %edx,%eax
  80150c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80150f:	76 43                	jbe    801554 <memmove+0x6a>
		s += n;
  801511:	8b 45 10             	mov    0x10(%ebp),%eax
  801514:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801517:	8b 45 10             	mov    0x10(%ebp),%eax
  80151a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80151d:	eb 10                	jmp    80152f <memmove+0x45>
			*--d = *--s;
  80151f:	ff 4d f8             	decl   -0x8(%ebp)
  801522:	ff 4d fc             	decl   -0x4(%ebp)
  801525:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801528:	8a 10                	mov    (%eax),%dl
  80152a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80152d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80152f:	8b 45 10             	mov    0x10(%ebp),%eax
  801532:	8d 50 ff             	lea    -0x1(%eax),%edx
  801535:	89 55 10             	mov    %edx,0x10(%ebp)
  801538:	85 c0                	test   %eax,%eax
  80153a:	75 e3                	jne    80151f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80153c:	eb 23                	jmp    801561 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80153e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801541:	8d 50 01             	lea    0x1(%eax),%edx
  801544:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801547:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80154a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80154d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801550:	8a 12                	mov    (%edx),%dl
  801552:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801554:	8b 45 10             	mov    0x10(%ebp),%eax
  801557:	8d 50 ff             	lea    -0x1(%eax),%edx
  80155a:	89 55 10             	mov    %edx,0x10(%ebp)
  80155d:	85 c0                	test   %eax,%eax
  80155f:	75 dd                	jne    80153e <memmove+0x54>
			*d++ = *s++;

	return dst;
  801561:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801564:	c9                   	leave  
  801565:	c3                   	ret    

00801566 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801566:	55                   	push   %ebp
  801567:	89 e5                	mov    %esp,%ebp
  801569:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801572:	8b 45 0c             	mov    0xc(%ebp),%eax
  801575:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801578:	eb 2a                	jmp    8015a4 <memcmp+0x3e>
		if (*s1 != *s2)
  80157a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80157d:	8a 10                	mov    (%eax),%dl
  80157f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801582:	8a 00                	mov    (%eax),%al
  801584:	38 c2                	cmp    %al,%dl
  801586:	74 16                	je     80159e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801588:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	0f b6 d0             	movzbl %al,%edx
  801590:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801593:	8a 00                	mov    (%eax),%al
  801595:	0f b6 c0             	movzbl %al,%eax
  801598:	29 c2                	sub    %eax,%edx
  80159a:	89 d0                	mov    %edx,%eax
  80159c:	eb 18                	jmp    8015b6 <memcmp+0x50>
		s1++, s2++;
  80159e:	ff 45 fc             	incl   -0x4(%ebp)
  8015a1:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015aa:	89 55 10             	mov    %edx,0x10(%ebp)
  8015ad:	85 c0                	test   %eax,%eax
  8015af:	75 c9                	jne    80157a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015b1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015b6:	c9                   	leave  
  8015b7:	c3                   	ret    

008015b8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015b8:	55                   	push   %ebp
  8015b9:	89 e5                	mov    %esp,%ebp
  8015bb:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015be:	8b 55 08             	mov    0x8(%ebp),%edx
  8015c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c4:	01 d0                	add    %edx,%eax
  8015c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015c9:	eb 15                	jmp    8015e0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ce:	8a 00                	mov    (%eax),%al
  8015d0:	0f b6 d0             	movzbl %al,%edx
  8015d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d6:	0f b6 c0             	movzbl %al,%eax
  8015d9:	39 c2                	cmp    %eax,%edx
  8015db:	74 0d                	je     8015ea <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015dd:	ff 45 08             	incl   0x8(%ebp)
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015e6:	72 e3                	jb     8015cb <memfind+0x13>
  8015e8:	eb 01                	jmp    8015eb <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8015ea:	90                   	nop
	return (void *) s;
  8015eb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015ee:	c9                   	leave  
  8015ef:	c3                   	ret    

008015f0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
  8015f3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8015f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8015fd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801604:	eb 03                	jmp    801609 <strtol+0x19>
		s++;
  801606:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	8a 00                	mov    (%eax),%al
  80160e:	3c 20                	cmp    $0x20,%al
  801610:	74 f4                	je     801606 <strtol+0x16>
  801612:	8b 45 08             	mov    0x8(%ebp),%eax
  801615:	8a 00                	mov    (%eax),%al
  801617:	3c 09                	cmp    $0x9,%al
  801619:	74 eb                	je     801606 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	8a 00                	mov    (%eax),%al
  801620:	3c 2b                	cmp    $0x2b,%al
  801622:	75 05                	jne    801629 <strtol+0x39>
		s++;
  801624:	ff 45 08             	incl   0x8(%ebp)
  801627:	eb 13                	jmp    80163c <strtol+0x4c>
	else if (*s == '-')
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	8a 00                	mov    (%eax),%al
  80162e:	3c 2d                	cmp    $0x2d,%al
  801630:	75 0a                	jne    80163c <strtol+0x4c>
		s++, neg = 1;
  801632:	ff 45 08             	incl   0x8(%ebp)
  801635:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80163c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801640:	74 06                	je     801648 <strtol+0x58>
  801642:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801646:	75 20                	jne    801668 <strtol+0x78>
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	8a 00                	mov    (%eax),%al
  80164d:	3c 30                	cmp    $0x30,%al
  80164f:	75 17                	jne    801668 <strtol+0x78>
  801651:	8b 45 08             	mov    0x8(%ebp),%eax
  801654:	40                   	inc    %eax
  801655:	8a 00                	mov    (%eax),%al
  801657:	3c 78                	cmp    $0x78,%al
  801659:	75 0d                	jne    801668 <strtol+0x78>
		s += 2, base = 16;
  80165b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80165f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801666:	eb 28                	jmp    801690 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801668:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80166c:	75 15                	jne    801683 <strtol+0x93>
  80166e:	8b 45 08             	mov    0x8(%ebp),%eax
  801671:	8a 00                	mov    (%eax),%al
  801673:	3c 30                	cmp    $0x30,%al
  801675:	75 0c                	jne    801683 <strtol+0x93>
		s++, base = 8;
  801677:	ff 45 08             	incl   0x8(%ebp)
  80167a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801681:	eb 0d                	jmp    801690 <strtol+0xa0>
	else if (base == 0)
  801683:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801687:	75 07                	jne    801690 <strtol+0xa0>
		base = 10;
  801689:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	8a 00                	mov    (%eax),%al
  801695:	3c 2f                	cmp    $0x2f,%al
  801697:	7e 19                	jle    8016b2 <strtol+0xc2>
  801699:	8b 45 08             	mov    0x8(%ebp),%eax
  80169c:	8a 00                	mov    (%eax),%al
  80169e:	3c 39                	cmp    $0x39,%al
  8016a0:	7f 10                	jg     8016b2 <strtol+0xc2>
			dig = *s - '0';
  8016a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a5:	8a 00                	mov    (%eax),%al
  8016a7:	0f be c0             	movsbl %al,%eax
  8016aa:	83 e8 30             	sub    $0x30,%eax
  8016ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016b0:	eb 42                	jmp    8016f4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b5:	8a 00                	mov    (%eax),%al
  8016b7:	3c 60                	cmp    $0x60,%al
  8016b9:	7e 19                	jle    8016d4 <strtol+0xe4>
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016be:	8a 00                	mov    (%eax),%al
  8016c0:	3c 7a                	cmp    $0x7a,%al
  8016c2:	7f 10                	jg     8016d4 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c7:	8a 00                	mov    (%eax),%al
  8016c9:	0f be c0             	movsbl %al,%eax
  8016cc:	83 e8 57             	sub    $0x57,%eax
  8016cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016d2:	eb 20                	jmp    8016f4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d7:	8a 00                	mov    (%eax),%al
  8016d9:	3c 40                	cmp    $0x40,%al
  8016db:	7e 39                	jle    801716 <strtol+0x126>
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	8a 00                	mov    (%eax),%al
  8016e2:	3c 5a                	cmp    $0x5a,%al
  8016e4:	7f 30                	jg     801716 <strtol+0x126>
			dig = *s - 'A' + 10;
  8016e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e9:	8a 00                	mov    (%eax),%al
  8016eb:	0f be c0             	movsbl %al,%eax
  8016ee:	83 e8 37             	sub    $0x37,%eax
  8016f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8016f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016f7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016fa:	7d 19                	jge    801715 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8016fc:	ff 45 08             	incl   0x8(%ebp)
  8016ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801702:	0f af 45 10          	imul   0x10(%ebp),%eax
  801706:	89 c2                	mov    %eax,%edx
  801708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80170b:	01 d0                	add    %edx,%eax
  80170d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801710:	e9 7b ff ff ff       	jmp    801690 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801715:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801716:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80171a:	74 08                	je     801724 <strtol+0x134>
		*endptr = (char *) s;
  80171c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80171f:	8b 55 08             	mov    0x8(%ebp),%edx
  801722:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801724:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801728:	74 07                	je     801731 <strtol+0x141>
  80172a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172d:	f7 d8                	neg    %eax
  80172f:	eb 03                	jmp    801734 <strtol+0x144>
  801731:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801734:	c9                   	leave  
  801735:	c3                   	ret    

00801736 <ltostr>:

void
ltostr(long value, char *str)
{
  801736:	55                   	push   %ebp
  801737:	89 e5                	mov    %esp,%ebp
  801739:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80173c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801743:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80174a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80174e:	79 13                	jns    801763 <ltostr+0x2d>
	{
		neg = 1;
  801750:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801757:	8b 45 0c             	mov    0xc(%ebp),%eax
  80175a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80175d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801760:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801763:	8b 45 08             	mov    0x8(%ebp),%eax
  801766:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80176b:	99                   	cltd   
  80176c:	f7 f9                	idiv   %ecx
  80176e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801771:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801774:	8d 50 01             	lea    0x1(%eax),%edx
  801777:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80177a:	89 c2                	mov    %eax,%edx
  80177c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177f:	01 d0                	add    %edx,%eax
  801781:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801784:	83 c2 30             	add    $0x30,%edx
  801787:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801789:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80178c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801791:	f7 e9                	imul   %ecx
  801793:	c1 fa 02             	sar    $0x2,%edx
  801796:	89 c8                	mov    %ecx,%eax
  801798:	c1 f8 1f             	sar    $0x1f,%eax
  80179b:	29 c2                	sub    %eax,%edx
  80179d:	89 d0                	mov    %edx,%eax
  80179f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017a6:	75 bb                	jne    801763 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017a8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b2:	48                   	dec    %eax
  8017b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017b6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017ba:	74 3d                	je     8017f9 <ltostr+0xc3>
		start = 1 ;
  8017bc:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017c3:	eb 34                	jmp    8017f9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017cb:	01 d0                	add    %edx,%eax
  8017cd:	8a 00                	mov    (%eax),%al
  8017cf:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d8:	01 c2                	add    %eax,%edx
  8017da:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e0:	01 c8                	add    %ecx,%eax
  8017e2:	8a 00                	mov    (%eax),%al
  8017e4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8017e6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ec:	01 c2                	add    %eax,%edx
  8017ee:	8a 45 eb             	mov    -0x15(%ebp),%al
  8017f1:	88 02                	mov    %al,(%edx)
		start++ ;
  8017f3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8017f6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8017f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017fc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8017ff:	7c c4                	jl     8017c5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801801:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801804:	8b 45 0c             	mov    0xc(%ebp),%eax
  801807:	01 d0                	add    %edx,%eax
  801809:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80180c:	90                   	nop
  80180d:	c9                   	leave  
  80180e:	c3                   	ret    

0080180f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80180f:	55                   	push   %ebp
  801810:	89 e5                	mov    %esp,%ebp
  801812:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801815:	ff 75 08             	pushl  0x8(%ebp)
  801818:	e8 c4 f9 ff ff       	call   8011e1 <strlen>
  80181d:	83 c4 04             	add    $0x4,%esp
  801820:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801823:	ff 75 0c             	pushl  0xc(%ebp)
  801826:	e8 b6 f9 ff ff       	call   8011e1 <strlen>
  80182b:	83 c4 04             	add    $0x4,%esp
  80182e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801831:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801838:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80183f:	eb 17                	jmp    801858 <strcconcat+0x49>
		final[s] = str1[s] ;
  801841:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801844:	8b 45 10             	mov    0x10(%ebp),%eax
  801847:	01 c2                	add    %eax,%edx
  801849:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80184c:	8b 45 08             	mov    0x8(%ebp),%eax
  80184f:	01 c8                	add    %ecx,%eax
  801851:	8a 00                	mov    (%eax),%al
  801853:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801855:	ff 45 fc             	incl   -0x4(%ebp)
  801858:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80185b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80185e:	7c e1                	jl     801841 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801860:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801867:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80186e:	eb 1f                	jmp    80188f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801870:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801873:	8d 50 01             	lea    0x1(%eax),%edx
  801876:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801879:	89 c2                	mov    %eax,%edx
  80187b:	8b 45 10             	mov    0x10(%ebp),%eax
  80187e:	01 c2                	add    %eax,%edx
  801880:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801883:	8b 45 0c             	mov    0xc(%ebp),%eax
  801886:	01 c8                	add    %ecx,%eax
  801888:	8a 00                	mov    (%eax),%al
  80188a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80188c:	ff 45 f8             	incl   -0x8(%ebp)
  80188f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801892:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801895:	7c d9                	jl     801870 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801897:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80189a:	8b 45 10             	mov    0x10(%ebp),%eax
  80189d:	01 d0                	add    %edx,%eax
  80189f:	c6 00 00             	movb   $0x0,(%eax)
}
  8018a2:	90                   	nop
  8018a3:	c9                   	leave  
  8018a4:	c3                   	ret    

008018a5 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018a5:	55                   	push   %ebp
  8018a6:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8018ab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8018b4:	8b 00                	mov    (%eax),%eax
  8018b6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c0:	01 d0                	add    %edx,%eax
  8018c2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018c8:	eb 0c                	jmp    8018d6 <strsplit+0x31>
			*string++ = 0;
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	8d 50 01             	lea    0x1(%eax),%edx
  8018d0:	89 55 08             	mov    %edx,0x8(%ebp)
  8018d3:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d9:	8a 00                	mov    (%eax),%al
  8018db:	84 c0                	test   %al,%al
  8018dd:	74 18                	je     8018f7 <strsplit+0x52>
  8018df:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e2:	8a 00                	mov    (%eax),%al
  8018e4:	0f be c0             	movsbl %al,%eax
  8018e7:	50                   	push   %eax
  8018e8:	ff 75 0c             	pushl  0xc(%ebp)
  8018eb:	e8 83 fa ff ff       	call   801373 <strchr>
  8018f0:	83 c4 08             	add    $0x8,%esp
  8018f3:	85 c0                	test   %eax,%eax
  8018f5:	75 d3                	jne    8018ca <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8018f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fa:	8a 00                	mov    (%eax),%al
  8018fc:	84 c0                	test   %al,%al
  8018fe:	74 5a                	je     80195a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801900:	8b 45 14             	mov    0x14(%ebp),%eax
  801903:	8b 00                	mov    (%eax),%eax
  801905:	83 f8 0f             	cmp    $0xf,%eax
  801908:	75 07                	jne    801911 <strsplit+0x6c>
		{
			return 0;
  80190a:	b8 00 00 00 00       	mov    $0x0,%eax
  80190f:	eb 66                	jmp    801977 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801911:	8b 45 14             	mov    0x14(%ebp),%eax
  801914:	8b 00                	mov    (%eax),%eax
  801916:	8d 48 01             	lea    0x1(%eax),%ecx
  801919:	8b 55 14             	mov    0x14(%ebp),%edx
  80191c:	89 0a                	mov    %ecx,(%edx)
  80191e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801925:	8b 45 10             	mov    0x10(%ebp),%eax
  801928:	01 c2                	add    %eax,%edx
  80192a:	8b 45 08             	mov    0x8(%ebp),%eax
  80192d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80192f:	eb 03                	jmp    801934 <strsplit+0x8f>
			string++;
  801931:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	8a 00                	mov    (%eax),%al
  801939:	84 c0                	test   %al,%al
  80193b:	74 8b                	je     8018c8 <strsplit+0x23>
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	8a 00                	mov    (%eax),%al
  801942:	0f be c0             	movsbl %al,%eax
  801945:	50                   	push   %eax
  801946:	ff 75 0c             	pushl  0xc(%ebp)
  801949:	e8 25 fa ff ff       	call   801373 <strchr>
  80194e:	83 c4 08             	add    $0x8,%esp
  801951:	85 c0                	test   %eax,%eax
  801953:	74 dc                	je     801931 <strsplit+0x8c>
			string++;
	}
  801955:	e9 6e ff ff ff       	jmp    8018c8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80195a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80195b:	8b 45 14             	mov    0x14(%ebp),%eax
  80195e:	8b 00                	mov    (%eax),%eax
  801960:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801967:	8b 45 10             	mov    0x10(%ebp),%eax
  80196a:	01 d0                	add    %edx,%eax
  80196c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801972:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801977:	c9                   	leave  
  801978:	c3                   	ret    

00801979 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801979:	55                   	push   %ebp
  80197a:	89 e5                	mov    %esp,%ebp
  80197c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801985:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80198c:	eb 4a                	jmp    8019d8 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80198e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801991:	8b 45 08             	mov    0x8(%ebp),%eax
  801994:	01 c2                	add    %eax,%edx
  801996:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801999:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199c:	01 c8                	add    %ecx,%eax
  80199e:	8a 00                	mov    (%eax),%al
  8019a0:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a8:	01 d0                	add    %edx,%eax
  8019aa:	8a 00                	mov    (%eax),%al
  8019ac:	3c 40                	cmp    $0x40,%al
  8019ae:	7e 25                	jle    8019d5 <str2lower+0x5c>
  8019b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b6:	01 d0                	add    %edx,%eax
  8019b8:	8a 00                	mov    (%eax),%al
  8019ba:	3c 5a                	cmp    $0x5a,%al
  8019bc:	7f 17                	jg     8019d5 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c4:	01 d0                	add    %edx,%eax
  8019c6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8019cc:	01 ca                	add    %ecx,%edx
  8019ce:	8a 12                	mov    (%edx),%dl
  8019d0:	83 c2 20             	add    $0x20,%edx
  8019d3:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019d5:	ff 45 fc             	incl   -0x4(%ebp)
  8019d8:	ff 75 0c             	pushl  0xc(%ebp)
  8019db:	e8 01 f8 ff ff       	call   8011e1 <strlen>
  8019e0:	83 c4 04             	add    $0x4,%esp
  8019e3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019e6:	7f a6                	jg     80198e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8019e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019eb:	c9                   	leave  
  8019ec:	c3                   	ret    

008019ed <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8019ed:	55                   	push   %ebp
  8019ee:	89 e5                	mov    %esp,%ebp
  8019f0:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8019f3:	a1 10 40 80 00       	mov    0x804010,%eax
  8019f8:	85 c0                	test   %eax,%eax
  8019fa:	74 2d                	je     801a29 <uheap_init+0x3c>
	{
		buddy_init();
  8019fc:	e8 38 0d 00 00       	call   802739 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a01:	e8 e2 0b 00 00       	call   8025e8 <sys_get_uheap_strategy>
  801a06:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801a0b:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801a12:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a15:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801a1c:	00 00 80 
		__firstTimeFlag = 0;
  801a1f:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801a26:	00 00 00 
	}
}
  801a29:	90                   	nop
  801a2a:	c9                   	leave  
  801a2b:	c3                   	ret    

00801a2c <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801a2c:	55                   	push   %ebp
  801a2d:	89 e5                	mov    %esp,%ebp
  801a2f:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801a32:	8b 45 08             	mov    0x8(%ebp),%eax
  801a35:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801a38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a3b:	05 00 00 00 80       	add    $0x80000000,%eax
  801a40:	c1 e8 0c             	shr    $0xc,%eax
  801a43:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801a46:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a49:	c9                   	leave  
  801a4a:	c3                   	ret    

00801a4b <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801a4b:	55                   	push   %ebp
  801a4c:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a51:	05 00 00 08 00       	add    $0x80000,%eax
  801a56:	c1 e0 0c             	shl    $0xc,%eax
}
  801a59:	5d                   	pop    %ebp
  801a5a:	c3                   	ret    

00801a5b <uremgap>:

void uremgap(uint32 curgap)
{
  801a5b:	55                   	push   %ebp
  801a5c:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a61:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a68:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801a6d:	74 1d                	je     801a8c <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a72:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a79:	8b 55 08             	mov    0x8(%ebp),%edx
  801a7c:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801a83:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801a8a:	eb 0f                	jmp    801a9b <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8f:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801a96:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801a9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9e:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801aa5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801aaa:	74 1d                	je     801ac9 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801aac:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaf:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ab6:	8b 55 08             	mov    0x8(%ebp),%edx
  801ab9:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801ac0:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801ac7:	eb 0f                	jmp    801ad8 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  801acc:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ad3:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801ad8:	8b 45 08             	mov    0x8(%ebp),%eax
  801adb:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801ae2:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae9:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801af0:	00 00 00 a0 
}
  801af4:	90                   	nop
  801af5:	5d                   	pop    %ebp
  801af6:	c3                   	ret    

00801af7 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801af7:	55                   	push   %ebp
  801af8:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801afa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801afd:	8b 55 08             	mov    0x8(%ebp),%edx
  801b00:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801b07:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801b0e:	75 1a                	jne    801b2a <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801b10:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801b16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b19:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801b20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b23:	a3 08 40 80 00       	mov    %eax,0x804008
  801b28:	eb 21                	jmp    801b4b <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2d:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801b34:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b37:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b44:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801b4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b4e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801b55:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b5a:	74 16                	je     801b72 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801b5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801b66:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b69:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801b70:	eb 08                	jmp    801b7a <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801b72:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b75:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801b7a:	90                   	nop
  801b7b:	5d                   	pop    %ebp
  801b7c:	c3                   	ret    

00801b7d <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801b7d:	55                   	push   %ebp
  801b7e:	89 e5                	mov    %esp,%ebp
  801b80:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801b83:	83 ec 0c             	sub    $0xc,%esp
  801b86:	68 00 10 00 00       	push   $0x1000
  801b8b:	e8 6a 00 00 00       	call   801bfa <malloc>
  801b90:	83 c4 10             	add    $0x10,%esp
  801b93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801b96:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801b9a:	75 07                	jne    801ba3 <create_buddy_space+0x26>
  801b9c:	b8 00 00 00 00       	mov    $0x0,%eax
  801ba1:	eb 22                	jmp    801bc5 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801ba3:	83 ec 0c             	sub    $0xc,%esp
  801ba6:	ff 75 f4             	pushl  -0xc(%ebp)
  801ba9:	e8 7e fe ff ff       	call   801a2c <ugetindex>
  801bae:	83 c4 10             	add    $0x10,%esp
  801bb1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801bb4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bb7:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801bbe:	01 00 00 00 
	return va;
  801bc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801bc5:	c9                   	leave  
  801bc6:	c3                   	ret    

00801bc7 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801bc7:	55                   	push   %ebp
  801bc8:	89 e5                	mov    %esp,%ebp
  801bca:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801bcd:	ff 75 08             	pushl  0x8(%ebp)
  801bd0:	e8 57 fe ff ff       	call   801a2c <ugetindex>
  801bd5:	83 c4 04             	add    $0x4,%esp
  801bd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801bdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bde:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801be5:	00 00 00 00 
	free(va);
  801be9:	83 ec 0c             	sub    $0xc,%esp
  801bec:	ff 75 08             	pushl  0x8(%ebp)
  801bef:	e8 4c 02 00 00       	call   801e40 <free>
  801bf4:	83 c4 10             	add    $0x10,%esp
}
  801bf7:	90                   	nop
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    

00801bfa <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801bfa:	55                   	push   %ebp
  801bfb:	89 e5                	mov    %esp,%ebp
  801bfd:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c00:	e8 e8 fd ff ff       	call   8019ed <uheap_init>
	if (size == 0) return NULL ;
  801c05:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c09:	75 0a                	jne    801c15 <malloc+0x1b>
  801c0b:	b8 00 00 00 00       	mov    $0x0,%eax
  801c10:	e9 29 02 00 00       	jmp    801e3e <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c15:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c1c:	77 13                	ja     801c31 <malloc+0x37>
  801c1e:	83 ec 0c             	sub    $0xc,%esp
  801c21:	ff 75 08             	pushl  0x8(%ebp)
  801c24:	e8 ca 0b 00 00       	call   8027f3 <alloc_block>
  801c29:	83 c4 10             	add    $0x10,%esp
  801c2c:	e9 0d 02 00 00       	jmp    801e3e <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c31:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c38:	76 0a                	jbe    801c44 <malloc+0x4a>
  801c3a:	b8 00 00 00 00       	mov    $0x0,%eax
  801c3f:	e9 fa 01 00 00       	jmp    801e3e <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801c44:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801c4b:	8b 55 08             	mov    0x8(%ebp),%edx
  801c4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c51:	01 d0                	add    %edx,%eax
  801c53:	48                   	dec    %eax
  801c54:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c5a:	ba 00 00 00 00       	mov    $0x0,%edx
  801c5f:	f7 75 ec             	divl   -0x14(%ebp)
  801c62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c65:	29 d0                	sub    %edx,%eax
  801c67:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801c6a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801c71:	a1 08 40 80 00       	mov    0x804008,%eax
  801c76:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c79:	eb 4b                	jmp    801cc6 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801c7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c7e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c85:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c88:	75 08                	jne    801c92 <malloc+0x98>
			mx = cur;
  801c8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801c90:	eb 3d                	jmp    801ccf <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801c92:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801c99:	74 18                	je     801cb3 <malloc+0xb9>
  801c9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9e:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801ca5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca8:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801caf:	39 c2                	cmp    %eax,%edx
  801cb1:	73 06                	jae    801cb9 <malloc+0xbf>
  801cb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801cb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbc:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801cc6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ccd:	75 ac                	jne    801c7b <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801ccf:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cd6:	0f 84 a3 00 00 00    	je     801d7f <malloc+0x185>
  801cdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cdf:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ce6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ce9:	0f 86 90 00 00 00    	jbe    801d7f <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801cef:	83 ec 0c             	sub    $0xc,%esp
  801cf2:	ff 75 f0             	pushl  -0x10(%ebp)
  801cf5:	e8 51 fd ff ff       	call   801a4b <ugetaddr>
  801cfa:	83 c4 10             	add    $0x10,%esp
  801cfd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d03:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801d0a:	2b 45 08             	sub    0x8(%ebp),%eax
  801d0d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d10:	8b 45 08             	mov    0x8(%ebp),%eax
  801d13:	c1 e8 0c             	shr    $0xc,%eax
  801d16:	89 c2                	mov    %eax,%edx
  801d18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d1b:	01 d0                	add    %edx,%eax
  801d1d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d23:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801d2a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d2d:	83 ec 0c             	sub    $0xc,%esp
  801d30:	ff 75 f0             	pushl  -0x10(%ebp)
  801d33:	e8 23 fd ff ff       	call   801a5b <uremgap>
  801d38:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3e:	8b 55 08             	mov    0x8(%ebp),%edx
  801d41:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801d48:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d4b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d4e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801d55:	83 ec 08             	sub    $0x8,%esp
  801d58:	ff 75 dc             	pushl  -0x24(%ebp)
  801d5b:	ff 75 d8             	pushl  -0x28(%ebp)
  801d5e:	e8 94 fd ff ff       	call   801af7 <uaddgap>
  801d63:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d66:	83 ec 08             	sub    $0x8,%esp
  801d69:	ff 75 08             	pushl  0x8(%ebp)
  801d6c:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d6f:	e8 a9 09 00 00       	call   80271d <sys_allocate_user_mem>
  801d74:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801d77:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d7a:	e9 bf 00 00 00       	jmp    801e3e <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801d7f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d86:	74 51                	je     801dd9 <malloc+0x1df>
  801d88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d8b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801d92:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d95:	75 42                	jne    801dd9 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801d97:	83 ec 0c             	sub    $0xc,%esp
  801d9a:	ff 75 f0             	pushl  -0x10(%ebp)
  801d9d:	e8 a9 fc ff ff       	call   801a4b <ugetaddr>
  801da2:	83 c4 10             	add    $0x10,%esp
  801da5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801da8:	83 ec 0c             	sub    $0xc,%esp
  801dab:	ff 75 f0             	pushl  -0x10(%ebp)
  801dae:	e8 a8 fc ff ff       	call   801a5b <uremgap>
  801db3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801db6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db9:	8b 55 08             	mov    0x8(%ebp),%edx
  801dbc:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801dc3:	83 ec 08             	sub    $0x8,%esp
  801dc6:	ff 75 08             	pushl  0x8(%ebp)
  801dc9:	ff 75 d4             	pushl  -0x2c(%ebp)
  801dcc:	e8 4c 09 00 00       	call   80271d <sys_allocate_user_mem>
  801dd1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801dd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801dd7:	eb 65                	jmp    801e3e <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801dd9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801dde:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801de3:	29 c2                	sub    %eax,%edx
  801de5:	89 d0                	mov    %edx,%eax
  801de7:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dea:	73 07                	jae    801df3 <malloc+0x1f9>
  801dec:	b8 00 00 00 00       	mov    $0x0,%eax
  801df1:	eb 4b                	jmp    801e3e <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801df3:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801df8:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801dfb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801dfe:	83 ec 0c             	sub    $0xc,%esp
  801e01:	50                   	push   %eax
  801e02:	e8 25 fc ff ff       	call   801a2c <ugetindex>
  801e07:	83 c4 10             	add    $0x10,%esp
  801e0a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e0d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e10:	8b 55 08             	mov    0x8(%ebp),%edx
  801e13:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801e1a:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801e20:	8b 45 08             	mov    0x8(%ebp),%eax
  801e23:	01 d0                	add    %edx,%eax
  801e25:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801e2a:	83 ec 08             	sub    $0x8,%esp
  801e2d:	ff 75 08             	pushl  0x8(%ebp)
  801e30:	ff 75 d0             	pushl  -0x30(%ebp)
  801e33:	e8 e5 08 00 00       	call   80271d <sys_allocate_user_mem>
  801e38:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e3b:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e3e:	c9                   	leave  
  801e3f:	c3                   	ret    

00801e40 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e40:	55                   	push   %ebp
  801e41:	89 e5                	mov    %esp,%ebp
  801e43:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e46:	8b 45 08             	mov    0x8(%ebp),%eax
  801e49:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e4f:	85 c0                	test   %eax,%eax
  801e51:	0f 89 fd 01 00 00    	jns    802054 <free+0x214>
  801e57:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801e5c:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e5f:	0f 83 ef 01 00 00    	jae    802054 <free+0x214>
  801e65:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e69:	0f 84 e5 01 00 00    	je     802054 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801e6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e72:	50                   	push   %eax
  801e73:	e8 b4 fb ff ff       	call   801a2c <ugetindex>
  801e78:	83 c4 04             	add    $0x4,%esp
  801e7b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801e7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e81:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801e88:	85 c0                	test   %eax,%eax
  801e8a:	74 13                	je     801e9f <free+0x5f>
		free_block(virtual_address);
  801e8c:	83 ec 0c             	sub    $0xc,%esp
  801e8f:	ff 75 08             	pushl  0x8(%ebp)
  801e92:	e8 12 0e 00 00       	call   802ca9 <free_block>
  801e97:	83 c4 10             	add    $0x10,%esp
		return;
  801e9a:	e9 b9 01 00 00       	jmp    802058 <free+0x218>
	}
	uint32 size = usz[index];
  801e9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ea9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801eac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eaf:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801eb2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801eb9:	a1 08 40 80 00       	mov    0x804008,%eax
  801ebe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ec1:	eb 1b                	jmp    801ede <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ec3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ec6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ec9:	73 1e                	jae    801ee9 <free+0xa9>
  801ecb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ece:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ed1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801edb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ede:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ee5:	75 dc                	jne    801ec3 <free+0x83>
  801ee7:	eb 01                	jmp    801eea <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ee9:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	ff 75 e0             	pushl  -0x20(%ebp)
  801ef0:	ff 75 f0             	pushl  -0x10(%ebp)
  801ef3:	e8 ff fb ff ff       	call   801af7 <uaddgap>
  801ef8:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801efb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801efe:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f05:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f0b:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f12:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f15:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f1c:	74 55                	je     801f73 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f21:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f28:	c1 e8 0c             	shr    $0xc,%eax
  801f2b:	89 c2                	mov    %eax,%edx
  801f2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f30:	01 d0                	add    %edx,%eax
  801f32:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f35:	75 3c                	jne    801f73 <free+0x133>
			usz[cur] += usz[nxt];
  801f37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801f41:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f44:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f4b:	01 c2                	add    %eax,%edx
  801f4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f50:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801f57:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f5a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801f61:	00 00 00 00 
			uremgap(nxt);
  801f65:	83 ec 0c             	sub    $0xc,%esp
  801f68:	ff 75 dc             	pushl  -0x24(%ebp)
  801f6b:	e8 eb fa ff ff       	call   801a5b <uremgap>
  801f70:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801f73:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801f7a:	74 5b                	je     801fd7 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801f7c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f7f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f86:	c1 e8 0c             	shr    $0xc,%eax
  801f89:	89 c2                	mov    %eax,%edx
  801f8b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f8e:	01 d0                	add    %edx,%eax
  801f90:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801f93:	75 42                	jne    801fd7 <free+0x197>
			usz[prv] += usz[cur];
  801f95:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f98:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801f9f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fa2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801fa9:	01 c2                	add    %eax,%edx
  801fab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fae:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801fb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb8:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801fbf:	00 00 00 00 
			uremgap(cur);
  801fc3:	83 ec 0c             	sub    $0xc,%esp
  801fc6:	ff 75 e0             	pushl  -0x20(%ebp)
  801fc9:	e8 8d fa ff ff       	call   801a5b <uremgap>
  801fce:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801fd1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fd4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801fd7:	83 ec 08             	sub    $0x8,%esp
  801fda:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fdd:	ff 75 ec             	pushl  -0x14(%ebp)
  801fe0:	e8 1c 07 00 00       	call   802701 <sys_free_user_mem>
  801fe5:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801fe8:	eb 5c                	jmp    802046 <free+0x206>
		uint32 tmp = ULastGap;
  801fea:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801fef:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ff2:	83 ec 0c             	sub    $0xc,%esp
  801ff5:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ff8:	e8 4e fa ff ff       	call   801a4b <ugetaddr>
  801ffd:	83 c4 10             	add    $0x10,%esp
  802000:	89 c2                	mov    %eax,%edx
  802002:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802005:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80200c:	01 c2                	add    %eax,%edx
  80200e:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802013:	39 c2                	cmp    %eax,%edx
  802015:	75 40                	jne    802057 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802017:	83 ec 0c             	sub    $0xc,%esp
  80201a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80201d:	e8 29 fa ff ff       	call   801a4b <ugetaddr>
  802022:	83 c4 10             	add    $0x10,%esp
  802025:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80202a:	83 ec 0c             	sub    $0xc,%esp
  80202d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802030:	e8 26 fa ff ff       	call   801a5b <uremgap>
  802035:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802038:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80203b:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802042:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802046:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80204b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802050:	75 98                	jne    801fea <free+0x1aa>
  802052:	eb 04                	jmp    802058 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802054:	90                   	nop
  802055:	eb 01                	jmp    802058 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802057:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802058:	c9                   	leave  
  802059:	c3                   	ret    

0080205a <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80205a:	55                   	push   %ebp
  80205b:	89 e5                	mov    %esp,%ebp
  80205d:	83 ec 38             	sub    $0x38,%esp
  802060:	8b 45 10             	mov    0x10(%ebp),%eax
  802063:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802066:	e8 82 f9 ff ff       	call   8019ed <uheap_init>
	if (size == 0) return NULL ;
  80206b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80206f:	75 0a                	jne    80207b <smalloc+0x21>
  802071:	b8 00 00 00 00       	mov    $0x0,%eax
  802076:	e9 87 00 00 00       	jmp    802102 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80207b:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802082:	8b 55 0c             	mov    0xc(%ebp),%edx
  802085:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802088:	01 d0                	add    %edx,%eax
  80208a:	48                   	dec    %eax
  80208b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80208e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802091:	ba 00 00 00 00       	mov    $0x0,%edx
  802096:	f7 75 f4             	divl   -0xc(%ebp)
  802099:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80209c:	29 d0                	sub    %edx,%eax
  80209e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020a1:	83 ec 0c             	sub    $0xc,%esp
  8020a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8020a7:	e8 4e fb ff ff       	call   801bfa <malloc>
  8020ac:	83 c4 10             	add    $0x10,%esp
  8020af:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020b2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020b6:	75 07                	jne    8020bf <smalloc+0x65>
  8020b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8020bd:	eb 43                	jmp    802102 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020bf:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020c3:	ff 75 e8             	pushl  -0x18(%ebp)
  8020c6:	50                   	push   %eax
  8020c7:	ff 75 0c             	pushl  0xc(%ebp)
  8020ca:	ff 75 08             	pushl  0x8(%ebp)
  8020cd:	e8 eb 02 00 00       	call   8023bd <sys_create_shared_object>
  8020d2:	83 c4 10             	add    $0x10,%esp
  8020d5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8020d8:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8020dc:	74 0c                	je     8020ea <smalloc+0x90>
  8020de:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8020e2:	74 06                	je     8020ea <smalloc+0x90>
  8020e4:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8020e8:	75 15                	jne    8020ff <smalloc+0xa5>
		free(va);
  8020ea:	83 ec 0c             	sub    $0xc,%esp
  8020ed:	ff 75 e8             	pushl  -0x18(%ebp)
  8020f0:	e8 4b fd ff ff       	call   801e40 <free>
  8020f5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8020f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8020fd:	eb 03                	jmp    802102 <smalloc+0xa8>
	}
	return va;
  8020ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802102:	c9                   	leave  
  802103:	c3                   	ret    

00802104 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802104:	55                   	push   %ebp
  802105:	89 e5                	mov    %esp,%ebp
  802107:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80210a:	e8 de f8 ff ff       	call   8019ed <uheap_init>
	//==============================================================
	int size = 0;
  80210f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802116:	8b 45 08             	mov    0x8(%ebp),%eax
  802119:	83 ec 04             	sub    $0x4,%esp
  80211c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80211f:	52                   	push   %edx
  802120:	ff 75 0c             	pushl  0xc(%ebp)
  802123:	50                   	push   %eax
  802124:	e8 be 02 00 00       	call   8023e7 <sys_get_share_info>
  802129:	83 c4 10             	add    $0x10,%esp
  80212c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80212f:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802133:	75 07                	jne    80213c <sget+0x38>
  802135:	b8 00 00 00 00       	mov    $0x0,%eax
  80213a:	eb 6b                	jmp    8021a7 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80213c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802143:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802146:	89 c2                	mov    %eax,%edx
  802148:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80214b:	01 d0                	add    %edx,%eax
  80214d:	48                   	dec    %eax
  80214e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802151:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802154:	ba 00 00 00 00       	mov    $0x0,%edx
  802159:	f7 75 f0             	divl   -0x10(%ebp)
  80215c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80215f:	29 d0                	sub    %edx,%eax
  802161:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802164:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802167:	83 ec 0c             	sub    $0xc,%esp
  80216a:	50                   	push   %eax
  80216b:	e8 8a fa ff ff       	call   801bfa <malloc>
  802170:	83 c4 10             	add    $0x10,%esp
  802173:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802176:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80217a:	75 07                	jne    802183 <sget+0x7f>
  80217c:	b8 00 00 00 00       	mov    $0x0,%eax
  802181:	eb 24                	jmp    8021a7 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802183:	83 ec 08             	sub    $0x8,%esp
  802186:	ff 75 e8             	pushl  -0x18(%ebp)
  802189:	ff 75 f4             	pushl  -0xc(%ebp)
  80218c:	e8 74 02 00 00       	call   802405 <sys_get_shared_object>
  802191:	83 c4 10             	add    $0x10,%esp
  802194:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802197:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80219b:	75 05                	jne    8021a2 <sget+0x9e>
  80219d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021a0:	eb 05                	jmp    8021a7 <sget+0xa3>
	else return NULL;
  8021a2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021a7:	c9                   	leave  
  8021a8:	c3                   	ret    

008021a9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8021a9:	55                   	push   %ebp
  8021aa:	89 e5                	mov    %esp,%ebp
  8021ac:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8021af:	83 ec 04             	sub    $0x4,%esp
  8021b2:	68 28 3a 80 00       	push   $0x803a28
  8021b7:	68 0b 01 00 00       	push   $0x10b
  8021bc:	68 4c 3a 80 00       	push   $0x803a4c
  8021c1:	e8 74 e6 ff ff       	call   80083a <_panic>

008021c6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021c6:	55                   	push   %ebp
  8021c7:	89 e5                	mov    %esp,%ebp
  8021c9:	57                   	push   %edi
  8021ca:	56                   	push   %esi
  8021cb:	53                   	push   %ebx
  8021cc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021d8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021db:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021de:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8021e1:	cd 30                	int    $0x30
  8021e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8021e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8021e9:	83 c4 10             	add    $0x10,%esp
  8021ec:	5b                   	pop    %ebx
  8021ed:	5e                   	pop    %esi
  8021ee:	5f                   	pop    %edi
  8021ef:	5d                   	pop    %ebp
  8021f0:	c3                   	ret    

008021f1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8021f1:	55                   	push   %ebp
  8021f2:	89 e5                	mov    %esp,%ebp
  8021f4:	83 ec 04             	sub    $0x4,%esp
  8021f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8021fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8021fd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802200:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802204:	8b 45 08             	mov    0x8(%ebp),%eax
  802207:	6a 00                	push   $0x0
  802209:	51                   	push   %ecx
  80220a:	52                   	push   %edx
  80220b:	ff 75 0c             	pushl  0xc(%ebp)
  80220e:	50                   	push   %eax
  80220f:	6a 00                	push   $0x0
  802211:	e8 b0 ff ff ff       	call   8021c6 <syscall>
  802216:	83 c4 18             	add    $0x18,%esp
}
  802219:	90                   	nop
  80221a:	c9                   	leave  
  80221b:	c3                   	ret    

0080221c <sys_cgetc>:

int
sys_cgetc(void)
{
  80221c:	55                   	push   %ebp
  80221d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	6a 00                	push   $0x0
  802225:	6a 00                	push   $0x0
  802227:	6a 00                	push   $0x0
  802229:	6a 02                	push   $0x2
  80222b:	e8 96 ff ff ff       	call   8021c6 <syscall>
  802230:	83 c4 18             	add    $0x18,%esp
}
  802233:	c9                   	leave  
  802234:	c3                   	ret    

00802235 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802235:	55                   	push   %ebp
  802236:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802238:	6a 00                	push   $0x0
  80223a:	6a 00                	push   $0x0
  80223c:	6a 00                	push   $0x0
  80223e:	6a 00                	push   $0x0
  802240:	6a 00                	push   $0x0
  802242:	6a 03                	push   $0x3
  802244:	e8 7d ff ff ff       	call   8021c6 <syscall>
  802249:	83 c4 18             	add    $0x18,%esp
}
  80224c:	90                   	nop
  80224d:	c9                   	leave  
  80224e:	c3                   	ret    

0080224f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80224f:	55                   	push   %ebp
  802250:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802252:	6a 00                	push   $0x0
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	6a 00                	push   $0x0
  80225a:	6a 00                	push   $0x0
  80225c:	6a 04                	push   $0x4
  80225e:	e8 63 ff ff ff       	call   8021c6 <syscall>
  802263:	83 c4 18             	add    $0x18,%esp
}
  802266:	90                   	nop
  802267:	c9                   	leave  
  802268:	c3                   	ret    

00802269 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802269:	55                   	push   %ebp
  80226a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80226c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226f:	8b 45 08             	mov    0x8(%ebp),%eax
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 00                	push   $0x0
  802278:	52                   	push   %edx
  802279:	50                   	push   %eax
  80227a:	6a 08                	push   $0x8
  80227c:	e8 45 ff ff ff       	call   8021c6 <syscall>
  802281:	83 c4 18             	add    $0x18,%esp
}
  802284:	c9                   	leave  
  802285:	c3                   	ret    

00802286 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
  802289:	56                   	push   %esi
  80228a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80228b:	8b 75 18             	mov    0x18(%ebp),%esi
  80228e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802291:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802294:	8b 55 0c             	mov    0xc(%ebp),%edx
  802297:	8b 45 08             	mov    0x8(%ebp),%eax
  80229a:	56                   	push   %esi
  80229b:	53                   	push   %ebx
  80229c:	51                   	push   %ecx
  80229d:	52                   	push   %edx
  80229e:	50                   	push   %eax
  80229f:	6a 09                	push   $0x9
  8022a1:	e8 20 ff ff ff       	call   8021c6 <syscall>
  8022a6:	83 c4 18             	add    $0x18,%esp
}
  8022a9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022ac:	5b                   	pop    %ebx
  8022ad:	5e                   	pop    %esi
  8022ae:	5d                   	pop    %ebp
  8022af:	c3                   	ret    

008022b0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022b0:	55                   	push   %ebp
  8022b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022b3:	6a 00                	push   $0x0
  8022b5:	6a 00                	push   $0x0
  8022b7:	6a 00                	push   $0x0
  8022b9:	6a 00                	push   $0x0
  8022bb:	ff 75 08             	pushl  0x8(%ebp)
  8022be:	6a 0a                	push   $0xa
  8022c0:	e8 01 ff ff ff       	call   8021c6 <syscall>
  8022c5:	83 c4 18             	add    $0x18,%esp
}
  8022c8:	c9                   	leave  
  8022c9:	c3                   	ret    

008022ca <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022ca:	55                   	push   %ebp
  8022cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022cd:	6a 00                	push   $0x0
  8022cf:	6a 00                	push   $0x0
  8022d1:	6a 00                	push   $0x0
  8022d3:	ff 75 0c             	pushl  0xc(%ebp)
  8022d6:	ff 75 08             	pushl  0x8(%ebp)
  8022d9:	6a 0b                	push   $0xb
  8022db:	e8 e6 fe ff ff       	call   8021c6 <syscall>
  8022e0:	83 c4 18             	add    $0x18,%esp
}
  8022e3:	c9                   	leave  
  8022e4:	c3                   	ret    

008022e5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8022e5:	55                   	push   %ebp
  8022e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8022e8:	6a 00                	push   $0x0
  8022ea:	6a 00                	push   $0x0
  8022ec:	6a 00                	push   $0x0
  8022ee:	6a 00                	push   $0x0
  8022f0:	6a 00                	push   $0x0
  8022f2:	6a 0c                	push   $0xc
  8022f4:	e8 cd fe ff ff       	call   8021c6 <syscall>
  8022f9:	83 c4 18             	add    $0x18,%esp
}
  8022fc:	c9                   	leave  
  8022fd:	c3                   	ret    

008022fe <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8022fe:	55                   	push   %ebp
  8022ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802301:	6a 00                	push   $0x0
  802303:	6a 00                	push   $0x0
  802305:	6a 00                	push   $0x0
  802307:	6a 00                	push   $0x0
  802309:	6a 00                	push   $0x0
  80230b:	6a 0d                	push   $0xd
  80230d:	e8 b4 fe ff ff       	call   8021c6 <syscall>
  802312:	83 c4 18             	add    $0x18,%esp
}
  802315:	c9                   	leave  
  802316:	c3                   	ret    

00802317 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802317:	55                   	push   %ebp
  802318:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80231a:	6a 00                	push   $0x0
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	6a 00                	push   $0x0
  802322:	6a 00                	push   $0x0
  802324:	6a 0e                	push   $0xe
  802326:	e8 9b fe ff ff       	call   8021c6 <syscall>
  80232b:	83 c4 18             	add    $0x18,%esp
}
  80232e:	c9                   	leave  
  80232f:	c3                   	ret    

00802330 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802330:	55                   	push   %ebp
  802331:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802333:	6a 00                	push   $0x0
  802335:	6a 00                	push   $0x0
  802337:	6a 00                	push   $0x0
  802339:	6a 00                	push   $0x0
  80233b:	6a 00                	push   $0x0
  80233d:	6a 0f                	push   $0xf
  80233f:	e8 82 fe ff ff       	call   8021c6 <syscall>
  802344:	83 c4 18             	add    $0x18,%esp
}
  802347:	c9                   	leave  
  802348:	c3                   	ret    

00802349 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802349:	55                   	push   %ebp
  80234a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80234c:	6a 00                	push   $0x0
  80234e:	6a 00                	push   $0x0
  802350:	6a 00                	push   $0x0
  802352:	6a 00                	push   $0x0
  802354:	ff 75 08             	pushl  0x8(%ebp)
  802357:	6a 10                	push   $0x10
  802359:	e8 68 fe ff ff       	call   8021c6 <syscall>
  80235e:	83 c4 18             	add    $0x18,%esp
}
  802361:	c9                   	leave  
  802362:	c3                   	ret    

00802363 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802363:	55                   	push   %ebp
  802364:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802366:	6a 00                	push   $0x0
  802368:	6a 00                	push   $0x0
  80236a:	6a 00                	push   $0x0
  80236c:	6a 00                	push   $0x0
  80236e:	6a 00                	push   $0x0
  802370:	6a 11                	push   $0x11
  802372:	e8 4f fe ff ff       	call   8021c6 <syscall>
  802377:	83 c4 18             	add    $0x18,%esp
}
  80237a:	90                   	nop
  80237b:	c9                   	leave  
  80237c:	c3                   	ret    

0080237d <sys_cputc>:

void
sys_cputc(const char c)
{
  80237d:	55                   	push   %ebp
  80237e:	89 e5                	mov    %esp,%ebp
  802380:	83 ec 04             	sub    $0x4,%esp
  802383:	8b 45 08             	mov    0x8(%ebp),%eax
  802386:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802389:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80238d:	6a 00                	push   $0x0
  80238f:	6a 00                	push   $0x0
  802391:	6a 00                	push   $0x0
  802393:	6a 00                	push   $0x0
  802395:	50                   	push   %eax
  802396:	6a 01                	push   $0x1
  802398:	e8 29 fe ff ff       	call   8021c6 <syscall>
  80239d:	83 c4 18             	add    $0x18,%esp
}
  8023a0:	90                   	nop
  8023a1:	c9                   	leave  
  8023a2:	c3                   	ret    

008023a3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023a3:	55                   	push   %ebp
  8023a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 00                	push   $0x0
  8023aa:	6a 00                	push   $0x0
  8023ac:	6a 00                	push   $0x0
  8023ae:	6a 00                	push   $0x0
  8023b0:	6a 14                	push   $0x14
  8023b2:	e8 0f fe ff ff       	call   8021c6 <syscall>
  8023b7:	83 c4 18             	add    $0x18,%esp
}
  8023ba:	90                   	nop
  8023bb:	c9                   	leave  
  8023bc:	c3                   	ret    

008023bd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023bd:	55                   	push   %ebp
  8023be:	89 e5                	mov    %esp,%ebp
  8023c0:	83 ec 04             	sub    $0x4,%esp
  8023c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8023c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023c9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023cc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d3:	6a 00                	push   $0x0
  8023d5:	51                   	push   %ecx
  8023d6:	52                   	push   %edx
  8023d7:	ff 75 0c             	pushl  0xc(%ebp)
  8023da:	50                   	push   %eax
  8023db:	6a 15                	push   $0x15
  8023dd:	e8 e4 fd ff ff       	call   8021c6 <syscall>
  8023e2:	83 c4 18             	add    $0x18,%esp
}
  8023e5:	c9                   	leave  
  8023e6:	c3                   	ret    

008023e7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8023e7:	55                   	push   %ebp
  8023e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8023ea:	8b 55 10             	mov    0x10(%ebp),%edx
  8023ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f0:	6a 00                	push   $0x0
  8023f2:	6a 00                	push   $0x0
  8023f4:	52                   	push   %edx
  8023f5:	50                   	push   %eax
  8023f6:	ff 75 08             	pushl  0x8(%ebp)
  8023f9:	6a 16                	push   $0x16
  8023fb:	e8 c6 fd ff ff       	call   8021c6 <syscall>
  802400:	83 c4 18             	add    $0x18,%esp
}
  802403:	c9                   	leave  
  802404:	c3                   	ret    

00802405 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802405:	55                   	push   %ebp
  802406:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802408:	8b 55 0c             	mov    0xc(%ebp),%edx
  80240b:	8b 45 08             	mov    0x8(%ebp),%eax
  80240e:	6a 00                	push   $0x0
  802410:	6a 00                	push   $0x0
  802412:	6a 00                	push   $0x0
  802414:	52                   	push   %edx
  802415:	50                   	push   %eax
  802416:	6a 17                	push   $0x17
  802418:	e8 a9 fd ff ff       	call   8021c6 <syscall>
  80241d:	83 c4 18             	add    $0x18,%esp
}
  802420:	c9                   	leave  
  802421:	c3                   	ret    

00802422 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802422:	55                   	push   %ebp
  802423:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802425:	8b 55 0c             	mov    0xc(%ebp),%edx
  802428:	8b 45 08             	mov    0x8(%ebp),%eax
  80242b:	6a 00                	push   $0x0
  80242d:	6a 00                	push   $0x0
  80242f:	6a 00                	push   $0x0
  802431:	52                   	push   %edx
  802432:	50                   	push   %eax
  802433:	6a 18                	push   $0x18
  802435:	e8 8c fd ff ff       	call   8021c6 <syscall>
  80243a:	83 c4 18             	add    $0x18,%esp
}
  80243d:	c9                   	leave  
  80243e:	c3                   	ret    

0080243f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80243f:	55                   	push   %ebp
  802440:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	6a 00                	push   $0x0
  802447:	ff 75 14             	pushl  0x14(%ebp)
  80244a:	ff 75 10             	pushl  0x10(%ebp)
  80244d:	ff 75 0c             	pushl  0xc(%ebp)
  802450:	50                   	push   %eax
  802451:	6a 19                	push   $0x19
  802453:	e8 6e fd ff ff       	call   8021c6 <syscall>
  802458:	83 c4 18             	add    $0x18,%esp
}
  80245b:	c9                   	leave  
  80245c:	c3                   	ret    

0080245d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80245d:	55                   	push   %ebp
  80245e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802460:	8b 45 08             	mov    0x8(%ebp),%eax
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 00                	push   $0x0
  802469:	6a 00                	push   $0x0
  80246b:	50                   	push   %eax
  80246c:	6a 1a                	push   $0x1a
  80246e:	e8 53 fd ff ff       	call   8021c6 <syscall>
  802473:	83 c4 18             	add    $0x18,%esp
}
  802476:	90                   	nop
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80247c:	8b 45 08             	mov    0x8(%ebp),%eax
  80247f:	6a 00                	push   $0x0
  802481:	6a 00                	push   $0x0
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	50                   	push   %eax
  802488:	6a 1b                	push   $0x1b
  80248a:	e8 37 fd ff ff       	call   8021c6 <syscall>
  80248f:	83 c4 18             	add    $0x18,%esp
}
  802492:	c9                   	leave  
  802493:	c3                   	ret    

00802494 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802494:	55                   	push   %ebp
  802495:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	6a 00                	push   $0x0
  8024a1:	6a 05                	push   $0x5
  8024a3:	e8 1e fd ff ff       	call   8021c6 <syscall>
  8024a8:	83 c4 18             	add    $0x18,%esp
}
  8024ab:	c9                   	leave  
  8024ac:	c3                   	ret    

008024ad <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024ad:	55                   	push   %ebp
  8024ae:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 00                	push   $0x0
  8024b8:	6a 00                	push   $0x0
  8024ba:	6a 06                	push   $0x6
  8024bc:	e8 05 fd ff ff       	call   8021c6 <syscall>
  8024c1:	83 c4 18             	add    $0x18,%esp
}
  8024c4:	c9                   	leave  
  8024c5:	c3                   	ret    

008024c6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024c6:	55                   	push   %ebp
  8024c7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 00                	push   $0x0
  8024d1:	6a 00                	push   $0x0
  8024d3:	6a 07                	push   $0x7
  8024d5:	e8 ec fc ff ff       	call   8021c6 <syscall>
  8024da:	83 c4 18             	add    $0x18,%esp
}
  8024dd:	c9                   	leave  
  8024de:	c3                   	ret    

008024df <sys_exit_env>:


void sys_exit_env(void)
{
  8024df:	55                   	push   %ebp
  8024e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 1c                	push   $0x1c
  8024ee:	e8 d3 fc ff ff       	call   8021c6 <syscall>
  8024f3:	83 c4 18             	add    $0x18,%esp
}
  8024f6:	90                   	nop
  8024f7:	c9                   	leave  
  8024f8:	c3                   	ret    

008024f9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8024f9:	55                   	push   %ebp
  8024fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	ff 75 10             	pushl  0x10(%ebp)
  802503:	ff 75 0c             	pushl  0xc(%ebp)
  802506:	ff 75 08             	pushl  0x8(%ebp)
  802509:	6a 13                	push   $0x13
  80250b:	e8 b6 fc ff ff       	call   8021c6 <syscall>
  802510:	83 c4 18             	add    $0x18,%esp
	return ;
  802513:	90                   	nop
}
  802514:	c9                   	leave  
  802515:	c3                   	ret    

00802516 <sys_rcr2>:
uint32 sys_rcr2()
{
  802516:	55                   	push   %ebp
  802517:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802519:	6a 00                	push   $0x0
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	6a 00                	push   $0x0
  802521:	6a 00                	push   $0x0
  802523:	6a 1e                	push   $0x1e
  802525:	e8 9c fc ff ff       	call   8021c6 <syscall>
  80252a:	83 c4 18             	add    $0x18,%esp
}
  80252d:	c9                   	leave  
  80252e:	c3                   	ret    

0080252f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80252f:	55                   	push   %ebp
  802530:	89 e5                	mov    %esp,%ebp
  802532:	83 ec 04             	sub    $0x4,%esp
  802535:	8b 45 08             	mov    0x8(%ebp),%eax
  802538:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80253b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	50                   	push   %eax
  802548:	6a 1f                	push   $0x1f
  80254a:	e8 77 fc ff ff       	call   8021c6 <syscall>
  80254f:	83 c4 18             	add    $0x18,%esp
	return ;
  802552:	90                   	nop
}
  802553:	c9                   	leave  
  802554:	c3                   	ret    

00802555 <rsttst>:
void rsttst()
{
  802555:	55                   	push   %ebp
  802556:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 21                	push   $0x21
  802564:	e8 5d fc ff ff       	call   8021c6 <syscall>
  802569:	83 c4 18             	add    $0x18,%esp
	return ;
  80256c:	90                   	nop
}
  80256d:	c9                   	leave  
  80256e:	c3                   	ret    

0080256f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80256f:	55                   	push   %ebp
  802570:	89 e5                	mov    %esp,%ebp
  802572:	83 ec 04             	sub    $0x4,%esp
  802575:	8b 45 14             	mov    0x14(%ebp),%eax
  802578:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80257b:	8b 55 18             	mov    0x18(%ebp),%edx
  80257e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802582:	52                   	push   %edx
  802583:	50                   	push   %eax
  802584:	ff 75 10             	pushl  0x10(%ebp)
  802587:	ff 75 0c             	pushl  0xc(%ebp)
  80258a:	ff 75 08             	pushl  0x8(%ebp)
  80258d:	6a 20                	push   $0x20
  80258f:	e8 32 fc ff ff       	call   8021c6 <syscall>
  802594:	83 c4 18             	add    $0x18,%esp
	return ;
  802597:	90                   	nop
}
  802598:	c9                   	leave  
  802599:	c3                   	ret    

0080259a <chktst>:
void chktst(uint32 n)
{
  80259a:	55                   	push   %ebp
  80259b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80259d:	6a 00                	push   $0x0
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	6a 00                	push   $0x0
  8025a5:	ff 75 08             	pushl  0x8(%ebp)
  8025a8:	6a 22                	push   $0x22
  8025aa:	e8 17 fc ff ff       	call   8021c6 <syscall>
  8025af:	83 c4 18             	add    $0x18,%esp
	return ;
  8025b2:	90                   	nop
}
  8025b3:	c9                   	leave  
  8025b4:	c3                   	ret    

008025b5 <inctst>:

void inctst()
{
  8025b5:	55                   	push   %ebp
  8025b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025b8:	6a 00                	push   $0x0
  8025ba:	6a 00                	push   $0x0
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 23                	push   $0x23
  8025c4:	e8 fd fb ff ff       	call   8021c6 <syscall>
  8025c9:	83 c4 18             	add    $0x18,%esp
	return ;
  8025cc:	90                   	nop
}
  8025cd:	c9                   	leave  
  8025ce:	c3                   	ret    

008025cf <gettst>:
uint32 gettst()
{
  8025cf:	55                   	push   %ebp
  8025d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025d2:	6a 00                	push   $0x0
  8025d4:	6a 00                	push   $0x0
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 24                	push   $0x24
  8025de:	e8 e3 fb ff ff       	call   8021c6 <syscall>
  8025e3:	83 c4 18             	add    $0x18,%esp
}
  8025e6:	c9                   	leave  
  8025e7:	c3                   	ret    

008025e8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8025e8:	55                   	push   %ebp
  8025e9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8025eb:	6a 00                	push   $0x0
  8025ed:	6a 00                	push   $0x0
  8025ef:	6a 00                	push   $0x0
  8025f1:	6a 00                	push   $0x0
  8025f3:	6a 00                	push   $0x0
  8025f5:	6a 25                	push   $0x25
  8025f7:	e8 ca fb ff ff       	call   8021c6 <syscall>
  8025fc:	83 c4 18             	add    $0x18,%esp
  8025ff:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802604:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802609:	c9                   	leave  
  80260a:	c3                   	ret    

0080260b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80260b:	55                   	push   %ebp
  80260c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80260e:	8b 45 08             	mov    0x8(%ebp),%eax
  802611:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802616:	6a 00                	push   $0x0
  802618:	6a 00                	push   $0x0
  80261a:	6a 00                	push   $0x0
  80261c:	6a 00                	push   $0x0
  80261e:	ff 75 08             	pushl  0x8(%ebp)
  802621:	6a 26                	push   $0x26
  802623:	e8 9e fb ff ff       	call   8021c6 <syscall>
  802628:	83 c4 18             	add    $0x18,%esp
	return ;
  80262b:	90                   	nop
}
  80262c:	c9                   	leave  
  80262d:	c3                   	ret    

0080262e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80262e:	55                   	push   %ebp
  80262f:	89 e5                	mov    %esp,%ebp
  802631:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802632:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802635:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802638:	8b 55 0c             	mov    0xc(%ebp),%edx
  80263b:	8b 45 08             	mov    0x8(%ebp),%eax
  80263e:	6a 00                	push   $0x0
  802640:	53                   	push   %ebx
  802641:	51                   	push   %ecx
  802642:	52                   	push   %edx
  802643:	50                   	push   %eax
  802644:	6a 27                	push   $0x27
  802646:	e8 7b fb ff ff       	call   8021c6 <syscall>
  80264b:	83 c4 18             	add    $0x18,%esp
}
  80264e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802651:	c9                   	leave  
  802652:	c3                   	ret    

00802653 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802653:	55                   	push   %ebp
  802654:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802656:	8b 55 0c             	mov    0xc(%ebp),%edx
  802659:	8b 45 08             	mov    0x8(%ebp),%eax
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	52                   	push   %edx
  802663:	50                   	push   %eax
  802664:	6a 28                	push   $0x28
  802666:	e8 5b fb ff ff       	call   8021c6 <syscall>
  80266b:	83 c4 18             	add    $0x18,%esp
}
  80266e:	c9                   	leave  
  80266f:	c3                   	ret    

00802670 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802670:	55                   	push   %ebp
  802671:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802673:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802676:	8b 55 0c             	mov    0xc(%ebp),%edx
  802679:	8b 45 08             	mov    0x8(%ebp),%eax
  80267c:	6a 00                	push   $0x0
  80267e:	51                   	push   %ecx
  80267f:	ff 75 10             	pushl  0x10(%ebp)
  802682:	52                   	push   %edx
  802683:	50                   	push   %eax
  802684:	6a 29                	push   $0x29
  802686:	e8 3b fb ff ff       	call   8021c6 <syscall>
  80268b:	83 c4 18             	add    $0x18,%esp
}
  80268e:	c9                   	leave  
  80268f:	c3                   	ret    

00802690 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802690:	55                   	push   %ebp
  802691:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802693:	6a 00                	push   $0x0
  802695:	6a 00                	push   $0x0
  802697:	ff 75 10             	pushl  0x10(%ebp)
  80269a:	ff 75 0c             	pushl  0xc(%ebp)
  80269d:	ff 75 08             	pushl  0x8(%ebp)
  8026a0:	6a 12                	push   $0x12
  8026a2:	e8 1f fb ff ff       	call   8021c6 <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8026aa:	90                   	nop
}
  8026ab:	c9                   	leave  
  8026ac:	c3                   	ret    

008026ad <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026ad:	55                   	push   %ebp
  8026ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	6a 00                	push   $0x0
  8026bc:	52                   	push   %edx
  8026bd:	50                   	push   %eax
  8026be:	6a 2a                	push   $0x2a
  8026c0:	e8 01 fb ff ff       	call   8021c6 <syscall>
  8026c5:	83 c4 18             	add    $0x18,%esp
	return;
  8026c8:	90                   	nop
}
  8026c9:	c9                   	leave  
  8026ca:	c3                   	ret    

008026cb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026cb:	55                   	push   %ebp
  8026cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 2b                	push   $0x2b
  8026da:	e8 e7 fa ff ff       	call   8021c6 <syscall>
  8026df:	83 c4 18             	add    $0x18,%esp
}
  8026e2:	c9                   	leave  
  8026e3:	c3                   	ret    

008026e4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8026e4:	55                   	push   %ebp
  8026e5:	89 e5                	mov    %esp,%ebp
  8026e7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8026ea:	83 ec 04             	sub    $0x4,%esp
  8026ed:	68 58 3a 80 00       	push   $0x803a58
  8026f2:	68 0a 01 00 00       	push   $0x10a
  8026f7:	68 68 3a 80 00       	push   $0x803a68
  8026fc:	e8 39 e1 ff ff       	call   80083a <_panic>

00802701 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802701:	55                   	push   %ebp
  802702:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	6a 00                	push   $0x0
  80270a:	ff 75 0c             	pushl  0xc(%ebp)
  80270d:	ff 75 08             	pushl  0x8(%ebp)
  802710:	6a 33                	push   $0x33
  802712:	e8 af fa ff ff       	call   8021c6 <syscall>
  802717:	83 c4 18             	add    $0x18,%esp
	return;
  80271a:	90                   	nop
}
  80271b:	c9                   	leave  
  80271c:	c3                   	ret    

0080271d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802720:	6a 00                	push   $0x0
  802722:	6a 00                	push   $0x0
  802724:	6a 00                	push   $0x0
  802726:	ff 75 0c             	pushl  0xc(%ebp)
  802729:	ff 75 08             	pushl  0x8(%ebp)
  80272c:	6a 34                	push   $0x34
  80272e:	e8 93 fa ff ff       	call   8021c6 <syscall>
  802733:	83 c4 18             	add    $0x18,%esp
	return ;
  802736:	90                   	nop
}
  802737:	c9                   	leave  
  802738:	c3                   	ret    

00802739 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802739:	55                   	push   %ebp
  80273a:	89 e5                	mov    %esp,%ebp
  80273c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80273f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802746:	eb 36                	jmp    80277e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802748:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80274b:	c1 e0 04             	shl    $0x4,%eax
  80274e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802753:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802759:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80275c:	c1 e0 04             	shl    $0x4,%eax
  80275f:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802764:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80276a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80276d:	c1 e0 04             	shl    $0x4,%eax
  802770:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802775:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80277b:	ff 45 fc             	incl   -0x4(%ebp)
  80277e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802782:	7e c4                	jle    802748 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802784:	90                   	nop
  802785:	c9                   	leave  
  802786:	c3                   	ret    

00802787 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802787:	55                   	push   %ebp
  802788:	89 e5                	mov    %esp,%ebp
  80278a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80278d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802794:	eb 24                	jmp    8027ba <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802796:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802799:	c1 e0 04             	shl    $0x4,%eax
  80279c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027a1:	8b 00                	mov    (%eax),%eax
  8027a3:	83 ec 04             	sub    $0x4,%esp
  8027a6:	50                   	push   %eax
  8027a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8027aa:	68 78 3a 80 00       	push   $0x803a78
  8027af:	e8 54 e3 ff ff       	call   800b08 <cprintf>
  8027b4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027b7:	ff 45 f4             	incl   -0xc(%ebp)
  8027ba:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027be:	7e d6                	jle    802796 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027c0:	90                   	nop
  8027c1:	c9                   	leave  
  8027c2:	c3                   	ret    

008027c3 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8027c3:	55                   	push   %ebp
  8027c4:	89 e5                	mov    %esp,%ebp
  8027c6:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8027c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027cc:	83 e8 0a             	sub    $0xa,%eax
  8027cf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8027d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8027d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027db:	8a 00                	mov    (%eax),%al
  8027dd:	0f b6 c0             	movzbl %al,%eax
  8027e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8027e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e6:	ba 01 00 00 00       	mov    $0x1,%edx
  8027eb:	88 c1                	mov    %al,%cl
  8027ed:	d3 e2                	shl    %cl,%edx
  8027ef:	89 d0                	mov    %edx,%eax

}
  8027f1:	c9                   	leave  
  8027f2:	c3                   	ret    

008027f3 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8027f3:	55                   	push   %ebp
  8027f4:	89 e5                	mov    %esp,%ebp
  8027f6:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8027f9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8027fd:	75 0a                	jne    802809 <alloc_block+0x16>
  8027ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802804:	e9 9e 04 00 00       	jmp    802ca7 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802809:	8b 45 08             	mov    0x8(%ebp),%eax
  80280c:	83 c0 0a             	add    $0xa,%eax
  80280f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802812:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802819:	eb 1e                	jmp    802839 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80281b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80281e:	ba 01 00 00 00       	mov    $0x1,%edx
  802823:	88 c1                	mov    %al,%cl
  802825:	d3 e2                	shl    %cl,%edx
  802827:	89 d0                	mov    %edx,%eax
  802829:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80282c:	72 08                	jb     802836 <alloc_block+0x43>
			level=i;
  80282e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802831:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802834:	eb 09                	jmp    80283f <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802836:	ff 45 f0             	incl   -0x10(%ebp)
  802839:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80283d:	7e dc                	jle    80281b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80283f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802846:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802849:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80284c:	eb 23                	jmp    802871 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80284e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802851:	c1 e0 04             	shl    $0x4,%eax
  802854:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802859:	8b 00                	mov    (%eax),%eax
  80285b:	85 c0                	test   %eax,%eax
  80285d:	74 0f                	je     80286e <alloc_block+0x7b>
			found = 1;
  80285f:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802866:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802869:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80286c:	eb 09                	jmp    802877 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80286e:	ff 45 e4             	incl   -0x1c(%ebp)
  802871:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802875:	7e d7                	jle    80284e <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802877:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80287b:	0f 85 4e 03 00 00    	jne    802bcf <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802881:	e8 f7 f2 ff ff       	call   801b7d <create_buddy_space>
  802886:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802889:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80288d:	75 0a                	jne    802899 <alloc_block+0xa6>
  80288f:	b8 00 00 00 00       	mov    $0x0,%eax
  802894:	e9 0e 04 00 00       	jmp    802ca7 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802899:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80289c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80289f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028a2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028a5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028a8:	05 00 08 00 00       	add    $0x800,%eax
  8028ad:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8028b0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028b3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8028b6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028b9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8028bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028c0:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8028c3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028c6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8028ca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028cd:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8028d0:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8028d4:	75 14                	jne    8028ea <alloc_block+0xf7>
  8028d6:	83 ec 04             	sub    $0x4,%esp
  8028d9:	68 88 3a 80 00       	push   $0x803a88
  8028de:	6a 5a                	push   $0x5a
  8028e0:	68 ab 3a 80 00       	push   $0x803aab
  8028e5:	e8 50 df ff ff       	call   80083a <_panic>
  8028ea:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8028f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028f3:	89 50 02             	mov    %edx,0x2(%eax)
  8028f6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028f9:	8b 40 02             	mov    0x2(%eax),%eax
  8028fc:	85 c0                	test   %eax,%eax
  8028fe:	74 0d                	je     80290d <alloc_block+0x11a>
  802900:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802905:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802908:	89 50 06             	mov    %edx,0x6(%eax)
  80290b:	eb 08                	jmp    802915 <alloc_block+0x122>
  80290d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802910:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802915:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802918:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80291d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802920:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802927:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80292c:	40                   	inc    %eax
  80292d:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802932:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802936:	75 14                	jne    80294c <alloc_block+0x159>
  802938:	83 ec 04             	sub    $0x4,%esp
  80293b:	68 88 3a 80 00       	push   $0x803a88
  802940:	6a 5b                	push   $0x5b
  802942:	68 ab 3a 80 00       	push   $0x803aab
  802947:	e8 ee de ff ff       	call   80083a <_panic>
  80294c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802952:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802955:	89 50 02             	mov    %edx,0x2(%eax)
  802958:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80295b:	8b 40 02             	mov    0x2(%eax),%eax
  80295e:	85 c0                	test   %eax,%eax
  802960:	74 0d                	je     80296f <alloc_block+0x17c>
  802962:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802967:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80296a:	89 50 06             	mov    %edx,0x6(%eax)
  80296d:	eb 08                	jmp    802977 <alloc_block+0x184>
  80296f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802972:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802977:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80297a:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80297f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802982:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802989:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80298e:	40                   	inc    %eax
  80298f:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802994:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80299b:	e9 2f 02 00 00       	jmp    802bcf <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8029a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029a3:	c1 e0 04             	shl    $0x4,%eax
  8029a6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029ab:	8b 00                	mov    (%eax),%eax
  8029ad:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8029b0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8029b4:	75 14                	jne    8029ca <alloc_block+0x1d7>
  8029b6:	83 ec 04             	sub    $0x4,%esp
  8029b9:	68 c3 3a 80 00       	push   $0x803ac3
  8029be:	6a 62                	push   $0x62
  8029c0:	68 ab 3a 80 00       	push   $0x803aab
  8029c5:	e8 70 de ff ff       	call   80083a <_panic>
  8029ca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029cd:	8b 40 02             	mov    0x2(%eax),%eax
  8029d0:	85 c0                	test   %eax,%eax
  8029d2:	74 11                	je     8029e5 <alloc_block+0x1f2>
  8029d4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029d7:	8b 40 02             	mov    0x2(%eax),%eax
  8029da:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8029dd:	8b 52 06             	mov    0x6(%edx),%edx
  8029e0:	89 50 06             	mov    %edx,0x6(%eax)
  8029e3:	eb 14                	jmp    8029f9 <alloc_block+0x206>
  8029e5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029e8:	8b 40 06             	mov    0x6(%eax),%eax
  8029eb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8029ee:	c1 e2 04             	shl    $0x4,%edx
  8029f1:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8029f7:	89 02                	mov    %eax,(%edx)
  8029f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029fc:	8b 40 06             	mov    0x6(%eax),%eax
  8029ff:	85 c0                	test   %eax,%eax
  802a01:	74 11                	je     802a14 <alloc_block+0x221>
  802a03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a06:	8b 40 06             	mov    0x6(%eax),%eax
  802a09:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a0c:	8b 52 02             	mov    0x2(%edx),%edx
  802a0f:	89 50 02             	mov    %edx,0x2(%eax)
  802a12:	eb 14                	jmp    802a28 <alloc_block+0x235>
  802a14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a17:	8b 40 02             	mov    0x2(%eax),%eax
  802a1a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a1d:	c1 e2 04             	shl    $0x4,%edx
  802a20:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802a26:	89 02                	mov    %eax,(%edx)
  802a28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a2b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a3f:	c1 e0 04             	shl    $0x4,%eax
  802a42:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a47:	8b 00                	mov    (%eax),%eax
  802a49:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a4f:	c1 e0 04             	shl    $0x4,%eax
  802a52:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a57:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802a59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a5c:	48                   	dec    %eax
  802a5d:	ba 01 00 00 00       	mov    $0x1,%edx
  802a62:	88 c1                	mov    %al,%cl
  802a64:	d3 e2                	shl    %cl,%edx
  802a66:	89 d0                	mov    %edx,%eax
  802a68:	89 c2                	mov    %eax,%edx
  802a6a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a6d:	31 d0                	xor    %edx,%eax
  802a6f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802a72:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a75:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802a78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a7b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a7e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a81:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802a83:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a86:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802a8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a8d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802a91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a94:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802a9c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802aa0:	75 14                	jne    802ab6 <alloc_block+0x2c3>
  802aa2:	83 ec 04             	sub    $0x4,%esp
  802aa5:	68 88 3a 80 00       	push   $0x803a88
  802aaa:	6a 69                	push   $0x69
  802aac:	68 ab 3a 80 00       	push   $0x803aab
  802ab1:	e8 84 dd ff ff       	call   80083a <_panic>
  802ab6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ab9:	48                   	dec    %eax
  802aba:	c1 e0 04             	shl    $0x4,%eax
  802abd:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ac2:	8b 10                	mov    (%eax),%edx
  802ac4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ac7:	89 50 02             	mov    %edx,0x2(%eax)
  802aca:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802acd:	8b 40 02             	mov    0x2(%eax),%eax
  802ad0:	85 c0                	test   %eax,%eax
  802ad2:	74 16                	je     802aea <alloc_block+0x2f7>
  802ad4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ad7:	48                   	dec    %eax
  802ad8:	c1 e0 04             	shl    $0x4,%eax
  802adb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ae0:	8b 00                	mov    (%eax),%eax
  802ae2:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802ae5:	89 50 06             	mov    %edx,0x6(%eax)
  802ae8:	eb 12                	jmp    802afc <alloc_block+0x309>
  802aea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aed:	48                   	dec    %eax
  802aee:	c1 e0 04             	shl    $0x4,%eax
  802af1:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802af7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802afa:	89 02                	mov    %eax,(%edx)
  802afc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aff:	48                   	dec    %eax
  802b00:	c1 e0 04             	shl    $0x4,%eax
  802b03:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b09:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b0c:	89 02                	mov    %eax,(%edx)
  802b0e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b11:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1b:	48                   	dec    %eax
  802b1c:	89 c2                	mov    %eax,%edx
  802b1e:	c1 e2 04             	shl    $0x4,%edx
  802b21:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802b27:	8b 12                	mov    (%edx),%edx
  802b29:	42                   	inc    %edx
  802b2a:	c1 e0 04             	shl    $0x4,%eax
  802b2d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b32:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b34:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b38:	75 14                	jne    802b4e <alloc_block+0x35b>
  802b3a:	83 ec 04             	sub    $0x4,%esp
  802b3d:	68 88 3a 80 00       	push   $0x803a88
  802b42:	6a 6a                	push   $0x6a
  802b44:	68 ab 3a 80 00       	push   $0x803aab
  802b49:	e8 ec dc ff ff       	call   80083a <_panic>
  802b4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b51:	48                   	dec    %eax
  802b52:	c1 e0 04             	shl    $0x4,%eax
  802b55:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b5a:	8b 10                	mov    (%eax),%edx
  802b5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5f:	89 50 02             	mov    %edx,0x2(%eax)
  802b62:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b65:	8b 40 02             	mov    0x2(%eax),%eax
  802b68:	85 c0                	test   %eax,%eax
  802b6a:	74 16                	je     802b82 <alloc_block+0x38f>
  802b6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6f:	48                   	dec    %eax
  802b70:	c1 e0 04             	shl    $0x4,%eax
  802b73:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b78:	8b 00                	mov    (%eax),%eax
  802b7a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b7d:	89 50 06             	mov    %edx,0x6(%eax)
  802b80:	eb 12                	jmp    802b94 <alloc_block+0x3a1>
  802b82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b85:	48                   	dec    %eax
  802b86:	c1 e0 04             	shl    $0x4,%eax
  802b89:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b92:	89 02                	mov    %eax,(%edx)
  802b94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b97:	48                   	dec    %eax
  802b98:	c1 e0 04             	shl    $0x4,%eax
  802b9b:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802ba1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba4:	89 02                	mov    %eax,(%edx)
  802ba6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb3:	48                   	dec    %eax
  802bb4:	89 c2                	mov    %eax,%edx
  802bb6:	c1 e2 04             	shl    $0x4,%edx
  802bb9:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802bbf:	8b 12                	mov    (%edx),%edx
  802bc1:	42                   	inc    %edx
  802bc2:	c1 e0 04             	shl    $0x4,%eax
  802bc5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bca:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802bcc:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802bcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bd5:	0f 87 c5 fd ff ff    	ja     8029a0 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802bdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bde:	c1 e0 04             	shl    $0x4,%eax
  802be1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802be6:	8b 00                	mov    (%eax),%eax
  802be8:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802beb:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802bef:	75 14                	jne    802c05 <alloc_block+0x412>
  802bf1:	83 ec 04             	sub    $0x4,%esp
  802bf4:	68 c3 3a 80 00       	push   $0x803ac3
  802bf9:	6a 6e                	push   $0x6e
  802bfb:	68 ab 3a 80 00       	push   $0x803aab
  802c00:	e8 35 dc ff ff       	call   80083a <_panic>
  802c05:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c08:	8b 40 02             	mov    0x2(%eax),%eax
  802c0b:	85 c0                	test   %eax,%eax
  802c0d:	74 11                	je     802c20 <alloc_block+0x42d>
  802c0f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c12:	8b 40 02             	mov    0x2(%eax),%eax
  802c15:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c18:	8b 52 06             	mov    0x6(%edx),%edx
  802c1b:	89 50 06             	mov    %edx,0x6(%eax)
  802c1e:	eb 14                	jmp    802c34 <alloc_block+0x441>
  802c20:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c23:	8b 40 06             	mov    0x6(%eax),%eax
  802c26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c29:	c1 e2 04             	shl    $0x4,%edx
  802c2c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c32:	89 02                	mov    %eax,(%edx)
  802c34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c37:	8b 40 06             	mov    0x6(%eax),%eax
  802c3a:	85 c0                	test   %eax,%eax
  802c3c:	74 11                	je     802c4f <alloc_block+0x45c>
  802c3e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c41:	8b 40 06             	mov    0x6(%eax),%eax
  802c44:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c47:	8b 52 02             	mov    0x2(%edx),%edx
  802c4a:	89 50 02             	mov    %edx,0x2(%eax)
  802c4d:	eb 14                	jmp    802c63 <alloc_block+0x470>
  802c4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c52:	8b 40 02             	mov    0x2(%eax),%eax
  802c55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c58:	c1 e2 04             	shl    $0x4,%edx
  802c5b:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802c61:	89 02                	mov    %eax,(%edx)
  802c63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c66:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c6d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c70:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c7a:	c1 e0 04             	shl    $0x4,%eax
  802c7d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c82:	8b 00                	mov    (%eax),%eax
  802c84:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c8a:	c1 e0 04             	shl    $0x4,%eax
  802c8d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c92:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802c94:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c97:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802c9b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c9e:	83 c0 0a             	add    $0xa,%eax
  802ca1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ca4:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ca7:	c9                   	leave  
  802ca8:	c3                   	ret    

00802ca9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ca9:	55                   	push   %ebp
  802caa:	89 e5                	mov    %esp,%ebp
  802cac:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802caf:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb2:	83 e8 0a             	sub    $0xa,%eax
  802cb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802cb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802cbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cc1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802cc5:	e9 1a 01 00 00       	jmp    802de4 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802cca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ccd:	83 c0 0a             	add    $0xa,%eax
  802cd0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802cd3:	ff 75 ec             	pushl  -0x14(%ebp)
  802cd6:	e8 e8 fa ff ff       	call   8027c3 <get_block_size>
  802cdb:	83 c4 04             	add    $0x4,%esp
  802cde:	33 45 f4             	xor    -0xc(%ebp),%eax
  802ce1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802ce4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ce7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802cea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ced:	8a 40 01             	mov    0x1(%eax),%al
  802cf0:	3c 01                	cmp    $0x1,%al
  802cf2:	0f 85 f9 00 00 00    	jne    802df1 <free_block+0x148>
  802cf8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cfb:	8a 10                	mov    (%eax),%dl
  802cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d00:	8a 00                	mov    (%eax),%al
  802d02:	38 c2                	cmp    %al,%dl
  802d04:	0f 85 e7 00 00 00    	jne    802df1 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d0d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d10:	73 06                	jae    802d18 <free_block+0x6f>
  802d12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d15:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d18:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d1c:	75 17                	jne    802d35 <free_block+0x8c>
  802d1e:	83 ec 04             	sub    $0x4,%esp
  802d21:	68 c3 3a 80 00       	push   $0x803ac3
  802d26:	68 83 00 00 00       	push   $0x83
  802d2b:	68 ab 3a 80 00       	push   $0x803aab
  802d30:	e8 05 db ff ff       	call   80083a <_panic>
  802d35:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d38:	8b 40 02             	mov    0x2(%eax),%eax
  802d3b:	85 c0                	test   %eax,%eax
  802d3d:	74 11                	je     802d50 <free_block+0xa7>
  802d3f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d42:	8b 40 02             	mov    0x2(%eax),%eax
  802d45:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d48:	8b 52 06             	mov    0x6(%edx),%edx
  802d4b:	89 50 06             	mov    %edx,0x6(%eax)
  802d4e:	eb 19                	jmp    802d69 <free_block+0xc0>
  802d50:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d53:	8a 00                	mov    (%eax),%al
  802d55:	0f b6 d0             	movzbl %al,%edx
  802d58:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d5b:	8b 40 06             	mov    0x6(%eax),%eax
  802d5e:	c1 e2 04             	shl    $0x4,%edx
  802d61:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d67:	89 02                	mov    %eax,(%edx)
  802d69:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d6c:	8b 40 06             	mov    0x6(%eax),%eax
  802d6f:	85 c0                	test   %eax,%eax
  802d71:	74 11                	je     802d84 <free_block+0xdb>
  802d73:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d76:	8b 40 06             	mov    0x6(%eax),%eax
  802d79:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d7c:	8b 52 02             	mov    0x2(%edx),%edx
  802d7f:	89 50 02             	mov    %edx,0x2(%eax)
  802d82:	eb 19                	jmp    802d9d <free_block+0xf4>
  802d84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d87:	8a 00                	mov    (%eax),%al
  802d89:	0f b6 d0             	movzbl %al,%edx
  802d8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d8f:	8b 40 02             	mov    0x2(%eax),%eax
  802d92:	c1 e2 04             	shl    $0x4,%edx
  802d95:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802d9b:	89 02                	mov    %eax,(%edx)
  802d9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802da7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802daa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802db1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802db4:	8a 00                	mov    (%eax),%al
  802db6:	0f b6 c0             	movzbl %al,%eax
  802db9:	89 c2                	mov    %eax,%edx
  802dbb:	c1 e2 04             	shl    $0x4,%edx
  802dbe:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802dc4:	8b 12                	mov    (%edx),%edx
  802dc6:	4a                   	dec    %edx
  802dc7:	c1 e0 04             	shl    $0x4,%eax
  802dca:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dcf:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802dd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802dd7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dda:	8a 00                	mov    (%eax),%al
  802ddc:	8d 50 01             	lea    0x1(%eax),%edx
  802ddf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802de2:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802de4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802de7:	8a 00                	mov    (%eax),%al
  802de9:	3c 0b                	cmp    $0xb,%al
  802deb:	0f 86 d9 fe ff ff    	jbe    802cca <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802df1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802df4:	8a 00                	mov    (%eax),%al
  802df6:	3c 0b                	cmp    $0xb,%al
  802df8:	76 1c                	jbe    802e16 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802dfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfd:	83 c0 0a             	add    $0xa,%eax
  802e00:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e03:	83 ec 0c             	sub    $0xc,%esp
  802e06:	ff 75 e0             	pushl  -0x20(%ebp)
  802e09:	e8 b9 ed ff ff       	call   801bc7 <delete_buddy_space>
  802e0e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e11:	e9 af 00 00 00       	jmp    802ec5 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e16:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e1a:	75 17                	jne    802e33 <free_block+0x18a>
  802e1c:	83 ec 04             	sub    $0x4,%esp
  802e1f:	68 88 3a 80 00       	push   $0x803a88
  802e24:	68 8d 00 00 00       	push   $0x8d
  802e29:	68 ab 3a 80 00       	push   $0x803aab
  802e2e:	e8 07 da ff ff       	call   80083a <_panic>
  802e33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e36:	8a 00                	mov    (%eax),%al
  802e38:	0f b6 c0             	movzbl %al,%eax
  802e3b:	c1 e0 04             	shl    $0x4,%eax
  802e3e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e43:	8b 10                	mov    (%eax),%edx
  802e45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e48:	89 50 02             	mov    %edx,0x2(%eax)
  802e4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e4e:	8b 40 02             	mov    0x2(%eax),%eax
  802e51:	85 c0                	test   %eax,%eax
  802e53:	74 1a                	je     802e6f <free_block+0x1c6>
  802e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e58:	8a 00                	mov    (%eax),%al
  802e5a:	0f b6 c0             	movzbl %al,%eax
  802e5d:	c1 e0 04             	shl    $0x4,%eax
  802e60:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e65:	8b 00                	mov    (%eax),%eax
  802e67:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e6a:	89 50 06             	mov    %edx,0x6(%eax)
  802e6d:	eb 16                	jmp    802e85 <free_block+0x1dc>
  802e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e72:	8a 00                	mov    (%eax),%al
  802e74:	0f b6 c0             	movzbl %al,%eax
  802e77:	c1 e0 04             	shl    $0x4,%eax
  802e7a:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802e80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e83:	89 02                	mov    %eax,(%edx)
  802e85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e88:	8a 00                	mov    (%eax),%al
  802e8a:	0f b6 c0             	movzbl %al,%eax
  802e8d:	c1 e0 04             	shl    $0x4,%eax
  802e90:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802e96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e99:	89 02                	mov    %eax,(%edx)
  802e9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ea5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea8:	8a 00                	mov    (%eax),%al
  802eaa:	0f b6 c0             	movzbl %al,%eax
  802ead:	89 c2                	mov    %eax,%edx
  802eaf:	c1 e2 04             	shl    $0x4,%edx
  802eb2:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802eb8:	8b 12                	mov    (%edx),%edx
  802eba:	42                   	inc    %edx
  802ebb:	c1 e0 04             	shl    $0x4,%eax
  802ebe:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ec3:	89 10                	mov    %edx,(%eax)
}
  802ec5:	90                   	nop
  802ec6:	c9                   	leave  
  802ec7:	c3                   	ret    

00802ec8 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ec8:	55                   	push   %ebp
  802ec9:	89 e5                	mov    %esp,%ebp
  802ecb:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802ece:	83 ec 04             	sub    $0x4,%esp
  802ed1:	68 e4 3a 80 00       	push   $0x803ae4
  802ed6:	68 9c 00 00 00       	push   $0x9c
  802edb:	68 ab 3a 80 00       	push   $0x803aab
  802ee0:	e8 55 d9 ff ff       	call   80083a <_panic>
  802ee5:	66 90                	xchg   %ax,%ax
  802ee7:	90                   	nop

00802ee8 <__udivdi3>:
  802ee8:	55                   	push   %ebp
  802ee9:	57                   	push   %edi
  802eea:	56                   	push   %esi
  802eeb:	53                   	push   %ebx
  802eec:	83 ec 1c             	sub    $0x1c,%esp
  802eef:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802ef3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802ef7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802efb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802eff:	89 ca                	mov    %ecx,%edx
  802f01:	89 f8                	mov    %edi,%eax
  802f03:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f07:	85 f6                	test   %esi,%esi
  802f09:	75 2d                	jne    802f38 <__udivdi3+0x50>
  802f0b:	39 cf                	cmp    %ecx,%edi
  802f0d:	77 65                	ja     802f74 <__udivdi3+0x8c>
  802f0f:	89 fd                	mov    %edi,%ebp
  802f11:	85 ff                	test   %edi,%edi
  802f13:	75 0b                	jne    802f20 <__udivdi3+0x38>
  802f15:	b8 01 00 00 00       	mov    $0x1,%eax
  802f1a:	31 d2                	xor    %edx,%edx
  802f1c:	f7 f7                	div    %edi
  802f1e:	89 c5                	mov    %eax,%ebp
  802f20:	31 d2                	xor    %edx,%edx
  802f22:	89 c8                	mov    %ecx,%eax
  802f24:	f7 f5                	div    %ebp
  802f26:	89 c1                	mov    %eax,%ecx
  802f28:	89 d8                	mov    %ebx,%eax
  802f2a:	f7 f5                	div    %ebp
  802f2c:	89 cf                	mov    %ecx,%edi
  802f2e:	89 fa                	mov    %edi,%edx
  802f30:	83 c4 1c             	add    $0x1c,%esp
  802f33:	5b                   	pop    %ebx
  802f34:	5e                   	pop    %esi
  802f35:	5f                   	pop    %edi
  802f36:	5d                   	pop    %ebp
  802f37:	c3                   	ret    
  802f38:	39 ce                	cmp    %ecx,%esi
  802f3a:	77 28                	ja     802f64 <__udivdi3+0x7c>
  802f3c:	0f bd fe             	bsr    %esi,%edi
  802f3f:	83 f7 1f             	xor    $0x1f,%edi
  802f42:	75 40                	jne    802f84 <__udivdi3+0x9c>
  802f44:	39 ce                	cmp    %ecx,%esi
  802f46:	72 0a                	jb     802f52 <__udivdi3+0x6a>
  802f48:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f4c:	0f 87 9e 00 00 00    	ja     802ff0 <__udivdi3+0x108>
  802f52:	b8 01 00 00 00       	mov    $0x1,%eax
  802f57:	89 fa                	mov    %edi,%edx
  802f59:	83 c4 1c             	add    $0x1c,%esp
  802f5c:	5b                   	pop    %ebx
  802f5d:	5e                   	pop    %esi
  802f5e:	5f                   	pop    %edi
  802f5f:	5d                   	pop    %ebp
  802f60:	c3                   	ret    
  802f61:	8d 76 00             	lea    0x0(%esi),%esi
  802f64:	31 ff                	xor    %edi,%edi
  802f66:	31 c0                	xor    %eax,%eax
  802f68:	89 fa                	mov    %edi,%edx
  802f6a:	83 c4 1c             	add    $0x1c,%esp
  802f6d:	5b                   	pop    %ebx
  802f6e:	5e                   	pop    %esi
  802f6f:	5f                   	pop    %edi
  802f70:	5d                   	pop    %ebp
  802f71:	c3                   	ret    
  802f72:	66 90                	xchg   %ax,%ax
  802f74:	89 d8                	mov    %ebx,%eax
  802f76:	f7 f7                	div    %edi
  802f78:	31 ff                	xor    %edi,%edi
  802f7a:	89 fa                	mov    %edi,%edx
  802f7c:	83 c4 1c             	add    $0x1c,%esp
  802f7f:	5b                   	pop    %ebx
  802f80:	5e                   	pop    %esi
  802f81:	5f                   	pop    %edi
  802f82:	5d                   	pop    %ebp
  802f83:	c3                   	ret    
  802f84:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f89:	89 eb                	mov    %ebp,%ebx
  802f8b:	29 fb                	sub    %edi,%ebx
  802f8d:	89 f9                	mov    %edi,%ecx
  802f8f:	d3 e6                	shl    %cl,%esi
  802f91:	89 c5                	mov    %eax,%ebp
  802f93:	88 d9                	mov    %bl,%cl
  802f95:	d3 ed                	shr    %cl,%ebp
  802f97:	89 e9                	mov    %ebp,%ecx
  802f99:	09 f1                	or     %esi,%ecx
  802f9b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802f9f:	89 f9                	mov    %edi,%ecx
  802fa1:	d3 e0                	shl    %cl,%eax
  802fa3:	89 c5                	mov    %eax,%ebp
  802fa5:	89 d6                	mov    %edx,%esi
  802fa7:	88 d9                	mov    %bl,%cl
  802fa9:	d3 ee                	shr    %cl,%esi
  802fab:	89 f9                	mov    %edi,%ecx
  802fad:	d3 e2                	shl    %cl,%edx
  802faf:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fb3:	88 d9                	mov    %bl,%cl
  802fb5:	d3 e8                	shr    %cl,%eax
  802fb7:	09 c2                	or     %eax,%edx
  802fb9:	89 d0                	mov    %edx,%eax
  802fbb:	89 f2                	mov    %esi,%edx
  802fbd:	f7 74 24 0c          	divl   0xc(%esp)
  802fc1:	89 d6                	mov    %edx,%esi
  802fc3:	89 c3                	mov    %eax,%ebx
  802fc5:	f7 e5                	mul    %ebp
  802fc7:	39 d6                	cmp    %edx,%esi
  802fc9:	72 19                	jb     802fe4 <__udivdi3+0xfc>
  802fcb:	74 0b                	je     802fd8 <__udivdi3+0xf0>
  802fcd:	89 d8                	mov    %ebx,%eax
  802fcf:	31 ff                	xor    %edi,%edi
  802fd1:	e9 58 ff ff ff       	jmp    802f2e <__udivdi3+0x46>
  802fd6:	66 90                	xchg   %ax,%ax
  802fd8:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fdc:	89 f9                	mov    %edi,%ecx
  802fde:	d3 e2                	shl    %cl,%edx
  802fe0:	39 c2                	cmp    %eax,%edx
  802fe2:	73 e9                	jae    802fcd <__udivdi3+0xe5>
  802fe4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802fe7:	31 ff                	xor    %edi,%edi
  802fe9:	e9 40 ff ff ff       	jmp    802f2e <__udivdi3+0x46>
  802fee:	66 90                	xchg   %ax,%ax
  802ff0:	31 c0                	xor    %eax,%eax
  802ff2:	e9 37 ff ff ff       	jmp    802f2e <__udivdi3+0x46>
  802ff7:	90                   	nop

00802ff8 <__umoddi3>:
  802ff8:	55                   	push   %ebp
  802ff9:	57                   	push   %edi
  802ffa:	56                   	push   %esi
  802ffb:	53                   	push   %ebx
  802ffc:	83 ec 1c             	sub    $0x1c,%esp
  802fff:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803003:	8b 74 24 34          	mov    0x34(%esp),%esi
  803007:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80300b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80300f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803013:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803017:	89 f3                	mov    %esi,%ebx
  803019:	89 fa                	mov    %edi,%edx
  80301b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80301f:	89 34 24             	mov    %esi,(%esp)
  803022:	85 c0                	test   %eax,%eax
  803024:	75 1a                	jne    803040 <__umoddi3+0x48>
  803026:	39 f7                	cmp    %esi,%edi
  803028:	0f 86 a2 00 00 00    	jbe    8030d0 <__umoddi3+0xd8>
  80302e:	89 c8                	mov    %ecx,%eax
  803030:	89 f2                	mov    %esi,%edx
  803032:	f7 f7                	div    %edi
  803034:	89 d0                	mov    %edx,%eax
  803036:	31 d2                	xor    %edx,%edx
  803038:	83 c4 1c             	add    $0x1c,%esp
  80303b:	5b                   	pop    %ebx
  80303c:	5e                   	pop    %esi
  80303d:	5f                   	pop    %edi
  80303e:	5d                   	pop    %ebp
  80303f:	c3                   	ret    
  803040:	39 f0                	cmp    %esi,%eax
  803042:	0f 87 ac 00 00 00    	ja     8030f4 <__umoddi3+0xfc>
  803048:	0f bd e8             	bsr    %eax,%ebp
  80304b:	83 f5 1f             	xor    $0x1f,%ebp
  80304e:	0f 84 ac 00 00 00    	je     803100 <__umoddi3+0x108>
  803054:	bf 20 00 00 00       	mov    $0x20,%edi
  803059:	29 ef                	sub    %ebp,%edi
  80305b:	89 fe                	mov    %edi,%esi
  80305d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803061:	89 e9                	mov    %ebp,%ecx
  803063:	d3 e0                	shl    %cl,%eax
  803065:	89 d7                	mov    %edx,%edi
  803067:	89 f1                	mov    %esi,%ecx
  803069:	d3 ef                	shr    %cl,%edi
  80306b:	09 c7                	or     %eax,%edi
  80306d:	89 e9                	mov    %ebp,%ecx
  80306f:	d3 e2                	shl    %cl,%edx
  803071:	89 14 24             	mov    %edx,(%esp)
  803074:	89 d8                	mov    %ebx,%eax
  803076:	d3 e0                	shl    %cl,%eax
  803078:	89 c2                	mov    %eax,%edx
  80307a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80307e:	d3 e0                	shl    %cl,%eax
  803080:	89 44 24 04          	mov    %eax,0x4(%esp)
  803084:	8b 44 24 08          	mov    0x8(%esp),%eax
  803088:	89 f1                	mov    %esi,%ecx
  80308a:	d3 e8                	shr    %cl,%eax
  80308c:	09 d0                	or     %edx,%eax
  80308e:	d3 eb                	shr    %cl,%ebx
  803090:	89 da                	mov    %ebx,%edx
  803092:	f7 f7                	div    %edi
  803094:	89 d3                	mov    %edx,%ebx
  803096:	f7 24 24             	mull   (%esp)
  803099:	89 c6                	mov    %eax,%esi
  80309b:	89 d1                	mov    %edx,%ecx
  80309d:	39 d3                	cmp    %edx,%ebx
  80309f:	0f 82 87 00 00 00    	jb     80312c <__umoddi3+0x134>
  8030a5:	0f 84 91 00 00 00    	je     80313c <__umoddi3+0x144>
  8030ab:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030af:	29 f2                	sub    %esi,%edx
  8030b1:	19 cb                	sbb    %ecx,%ebx
  8030b3:	89 d8                	mov    %ebx,%eax
  8030b5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8030b9:	d3 e0                	shl    %cl,%eax
  8030bb:	89 e9                	mov    %ebp,%ecx
  8030bd:	d3 ea                	shr    %cl,%edx
  8030bf:	09 d0                	or     %edx,%eax
  8030c1:	89 e9                	mov    %ebp,%ecx
  8030c3:	d3 eb                	shr    %cl,%ebx
  8030c5:	89 da                	mov    %ebx,%edx
  8030c7:	83 c4 1c             	add    $0x1c,%esp
  8030ca:	5b                   	pop    %ebx
  8030cb:	5e                   	pop    %esi
  8030cc:	5f                   	pop    %edi
  8030cd:	5d                   	pop    %ebp
  8030ce:	c3                   	ret    
  8030cf:	90                   	nop
  8030d0:	89 fd                	mov    %edi,%ebp
  8030d2:	85 ff                	test   %edi,%edi
  8030d4:	75 0b                	jne    8030e1 <__umoddi3+0xe9>
  8030d6:	b8 01 00 00 00       	mov    $0x1,%eax
  8030db:	31 d2                	xor    %edx,%edx
  8030dd:	f7 f7                	div    %edi
  8030df:	89 c5                	mov    %eax,%ebp
  8030e1:	89 f0                	mov    %esi,%eax
  8030e3:	31 d2                	xor    %edx,%edx
  8030e5:	f7 f5                	div    %ebp
  8030e7:	89 c8                	mov    %ecx,%eax
  8030e9:	f7 f5                	div    %ebp
  8030eb:	89 d0                	mov    %edx,%eax
  8030ed:	e9 44 ff ff ff       	jmp    803036 <__umoddi3+0x3e>
  8030f2:	66 90                	xchg   %ax,%ax
  8030f4:	89 c8                	mov    %ecx,%eax
  8030f6:	89 f2                	mov    %esi,%edx
  8030f8:	83 c4 1c             	add    $0x1c,%esp
  8030fb:	5b                   	pop    %ebx
  8030fc:	5e                   	pop    %esi
  8030fd:	5f                   	pop    %edi
  8030fe:	5d                   	pop    %ebp
  8030ff:	c3                   	ret    
  803100:	3b 04 24             	cmp    (%esp),%eax
  803103:	72 06                	jb     80310b <__umoddi3+0x113>
  803105:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803109:	77 0f                	ja     80311a <__umoddi3+0x122>
  80310b:	89 f2                	mov    %esi,%edx
  80310d:	29 f9                	sub    %edi,%ecx
  80310f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803113:	89 14 24             	mov    %edx,(%esp)
  803116:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80311a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80311e:	8b 14 24             	mov    (%esp),%edx
  803121:	83 c4 1c             	add    $0x1c,%esp
  803124:	5b                   	pop    %ebx
  803125:	5e                   	pop    %esi
  803126:	5f                   	pop    %edi
  803127:	5d                   	pop    %ebp
  803128:	c3                   	ret    
  803129:	8d 76 00             	lea    0x0(%esi),%esi
  80312c:	2b 04 24             	sub    (%esp),%eax
  80312f:	19 fa                	sbb    %edi,%edx
  803131:	89 d1                	mov    %edx,%ecx
  803133:	89 c6                	mov    %eax,%esi
  803135:	e9 71 ff ff ff       	jmp    8030ab <__umoddi3+0xb3>
  80313a:	66 90                	xchg   %ax,%ax
  80313c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803140:	72 ea                	jb     80312c <__umoddi3+0x134>
  803142:	89 d9                	mov    %ebx,%ecx
  803144:	e9 62 ff ff ff       	jmp    8030ab <__umoddi3+0xb3>
