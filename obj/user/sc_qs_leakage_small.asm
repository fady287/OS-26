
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
  800041:	e8 0f 22 00 00       	call   802255 <sys_lock_cons>
		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 20 35 80 00       	push   $0x803520
  80004e:	e8 d1 0a 00 00       	call   800b24 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 22 35 80 00       	push   $0x803522
  80005e:	e8 c1 0a 00 00       	call   800b24 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 3b 35 80 00       	push   $0x80353b
  80006e:	e8 b1 0a 00 00       	call   800b24 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 22 35 80 00       	push   $0x803522
  80007e:	e8 a1 0a 00 00       	call   800b24 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 20 35 80 00       	push   $0x803520
  80008e:	e8 91 0a 00 00       	call   800b24 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

		int NumOfElements = 20000 ;
  800096:	c7 45 f4 20 4e 00 00 	movl   $0x4e20,-0xc(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 54 35 80 00       	push   $0x803554
  8000a8:	e8 77 0a 00 00       	call   800b24 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 78 35 80 00       	push   $0x803578
  8000b8:	e8 67 0a 00 00       	call   800b24 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 9a 35 80 00       	push   $0x80359a
  8000c8:	e8 57 0a 00 00       	call   800b24 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 a8 35 80 00       	push   $0x8035a8
  8000d8:	e8 47 0a 00 00       	call   800b24 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 b7 35 80 00       	push   $0x8035b7
  8000e8:	e8 37 0a 00 00       	call   800b24 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 c7 35 80 00       	push   $0x8035c7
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
  800133:	e8 37 21 00 00       	call   80226f <sys_unlock_cons>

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
  8001bb:	e8 95 20 00 00       	call   802255 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 d0 35 80 00       	push   $0x8035d0
  8001c8:	e8 57 09 00 00       	call   800b24 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		//		PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d0:	e8 9a 20 00 00       	call   80226f <sys_unlock_cons>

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
  8001f2:	68 04 36 80 00       	push   $0x803604
  8001f7:	6a 4a                	push   $0x4a
  8001f9:	68 26 36 80 00       	push   $0x803626
  8001fe:	e8 53 06 00 00       	call   800856 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 4d 20 00 00       	call   802255 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 44 36 80 00       	push   $0x803644
  800210:	e8 0f 09 00 00       	call   800b24 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 78 36 80 00       	push   $0x803678
  800220:	e8 ff 08 00 00       	call   800b24 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 ac 36 80 00       	push   $0x8036ac
  800230:	e8 ef 08 00 00       	call   800b24 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800238:	e8 32 20 00 00       	call   80226f <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80023d:	e8 13 20 00 00       	call   802255 <sys_lock_cons>

		cprintf("Do you want to repeat (y/n): ") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 de 36 80 00       	push   $0x8036de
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
  800280:	e8 ea 1f 00 00       	call   80226f <sys_unlock_cons>

	} while (Chose == 'y');
  800285:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800289:	0f 84 b2 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80028f:	e8 41 23 00 00       	call   8025d5 <inctst>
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
  800537:	68 20 35 80 00       	push   $0x803520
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
  800559:	68 fc 36 80 00       	push   $0x8036fc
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
  800587:	68 01 37 80 00       	push   $0x803701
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
  8005ab:	e8 ed 1d 00 00       	call   80239d <sys_cputc>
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
  8005bc:	e8 7b 1c 00 00       	call   80223c <sys_cgetc>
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
  8005e5:	e8 e3 1e 00 00       	call   8024cd <sys_getenvindex>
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
  800656:	bb 83 38 80 00       	mov    $0x803883,%ebx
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
  80068e:	e8 3a 20 00 00       	call   8026cd <sys_utilities>
  800693:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800696:	e8 ba 1b 00 00       	call   802255 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80069b:	83 ec 0c             	sub    $0xc,%esp
  80069e:	68 20 37 80 00       	push   $0x803720
  8006a3:	e8 7c 04 00 00       	call   800b24 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ae:	85 c0                	test   %eax,%eax
  8006b0:	74 58                	je     80070a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006b2:	e8 34 20 00 00       	call   8026eb <sys_get_optimal_num_faults>
  8006b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ba:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006c0:	bb e7 38 80 00       	mov    $0x8038e7,%ebx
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
  8006ed:	e8 db 1f 00 00       	call   8026cd <sys_utilities>
  8006f2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8006fb:	68 48 37 80 00       	push   $0x803748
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
  800725:	68 6c 37 80 00       	push   $0x80376c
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
  800756:	68 98 37 80 00       	push   $0x803798
  80075b:	e8 c4 03 00 00       	call   800b24 <cprintf>
  800760:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800763:	a1 24 40 80 00       	mov    0x804024,%eax
  800768:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	68 f5 37 80 00       	push   $0x8037f5
  800777:	e8 a8 03 00 00       	call   800b24 <cprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80077f:	83 ec 0c             	sub    $0xc,%esp
  800782:	68 0e 38 80 00       	push   $0x80380e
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
  8007b1:	68 2a 38 80 00       	push   $0x80382a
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
  8007ca:	68 39 38 80 00       	push   $0x803839
  8007cf:	e8 50 03 00 00       	call   800b24 <cprintf>
  8007d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007d7:	a1 24 40 80 00       	mov    0x804024,%eax
  8007dc:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	50                   	push   %eax
  8007e6:	68 40 38 80 00       	push   $0x803840
  8007eb:	e8 34 03 00 00       	call   800b24 <cprintf>
  8007f0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8007f3:	a1 24 40 80 00       	mov    0x804024,%eax
  8007f8:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8007fe:	83 ec 08             	sub    $0x8,%esp
  800801:	50                   	push   %eax
  800802:	68 60 38 80 00       	push   $0x803860
  800807:	e8 18 03 00 00       	call   800b24 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80080f:	83 ec 0c             	sub    $0xc,%esp
  800812:	68 20 37 80 00       	push   $0x803720
  800817:	e8 08 03 00 00       	call   800b24 <cprintf>
  80081c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80081f:	e8 4b 1a 00 00       	call   80226f <sys_unlock_cons>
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
  80083d:	e8 57 1c 00 00       	call   802499 <sys_destroy_env>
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
  80084e:	e8 ac 1c 00 00       	call   8024ff <sys_exit_env>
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
  800877:	68 4c 39 80 00       	push   $0x80394c
  80087c:	e8 a3 02 00 00       	call   800b24 <cprintf>
  800881:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800884:	a1 04 40 80 00       	mov    0x804004,%eax
  800889:	83 ec 0c             	sub    $0xc,%esp
  80088c:	ff 75 0c             	pushl  0xc(%ebp)
  80088f:	ff 75 08             	pushl  0x8(%ebp)
  800892:	50                   	push   %eax
  800893:	68 54 39 80 00       	push   $0x803954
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
  8008b9:	68 7c 39 80 00       	push   $0x80397c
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
  8008e8:	68 80 39 80 00       	push   $0x803980
  8008ed:	6a 26                	push   $0x26
  8008ef:	68 cc 39 80 00       	push   $0x8039cc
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
  8009bd:	68 d8 39 80 00       	push   $0x8039d8
  8009c2:	6a 3a                	push   $0x3a
  8009c4:	68 cc 39 80 00       	push   $0x8039cc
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
  800a30:	68 2c 3a 80 00       	push   $0x803a2c
  800a35:	6a 44                	push   $0x44
  800a37:	68 cc 39 80 00       	push   $0x8039cc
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
  800a8f:	e8 7d 17 00 00       	call   802211 <sys_cputs>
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
  800b0d:	e8 ff 16 00 00       	call   802211 <sys_cputs>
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
  800b9c:	e8 b4 16 00 00       	call   802255 <sys_lock_cons>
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
  800bbc:	e8 ae 16 00 00       	call   80226f <sys_unlock_cons>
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
  800c06:	e8 a5 26 00 00       	call   8032b0 <__udivdi3>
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
  800c56:	e8 65 27 00 00       	call   8033c0 <__umoddi3>
  800c5b:	83 c4 10             	add    $0x10,%esp
  800c5e:	05 94 3c 80 00       	add    $0x803c94,%eax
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
  800db1:	8b 04 85 b8 3c 80 00 	mov    0x803cb8(,%eax,4),%eax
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
  800e92:	8b 34 9d 00 3b 80 00 	mov    0x803b00(,%ebx,4),%esi
  800e99:	85 f6                	test   %esi,%esi
  800e9b:	75 19                	jne    800eb6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e9d:	53                   	push   %ebx
  800e9e:	68 a5 3c 80 00       	push   $0x803ca5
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
  800eb7:	68 ae 3c 80 00       	push   $0x803cae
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
  800ee4:	be b1 3c 80 00       	mov    $0x803cb1,%esi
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
  801a18:	e8 3c 0d 00 00       	call   802759 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a1d:	e8 e6 0b 00 00       	call   802608 <sys_get_uheap_strategy>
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
  801c0b:	e8 50 02 00 00       	call   801e60 <free>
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
  801c2c:	e9 2d 02 00 00       	jmp    801e5e <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c31:	8b 45 08             	mov    0x8(%ebp),%eax
  801c34:	83 c0 0a             	add    $0xa,%eax
  801c37:	3d 00 08 00 00       	cmp    $0x800,%eax
  801c3c:	77 13                	ja     801c51 <malloc+0x3b>
  801c3e:	83 ec 0c             	sub    $0xc,%esp
  801c41:	ff 75 08             	pushl  0x8(%ebp)
  801c44:	e8 ca 0b 00 00       	call   802813 <alloc_block>
  801c49:	83 c4 10             	add    $0x10,%esp
  801c4c:	e9 0d 02 00 00       	jmp    801e5e <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801c51:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801c58:	8b 55 08             	mov    0x8(%ebp),%edx
  801c5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5e:	01 d0                	add    %edx,%eax
  801c60:	48                   	dec    %eax
  801c61:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c64:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c67:	ba 00 00 00 00       	mov    $0x0,%edx
  801c6c:	f7 75 ec             	divl   -0x14(%ebp)
  801c6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c72:	29 d0                	sub    %edx,%eax
  801c74:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c77:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c7e:	76 0a                	jbe    801c8a <malloc+0x74>
  801c80:	b8 00 00 00 00       	mov    $0x0,%eax
  801c85:	e9 d4 01 00 00       	jmp    801e5e <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801c8a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801c91:	a1 08 40 80 00       	mov    0x804008,%eax
  801c96:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c99:	eb 4b                	jmp    801ce6 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801c9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ca5:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ca8:	75 08                	jne    801cb2 <malloc+0x9c>
			mx = cur;
  801caa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cad:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801cb0:	eb 3d                	jmp    801cef <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801cb2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cb9:	74 18                	je     801cd3 <malloc+0xbd>
  801cbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cbe:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801cc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ccf:	39 c2                	cmp    %eax,%edx
  801cd1:	73 06                	jae    801cd9 <malloc+0xc3>
  801cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801cd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cdc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ce3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ce6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ced:	75 ac                	jne    801c9b <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801cef:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cf6:	0f 84 a3 00 00 00    	je     801d9f <malloc+0x189>
  801cfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cff:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d06:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d09:	0f 86 90 00 00 00    	jbe    801d9f <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801d0f:	83 ec 0c             	sub    $0xc,%esp
  801d12:	ff 75 f0             	pushl  -0x10(%ebp)
  801d15:	e8 4d fd ff ff       	call   801a67 <ugetaddr>
  801d1a:	83 c4 10             	add    $0x10,%esp
  801d1d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d23:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d2a:	2b 45 08             	sub    0x8(%ebp),%eax
  801d2d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d30:	8b 45 08             	mov    0x8(%ebp),%eax
  801d33:	c1 e8 0c             	shr    $0xc,%eax
  801d36:	89 c2                	mov    %eax,%edx
  801d38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3b:	01 d0                	add    %edx,%eax
  801d3d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d43:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801d4a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d4d:	83 ec 0c             	sub    $0xc,%esp
  801d50:	ff 75 f0             	pushl  -0x10(%ebp)
  801d53:	e8 1f fd ff ff       	call   801a77 <uremgap>
  801d58:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d5e:	8b 55 08             	mov    0x8(%ebp),%edx
  801d61:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801d68:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d6b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d6e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801d75:	83 ec 08             	sub    $0x8,%esp
  801d78:	ff 75 dc             	pushl  -0x24(%ebp)
  801d7b:	ff 75 d8             	pushl  -0x28(%ebp)
  801d7e:	e8 90 fd ff ff       	call   801b13 <uaddgap>
  801d83:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d86:	83 ec 08             	sub    $0x8,%esp
  801d89:	ff 75 08             	pushl  0x8(%ebp)
  801d8c:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d8f:	e8 a9 09 00 00       	call   80273d <sys_allocate_user_mem>
  801d94:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801d97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d9a:	e9 bf 00 00 00       	jmp    801e5e <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801d9f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801da6:	74 51                	je     801df9 <malloc+0x1e3>
  801da8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dab:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801db2:	3b 45 08             	cmp    0x8(%ebp),%eax
  801db5:	75 42                	jne    801df9 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801db7:	83 ec 0c             	sub    $0xc,%esp
  801dba:	ff 75 f0             	pushl  -0x10(%ebp)
  801dbd:	e8 a5 fc ff ff       	call   801a67 <ugetaddr>
  801dc2:	83 c4 10             	add    $0x10,%esp
  801dc5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801dc8:	83 ec 0c             	sub    $0xc,%esp
  801dcb:	ff 75 f0             	pushl  -0x10(%ebp)
  801dce:	e8 a4 fc ff ff       	call   801a77 <uremgap>
  801dd3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801dd6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dd9:	8b 55 08             	mov    0x8(%ebp),%edx
  801ddc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801de3:	83 ec 08             	sub    $0x8,%esp
  801de6:	ff 75 08             	pushl  0x8(%ebp)
  801de9:	ff 75 d4             	pushl  -0x2c(%ebp)
  801dec:	e8 4c 09 00 00       	call   80273d <sys_allocate_user_mem>
  801df1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801df4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801df7:	eb 65                	jmp    801e5e <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801df9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801dfe:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e03:	29 c2                	sub    %eax,%edx
  801e05:	89 d0                	mov    %edx,%eax
  801e07:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e0a:	73 07                	jae    801e13 <malloc+0x1fd>
  801e0c:	b8 00 00 00 00       	mov    $0x0,%eax
  801e11:	eb 4b                	jmp    801e5e <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801e13:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e18:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801e1b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e1e:	83 ec 0c             	sub    $0xc,%esp
  801e21:	50                   	push   %eax
  801e22:	e8 21 fc ff ff       	call   801a48 <ugetindex>
  801e27:	83 c4 10             	add    $0x10,%esp
  801e2a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e2d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e30:	8b 55 08             	mov    0x8(%ebp),%edx
  801e33:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801e3a:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801e40:	8b 45 08             	mov    0x8(%ebp),%eax
  801e43:	01 d0                	add    %edx,%eax
  801e45:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801e4a:	83 ec 08             	sub    $0x8,%esp
  801e4d:	ff 75 08             	pushl  0x8(%ebp)
  801e50:	ff 75 d0             	pushl  -0x30(%ebp)
  801e53:	e8 e5 08 00 00       	call   80273d <sys_allocate_user_mem>
  801e58:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e5b:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e5e:	c9                   	leave  
  801e5f:	c3                   	ret    

00801e60 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e60:	55                   	push   %ebp
  801e61:	89 e5                	mov    %esp,%ebp
  801e63:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e66:	8b 45 08             	mov    0x8(%ebp),%eax
  801e69:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e6f:	85 c0                	test   %eax,%eax
  801e71:	0f 89 fd 01 00 00    	jns    802074 <free+0x214>
  801e77:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e7c:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e7f:	0f 83 ef 01 00 00    	jae    802074 <free+0x214>
  801e85:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e89:	0f 84 e5 01 00 00    	je     802074 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801e8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e92:	50                   	push   %eax
  801e93:	e8 b0 fb ff ff       	call   801a48 <ugetindex>
  801e98:	83 c4 04             	add    $0x4,%esp
  801e9b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801e9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea1:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ea8:	85 c0                	test   %eax,%eax
  801eaa:	74 13                	je     801ebf <free+0x5f>
		free_block(virtual_address);
  801eac:	83 ec 0c             	sub    $0xc,%esp
  801eaf:	ff 75 08             	pushl  0x8(%ebp)
  801eb2:	e8 12 0e 00 00       	call   802cc9 <free_block>
  801eb7:	83 c4 10             	add    $0x10,%esp
		return;
  801eba:	e9 b9 01 00 00       	jmp    802078 <free+0x218>
	}
	uint32 size = usz[index];
  801ebf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ec2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ec9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801ecc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ecf:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ed2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ed9:	a1 08 40 80 00       	mov    0x804008,%eax
  801ede:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ee1:	eb 1b                	jmp    801efe <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ee3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ee9:	73 1e                	jae    801f09 <free+0xa9>
  801eeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ef1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef4:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801efb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801efe:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f05:	75 dc                	jne    801ee3 <free+0x83>
  801f07:	eb 01                	jmp    801f0a <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801f09:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801f0a:	83 ec 08             	sub    $0x8,%esp
  801f0d:	ff 75 e0             	pushl  -0x20(%ebp)
  801f10:	ff 75 f0             	pushl  -0x10(%ebp)
  801f13:	e8 fb fb ff ff       	call   801b13 <uaddgap>
  801f18:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801f1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f1e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f25:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f32:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f35:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f3c:	74 55                	je     801f93 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f3e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f41:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f48:	c1 e8 0c             	shr    $0xc,%eax
  801f4b:	89 c2                	mov    %eax,%edx
  801f4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f50:	01 d0                	add    %edx,%eax
  801f52:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f55:	75 3c                	jne    801f93 <free+0x133>
			usz[cur] += usz[nxt];
  801f57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f5a:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801f61:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f64:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f6b:	01 c2                	add    %eax,%edx
  801f6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f70:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801f77:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f7a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f81:	00 00 00 00 
			uremgap(nxt);
  801f85:	83 ec 0c             	sub    $0xc,%esp
  801f88:	ff 75 dc             	pushl  -0x24(%ebp)
  801f8b:	e8 e7 fa ff ff       	call   801a77 <uremgap>
  801f90:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801f93:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801f9a:	74 5b                	je     801ff7 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801f9c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f9f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fa6:	c1 e8 0c             	shr    $0xc,%eax
  801fa9:	89 c2                	mov    %eax,%edx
  801fab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fae:	01 d0                	add    %edx,%eax
  801fb0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fb3:	75 42                	jne    801ff7 <free+0x197>
			usz[prv] += usz[cur];
  801fb5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fb8:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801fbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fc2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fc9:	01 c2                	add    %eax,%edx
  801fcb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fce:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801fd5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801fdf:	00 00 00 00 
			uremgap(cur);
  801fe3:	83 ec 0c             	sub    $0xc,%esp
  801fe6:	ff 75 e0             	pushl  -0x20(%ebp)
  801fe9:	e8 89 fa ff ff       	call   801a77 <uremgap>
  801fee:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ff1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ff4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ff7:	83 ec 08             	sub    $0x8,%esp
  801ffa:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ffd:	ff 75 ec             	pushl  -0x14(%ebp)
  802000:	e8 1c 07 00 00       	call   802721 <sys_free_user_mem>
  802005:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802008:	eb 5c                	jmp    802066 <free+0x206>
		uint32 tmp = ULastGap;
  80200a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80200f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802012:	83 ec 0c             	sub    $0xc,%esp
  802015:	ff 75 d4             	pushl  -0x2c(%ebp)
  802018:	e8 4a fa ff ff       	call   801a67 <ugetaddr>
  80201d:	83 c4 10             	add    $0x10,%esp
  802020:	89 c2                	mov    %eax,%edx
  802022:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802025:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80202c:	01 c2                	add    %eax,%edx
  80202e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802033:	39 c2                	cmp    %eax,%edx
  802035:	75 40                	jne    802077 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802037:	83 ec 0c             	sub    $0xc,%esp
  80203a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80203d:	e8 25 fa ff ff       	call   801a67 <ugetaddr>
  802042:	83 c4 10             	add    $0x10,%esp
  802045:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  80204a:	83 ec 0c             	sub    $0xc,%esp
  80204d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802050:	e8 22 fa ff ff       	call   801a77 <uremgap>
  802055:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802058:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80205b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802062:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802066:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80206b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802070:	75 98                	jne    80200a <free+0x1aa>
  802072:	eb 04                	jmp    802078 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802074:	90                   	nop
  802075:	eb 01                	jmp    802078 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802077:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802078:	c9                   	leave  
  802079:	c3                   	ret    

0080207a <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80207a:	55                   	push   %ebp
  80207b:	89 e5                	mov    %esp,%ebp
  80207d:	83 ec 38             	sub    $0x38,%esp
  802080:	8b 45 10             	mov    0x10(%ebp),%eax
  802083:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802086:	e8 7e f9 ff ff       	call   801a09 <uheap_init>
	if (size == 0) return NULL ;
  80208b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80208f:	75 0a                	jne    80209b <smalloc+0x21>
  802091:	b8 00 00 00 00       	mov    $0x0,%eax
  802096:	e9 87 00 00 00       	jmp    802122 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80209b:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8020a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a8:	01 d0                	add    %edx,%eax
  8020aa:	48                   	dec    %eax
  8020ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b1:	ba 00 00 00 00       	mov    $0x0,%edx
  8020b6:	f7 75 f4             	divl   -0xc(%ebp)
  8020b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020bc:	29 d0                	sub    %edx,%eax
  8020be:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020c1:	83 ec 0c             	sub    $0xc,%esp
  8020c4:	ff 75 ec             	pushl  -0x14(%ebp)
  8020c7:	e8 4a fb ff ff       	call   801c16 <malloc>
  8020cc:	83 c4 10             	add    $0x10,%esp
  8020cf:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020d2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020d6:	75 07                	jne    8020df <smalloc+0x65>
  8020d8:	b8 00 00 00 00       	mov    $0x0,%eax
  8020dd:	eb 43                	jmp    802122 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020df:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020e3:	ff 75 e8             	pushl  -0x18(%ebp)
  8020e6:	50                   	push   %eax
  8020e7:	ff 75 0c             	pushl  0xc(%ebp)
  8020ea:	ff 75 08             	pushl  0x8(%ebp)
  8020ed:	e8 eb 02 00 00       	call   8023dd <sys_create_shared_object>
  8020f2:	83 c4 10             	add    $0x10,%esp
  8020f5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8020f8:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8020fc:	74 0c                	je     80210a <smalloc+0x90>
  8020fe:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802102:	74 06                	je     80210a <smalloc+0x90>
  802104:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802108:	75 15                	jne    80211f <smalloc+0xa5>
		free(va);
  80210a:	83 ec 0c             	sub    $0xc,%esp
  80210d:	ff 75 e8             	pushl  -0x18(%ebp)
  802110:	e8 4b fd ff ff       	call   801e60 <free>
  802115:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802118:	b8 00 00 00 00       	mov    $0x0,%eax
  80211d:	eb 03                	jmp    802122 <smalloc+0xa8>
	}
	return va;
  80211f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802122:	c9                   	leave  
  802123:	c3                   	ret    

00802124 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802124:	55                   	push   %ebp
  802125:	89 e5                	mov    %esp,%ebp
  802127:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80212a:	e8 da f8 ff ff       	call   801a09 <uheap_init>
	//==============================================================
	int size = 0;
  80212f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802136:	8b 45 08             	mov    0x8(%ebp),%eax
  802139:	83 ec 04             	sub    $0x4,%esp
  80213c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80213f:	52                   	push   %edx
  802140:	ff 75 0c             	pushl  0xc(%ebp)
  802143:	50                   	push   %eax
  802144:	e8 be 02 00 00       	call   802407 <sys_get_share_info>
  802149:	83 c4 10             	add    $0x10,%esp
  80214c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80214f:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802153:	75 07                	jne    80215c <sget+0x38>
  802155:	b8 00 00 00 00       	mov    $0x0,%eax
  80215a:	eb 6b                	jmp    8021c7 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80215c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802163:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802166:	89 c2                	mov    %eax,%edx
  802168:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80216b:	01 d0                	add    %edx,%eax
  80216d:	48                   	dec    %eax
  80216e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802171:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802174:	ba 00 00 00 00       	mov    $0x0,%edx
  802179:	f7 75 f0             	divl   -0x10(%ebp)
  80217c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80217f:	29 d0                	sub    %edx,%eax
  802181:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802184:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802187:	83 ec 0c             	sub    $0xc,%esp
  80218a:	50                   	push   %eax
  80218b:	e8 86 fa ff ff       	call   801c16 <malloc>
  802190:	83 c4 10             	add    $0x10,%esp
  802193:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802196:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80219a:	75 07                	jne    8021a3 <sget+0x7f>
  80219c:	b8 00 00 00 00       	mov    $0x0,%eax
  8021a1:	eb 24                	jmp    8021c7 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8021a3:	83 ec 08             	sub    $0x8,%esp
  8021a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8021a9:	ff 75 f4             	pushl  -0xc(%ebp)
  8021ac:	e8 74 02 00 00       	call   802425 <sys_get_shared_object>
  8021b1:	83 c4 10             	add    $0x10,%esp
  8021b4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8021b7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021bb:	75 05                	jne    8021c2 <sget+0x9e>
  8021bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021c0:	eb 05                	jmp    8021c7 <sget+0xa3>
	else return NULL;
  8021c2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021c7:	c9                   	leave  
  8021c8:	c3                   	ret    

008021c9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8021c9:	55                   	push   %ebp
  8021ca:	89 e5                	mov    %esp,%ebp
  8021cc:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8021cf:	83 ec 04             	sub    $0x4,%esp
  8021d2:	68 28 3e 80 00       	push   $0x803e28
  8021d7:	68 0f 01 00 00       	push   $0x10f
  8021dc:	68 4c 3e 80 00       	push   $0x803e4c
  8021e1:	e8 70 e6 ff ff       	call   800856 <_panic>

008021e6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021e6:	55                   	push   %ebp
  8021e7:	89 e5                	mov    %esp,%ebp
  8021e9:	57                   	push   %edi
  8021ea:	56                   	push   %esi
  8021eb:	53                   	push   %ebx
  8021ec:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021f8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021fb:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021fe:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802201:	cd 30                	int    $0x30
  802203:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802206:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802209:	83 c4 10             	add    $0x10,%esp
  80220c:	5b                   	pop    %ebx
  80220d:	5e                   	pop    %esi
  80220e:	5f                   	pop    %edi
  80220f:	5d                   	pop    %ebp
  802210:	c3                   	ret    

00802211 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802211:	55                   	push   %ebp
  802212:	89 e5                	mov    %esp,%ebp
  802214:	83 ec 04             	sub    $0x4,%esp
  802217:	8b 45 10             	mov    0x10(%ebp),%eax
  80221a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80221d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802220:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802224:	8b 45 08             	mov    0x8(%ebp),%eax
  802227:	6a 00                	push   $0x0
  802229:	51                   	push   %ecx
  80222a:	52                   	push   %edx
  80222b:	ff 75 0c             	pushl  0xc(%ebp)
  80222e:	50                   	push   %eax
  80222f:	6a 00                	push   $0x0
  802231:	e8 b0 ff ff ff       	call   8021e6 <syscall>
  802236:	83 c4 18             	add    $0x18,%esp
}
  802239:	90                   	nop
  80223a:	c9                   	leave  
  80223b:	c3                   	ret    

0080223c <sys_cgetc>:

int
sys_cgetc(void)
{
  80223c:	55                   	push   %ebp
  80223d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	6a 00                	push   $0x0
  802247:	6a 00                	push   $0x0
  802249:	6a 02                	push   $0x2
  80224b:	e8 96 ff ff ff       	call   8021e6 <syscall>
  802250:	83 c4 18             	add    $0x18,%esp
}
  802253:	c9                   	leave  
  802254:	c3                   	ret    

00802255 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802255:	55                   	push   %ebp
  802256:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802258:	6a 00                	push   $0x0
  80225a:	6a 00                	push   $0x0
  80225c:	6a 00                	push   $0x0
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 03                	push   $0x3
  802264:	e8 7d ff ff ff       	call   8021e6 <syscall>
  802269:	83 c4 18             	add    $0x18,%esp
}
  80226c:	90                   	nop
  80226d:	c9                   	leave  
  80226e:	c3                   	ret    

0080226f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80226f:	55                   	push   %ebp
  802270:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 00                	push   $0x0
  802278:	6a 00                	push   $0x0
  80227a:	6a 00                	push   $0x0
  80227c:	6a 04                	push   $0x4
  80227e:	e8 63 ff ff ff       	call   8021e6 <syscall>
  802283:	83 c4 18             	add    $0x18,%esp
}
  802286:	90                   	nop
  802287:	c9                   	leave  
  802288:	c3                   	ret    

00802289 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802289:	55                   	push   %ebp
  80228a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80228c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228f:	8b 45 08             	mov    0x8(%ebp),%eax
  802292:	6a 00                	push   $0x0
  802294:	6a 00                	push   $0x0
  802296:	6a 00                	push   $0x0
  802298:	52                   	push   %edx
  802299:	50                   	push   %eax
  80229a:	6a 08                	push   $0x8
  80229c:	e8 45 ff ff ff       	call   8021e6 <syscall>
  8022a1:	83 c4 18             	add    $0x18,%esp
}
  8022a4:	c9                   	leave  
  8022a5:	c3                   	ret    

008022a6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022a6:	55                   	push   %ebp
  8022a7:	89 e5                	mov    %esp,%ebp
  8022a9:	56                   	push   %esi
  8022aa:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022ab:	8b 75 18             	mov    0x18(%ebp),%esi
  8022ae:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022b1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ba:	56                   	push   %esi
  8022bb:	53                   	push   %ebx
  8022bc:	51                   	push   %ecx
  8022bd:	52                   	push   %edx
  8022be:	50                   	push   %eax
  8022bf:	6a 09                	push   $0x9
  8022c1:	e8 20 ff ff ff       	call   8021e6 <syscall>
  8022c6:	83 c4 18             	add    $0x18,%esp
}
  8022c9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022cc:	5b                   	pop    %ebx
  8022cd:	5e                   	pop    %esi
  8022ce:	5d                   	pop    %ebp
  8022cf:	c3                   	ret    

008022d0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022d0:	55                   	push   %ebp
  8022d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022d3:	6a 00                	push   $0x0
  8022d5:	6a 00                	push   $0x0
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 00                	push   $0x0
  8022db:	ff 75 08             	pushl  0x8(%ebp)
  8022de:	6a 0a                	push   $0xa
  8022e0:	e8 01 ff ff ff       	call   8021e6 <syscall>
  8022e5:	83 c4 18             	add    $0x18,%esp
}
  8022e8:	c9                   	leave  
  8022e9:	c3                   	ret    

008022ea <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022ea:	55                   	push   %ebp
  8022eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022ed:	6a 00                	push   $0x0
  8022ef:	6a 00                	push   $0x0
  8022f1:	6a 00                	push   $0x0
  8022f3:	ff 75 0c             	pushl  0xc(%ebp)
  8022f6:	ff 75 08             	pushl  0x8(%ebp)
  8022f9:	6a 0b                	push   $0xb
  8022fb:	e8 e6 fe ff ff       	call   8021e6 <syscall>
  802300:	83 c4 18             	add    $0x18,%esp
}
  802303:	c9                   	leave  
  802304:	c3                   	ret    

00802305 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802305:	55                   	push   %ebp
  802306:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	6a 00                	push   $0x0
  802312:	6a 0c                	push   $0xc
  802314:	e8 cd fe ff ff       	call   8021e6 <syscall>
  802319:	83 c4 18             	add    $0x18,%esp
}
  80231c:	c9                   	leave  
  80231d:	c3                   	ret    

0080231e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80231e:	55                   	push   %ebp
  80231f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 0d                	push   $0xd
  80232d:	e8 b4 fe ff ff       	call   8021e6 <syscall>
  802332:	83 c4 18             	add    $0x18,%esp
}
  802335:	c9                   	leave  
  802336:	c3                   	ret    

00802337 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802337:	55                   	push   %ebp
  802338:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80233a:	6a 00                	push   $0x0
  80233c:	6a 00                	push   $0x0
  80233e:	6a 00                	push   $0x0
  802340:	6a 00                	push   $0x0
  802342:	6a 00                	push   $0x0
  802344:	6a 0e                	push   $0xe
  802346:	e8 9b fe ff ff       	call   8021e6 <syscall>
  80234b:	83 c4 18             	add    $0x18,%esp
}
  80234e:	c9                   	leave  
  80234f:	c3                   	ret    

00802350 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802350:	55                   	push   %ebp
  802351:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802353:	6a 00                	push   $0x0
  802355:	6a 00                	push   $0x0
  802357:	6a 00                	push   $0x0
  802359:	6a 00                	push   $0x0
  80235b:	6a 00                	push   $0x0
  80235d:	6a 0f                	push   $0xf
  80235f:	e8 82 fe ff ff       	call   8021e6 <syscall>
  802364:	83 c4 18             	add    $0x18,%esp
}
  802367:	c9                   	leave  
  802368:	c3                   	ret    

00802369 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80236c:	6a 00                	push   $0x0
  80236e:	6a 00                	push   $0x0
  802370:	6a 00                	push   $0x0
  802372:	6a 00                	push   $0x0
  802374:	ff 75 08             	pushl  0x8(%ebp)
  802377:	6a 10                	push   $0x10
  802379:	e8 68 fe ff ff       	call   8021e6 <syscall>
  80237e:	83 c4 18             	add    $0x18,%esp
}
  802381:	c9                   	leave  
  802382:	c3                   	ret    

00802383 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802383:	55                   	push   %ebp
  802384:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802386:	6a 00                	push   $0x0
  802388:	6a 00                	push   $0x0
  80238a:	6a 00                	push   $0x0
  80238c:	6a 00                	push   $0x0
  80238e:	6a 00                	push   $0x0
  802390:	6a 11                	push   $0x11
  802392:	e8 4f fe ff ff       	call   8021e6 <syscall>
  802397:	83 c4 18             	add    $0x18,%esp
}
  80239a:	90                   	nop
  80239b:	c9                   	leave  
  80239c:	c3                   	ret    

0080239d <sys_cputc>:

void
sys_cputc(const char c)
{
  80239d:	55                   	push   %ebp
  80239e:	89 e5                	mov    %esp,%ebp
  8023a0:	83 ec 04             	sub    $0x4,%esp
  8023a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023a9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023ad:	6a 00                	push   $0x0
  8023af:	6a 00                	push   $0x0
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	50                   	push   %eax
  8023b6:	6a 01                	push   $0x1
  8023b8:	e8 29 fe ff ff       	call   8021e6 <syscall>
  8023bd:	83 c4 18             	add    $0x18,%esp
}
  8023c0:	90                   	nop
  8023c1:	c9                   	leave  
  8023c2:	c3                   	ret    

008023c3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023c3:	55                   	push   %ebp
  8023c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023c6:	6a 00                	push   $0x0
  8023c8:	6a 00                	push   $0x0
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 14                	push   $0x14
  8023d2:	e8 0f fe ff ff       	call   8021e6 <syscall>
  8023d7:	83 c4 18             	add    $0x18,%esp
}
  8023da:	90                   	nop
  8023db:	c9                   	leave  
  8023dc:	c3                   	ret    

008023dd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023dd:	55                   	push   %ebp
  8023de:	89 e5                	mov    %esp,%ebp
  8023e0:	83 ec 04             	sub    $0x4,%esp
  8023e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8023e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023e9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023ec:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f3:	6a 00                	push   $0x0
  8023f5:	51                   	push   %ecx
  8023f6:	52                   	push   %edx
  8023f7:	ff 75 0c             	pushl  0xc(%ebp)
  8023fa:	50                   	push   %eax
  8023fb:	6a 15                	push   $0x15
  8023fd:	e8 e4 fd ff ff       	call   8021e6 <syscall>
  802402:	83 c4 18             	add    $0x18,%esp
}
  802405:	c9                   	leave  
  802406:	c3                   	ret    

00802407 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802407:	55                   	push   %ebp
  802408:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80240a:	8b 55 10             	mov    0x10(%ebp),%edx
  80240d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802410:	6a 00                	push   $0x0
  802412:	6a 00                	push   $0x0
  802414:	52                   	push   %edx
  802415:	50                   	push   %eax
  802416:	ff 75 08             	pushl  0x8(%ebp)
  802419:	6a 16                	push   $0x16
  80241b:	e8 c6 fd ff ff       	call   8021e6 <syscall>
  802420:	83 c4 18             	add    $0x18,%esp
}
  802423:	c9                   	leave  
  802424:	c3                   	ret    

00802425 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802425:	55                   	push   %ebp
  802426:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802428:	8b 55 0c             	mov    0xc(%ebp),%edx
  80242b:	8b 45 08             	mov    0x8(%ebp),%eax
  80242e:	6a 00                	push   $0x0
  802430:	6a 00                	push   $0x0
  802432:	6a 00                	push   $0x0
  802434:	52                   	push   %edx
  802435:	50                   	push   %eax
  802436:	6a 17                	push   $0x17
  802438:	e8 a9 fd ff ff       	call   8021e6 <syscall>
  80243d:	83 c4 18             	add    $0x18,%esp
}
  802440:	c9                   	leave  
  802441:	c3                   	ret    

00802442 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802442:	55                   	push   %ebp
  802443:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802445:	8b 55 0c             	mov    0xc(%ebp),%edx
  802448:	8b 45 08             	mov    0x8(%ebp),%eax
  80244b:	6a 00                	push   $0x0
  80244d:	6a 00                	push   $0x0
  80244f:	6a 00                	push   $0x0
  802451:	52                   	push   %edx
  802452:	50                   	push   %eax
  802453:	6a 18                	push   $0x18
  802455:	e8 8c fd ff ff       	call   8021e6 <syscall>
  80245a:	83 c4 18             	add    $0x18,%esp
}
  80245d:	c9                   	leave  
  80245e:	c3                   	ret    

0080245f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80245f:	55                   	push   %ebp
  802460:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802462:	8b 45 08             	mov    0x8(%ebp),%eax
  802465:	6a 00                	push   $0x0
  802467:	ff 75 14             	pushl  0x14(%ebp)
  80246a:	ff 75 10             	pushl  0x10(%ebp)
  80246d:	ff 75 0c             	pushl  0xc(%ebp)
  802470:	50                   	push   %eax
  802471:	6a 19                	push   $0x19
  802473:	e8 6e fd ff ff       	call   8021e6 <syscall>
  802478:	83 c4 18             	add    $0x18,%esp
}
  80247b:	c9                   	leave  
  80247c:	c3                   	ret    

0080247d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80247d:	55                   	push   %ebp
  80247e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802480:	8b 45 08             	mov    0x8(%ebp),%eax
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	50                   	push   %eax
  80248c:	6a 1a                	push   $0x1a
  80248e:	e8 53 fd ff ff       	call   8021e6 <syscall>
  802493:	83 c4 18             	add    $0x18,%esp
}
  802496:	90                   	nop
  802497:	c9                   	leave  
  802498:	c3                   	ret    

00802499 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802499:	55                   	push   %ebp
  80249a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80249c:	8b 45 08             	mov    0x8(%ebp),%eax
  80249f:	6a 00                	push   $0x0
  8024a1:	6a 00                	push   $0x0
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	50                   	push   %eax
  8024a8:	6a 1b                	push   $0x1b
  8024aa:	e8 37 fd ff ff       	call   8021e6 <syscall>
  8024af:	83 c4 18             	add    $0x18,%esp
}
  8024b2:	c9                   	leave  
  8024b3:	c3                   	ret    

008024b4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024b4:	55                   	push   %ebp
  8024b5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	6a 05                	push   $0x5
  8024c3:	e8 1e fd ff ff       	call   8021e6 <syscall>
  8024c8:	83 c4 18             	add    $0x18,%esp
}
  8024cb:	c9                   	leave  
  8024cc:	c3                   	ret    

008024cd <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024cd:	55                   	push   %ebp
  8024ce:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	6a 00                	push   $0x0
  8024d8:	6a 00                	push   $0x0
  8024da:	6a 06                	push   $0x6
  8024dc:	e8 05 fd ff ff       	call   8021e6 <syscall>
  8024e1:	83 c4 18             	add    $0x18,%esp
}
  8024e4:	c9                   	leave  
  8024e5:	c3                   	ret    

008024e6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024e6:	55                   	push   %ebp
  8024e7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	6a 00                	push   $0x0
  8024ef:	6a 00                	push   $0x0
  8024f1:	6a 00                	push   $0x0
  8024f3:	6a 07                	push   $0x7
  8024f5:	e8 ec fc ff ff       	call   8021e6 <syscall>
  8024fa:	83 c4 18             	add    $0x18,%esp
}
  8024fd:	c9                   	leave  
  8024fe:	c3                   	ret    

008024ff <sys_exit_env>:


void sys_exit_env(void)
{
  8024ff:	55                   	push   %ebp
  802500:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 00                	push   $0x0
  80250a:	6a 00                	push   $0x0
  80250c:	6a 1c                	push   $0x1c
  80250e:	e8 d3 fc ff ff       	call   8021e6 <syscall>
  802513:	83 c4 18             	add    $0x18,%esp
}
  802516:	90                   	nop
  802517:	c9                   	leave  
  802518:	c3                   	ret    

00802519 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802519:	55                   	push   %ebp
  80251a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	ff 75 10             	pushl  0x10(%ebp)
  802523:	ff 75 0c             	pushl  0xc(%ebp)
  802526:	ff 75 08             	pushl  0x8(%ebp)
  802529:	6a 13                	push   $0x13
  80252b:	e8 b6 fc ff ff       	call   8021e6 <syscall>
  802530:	83 c4 18             	add    $0x18,%esp
	return ;
  802533:	90                   	nop
}
  802534:	c9                   	leave  
  802535:	c3                   	ret    

00802536 <sys_rcr2>:
uint32 sys_rcr2()
{
  802536:	55                   	push   %ebp
  802537:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 1e                	push   $0x1e
  802545:	e8 9c fc ff ff       	call   8021e6 <syscall>
  80254a:	83 c4 18             	add    $0x18,%esp
}
  80254d:	c9                   	leave  
  80254e:	c3                   	ret    

0080254f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80254f:	55                   	push   %ebp
  802550:	89 e5                	mov    %esp,%ebp
  802552:	83 ec 04             	sub    $0x4,%esp
  802555:	8b 45 08             	mov    0x8(%ebp),%eax
  802558:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80255b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80255f:	6a 00                	push   $0x0
  802561:	6a 00                	push   $0x0
  802563:	6a 00                	push   $0x0
  802565:	6a 00                	push   $0x0
  802567:	50                   	push   %eax
  802568:	6a 1f                	push   $0x1f
  80256a:	e8 77 fc ff ff       	call   8021e6 <syscall>
  80256f:	83 c4 18             	add    $0x18,%esp
	return ;
  802572:	90                   	nop
}
  802573:	c9                   	leave  
  802574:	c3                   	ret    

00802575 <rsttst>:
void rsttst()
{
  802575:	55                   	push   %ebp
  802576:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802578:	6a 00                	push   $0x0
  80257a:	6a 00                	push   $0x0
  80257c:	6a 00                	push   $0x0
  80257e:	6a 00                	push   $0x0
  802580:	6a 00                	push   $0x0
  802582:	6a 21                	push   $0x21
  802584:	e8 5d fc ff ff       	call   8021e6 <syscall>
  802589:	83 c4 18             	add    $0x18,%esp
	return ;
  80258c:	90                   	nop
}
  80258d:	c9                   	leave  
  80258e:	c3                   	ret    

0080258f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80258f:	55                   	push   %ebp
  802590:	89 e5                	mov    %esp,%ebp
  802592:	83 ec 04             	sub    $0x4,%esp
  802595:	8b 45 14             	mov    0x14(%ebp),%eax
  802598:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80259b:	8b 55 18             	mov    0x18(%ebp),%edx
  80259e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025a2:	52                   	push   %edx
  8025a3:	50                   	push   %eax
  8025a4:	ff 75 10             	pushl  0x10(%ebp)
  8025a7:	ff 75 0c             	pushl  0xc(%ebp)
  8025aa:	ff 75 08             	pushl  0x8(%ebp)
  8025ad:	6a 20                	push   $0x20
  8025af:	e8 32 fc ff ff       	call   8021e6 <syscall>
  8025b4:	83 c4 18             	add    $0x18,%esp
	return ;
  8025b7:	90                   	nop
}
  8025b8:	c9                   	leave  
  8025b9:	c3                   	ret    

008025ba <chktst>:
void chktst(uint32 n)
{
  8025ba:	55                   	push   %ebp
  8025bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 00                	push   $0x0
  8025c1:	6a 00                	push   $0x0
  8025c3:	6a 00                	push   $0x0
  8025c5:	ff 75 08             	pushl  0x8(%ebp)
  8025c8:	6a 22                	push   $0x22
  8025ca:	e8 17 fc ff ff       	call   8021e6 <syscall>
  8025cf:	83 c4 18             	add    $0x18,%esp
	return ;
  8025d2:	90                   	nop
}
  8025d3:	c9                   	leave  
  8025d4:	c3                   	ret    

008025d5 <inctst>:

void inctst()
{
  8025d5:	55                   	push   %ebp
  8025d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 23                	push   $0x23
  8025e4:	e8 fd fb ff ff       	call   8021e6 <syscall>
  8025e9:	83 c4 18             	add    $0x18,%esp
	return ;
  8025ec:	90                   	nop
}
  8025ed:	c9                   	leave  
  8025ee:	c3                   	ret    

008025ef <gettst>:
uint32 gettst()
{
  8025ef:	55                   	push   %ebp
  8025f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	6a 24                	push   $0x24
  8025fe:	e8 e3 fb ff ff       	call   8021e6 <syscall>
  802603:	83 c4 18             	add    $0x18,%esp
}
  802606:	c9                   	leave  
  802607:	c3                   	ret    

00802608 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802608:	55                   	push   %ebp
  802609:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80260b:	6a 00                	push   $0x0
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 25                	push   $0x25
  802617:	e8 ca fb ff ff       	call   8021e6 <syscall>
  80261c:	83 c4 18             	add    $0x18,%esp
  80261f:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802624:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802629:	c9                   	leave  
  80262a:	c3                   	ret    

0080262b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80262b:	55                   	push   %ebp
  80262c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80262e:	8b 45 08             	mov    0x8(%ebp),%eax
  802631:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802636:	6a 00                	push   $0x0
  802638:	6a 00                	push   $0x0
  80263a:	6a 00                	push   $0x0
  80263c:	6a 00                	push   $0x0
  80263e:	ff 75 08             	pushl  0x8(%ebp)
  802641:	6a 26                	push   $0x26
  802643:	e8 9e fb ff ff       	call   8021e6 <syscall>
  802648:	83 c4 18             	add    $0x18,%esp
	return ;
  80264b:	90                   	nop
}
  80264c:	c9                   	leave  
  80264d:	c3                   	ret    

0080264e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80264e:	55                   	push   %ebp
  80264f:	89 e5                	mov    %esp,%ebp
  802651:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802652:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802655:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802658:	8b 55 0c             	mov    0xc(%ebp),%edx
  80265b:	8b 45 08             	mov    0x8(%ebp),%eax
  80265e:	6a 00                	push   $0x0
  802660:	53                   	push   %ebx
  802661:	51                   	push   %ecx
  802662:	52                   	push   %edx
  802663:	50                   	push   %eax
  802664:	6a 27                	push   $0x27
  802666:	e8 7b fb ff ff       	call   8021e6 <syscall>
  80266b:	83 c4 18             	add    $0x18,%esp
}
  80266e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802671:	c9                   	leave  
  802672:	c3                   	ret    

00802673 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802673:	55                   	push   %ebp
  802674:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802676:	8b 55 0c             	mov    0xc(%ebp),%edx
  802679:	8b 45 08             	mov    0x8(%ebp),%eax
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	52                   	push   %edx
  802683:	50                   	push   %eax
  802684:	6a 28                	push   $0x28
  802686:	e8 5b fb ff ff       	call   8021e6 <syscall>
  80268b:	83 c4 18             	add    $0x18,%esp
}
  80268e:	c9                   	leave  
  80268f:	c3                   	ret    

00802690 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802690:	55                   	push   %ebp
  802691:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802693:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802696:	8b 55 0c             	mov    0xc(%ebp),%edx
  802699:	8b 45 08             	mov    0x8(%ebp),%eax
  80269c:	6a 00                	push   $0x0
  80269e:	51                   	push   %ecx
  80269f:	ff 75 10             	pushl  0x10(%ebp)
  8026a2:	52                   	push   %edx
  8026a3:	50                   	push   %eax
  8026a4:	6a 29                	push   $0x29
  8026a6:	e8 3b fb ff ff       	call   8021e6 <syscall>
  8026ab:	83 c4 18             	add    $0x18,%esp
}
  8026ae:	c9                   	leave  
  8026af:	c3                   	ret    

008026b0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026b0:	55                   	push   %ebp
  8026b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	ff 75 10             	pushl  0x10(%ebp)
  8026ba:	ff 75 0c             	pushl  0xc(%ebp)
  8026bd:	ff 75 08             	pushl  0x8(%ebp)
  8026c0:	6a 12                	push   $0x12
  8026c2:	e8 1f fb ff ff       	call   8021e6 <syscall>
  8026c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ca:	90                   	nop
}
  8026cb:	c9                   	leave  
  8026cc:	c3                   	ret    

008026cd <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026cd:	55                   	push   %ebp
  8026ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 00                	push   $0x0
  8026da:	6a 00                	push   $0x0
  8026dc:	52                   	push   %edx
  8026dd:	50                   	push   %eax
  8026de:	6a 2a                	push   $0x2a
  8026e0:	e8 01 fb ff ff       	call   8021e6 <syscall>
  8026e5:	83 c4 18             	add    $0x18,%esp
	return;
  8026e8:	90                   	nop
}
  8026e9:	c9                   	leave  
  8026ea:	c3                   	ret    

008026eb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026eb:	55                   	push   %ebp
  8026ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 2b                	push   $0x2b
  8026fa:	e8 e7 fa ff ff       	call   8021e6 <syscall>
  8026ff:	83 c4 18             	add    $0x18,%esp
}
  802702:	c9                   	leave  
  802703:	c3                   	ret    

00802704 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802704:	55                   	push   %ebp
  802705:	89 e5                	mov    %esp,%ebp
  802707:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80270a:	83 ec 04             	sub    $0x4,%esp
  80270d:	68 58 3e 80 00       	push   $0x803e58
  802712:	68 0a 01 00 00       	push   $0x10a
  802717:	68 68 3e 80 00       	push   $0x803e68
  80271c:	e8 35 e1 ff ff       	call   800856 <_panic>

00802721 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802721:	55                   	push   %ebp
  802722:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	ff 75 0c             	pushl  0xc(%ebp)
  80272d:	ff 75 08             	pushl  0x8(%ebp)
  802730:	6a 33                	push   $0x33
  802732:	e8 af fa ff ff       	call   8021e6 <syscall>
  802737:	83 c4 18             	add    $0x18,%esp
	return;
  80273a:	90                   	nop
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	ff 75 0c             	pushl  0xc(%ebp)
  802749:	ff 75 08             	pushl  0x8(%ebp)
  80274c:	6a 34                	push   $0x34
  80274e:	e8 93 fa ff ff       	call   8021e6 <syscall>
  802753:	83 c4 18             	add    $0x18,%esp
	return ;
  802756:	90                   	nop
}
  802757:	c9                   	leave  
  802758:	c3                   	ret    

00802759 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802759:	55                   	push   %ebp
  80275a:	89 e5                	mov    %esp,%ebp
  80275c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80275f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802766:	eb 36                	jmp    80279e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802768:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80276b:	c1 e0 04             	shl    $0x4,%eax
  80276e:	05 60 40 80 00       	add    $0x804060,%eax
  802773:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802779:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277c:	c1 e0 04             	shl    $0x4,%eax
  80277f:	05 64 40 80 00       	add    $0x804064,%eax
  802784:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80278a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80278d:	c1 e0 04             	shl    $0x4,%eax
  802790:	05 6c 40 80 00       	add    $0x80406c,%eax
  802795:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80279b:	ff 45 fc             	incl   -0x4(%ebp)
  80279e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027a2:	7e c4                	jle    802768 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027a4:	90                   	nop
  8027a5:	c9                   	leave  
  8027a6:	c3                   	ret    

008027a7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027a7:	55                   	push   %ebp
  8027a8:	89 e5                	mov    %esp,%ebp
  8027aa:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027ad:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027b4:	eb 24                	jmp    8027da <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b9:	c1 e0 04             	shl    $0x4,%eax
  8027bc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027c1:	8b 00                	mov    (%eax),%eax
  8027c3:	83 ec 04             	sub    $0x4,%esp
  8027c6:	50                   	push   %eax
  8027c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8027ca:	68 78 3e 80 00       	push   $0x803e78
  8027cf:	e8 50 e3 ff ff       	call   800b24 <cprintf>
  8027d4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027d7:	ff 45 f4             	incl   -0xc(%ebp)
  8027da:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027de:	7e d6                	jle    8027b6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027e0:	90                   	nop
  8027e1:	c9                   	leave  
  8027e2:	c3                   	ret    

008027e3 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8027e3:	55                   	push   %ebp
  8027e4:	89 e5                	mov    %esp,%ebp
  8027e6:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8027e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ec:	83 e8 0a             	sub    $0xa,%eax
  8027ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8027f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8027f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027fb:	8a 00                	mov    (%eax),%al
  8027fd:	0f b6 c0             	movzbl %al,%eax
  802800:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802803:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802806:	ba 01 00 00 00       	mov    $0x1,%edx
  80280b:	88 c1                	mov    %al,%cl
  80280d:	d3 e2                	shl    %cl,%edx
  80280f:	89 d0                	mov    %edx,%eax

}
  802811:	c9                   	leave  
  802812:	c3                   	ret    

00802813 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802813:	55                   	push   %ebp
  802814:	89 e5                	mov    %esp,%ebp
  802816:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802819:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80281d:	75 0a                	jne    802829 <alloc_block+0x16>
  80281f:	b8 00 00 00 00       	mov    $0x0,%eax
  802824:	e9 9e 04 00 00       	jmp    802cc7 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802829:	8b 45 08             	mov    0x8(%ebp),%eax
  80282c:	83 c0 0a             	add    $0xa,%eax
  80282f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802832:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802839:	eb 1e                	jmp    802859 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80283b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283e:	ba 01 00 00 00       	mov    $0x1,%edx
  802843:	88 c1                	mov    %al,%cl
  802845:	d3 e2                	shl    %cl,%edx
  802847:	89 d0                	mov    %edx,%eax
  802849:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80284c:	72 08                	jb     802856 <alloc_block+0x43>
			level=i;
  80284e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802851:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802854:	eb 09                	jmp    80285f <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802856:	ff 45 f0             	incl   -0x10(%ebp)
  802859:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80285d:	7e dc                	jle    80283b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80285f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802866:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802869:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80286c:	eb 23                	jmp    802891 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80286e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802871:	c1 e0 04             	shl    $0x4,%eax
  802874:	05 6c 40 80 00       	add    $0x80406c,%eax
  802879:	8b 00                	mov    (%eax),%eax
  80287b:	85 c0                	test   %eax,%eax
  80287d:	74 0f                	je     80288e <alloc_block+0x7b>
			found = 1;
  80287f:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802886:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802889:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80288c:	eb 09                	jmp    802897 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80288e:	ff 45 e4             	incl   -0x1c(%ebp)
  802891:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802895:	7e d7                	jle    80286e <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802897:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80289b:	0f 85 4e 03 00 00    	jne    802bef <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8028a1:	e8 f3 f2 ff ff       	call   801b99 <create_buddy_space>
  8028a6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8028a9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8028ad:	75 0a                	jne    8028b9 <alloc_block+0xa6>
  8028af:	b8 00 00 00 00       	mov    $0x0,%eax
  8028b4:	e9 0e 04 00 00       	jmp    802cc7 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8028b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028bc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8028bf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028c2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028c5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028c8:	05 00 08 00 00       	add    $0x800,%eax
  8028cd:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8028d0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028d3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8028d6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028d9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8028dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028e0:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8028e3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028e6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8028ea:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028ed:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8028f0:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8028f4:	75 14                	jne    80290a <alloc_block+0xf7>
  8028f6:	83 ec 04             	sub    $0x4,%esp
  8028f9:	68 88 3e 80 00       	push   $0x803e88
  8028fe:	6a 5a                	push   $0x5a
  802900:	68 ab 3e 80 00       	push   $0x803eab
  802905:	e8 4c df ff ff       	call   800856 <_panic>
  80290a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802910:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802913:	89 50 02             	mov    %edx,0x2(%eax)
  802916:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802919:	8b 40 02             	mov    0x2(%eax),%eax
  80291c:	85 c0                	test   %eax,%eax
  80291e:	74 0d                	je     80292d <alloc_block+0x11a>
  802920:	a1 10 41 80 00       	mov    0x804110,%eax
  802925:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802928:	89 50 06             	mov    %edx,0x6(%eax)
  80292b:	eb 08                	jmp    802935 <alloc_block+0x122>
  80292d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802930:	a3 14 41 80 00       	mov    %eax,0x804114
  802935:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802938:	a3 10 41 80 00       	mov    %eax,0x804110
  80293d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802940:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802947:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80294c:	40                   	inc    %eax
  80294d:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802952:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802956:	75 14                	jne    80296c <alloc_block+0x159>
  802958:	83 ec 04             	sub    $0x4,%esp
  80295b:	68 88 3e 80 00       	push   $0x803e88
  802960:	6a 5b                	push   $0x5b
  802962:	68 ab 3e 80 00       	push   $0x803eab
  802967:	e8 ea de ff ff       	call   800856 <_panic>
  80296c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802972:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802975:	89 50 02             	mov    %edx,0x2(%eax)
  802978:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80297b:	8b 40 02             	mov    0x2(%eax),%eax
  80297e:	85 c0                	test   %eax,%eax
  802980:	74 0d                	je     80298f <alloc_block+0x17c>
  802982:	a1 10 41 80 00       	mov    0x804110,%eax
  802987:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80298a:	89 50 06             	mov    %edx,0x6(%eax)
  80298d:	eb 08                	jmp    802997 <alloc_block+0x184>
  80298f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802992:	a3 14 41 80 00       	mov    %eax,0x804114
  802997:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80299a:	a3 10 41 80 00       	mov    %eax,0x804110
  80299f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029a2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029a9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8029ae:	40                   	inc    %eax
  8029af:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8029b4:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8029bb:	e9 2f 02 00 00       	jmp    802bef <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8029c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029c3:	c1 e0 04             	shl    $0x4,%eax
  8029c6:	05 60 40 80 00       	add    $0x804060,%eax
  8029cb:	8b 00                	mov    (%eax),%eax
  8029cd:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8029d0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8029d4:	75 14                	jne    8029ea <alloc_block+0x1d7>
  8029d6:	83 ec 04             	sub    $0x4,%esp
  8029d9:	68 c3 3e 80 00       	push   $0x803ec3
  8029de:	6a 62                	push   $0x62
  8029e0:	68 ab 3e 80 00       	push   $0x803eab
  8029e5:	e8 6c de ff ff       	call   800856 <_panic>
  8029ea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029ed:	8b 40 02             	mov    0x2(%eax),%eax
  8029f0:	85 c0                	test   %eax,%eax
  8029f2:	74 11                	je     802a05 <alloc_block+0x1f2>
  8029f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029f7:	8b 40 02             	mov    0x2(%eax),%eax
  8029fa:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8029fd:	8b 52 06             	mov    0x6(%edx),%edx
  802a00:	89 50 06             	mov    %edx,0x6(%eax)
  802a03:	eb 14                	jmp    802a19 <alloc_block+0x206>
  802a05:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a08:	8b 40 06             	mov    0x6(%eax),%eax
  802a0b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a0e:	c1 e2 04             	shl    $0x4,%edx
  802a11:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a17:	89 02                	mov    %eax,(%edx)
  802a19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a1c:	8b 40 06             	mov    0x6(%eax),%eax
  802a1f:	85 c0                	test   %eax,%eax
  802a21:	74 11                	je     802a34 <alloc_block+0x221>
  802a23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a26:	8b 40 06             	mov    0x6(%eax),%eax
  802a29:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a2c:	8b 52 02             	mov    0x2(%edx),%edx
  802a2f:	89 50 02             	mov    %edx,0x2(%eax)
  802a32:	eb 14                	jmp    802a48 <alloc_block+0x235>
  802a34:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a37:	8b 40 02             	mov    0x2(%eax),%eax
  802a3a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a3d:	c1 e2 04             	shl    $0x4,%edx
  802a40:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a46:	89 02                	mov    %eax,(%edx)
  802a48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a4b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a52:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a55:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a5f:	c1 e0 04             	shl    $0x4,%eax
  802a62:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a67:	8b 00                	mov    (%eax),%eax
  802a69:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a6f:	c1 e0 04             	shl    $0x4,%eax
  802a72:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a77:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802a79:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a7c:	48                   	dec    %eax
  802a7d:	ba 01 00 00 00       	mov    $0x1,%edx
  802a82:	88 c1                	mov    %al,%cl
  802a84:	d3 e2                	shl    %cl,%edx
  802a86:	89 d0                	mov    %edx,%eax
  802a88:	89 c2                	mov    %eax,%edx
  802a8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a8d:	31 d0                	xor    %edx,%eax
  802a8f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802a92:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a95:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802a98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a9b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a9e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802aa1:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802aa3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802aa6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802aaa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aad:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ab1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ab4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ab7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aba:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802abc:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802ac0:	75 14                	jne    802ad6 <alloc_block+0x2c3>
  802ac2:	83 ec 04             	sub    $0x4,%esp
  802ac5:	68 88 3e 80 00       	push   $0x803e88
  802aca:	6a 69                	push   $0x69
  802acc:	68 ab 3e 80 00       	push   $0x803eab
  802ad1:	e8 80 dd ff ff       	call   800856 <_panic>
  802ad6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ad9:	48                   	dec    %eax
  802ada:	c1 e0 04             	shl    $0x4,%eax
  802add:	05 60 40 80 00       	add    $0x804060,%eax
  802ae2:	8b 10                	mov    (%eax),%edx
  802ae4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ae7:	89 50 02             	mov    %edx,0x2(%eax)
  802aea:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802aed:	8b 40 02             	mov    0x2(%eax),%eax
  802af0:	85 c0                	test   %eax,%eax
  802af2:	74 16                	je     802b0a <alloc_block+0x2f7>
  802af4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802af7:	48                   	dec    %eax
  802af8:	c1 e0 04             	shl    $0x4,%eax
  802afb:	05 60 40 80 00       	add    $0x804060,%eax
  802b00:	8b 00                	mov    (%eax),%eax
  802b02:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802b05:	89 50 06             	mov    %edx,0x6(%eax)
  802b08:	eb 12                	jmp    802b1c <alloc_block+0x309>
  802b0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b0d:	48                   	dec    %eax
  802b0e:	c1 e0 04             	shl    $0x4,%eax
  802b11:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b17:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b1a:	89 02                	mov    %eax,(%edx)
  802b1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1f:	48                   	dec    %eax
  802b20:	c1 e0 04             	shl    $0x4,%eax
  802b23:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b29:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b2c:	89 02                	mov    %eax,(%edx)
  802b2e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b31:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b3b:	48                   	dec    %eax
  802b3c:	89 c2                	mov    %eax,%edx
  802b3e:	c1 e2 04             	shl    $0x4,%edx
  802b41:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b47:	8b 12                	mov    (%edx),%edx
  802b49:	42                   	inc    %edx
  802b4a:	c1 e0 04             	shl    $0x4,%eax
  802b4d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b52:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b54:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b58:	75 14                	jne    802b6e <alloc_block+0x35b>
  802b5a:	83 ec 04             	sub    $0x4,%esp
  802b5d:	68 88 3e 80 00       	push   $0x803e88
  802b62:	6a 6a                	push   $0x6a
  802b64:	68 ab 3e 80 00       	push   $0x803eab
  802b69:	e8 e8 dc ff ff       	call   800856 <_panic>
  802b6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b71:	48                   	dec    %eax
  802b72:	c1 e0 04             	shl    $0x4,%eax
  802b75:	05 60 40 80 00       	add    $0x804060,%eax
  802b7a:	8b 10                	mov    (%eax),%edx
  802b7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7f:	89 50 02             	mov    %edx,0x2(%eax)
  802b82:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b85:	8b 40 02             	mov    0x2(%eax),%eax
  802b88:	85 c0                	test   %eax,%eax
  802b8a:	74 16                	je     802ba2 <alloc_block+0x38f>
  802b8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b8f:	48                   	dec    %eax
  802b90:	c1 e0 04             	shl    $0x4,%eax
  802b93:	05 60 40 80 00       	add    $0x804060,%eax
  802b98:	8b 00                	mov    (%eax),%eax
  802b9a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b9d:	89 50 06             	mov    %edx,0x6(%eax)
  802ba0:	eb 12                	jmp    802bb4 <alloc_block+0x3a1>
  802ba2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba5:	48                   	dec    %eax
  802ba6:	c1 e0 04             	shl    $0x4,%eax
  802ba9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802baf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb2:	89 02                	mov    %eax,(%edx)
  802bb4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb7:	48                   	dec    %eax
  802bb8:	c1 e0 04             	shl    $0x4,%eax
  802bbb:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bc1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc4:	89 02                	mov    %eax,(%edx)
  802bc6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd3:	48                   	dec    %eax
  802bd4:	89 c2                	mov    %eax,%edx
  802bd6:	c1 e2 04             	shl    $0x4,%edx
  802bd9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bdf:	8b 12                	mov    (%edx),%edx
  802be1:	42                   	inc    %edx
  802be2:	c1 e0 04             	shl    $0x4,%eax
  802be5:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bea:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802bec:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802bef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf5:	0f 87 c5 fd ff ff    	ja     8029c0 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802bfb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfe:	c1 e0 04             	shl    $0x4,%eax
  802c01:	05 60 40 80 00       	add    $0x804060,%eax
  802c06:	8b 00                	mov    (%eax),%eax
  802c08:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802c0b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802c0f:	75 14                	jne    802c25 <alloc_block+0x412>
  802c11:	83 ec 04             	sub    $0x4,%esp
  802c14:	68 c3 3e 80 00       	push   $0x803ec3
  802c19:	6a 6e                	push   $0x6e
  802c1b:	68 ab 3e 80 00       	push   $0x803eab
  802c20:	e8 31 dc ff ff       	call   800856 <_panic>
  802c25:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c28:	8b 40 02             	mov    0x2(%eax),%eax
  802c2b:	85 c0                	test   %eax,%eax
  802c2d:	74 11                	je     802c40 <alloc_block+0x42d>
  802c2f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c32:	8b 40 02             	mov    0x2(%eax),%eax
  802c35:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c38:	8b 52 06             	mov    0x6(%edx),%edx
  802c3b:	89 50 06             	mov    %edx,0x6(%eax)
  802c3e:	eb 14                	jmp    802c54 <alloc_block+0x441>
  802c40:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c43:	8b 40 06             	mov    0x6(%eax),%eax
  802c46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c49:	c1 e2 04             	shl    $0x4,%edx
  802c4c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c52:	89 02                	mov    %eax,(%edx)
  802c54:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c57:	8b 40 06             	mov    0x6(%eax),%eax
  802c5a:	85 c0                	test   %eax,%eax
  802c5c:	74 11                	je     802c6f <alloc_block+0x45c>
  802c5e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c61:	8b 40 06             	mov    0x6(%eax),%eax
  802c64:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c67:	8b 52 02             	mov    0x2(%edx),%edx
  802c6a:	89 50 02             	mov    %edx,0x2(%eax)
  802c6d:	eb 14                	jmp    802c83 <alloc_block+0x470>
  802c6f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c72:	8b 40 02             	mov    0x2(%eax),%eax
  802c75:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c78:	c1 e2 04             	shl    $0x4,%edx
  802c7b:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c81:	89 02                	mov    %eax,(%edx)
  802c83:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c86:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c90:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c9a:	c1 e0 04             	shl    $0x4,%eax
  802c9d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ca2:	8b 00                	mov    (%eax),%eax
  802ca4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ca7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802caa:	c1 e0 04             	shl    $0x4,%eax
  802cad:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cb2:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802cb4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cb7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802cbb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cbe:	83 c0 0a             	add    $0xa,%eax
  802cc1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802cc4:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802cc7:	c9                   	leave  
  802cc8:	c3                   	ret    

00802cc9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802cc9:	55                   	push   %ebp
  802cca:	89 e5                	mov    %esp,%ebp
  802ccc:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd2:	83 e8 0a             	sub    $0xa,%eax
  802cd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802cd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802cde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ce1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ce5:	e9 1a 01 00 00       	jmp    802e04 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802cea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ced:	83 c0 0a             	add    $0xa,%eax
  802cf0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802cf3:	ff 75 ec             	pushl  -0x14(%ebp)
  802cf6:	e8 e8 fa ff ff       	call   8027e3 <get_block_size>
  802cfb:	83 c4 04             	add    $0x4,%esp
  802cfe:	33 45 f4             	xor    -0xc(%ebp),%eax
  802d01:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802d04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d07:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802d0a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d0d:	8a 40 01             	mov    0x1(%eax),%al
  802d10:	3c 01                	cmp    $0x1,%al
  802d12:	0f 85 f9 00 00 00    	jne    802e11 <free_block+0x148>
  802d18:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d1b:	8a 10                	mov    (%eax),%dl
  802d1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d20:	8a 00                	mov    (%eax),%al
  802d22:	38 c2                	cmp    %al,%dl
  802d24:	0f 85 e7 00 00 00    	jne    802e11 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d2a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d2d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d30:	73 06                	jae    802d38 <free_block+0x6f>
  802d32:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d35:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d38:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d3c:	75 17                	jne    802d55 <free_block+0x8c>
  802d3e:	83 ec 04             	sub    $0x4,%esp
  802d41:	68 c3 3e 80 00       	push   $0x803ec3
  802d46:	68 83 00 00 00       	push   $0x83
  802d4b:	68 ab 3e 80 00       	push   $0x803eab
  802d50:	e8 01 db ff ff       	call   800856 <_panic>
  802d55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d58:	8b 40 02             	mov    0x2(%eax),%eax
  802d5b:	85 c0                	test   %eax,%eax
  802d5d:	74 11                	je     802d70 <free_block+0xa7>
  802d5f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d62:	8b 40 02             	mov    0x2(%eax),%eax
  802d65:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d68:	8b 52 06             	mov    0x6(%edx),%edx
  802d6b:	89 50 06             	mov    %edx,0x6(%eax)
  802d6e:	eb 19                	jmp    802d89 <free_block+0xc0>
  802d70:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d73:	8a 00                	mov    (%eax),%al
  802d75:	0f b6 d0             	movzbl %al,%edx
  802d78:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d7b:	8b 40 06             	mov    0x6(%eax),%eax
  802d7e:	c1 e2 04             	shl    $0x4,%edx
  802d81:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d87:	89 02                	mov    %eax,(%edx)
  802d89:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d8c:	8b 40 06             	mov    0x6(%eax),%eax
  802d8f:	85 c0                	test   %eax,%eax
  802d91:	74 11                	je     802da4 <free_block+0xdb>
  802d93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d96:	8b 40 06             	mov    0x6(%eax),%eax
  802d99:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d9c:	8b 52 02             	mov    0x2(%edx),%edx
  802d9f:	89 50 02             	mov    %edx,0x2(%eax)
  802da2:	eb 19                	jmp    802dbd <free_block+0xf4>
  802da4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da7:	8a 00                	mov    (%eax),%al
  802da9:	0f b6 d0             	movzbl %al,%edx
  802dac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802daf:	8b 40 02             	mov    0x2(%eax),%eax
  802db2:	c1 e2 04             	shl    $0x4,%edx
  802db5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802dbb:	89 02                	mov    %eax,(%edx)
  802dbd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dc7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dd1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dd4:	8a 00                	mov    (%eax),%al
  802dd6:	0f b6 c0             	movzbl %al,%eax
  802dd9:	89 c2                	mov    %eax,%edx
  802ddb:	c1 e2 04             	shl    $0x4,%edx
  802dde:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802de4:	8b 12                	mov    (%edx),%edx
  802de6:	4a                   	dec    %edx
  802de7:	c1 e0 04             	shl    $0x4,%eax
  802dea:	05 6c 40 80 00       	add    $0x80406c,%eax
  802def:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802df1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802df7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dfa:	8a 00                	mov    (%eax),%al
  802dfc:	8d 50 01             	lea    0x1(%eax),%edx
  802dff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e02:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e07:	8a 00                	mov    (%eax),%al
  802e09:	3c 0b                	cmp    $0xb,%al
  802e0b:	0f 86 d9 fe ff ff    	jbe    802cea <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802e11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e14:	8a 00                	mov    (%eax),%al
  802e16:	3c 0b                	cmp    $0xb,%al
  802e18:	76 1c                	jbe    802e36 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1d:	83 c0 0a             	add    $0xa,%eax
  802e20:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e23:	83 ec 0c             	sub    $0xc,%esp
  802e26:	ff 75 e0             	pushl  -0x20(%ebp)
  802e29:	e8 b5 ed ff ff       	call   801be3 <delete_buddy_space>
  802e2e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e31:	e9 af 00 00 00       	jmp    802ee5 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e36:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e3a:	75 17                	jne    802e53 <free_block+0x18a>
  802e3c:	83 ec 04             	sub    $0x4,%esp
  802e3f:	68 88 3e 80 00       	push   $0x803e88
  802e44:	68 8d 00 00 00       	push   $0x8d
  802e49:	68 ab 3e 80 00       	push   $0x803eab
  802e4e:	e8 03 da ff ff       	call   800856 <_panic>
  802e53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e56:	8a 00                	mov    (%eax),%al
  802e58:	0f b6 c0             	movzbl %al,%eax
  802e5b:	c1 e0 04             	shl    $0x4,%eax
  802e5e:	05 60 40 80 00       	add    $0x804060,%eax
  802e63:	8b 10                	mov    (%eax),%edx
  802e65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e68:	89 50 02             	mov    %edx,0x2(%eax)
  802e6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e6e:	8b 40 02             	mov    0x2(%eax),%eax
  802e71:	85 c0                	test   %eax,%eax
  802e73:	74 1a                	je     802e8f <free_block+0x1c6>
  802e75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e78:	8a 00                	mov    (%eax),%al
  802e7a:	0f b6 c0             	movzbl %al,%eax
  802e7d:	c1 e0 04             	shl    $0x4,%eax
  802e80:	05 60 40 80 00       	add    $0x804060,%eax
  802e85:	8b 00                	mov    (%eax),%eax
  802e87:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e8a:	89 50 06             	mov    %edx,0x6(%eax)
  802e8d:	eb 16                	jmp    802ea5 <free_block+0x1dc>
  802e8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e92:	8a 00                	mov    (%eax),%al
  802e94:	0f b6 c0             	movzbl %al,%eax
  802e97:	c1 e0 04             	shl    $0x4,%eax
  802e9a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ea0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea3:	89 02                	mov    %eax,(%edx)
  802ea5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea8:	8a 00                	mov    (%eax),%al
  802eaa:	0f b6 c0             	movzbl %al,%eax
  802ead:	c1 e0 04             	shl    $0x4,%eax
  802eb0:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802eb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb9:	89 02                	mov    %eax,(%edx)
  802ebb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ebe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ec5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec8:	8a 00                	mov    (%eax),%al
  802eca:	0f b6 c0             	movzbl %al,%eax
  802ecd:	89 c2                	mov    %eax,%edx
  802ecf:	c1 e2 04             	shl    $0x4,%edx
  802ed2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ed8:	8b 12                	mov    (%edx),%edx
  802eda:	42                   	inc    %edx
  802edb:	c1 e0 04             	shl    $0x4,%eax
  802ede:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ee3:	89 10                	mov    %edx,(%eax)
}
  802ee5:	90                   	nop
  802ee6:	c9                   	leave  
  802ee7:	c3                   	ret    

00802ee8 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ee8:	55                   	push   %ebp
  802ee9:	89 e5                	mov    %esp,%ebp
  802eeb:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802eee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ef2:	75 13                	jne    802f07 <realloc_block+0x1f>
  802ef4:	83 ec 0c             	sub    $0xc,%esp
  802ef7:	ff 75 0c             	pushl  0xc(%ebp)
  802efa:	e8 14 f9 ff ff       	call   802813 <alloc_block>
  802eff:	83 c4 10             	add    $0x10,%esp
  802f02:	e9 a7 03 00 00       	jmp    8032ae <realloc_block+0x3c6>
	if(newSize==0){
  802f07:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802f0b:	75 18                	jne    802f25 <realloc_block+0x3d>
		free_block(va);
  802f0d:	83 ec 0c             	sub    $0xc,%esp
  802f10:	ff 75 08             	pushl  0x8(%ebp)
  802f13:	e8 b1 fd ff ff       	call   802cc9 <free_block>
  802f18:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802f1b:	b8 00 00 00 00       	mov    $0x0,%eax
  802f20:	e9 89 03 00 00       	jmp    8032ae <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802f25:	8b 45 08             	mov    0x8(%ebp),%eax
  802f28:	83 e8 0a             	sub    $0xa,%eax
  802f2b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802f2e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f31:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802f34:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f37:	83 c0 0a             	add    $0xa,%eax
  802f3a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802f3d:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802f44:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802f4b:	eb 1e                	jmp    802f6b <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802f4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f50:	ba 01 00 00 00       	mov    $0x1,%edx
  802f55:	88 c1                	mov    %al,%cl
  802f57:	d3 e2                	shl    %cl,%edx
  802f59:	89 d0                	mov    %edx,%eax
  802f5b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802f5e:	72 08                	jb     802f68 <realloc_block+0x80>
			needed_level=i;
  802f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f63:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802f66:	eb 09                	jmp    802f71 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802f68:	ff 45 f0             	incl   -0x10(%ebp)
  802f6b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802f6f:	7e dc                	jle    802f4d <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802f71:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802f75:	75 0a                	jne    802f81 <realloc_block+0x99>
  802f77:	b8 00 00 00 00       	mov    $0x0,%eax
  802f7c:	e9 2d 03 00 00       	jmp    8032ae <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802f81:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f84:	8a 00                	mov    (%eax),%al
  802f86:	0f b6 c0             	movzbl %al,%eax
  802f89:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f8c:	0f 8c 0b 01 00 00    	jl     80309d <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802f92:	e9 ed 00 00 00       	jmp    803084 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802f97:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f9a:	8a 00                	mov    (%eax),%al
  802f9c:	0f b6 c0             	movzbl %al,%eax
  802f9f:	48                   	dec    %eax
  802fa0:	ba 01 00 00 00       	mov    $0x1,%edx
  802fa5:	88 c1                	mov    %al,%cl
  802fa7:	d3 e2                	shl    %cl,%edx
  802fa9:	89 d0                	mov    %edx,%eax
  802fab:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802fae:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802fb1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fb4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802fb7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fba:	8a 00                	mov    (%eax),%al
  802fbc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc2:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802fc4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc7:	8a 10                	mov    (%eax),%dl
  802fc9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fcc:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802fce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fd1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802fd5:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802fd9:	75 17                	jne    802ff2 <realloc_block+0x10a>
  802fdb:	83 ec 04             	sub    $0x4,%esp
  802fde:	68 88 3e 80 00       	push   $0x803e88
  802fe3:	68 b4 00 00 00       	push   $0xb4
  802fe8:	68 ab 3e 80 00       	push   $0x803eab
  802fed:	e8 64 d8 ff ff       	call   800856 <_panic>
  802ff2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ff5:	8a 00                	mov    (%eax),%al
  802ff7:	0f b6 c0             	movzbl %al,%eax
  802ffa:	c1 e0 04             	shl    $0x4,%eax
  802ffd:	05 60 40 80 00       	add    $0x804060,%eax
  803002:	8b 10                	mov    (%eax),%edx
  803004:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803007:	89 50 02             	mov    %edx,0x2(%eax)
  80300a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80300d:	8b 40 02             	mov    0x2(%eax),%eax
  803010:	85 c0                	test   %eax,%eax
  803012:	74 1a                	je     80302e <realloc_block+0x146>
  803014:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803017:	8a 00                	mov    (%eax),%al
  803019:	0f b6 c0             	movzbl %al,%eax
  80301c:	c1 e0 04             	shl    $0x4,%eax
  80301f:	05 60 40 80 00       	add    $0x804060,%eax
  803024:	8b 00                	mov    (%eax),%eax
  803026:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803029:	89 50 06             	mov    %edx,0x6(%eax)
  80302c:	eb 16                	jmp    803044 <realloc_block+0x15c>
  80302e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803031:	8a 00                	mov    (%eax),%al
  803033:	0f b6 c0             	movzbl %al,%eax
  803036:	c1 e0 04             	shl    $0x4,%eax
  803039:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80303f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803042:	89 02                	mov    %eax,(%edx)
  803044:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803047:	8a 00                	mov    (%eax),%al
  803049:	0f b6 c0             	movzbl %al,%eax
  80304c:	c1 e0 04             	shl    $0x4,%eax
  80304f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  803055:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803058:	89 02                	mov    %eax,(%edx)
  80305a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80305d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803064:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803067:	8a 00                	mov    (%eax),%al
  803069:	0f b6 c0             	movzbl %al,%eax
  80306c:	89 c2                	mov    %eax,%edx
  80306e:	c1 e2 04             	shl    $0x4,%edx
  803071:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  803077:	8b 12                	mov    (%edx),%edx
  803079:	42                   	inc    %edx
  80307a:	c1 e0 04             	shl    $0x4,%eax
  80307d:	05 6c 40 80 00       	add    $0x80406c,%eax
  803082:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803084:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803087:	8a 00                	mov    (%eax),%al
  803089:	0f b6 c0             	movzbl %al,%eax
  80308c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80308f:	0f 8f 02 ff ff ff    	jg     802f97 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803095:	8b 45 08             	mov    0x8(%ebp),%eax
  803098:	e9 11 02 00 00       	jmp    8032ae <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80309d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8030a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	0f b6 c0             	movzbl %al,%eax
  8030ab:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8030ae:	eb 42                	jmp    8030f2 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8030b0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8030b8:	88 c1                	mov    %al,%cl
  8030ba:	d3 e2                	shl    %cl,%edx
  8030bc:	89 d0                	mov    %edx,%eax
  8030be:	33 45 ec             	xor    -0x14(%ebp),%eax
  8030c1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8030c4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030c7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8030ca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030cd:	8a 40 01             	mov    0x1(%eax),%al
  8030d0:	3c 01                	cmp    $0x1,%al
  8030d2:	75 26                	jne    8030fa <realloc_block+0x212>
  8030d4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	0f b6 c0             	movzbl %al,%eax
  8030dc:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8030df:	75 19                	jne    8030fa <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8030e1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030e4:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8030e7:	73 06                	jae    8030ef <realloc_block+0x207>
  8030e9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030ec:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8030ef:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8030f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030f5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030f8:	7c b6                	jl     8030b0 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8030fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030fd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803100:	0f 85 56 01 00 00    	jne    80325c <realloc_block+0x374>
		check_address=address;
  803106:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803109:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80310c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80310f:	8a 00                	mov    (%eax),%al
  803111:	0f b6 c0             	movzbl %al,%eax
  803114:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803117:	e9 e4 00 00 00       	jmp    803200 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80311c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80311f:	ba 01 00 00 00       	mov    $0x1,%edx
  803124:	88 c1                	mov    %al,%cl
  803126:	d3 e2                	shl    %cl,%edx
  803128:	89 d0                	mov    %edx,%eax
  80312a:	33 45 ec             	xor    -0x14(%ebp),%eax
  80312d:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803130:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803133:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803136:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80313a:	75 17                	jne    803153 <realloc_block+0x26b>
  80313c:	83 ec 04             	sub    $0x4,%esp
  80313f:	68 c3 3e 80 00       	push   $0x803ec3
  803144:	68 ca 00 00 00       	push   $0xca
  803149:	68 ab 3e 80 00       	push   $0x803eab
  80314e:	e8 03 d7 ff ff       	call   800856 <_panic>
  803153:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803156:	8b 40 02             	mov    0x2(%eax),%eax
  803159:	85 c0                	test   %eax,%eax
  80315b:	74 11                	je     80316e <realloc_block+0x286>
  80315d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803160:	8b 40 02             	mov    0x2(%eax),%eax
  803163:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803166:	8b 52 06             	mov    0x6(%edx),%edx
  803169:	89 50 06             	mov    %edx,0x6(%eax)
  80316c:	eb 19                	jmp    803187 <realloc_block+0x29f>
  80316e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803171:	8a 00                	mov    (%eax),%al
  803173:	0f b6 d0             	movzbl %al,%edx
  803176:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803179:	8b 40 06             	mov    0x6(%eax),%eax
  80317c:	c1 e2 04             	shl    $0x4,%edx
  80317f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  803185:	89 02                	mov    %eax,(%edx)
  803187:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80318a:	8b 40 06             	mov    0x6(%eax),%eax
  80318d:	85 c0                	test   %eax,%eax
  80318f:	74 11                	je     8031a2 <realloc_block+0x2ba>
  803191:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803194:	8b 40 06             	mov    0x6(%eax),%eax
  803197:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80319a:	8b 52 02             	mov    0x2(%edx),%edx
  80319d:	89 50 02             	mov    %edx,0x2(%eax)
  8031a0:	eb 19                	jmp    8031bb <realloc_block+0x2d3>
  8031a2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031a5:	8a 00                	mov    (%eax),%al
  8031a7:	0f b6 d0             	movzbl %al,%edx
  8031aa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031ad:	8b 40 02             	mov    0x2(%eax),%eax
  8031b0:	c1 e2 04             	shl    $0x4,%edx
  8031b3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8031b9:	89 02                	mov    %eax,(%edx)
  8031bb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031be:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031c5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031c8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031cf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031d2:	8a 00                	mov    (%eax),%al
  8031d4:	0f b6 c0             	movzbl %al,%eax
  8031d7:	89 c2                	mov    %eax,%edx
  8031d9:	c1 e2 04             	shl    $0x4,%edx
  8031dc:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8031e2:	8b 12                	mov    (%edx),%edx
  8031e4:	4a                   	dec    %edx
  8031e5:	c1 e0 04             	shl    $0x4,%eax
  8031e8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8031ed:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8031ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031f2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8031f5:	73 06                	jae    8031fd <realloc_block+0x315>
  8031f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8031fd:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803200:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803203:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803206:	0f 8c 10 ff ff ff    	jl     80311c <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80320c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80320f:	83 c0 0a             	add    $0xa,%eax
  803212:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803215:	8b 45 08             	mov    0x8(%ebp),%eax
  803218:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80321b:	74 23                	je     803240 <realloc_block+0x358>
  80321d:	83 ec 0c             	sub    $0xc,%esp
  803220:	ff 75 08             	pushl  0x8(%ebp)
  803223:	e8 bb f5 ff ff       	call   8027e3 <get_block_size>
  803228:	83 c4 10             	add    $0x10,%esp
  80322b:	83 e8 0a             	sub    $0xa,%eax
  80322e:	83 ec 04             	sub    $0x4,%esp
  803231:	50                   	push   %eax
  803232:	ff 75 08             	pushl  0x8(%ebp)
  803235:	ff 75 c0             	pushl  -0x40(%ebp)
  803238:	e8 c9 e2 ff ff       	call   801506 <memmove>
  80323d:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803240:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803243:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803246:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803249:	88 c2                	mov    %al,%dl
  80324b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80324e:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803250:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803253:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803257:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80325a:	eb 52                	jmp    8032ae <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80325c:	83 ec 0c             	sub    $0xc,%esp
  80325f:	ff 75 0c             	pushl  0xc(%ebp)
  803262:	e8 ac f5 ff ff       	call   802813 <alloc_block>
  803267:	83 c4 10             	add    $0x10,%esp
  80326a:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80326d:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803271:	74 36                	je     8032a9 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803273:	83 ec 0c             	sub    $0xc,%esp
  803276:	ff 75 08             	pushl  0x8(%ebp)
  803279:	e8 65 f5 ff ff       	call   8027e3 <get_block_size>
  80327e:	83 c4 10             	add    $0x10,%esp
  803281:	83 e8 0a             	sub    $0xa,%eax
  803284:	83 ec 04             	sub    $0x4,%esp
  803287:	50                   	push   %eax
  803288:	ff 75 08             	pushl  0x8(%ebp)
  80328b:	ff 75 b8             	pushl  -0x48(%ebp)
  80328e:	e8 fb e1 ff ff       	call   80148e <memcpy>
  803293:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803296:	83 ec 0c             	sub    $0xc,%esp
  803299:	ff 75 08             	pushl  0x8(%ebp)
  80329c:	e8 28 fa ff ff       	call   802cc9 <free_block>
  8032a1:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8032a4:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8032a7:	eb 05                	jmp    8032ae <realloc_block+0x3c6>
	}
	return NULL;
  8032a9:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8032ae:	c9                   	leave  
  8032af:	c3                   	ret    

008032b0 <__udivdi3>:
  8032b0:	55                   	push   %ebp
  8032b1:	57                   	push   %edi
  8032b2:	56                   	push   %esi
  8032b3:	53                   	push   %ebx
  8032b4:	83 ec 1c             	sub    $0x1c,%esp
  8032b7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8032bb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8032bf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032c3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8032c7:	89 ca                	mov    %ecx,%edx
  8032c9:	89 f8                	mov    %edi,%eax
  8032cb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8032cf:	85 f6                	test   %esi,%esi
  8032d1:	75 2d                	jne    803300 <__udivdi3+0x50>
  8032d3:	39 cf                	cmp    %ecx,%edi
  8032d5:	77 65                	ja     80333c <__udivdi3+0x8c>
  8032d7:	89 fd                	mov    %edi,%ebp
  8032d9:	85 ff                	test   %edi,%edi
  8032db:	75 0b                	jne    8032e8 <__udivdi3+0x38>
  8032dd:	b8 01 00 00 00       	mov    $0x1,%eax
  8032e2:	31 d2                	xor    %edx,%edx
  8032e4:	f7 f7                	div    %edi
  8032e6:	89 c5                	mov    %eax,%ebp
  8032e8:	31 d2                	xor    %edx,%edx
  8032ea:	89 c8                	mov    %ecx,%eax
  8032ec:	f7 f5                	div    %ebp
  8032ee:	89 c1                	mov    %eax,%ecx
  8032f0:	89 d8                	mov    %ebx,%eax
  8032f2:	f7 f5                	div    %ebp
  8032f4:	89 cf                	mov    %ecx,%edi
  8032f6:	89 fa                	mov    %edi,%edx
  8032f8:	83 c4 1c             	add    $0x1c,%esp
  8032fb:	5b                   	pop    %ebx
  8032fc:	5e                   	pop    %esi
  8032fd:	5f                   	pop    %edi
  8032fe:	5d                   	pop    %ebp
  8032ff:	c3                   	ret    
  803300:	39 ce                	cmp    %ecx,%esi
  803302:	77 28                	ja     80332c <__udivdi3+0x7c>
  803304:	0f bd fe             	bsr    %esi,%edi
  803307:	83 f7 1f             	xor    $0x1f,%edi
  80330a:	75 40                	jne    80334c <__udivdi3+0x9c>
  80330c:	39 ce                	cmp    %ecx,%esi
  80330e:	72 0a                	jb     80331a <__udivdi3+0x6a>
  803310:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803314:	0f 87 9e 00 00 00    	ja     8033b8 <__udivdi3+0x108>
  80331a:	b8 01 00 00 00       	mov    $0x1,%eax
  80331f:	89 fa                	mov    %edi,%edx
  803321:	83 c4 1c             	add    $0x1c,%esp
  803324:	5b                   	pop    %ebx
  803325:	5e                   	pop    %esi
  803326:	5f                   	pop    %edi
  803327:	5d                   	pop    %ebp
  803328:	c3                   	ret    
  803329:	8d 76 00             	lea    0x0(%esi),%esi
  80332c:	31 ff                	xor    %edi,%edi
  80332e:	31 c0                	xor    %eax,%eax
  803330:	89 fa                	mov    %edi,%edx
  803332:	83 c4 1c             	add    $0x1c,%esp
  803335:	5b                   	pop    %ebx
  803336:	5e                   	pop    %esi
  803337:	5f                   	pop    %edi
  803338:	5d                   	pop    %ebp
  803339:	c3                   	ret    
  80333a:	66 90                	xchg   %ax,%ax
  80333c:	89 d8                	mov    %ebx,%eax
  80333e:	f7 f7                	div    %edi
  803340:	31 ff                	xor    %edi,%edi
  803342:	89 fa                	mov    %edi,%edx
  803344:	83 c4 1c             	add    $0x1c,%esp
  803347:	5b                   	pop    %ebx
  803348:	5e                   	pop    %esi
  803349:	5f                   	pop    %edi
  80334a:	5d                   	pop    %ebp
  80334b:	c3                   	ret    
  80334c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803351:	89 eb                	mov    %ebp,%ebx
  803353:	29 fb                	sub    %edi,%ebx
  803355:	89 f9                	mov    %edi,%ecx
  803357:	d3 e6                	shl    %cl,%esi
  803359:	89 c5                	mov    %eax,%ebp
  80335b:	88 d9                	mov    %bl,%cl
  80335d:	d3 ed                	shr    %cl,%ebp
  80335f:	89 e9                	mov    %ebp,%ecx
  803361:	09 f1                	or     %esi,%ecx
  803363:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803367:	89 f9                	mov    %edi,%ecx
  803369:	d3 e0                	shl    %cl,%eax
  80336b:	89 c5                	mov    %eax,%ebp
  80336d:	89 d6                	mov    %edx,%esi
  80336f:	88 d9                	mov    %bl,%cl
  803371:	d3 ee                	shr    %cl,%esi
  803373:	89 f9                	mov    %edi,%ecx
  803375:	d3 e2                	shl    %cl,%edx
  803377:	8b 44 24 08          	mov    0x8(%esp),%eax
  80337b:	88 d9                	mov    %bl,%cl
  80337d:	d3 e8                	shr    %cl,%eax
  80337f:	09 c2                	or     %eax,%edx
  803381:	89 d0                	mov    %edx,%eax
  803383:	89 f2                	mov    %esi,%edx
  803385:	f7 74 24 0c          	divl   0xc(%esp)
  803389:	89 d6                	mov    %edx,%esi
  80338b:	89 c3                	mov    %eax,%ebx
  80338d:	f7 e5                	mul    %ebp
  80338f:	39 d6                	cmp    %edx,%esi
  803391:	72 19                	jb     8033ac <__udivdi3+0xfc>
  803393:	74 0b                	je     8033a0 <__udivdi3+0xf0>
  803395:	89 d8                	mov    %ebx,%eax
  803397:	31 ff                	xor    %edi,%edi
  803399:	e9 58 ff ff ff       	jmp    8032f6 <__udivdi3+0x46>
  80339e:	66 90                	xchg   %ax,%ax
  8033a0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8033a4:	89 f9                	mov    %edi,%ecx
  8033a6:	d3 e2                	shl    %cl,%edx
  8033a8:	39 c2                	cmp    %eax,%edx
  8033aa:	73 e9                	jae    803395 <__udivdi3+0xe5>
  8033ac:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8033af:	31 ff                	xor    %edi,%edi
  8033b1:	e9 40 ff ff ff       	jmp    8032f6 <__udivdi3+0x46>
  8033b6:	66 90                	xchg   %ax,%ax
  8033b8:	31 c0                	xor    %eax,%eax
  8033ba:	e9 37 ff ff ff       	jmp    8032f6 <__udivdi3+0x46>
  8033bf:	90                   	nop

008033c0 <__umoddi3>:
  8033c0:	55                   	push   %ebp
  8033c1:	57                   	push   %edi
  8033c2:	56                   	push   %esi
  8033c3:	53                   	push   %ebx
  8033c4:	83 ec 1c             	sub    $0x1c,%esp
  8033c7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8033cb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8033cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8033d3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8033d7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8033db:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8033df:	89 f3                	mov    %esi,%ebx
  8033e1:	89 fa                	mov    %edi,%edx
  8033e3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033e7:	89 34 24             	mov    %esi,(%esp)
  8033ea:	85 c0                	test   %eax,%eax
  8033ec:	75 1a                	jne    803408 <__umoddi3+0x48>
  8033ee:	39 f7                	cmp    %esi,%edi
  8033f0:	0f 86 a2 00 00 00    	jbe    803498 <__umoddi3+0xd8>
  8033f6:	89 c8                	mov    %ecx,%eax
  8033f8:	89 f2                	mov    %esi,%edx
  8033fa:	f7 f7                	div    %edi
  8033fc:	89 d0                	mov    %edx,%eax
  8033fe:	31 d2                	xor    %edx,%edx
  803400:	83 c4 1c             	add    $0x1c,%esp
  803403:	5b                   	pop    %ebx
  803404:	5e                   	pop    %esi
  803405:	5f                   	pop    %edi
  803406:	5d                   	pop    %ebp
  803407:	c3                   	ret    
  803408:	39 f0                	cmp    %esi,%eax
  80340a:	0f 87 ac 00 00 00    	ja     8034bc <__umoddi3+0xfc>
  803410:	0f bd e8             	bsr    %eax,%ebp
  803413:	83 f5 1f             	xor    $0x1f,%ebp
  803416:	0f 84 ac 00 00 00    	je     8034c8 <__umoddi3+0x108>
  80341c:	bf 20 00 00 00       	mov    $0x20,%edi
  803421:	29 ef                	sub    %ebp,%edi
  803423:	89 fe                	mov    %edi,%esi
  803425:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803429:	89 e9                	mov    %ebp,%ecx
  80342b:	d3 e0                	shl    %cl,%eax
  80342d:	89 d7                	mov    %edx,%edi
  80342f:	89 f1                	mov    %esi,%ecx
  803431:	d3 ef                	shr    %cl,%edi
  803433:	09 c7                	or     %eax,%edi
  803435:	89 e9                	mov    %ebp,%ecx
  803437:	d3 e2                	shl    %cl,%edx
  803439:	89 14 24             	mov    %edx,(%esp)
  80343c:	89 d8                	mov    %ebx,%eax
  80343e:	d3 e0                	shl    %cl,%eax
  803440:	89 c2                	mov    %eax,%edx
  803442:	8b 44 24 08          	mov    0x8(%esp),%eax
  803446:	d3 e0                	shl    %cl,%eax
  803448:	89 44 24 04          	mov    %eax,0x4(%esp)
  80344c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803450:	89 f1                	mov    %esi,%ecx
  803452:	d3 e8                	shr    %cl,%eax
  803454:	09 d0                	or     %edx,%eax
  803456:	d3 eb                	shr    %cl,%ebx
  803458:	89 da                	mov    %ebx,%edx
  80345a:	f7 f7                	div    %edi
  80345c:	89 d3                	mov    %edx,%ebx
  80345e:	f7 24 24             	mull   (%esp)
  803461:	89 c6                	mov    %eax,%esi
  803463:	89 d1                	mov    %edx,%ecx
  803465:	39 d3                	cmp    %edx,%ebx
  803467:	0f 82 87 00 00 00    	jb     8034f4 <__umoddi3+0x134>
  80346d:	0f 84 91 00 00 00    	je     803504 <__umoddi3+0x144>
  803473:	8b 54 24 04          	mov    0x4(%esp),%edx
  803477:	29 f2                	sub    %esi,%edx
  803479:	19 cb                	sbb    %ecx,%ebx
  80347b:	89 d8                	mov    %ebx,%eax
  80347d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803481:	d3 e0                	shl    %cl,%eax
  803483:	89 e9                	mov    %ebp,%ecx
  803485:	d3 ea                	shr    %cl,%edx
  803487:	09 d0                	or     %edx,%eax
  803489:	89 e9                	mov    %ebp,%ecx
  80348b:	d3 eb                	shr    %cl,%ebx
  80348d:	89 da                	mov    %ebx,%edx
  80348f:	83 c4 1c             	add    $0x1c,%esp
  803492:	5b                   	pop    %ebx
  803493:	5e                   	pop    %esi
  803494:	5f                   	pop    %edi
  803495:	5d                   	pop    %ebp
  803496:	c3                   	ret    
  803497:	90                   	nop
  803498:	89 fd                	mov    %edi,%ebp
  80349a:	85 ff                	test   %edi,%edi
  80349c:	75 0b                	jne    8034a9 <__umoddi3+0xe9>
  80349e:	b8 01 00 00 00       	mov    $0x1,%eax
  8034a3:	31 d2                	xor    %edx,%edx
  8034a5:	f7 f7                	div    %edi
  8034a7:	89 c5                	mov    %eax,%ebp
  8034a9:	89 f0                	mov    %esi,%eax
  8034ab:	31 d2                	xor    %edx,%edx
  8034ad:	f7 f5                	div    %ebp
  8034af:	89 c8                	mov    %ecx,%eax
  8034b1:	f7 f5                	div    %ebp
  8034b3:	89 d0                	mov    %edx,%eax
  8034b5:	e9 44 ff ff ff       	jmp    8033fe <__umoddi3+0x3e>
  8034ba:	66 90                	xchg   %ax,%ax
  8034bc:	89 c8                	mov    %ecx,%eax
  8034be:	89 f2                	mov    %esi,%edx
  8034c0:	83 c4 1c             	add    $0x1c,%esp
  8034c3:	5b                   	pop    %ebx
  8034c4:	5e                   	pop    %esi
  8034c5:	5f                   	pop    %edi
  8034c6:	5d                   	pop    %ebp
  8034c7:	c3                   	ret    
  8034c8:	3b 04 24             	cmp    (%esp),%eax
  8034cb:	72 06                	jb     8034d3 <__umoddi3+0x113>
  8034cd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8034d1:	77 0f                	ja     8034e2 <__umoddi3+0x122>
  8034d3:	89 f2                	mov    %esi,%edx
  8034d5:	29 f9                	sub    %edi,%ecx
  8034d7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8034db:	89 14 24             	mov    %edx,(%esp)
  8034de:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8034e2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8034e6:	8b 14 24             	mov    (%esp),%edx
  8034e9:	83 c4 1c             	add    $0x1c,%esp
  8034ec:	5b                   	pop    %ebx
  8034ed:	5e                   	pop    %esi
  8034ee:	5f                   	pop    %edi
  8034ef:	5d                   	pop    %ebp
  8034f0:	c3                   	ret    
  8034f1:	8d 76 00             	lea    0x0(%esi),%esi
  8034f4:	2b 04 24             	sub    (%esp),%eax
  8034f7:	19 fa                	sbb    %edi,%edx
  8034f9:	89 d1                	mov    %edx,%ecx
  8034fb:	89 c6                	mov    %eax,%esi
  8034fd:	e9 71 ff ff ff       	jmp    803473 <__umoddi3+0xb3>
  803502:	66 90                	xchg   %ax,%ax
  803504:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803508:	72 ea                	jb     8034f4 <__umoddi3+0x134>
  80350a:	89 d9                	mov    %ebx,%ecx
  80350c:	e9 62 ff ff ff       	jmp    803473 <__umoddi3+0xb3>
