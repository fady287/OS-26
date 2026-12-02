
obj/user/sc_qs_noleak:     file format elf32-i386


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
  800031:	e8 b1 05 00 00       	call   8005e7 <libmain>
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
		int NumOfElements = 200000 ;
  800041:	c7 45 f4 40 0d 03 00 	movl   $0x30d40,-0xc(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800048:	e8 f6 21 00 00       	call   802243 <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 60 31 80 00       	push   $0x803160
  800055:	e8 bc 0a 00 00       	call   800b16 <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 62 31 80 00       	push   $0x803162
  800065:	e8 ac 0a 00 00       	call   800b16 <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 7b 31 80 00       	push   $0x80317b
  800075:	e8 9c 0a 00 00       	call   800b16 <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 62 31 80 00       	push   $0x803162
  800085:	e8 8c 0a 00 00       	call   800b16 <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 60 31 80 00       	push   $0x803160
  800095:	e8 7c 0a 00 00       	call   800b16 <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 94 31 80 00       	push   $0x803194
  8000a8:	e8 69 0a 00 00       	call   800b16 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 b8 31 80 00       	push   $0x8031b8
  8000b8:	e8 59 0a 00 00       	call   800b16 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 da 31 80 00       	push   $0x8031da
  8000c8:	e8 49 0a 00 00       	call   800b16 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 e8 31 80 00       	push   $0x8031e8
  8000d8:	e8 39 0a 00 00       	call   800b16 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 f7 31 80 00       	push   $0x8031f7
  8000e8:	e8 29 0a 00 00       	call   800b16 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 07 32 80 00       	push   $0x803207
  8000f8:	e8 19 0a 00 00       	call   800b16 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
				Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
				cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 94 04 00 00       	call   8005a5 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 87 04 00 00       	call   8005a5 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		}
		sys_unlock_cons();
  800133:	e8 25 21 00 00       	call   80225d <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 c1 1a 00 00       	call   801c08 <malloc>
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
  800169:	e8 f2 02 00 00       	call   800460 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f4             	pushl  -0xc(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 10 03 00 00       	call   800491 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f4             	pushl  -0xc(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 32 03 00 00       	call   8004c6 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f4             	pushl  -0xc(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 1f 03 00 00       	call   8004c6 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001aa:	83 ec 08             	sub    $0x8,%esp
  8001ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8001b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b3:	e8 ed 00 00 00       	call   8002a5 <QuickSort>
  8001b8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bb:	e8 83 20 00 00       	call   802243 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 10 32 80 00       	push   $0x803210
  8001c8:	e8 49 09 00 00       	call   800b16 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001d0:	e8 88 20 00 00       	call   80225d <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8001db:	ff 75 ec             	pushl  -0x14(%ebp)
  8001de:	e8 d3 01 00 00       	call   8003b6 <CheckSorted>
  8001e3:	83 c4 10             	add    $0x10,%esp
  8001e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ed:	75 14                	jne    800203 <_main+0x1cb>
  8001ef:	83 ec 04             	sub    $0x4,%esp
  8001f2:	68 44 32 80 00       	push   $0x803244
  8001f7:	6a 4c                	push   $0x4c
  8001f9:	68 66 32 80 00       	push   $0x803266
  8001fe:	e8 45 06 00 00       	call   800848 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 3b 20 00 00       	call   802243 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 7c 32 80 00       	push   $0x80327c
  800210:	e8 01 09 00 00       	call   800b16 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 b0 32 80 00       	push   $0x8032b0
  800220:	e8 f1 08 00 00       	call   800b16 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 e4 32 80 00       	push   $0x8032e4
  800230:	e8 e1 08 00 00       	call   800b16 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800238:	e8 20 20 00 00       	call   80225d <sys_unlock_cons>

		}

		free(Elements) ;
  80023d:	83 ec 0c             	sub    $0xc,%esp
  800240:	ff 75 ec             	pushl  -0x14(%ebp)
  800243:	e8 06 1c 00 00       	call   801e4e <free>
  800248:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024b:	e8 f3 1f 00 00       	call   802243 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 16 33 80 00       	push   $0x803316
  800258:	e8 b9 08 00 00       	call   800b16 <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800260:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
			cputchar(Chose);
  800264:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	50                   	push   %eax
  80026c:	e8 34 03 00 00       	call   8005a5 <cputchar>
  800271:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800274:	83 ec 0c             	sub    $0xc,%esp
  800277:	6a 0a                	push   $0xa
  800279:	e8 27 03 00 00       	call   8005a5 <cputchar>
  80027e:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	6a 0a                	push   $0xa
  800286:	e8 1a 03 00 00       	call   8005a5 <cputchar>
  80028b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80028e:	e8 ca 1f 00 00       	call   80225d <sys_unlock_cons>

	} while (Chose == 'y');
  800293:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800297:	0f 84 a4 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80029d:	e8 21 23 00 00       	call   8025c3 <inctst>
}
  8002a2:	90                   	nop
  8002a3:	c9                   	leave  
  8002a4:	c3                   	ret    

008002a5 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002a5:	55                   	push   %ebp
  8002a6:	89 e5                	mov    %esp,%ebp
  8002a8:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002ae:	48                   	dec    %eax
  8002af:	50                   	push   %eax
  8002b0:	6a 00                	push   $0x0
  8002b2:	ff 75 0c             	pushl  0xc(%ebp)
  8002b5:	ff 75 08             	pushl  0x8(%ebp)
  8002b8:	e8 06 00 00 00       	call   8002c3 <QSort>
  8002bd:	83 c4 10             	add    $0x10,%esp
}
  8002c0:	90                   	nop
  8002c1:	c9                   	leave  
  8002c2:	c3                   	ret    

008002c3 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002c3:	55                   	push   %ebp
  8002c4:	89 e5                	mov    %esp,%ebp
  8002c6:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8002cc:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002cf:	0f 8d de 00 00 00    	jge    8003b3 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8002d8:	40                   	inc    %eax
  8002d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8002df:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002e2:	e9 80 00 00 00       	jmp    800367 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002e7:	ff 45 f4             	incl   -0xc(%ebp)
  8002ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002ed:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002f0:	7f 2b                	jg     80031d <QSort+0x5a>
  8002f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ff:	01 d0                	add    %edx,%eax
  800301:	8b 10                	mov    (%eax),%edx
  800303:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800306:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80030d:	8b 45 08             	mov    0x8(%ebp),%eax
  800310:	01 c8                	add    %ecx,%eax
  800312:	8b 00                	mov    (%eax),%eax
  800314:	39 c2                	cmp    %eax,%edx
  800316:	7d cf                	jge    8002e7 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800318:	eb 03                	jmp    80031d <QSort+0x5a>
  80031a:	ff 4d f0             	decl   -0x10(%ebp)
  80031d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800320:	3b 45 10             	cmp    0x10(%ebp),%eax
  800323:	7e 26                	jle    80034b <QSort+0x88>
  800325:	8b 45 10             	mov    0x10(%ebp),%eax
  800328:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80032f:	8b 45 08             	mov    0x8(%ebp),%eax
  800332:	01 d0                	add    %edx,%eax
  800334:	8b 10                	mov    (%eax),%edx
  800336:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800339:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800340:	8b 45 08             	mov    0x8(%ebp),%eax
  800343:	01 c8                	add    %ecx,%eax
  800345:	8b 00                	mov    (%eax),%eax
  800347:	39 c2                	cmp    %eax,%edx
  800349:	7e cf                	jle    80031a <QSort+0x57>

		if (i <= j)
  80034b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80034e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800351:	7f 14                	jg     800367 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800353:	83 ec 04             	sub    $0x4,%esp
  800356:	ff 75 f0             	pushl  -0x10(%ebp)
  800359:	ff 75 f4             	pushl  -0xc(%ebp)
  80035c:	ff 75 08             	pushl  0x8(%ebp)
  80035f:	e8 a9 00 00 00       	call   80040d <Swap>
  800364:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800367:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80036a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80036d:	0f 8e 77 ff ff ff    	jle    8002ea <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800373:	83 ec 04             	sub    $0x4,%esp
  800376:	ff 75 f0             	pushl  -0x10(%ebp)
  800379:	ff 75 10             	pushl  0x10(%ebp)
  80037c:	ff 75 08             	pushl  0x8(%ebp)
  80037f:	e8 89 00 00 00       	call   80040d <Swap>
  800384:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  800387:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80038a:	48                   	dec    %eax
  80038b:	50                   	push   %eax
  80038c:	ff 75 10             	pushl  0x10(%ebp)
  80038f:	ff 75 0c             	pushl  0xc(%ebp)
  800392:	ff 75 08             	pushl  0x8(%ebp)
  800395:	e8 29 ff ff ff       	call   8002c3 <QSort>
  80039a:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  80039d:	ff 75 14             	pushl  0x14(%ebp)
  8003a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8003a3:	ff 75 0c             	pushl  0xc(%ebp)
  8003a6:	ff 75 08             	pushl  0x8(%ebp)
  8003a9:	e8 15 ff ff ff       	call   8002c3 <QSort>
  8003ae:	83 c4 10             	add    $0x10,%esp
  8003b1:	eb 01                	jmp    8003b4 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003b3:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003b4:	c9                   	leave  
  8003b5:	c3                   	ret    

008003b6 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003b6:	55                   	push   %ebp
  8003b7:	89 e5                	mov    %esp,%ebp
  8003b9:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003bc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003c3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003ca:	eb 33                	jmp    8003ff <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d9:	01 d0                	add    %edx,%eax
  8003db:	8b 10                	mov    (%eax),%edx
  8003dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003e0:	40                   	inc    %eax
  8003e1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003eb:	01 c8                	add    %ecx,%eax
  8003ed:	8b 00                	mov    (%eax),%eax
  8003ef:	39 c2                	cmp    %eax,%edx
  8003f1:	7e 09                	jle    8003fc <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003fa:	eb 0c                	jmp    800408 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003fc:	ff 45 f8             	incl   -0x8(%ebp)
  8003ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800402:	48                   	dec    %eax
  800403:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800406:	7f c4                	jg     8003cc <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800408:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80040b:	c9                   	leave  
  80040c:	c3                   	ret    

0080040d <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80040d:	55                   	push   %ebp
  80040e:	89 e5                	mov    %esp,%ebp
  800410:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800413:	8b 45 0c             	mov    0xc(%ebp),%eax
  800416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041d:	8b 45 08             	mov    0x8(%ebp),%eax
  800420:	01 d0                	add    %edx,%eax
  800422:	8b 00                	mov    (%eax),%eax
  800424:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800431:	8b 45 08             	mov    0x8(%ebp),%eax
  800434:	01 c2                	add    %eax,%edx
  800436:	8b 45 10             	mov    0x10(%ebp),%eax
  800439:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800440:	8b 45 08             	mov    0x8(%ebp),%eax
  800443:	01 c8                	add    %ecx,%eax
  800445:	8b 00                	mov    (%eax),%eax
  800447:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800449:	8b 45 10             	mov    0x10(%ebp),%eax
  80044c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800453:	8b 45 08             	mov    0x8(%ebp),%eax
  800456:	01 c2                	add    %eax,%edx
  800458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80045b:	89 02                	mov    %eax,(%edx)
}
  80045d:	90                   	nop
  80045e:	c9                   	leave  
  80045f:	c3                   	ret    

00800460 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800460:	55                   	push   %ebp
  800461:	89 e5                	mov    %esp,%ebp
  800463:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800466:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80046d:	eb 17                	jmp    800486 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80046f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800472:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800479:	8b 45 08             	mov    0x8(%ebp),%eax
  80047c:	01 c2                	add    %eax,%edx
  80047e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800481:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800483:	ff 45 fc             	incl   -0x4(%ebp)
  800486:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800489:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80048c:	7c e1                	jl     80046f <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80048e:	90                   	nop
  80048f:	c9                   	leave  
  800490:	c3                   	ret    

00800491 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800491:	55                   	push   %ebp
  800492:	89 e5                	mov    %esp,%ebp
  800494:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800497:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80049e:	eb 1b                	jmp    8004bb <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ad:	01 c2                	add    %eax,%edx
  8004af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b2:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004b5:	48                   	dec    %eax
  8004b6:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004b8:	ff 45 fc             	incl   -0x4(%ebp)
  8004bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004be:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004c1:	7c dd                	jl     8004a0 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004c3:	90                   	nop
  8004c4:	c9                   	leave  
  8004c5:	c3                   	ret    

008004c6 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004c6:	55                   	push   %ebp
  8004c7:	89 e5                	mov    %esp,%ebp
  8004c9:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004cc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004cf:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004d4:	f7 e9                	imul   %ecx
  8004d6:	c1 f9 1f             	sar    $0x1f,%ecx
  8004d9:	89 d0                	mov    %edx,%eax
  8004db:	29 c8                	sub    %ecx,%eax
  8004dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004e0:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004e4:	75 07                	jne    8004ed <InitializeSemiRandom+0x27>
		Repetition = 3;
  8004e6:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004f4:	eb 1e                	jmp    800514 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800500:	8b 45 08             	mov    0x8(%ebp),%eax
  800503:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800509:	99                   	cltd   
  80050a:	f7 7d f8             	idivl  -0x8(%ebp)
  80050d:	89 d0                	mov    %edx,%eax
  80050f:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800511:	ff 45 fc             	incl   -0x4(%ebp)
  800514:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800517:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80051a:	7c da                	jl     8004f6 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800525:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80052c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800533:	eb 42                	jmp    800577 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800535:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800538:	99                   	cltd   
  800539:	f7 7d f0             	idivl  -0x10(%ebp)
  80053c:	89 d0                	mov    %edx,%eax
  80053e:	85 c0                	test   %eax,%eax
  800540:	75 10                	jne    800552 <PrintElements+0x33>
			cprintf("\n");
  800542:	83 ec 0c             	sub    $0xc,%esp
  800545:	68 60 31 80 00       	push   $0x803160
  80054a:	e8 c7 05 00 00       	call   800b16 <cprintf>
  80054f:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 d0                	add    %edx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	83 ec 08             	sub    $0x8,%esp
  800566:	50                   	push   %eax
  800567:	68 34 33 80 00       	push   $0x803334
  80056c:	e8 a5 05 00 00       	call   800b16 <cprintf>
  800571:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800574:	ff 45 f4             	incl   -0xc(%ebp)
  800577:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057a:	48                   	dec    %eax
  80057b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80057e:	7f b5                	jg     800535 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800580:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800583:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	01 d0                	add    %edx,%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	83 ec 08             	sub    $0x8,%esp
  800594:	50                   	push   %eax
  800595:	68 39 33 80 00       	push   $0x803339
  80059a:	e8 77 05 00 00       	call   800b16 <cprintf>
  80059f:	83 c4 10             	add    $0x10,%esp

}
  8005a2:	90                   	nop
  8005a3:	c9                   	leave  
  8005a4:	c3                   	ret    

008005a5 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005a5:	55                   	push   %ebp
  8005a6:	89 e5                	mov    %esp,%ebp
  8005a8:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ae:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005b1:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005b5:	83 ec 0c             	sub    $0xc,%esp
  8005b8:	50                   	push   %eax
  8005b9:	e8 cd 1d 00 00       	call   80238b <sys_cputc>
  8005be:	83 c4 10             	add    $0x10,%esp
}
  8005c1:	90                   	nop
  8005c2:	c9                   	leave  
  8005c3:	c3                   	ret    

008005c4 <getchar>:


int
getchar(void)
{
  8005c4:	55                   	push   %ebp
  8005c5:	89 e5                	mov    %esp,%ebp
  8005c7:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005ca:	e8 5b 1c 00 00       	call   80222a <sys_cgetc>
  8005cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005d2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005d6:	74 f2                	je     8005ca <getchar+0x6>
	return c;
  8005d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005db:	c9                   	leave  
  8005dc:	c3                   	ret    

008005dd <iscons>:

int iscons(int fdnum)
{
  8005dd:	55                   	push   %ebp
  8005de:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005e0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005e5:	5d                   	pop    %ebp
  8005e6:	c3                   	ret    

008005e7 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005e7:	55                   	push   %ebp
  8005e8:	89 e5                	mov    %esp,%ebp
  8005ea:	57                   	push   %edi
  8005eb:	56                   	push   %esi
  8005ec:	53                   	push   %ebx
  8005ed:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005f3:	e8 c3 1e 00 00       	call   8024bb <sys_getenvindex>
  8005f8:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005fb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005fe:	89 d0                	mov    %edx,%eax
  800600:	c1 e0 03             	shl    $0x3,%eax
  800603:	01 d0                	add    %edx,%eax
  800605:	c1 e0 07             	shl    $0x7,%eax
  800608:	01 d0                	add    %edx,%eax
  80060a:	c1 e0 02             	shl    $0x2,%eax
  80060d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800612:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800617:	a1 24 40 80 00       	mov    0x804024,%eax
  80061c:	8a 40 18             	mov    0x18(%eax),%al
  80061f:	84 c0                	test   %al,%al
  800621:	74 0d                	je     800630 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800623:	a1 24 40 80 00       	mov    0x804024,%eax
  800628:	83 c0 18             	add    $0x18,%eax
  80062b:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800630:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800634:	7e 0a                	jle    800640 <libmain+0x59>
		binaryname = argv[0];
  800636:	8b 45 0c             	mov    0xc(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800640:	83 ec 08             	sub    $0x8,%esp
  800643:	ff 75 0c             	pushl  0xc(%ebp)
  800646:	ff 75 08             	pushl  0x8(%ebp)
  800649:	e8 ea f9 ff ff       	call   800038 <_main>
  80064e:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800651:	a1 00 40 80 00       	mov    0x804000,%eax
  800656:	85 c0                	test   %eax,%eax
  800658:	0f 84 b8 01 00 00    	je     800816 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80065e:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800664:	bb 7c 34 80 00       	mov    $0x80347c,%ebx
  800669:	ba 0e 00 00 00       	mov    $0xe,%edx
  80066e:	89 c7                	mov    %eax,%edi
  800670:	89 de                	mov    %ebx,%esi
  800672:	89 d1                	mov    %edx,%ecx
  800674:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800676:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80067c:	b9 56 00 00 00       	mov    $0x56,%ecx
  800681:	b0 00                	mov    $0x0,%al
  800683:	89 d7                	mov    %edx,%edi
  800685:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800687:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80068e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800691:	83 ec 08             	sub    $0x8,%esp
  800694:	50                   	push   %eax
  800695:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80069b:	50                   	push   %eax
  80069c:	e8 1a 20 00 00       	call   8026bb <sys_utilities>
  8006a1:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006a4:	e8 9a 1b 00 00       	call   802243 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006a9:	83 ec 0c             	sub    $0xc,%esp
  8006ac:	68 58 33 80 00       	push   $0x803358
  8006b1:	e8 60 04 00 00       	call   800b16 <cprintf>
  8006b6:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006bc:	85 c0                	test   %eax,%eax
  8006be:	74 58                	je     800718 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006c0:	e8 14 20 00 00       	call   8026d9 <sys_get_optimal_num_faults>
  8006c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006c8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ce:	bb e0 34 80 00       	mov    $0x8034e0,%ebx
  8006d3:	ba 11 00 00 00       	mov    $0x11,%edx
  8006d8:	89 c7                	mov    %eax,%edi
  8006da:	89 de                	mov    %ebx,%esi
  8006dc:	89 d1                	mov    %edx,%ecx
  8006de:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006e0:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006e3:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006e8:	b0 00                	mov    $0x0,%al
  8006ea:	89 d7                	mov    %edx,%edi
  8006ec:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	ff 75 dc             	pushl  -0x24(%ebp)
  8006f4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006fa:	50                   	push   %eax
  8006fb:	e8 bb 1f 00 00       	call   8026bb <sys_utilities>
  800700:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	ff 75 dc             	pushl  -0x24(%ebp)
  800709:	68 80 33 80 00       	push   $0x803380
  80070e:	e8 03 04 00 00       	call   800b16 <cprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	eb 59                	jmp    800771 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800718:	a1 24 40 80 00       	mov    0x804024,%eax
  80071d:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800723:	a1 24 40 80 00       	mov    0x804024,%eax
  800728:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80072e:	83 ec 04             	sub    $0x4,%esp
  800731:	52                   	push   %edx
  800732:	50                   	push   %eax
  800733:	68 a4 33 80 00       	push   $0x8033a4
  800738:	e8 d9 03 00 00       	call   800b16 <cprintf>
  80073d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80074b:	a1 24 40 80 00       	mov    0x804024,%eax
  800750:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800756:	a1 24 40 80 00       	mov    0x804024,%eax
  80075b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800761:	51                   	push   %ecx
  800762:	52                   	push   %edx
  800763:	50                   	push   %eax
  800764:	68 cc 33 80 00       	push   $0x8033cc
  800769:	e8 a8 03 00 00       	call   800b16 <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800771:	a1 24 40 80 00       	mov    0x804024,%eax
  800776:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	50                   	push   %eax
  800780:	68 24 34 80 00       	push   $0x803424
  800785:	e8 8c 03 00 00       	call   800b16 <cprintf>
  80078a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80078d:	83 ec 0c             	sub    $0xc,%esp
  800790:	68 38 34 80 00       	push   $0x803438
  800795:	e8 7c 03 00 00       	call   800b16 <cprintf>
  80079a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80079d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007a4:	eb 29                	jmp    8007cf <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007a6:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007ae:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007b4:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007b8:	83 ec 04             	sub    $0x4,%esp
  8007bb:	50                   	push   %eax
  8007bc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007bf:	68 4f 34 80 00       	push   $0x80344f
  8007c4:	e8 4d 03 00 00       	call   800b16 <cprintf>
  8007c9:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cc:	ff 45 e4             	incl   -0x1c(%ebp)
  8007cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007d3:	7e d1                	jle    8007a6 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007d5:	83 ec 0c             	sub    $0xc,%esp
  8007d8:	68 5e 34 80 00       	push   $0x80345e
  8007dd:	e8 34 03 00 00       	call   800b16 <cprintf>
  8007e2:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8007e5:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ea:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007f0:	83 ec 08             	sub    $0x8,%esp
  8007f3:	50                   	push   %eax
  8007f4:	68 62 34 80 00       	push   $0x803462
  8007f9:	e8 18 03 00 00       	call   800b16 <cprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800801:	83 ec 0c             	sub    $0xc,%esp
  800804:	68 58 33 80 00       	push   $0x803358
  800809:	e8 08 03 00 00       	call   800b16 <cprintf>
  80080e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800811:	e8 47 1a 00 00       	call   80225d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800816:	e8 1f 00 00 00       	call   80083a <exit>
}
  80081b:	90                   	nop
  80081c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80081f:	5b                   	pop    %ebx
  800820:	5e                   	pop    %esi
  800821:	5f                   	pop    %edi
  800822:	5d                   	pop    %ebp
  800823:	c3                   	ret    

00800824 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800824:	55                   	push   %ebp
  800825:	89 e5                	mov    %esp,%ebp
  800827:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80082a:	83 ec 0c             	sub    $0xc,%esp
  80082d:	6a 00                	push   $0x0
  80082f:	e8 53 1c 00 00       	call   802487 <sys_destroy_env>
  800834:	83 c4 10             	add    $0x10,%esp
}
  800837:	90                   	nop
  800838:	c9                   	leave  
  800839:	c3                   	ret    

0080083a <exit>:

void
exit(void)
{
  80083a:	55                   	push   %ebp
  80083b:	89 e5                	mov    %esp,%ebp
  80083d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800840:	e8 a8 1c 00 00       	call   8024ed <sys_exit_env>
}
  800845:	90                   	nop
  800846:	c9                   	leave  
  800847:	c3                   	ret    

00800848 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800848:	55                   	push   %ebp
  800849:	89 e5                	mov    %esp,%ebp
  80084b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80084e:	8d 45 10             	lea    0x10(%ebp),%eax
  800851:	83 c0 04             	add    $0x4,%eax
  800854:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800857:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  80085c:	85 c0                	test   %eax,%eax
  80085e:	74 16                	je     800876 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800860:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800865:	83 ec 08             	sub    $0x8,%esp
  800868:	50                   	push   %eax
  800869:	68 44 35 80 00       	push   $0x803544
  80086e:	e8 a3 02 00 00       	call   800b16 <cprintf>
  800873:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800876:	a1 04 40 80 00       	mov    0x804004,%eax
  80087b:	83 ec 0c             	sub    $0xc,%esp
  80087e:	ff 75 0c             	pushl  0xc(%ebp)
  800881:	ff 75 08             	pushl  0x8(%ebp)
  800884:	50                   	push   %eax
  800885:	68 4c 35 80 00       	push   $0x80354c
  80088a:	6a 74                	push   $0x74
  80088c:	e8 b2 02 00 00       	call   800b43 <cprintf_colored>
  800891:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800894:	8b 45 10             	mov    0x10(%ebp),%eax
  800897:	83 ec 08             	sub    $0x8,%esp
  80089a:	ff 75 f4             	pushl  -0xc(%ebp)
  80089d:	50                   	push   %eax
  80089e:	e8 04 02 00 00       	call   800aa7 <vcprintf>
  8008a3:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	6a 00                	push   $0x0
  8008ab:	68 74 35 80 00       	push   $0x803574
  8008b0:	e8 f2 01 00 00       	call   800aa7 <vcprintf>
  8008b5:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008b8:	e8 7d ff ff ff       	call   80083a <exit>

	// should not return here
	while (1) ;
  8008bd:	eb fe                	jmp    8008bd <_panic+0x75>

008008bf <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008bf:	55                   	push   %ebp
  8008c0:	89 e5                	mov    %esp,%ebp
  8008c2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008c5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ca:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008d3:	39 c2                	cmp    %eax,%edx
  8008d5:	74 14                	je     8008eb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008d7:	83 ec 04             	sub    $0x4,%esp
  8008da:	68 78 35 80 00       	push   $0x803578
  8008df:	6a 26                	push   $0x26
  8008e1:	68 c4 35 80 00       	push   $0x8035c4
  8008e6:	e8 5d ff ff ff       	call   800848 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008eb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008f2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8008f9:	e9 c5 00 00 00       	jmp    8009c3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8008fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800901:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	01 d0                	add    %edx,%eax
  80090d:	8b 00                	mov    (%eax),%eax
  80090f:	85 c0                	test   %eax,%eax
  800911:	75 08                	jne    80091b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800913:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800916:	e9 a5 00 00 00       	jmp    8009c0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80091b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800922:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800929:	eb 69                	jmp    800994 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80092b:	a1 24 40 80 00       	mov    0x804024,%eax
  800930:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800936:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800939:	89 d0                	mov    %edx,%eax
  80093b:	01 c0                	add    %eax,%eax
  80093d:	01 d0                	add    %edx,%eax
  80093f:	c1 e0 03             	shl    $0x3,%eax
  800942:	01 c8                	add    %ecx,%eax
  800944:	8a 40 04             	mov    0x4(%eax),%al
  800947:	84 c0                	test   %al,%al
  800949:	75 46                	jne    800991 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80094b:	a1 24 40 80 00       	mov    0x804024,%eax
  800950:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800956:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800959:	89 d0                	mov    %edx,%eax
  80095b:	01 c0                	add    %eax,%eax
  80095d:	01 d0                	add    %edx,%eax
  80095f:	c1 e0 03             	shl    $0x3,%eax
  800962:	01 c8                	add    %ecx,%eax
  800964:	8b 00                	mov    (%eax),%eax
  800966:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800969:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80096c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800971:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800973:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800976:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	01 c8                	add    %ecx,%eax
  800982:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800984:	39 c2                	cmp    %eax,%edx
  800986:	75 09                	jne    800991 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800988:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80098f:	eb 15                	jmp    8009a6 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800991:	ff 45 e8             	incl   -0x18(%ebp)
  800994:	a1 24 40 80 00       	mov    0x804024,%eax
  800999:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80099f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009a2:	39 c2                	cmp    %eax,%edx
  8009a4:	77 85                	ja     80092b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009a6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009aa:	75 14                	jne    8009c0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009ac:	83 ec 04             	sub    $0x4,%esp
  8009af:	68 d0 35 80 00       	push   $0x8035d0
  8009b4:	6a 3a                	push   $0x3a
  8009b6:	68 c4 35 80 00       	push   $0x8035c4
  8009bb:	e8 88 fe ff ff       	call   800848 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009c0:	ff 45 f0             	incl   -0x10(%ebp)
  8009c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009c6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009c9:	0f 8c 2f ff ff ff    	jl     8008fe <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009cf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009d6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009dd:	eb 26                	jmp    800a05 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009df:	a1 24 40 80 00       	mov    0x804024,%eax
  8009e4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009ea:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009ed:	89 d0                	mov    %edx,%eax
  8009ef:	01 c0                	add    %eax,%eax
  8009f1:	01 d0                	add    %edx,%eax
  8009f3:	c1 e0 03             	shl    $0x3,%eax
  8009f6:	01 c8                	add    %ecx,%eax
  8009f8:	8a 40 04             	mov    0x4(%eax),%al
  8009fb:	3c 01                	cmp    $0x1,%al
  8009fd:	75 03                	jne    800a02 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8009ff:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a02:	ff 45 e0             	incl   -0x20(%ebp)
  800a05:	a1 24 40 80 00       	mov    0x804024,%eax
  800a0a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a13:	39 c2                	cmp    %eax,%edx
  800a15:	77 c8                	ja     8009df <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a1a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a1d:	74 14                	je     800a33 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a1f:	83 ec 04             	sub    $0x4,%esp
  800a22:	68 24 36 80 00       	push   $0x803624
  800a27:	6a 44                	push   $0x44
  800a29:	68 c4 35 80 00       	push   $0x8035c4
  800a2e:	e8 15 fe ff ff       	call   800848 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a33:	90                   	nop
  800a34:	c9                   	leave  
  800a35:	c3                   	ret    

00800a36 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a36:	55                   	push   %ebp
  800a37:	89 e5                	mov    %esp,%ebp
  800a39:	53                   	push   %ebx
  800a3a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a40:	8b 00                	mov    (%eax),%eax
  800a42:	8d 48 01             	lea    0x1(%eax),%ecx
  800a45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a48:	89 0a                	mov    %ecx,(%edx)
  800a4a:	8b 55 08             	mov    0x8(%ebp),%edx
  800a4d:	88 d1                	mov    %dl,%cl
  800a4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a52:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a59:	8b 00                	mov    (%eax),%eax
  800a5b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a60:	75 30                	jne    800a92 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a62:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800a68:	a0 40 40 80 00       	mov    0x804040,%al
  800a6d:	0f b6 c0             	movzbl %al,%eax
  800a70:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a73:	8b 09                	mov    (%ecx),%ecx
  800a75:	89 cb                	mov    %ecx,%ebx
  800a77:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a7a:	83 c1 08             	add    $0x8,%ecx
  800a7d:	52                   	push   %edx
  800a7e:	50                   	push   %eax
  800a7f:	53                   	push   %ebx
  800a80:	51                   	push   %ecx
  800a81:	e8 79 17 00 00       	call   8021ff <sys_cputs>
  800a86:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a95:	8b 40 04             	mov    0x4(%eax),%eax
  800a98:	8d 50 01             	lea    0x1(%eax),%edx
  800a9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aa1:	90                   	nop
  800aa2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aa5:	c9                   	leave  
  800aa6:	c3                   	ret    

00800aa7 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aa7:	55                   	push   %ebp
  800aa8:	89 e5                	mov    %esp,%ebp
  800aaa:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ab0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ab7:	00 00 00 
	b.cnt = 0;
  800aba:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ac1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ac4:	ff 75 0c             	pushl  0xc(%ebp)
  800ac7:	ff 75 08             	pushl  0x8(%ebp)
  800aca:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ad0:	50                   	push   %eax
  800ad1:	68 36 0a 80 00       	push   $0x800a36
  800ad6:	e8 5a 02 00 00       	call   800d35 <vprintfmt>
  800adb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800ade:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800ae4:	a0 40 40 80 00       	mov    0x804040,%al
  800ae9:	0f b6 c0             	movzbl %al,%eax
  800aec:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800af2:	52                   	push   %edx
  800af3:	50                   	push   %eax
  800af4:	51                   	push   %ecx
  800af5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afb:	83 c0 08             	add    $0x8,%eax
  800afe:	50                   	push   %eax
  800aff:	e8 fb 16 00 00       	call   8021ff <sys_cputs>
  800b04:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b07:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b0e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b14:	c9                   	leave  
  800b15:	c3                   	ret    

00800b16 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b16:	55                   	push   %ebp
  800b17:	89 e5                	mov    %esp,%ebp
  800b19:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b1c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b23:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b29:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2c:	83 ec 08             	sub    $0x8,%esp
  800b2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b32:	50                   	push   %eax
  800b33:	e8 6f ff ff ff       	call   800aa7 <vcprintf>
  800b38:	83 c4 10             	add    $0x10,%esp
  800b3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b41:	c9                   	leave  
  800b42:	c3                   	ret    

00800b43 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b43:	55                   	push   %ebp
  800b44:	89 e5                	mov    %esp,%ebp
  800b46:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b49:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b50:	8b 45 08             	mov    0x8(%ebp),%eax
  800b53:	c1 e0 08             	shl    $0x8,%eax
  800b56:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800b5b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b5e:	83 c0 04             	add    $0x4,%eax
  800b61:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b67:	83 ec 08             	sub    $0x8,%esp
  800b6a:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6d:	50                   	push   %eax
  800b6e:	e8 34 ff ff ff       	call   800aa7 <vcprintf>
  800b73:	83 c4 10             	add    $0x10,%esp
  800b76:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b79:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800b80:	07 00 00 

	return cnt;
  800b83:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b86:	c9                   	leave  
  800b87:	c3                   	ret    

00800b88 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b88:	55                   	push   %ebp
  800b89:	89 e5                	mov    %esp,%ebp
  800b8b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b8e:	e8 b0 16 00 00       	call   802243 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b93:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b96:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba2:	50                   	push   %eax
  800ba3:	e8 ff fe ff ff       	call   800aa7 <vcprintf>
  800ba8:	83 c4 10             	add    $0x10,%esp
  800bab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bae:	e8 aa 16 00 00       	call   80225d <sys_unlock_cons>
	return cnt;
  800bb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bb6:	c9                   	leave  
  800bb7:	c3                   	ret    

00800bb8 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bb8:	55                   	push   %ebp
  800bb9:	89 e5                	mov    %esp,%ebp
  800bbb:	53                   	push   %ebx
  800bbc:	83 ec 14             	sub    $0x14,%esp
  800bbf:	8b 45 10             	mov    0x10(%ebp),%eax
  800bc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bcb:	8b 45 18             	mov    0x18(%ebp),%eax
  800bce:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bd6:	77 55                	ja     800c2d <printnum+0x75>
  800bd8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bdb:	72 05                	jb     800be2 <printnum+0x2a>
  800bdd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800be0:	77 4b                	ja     800c2d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800be2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800be5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800be8:	8b 45 18             	mov    0x18(%ebp),%eax
  800beb:	ba 00 00 00 00       	mov    $0x0,%edx
  800bf0:	52                   	push   %edx
  800bf1:	50                   	push   %eax
  800bf2:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf5:	ff 75 f0             	pushl  -0x10(%ebp)
  800bf8:	e8 f7 22 00 00       	call   802ef4 <__udivdi3>
  800bfd:	83 c4 10             	add    $0x10,%esp
  800c00:	83 ec 04             	sub    $0x4,%esp
  800c03:	ff 75 20             	pushl  0x20(%ebp)
  800c06:	53                   	push   %ebx
  800c07:	ff 75 18             	pushl  0x18(%ebp)
  800c0a:	52                   	push   %edx
  800c0b:	50                   	push   %eax
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	ff 75 08             	pushl  0x8(%ebp)
  800c12:	e8 a1 ff ff ff       	call   800bb8 <printnum>
  800c17:	83 c4 20             	add    $0x20,%esp
  800c1a:	eb 1a                	jmp    800c36 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	ff 75 0c             	pushl  0xc(%ebp)
  800c22:	ff 75 20             	pushl  0x20(%ebp)
  800c25:	8b 45 08             	mov    0x8(%ebp),%eax
  800c28:	ff d0                	call   *%eax
  800c2a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c2d:	ff 4d 1c             	decl   0x1c(%ebp)
  800c30:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c34:	7f e6                	jg     800c1c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c36:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c39:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c41:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c44:	53                   	push   %ebx
  800c45:	51                   	push   %ecx
  800c46:	52                   	push   %edx
  800c47:	50                   	push   %eax
  800c48:	e8 b7 23 00 00       	call   803004 <__umoddi3>
  800c4d:	83 c4 10             	add    $0x10,%esp
  800c50:	05 94 38 80 00       	add    $0x803894,%eax
  800c55:	8a 00                	mov    (%eax),%al
  800c57:	0f be c0             	movsbl %al,%eax
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	ff 75 0c             	pushl  0xc(%ebp)
  800c60:	50                   	push   %eax
  800c61:	8b 45 08             	mov    0x8(%ebp),%eax
  800c64:	ff d0                	call   *%eax
  800c66:	83 c4 10             	add    $0x10,%esp
}
  800c69:	90                   	nop
  800c6a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c6d:	c9                   	leave  
  800c6e:	c3                   	ret    

00800c6f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c6f:	55                   	push   %ebp
  800c70:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c72:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c76:	7e 1c                	jle    800c94 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c78:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7b:	8b 00                	mov    (%eax),%eax
  800c7d:	8d 50 08             	lea    0x8(%eax),%edx
  800c80:	8b 45 08             	mov    0x8(%ebp),%eax
  800c83:	89 10                	mov    %edx,(%eax)
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	8b 00                	mov    (%eax),%eax
  800c8a:	83 e8 08             	sub    $0x8,%eax
  800c8d:	8b 50 04             	mov    0x4(%eax),%edx
  800c90:	8b 00                	mov    (%eax),%eax
  800c92:	eb 40                	jmp    800cd4 <getuint+0x65>
	else if (lflag)
  800c94:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c98:	74 1e                	je     800cb8 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	8b 00                	mov    (%eax),%eax
  800c9f:	8d 50 04             	lea    0x4(%eax),%edx
  800ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca5:	89 10                	mov    %edx,(%eax)
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	8b 00                	mov    (%eax),%eax
  800cac:	83 e8 04             	sub    $0x4,%eax
  800caf:	8b 00                	mov    (%eax),%eax
  800cb1:	ba 00 00 00 00       	mov    $0x0,%edx
  800cb6:	eb 1c                	jmp    800cd4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	8b 00                	mov    (%eax),%eax
  800cbd:	8d 50 04             	lea    0x4(%eax),%edx
  800cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc3:	89 10                	mov    %edx,(%eax)
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	83 e8 04             	sub    $0x4,%eax
  800ccd:	8b 00                	mov    (%eax),%eax
  800ccf:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cd4:	5d                   	pop    %ebp
  800cd5:	c3                   	ret    

00800cd6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cd6:	55                   	push   %ebp
  800cd7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cd9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cdd:	7e 1c                	jle    800cfb <getint+0x25>
		return va_arg(*ap, long long);
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	8b 00                	mov    (%eax),%eax
  800ce4:	8d 50 08             	lea    0x8(%eax),%edx
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	89 10                	mov    %edx,(%eax)
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8b 00                	mov    (%eax),%eax
  800cf1:	83 e8 08             	sub    $0x8,%eax
  800cf4:	8b 50 04             	mov    0x4(%eax),%edx
  800cf7:	8b 00                	mov    (%eax),%eax
  800cf9:	eb 38                	jmp    800d33 <getint+0x5d>
	else if (lflag)
  800cfb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cff:	74 1a                	je     800d1b <getint+0x45>
		return va_arg(*ap, long);
  800d01:	8b 45 08             	mov    0x8(%ebp),%eax
  800d04:	8b 00                	mov    (%eax),%eax
  800d06:	8d 50 04             	lea    0x4(%eax),%edx
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	89 10                	mov    %edx,(%eax)
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8b 00                	mov    (%eax),%eax
  800d13:	83 e8 04             	sub    $0x4,%eax
  800d16:	8b 00                	mov    (%eax),%eax
  800d18:	99                   	cltd   
  800d19:	eb 18                	jmp    800d33 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1e:	8b 00                	mov    (%eax),%eax
  800d20:	8d 50 04             	lea    0x4(%eax),%edx
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	89 10                	mov    %edx,(%eax)
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	8b 00                	mov    (%eax),%eax
  800d2d:	83 e8 04             	sub    $0x4,%eax
  800d30:	8b 00                	mov    (%eax),%eax
  800d32:	99                   	cltd   
}
  800d33:	5d                   	pop    %ebp
  800d34:	c3                   	ret    

00800d35 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d35:	55                   	push   %ebp
  800d36:	89 e5                	mov    %esp,%ebp
  800d38:	56                   	push   %esi
  800d39:	53                   	push   %ebx
  800d3a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d3d:	eb 17                	jmp    800d56 <vprintfmt+0x21>
			if (ch == '\0')
  800d3f:	85 db                	test   %ebx,%ebx
  800d41:	0f 84 c1 03 00 00    	je     801108 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d47:	83 ec 08             	sub    $0x8,%esp
  800d4a:	ff 75 0c             	pushl  0xc(%ebp)
  800d4d:	53                   	push   %ebx
  800d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d51:	ff d0                	call   *%eax
  800d53:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d56:	8b 45 10             	mov    0x10(%ebp),%eax
  800d59:	8d 50 01             	lea    0x1(%eax),%edx
  800d5c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d5f:	8a 00                	mov    (%eax),%al
  800d61:	0f b6 d8             	movzbl %al,%ebx
  800d64:	83 fb 25             	cmp    $0x25,%ebx
  800d67:	75 d6                	jne    800d3f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d69:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d6d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d74:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d7b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d82:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d89:	8b 45 10             	mov    0x10(%ebp),%eax
  800d8c:	8d 50 01             	lea    0x1(%eax),%edx
  800d8f:	89 55 10             	mov    %edx,0x10(%ebp)
  800d92:	8a 00                	mov    (%eax),%al
  800d94:	0f b6 d8             	movzbl %al,%ebx
  800d97:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d9a:	83 f8 5b             	cmp    $0x5b,%eax
  800d9d:	0f 87 3d 03 00 00    	ja     8010e0 <vprintfmt+0x3ab>
  800da3:	8b 04 85 b8 38 80 00 	mov    0x8038b8(,%eax,4),%eax
  800daa:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dac:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800db0:	eb d7                	jmp    800d89 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800db2:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800db6:	eb d1                	jmp    800d89 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800db8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dbf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dc2:	89 d0                	mov    %edx,%eax
  800dc4:	c1 e0 02             	shl    $0x2,%eax
  800dc7:	01 d0                	add    %edx,%eax
  800dc9:	01 c0                	add    %eax,%eax
  800dcb:	01 d8                	add    %ebx,%eax
  800dcd:	83 e8 30             	sub    $0x30,%eax
  800dd0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dd3:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd6:	8a 00                	mov    (%eax),%al
  800dd8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ddb:	83 fb 2f             	cmp    $0x2f,%ebx
  800dde:	7e 3e                	jle    800e1e <vprintfmt+0xe9>
  800de0:	83 fb 39             	cmp    $0x39,%ebx
  800de3:	7f 39                	jg     800e1e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800de5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800de8:	eb d5                	jmp    800dbf <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800dea:	8b 45 14             	mov    0x14(%ebp),%eax
  800ded:	83 c0 04             	add    $0x4,%eax
  800df0:	89 45 14             	mov    %eax,0x14(%ebp)
  800df3:	8b 45 14             	mov    0x14(%ebp),%eax
  800df6:	83 e8 04             	sub    $0x4,%eax
  800df9:	8b 00                	mov    (%eax),%eax
  800dfb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800dfe:	eb 1f                	jmp    800e1f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e00:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e04:	79 83                	jns    800d89 <vprintfmt+0x54>
				width = 0;
  800e06:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e0d:	e9 77 ff ff ff       	jmp    800d89 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e12:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e19:	e9 6b ff ff ff       	jmp    800d89 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e1e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e1f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e23:	0f 89 60 ff ff ff    	jns    800d89 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e2c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e2f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e36:	e9 4e ff ff ff       	jmp    800d89 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e3b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e3e:	e9 46 ff ff ff       	jmp    800d89 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e43:	8b 45 14             	mov    0x14(%ebp),%eax
  800e46:	83 c0 04             	add    $0x4,%eax
  800e49:	89 45 14             	mov    %eax,0x14(%ebp)
  800e4c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e4f:	83 e8 04             	sub    $0x4,%eax
  800e52:	8b 00                	mov    (%eax),%eax
  800e54:	83 ec 08             	sub    $0x8,%esp
  800e57:	ff 75 0c             	pushl  0xc(%ebp)
  800e5a:	50                   	push   %eax
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	ff d0                	call   *%eax
  800e60:	83 c4 10             	add    $0x10,%esp
			break;
  800e63:	e9 9b 02 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e68:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6b:	83 c0 04             	add    $0x4,%eax
  800e6e:	89 45 14             	mov    %eax,0x14(%ebp)
  800e71:	8b 45 14             	mov    0x14(%ebp),%eax
  800e74:	83 e8 04             	sub    $0x4,%eax
  800e77:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e79:	85 db                	test   %ebx,%ebx
  800e7b:	79 02                	jns    800e7f <vprintfmt+0x14a>
				err = -err;
  800e7d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e7f:	83 fb 64             	cmp    $0x64,%ebx
  800e82:	7f 0b                	jg     800e8f <vprintfmt+0x15a>
  800e84:	8b 34 9d 00 37 80 00 	mov    0x803700(,%ebx,4),%esi
  800e8b:	85 f6                	test   %esi,%esi
  800e8d:	75 19                	jne    800ea8 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e8f:	53                   	push   %ebx
  800e90:	68 a5 38 80 00       	push   $0x8038a5
  800e95:	ff 75 0c             	pushl  0xc(%ebp)
  800e98:	ff 75 08             	pushl  0x8(%ebp)
  800e9b:	e8 70 02 00 00       	call   801110 <printfmt>
  800ea0:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ea3:	e9 5b 02 00 00       	jmp    801103 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ea8:	56                   	push   %esi
  800ea9:	68 ae 38 80 00       	push   $0x8038ae
  800eae:	ff 75 0c             	pushl  0xc(%ebp)
  800eb1:	ff 75 08             	pushl  0x8(%ebp)
  800eb4:	e8 57 02 00 00       	call   801110 <printfmt>
  800eb9:	83 c4 10             	add    $0x10,%esp
			break;
  800ebc:	e9 42 02 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ec1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ec4:	83 c0 04             	add    $0x4,%eax
  800ec7:	89 45 14             	mov    %eax,0x14(%ebp)
  800eca:	8b 45 14             	mov    0x14(%ebp),%eax
  800ecd:	83 e8 04             	sub    $0x4,%eax
  800ed0:	8b 30                	mov    (%eax),%esi
  800ed2:	85 f6                	test   %esi,%esi
  800ed4:	75 05                	jne    800edb <vprintfmt+0x1a6>
				p = "(null)";
  800ed6:	be b1 38 80 00       	mov    $0x8038b1,%esi
			if (width > 0 && padc != '-')
  800edb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800edf:	7e 6d                	jle    800f4e <vprintfmt+0x219>
  800ee1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ee5:	74 67                	je     800f4e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ee7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800eea:	83 ec 08             	sub    $0x8,%esp
  800eed:	50                   	push   %eax
  800eee:	56                   	push   %esi
  800eef:	e8 1e 03 00 00       	call   801212 <strnlen>
  800ef4:	83 c4 10             	add    $0x10,%esp
  800ef7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800efa:	eb 16                	jmp    800f12 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800efc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f00:	83 ec 08             	sub    $0x8,%esp
  800f03:	ff 75 0c             	pushl  0xc(%ebp)
  800f06:	50                   	push   %eax
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	ff d0                	call   *%eax
  800f0c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f0f:	ff 4d e4             	decl   -0x1c(%ebp)
  800f12:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f16:	7f e4                	jg     800efc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f18:	eb 34                	jmp    800f4e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f1a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f1e:	74 1c                	je     800f3c <vprintfmt+0x207>
  800f20:	83 fb 1f             	cmp    $0x1f,%ebx
  800f23:	7e 05                	jle    800f2a <vprintfmt+0x1f5>
  800f25:	83 fb 7e             	cmp    $0x7e,%ebx
  800f28:	7e 12                	jle    800f3c <vprintfmt+0x207>
					putch('?', putdat);
  800f2a:	83 ec 08             	sub    $0x8,%esp
  800f2d:	ff 75 0c             	pushl  0xc(%ebp)
  800f30:	6a 3f                	push   $0x3f
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
  800f35:	ff d0                	call   *%eax
  800f37:	83 c4 10             	add    $0x10,%esp
  800f3a:	eb 0f                	jmp    800f4b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f3c:	83 ec 08             	sub    $0x8,%esp
  800f3f:	ff 75 0c             	pushl  0xc(%ebp)
  800f42:	53                   	push   %ebx
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	ff d0                	call   *%eax
  800f48:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f4b:	ff 4d e4             	decl   -0x1c(%ebp)
  800f4e:	89 f0                	mov    %esi,%eax
  800f50:	8d 70 01             	lea    0x1(%eax),%esi
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	0f be d8             	movsbl %al,%ebx
  800f58:	85 db                	test   %ebx,%ebx
  800f5a:	74 24                	je     800f80 <vprintfmt+0x24b>
  800f5c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f60:	78 b8                	js     800f1a <vprintfmt+0x1e5>
  800f62:	ff 4d e0             	decl   -0x20(%ebp)
  800f65:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f69:	79 af                	jns    800f1a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f6b:	eb 13                	jmp    800f80 <vprintfmt+0x24b>
				putch(' ', putdat);
  800f6d:	83 ec 08             	sub    $0x8,%esp
  800f70:	ff 75 0c             	pushl  0xc(%ebp)
  800f73:	6a 20                	push   $0x20
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	ff d0                	call   *%eax
  800f7a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f7d:	ff 4d e4             	decl   -0x1c(%ebp)
  800f80:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f84:	7f e7                	jg     800f6d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f86:	e9 78 01 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f8b:	83 ec 08             	sub    $0x8,%esp
  800f8e:	ff 75 e8             	pushl  -0x18(%ebp)
  800f91:	8d 45 14             	lea    0x14(%ebp),%eax
  800f94:	50                   	push   %eax
  800f95:	e8 3c fd ff ff       	call   800cd6 <getint>
  800f9a:	83 c4 10             	add    $0x10,%esp
  800f9d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fa0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa9:	85 d2                	test   %edx,%edx
  800fab:	79 23                	jns    800fd0 <vprintfmt+0x29b>
				putch('-', putdat);
  800fad:	83 ec 08             	sub    $0x8,%esp
  800fb0:	ff 75 0c             	pushl  0xc(%ebp)
  800fb3:	6a 2d                	push   $0x2d
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	ff d0                	call   *%eax
  800fba:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc3:	f7 d8                	neg    %eax
  800fc5:	83 d2 00             	adc    $0x0,%edx
  800fc8:	f7 da                	neg    %edx
  800fca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fcd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fd0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fd7:	e9 bc 00 00 00       	jmp    801098 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fdc:	83 ec 08             	sub    $0x8,%esp
  800fdf:	ff 75 e8             	pushl  -0x18(%ebp)
  800fe2:	8d 45 14             	lea    0x14(%ebp),%eax
  800fe5:	50                   	push   %eax
  800fe6:	e8 84 fc ff ff       	call   800c6f <getuint>
  800feb:	83 c4 10             	add    $0x10,%esp
  800fee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ff4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ffb:	e9 98 00 00 00       	jmp    801098 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801000:	83 ec 08             	sub    $0x8,%esp
  801003:	ff 75 0c             	pushl  0xc(%ebp)
  801006:	6a 58                	push   $0x58
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	ff d0                	call   *%eax
  80100d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801010:	83 ec 08             	sub    $0x8,%esp
  801013:	ff 75 0c             	pushl  0xc(%ebp)
  801016:	6a 58                	push   $0x58
  801018:	8b 45 08             	mov    0x8(%ebp),%eax
  80101b:	ff d0                	call   *%eax
  80101d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801020:	83 ec 08             	sub    $0x8,%esp
  801023:	ff 75 0c             	pushl  0xc(%ebp)
  801026:	6a 58                	push   $0x58
  801028:	8b 45 08             	mov    0x8(%ebp),%eax
  80102b:	ff d0                	call   *%eax
  80102d:	83 c4 10             	add    $0x10,%esp
			break;
  801030:	e9 ce 00 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801035:	83 ec 08             	sub    $0x8,%esp
  801038:	ff 75 0c             	pushl  0xc(%ebp)
  80103b:	6a 30                	push   $0x30
  80103d:	8b 45 08             	mov    0x8(%ebp),%eax
  801040:	ff d0                	call   *%eax
  801042:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801045:	83 ec 08             	sub    $0x8,%esp
  801048:	ff 75 0c             	pushl  0xc(%ebp)
  80104b:	6a 78                	push   $0x78
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
  801050:	ff d0                	call   *%eax
  801052:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801055:	8b 45 14             	mov    0x14(%ebp),%eax
  801058:	83 c0 04             	add    $0x4,%eax
  80105b:	89 45 14             	mov    %eax,0x14(%ebp)
  80105e:	8b 45 14             	mov    0x14(%ebp),%eax
  801061:	83 e8 04             	sub    $0x4,%eax
  801064:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801066:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801069:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801070:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801077:	eb 1f                	jmp    801098 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801079:	83 ec 08             	sub    $0x8,%esp
  80107c:	ff 75 e8             	pushl  -0x18(%ebp)
  80107f:	8d 45 14             	lea    0x14(%ebp),%eax
  801082:	50                   	push   %eax
  801083:	e8 e7 fb ff ff       	call   800c6f <getuint>
  801088:	83 c4 10             	add    $0x10,%esp
  80108b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80108e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801091:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801098:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80109c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80109f:	83 ec 04             	sub    $0x4,%esp
  8010a2:	52                   	push   %edx
  8010a3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010a6:	50                   	push   %eax
  8010a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8010aa:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ad:	ff 75 0c             	pushl  0xc(%ebp)
  8010b0:	ff 75 08             	pushl  0x8(%ebp)
  8010b3:	e8 00 fb ff ff       	call   800bb8 <printnum>
  8010b8:	83 c4 20             	add    $0x20,%esp
			break;
  8010bb:	eb 46                	jmp    801103 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010bd:	83 ec 08             	sub    $0x8,%esp
  8010c0:	ff 75 0c             	pushl  0xc(%ebp)
  8010c3:	53                   	push   %ebx
  8010c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c7:	ff d0                	call   *%eax
  8010c9:	83 c4 10             	add    $0x10,%esp
			break;
  8010cc:	eb 35                	jmp    801103 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010ce:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010d5:	eb 2c                	jmp    801103 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010d7:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010de:	eb 23                	jmp    801103 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010e0:	83 ec 08             	sub    $0x8,%esp
  8010e3:	ff 75 0c             	pushl  0xc(%ebp)
  8010e6:	6a 25                	push   $0x25
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	ff d0                	call   *%eax
  8010ed:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010f0:	ff 4d 10             	decl   0x10(%ebp)
  8010f3:	eb 03                	jmp    8010f8 <vprintfmt+0x3c3>
  8010f5:	ff 4d 10             	decl   0x10(%ebp)
  8010f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fb:	48                   	dec    %eax
  8010fc:	8a 00                	mov    (%eax),%al
  8010fe:	3c 25                	cmp    $0x25,%al
  801100:	75 f3                	jne    8010f5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801102:	90                   	nop
		}
	}
  801103:	e9 35 fc ff ff       	jmp    800d3d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801108:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801109:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80110c:	5b                   	pop    %ebx
  80110d:	5e                   	pop    %esi
  80110e:	5d                   	pop    %ebp
  80110f:	c3                   	ret    

00801110 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801110:	55                   	push   %ebp
  801111:	89 e5                	mov    %esp,%ebp
  801113:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801116:	8d 45 10             	lea    0x10(%ebp),%eax
  801119:	83 c0 04             	add    $0x4,%eax
  80111c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80111f:	8b 45 10             	mov    0x10(%ebp),%eax
  801122:	ff 75 f4             	pushl  -0xc(%ebp)
  801125:	50                   	push   %eax
  801126:	ff 75 0c             	pushl  0xc(%ebp)
  801129:	ff 75 08             	pushl  0x8(%ebp)
  80112c:	e8 04 fc ff ff       	call   800d35 <vprintfmt>
  801131:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801134:	90                   	nop
  801135:	c9                   	leave  
  801136:	c3                   	ret    

00801137 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801137:	55                   	push   %ebp
  801138:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80113a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113d:	8b 40 08             	mov    0x8(%eax),%eax
  801140:	8d 50 01             	lea    0x1(%eax),%edx
  801143:	8b 45 0c             	mov    0xc(%ebp),%eax
  801146:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801149:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114c:	8b 10                	mov    (%eax),%edx
  80114e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801151:	8b 40 04             	mov    0x4(%eax),%eax
  801154:	39 c2                	cmp    %eax,%edx
  801156:	73 12                	jae    80116a <sprintputch+0x33>
		*b->buf++ = ch;
  801158:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115b:	8b 00                	mov    (%eax),%eax
  80115d:	8d 48 01             	lea    0x1(%eax),%ecx
  801160:	8b 55 0c             	mov    0xc(%ebp),%edx
  801163:	89 0a                	mov    %ecx,(%edx)
  801165:	8b 55 08             	mov    0x8(%ebp),%edx
  801168:	88 10                	mov    %dl,(%eax)
}
  80116a:	90                   	nop
  80116b:	5d                   	pop    %ebp
  80116c:	c3                   	ret    

0080116d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80116d:	55                   	push   %ebp
  80116e:	89 e5                	mov    %esp,%ebp
  801170:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
  801176:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801179:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	01 d0                	add    %edx,%eax
  801184:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801187:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80118e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801192:	74 06                	je     80119a <vsnprintf+0x2d>
  801194:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801198:	7f 07                	jg     8011a1 <vsnprintf+0x34>
		return -E_INVAL;
  80119a:	b8 03 00 00 00       	mov    $0x3,%eax
  80119f:	eb 20                	jmp    8011c1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011a1:	ff 75 14             	pushl  0x14(%ebp)
  8011a4:	ff 75 10             	pushl  0x10(%ebp)
  8011a7:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011aa:	50                   	push   %eax
  8011ab:	68 37 11 80 00       	push   $0x801137
  8011b0:	e8 80 fb ff ff       	call   800d35 <vprintfmt>
  8011b5:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011bb:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011be:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011c1:	c9                   	leave  
  8011c2:	c3                   	ret    

008011c3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011c3:	55                   	push   %ebp
  8011c4:	89 e5                	mov    %esp,%ebp
  8011c6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011c9:	8d 45 10             	lea    0x10(%ebp),%eax
  8011cc:	83 c0 04             	add    $0x4,%eax
  8011cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8011d8:	50                   	push   %eax
  8011d9:	ff 75 0c             	pushl  0xc(%ebp)
  8011dc:	ff 75 08             	pushl  0x8(%ebp)
  8011df:	e8 89 ff ff ff       	call   80116d <vsnprintf>
  8011e4:	83 c4 10             	add    $0x10,%esp
  8011e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011ed:	c9                   	leave  
  8011ee:	c3                   	ret    

008011ef <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011ef:	55                   	push   %ebp
  8011f0:	89 e5                	mov    %esp,%ebp
  8011f2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011fc:	eb 06                	jmp    801204 <strlen+0x15>
		n++;
  8011fe:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801201:	ff 45 08             	incl   0x8(%ebp)
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	8a 00                	mov    (%eax),%al
  801209:	84 c0                	test   %al,%al
  80120b:	75 f1                	jne    8011fe <strlen+0xf>
		n++;
	return n;
  80120d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801210:	c9                   	leave  
  801211:	c3                   	ret    

00801212 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801212:	55                   	push   %ebp
  801213:	89 e5                	mov    %esp,%ebp
  801215:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801218:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80121f:	eb 09                	jmp    80122a <strnlen+0x18>
		n++;
  801221:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801224:	ff 45 08             	incl   0x8(%ebp)
  801227:	ff 4d 0c             	decl   0xc(%ebp)
  80122a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80122e:	74 09                	je     801239 <strnlen+0x27>
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	8a 00                	mov    (%eax),%al
  801235:	84 c0                	test   %al,%al
  801237:	75 e8                	jne    801221 <strnlen+0xf>
		n++;
	return n;
  801239:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80123c:	c9                   	leave  
  80123d:	c3                   	ret    

0080123e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80123e:	55                   	push   %ebp
  80123f:	89 e5                	mov    %esp,%ebp
  801241:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801244:	8b 45 08             	mov    0x8(%ebp),%eax
  801247:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80124a:	90                   	nop
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	8d 50 01             	lea    0x1(%eax),%edx
  801251:	89 55 08             	mov    %edx,0x8(%ebp)
  801254:	8b 55 0c             	mov    0xc(%ebp),%edx
  801257:	8d 4a 01             	lea    0x1(%edx),%ecx
  80125a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80125d:	8a 12                	mov    (%edx),%dl
  80125f:	88 10                	mov    %dl,(%eax)
  801261:	8a 00                	mov    (%eax),%al
  801263:	84 c0                	test   %al,%al
  801265:	75 e4                	jne    80124b <strcpy+0xd>
		/* do nothing */;
	return ret;
  801267:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80126a:	c9                   	leave  
  80126b:	c3                   	ret    

0080126c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80126c:	55                   	push   %ebp
  80126d:	89 e5                	mov    %esp,%ebp
  80126f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801278:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80127f:	eb 1f                	jmp    8012a0 <strncpy+0x34>
		*dst++ = *src;
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	8d 50 01             	lea    0x1(%eax),%edx
  801287:	89 55 08             	mov    %edx,0x8(%ebp)
  80128a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80128d:	8a 12                	mov    (%edx),%dl
  80128f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801291:	8b 45 0c             	mov    0xc(%ebp),%eax
  801294:	8a 00                	mov    (%eax),%al
  801296:	84 c0                	test   %al,%al
  801298:	74 03                	je     80129d <strncpy+0x31>
			src++;
  80129a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80129d:	ff 45 fc             	incl   -0x4(%ebp)
  8012a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012a6:	72 d9                	jb     801281 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ab:	c9                   	leave  
  8012ac:	c3                   	ret    

008012ad <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012ad:	55                   	push   %ebp
  8012ae:	89 e5                	mov    %esp,%ebp
  8012b0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012b9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012bd:	74 30                	je     8012ef <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012bf:	eb 16                	jmp    8012d7 <strlcpy+0x2a>
			*dst++ = *src++;
  8012c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c4:	8d 50 01             	lea    0x1(%eax),%edx
  8012c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8012ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012cd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012d0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012d3:	8a 12                	mov    (%edx),%dl
  8012d5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012d7:	ff 4d 10             	decl   0x10(%ebp)
  8012da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012de:	74 09                	je     8012e9 <strlcpy+0x3c>
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	8a 00                	mov    (%eax),%al
  8012e5:	84 c0                	test   %al,%al
  8012e7:	75 d8                	jne    8012c1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ec:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012ef:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012f5:	29 c2                	sub    %eax,%edx
  8012f7:	89 d0                	mov    %edx,%eax
}
  8012f9:	c9                   	leave  
  8012fa:	c3                   	ret    

008012fb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012fb:	55                   	push   %ebp
  8012fc:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012fe:	eb 06                	jmp    801306 <strcmp+0xb>
		p++, q++;
  801300:	ff 45 08             	incl   0x8(%ebp)
  801303:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801306:	8b 45 08             	mov    0x8(%ebp),%eax
  801309:	8a 00                	mov    (%eax),%al
  80130b:	84 c0                	test   %al,%al
  80130d:	74 0e                	je     80131d <strcmp+0x22>
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	8a 10                	mov    (%eax),%dl
  801314:	8b 45 0c             	mov    0xc(%ebp),%eax
  801317:	8a 00                	mov    (%eax),%al
  801319:	38 c2                	cmp    %al,%dl
  80131b:	74 e3                	je     801300 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80131d:	8b 45 08             	mov    0x8(%ebp),%eax
  801320:	8a 00                	mov    (%eax),%al
  801322:	0f b6 d0             	movzbl %al,%edx
  801325:	8b 45 0c             	mov    0xc(%ebp),%eax
  801328:	8a 00                	mov    (%eax),%al
  80132a:	0f b6 c0             	movzbl %al,%eax
  80132d:	29 c2                	sub    %eax,%edx
  80132f:	89 d0                	mov    %edx,%eax
}
  801331:	5d                   	pop    %ebp
  801332:	c3                   	ret    

00801333 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801333:	55                   	push   %ebp
  801334:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801336:	eb 09                	jmp    801341 <strncmp+0xe>
		n--, p++, q++;
  801338:	ff 4d 10             	decl   0x10(%ebp)
  80133b:	ff 45 08             	incl   0x8(%ebp)
  80133e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801341:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801345:	74 17                	je     80135e <strncmp+0x2b>
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	84 c0                	test   %al,%al
  80134e:	74 0e                	je     80135e <strncmp+0x2b>
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	8a 10                	mov    (%eax),%dl
  801355:	8b 45 0c             	mov    0xc(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	38 c2                	cmp    %al,%dl
  80135c:	74 da                	je     801338 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80135e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801362:	75 07                	jne    80136b <strncmp+0x38>
		return 0;
  801364:	b8 00 00 00 00       	mov    $0x0,%eax
  801369:	eb 14                	jmp    80137f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	8a 00                	mov    (%eax),%al
  801370:	0f b6 d0             	movzbl %al,%edx
  801373:	8b 45 0c             	mov    0xc(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	0f b6 c0             	movzbl %al,%eax
  80137b:	29 c2                	sub    %eax,%edx
  80137d:	89 d0                	mov    %edx,%eax
}
  80137f:	5d                   	pop    %ebp
  801380:	c3                   	ret    

00801381 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
  801384:	83 ec 04             	sub    $0x4,%esp
  801387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80138d:	eb 12                	jmp    8013a1 <strchr+0x20>
		if (*s == c)
  80138f:	8b 45 08             	mov    0x8(%ebp),%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801397:	75 05                	jne    80139e <strchr+0x1d>
			return (char *) s;
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	eb 11                	jmp    8013af <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80139e:	ff 45 08             	incl   0x8(%ebp)
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	84 c0                	test   %al,%al
  8013a8:	75 e5                	jne    80138f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013aa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 04             	sub    $0x4,%esp
  8013b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ba:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013bd:	eb 0d                	jmp    8013cc <strfind+0x1b>
		if (*s == c)
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	8a 00                	mov    (%eax),%al
  8013c4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013c7:	74 0e                	je     8013d7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013c9:	ff 45 08             	incl   0x8(%ebp)
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	84 c0                	test   %al,%al
  8013d3:	75 ea                	jne    8013bf <strfind+0xe>
  8013d5:	eb 01                	jmp    8013d8 <strfind+0x27>
		if (*s == c)
			break;
  8013d7:	90                   	nop
	return (char *) s;
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013db:	c9                   	leave  
  8013dc:	c3                   	ret    

008013dd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013dd:	55                   	push   %ebp
  8013de:	89 e5                	mov    %esp,%ebp
  8013e0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013e9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013ed:	76 63                	jbe    801452 <memset+0x75>
		uint64 data_block = c;
  8013ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f2:	99                   	cltd   
  8013f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013f6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8013f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013ff:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801403:	c1 e0 08             	shl    $0x8,%eax
  801406:	09 45 f0             	or     %eax,-0x10(%ebp)
  801409:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80140c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80140f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801412:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801416:	c1 e0 10             	shl    $0x10,%eax
  801419:	09 45 f0             	or     %eax,-0x10(%ebp)
  80141c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80141f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801422:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801425:	89 c2                	mov    %eax,%edx
  801427:	b8 00 00 00 00       	mov    $0x0,%eax
  80142c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80142f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801432:	eb 18                	jmp    80144c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801434:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801437:	8d 41 08             	lea    0x8(%ecx),%eax
  80143a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80143d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801440:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801443:	89 01                	mov    %eax,(%ecx)
  801445:	89 51 04             	mov    %edx,0x4(%ecx)
  801448:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80144c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801450:	77 e2                	ja     801434 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801452:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801456:	74 23                	je     80147b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80145e:	eb 0e                	jmp    80146e <memset+0x91>
			*p8++ = (uint8)c;
  801460:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801463:	8d 50 01             	lea    0x1(%eax),%edx
  801466:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801469:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80146e:	8b 45 10             	mov    0x10(%ebp),%eax
  801471:	8d 50 ff             	lea    -0x1(%eax),%edx
  801474:	89 55 10             	mov    %edx,0x10(%ebp)
  801477:	85 c0                	test   %eax,%eax
  801479:	75 e5                	jne    801460 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80147e:	c9                   	leave  
  80147f:	c3                   	ret    

00801480 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801480:	55                   	push   %ebp
  801481:	89 e5                	mov    %esp,%ebp
  801483:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801486:	8b 45 0c             	mov    0xc(%ebp),%eax
  801489:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801492:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801496:	76 24                	jbe    8014bc <memcpy+0x3c>
		while(n >= 8){
  801498:	eb 1c                	jmp    8014b6 <memcpy+0x36>
			*d64 = *s64;
  80149a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80149d:	8b 50 04             	mov    0x4(%eax),%edx
  8014a0:	8b 00                	mov    (%eax),%eax
  8014a2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014a5:	89 01                	mov    %eax,(%ecx)
  8014a7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014aa:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014ae:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014b2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014b6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014ba:	77 de                	ja     80149a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c0:	74 31                	je     8014f3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014ce:	eb 16                	jmp    8014e6 <memcpy+0x66>
			*d8++ = *s8++;
  8014d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014d3:	8d 50 01             	lea    0x1(%eax),%edx
  8014d6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014dc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014df:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014e2:	8a 12                	mov    (%edx),%dl
  8014e4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014ec:	89 55 10             	mov    %edx,0x10(%ebp)
  8014ef:	85 c0                	test   %eax,%eax
  8014f1:	75 dd                	jne    8014d0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014f6:	c9                   	leave  
  8014f7:	c3                   	ret    

008014f8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8014f8:	55                   	push   %ebp
  8014f9:	89 e5                	mov    %esp,%ebp
  8014fb:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8014fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801501:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801504:	8b 45 08             	mov    0x8(%ebp),%eax
  801507:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80150a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801510:	73 50                	jae    801562 <memmove+0x6a>
  801512:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801515:	8b 45 10             	mov    0x10(%ebp),%eax
  801518:	01 d0                	add    %edx,%eax
  80151a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80151d:	76 43                	jbe    801562 <memmove+0x6a>
		s += n;
  80151f:	8b 45 10             	mov    0x10(%ebp),%eax
  801522:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801525:	8b 45 10             	mov    0x10(%ebp),%eax
  801528:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80152b:	eb 10                	jmp    80153d <memmove+0x45>
			*--d = *--s;
  80152d:	ff 4d f8             	decl   -0x8(%ebp)
  801530:	ff 4d fc             	decl   -0x4(%ebp)
  801533:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801536:	8a 10                	mov    (%eax),%dl
  801538:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80153b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80153d:	8b 45 10             	mov    0x10(%ebp),%eax
  801540:	8d 50 ff             	lea    -0x1(%eax),%edx
  801543:	89 55 10             	mov    %edx,0x10(%ebp)
  801546:	85 c0                	test   %eax,%eax
  801548:	75 e3                	jne    80152d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80154a:	eb 23                	jmp    80156f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80154c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80154f:	8d 50 01             	lea    0x1(%eax),%edx
  801552:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801555:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801558:	8d 4a 01             	lea    0x1(%edx),%ecx
  80155b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80155e:	8a 12                	mov    (%edx),%dl
  801560:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801562:	8b 45 10             	mov    0x10(%ebp),%eax
  801565:	8d 50 ff             	lea    -0x1(%eax),%edx
  801568:	89 55 10             	mov    %edx,0x10(%ebp)
  80156b:	85 c0                	test   %eax,%eax
  80156d:	75 dd                	jne    80154c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801572:	c9                   	leave  
  801573:	c3                   	ret    

00801574 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
  801577:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80157a:	8b 45 08             	mov    0x8(%ebp),%eax
  80157d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801580:	8b 45 0c             	mov    0xc(%ebp),%eax
  801583:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801586:	eb 2a                	jmp    8015b2 <memcmp+0x3e>
		if (*s1 != *s2)
  801588:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80158b:	8a 10                	mov    (%eax),%dl
  80158d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801590:	8a 00                	mov    (%eax),%al
  801592:	38 c2                	cmp    %al,%dl
  801594:	74 16                	je     8015ac <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801596:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801599:	8a 00                	mov    (%eax),%al
  80159b:	0f b6 d0             	movzbl %al,%edx
  80159e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a1:	8a 00                	mov    (%eax),%al
  8015a3:	0f b6 c0             	movzbl %al,%eax
  8015a6:	29 c2                	sub    %eax,%edx
  8015a8:	89 d0                	mov    %edx,%eax
  8015aa:	eb 18                	jmp    8015c4 <memcmp+0x50>
		s1++, s2++;
  8015ac:	ff 45 fc             	incl   -0x4(%ebp)
  8015af:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015b8:	89 55 10             	mov    %edx,0x10(%ebp)
  8015bb:	85 c0                	test   %eax,%eax
  8015bd:	75 c9                	jne    801588 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015bf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
  8015c9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8015cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d2:	01 d0                	add    %edx,%eax
  8015d4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015d7:	eb 15                	jmp    8015ee <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	8a 00                	mov    (%eax),%al
  8015de:	0f b6 d0             	movzbl %al,%edx
  8015e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e4:	0f b6 c0             	movzbl %al,%eax
  8015e7:	39 c2                	cmp    %eax,%edx
  8015e9:	74 0d                	je     8015f8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015eb:	ff 45 08             	incl   0x8(%ebp)
  8015ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015f4:	72 e3                	jb     8015d9 <memfind+0x13>
  8015f6:	eb 01                	jmp    8015f9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8015f8:	90                   	nop
	return (void *) s;
  8015f9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801604:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80160b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801612:	eb 03                	jmp    801617 <strtol+0x19>
		s++;
  801614:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
  80161a:	8a 00                	mov    (%eax),%al
  80161c:	3c 20                	cmp    $0x20,%al
  80161e:	74 f4                	je     801614 <strtol+0x16>
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	8a 00                	mov    (%eax),%al
  801625:	3c 09                	cmp    $0x9,%al
  801627:	74 eb                	je     801614 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	8a 00                	mov    (%eax),%al
  80162e:	3c 2b                	cmp    $0x2b,%al
  801630:	75 05                	jne    801637 <strtol+0x39>
		s++;
  801632:	ff 45 08             	incl   0x8(%ebp)
  801635:	eb 13                	jmp    80164a <strtol+0x4c>
	else if (*s == '-')
  801637:	8b 45 08             	mov    0x8(%ebp),%eax
  80163a:	8a 00                	mov    (%eax),%al
  80163c:	3c 2d                	cmp    $0x2d,%al
  80163e:	75 0a                	jne    80164a <strtol+0x4c>
		s++, neg = 1;
  801640:	ff 45 08             	incl   0x8(%ebp)
  801643:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80164a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80164e:	74 06                	je     801656 <strtol+0x58>
  801650:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801654:	75 20                	jne    801676 <strtol+0x78>
  801656:	8b 45 08             	mov    0x8(%ebp),%eax
  801659:	8a 00                	mov    (%eax),%al
  80165b:	3c 30                	cmp    $0x30,%al
  80165d:	75 17                	jne    801676 <strtol+0x78>
  80165f:	8b 45 08             	mov    0x8(%ebp),%eax
  801662:	40                   	inc    %eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	3c 78                	cmp    $0x78,%al
  801667:	75 0d                	jne    801676 <strtol+0x78>
		s += 2, base = 16;
  801669:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80166d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801674:	eb 28                	jmp    80169e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801676:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80167a:	75 15                	jne    801691 <strtol+0x93>
  80167c:	8b 45 08             	mov    0x8(%ebp),%eax
  80167f:	8a 00                	mov    (%eax),%al
  801681:	3c 30                	cmp    $0x30,%al
  801683:	75 0c                	jne    801691 <strtol+0x93>
		s++, base = 8;
  801685:	ff 45 08             	incl   0x8(%ebp)
  801688:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80168f:	eb 0d                	jmp    80169e <strtol+0xa0>
	else if (base == 0)
  801691:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801695:	75 07                	jne    80169e <strtol+0xa0>
		base = 10;
  801697:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	8a 00                	mov    (%eax),%al
  8016a3:	3c 2f                	cmp    $0x2f,%al
  8016a5:	7e 19                	jle    8016c0 <strtol+0xc2>
  8016a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016aa:	8a 00                	mov    (%eax),%al
  8016ac:	3c 39                	cmp    $0x39,%al
  8016ae:	7f 10                	jg     8016c0 <strtol+0xc2>
			dig = *s - '0';
  8016b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b3:	8a 00                	mov    (%eax),%al
  8016b5:	0f be c0             	movsbl %al,%eax
  8016b8:	83 e8 30             	sub    $0x30,%eax
  8016bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016be:	eb 42                	jmp    801702 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	8a 00                	mov    (%eax),%al
  8016c5:	3c 60                	cmp    $0x60,%al
  8016c7:	7e 19                	jle    8016e2 <strtol+0xe4>
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	8a 00                	mov    (%eax),%al
  8016ce:	3c 7a                	cmp    $0x7a,%al
  8016d0:	7f 10                	jg     8016e2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d5:	8a 00                	mov    (%eax),%al
  8016d7:	0f be c0             	movsbl %al,%eax
  8016da:	83 e8 57             	sub    $0x57,%eax
  8016dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016e0:	eb 20                	jmp    801702 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	8a 00                	mov    (%eax),%al
  8016e7:	3c 40                	cmp    $0x40,%al
  8016e9:	7e 39                	jle    801724 <strtol+0x126>
  8016eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ee:	8a 00                	mov    (%eax),%al
  8016f0:	3c 5a                	cmp    $0x5a,%al
  8016f2:	7f 30                	jg     801724 <strtol+0x126>
			dig = *s - 'A' + 10;
  8016f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f7:	8a 00                	mov    (%eax),%al
  8016f9:	0f be c0             	movsbl %al,%eax
  8016fc:	83 e8 37             	sub    $0x37,%eax
  8016ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801702:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801705:	3b 45 10             	cmp    0x10(%ebp),%eax
  801708:	7d 19                	jge    801723 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80170a:	ff 45 08             	incl   0x8(%ebp)
  80170d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801710:	0f af 45 10          	imul   0x10(%ebp),%eax
  801714:	89 c2                	mov    %eax,%edx
  801716:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801719:	01 d0                	add    %edx,%eax
  80171b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80171e:	e9 7b ff ff ff       	jmp    80169e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801723:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801724:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801728:	74 08                	je     801732 <strtol+0x134>
		*endptr = (char *) s;
  80172a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172d:	8b 55 08             	mov    0x8(%ebp),%edx
  801730:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801732:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801736:	74 07                	je     80173f <strtol+0x141>
  801738:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80173b:	f7 d8                	neg    %eax
  80173d:	eb 03                	jmp    801742 <strtol+0x144>
  80173f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <ltostr>:

void
ltostr(long value, char *str)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
  801747:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80174a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801751:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801758:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80175c:	79 13                	jns    801771 <ltostr+0x2d>
	{
		neg = 1;
  80175e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801765:	8b 45 0c             	mov    0xc(%ebp),%eax
  801768:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80176b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80176e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801771:	8b 45 08             	mov    0x8(%ebp),%eax
  801774:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801779:	99                   	cltd   
  80177a:	f7 f9                	idiv   %ecx
  80177c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80177f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801782:	8d 50 01             	lea    0x1(%eax),%edx
  801785:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801788:	89 c2                	mov    %eax,%edx
  80178a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178d:	01 d0                	add    %edx,%eax
  80178f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801792:	83 c2 30             	add    $0x30,%edx
  801795:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801797:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80179a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80179f:	f7 e9                	imul   %ecx
  8017a1:	c1 fa 02             	sar    $0x2,%edx
  8017a4:	89 c8                	mov    %ecx,%eax
  8017a6:	c1 f8 1f             	sar    $0x1f,%eax
  8017a9:	29 c2                	sub    %eax,%edx
  8017ab:	89 d0                	mov    %edx,%eax
  8017ad:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017b0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017b4:	75 bb                	jne    801771 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017b6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c0:	48                   	dec    %eax
  8017c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017c4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017c8:	74 3d                	je     801807 <ltostr+0xc3>
		start = 1 ;
  8017ca:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017d1:	eb 34                	jmp    801807 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d9:	01 d0                	add    %edx,%eax
  8017db:	8a 00                	mov    (%eax),%al
  8017dd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e6:	01 c2                	add    %eax,%edx
  8017e8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ee:	01 c8                	add    %ecx,%eax
  8017f0:	8a 00                	mov    (%eax),%al
  8017f2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8017f4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fa:	01 c2                	add    %eax,%edx
  8017fc:	8a 45 eb             	mov    -0x15(%ebp),%al
  8017ff:	88 02                	mov    %al,(%edx)
		start++ ;
  801801:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801804:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801807:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80180a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80180d:	7c c4                	jl     8017d3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80180f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801812:	8b 45 0c             	mov    0xc(%ebp),%eax
  801815:	01 d0                	add    %edx,%eax
  801817:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80181a:	90                   	nop
  80181b:	c9                   	leave  
  80181c:	c3                   	ret    

0080181d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80181d:	55                   	push   %ebp
  80181e:	89 e5                	mov    %esp,%ebp
  801820:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801823:	ff 75 08             	pushl  0x8(%ebp)
  801826:	e8 c4 f9 ff ff       	call   8011ef <strlen>
  80182b:	83 c4 04             	add    $0x4,%esp
  80182e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801831:	ff 75 0c             	pushl  0xc(%ebp)
  801834:	e8 b6 f9 ff ff       	call   8011ef <strlen>
  801839:	83 c4 04             	add    $0x4,%esp
  80183c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80183f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801846:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80184d:	eb 17                	jmp    801866 <strcconcat+0x49>
		final[s] = str1[s] ;
  80184f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801852:	8b 45 10             	mov    0x10(%ebp),%eax
  801855:	01 c2                	add    %eax,%edx
  801857:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80185a:	8b 45 08             	mov    0x8(%ebp),%eax
  80185d:	01 c8                	add    %ecx,%eax
  80185f:	8a 00                	mov    (%eax),%al
  801861:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801863:	ff 45 fc             	incl   -0x4(%ebp)
  801866:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801869:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80186c:	7c e1                	jl     80184f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80186e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801875:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80187c:	eb 1f                	jmp    80189d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80187e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801881:	8d 50 01             	lea    0x1(%eax),%edx
  801884:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801887:	89 c2                	mov    %eax,%edx
  801889:	8b 45 10             	mov    0x10(%ebp),%eax
  80188c:	01 c2                	add    %eax,%edx
  80188e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801891:	8b 45 0c             	mov    0xc(%ebp),%eax
  801894:	01 c8                	add    %ecx,%eax
  801896:	8a 00                	mov    (%eax),%al
  801898:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80189a:	ff 45 f8             	incl   -0x8(%ebp)
  80189d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018a0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018a3:	7c d9                	jl     80187e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018a5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ab:	01 d0                	add    %edx,%eax
  8018ad:	c6 00 00             	movb   $0x0,(%eax)
}
  8018b0:	90                   	nop
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8018b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c2:	8b 00                	mov    (%eax),%eax
  8018c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ce:	01 d0                	add    %edx,%eax
  8018d0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018d6:	eb 0c                	jmp    8018e4 <strsplit+0x31>
			*string++ = 0;
  8018d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018db:	8d 50 01             	lea    0x1(%eax),%edx
  8018de:	89 55 08             	mov    %edx,0x8(%ebp)
  8018e1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e7:	8a 00                	mov    (%eax),%al
  8018e9:	84 c0                	test   %al,%al
  8018eb:	74 18                	je     801905 <strsplit+0x52>
  8018ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f0:	8a 00                	mov    (%eax),%al
  8018f2:	0f be c0             	movsbl %al,%eax
  8018f5:	50                   	push   %eax
  8018f6:	ff 75 0c             	pushl  0xc(%ebp)
  8018f9:	e8 83 fa ff ff       	call   801381 <strchr>
  8018fe:	83 c4 08             	add    $0x8,%esp
  801901:	85 c0                	test   %eax,%eax
  801903:	75 d3                	jne    8018d8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801905:	8b 45 08             	mov    0x8(%ebp),%eax
  801908:	8a 00                	mov    (%eax),%al
  80190a:	84 c0                	test   %al,%al
  80190c:	74 5a                	je     801968 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80190e:	8b 45 14             	mov    0x14(%ebp),%eax
  801911:	8b 00                	mov    (%eax),%eax
  801913:	83 f8 0f             	cmp    $0xf,%eax
  801916:	75 07                	jne    80191f <strsplit+0x6c>
		{
			return 0;
  801918:	b8 00 00 00 00       	mov    $0x0,%eax
  80191d:	eb 66                	jmp    801985 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80191f:	8b 45 14             	mov    0x14(%ebp),%eax
  801922:	8b 00                	mov    (%eax),%eax
  801924:	8d 48 01             	lea    0x1(%eax),%ecx
  801927:	8b 55 14             	mov    0x14(%ebp),%edx
  80192a:	89 0a                	mov    %ecx,(%edx)
  80192c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801933:	8b 45 10             	mov    0x10(%ebp),%eax
  801936:	01 c2                	add    %eax,%edx
  801938:	8b 45 08             	mov    0x8(%ebp),%eax
  80193b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80193d:	eb 03                	jmp    801942 <strsplit+0x8f>
			string++;
  80193f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	8a 00                	mov    (%eax),%al
  801947:	84 c0                	test   %al,%al
  801949:	74 8b                	je     8018d6 <strsplit+0x23>
  80194b:	8b 45 08             	mov    0x8(%ebp),%eax
  80194e:	8a 00                	mov    (%eax),%al
  801950:	0f be c0             	movsbl %al,%eax
  801953:	50                   	push   %eax
  801954:	ff 75 0c             	pushl  0xc(%ebp)
  801957:	e8 25 fa ff ff       	call   801381 <strchr>
  80195c:	83 c4 08             	add    $0x8,%esp
  80195f:	85 c0                	test   %eax,%eax
  801961:	74 dc                	je     80193f <strsplit+0x8c>
			string++;
	}
  801963:	e9 6e ff ff ff       	jmp    8018d6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801968:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801969:	8b 45 14             	mov    0x14(%ebp),%eax
  80196c:	8b 00                	mov    (%eax),%eax
  80196e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801975:	8b 45 10             	mov    0x10(%ebp),%eax
  801978:	01 d0                	add    %edx,%eax
  80197a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801980:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801985:	c9                   	leave  
  801986:	c3                   	ret    

00801987 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801987:	55                   	push   %ebp
  801988:	89 e5                	mov    %esp,%ebp
  80198a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80198d:	8b 45 08             	mov    0x8(%ebp),%eax
  801990:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801993:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80199a:	eb 4a                	jmp    8019e6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80199c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80199f:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a2:	01 c2                	add    %eax,%edx
  8019a4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019aa:	01 c8                	add    %ecx,%eax
  8019ac:	8a 00                	mov    (%eax),%al
  8019ae:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b6:	01 d0                	add    %edx,%eax
  8019b8:	8a 00                	mov    (%eax),%al
  8019ba:	3c 40                	cmp    $0x40,%al
  8019bc:	7e 25                	jle    8019e3 <str2lower+0x5c>
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c4:	01 d0                	add    %edx,%eax
  8019c6:	8a 00                	mov    (%eax),%al
  8019c8:	3c 5a                	cmp    $0x5a,%al
  8019ca:	7f 17                	jg     8019e3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	01 d0                	add    %edx,%eax
  8019d4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8019da:	01 ca                	add    %ecx,%edx
  8019dc:	8a 12                	mov    (%edx),%dl
  8019de:	83 c2 20             	add    $0x20,%edx
  8019e1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019e3:	ff 45 fc             	incl   -0x4(%ebp)
  8019e6:	ff 75 0c             	pushl  0xc(%ebp)
  8019e9:	e8 01 f8 ff ff       	call   8011ef <strlen>
  8019ee:	83 c4 04             	add    $0x4,%esp
  8019f1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f4:	7f a6                	jg     80199c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8019f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    

008019fb <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8019fb:	55                   	push   %ebp
  8019fc:	89 e5                	mov    %esp,%ebp
  8019fe:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a01:	a1 10 40 80 00       	mov    0x804010,%eax
  801a06:	85 c0                	test   %eax,%eax
  801a08:	74 2d                	je     801a37 <uheap_init+0x3c>
	{
		buddy_init();
  801a0a:	e8 38 0d 00 00       	call   802747 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a0f:	e8 e2 0b 00 00       	call   8025f6 <sys_get_uheap_strategy>
  801a14:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801a19:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801a20:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a23:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801a2a:	00 00 80 
		__firstTimeFlag = 0;
  801a2d:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801a34:	00 00 00 
	}
}
  801a37:	90                   	nop
  801a38:	c9                   	leave  
  801a39:	c3                   	ret    

00801a3a <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801a3a:	55                   	push   %ebp
  801a3b:	89 e5                	mov    %esp,%ebp
  801a3d:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801a40:	8b 45 08             	mov    0x8(%ebp),%eax
  801a43:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801a46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a49:	05 00 00 00 80       	add    $0x80000000,%eax
  801a4e:	c1 e8 0c             	shr    $0xc,%eax
  801a51:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801a54:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a57:	c9                   	leave  
  801a58:	c3                   	ret    

00801a59 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801a59:	55                   	push   %ebp
  801a5a:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	05 00 00 08 00       	add    $0x80000,%eax
  801a64:	c1 e0 0c             	shl    $0xc,%eax
}
  801a67:	5d                   	pop    %ebp
  801a68:	c3                   	ret    

00801a69 <uremgap>:

void uremgap(uint32 curgap)
{
  801a69:	55                   	push   %ebp
  801a6a:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a76:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801a7b:	74 1d                	je     801a9a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a80:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a87:	8b 55 08             	mov    0x8(%ebp),%edx
  801a8a:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801a91:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801a98:	eb 0f                	jmp    801aa9 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801aa4:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aac:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ab3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ab8:	74 1d                	je     801ad7 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801aba:	8b 45 08             	mov    0x8(%ebp),%eax
  801abd:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ac4:	8b 55 08             	mov    0x8(%ebp),%edx
  801ac7:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801ace:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801ad5:	eb 0f                	jmp    801ae6 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ada:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ae1:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae9:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801af0:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801af4:	8b 45 08             	mov    0x8(%ebp),%eax
  801af7:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801afe:	00 00 00 a0 
}
  801b02:	90                   	nop
  801b03:	5d                   	pop    %ebp
  801b04:	c3                   	ret    

00801b05 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801b05:	55                   	push   %ebp
  801b06:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801b08:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0b:	8b 55 08             	mov    0x8(%ebp),%edx
  801b0e:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801b15:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801b1c:	75 1a                	jne    801b38 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801b1e:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801b24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b27:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801b2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b31:	a3 08 40 80 00       	mov    %eax,0x804008
  801b36:	eb 21                	jmp    801b59 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801b38:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3b:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801b42:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b45:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b52:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801b59:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801b63:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b68:	74 16                	je     801b80 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801b6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801b74:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b77:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801b7e:	eb 08                	jmp    801b88 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801b80:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b83:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801b88:	90                   	nop
  801b89:	5d                   	pop    %ebp
  801b8a:	c3                   	ret    

00801b8b <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801b8b:	55                   	push   %ebp
  801b8c:	89 e5                	mov    %esp,%ebp
  801b8e:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801b91:	83 ec 0c             	sub    $0xc,%esp
  801b94:	68 00 10 00 00       	push   $0x1000
  801b99:	e8 6a 00 00 00       	call   801c08 <malloc>
  801b9e:	83 c4 10             	add    $0x10,%esp
  801ba1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ba4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ba8:	75 07                	jne    801bb1 <create_buddy_space+0x26>
  801baa:	b8 00 00 00 00       	mov    $0x0,%eax
  801baf:	eb 22                	jmp    801bd3 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801bb1:	83 ec 0c             	sub    $0xc,%esp
  801bb4:	ff 75 f4             	pushl  -0xc(%ebp)
  801bb7:	e8 7e fe ff ff       	call   801a3a <ugetindex>
  801bbc:	83 c4 10             	add    $0x10,%esp
  801bbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801bc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bc5:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801bcc:	01 00 00 00 
	return va;
  801bd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801bd3:	c9                   	leave  
  801bd4:	c3                   	ret    

00801bd5 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801bd5:	55                   	push   %ebp
  801bd6:	89 e5                	mov    %esp,%ebp
  801bd8:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801bdb:	ff 75 08             	pushl  0x8(%ebp)
  801bde:	e8 57 fe ff ff       	call   801a3a <ugetindex>
  801be3:	83 c4 04             	add    $0x4,%esp
  801be6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801be9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bec:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801bf3:	00 00 00 00 
	free(va);
  801bf7:	83 ec 0c             	sub    $0xc,%esp
  801bfa:	ff 75 08             	pushl  0x8(%ebp)
  801bfd:	e8 4c 02 00 00       	call   801e4e <free>
  801c02:	83 c4 10             	add    $0x10,%esp
}
  801c05:	90                   	nop
  801c06:	c9                   	leave  
  801c07:	c3                   	ret    

00801c08 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801c08:	55                   	push   %ebp
  801c09:	89 e5                	mov    %esp,%ebp
  801c0b:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c0e:	e8 e8 fd ff ff       	call   8019fb <uheap_init>
	if (size == 0) return NULL ;
  801c13:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c17:	75 0a                	jne    801c23 <malloc+0x1b>
  801c19:	b8 00 00 00 00       	mov    $0x0,%eax
  801c1e:	e9 29 02 00 00       	jmp    801e4c <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c23:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c2a:	77 13                	ja     801c3f <malloc+0x37>
  801c2c:	83 ec 0c             	sub    $0xc,%esp
  801c2f:	ff 75 08             	pushl  0x8(%ebp)
  801c32:	e8 ca 0b 00 00       	call   802801 <alloc_block>
  801c37:	83 c4 10             	add    $0x10,%esp
  801c3a:	e9 0d 02 00 00       	jmp    801e4c <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c3f:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c46:	76 0a                	jbe    801c52 <malloc+0x4a>
  801c48:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4d:	e9 fa 01 00 00       	jmp    801e4c <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801c52:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801c59:	8b 55 08             	mov    0x8(%ebp),%edx
  801c5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5f:	01 d0                	add    %edx,%eax
  801c61:	48                   	dec    %eax
  801c62:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c68:	ba 00 00 00 00       	mov    $0x0,%edx
  801c6d:	f7 75 ec             	divl   -0x14(%ebp)
  801c70:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c73:	29 d0                	sub    %edx,%eax
  801c75:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801c78:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801c7f:	a1 08 40 80 00       	mov    0x804008,%eax
  801c84:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c87:	eb 4b                	jmp    801cd4 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801c89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c93:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c96:	75 08                	jne    801ca0 <malloc+0x98>
			mx = cur;
  801c98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801c9e:	eb 3d                	jmp    801cdd <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ca0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ca7:	74 18                	je     801cc1 <malloc+0xb9>
  801ca9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cac:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801cb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801cbd:	39 c2                	cmp    %eax,%edx
  801cbf:	73 06                	jae    801cc7 <malloc+0xbf>
  801cc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801cc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cca:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801cd4:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801cdb:	75 ac                	jne    801c89 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801cdd:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ce4:	0f 84 a3 00 00 00    	je     801d8d <malloc+0x185>
  801cea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ced:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801cf4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cf7:	0f 86 90 00 00 00    	jbe    801d8d <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801cfd:	83 ec 0c             	sub    $0xc,%esp
  801d00:	ff 75 f0             	pushl  -0x10(%ebp)
  801d03:	e8 51 fd ff ff       	call   801a59 <ugetaddr>
  801d08:	83 c4 10             	add    $0x10,%esp
  801d0b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d11:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801d18:	2b 45 08             	sub    0x8(%ebp),%eax
  801d1b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d21:	c1 e8 0c             	shr    $0xc,%eax
  801d24:	89 c2                	mov    %eax,%edx
  801d26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d29:	01 d0                	add    %edx,%eax
  801d2b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d31:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801d38:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d3b:	83 ec 0c             	sub    $0xc,%esp
  801d3e:	ff 75 f0             	pushl  -0x10(%ebp)
  801d41:	e8 23 fd ff ff       	call   801a69 <uremgap>
  801d46:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4c:	8b 55 08             	mov    0x8(%ebp),%edx
  801d4f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801d56:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d59:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d5c:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801d63:	83 ec 08             	sub    $0x8,%esp
  801d66:	ff 75 dc             	pushl  -0x24(%ebp)
  801d69:	ff 75 d8             	pushl  -0x28(%ebp)
  801d6c:	e8 94 fd ff ff       	call   801b05 <uaddgap>
  801d71:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d74:	83 ec 08             	sub    $0x8,%esp
  801d77:	ff 75 08             	pushl  0x8(%ebp)
  801d7a:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d7d:	e8 a9 09 00 00       	call   80272b <sys_allocate_user_mem>
  801d82:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801d85:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d88:	e9 bf 00 00 00       	jmp    801e4c <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801d8d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d94:	74 51                	je     801de7 <malloc+0x1df>
  801d96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d99:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801da0:	3b 45 08             	cmp    0x8(%ebp),%eax
  801da3:	75 42                	jne    801de7 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801da5:	83 ec 0c             	sub    $0xc,%esp
  801da8:	ff 75 f0             	pushl  -0x10(%ebp)
  801dab:	e8 a9 fc ff ff       	call   801a59 <ugetaddr>
  801db0:	83 c4 10             	add    $0x10,%esp
  801db3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801db6:	83 ec 0c             	sub    $0xc,%esp
  801db9:	ff 75 f0             	pushl  -0x10(%ebp)
  801dbc:	e8 a8 fc ff ff       	call   801a69 <uremgap>
  801dc1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801dc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dc7:	8b 55 08             	mov    0x8(%ebp),%edx
  801dca:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801dd1:	83 ec 08             	sub    $0x8,%esp
  801dd4:	ff 75 08             	pushl  0x8(%ebp)
  801dd7:	ff 75 d4             	pushl  -0x2c(%ebp)
  801dda:	e8 4c 09 00 00       	call   80272b <sys_allocate_user_mem>
  801ddf:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801de2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801de5:	eb 65                	jmp    801e4c <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801de7:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801dec:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801df1:	29 c2                	sub    %eax,%edx
  801df3:	89 d0                	mov    %edx,%eax
  801df5:	3b 45 08             	cmp    0x8(%ebp),%eax
  801df8:	73 07                	jae    801e01 <malloc+0x1f9>
  801dfa:	b8 00 00 00 00       	mov    $0x0,%eax
  801dff:	eb 4b                	jmp    801e4c <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801e01:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801e06:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801e09:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e0c:	83 ec 0c             	sub    $0xc,%esp
  801e0f:	50                   	push   %eax
  801e10:	e8 25 fc ff ff       	call   801a3a <ugetindex>
  801e15:	83 c4 10             	add    $0x10,%esp
  801e18:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e1b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e1e:	8b 55 08             	mov    0x8(%ebp),%edx
  801e21:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801e28:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e31:	01 d0                	add    %edx,%eax
  801e33:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801e38:	83 ec 08             	sub    $0x8,%esp
  801e3b:	ff 75 08             	pushl  0x8(%ebp)
  801e3e:	ff 75 d0             	pushl  -0x30(%ebp)
  801e41:	e8 e5 08 00 00       	call   80272b <sys_allocate_user_mem>
  801e46:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e49:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e4c:	c9                   	leave  
  801e4d:	c3                   	ret    

00801e4e <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e4e:	55                   	push   %ebp
  801e4f:	89 e5                	mov    %esp,%ebp
  801e51:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e54:	8b 45 08             	mov    0x8(%ebp),%eax
  801e57:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e5d:	85 c0                	test   %eax,%eax
  801e5f:	0f 89 fd 01 00 00    	jns    802062 <free+0x214>
  801e65:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801e6a:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e6d:	0f 83 ef 01 00 00    	jae    802062 <free+0x214>
  801e73:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e77:	0f 84 e5 01 00 00    	je     802062 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801e7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e80:	50                   	push   %eax
  801e81:	e8 b4 fb ff ff       	call   801a3a <ugetindex>
  801e86:	83 c4 04             	add    $0x4,%esp
  801e89:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801e8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e8f:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801e96:	85 c0                	test   %eax,%eax
  801e98:	74 13                	je     801ead <free+0x5f>
		free_block(virtual_address);
  801e9a:	83 ec 0c             	sub    $0xc,%esp
  801e9d:	ff 75 08             	pushl  0x8(%ebp)
  801ea0:	e8 12 0e 00 00       	call   802cb7 <free_block>
  801ea5:	83 c4 10             	add    $0x10,%esp
		return;
  801ea8:	e9 b9 01 00 00       	jmp    802066 <free+0x218>
	}
	uint32 size = usz[index];
  801ead:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801eb7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801eba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ec0:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ec7:	a1 08 40 80 00       	mov    0x804008,%eax
  801ecc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ecf:	eb 1b                	jmp    801eec <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ed1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ed7:	73 1e                	jae    801ef7 <free+0xa9>
  801ed9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801edf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ee9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eec:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ef3:	75 dc                	jne    801ed1 <free+0x83>
  801ef5:	eb 01                	jmp    801ef8 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ef7:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ef8:	83 ec 08             	sub    $0x8,%esp
  801efb:	ff 75 e0             	pushl  -0x20(%ebp)
  801efe:	ff 75 f0             	pushl  -0x10(%ebp)
  801f01:	e8 ff fb ff ff       	call   801b05 <uaddgap>
  801f06:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801f09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f0c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f13:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f19:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f20:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f23:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f2a:	74 55                	je     801f81 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f36:	c1 e8 0c             	shr    $0xc,%eax
  801f39:	89 c2                	mov    %eax,%edx
  801f3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3e:	01 d0                	add    %edx,%eax
  801f40:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f43:	75 3c                	jne    801f81 <free+0x133>
			usz[cur] += usz[nxt];
  801f45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f48:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801f4f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f52:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f59:	01 c2                	add    %eax,%edx
  801f5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f5e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801f65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f68:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801f6f:	00 00 00 00 
			uremgap(nxt);
  801f73:	83 ec 0c             	sub    $0xc,%esp
  801f76:	ff 75 dc             	pushl  -0x24(%ebp)
  801f79:	e8 eb fa ff ff       	call   801a69 <uremgap>
  801f7e:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801f81:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801f88:	74 5b                	je     801fe5 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801f8a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f8d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f94:	c1 e8 0c             	shr    $0xc,%eax
  801f97:	89 c2                	mov    %eax,%edx
  801f99:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f9c:	01 d0                	add    %edx,%eax
  801f9e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fa1:	75 42                	jne    801fe5 <free+0x197>
			usz[prv] += usz[cur];
  801fa3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fa6:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801fad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801fb7:	01 c2                	add    %eax,%edx
  801fb9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fbc:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801fc3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fc6:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801fcd:	00 00 00 00 
			uremgap(cur);
  801fd1:	83 ec 0c             	sub    $0xc,%esp
  801fd4:	ff 75 e0             	pushl  -0x20(%ebp)
  801fd7:	e8 8d fa ff ff       	call   801a69 <uremgap>
  801fdc:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801fdf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fe2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801fe5:	83 ec 08             	sub    $0x8,%esp
  801fe8:	ff 75 e4             	pushl  -0x1c(%ebp)
  801feb:	ff 75 ec             	pushl  -0x14(%ebp)
  801fee:	e8 1c 07 00 00       	call   80270f <sys_free_user_mem>
  801ff3:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ff6:	eb 5c                	jmp    802054 <free+0x206>
		uint32 tmp = ULastGap;
  801ff8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ffd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802000:	83 ec 0c             	sub    $0xc,%esp
  802003:	ff 75 d4             	pushl  -0x2c(%ebp)
  802006:	e8 4e fa ff ff       	call   801a59 <ugetaddr>
  80200b:	83 c4 10             	add    $0x10,%esp
  80200e:	89 c2                	mov    %eax,%edx
  802010:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802013:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80201a:	01 c2                	add    %eax,%edx
  80201c:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802021:	39 c2                	cmp    %eax,%edx
  802023:	75 40                	jne    802065 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802025:	83 ec 0c             	sub    $0xc,%esp
  802028:	ff 75 d4             	pushl  -0x2c(%ebp)
  80202b:	e8 29 fa ff ff       	call   801a59 <ugetaddr>
  802030:	83 c4 10             	add    $0x10,%esp
  802033:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  802038:	83 ec 0c             	sub    $0xc,%esp
  80203b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80203e:	e8 26 fa ff ff       	call   801a69 <uremgap>
  802043:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802046:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802049:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802050:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802054:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802059:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80205e:	75 98                	jne    801ff8 <free+0x1aa>
  802060:	eb 04                	jmp    802066 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802062:	90                   	nop
  802063:	eb 01                	jmp    802066 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802065:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802066:	c9                   	leave  
  802067:	c3                   	ret    

00802068 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802068:	55                   	push   %ebp
  802069:	89 e5                	mov    %esp,%ebp
  80206b:	83 ec 38             	sub    $0x38,%esp
  80206e:	8b 45 10             	mov    0x10(%ebp),%eax
  802071:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802074:	e8 82 f9 ff ff       	call   8019fb <uheap_init>
	if (size == 0) return NULL ;
  802079:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80207d:	75 0a                	jne    802089 <smalloc+0x21>
  80207f:	b8 00 00 00 00       	mov    $0x0,%eax
  802084:	e9 87 00 00 00       	jmp    802110 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802089:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802090:	8b 55 0c             	mov    0xc(%ebp),%edx
  802093:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802096:	01 d0                	add    %edx,%eax
  802098:	48                   	dec    %eax
  802099:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80209c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80209f:	ba 00 00 00 00       	mov    $0x0,%edx
  8020a4:	f7 75 f4             	divl   -0xc(%ebp)
  8020a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020aa:	29 d0                	sub    %edx,%eax
  8020ac:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020af:	83 ec 0c             	sub    $0xc,%esp
  8020b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8020b5:	e8 4e fb ff ff       	call   801c08 <malloc>
  8020ba:	83 c4 10             	add    $0x10,%esp
  8020bd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020c0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020c4:	75 07                	jne    8020cd <smalloc+0x65>
  8020c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8020cb:	eb 43                	jmp    802110 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020cd:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020d1:	ff 75 e8             	pushl  -0x18(%ebp)
  8020d4:	50                   	push   %eax
  8020d5:	ff 75 0c             	pushl  0xc(%ebp)
  8020d8:	ff 75 08             	pushl  0x8(%ebp)
  8020db:	e8 eb 02 00 00       	call   8023cb <sys_create_shared_object>
  8020e0:	83 c4 10             	add    $0x10,%esp
  8020e3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8020e6:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8020ea:	74 0c                	je     8020f8 <smalloc+0x90>
  8020ec:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8020f0:	74 06                	je     8020f8 <smalloc+0x90>
  8020f2:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8020f6:	75 15                	jne    80210d <smalloc+0xa5>
		free(va);
  8020f8:	83 ec 0c             	sub    $0xc,%esp
  8020fb:	ff 75 e8             	pushl  -0x18(%ebp)
  8020fe:	e8 4b fd ff ff       	call   801e4e <free>
  802103:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802106:	b8 00 00 00 00       	mov    $0x0,%eax
  80210b:	eb 03                	jmp    802110 <smalloc+0xa8>
	}
	return va;
  80210d:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802110:	c9                   	leave  
  802111:	c3                   	ret    

00802112 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802112:	55                   	push   %ebp
  802113:	89 e5                	mov    %esp,%ebp
  802115:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802118:	e8 de f8 ff ff       	call   8019fb <uheap_init>
	//==============================================================
	int size = 0;
  80211d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802124:	8b 45 08             	mov    0x8(%ebp),%eax
  802127:	83 ec 04             	sub    $0x4,%esp
  80212a:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80212d:	52                   	push   %edx
  80212e:	ff 75 0c             	pushl  0xc(%ebp)
  802131:	50                   	push   %eax
  802132:	e8 be 02 00 00       	call   8023f5 <sys_get_share_info>
  802137:	83 c4 10             	add    $0x10,%esp
  80213a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80213d:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802141:	75 07                	jne    80214a <sget+0x38>
  802143:	b8 00 00 00 00       	mov    $0x0,%eax
  802148:	eb 6b                	jmp    8021b5 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80214a:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802151:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802154:	89 c2                	mov    %eax,%edx
  802156:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802159:	01 d0                	add    %edx,%eax
  80215b:	48                   	dec    %eax
  80215c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80215f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802162:	ba 00 00 00 00       	mov    $0x0,%edx
  802167:	f7 75 f0             	divl   -0x10(%ebp)
  80216a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80216d:	29 d0                	sub    %edx,%eax
  80216f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802172:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802175:	83 ec 0c             	sub    $0xc,%esp
  802178:	50                   	push   %eax
  802179:	e8 8a fa ff ff       	call   801c08 <malloc>
  80217e:	83 c4 10             	add    $0x10,%esp
  802181:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802184:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802188:	75 07                	jne    802191 <sget+0x7f>
  80218a:	b8 00 00 00 00       	mov    $0x0,%eax
  80218f:	eb 24                	jmp    8021b5 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802191:	83 ec 08             	sub    $0x8,%esp
  802194:	ff 75 e8             	pushl  -0x18(%ebp)
  802197:	ff 75 f4             	pushl  -0xc(%ebp)
  80219a:	e8 74 02 00 00       	call   802413 <sys_get_shared_object>
  80219f:	83 c4 10             	add    $0x10,%esp
  8021a2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8021a5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021a9:	75 05                	jne    8021b0 <sget+0x9e>
  8021ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021ae:	eb 05                	jmp    8021b5 <sget+0xa3>
	else return NULL;
  8021b0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021b5:	c9                   	leave  
  8021b6:	c3                   	ret    

008021b7 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8021b7:	55                   	push   %ebp
  8021b8:	89 e5                	mov    %esp,%ebp
  8021ba:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8021bd:	83 ec 04             	sub    $0x4,%esp
  8021c0:	68 28 3a 80 00       	push   $0x803a28
  8021c5:	68 0b 01 00 00       	push   $0x10b
  8021ca:	68 4c 3a 80 00       	push   $0x803a4c
  8021cf:	e8 74 e6 ff ff       	call   800848 <_panic>

008021d4 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021d4:	55                   	push   %ebp
  8021d5:	89 e5                	mov    %esp,%ebp
  8021d7:	57                   	push   %edi
  8021d8:	56                   	push   %esi
  8021d9:	53                   	push   %ebx
  8021da:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021e6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021e9:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021ec:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8021ef:	cd 30                	int    $0x30
  8021f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8021f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8021f7:	83 c4 10             	add    $0x10,%esp
  8021fa:	5b                   	pop    %ebx
  8021fb:	5e                   	pop    %esi
  8021fc:	5f                   	pop    %edi
  8021fd:	5d                   	pop    %ebp
  8021fe:	c3                   	ret    

008021ff <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8021ff:	55                   	push   %ebp
  802200:	89 e5                	mov    %esp,%ebp
  802202:	83 ec 04             	sub    $0x4,%esp
  802205:	8b 45 10             	mov    0x10(%ebp),%eax
  802208:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80220b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80220e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802212:	8b 45 08             	mov    0x8(%ebp),%eax
  802215:	6a 00                	push   $0x0
  802217:	51                   	push   %ecx
  802218:	52                   	push   %edx
  802219:	ff 75 0c             	pushl  0xc(%ebp)
  80221c:	50                   	push   %eax
  80221d:	6a 00                	push   $0x0
  80221f:	e8 b0 ff ff ff       	call   8021d4 <syscall>
  802224:	83 c4 18             	add    $0x18,%esp
}
  802227:	90                   	nop
  802228:	c9                   	leave  
  802229:	c3                   	ret    

0080222a <sys_cgetc>:

int
sys_cgetc(void)
{
  80222a:	55                   	push   %ebp
  80222b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80222d:	6a 00                	push   $0x0
  80222f:	6a 00                	push   $0x0
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	6a 00                	push   $0x0
  802237:	6a 02                	push   $0x2
  802239:	e8 96 ff ff ff       	call   8021d4 <syscall>
  80223e:	83 c4 18             	add    $0x18,%esp
}
  802241:	c9                   	leave  
  802242:	c3                   	ret    

00802243 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802243:	55                   	push   %ebp
  802244:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802246:	6a 00                	push   $0x0
  802248:	6a 00                	push   $0x0
  80224a:	6a 00                	push   $0x0
  80224c:	6a 00                	push   $0x0
  80224e:	6a 00                	push   $0x0
  802250:	6a 03                	push   $0x3
  802252:	e8 7d ff ff ff       	call   8021d4 <syscall>
  802257:	83 c4 18             	add    $0x18,%esp
}
  80225a:	90                   	nop
  80225b:	c9                   	leave  
  80225c:	c3                   	ret    

0080225d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80225d:	55                   	push   %ebp
  80225e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	6a 04                	push   $0x4
  80226c:	e8 63 ff ff ff       	call   8021d4 <syscall>
  802271:	83 c4 18             	add    $0x18,%esp
}
  802274:	90                   	nop
  802275:	c9                   	leave  
  802276:	c3                   	ret    

00802277 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802277:	55                   	push   %ebp
  802278:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80227a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	52                   	push   %edx
  802287:	50                   	push   %eax
  802288:	6a 08                	push   $0x8
  80228a:	e8 45 ff ff ff       	call   8021d4 <syscall>
  80228f:	83 c4 18             	add    $0x18,%esp
}
  802292:	c9                   	leave  
  802293:	c3                   	ret    

00802294 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802294:	55                   	push   %ebp
  802295:	89 e5                	mov    %esp,%ebp
  802297:	56                   	push   %esi
  802298:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802299:	8b 75 18             	mov    0x18(%ebp),%esi
  80229c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80229f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a8:	56                   	push   %esi
  8022a9:	53                   	push   %ebx
  8022aa:	51                   	push   %ecx
  8022ab:	52                   	push   %edx
  8022ac:	50                   	push   %eax
  8022ad:	6a 09                	push   $0x9
  8022af:	e8 20 ff ff ff       	call   8021d4 <syscall>
  8022b4:	83 c4 18             	add    $0x18,%esp
}
  8022b7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022ba:	5b                   	pop    %ebx
  8022bb:	5e                   	pop    %esi
  8022bc:	5d                   	pop    %ebp
  8022bd:	c3                   	ret    

008022be <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022c1:	6a 00                	push   $0x0
  8022c3:	6a 00                	push   $0x0
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 00                	push   $0x0
  8022c9:	ff 75 08             	pushl  0x8(%ebp)
  8022cc:	6a 0a                	push   $0xa
  8022ce:	e8 01 ff ff ff       	call   8021d4 <syscall>
  8022d3:	83 c4 18             	add    $0x18,%esp
}
  8022d6:	c9                   	leave  
  8022d7:	c3                   	ret    

008022d8 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022d8:	55                   	push   %ebp
  8022d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022db:	6a 00                	push   $0x0
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	ff 75 0c             	pushl  0xc(%ebp)
  8022e4:	ff 75 08             	pushl  0x8(%ebp)
  8022e7:	6a 0b                	push   $0xb
  8022e9:	e8 e6 fe ff ff       	call   8021d4 <syscall>
  8022ee:	83 c4 18             	add    $0x18,%esp
}
  8022f1:	c9                   	leave  
  8022f2:	c3                   	ret    

008022f3 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8022f3:	55                   	push   %ebp
  8022f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8022f6:	6a 00                	push   $0x0
  8022f8:	6a 00                	push   $0x0
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 00                	push   $0x0
  8022fe:	6a 00                	push   $0x0
  802300:	6a 0c                	push   $0xc
  802302:	e8 cd fe ff ff       	call   8021d4 <syscall>
  802307:	83 c4 18             	add    $0x18,%esp
}
  80230a:	c9                   	leave  
  80230b:	c3                   	ret    

0080230c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80230c:	55                   	push   %ebp
  80230d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80230f:	6a 00                	push   $0x0
  802311:	6a 00                	push   $0x0
  802313:	6a 00                	push   $0x0
  802315:	6a 00                	push   $0x0
  802317:	6a 00                	push   $0x0
  802319:	6a 0d                	push   $0xd
  80231b:	e8 b4 fe ff ff       	call   8021d4 <syscall>
  802320:	83 c4 18             	add    $0x18,%esp
}
  802323:	c9                   	leave  
  802324:	c3                   	ret    

00802325 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802325:	55                   	push   %ebp
  802326:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802328:	6a 00                	push   $0x0
  80232a:	6a 00                	push   $0x0
  80232c:	6a 00                	push   $0x0
  80232e:	6a 00                	push   $0x0
  802330:	6a 00                	push   $0x0
  802332:	6a 0e                	push   $0xe
  802334:	e8 9b fe ff ff       	call   8021d4 <syscall>
  802339:	83 c4 18             	add    $0x18,%esp
}
  80233c:	c9                   	leave  
  80233d:	c3                   	ret    

0080233e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80233e:	55                   	push   %ebp
  80233f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	6a 00                	push   $0x0
  802347:	6a 00                	push   $0x0
  802349:	6a 00                	push   $0x0
  80234b:	6a 0f                	push   $0xf
  80234d:	e8 82 fe ff ff       	call   8021d4 <syscall>
  802352:	83 c4 18             	add    $0x18,%esp
}
  802355:	c9                   	leave  
  802356:	c3                   	ret    

00802357 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802357:	55                   	push   %ebp
  802358:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80235a:	6a 00                	push   $0x0
  80235c:	6a 00                	push   $0x0
  80235e:	6a 00                	push   $0x0
  802360:	6a 00                	push   $0x0
  802362:	ff 75 08             	pushl  0x8(%ebp)
  802365:	6a 10                	push   $0x10
  802367:	e8 68 fe ff ff       	call   8021d4 <syscall>
  80236c:	83 c4 18             	add    $0x18,%esp
}
  80236f:	c9                   	leave  
  802370:	c3                   	ret    

00802371 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802371:	55                   	push   %ebp
  802372:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802374:	6a 00                	push   $0x0
  802376:	6a 00                	push   $0x0
  802378:	6a 00                	push   $0x0
  80237a:	6a 00                	push   $0x0
  80237c:	6a 00                	push   $0x0
  80237e:	6a 11                	push   $0x11
  802380:	e8 4f fe ff ff       	call   8021d4 <syscall>
  802385:	83 c4 18             	add    $0x18,%esp
}
  802388:	90                   	nop
  802389:	c9                   	leave  
  80238a:	c3                   	ret    

0080238b <sys_cputc>:

void
sys_cputc(const char c)
{
  80238b:	55                   	push   %ebp
  80238c:	89 e5                	mov    %esp,%ebp
  80238e:	83 ec 04             	sub    $0x4,%esp
  802391:	8b 45 08             	mov    0x8(%ebp),%eax
  802394:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802397:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80239b:	6a 00                	push   $0x0
  80239d:	6a 00                	push   $0x0
  80239f:	6a 00                	push   $0x0
  8023a1:	6a 00                	push   $0x0
  8023a3:	50                   	push   %eax
  8023a4:	6a 01                	push   $0x1
  8023a6:	e8 29 fe ff ff       	call   8021d4 <syscall>
  8023ab:	83 c4 18             	add    $0x18,%esp
}
  8023ae:	90                   	nop
  8023af:	c9                   	leave  
  8023b0:	c3                   	ret    

008023b1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023b1:	55                   	push   %ebp
  8023b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023b4:	6a 00                	push   $0x0
  8023b6:	6a 00                	push   $0x0
  8023b8:	6a 00                	push   $0x0
  8023ba:	6a 00                	push   $0x0
  8023bc:	6a 00                	push   $0x0
  8023be:	6a 14                	push   $0x14
  8023c0:	e8 0f fe ff ff       	call   8021d4 <syscall>
  8023c5:	83 c4 18             	add    $0x18,%esp
}
  8023c8:	90                   	nop
  8023c9:	c9                   	leave  
  8023ca:	c3                   	ret    

008023cb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
  8023ce:	83 ec 04             	sub    $0x4,%esp
  8023d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8023d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023d7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023da:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023de:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e1:	6a 00                	push   $0x0
  8023e3:	51                   	push   %ecx
  8023e4:	52                   	push   %edx
  8023e5:	ff 75 0c             	pushl  0xc(%ebp)
  8023e8:	50                   	push   %eax
  8023e9:	6a 15                	push   $0x15
  8023eb:	e8 e4 fd ff ff       	call   8021d4 <syscall>
  8023f0:	83 c4 18             	add    $0x18,%esp
}
  8023f3:	c9                   	leave  
  8023f4:	c3                   	ret    

008023f5 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8023f5:	55                   	push   %ebp
  8023f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8023f8:	8b 55 10             	mov    0x10(%ebp),%edx
  8023fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023fe:	6a 00                	push   $0x0
  802400:	6a 00                	push   $0x0
  802402:	52                   	push   %edx
  802403:	50                   	push   %eax
  802404:	ff 75 08             	pushl  0x8(%ebp)
  802407:	6a 16                	push   $0x16
  802409:	e8 c6 fd ff ff       	call   8021d4 <syscall>
  80240e:	83 c4 18             	add    $0x18,%esp
}
  802411:	c9                   	leave  
  802412:	c3                   	ret    

00802413 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802413:	55                   	push   %ebp
  802414:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802416:	8b 55 0c             	mov    0xc(%ebp),%edx
  802419:	8b 45 08             	mov    0x8(%ebp),%eax
  80241c:	6a 00                	push   $0x0
  80241e:	6a 00                	push   $0x0
  802420:	6a 00                	push   $0x0
  802422:	52                   	push   %edx
  802423:	50                   	push   %eax
  802424:	6a 17                	push   $0x17
  802426:	e8 a9 fd ff ff       	call   8021d4 <syscall>
  80242b:	83 c4 18             	add    $0x18,%esp
}
  80242e:	c9                   	leave  
  80242f:	c3                   	ret    

00802430 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802430:	55                   	push   %ebp
  802431:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802433:	8b 55 0c             	mov    0xc(%ebp),%edx
  802436:	8b 45 08             	mov    0x8(%ebp),%eax
  802439:	6a 00                	push   $0x0
  80243b:	6a 00                	push   $0x0
  80243d:	6a 00                	push   $0x0
  80243f:	52                   	push   %edx
  802440:	50                   	push   %eax
  802441:	6a 18                	push   $0x18
  802443:	e8 8c fd ff ff       	call   8021d4 <syscall>
  802448:	83 c4 18             	add    $0x18,%esp
}
  80244b:	c9                   	leave  
  80244c:	c3                   	ret    

0080244d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80244d:	55                   	push   %ebp
  80244e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802450:	8b 45 08             	mov    0x8(%ebp),%eax
  802453:	6a 00                	push   $0x0
  802455:	ff 75 14             	pushl  0x14(%ebp)
  802458:	ff 75 10             	pushl  0x10(%ebp)
  80245b:	ff 75 0c             	pushl  0xc(%ebp)
  80245e:	50                   	push   %eax
  80245f:	6a 19                	push   $0x19
  802461:	e8 6e fd ff ff       	call   8021d4 <syscall>
  802466:	83 c4 18             	add    $0x18,%esp
}
  802469:	c9                   	leave  
  80246a:	c3                   	ret    

0080246b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80246b:	55                   	push   %ebp
  80246c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80246e:	8b 45 08             	mov    0x8(%ebp),%eax
  802471:	6a 00                	push   $0x0
  802473:	6a 00                	push   $0x0
  802475:	6a 00                	push   $0x0
  802477:	6a 00                	push   $0x0
  802479:	50                   	push   %eax
  80247a:	6a 1a                	push   $0x1a
  80247c:	e8 53 fd ff ff       	call   8021d4 <syscall>
  802481:	83 c4 18             	add    $0x18,%esp
}
  802484:	90                   	nop
  802485:	c9                   	leave  
  802486:	c3                   	ret    

00802487 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802487:	55                   	push   %ebp
  802488:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80248a:	8b 45 08             	mov    0x8(%ebp),%eax
  80248d:	6a 00                	push   $0x0
  80248f:	6a 00                	push   $0x0
  802491:	6a 00                	push   $0x0
  802493:	6a 00                	push   $0x0
  802495:	50                   	push   %eax
  802496:	6a 1b                	push   $0x1b
  802498:	e8 37 fd ff ff       	call   8021d4 <syscall>
  80249d:	83 c4 18             	add    $0x18,%esp
}
  8024a0:	c9                   	leave  
  8024a1:	c3                   	ret    

008024a2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024a2:	55                   	push   %ebp
  8024a3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 00                	push   $0x0
  8024a9:	6a 00                	push   $0x0
  8024ab:	6a 00                	push   $0x0
  8024ad:	6a 00                	push   $0x0
  8024af:	6a 05                	push   $0x5
  8024b1:	e8 1e fd ff ff       	call   8021d4 <syscall>
  8024b6:	83 c4 18             	add    $0x18,%esp
}
  8024b9:	c9                   	leave  
  8024ba:	c3                   	ret    

008024bb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024bb:	55                   	push   %ebp
  8024bc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024be:	6a 00                	push   $0x0
  8024c0:	6a 00                	push   $0x0
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	6a 00                	push   $0x0
  8024c8:	6a 06                	push   $0x6
  8024ca:	e8 05 fd ff ff       	call   8021d4 <syscall>
  8024cf:	83 c4 18             	add    $0x18,%esp
}
  8024d2:	c9                   	leave  
  8024d3:	c3                   	ret    

008024d4 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024d4:	55                   	push   %ebp
  8024d5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024d7:	6a 00                	push   $0x0
  8024d9:	6a 00                	push   $0x0
  8024db:	6a 00                	push   $0x0
  8024dd:	6a 00                	push   $0x0
  8024df:	6a 00                	push   $0x0
  8024e1:	6a 07                	push   $0x7
  8024e3:	e8 ec fc ff ff       	call   8021d4 <syscall>
  8024e8:	83 c4 18             	add    $0x18,%esp
}
  8024eb:	c9                   	leave  
  8024ec:	c3                   	ret    

008024ed <sys_exit_env>:


void sys_exit_env(void)
{
  8024ed:	55                   	push   %ebp
  8024ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8024f0:	6a 00                	push   $0x0
  8024f2:	6a 00                	push   $0x0
  8024f4:	6a 00                	push   $0x0
  8024f6:	6a 00                	push   $0x0
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 1c                	push   $0x1c
  8024fc:	e8 d3 fc ff ff       	call   8021d4 <syscall>
  802501:	83 c4 18             	add    $0x18,%esp
}
  802504:	90                   	nop
  802505:	c9                   	leave  
  802506:	c3                   	ret    

00802507 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802507:	55                   	push   %ebp
  802508:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80250a:	6a 00                	push   $0x0
  80250c:	6a 00                	push   $0x0
  80250e:	ff 75 10             	pushl  0x10(%ebp)
  802511:	ff 75 0c             	pushl  0xc(%ebp)
  802514:	ff 75 08             	pushl  0x8(%ebp)
  802517:	6a 13                	push   $0x13
  802519:	e8 b6 fc ff ff       	call   8021d4 <syscall>
  80251e:	83 c4 18             	add    $0x18,%esp
	return ;
  802521:	90                   	nop
}
  802522:	c9                   	leave  
  802523:	c3                   	ret    

00802524 <sys_rcr2>:
uint32 sys_rcr2()
{
  802524:	55                   	push   %ebp
  802525:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802527:	6a 00                	push   $0x0
  802529:	6a 00                	push   $0x0
  80252b:	6a 00                	push   $0x0
  80252d:	6a 00                	push   $0x0
  80252f:	6a 00                	push   $0x0
  802531:	6a 1e                	push   $0x1e
  802533:	e8 9c fc ff ff       	call   8021d4 <syscall>
  802538:	83 c4 18             	add    $0x18,%esp
}
  80253b:	c9                   	leave  
  80253c:	c3                   	ret    

0080253d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80253d:	55                   	push   %ebp
  80253e:	89 e5                	mov    %esp,%ebp
  802540:	83 ec 04             	sub    $0x4,%esp
  802543:	8b 45 08             	mov    0x8(%ebp),%eax
  802546:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802549:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	50                   	push   %eax
  802556:	6a 1f                	push   $0x1f
  802558:	e8 77 fc ff ff       	call   8021d4 <syscall>
  80255d:	83 c4 18             	add    $0x18,%esp
	return ;
  802560:	90                   	nop
}
  802561:	c9                   	leave  
  802562:	c3                   	ret    

00802563 <rsttst>:
void rsttst()
{
  802563:	55                   	push   %ebp
  802564:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 21                	push   $0x21
  802572:	e8 5d fc ff ff       	call   8021d4 <syscall>
  802577:	83 c4 18             	add    $0x18,%esp
	return ;
  80257a:	90                   	nop
}
  80257b:	c9                   	leave  
  80257c:	c3                   	ret    

0080257d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80257d:	55                   	push   %ebp
  80257e:	89 e5                	mov    %esp,%ebp
  802580:	83 ec 04             	sub    $0x4,%esp
  802583:	8b 45 14             	mov    0x14(%ebp),%eax
  802586:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802589:	8b 55 18             	mov    0x18(%ebp),%edx
  80258c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802590:	52                   	push   %edx
  802591:	50                   	push   %eax
  802592:	ff 75 10             	pushl  0x10(%ebp)
  802595:	ff 75 0c             	pushl  0xc(%ebp)
  802598:	ff 75 08             	pushl  0x8(%ebp)
  80259b:	6a 20                	push   $0x20
  80259d:	e8 32 fc ff ff       	call   8021d4 <syscall>
  8025a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a5:	90                   	nop
}
  8025a6:	c9                   	leave  
  8025a7:	c3                   	ret    

008025a8 <chktst>:
void chktst(uint32 n)
{
  8025a8:	55                   	push   %ebp
  8025a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	ff 75 08             	pushl  0x8(%ebp)
  8025b6:	6a 22                	push   $0x22
  8025b8:	e8 17 fc ff ff       	call   8021d4 <syscall>
  8025bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8025c0:	90                   	nop
}
  8025c1:	c9                   	leave  
  8025c2:	c3                   	ret    

008025c3 <inctst>:

void inctst()
{
  8025c3:	55                   	push   %ebp
  8025c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 00                	push   $0x0
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 00                	push   $0x0
  8025d0:	6a 23                	push   $0x23
  8025d2:	e8 fd fb ff ff       	call   8021d4 <syscall>
  8025d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8025da:	90                   	nop
}
  8025db:	c9                   	leave  
  8025dc:	c3                   	ret    

008025dd <gettst>:
uint32 gettst()
{
  8025dd:	55                   	push   %ebp
  8025de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	6a 00                	push   $0x0
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 24                	push   $0x24
  8025ec:	e8 e3 fb ff ff       	call   8021d4 <syscall>
  8025f1:	83 c4 18             	add    $0x18,%esp
}
  8025f4:	c9                   	leave  
  8025f5:	c3                   	ret    

008025f6 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8025f6:	55                   	push   %ebp
  8025f7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 00                	push   $0x0
  802601:	6a 00                	push   $0x0
  802603:	6a 25                	push   $0x25
  802605:	e8 ca fb ff ff       	call   8021d4 <syscall>
  80260a:	83 c4 18             	add    $0x18,%esp
  80260d:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802612:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802617:	c9                   	leave  
  802618:	c3                   	ret    

00802619 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802619:	55                   	push   %ebp
  80261a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80261c:	8b 45 08             	mov    0x8(%ebp),%eax
  80261f:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802624:	6a 00                	push   $0x0
  802626:	6a 00                	push   $0x0
  802628:	6a 00                	push   $0x0
  80262a:	6a 00                	push   $0x0
  80262c:	ff 75 08             	pushl  0x8(%ebp)
  80262f:	6a 26                	push   $0x26
  802631:	e8 9e fb ff ff       	call   8021d4 <syscall>
  802636:	83 c4 18             	add    $0x18,%esp
	return ;
  802639:	90                   	nop
}
  80263a:	c9                   	leave  
  80263b:	c3                   	ret    

0080263c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
  80263f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802640:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802643:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802646:	8b 55 0c             	mov    0xc(%ebp),%edx
  802649:	8b 45 08             	mov    0x8(%ebp),%eax
  80264c:	6a 00                	push   $0x0
  80264e:	53                   	push   %ebx
  80264f:	51                   	push   %ecx
  802650:	52                   	push   %edx
  802651:	50                   	push   %eax
  802652:	6a 27                	push   $0x27
  802654:	e8 7b fb ff ff       	call   8021d4 <syscall>
  802659:	83 c4 18             	add    $0x18,%esp
}
  80265c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80265f:	c9                   	leave  
  802660:	c3                   	ret    

00802661 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802661:	55                   	push   %ebp
  802662:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802664:	8b 55 0c             	mov    0xc(%ebp),%edx
  802667:	8b 45 08             	mov    0x8(%ebp),%eax
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	52                   	push   %edx
  802671:	50                   	push   %eax
  802672:	6a 28                	push   $0x28
  802674:	e8 5b fb ff ff       	call   8021d4 <syscall>
  802679:	83 c4 18             	add    $0x18,%esp
}
  80267c:	c9                   	leave  
  80267d:	c3                   	ret    

0080267e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80267e:	55                   	push   %ebp
  80267f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802681:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802684:	8b 55 0c             	mov    0xc(%ebp),%edx
  802687:	8b 45 08             	mov    0x8(%ebp),%eax
  80268a:	6a 00                	push   $0x0
  80268c:	51                   	push   %ecx
  80268d:	ff 75 10             	pushl  0x10(%ebp)
  802690:	52                   	push   %edx
  802691:	50                   	push   %eax
  802692:	6a 29                	push   $0x29
  802694:	e8 3b fb ff ff       	call   8021d4 <syscall>
  802699:	83 c4 18             	add    $0x18,%esp
}
  80269c:	c9                   	leave  
  80269d:	c3                   	ret    

0080269e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80269e:	55                   	push   %ebp
  80269f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	ff 75 10             	pushl  0x10(%ebp)
  8026a8:	ff 75 0c             	pushl  0xc(%ebp)
  8026ab:	ff 75 08             	pushl  0x8(%ebp)
  8026ae:	6a 12                	push   $0x12
  8026b0:	e8 1f fb ff ff       	call   8021d4 <syscall>
  8026b5:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b8:	90                   	nop
}
  8026b9:	c9                   	leave  
  8026ba:	c3                   	ret    

008026bb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026bb:	55                   	push   %ebp
  8026bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 00                	push   $0x0
  8026ca:	52                   	push   %edx
  8026cb:	50                   	push   %eax
  8026cc:	6a 2a                	push   $0x2a
  8026ce:	e8 01 fb ff ff       	call   8021d4 <syscall>
  8026d3:	83 c4 18             	add    $0x18,%esp
	return;
  8026d6:	90                   	nop
}
  8026d7:	c9                   	leave  
  8026d8:	c3                   	ret    

008026d9 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026d9:	55                   	push   %ebp
  8026da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026dc:	6a 00                	push   $0x0
  8026de:	6a 00                	push   $0x0
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 00                	push   $0x0
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 2b                	push   $0x2b
  8026e8:	e8 e7 fa ff ff       	call   8021d4 <syscall>
  8026ed:	83 c4 18             	add    $0x18,%esp
}
  8026f0:	c9                   	leave  
  8026f1:	c3                   	ret    

008026f2 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8026f2:	55                   	push   %ebp
  8026f3:	89 e5                	mov    %esp,%ebp
  8026f5:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8026f8:	83 ec 04             	sub    $0x4,%esp
  8026fb:	68 58 3a 80 00       	push   $0x803a58
  802700:	68 0a 01 00 00       	push   $0x10a
  802705:	68 68 3a 80 00       	push   $0x803a68
  80270a:	e8 39 e1 ff ff       	call   800848 <_panic>

0080270f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80270f:	55                   	push   %ebp
  802710:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	ff 75 0c             	pushl  0xc(%ebp)
  80271b:	ff 75 08             	pushl  0x8(%ebp)
  80271e:	6a 33                	push   $0x33
  802720:	e8 af fa ff ff       	call   8021d4 <syscall>
  802725:	83 c4 18             	add    $0x18,%esp
	return;
  802728:	90                   	nop
}
  802729:	c9                   	leave  
  80272a:	c3                   	ret    

0080272b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80272b:	55                   	push   %ebp
  80272c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	ff 75 0c             	pushl  0xc(%ebp)
  802737:	ff 75 08             	pushl  0x8(%ebp)
  80273a:	6a 34                	push   $0x34
  80273c:	e8 93 fa ff ff       	call   8021d4 <syscall>
  802741:	83 c4 18             	add    $0x18,%esp
	return ;
  802744:	90                   	nop
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
  80274a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80274d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802754:	eb 36                	jmp    80278c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802756:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802759:	c1 e0 04             	shl    $0x4,%eax
  80275c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802761:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802767:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80276a:	c1 e0 04             	shl    $0x4,%eax
  80276d:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802772:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802778:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277b:	c1 e0 04             	shl    $0x4,%eax
  80277e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802783:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802789:	ff 45 fc             	incl   -0x4(%ebp)
  80278c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802790:	7e c4                	jle    802756 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802792:	90                   	nop
  802793:	c9                   	leave  
  802794:	c3                   	ret    

00802795 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802795:	55                   	push   %ebp
  802796:	89 e5                	mov    %esp,%ebp
  802798:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80279b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027a2:	eb 24                	jmp    8027c8 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a7:	c1 e0 04             	shl    $0x4,%eax
  8027aa:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027af:	8b 00                	mov    (%eax),%eax
  8027b1:	83 ec 04             	sub    $0x4,%esp
  8027b4:	50                   	push   %eax
  8027b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8027b8:	68 78 3a 80 00       	push   $0x803a78
  8027bd:	e8 54 e3 ff ff       	call   800b16 <cprintf>
  8027c2:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027c5:	ff 45 f4             	incl   -0xc(%ebp)
  8027c8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027cc:	7e d6                	jle    8027a4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027ce:	90                   	nop
  8027cf:	c9                   	leave  
  8027d0:	c3                   	ret    

008027d1 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8027d1:	55                   	push   %ebp
  8027d2:	89 e5                	mov    %esp,%ebp
  8027d4:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8027d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027da:	83 e8 0a             	sub    $0xa,%eax
  8027dd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8027e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027e3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8027e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027e9:	8a 00                	mov    (%eax),%al
  8027eb:	0f b6 c0             	movzbl %al,%eax
  8027ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8027f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f4:	ba 01 00 00 00       	mov    $0x1,%edx
  8027f9:	88 c1                	mov    %al,%cl
  8027fb:	d3 e2                	shl    %cl,%edx
  8027fd:	89 d0                	mov    %edx,%eax

}
  8027ff:	c9                   	leave  
  802800:	c3                   	ret    

00802801 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802801:	55                   	push   %ebp
  802802:	89 e5                	mov    %esp,%ebp
  802804:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802807:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80280b:	75 0a                	jne    802817 <alloc_block+0x16>
  80280d:	b8 00 00 00 00       	mov    $0x0,%eax
  802812:	e9 9e 04 00 00       	jmp    802cb5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802817:	8b 45 08             	mov    0x8(%ebp),%eax
  80281a:	83 c0 0a             	add    $0xa,%eax
  80281d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802820:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802827:	eb 1e                	jmp    802847 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802829:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282c:	ba 01 00 00 00       	mov    $0x1,%edx
  802831:	88 c1                	mov    %al,%cl
  802833:	d3 e2                	shl    %cl,%edx
  802835:	89 d0                	mov    %edx,%eax
  802837:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80283a:	72 08                	jb     802844 <alloc_block+0x43>
			level=i;
  80283c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802842:	eb 09                	jmp    80284d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802844:	ff 45 f0             	incl   -0x10(%ebp)
  802847:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80284b:	7e dc                	jle    802829 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80284d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802854:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802857:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80285a:	eb 23                	jmp    80287f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80285c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80285f:	c1 e0 04             	shl    $0x4,%eax
  802862:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802867:	8b 00                	mov    (%eax),%eax
  802869:	85 c0                	test   %eax,%eax
  80286b:	74 0f                	je     80287c <alloc_block+0x7b>
			found = 1;
  80286d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802874:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802877:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80287a:	eb 09                	jmp    802885 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80287c:	ff 45 e4             	incl   -0x1c(%ebp)
  80287f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802883:	7e d7                	jle    80285c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802885:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802889:	0f 85 4e 03 00 00    	jne    802bdd <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80288f:	e8 f7 f2 ff ff       	call   801b8b <create_buddy_space>
  802894:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802897:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80289b:	75 0a                	jne    8028a7 <alloc_block+0xa6>
  80289d:	b8 00 00 00 00       	mov    $0x0,%eax
  8028a2:	e9 0e 04 00 00       	jmp    802cb5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8028a7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028aa:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8028ad:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028b0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028b3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028b6:	05 00 08 00 00       	add    $0x800,%eax
  8028bb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8028be:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028c1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8028c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028c7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8028cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028ce:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8028d1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028d4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8028d8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028db:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8028de:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8028e2:	75 14                	jne    8028f8 <alloc_block+0xf7>
  8028e4:	83 ec 04             	sub    $0x4,%esp
  8028e7:	68 88 3a 80 00       	push   $0x803a88
  8028ec:	6a 5a                	push   $0x5a
  8028ee:	68 ab 3a 80 00       	push   $0x803aab
  8028f3:	e8 50 df ff ff       	call   800848 <_panic>
  8028f8:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8028fe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802901:	89 50 02             	mov    %edx,0x2(%eax)
  802904:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802907:	8b 40 02             	mov    0x2(%eax),%eax
  80290a:	85 c0                	test   %eax,%eax
  80290c:	74 0d                	je     80291b <alloc_block+0x11a>
  80290e:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802913:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802916:	89 50 06             	mov    %edx,0x6(%eax)
  802919:	eb 08                	jmp    802923 <alloc_block+0x122>
  80291b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80291e:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802923:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802926:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80292b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80292e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802935:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80293a:	40                   	inc    %eax
  80293b:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802940:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802944:	75 14                	jne    80295a <alloc_block+0x159>
  802946:	83 ec 04             	sub    $0x4,%esp
  802949:	68 88 3a 80 00       	push   $0x803a88
  80294e:	6a 5b                	push   $0x5b
  802950:	68 ab 3a 80 00       	push   $0x803aab
  802955:	e8 ee de ff ff       	call   800848 <_panic>
  80295a:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802960:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802963:	89 50 02             	mov    %edx,0x2(%eax)
  802966:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802969:	8b 40 02             	mov    0x2(%eax),%eax
  80296c:	85 c0                	test   %eax,%eax
  80296e:	74 0d                	je     80297d <alloc_block+0x17c>
  802970:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802975:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802978:	89 50 06             	mov    %edx,0x6(%eax)
  80297b:	eb 08                	jmp    802985 <alloc_block+0x184>
  80297d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802980:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802985:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802988:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80298d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802990:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802997:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80299c:	40                   	inc    %eax
  80299d:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  8029a2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8029a9:	e9 2f 02 00 00       	jmp    802bdd <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8029ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029b1:	c1 e0 04             	shl    $0x4,%eax
  8029b4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029b9:	8b 00                	mov    (%eax),%eax
  8029bb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8029be:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8029c2:	75 14                	jne    8029d8 <alloc_block+0x1d7>
  8029c4:	83 ec 04             	sub    $0x4,%esp
  8029c7:	68 c3 3a 80 00       	push   $0x803ac3
  8029cc:	6a 62                	push   $0x62
  8029ce:	68 ab 3a 80 00       	push   $0x803aab
  8029d3:	e8 70 de ff ff       	call   800848 <_panic>
  8029d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029db:	8b 40 02             	mov    0x2(%eax),%eax
  8029de:	85 c0                	test   %eax,%eax
  8029e0:	74 11                	je     8029f3 <alloc_block+0x1f2>
  8029e2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029e5:	8b 40 02             	mov    0x2(%eax),%eax
  8029e8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8029eb:	8b 52 06             	mov    0x6(%edx),%edx
  8029ee:	89 50 06             	mov    %edx,0x6(%eax)
  8029f1:	eb 14                	jmp    802a07 <alloc_block+0x206>
  8029f3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029f6:	8b 40 06             	mov    0x6(%eax),%eax
  8029f9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8029fc:	c1 e2 04             	shl    $0x4,%edx
  8029ff:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802a05:	89 02                	mov    %eax,(%edx)
  802a07:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a0a:	8b 40 06             	mov    0x6(%eax),%eax
  802a0d:	85 c0                	test   %eax,%eax
  802a0f:	74 11                	je     802a22 <alloc_block+0x221>
  802a11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a14:	8b 40 06             	mov    0x6(%eax),%eax
  802a17:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a1a:	8b 52 02             	mov    0x2(%edx),%edx
  802a1d:	89 50 02             	mov    %edx,0x2(%eax)
  802a20:	eb 14                	jmp    802a36 <alloc_block+0x235>
  802a22:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a25:	8b 40 02             	mov    0x2(%eax),%eax
  802a28:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a2b:	c1 e2 04             	shl    $0x4,%edx
  802a2e:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802a34:	89 02                	mov    %eax,(%edx)
  802a36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a39:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a40:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a43:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a4d:	c1 e0 04             	shl    $0x4,%eax
  802a50:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a55:	8b 00                	mov    (%eax),%eax
  802a57:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a5d:	c1 e0 04             	shl    $0x4,%eax
  802a60:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a65:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802a67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a6a:	48                   	dec    %eax
  802a6b:	ba 01 00 00 00       	mov    $0x1,%edx
  802a70:	88 c1                	mov    %al,%cl
  802a72:	d3 e2                	shl    %cl,%edx
  802a74:	89 d0                	mov    %edx,%eax
  802a76:	89 c2                	mov    %eax,%edx
  802a78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a7b:	31 d0                	xor    %edx,%eax
  802a7d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802a80:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a83:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802a86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a89:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a8c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a8f:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802a91:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a94:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802a98:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802a9f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aa2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802aa5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802aaa:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802aae:	75 14                	jne    802ac4 <alloc_block+0x2c3>
  802ab0:	83 ec 04             	sub    $0x4,%esp
  802ab3:	68 88 3a 80 00       	push   $0x803a88
  802ab8:	6a 69                	push   $0x69
  802aba:	68 ab 3a 80 00       	push   $0x803aab
  802abf:	e8 84 dd ff ff       	call   800848 <_panic>
  802ac4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ac7:	48                   	dec    %eax
  802ac8:	c1 e0 04             	shl    $0x4,%eax
  802acb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ad0:	8b 10                	mov    (%eax),%edx
  802ad2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ad5:	89 50 02             	mov    %edx,0x2(%eax)
  802ad8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802adb:	8b 40 02             	mov    0x2(%eax),%eax
  802ade:	85 c0                	test   %eax,%eax
  802ae0:	74 16                	je     802af8 <alloc_block+0x2f7>
  802ae2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae5:	48                   	dec    %eax
  802ae6:	c1 e0 04             	shl    $0x4,%eax
  802ae9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802aee:	8b 00                	mov    (%eax),%eax
  802af0:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802af3:	89 50 06             	mov    %edx,0x6(%eax)
  802af6:	eb 12                	jmp    802b0a <alloc_block+0x309>
  802af8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802afb:	48                   	dec    %eax
  802afc:	c1 e0 04             	shl    $0x4,%eax
  802aff:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b05:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b08:	89 02                	mov    %eax,(%edx)
  802b0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b0d:	48                   	dec    %eax
  802b0e:	c1 e0 04             	shl    $0x4,%eax
  802b11:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b17:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b1a:	89 02                	mov    %eax,(%edx)
  802b1c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b1f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b29:	48                   	dec    %eax
  802b2a:	89 c2                	mov    %eax,%edx
  802b2c:	c1 e2 04             	shl    $0x4,%edx
  802b2f:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802b35:	8b 12                	mov    (%edx),%edx
  802b37:	42                   	inc    %edx
  802b38:	c1 e0 04             	shl    $0x4,%eax
  802b3b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b40:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b42:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b46:	75 14                	jne    802b5c <alloc_block+0x35b>
  802b48:	83 ec 04             	sub    $0x4,%esp
  802b4b:	68 88 3a 80 00       	push   $0x803a88
  802b50:	6a 6a                	push   $0x6a
  802b52:	68 ab 3a 80 00       	push   $0x803aab
  802b57:	e8 ec dc ff ff       	call   800848 <_panic>
  802b5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b5f:	48                   	dec    %eax
  802b60:	c1 e0 04             	shl    $0x4,%eax
  802b63:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b68:	8b 10                	mov    (%eax),%edx
  802b6a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6d:	89 50 02             	mov    %edx,0x2(%eax)
  802b70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b73:	8b 40 02             	mov    0x2(%eax),%eax
  802b76:	85 c0                	test   %eax,%eax
  802b78:	74 16                	je     802b90 <alloc_block+0x38f>
  802b7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b7d:	48                   	dec    %eax
  802b7e:	c1 e0 04             	shl    $0x4,%eax
  802b81:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b86:	8b 00                	mov    (%eax),%eax
  802b88:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b8b:	89 50 06             	mov    %edx,0x6(%eax)
  802b8e:	eb 12                	jmp    802ba2 <alloc_block+0x3a1>
  802b90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b93:	48                   	dec    %eax
  802b94:	c1 e0 04             	shl    $0x4,%eax
  802b97:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b9d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba0:	89 02                	mov    %eax,(%edx)
  802ba2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba5:	48                   	dec    %eax
  802ba6:	c1 e0 04             	shl    $0x4,%eax
  802ba9:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802baf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb2:	89 02                	mov    %eax,(%edx)
  802bb4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bbe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc1:	48                   	dec    %eax
  802bc2:	89 c2                	mov    %eax,%edx
  802bc4:	c1 e2 04             	shl    $0x4,%edx
  802bc7:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802bcd:	8b 12                	mov    (%edx),%edx
  802bcf:	42                   	inc    %edx
  802bd0:	c1 e0 04             	shl    $0x4,%eax
  802bd3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bd8:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802bda:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802bdd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802be3:	0f 87 c5 fd ff ff    	ja     8029ae <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802be9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bec:	c1 e0 04             	shl    $0x4,%eax
  802bef:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802bf4:	8b 00                	mov    (%eax),%eax
  802bf6:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802bf9:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802bfd:	75 14                	jne    802c13 <alloc_block+0x412>
  802bff:	83 ec 04             	sub    $0x4,%esp
  802c02:	68 c3 3a 80 00       	push   $0x803ac3
  802c07:	6a 6e                	push   $0x6e
  802c09:	68 ab 3a 80 00       	push   $0x803aab
  802c0e:	e8 35 dc ff ff       	call   800848 <_panic>
  802c13:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c16:	8b 40 02             	mov    0x2(%eax),%eax
  802c19:	85 c0                	test   %eax,%eax
  802c1b:	74 11                	je     802c2e <alloc_block+0x42d>
  802c1d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c20:	8b 40 02             	mov    0x2(%eax),%eax
  802c23:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c26:	8b 52 06             	mov    0x6(%edx),%edx
  802c29:	89 50 06             	mov    %edx,0x6(%eax)
  802c2c:	eb 14                	jmp    802c42 <alloc_block+0x441>
  802c2e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c31:	8b 40 06             	mov    0x6(%eax),%eax
  802c34:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c37:	c1 e2 04             	shl    $0x4,%edx
  802c3a:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c40:	89 02                	mov    %eax,(%edx)
  802c42:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c45:	8b 40 06             	mov    0x6(%eax),%eax
  802c48:	85 c0                	test   %eax,%eax
  802c4a:	74 11                	je     802c5d <alloc_block+0x45c>
  802c4c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c4f:	8b 40 06             	mov    0x6(%eax),%eax
  802c52:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c55:	8b 52 02             	mov    0x2(%edx),%edx
  802c58:	89 50 02             	mov    %edx,0x2(%eax)
  802c5b:	eb 14                	jmp    802c71 <alloc_block+0x470>
  802c5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c60:	8b 40 02             	mov    0x2(%eax),%eax
  802c63:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c66:	c1 e2 04             	shl    $0x4,%edx
  802c69:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802c6f:	89 02                	mov    %eax,(%edx)
  802c71:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c74:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c7b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c7e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c88:	c1 e0 04             	shl    $0x4,%eax
  802c8b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c90:	8b 00                	mov    (%eax),%eax
  802c92:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c98:	c1 e0 04             	shl    $0x4,%eax
  802c9b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ca0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ca2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ca5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ca9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cac:	83 c0 0a             	add    $0xa,%eax
  802caf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802cb2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802cb5:	c9                   	leave  
  802cb6:	c3                   	ret    

00802cb7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802cb7:	55                   	push   %ebp
  802cb8:	89 e5                	mov    %esp,%ebp
  802cba:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc0:	83 e8 0a             	sub    $0xa,%eax
  802cc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802cc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802ccc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ccf:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802cd3:	e9 1a 01 00 00       	jmp    802df2 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802cd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdb:	83 c0 0a             	add    $0xa,%eax
  802cde:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802ce1:	ff 75 ec             	pushl  -0x14(%ebp)
  802ce4:	e8 e8 fa ff ff       	call   8027d1 <get_block_size>
  802ce9:	83 c4 04             	add    $0x4,%esp
  802cec:	33 45 f4             	xor    -0xc(%ebp),%eax
  802cef:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802cf2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cf5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802cf8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cfb:	8a 40 01             	mov    0x1(%eax),%al
  802cfe:	3c 01                	cmp    $0x1,%al
  802d00:	0f 85 f9 00 00 00    	jne    802dff <free_block+0x148>
  802d06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d09:	8a 10                	mov    (%eax),%dl
  802d0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d0e:	8a 00                	mov    (%eax),%al
  802d10:	38 c2                	cmp    %al,%dl
  802d12:	0f 85 e7 00 00 00    	jne    802dff <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d1b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d1e:	73 06                	jae    802d26 <free_block+0x6f>
  802d20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d23:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d26:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d2a:	75 17                	jne    802d43 <free_block+0x8c>
  802d2c:	83 ec 04             	sub    $0x4,%esp
  802d2f:	68 c3 3a 80 00       	push   $0x803ac3
  802d34:	68 83 00 00 00       	push   $0x83
  802d39:	68 ab 3a 80 00       	push   $0x803aab
  802d3e:	e8 05 db ff ff       	call   800848 <_panic>
  802d43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d46:	8b 40 02             	mov    0x2(%eax),%eax
  802d49:	85 c0                	test   %eax,%eax
  802d4b:	74 11                	je     802d5e <free_block+0xa7>
  802d4d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d50:	8b 40 02             	mov    0x2(%eax),%eax
  802d53:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d56:	8b 52 06             	mov    0x6(%edx),%edx
  802d59:	89 50 06             	mov    %edx,0x6(%eax)
  802d5c:	eb 19                	jmp    802d77 <free_block+0xc0>
  802d5e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d61:	8a 00                	mov    (%eax),%al
  802d63:	0f b6 d0             	movzbl %al,%edx
  802d66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d69:	8b 40 06             	mov    0x6(%eax),%eax
  802d6c:	c1 e2 04             	shl    $0x4,%edx
  802d6f:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d75:	89 02                	mov    %eax,(%edx)
  802d77:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d7a:	8b 40 06             	mov    0x6(%eax),%eax
  802d7d:	85 c0                	test   %eax,%eax
  802d7f:	74 11                	je     802d92 <free_block+0xdb>
  802d81:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d84:	8b 40 06             	mov    0x6(%eax),%eax
  802d87:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d8a:	8b 52 02             	mov    0x2(%edx),%edx
  802d8d:	89 50 02             	mov    %edx,0x2(%eax)
  802d90:	eb 19                	jmp    802dab <free_block+0xf4>
  802d92:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d95:	8a 00                	mov    (%eax),%al
  802d97:	0f b6 d0             	movzbl %al,%edx
  802d9a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d9d:	8b 40 02             	mov    0x2(%eax),%eax
  802da0:	c1 e2 04             	shl    $0x4,%edx
  802da3:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802da9:	89 02                	mov    %eax,(%edx)
  802dab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dae:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802db5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802db8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dbf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc2:	8a 00                	mov    (%eax),%al
  802dc4:	0f b6 c0             	movzbl %al,%eax
  802dc7:	89 c2                	mov    %eax,%edx
  802dc9:	c1 e2 04             	shl    $0x4,%edx
  802dcc:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802dd2:	8b 12                	mov    (%edx),%edx
  802dd4:	4a                   	dec    %edx
  802dd5:	c1 e0 04             	shl    $0x4,%eax
  802dd8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ddd:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ddf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de2:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802de5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802de8:	8a 00                	mov    (%eax),%al
  802dea:	8d 50 01             	lea    0x1(%eax),%edx
  802ded:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802df0:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802df2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802df5:	8a 00                	mov    (%eax),%al
  802df7:	3c 0b                	cmp    $0xb,%al
  802df9:	0f 86 d9 fe ff ff    	jbe    802cd8 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802dff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e02:	8a 00                	mov    (%eax),%al
  802e04:	3c 0b                	cmp    $0xb,%al
  802e06:	76 1c                	jbe    802e24 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0b:	83 c0 0a             	add    $0xa,%eax
  802e0e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e11:	83 ec 0c             	sub    $0xc,%esp
  802e14:	ff 75 e0             	pushl  -0x20(%ebp)
  802e17:	e8 b9 ed ff ff       	call   801bd5 <delete_buddy_space>
  802e1c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e1f:	e9 af 00 00 00       	jmp    802ed3 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e24:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e28:	75 17                	jne    802e41 <free_block+0x18a>
  802e2a:	83 ec 04             	sub    $0x4,%esp
  802e2d:	68 88 3a 80 00       	push   $0x803a88
  802e32:	68 8d 00 00 00       	push   $0x8d
  802e37:	68 ab 3a 80 00       	push   $0x803aab
  802e3c:	e8 07 da ff ff       	call   800848 <_panic>
  802e41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e44:	8a 00                	mov    (%eax),%al
  802e46:	0f b6 c0             	movzbl %al,%eax
  802e49:	c1 e0 04             	shl    $0x4,%eax
  802e4c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e51:	8b 10                	mov    (%eax),%edx
  802e53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e56:	89 50 02             	mov    %edx,0x2(%eax)
  802e59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5c:	8b 40 02             	mov    0x2(%eax),%eax
  802e5f:	85 c0                	test   %eax,%eax
  802e61:	74 1a                	je     802e7d <free_block+0x1c6>
  802e63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e66:	8a 00                	mov    (%eax),%al
  802e68:	0f b6 c0             	movzbl %al,%eax
  802e6b:	c1 e0 04             	shl    $0x4,%eax
  802e6e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e73:	8b 00                	mov    (%eax),%eax
  802e75:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e78:	89 50 06             	mov    %edx,0x6(%eax)
  802e7b:	eb 16                	jmp    802e93 <free_block+0x1dc>
  802e7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e80:	8a 00                	mov    (%eax),%al
  802e82:	0f b6 c0             	movzbl %al,%eax
  802e85:	c1 e0 04             	shl    $0x4,%eax
  802e88:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802e8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e91:	89 02                	mov    %eax,(%edx)
  802e93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e96:	8a 00                	mov    (%eax),%al
  802e98:	0f b6 c0             	movzbl %al,%eax
  802e9b:	c1 e0 04             	shl    $0x4,%eax
  802e9e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802ea4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea7:	89 02                	mov    %eax,(%edx)
  802ea9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eac:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb6:	8a 00                	mov    (%eax),%al
  802eb8:	0f b6 c0             	movzbl %al,%eax
  802ebb:	89 c2                	mov    %eax,%edx
  802ebd:	c1 e2 04             	shl    $0x4,%edx
  802ec0:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802ec6:	8b 12                	mov    (%edx),%edx
  802ec8:	42                   	inc    %edx
  802ec9:	c1 e0 04             	shl    $0x4,%eax
  802ecc:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ed1:	89 10                	mov    %edx,(%eax)
}
  802ed3:	90                   	nop
  802ed4:	c9                   	leave  
  802ed5:	c3                   	ret    

00802ed6 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ed6:	55                   	push   %ebp
  802ed7:	89 e5                	mov    %esp,%ebp
  802ed9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802edc:	83 ec 04             	sub    $0x4,%esp
  802edf:	68 e4 3a 80 00       	push   $0x803ae4
  802ee4:	68 9c 00 00 00       	push   $0x9c
  802ee9:	68 ab 3a 80 00       	push   $0x803aab
  802eee:	e8 55 d9 ff ff       	call   800848 <_panic>
  802ef3:	90                   	nop

00802ef4 <__udivdi3>:
  802ef4:	55                   	push   %ebp
  802ef5:	57                   	push   %edi
  802ef6:	56                   	push   %esi
  802ef7:	53                   	push   %ebx
  802ef8:	83 ec 1c             	sub    $0x1c,%esp
  802efb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802eff:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802f03:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f07:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f0b:	89 ca                	mov    %ecx,%edx
  802f0d:	89 f8                	mov    %edi,%eax
  802f0f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f13:	85 f6                	test   %esi,%esi
  802f15:	75 2d                	jne    802f44 <__udivdi3+0x50>
  802f17:	39 cf                	cmp    %ecx,%edi
  802f19:	77 65                	ja     802f80 <__udivdi3+0x8c>
  802f1b:	89 fd                	mov    %edi,%ebp
  802f1d:	85 ff                	test   %edi,%edi
  802f1f:	75 0b                	jne    802f2c <__udivdi3+0x38>
  802f21:	b8 01 00 00 00       	mov    $0x1,%eax
  802f26:	31 d2                	xor    %edx,%edx
  802f28:	f7 f7                	div    %edi
  802f2a:	89 c5                	mov    %eax,%ebp
  802f2c:	31 d2                	xor    %edx,%edx
  802f2e:	89 c8                	mov    %ecx,%eax
  802f30:	f7 f5                	div    %ebp
  802f32:	89 c1                	mov    %eax,%ecx
  802f34:	89 d8                	mov    %ebx,%eax
  802f36:	f7 f5                	div    %ebp
  802f38:	89 cf                	mov    %ecx,%edi
  802f3a:	89 fa                	mov    %edi,%edx
  802f3c:	83 c4 1c             	add    $0x1c,%esp
  802f3f:	5b                   	pop    %ebx
  802f40:	5e                   	pop    %esi
  802f41:	5f                   	pop    %edi
  802f42:	5d                   	pop    %ebp
  802f43:	c3                   	ret    
  802f44:	39 ce                	cmp    %ecx,%esi
  802f46:	77 28                	ja     802f70 <__udivdi3+0x7c>
  802f48:	0f bd fe             	bsr    %esi,%edi
  802f4b:	83 f7 1f             	xor    $0x1f,%edi
  802f4e:	75 40                	jne    802f90 <__udivdi3+0x9c>
  802f50:	39 ce                	cmp    %ecx,%esi
  802f52:	72 0a                	jb     802f5e <__udivdi3+0x6a>
  802f54:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f58:	0f 87 9e 00 00 00    	ja     802ffc <__udivdi3+0x108>
  802f5e:	b8 01 00 00 00       	mov    $0x1,%eax
  802f63:	89 fa                	mov    %edi,%edx
  802f65:	83 c4 1c             	add    $0x1c,%esp
  802f68:	5b                   	pop    %ebx
  802f69:	5e                   	pop    %esi
  802f6a:	5f                   	pop    %edi
  802f6b:	5d                   	pop    %ebp
  802f6c:	c3                   	ret    
  802f6d:	8d 76 00             	lea    0x0(%esi),%esi
  802f70:	31 ff                	xor    %edi,%edi
  802f72:	31 c0                	xor    %eax,%eax
  802f74:	89 fa                	mov    %edi,%edx
  802f76:	83 c4 1c             	add    $0x1c,%esp
  802f79:	5b                   	pop    %ebx
  802f7a:	5e                   	pop    %esi
  802f7b:	5f                   	pop    %edi
  802f7c:	5d                   	pop    %ebp
  802f7d:	c3                   	ret    
  802f7e:	66 90                	xchg   %ax,%ax
  802f80:	89 d8                	mov    %ebx,%eax
  802f82:	f7 f7                	div    %edi
  802f84:	31 ff                	xor    %edi,%edi
  802f86:	89 fa                	mov    %edi,%edx
  802f88:	83 c4 1c             	add    $0x1c,%esp
  802f8b:	5b                   	pop    %ebx
  802f8c:	5e                   	pop    %esi
  802f8d:	5f                   	pop    %edi
  802f8e:	5d                   	pop    %ebp
  802f8f:	c3                   	ret    
  802f90:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f95:	89 eb                	mov    %ebp,%ebx
  802f97:	29 fb                	sub    %edi,%ebx
  802f99:	89 f9                	mov    %edi,%ecx
  802f9b:	d3 e6                	shl    %cl,%esi
  802f9d:	89 c5                	mov    %eax,%ebp
  802f9f:	88 d9                	mov    %bl,%cl
  802fa1:	d3 ed                	shr    %cl,%ebp
  802fa3:	89 e9                	mov    %ebp,%ecx
  802fa5:	09 f1                	or     %esi,%ecx
  802fa7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802fab:	89 f9                	mov    %edi,%ecx
  802fad:	d3 e0                	shl    %cl,%eax
  802faf:	89 c5                	mov    %eax,%ebp
  802fb1:	89 d6                	mov    %edx,%esi
  802fb3:	88 d9                	mov    %bl,%cl
  802fb5:	d3 ee                	shr    %cl,%esi
  802fb7:	89 f9                	mov    %edi,%ecx
  802fb9:	d3 e2                	shl    %cl,%edx
  802fbb:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fbf:	88 d9                	mov    %bl,%cl
  802fc1:	d3 e8                	shr    %cl,%eax
  802fc3:	09 c2                	or     %eax,%edx
  802fc5:	89 d0                	mov    %edx,%eax
  802fc7:	89 f2                	mov    %esi,%edx
  802fc9:	f7 74 24 0c          	divl   0xc(%esp)
  802fcd:	89 d6                	mov    %edx,%esi
  802fcf:	89 c3                	mov    %eax,%ebx
  802fd1:	f7 e5                	mul    %ebp
  802fd3:	39 d6                	cmp    %edx,%esi
  802fd5:	72 19                	jb     802ff0 <__udivdi3+0xfc>
  802fd7:	74 0b                	je     802fe4 <__udivdi3+0xf0>
  802fd9:	89 d8                	mov    %ebx,%eax
  802fdb:	31 ff                	xor    %edi,%edi
  802fdd:	e9 58 ff ff ff       	jmp    802f3a <__udivdi3+0x46>
  802fe2:	66 90                	xchg   %ax,%ax
  802fe4:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fe8:	89 f9                	mov    %edi,%ecx
  802fea:	d3 e2                	shl    %cl,%edx
  802fec:	39 c2                	cmp    %eax,%edx
  802fee:	73 e9                	jae    802fd9 <__udivdi3+0xe5>
  802ff0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802ff3:	31 ff                	xor    %edi,%edi
  802ff5:	e9 40 ff ff ff       	jmp    802f3a <__udivdi3+0x46>
  802ffa:	66 90                	xchg   %ax,%ax
  802ffc:	31 c0                	xor    %eax,%eax
  802ffe:	e9 37 ff ff ff       	jmp    802f3a <__udivdi3+0x46>
  803003:	90                   	nop

00803004 <__umoddi3>:
  803004:	55                   	push   %ebp
  803005:	57                   	push   %edi
  803006:	56                   	push   %esi
  803007:	53                   	push   %ebx
  803008:	83 ec 1c             	sub    $0x1c,%esp
  80300b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80300f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803013:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803017:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80301b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80301f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803023:	89 f3                	mov    %esi,%ebx
  803025:	89 fa                	mov    %edi,%edx
  803027:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80302b:	89 34 24             	mov    %esi,(%esp)
  80302e:	85 c0                	test   %eax,%eax
  803030:	75 1a                	jne    80304c <__umoddi3+0x48>
  803032:	39 f7                	cmp    %esi,%edi
  803034:	0f 86 a2 00 00 00    	jbe    8030dc <__umoddi3+0xd8>
  80303a:	89 c8                	mov    %ecx,%eax
  80303c:	89 f2                	mov    %esi,%edx
  80303e:	f7 f7                	div    %edi
  803040:	89 d0                	mov    %edx,%eax
  803042:	31 d2                	xor    %edx,%edx
  803044:	83 c4 1c             	add    $0x1c,%esp
  803047:	5b                   	pop    %ebx
  803048:	5e                   	pop    %esi
  803049:	5f                   	pop    %edi
  80304a:	5d                   	pop    %ebp
  80304b:	c3                   	ret    
  80304c:	39 f0                	cmp    %esi,%eax
  80304e:	0f 87 ac 00 00 00    	ja     803100 <__umoddi3+0xfc>
  803054:	0f bd e8             	bsr    %eax,%ebp
  803057:	83 f5 1f             	xor    $0x1f,%ebp
  80305a:	0f 84 ac 00 00 00    	je     80310c <__umoddi3+0x108>
  803060:	bf 20 00 00 00       	mov    $0x20,%edi
  803065:	29 ef                	sub    %ebp,%edi
  803067:	89 fe                	mov    %edi,%esi
  803069:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80306d:	89 e9                	mov    %ebp,%ecx
  80306f:	d3 e0                	shl    %cl,%eax
  803071:	89 d7                	mov    %edx,%edi
  803073:	89 f1                	mov    %esi,%ecx
  803075:	d3 ef                	shr    %cl,%edi
  803077:	09 c7                	or     %eax,%edi
  803079:	89 e9                	mov    %ebp,%ecx
  80307b:	d3 e2                	shl    %cl,%edx
  80307d:	89 14 24             	mov    %edx,(%esp)
  803080:	89 d8                	mov    %ebx,%eax
  803082:	d3 e0                	shl    %cl,%eax
  803084:	89 c2                	mov    %eax,%edx
  803086:	8b 44 24 08          	mov    0x8(%esp),%eax
  80308a:	d3 e0                	shl    %cl,%eax
  80308c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803090:	8b 44 24 08          	mov    0x8(%esp),%eax
  803094:	89 f1                	mov    %esi,%ecx
  803096:	d3 e8                	shr    %cl,%eax
  803098:	09 d0                	or     %edx,%eax
  80309a:	d3 eb                	shr    %cl,%ebx
  80309c:	89 da                	mov    %ebx,%edx
  80309e:	f7 f7                	div    %edi
  8030a0:	89 d3                	mov    %edx,%ebx
  8030a2:	f7 24 24             	mull   (%esp)
  8030a5:	89 c6                	mov    %eax,%esi
  8030a7:	89 d1                	mov    %edx,%ecx
  8030a9:	39 d3                	cmp    %edx,%ebx
  8030ab:	0f 82 87 00 00 00    	jb     803138 <__umoddi3+0x134>
  8030b1:	0f 84 91 00 00 00    	je     803148 <__umoddi3+0x144>
  8030b7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030bb:	29 f2                	sub    %esi,%edx
  8030bd:	19 cb                	sbb    %ecx,%ebx
  8030bf:	89 d8                	mov    %ebx,%eax
  8030c1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8030c5:	d3 e0                	shl    %cl,%eax
  8030c7:	89 e9                	mov    %ebp,%ecx
  8030c9:	d3 ea                	shr    %cl,%edx
  8030cb:	09 d0                	or     %edx,%eax
  8030cd:	89 e9                	mov    %ebp,%ecx
  8030cf:	d3 eb                	shr    %cl,%ebx
  8030d1:	89 da                	mov    %ebx,%edx
  8030d3:	83 c4 1c             	add    $0x1c,%esp
  8030d6:	5b                   	pop    %ebx
  8030d7:	5e                   	pop    %esi
  8030d8:	5f                   	pop    %edi
  8030d9:	5d                   	pop    %ebp
  8030da:	c3                   	ret    
  8030db:	90                   	nop
  8030dc:	89 fd                	mov    %edi,%ebp
  8030de:	85 ff                	test   %edi,%edi
  8030e0:	75 0b                	jne    8030ed <__umoddi3+0xe9>
  8030e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8030e7:	31 d2                	xor    %edx,%edx
  8030e9:	f7 f7                	div    %edi
  8030eb:	89 c5                	mov    %eax,%ebp
  8030ed:	89 f0                	mov    %esi,%eax
  8030ef:	31 d2                	xor    %edx,%edx
  8030f1:	f7 f5                	div    %ebp
  8030f3:	89 c8                	mov    %ecx,%eax
  8030f5:	f7 f5                	div    %ebp
  8030f7:	89 d0                	mov    %edx,%eax
  8030f9:	e9 44 ff ff ff       	jmp    803042 <__umoddi3+0x3e>
  8030fe:	66 90                	xchg   %ax,%ax
  803100:	89 c8                	mov    %ecx,%eax
  803102:	89 f2                	mov    %esi,%edx
  803104:	83 c4 1c             	add    $0x1c,%esp
  803107:	5b                   	pop    %ebx
  803108:	5e                   	pop    %esi
  803109:	5f                   	pop    %edi
  80310a:	5d                   	pop    %ebp
  80310b:	c3                   	ret    
  80310c:	3b 04 24             	cmp    (%esp),%eax
  80310f:	72 06                	jb     803117 <__umoddi3+0x113>
  803111:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803115:	77 0f                	ja     803126 <__umoddi3+0x122>
  803117:	89 f2                	mov    %esi,%edx
  803119:	29 f9                	sub    %edi,%ecx
  80311b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80311f:	89 14 24             	mov    %edx,(%esp)
  803122:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803126:	8b 44 24 04          	mov    0x4(%esp),%eax
  80312a:	8b 14 24             	mov    (%esp),%edx
  80312d:	83 c4 1c             	add    $0x1c,%esp
  803130:	5b                   	pop    %ebx
  803131:	5e                   	pop    %esi
  803132:	5f                   	pop    %edi
  803133:	5d                   	pop    %ebp
  803134:	c3                   	ret    
  803135:	8d 76 00             	lea    0x0(%esi),%esi
  803138:	2b 04 24             	sub    (%esp),%eax
  80313b:	19 fa                	sbb    %edi,%edx
  80313d:	89 d1                	mov    %edx,%ecx
  80313f:	89 c6                	mov    %eax,%esi
  803141:	e9 71 ff ff ff       	jmp    8030b7 <__umoddi3+0xb3>
  803146:	66 90                	xchg   %ax,%ax
  803148:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80314c:	72 ea                	jb     803138 <__umoddi3+0x134>
  80314e:	89 d9                	mov    %ebx,%ecx
  803150:	e9 62 ff ff ff       	jmp    8030b7 <__umoddi3+0xb3>
