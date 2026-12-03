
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
  800048:	e8 f5 21 00 00       	call   802242 <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 60 31 80 00       	push   $0x803160
  800055:	e8 bb 0a 00 00       	call   800b15 <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 62 31 80 00       	push   $0x803162
  800065:	e8 ab 0a 00 00       	call   800b15 <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 7b 31 80 00       	push   $0x80317b
  800075:	e8 9b 0a 00 00       	call   800b15 <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 62 31 80 00       	push   $0x803162
  800085:	e8 8b 0a 00 00       	call   800b15 <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 60 31 80 00       	push   $0x803160
  800095:	e8 7b 0a 00 00       	call   800b15 <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 94 31 80 00       	push   $0x803194
  8000a8:	e8 68 0a 00 00       	call   800b15 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 b8 31 80 00       	push   $0x8031b8
  8000b8:	e8 58 0a 00 00       	call   800b15 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 da 31 80 00       	push   $0x8031da
  8000c8:	e8 48 0a 00 00       	call   800b15 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 e8 31 80 00       	push   $0x8031e8
  8000d8:	e8 38 0a 00 00       	call   800b15 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 f7 31 80 00       	push   $0x8031f7
  8000e8:	e8 28 0a 00 00       	call   800b15 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 07 32 80 00       	push   $0x803207
  8000f8:	e8 18 0a 00 00       	call   800b15 <cprintf>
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
  800133:	e8 24 21 00 00       	call   80225c <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 c0 1a 00 00       	call   801c07 <malloc>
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
  8001bb:	e8 82 20 00 00       	call   802242 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 10 32 80 00       	push   $0x803210
  8001c8:	e8 48 09 00 00       	call   800b15 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001d0:	e8 87 20 00 00       	call   80225c <sys_unlock_cons>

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
  8001fe:	e8 44 06 00 00       	call   800847 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 3a 20 00 00       	call   802242 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 7c 32 80 00       	push   $0x80327c
  800210:	e8 00 09 00 00       	call   800b15 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 b0 32 80 00       	push   $0x8032b0
  800220:	e8 f0 08 00 00       	call   800b15 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 e4 32 80 00       	push   $0x8032e4
  800230:	e8 e0 08 00 00       	call   800b15 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800238:	e8 1f 20 00 00       	call   80225c <sys_unlock_cons>

		}

		free(Elements) ;
  80023d:	83 ec 0c             	sub    $0xc,%esp
  800240:	ff 75 ec             	pushl  -0x14(%ebp)
  800243:	e8 05 1c 00 00       	call   801e4d <free>
  800248:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024b:	e8 f2 1f 00 00       	call   802242 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 16 33 80 00       	push   $0x803316
  800258:	e8 b8 08 00 00       	call   800b15 <cprintf>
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
  80028e:	e8 c9 1f 00 00       	call   80225c <sys_unlock_cons>

	} while (Chose == 'y');
  800293:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800297:	0f 84 a4 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80029d:	e8 20 23 00 00       	call   8025c2 <inctst>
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
  80054a:	e8 c6 05 00 00       	call   800b15 <cprintf>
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
  80056c:	e8 a4 05 00 00       	call   800b15 <cprintf>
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
  80059a:	e8 76 05 00 00       	call   800b15 <cprintf>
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
  8005b9:	e8 cc 1d 00 00       	call   80238a <sys_cputc>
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
  8005ca:	e8 5a 1c 00 00       	call   802229 <sys_cgetc>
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
  8005f3:	e8 c2 1e 00 00       	call   8024ba <sys_getenvindex>
  8005f8:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005fb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005fe:	89 d0                	mov    %edx,%eax
  800600:	c1 e0 03             	shl    $0x3,%eax
  800603:	01 d0                	add    %edx,%eax
  800605:	c1 e0 07             	shl    $0x7,%eax
  800608:	29 d0                	sub    %edx,%eax
  80060a:	c1 e0 02             	shl    $0x2,%eax
  80060d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800612:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800617:	a1 24 40 80 00       	mov    0x804024,%eax
  80061c:	8a 40 10             	mov    0x10(%eax),%al
  80061f:	84 c0                	test   %al,%al
  800621:	74 0d                	je     800630 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800623:	a1 24 40 80 00       	mov    0x804024,%eax
  800628:	83 c0 10             	add    $0x10,%eax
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
  800658:	0f 84 b7 01 00 00    	je     800815 <libmain+0x22e>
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
  80069c:	e8 19 20 00 00       	call   8026ba <sys_utilities>
  8006a1:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006a4:	e8 99 1b 00 00       	call   802242 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006a9:	83 ec 0c             	sub    $0xc,%esp
  8006ac:	68 58 33 80 00       	push   $0x803358
  8006b1:	e8 5f 04 00 00       	call   800b15 <cprintf>
  8006b6:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006bc:	85 c0                	test   %eax,%eax
  8006be:	74 58                	je     800718 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006c0:	e8 13 20 00 00       	call   8026d8 <sys_get_optimal_num_faults>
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
  8006fb:	e8 ba 1f 00 00       	call   8026ba <sys_utilities>
  800700:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	ff 75 dc             	pushl  -0x24(%ebp)
  800709:	68 80 33 80 00       	push   $0x803380
  80070e:	e8 02 04 00 00       	call   800b15 <cprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	eb 59                	jmp    800771 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800718:	a1 24 40 80 00       	mov    0x804024,%eax
  80071d:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800723:	a1 24 40 80 00       	mov    0x804024,%eax
  800728:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80072e:	83 ec 04             	sub    $0x4,%esp
  800731:	52                   	push   %edx
  800732:	50                   	push   %eax
  800733:	68 a4 33 80 00       	push   $0x8033a4
  800738:	e8 d8 03 00 00       	call   800b15 <cprintf>
  80073d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  80074b:	a1 24 40 80 00       	mov    0x804024,%eax
  800750:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800756:	a1 24 40 80 00       	mov    0x804024,%eax
  80075b:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800761:	51                   	push   %ecx
  800762:	52                   	push   %edx
  800763:	50                   	push   %eax
  800764:	68 cc 33 80 00       	push   $0x8033cc
  800769:	e8 a7 03 00 00       	call   800b15 <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800771:	a1 24 40 80 00       	mov    0x804024,%eax
  800776:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	50                   	push   %eax
  800780:	68 24 34 80 00       	push   $0x803424
  800785:	e8 8b 03 00 00       	call   800b15 <cprintf>
  80078a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80078d:	83 ec 0c             	sub    $0xc,%esp
  800790:	68 38 34 80 00       	push   $0x803438
  800795:	e8 7b 03 00 00       	call   800b15 <cprintf>
  80079a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80079d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007a4:	eb 28                	jmp    8007ce <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007a6:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007ae:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007b4:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007b7:	83 ec 04             	sub    $0x4,%esp
  8007ba:	50                   	push   %eax
  8007bb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007be:	68 4f 34 80 00       	push   $0x80344f
  8007c3:	e8 4d 03 00 00       	call   800b15 <cprintf>
  8007c8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cb:	ff 45 e4             	incl   -0x1c(%ebp)
  8007ce:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007d2:	7e d2                	jle    8007a6 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007d4:	83 ec 0c             	sub    $0xc,%esp
  8007d7:	68 5e 34 80 00       	push   $0x80345e
  8007dc:	e8 34 03 00 00       	call   800b15 <cprintf>
  8007e1:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8007e4:	a1 24 40 80 00       	mov    0x804024,%eax
  8007e9:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8007ef:	83 ec 08             	sub    $0x8,%esp
  8007f2:	50                   	push   %eax
  8007f3:	68 62 34 80 00       	push   $0x803462
  8007f8:	e8 18 03 00 00       	call   800b15 <cprintf>
  8007fd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800800:	83 ec 0c             	sub    $0xc,%esp
  800803:	68 58 33 80 00       	push   $0x803358
  800808:	e8 08 03 00 00       	call   800b15 <cprintf>
  80080d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800810:	e8 47 1a 00 00       	call   80225c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800815:	e8 1f 00 00 00       	call   800839 <exit>
}
  80081a:	90                   	nop
  80081b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80081e:	5b                   	pop    %ebx
  80081f:	5e                   	pop    %esi
  800820:	5f                   	pop    %edi
  800821:	5d                   	pop    %ebp
  800822:	c3                   	ret    

00800823 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800823:	55                   	push   %ebp
  800824:	89 e5                	mov    %esp,%ebp
  800826:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800829:	83 ec 0c             	sub    $0xc,%esp
  80082c:	6a 00                	push   $0x0
  80082e:	e8 53 1c 00 00       	call   802486 <sys_destroy_env>
  800833:	83 c4 10             	add    $0x10,%esp
}
  800836:	90                   	nop
  800837:	c9                   	leave  
  800838:	c3                   	ret    

00800839 <exit>:

void
exit(void)
{
  800839:	55                   	push   %ebp
  80083a:	89 e5                	mov    %esp,%ebp
  80083c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80083f:	e8 a8 1c 00 00       	call   8024ec <sys_exit_env>
}
  800844:	90                   	nop
  800845:	c9                   	leave  
  800846:	c3                   	ret    

00800847 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800847:	55                   	push   %ebp
  800848:	89 e5                	mov    %esp,%ebp
  80084a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80084d:	8d 45 10             	lea    0x10(%ebp),%eax
  800850:	83 c0 04             	add    $0x4,%eax
  800853:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800856:	a1 28 41 80 00       	mov    0x804128,%eax
  80085b:	85 c0                	test   %eax,%eax
  80085d:	74 16                	je     800875 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80085f:	a1 28 41 80 00       	mov    0x804128,%eax
  800864:	83 ec 08             	sub    $0x8,%esp
  800867:	50                   	push   %eax
  800868:	68 44 35 80 00       	push   $0x803544
  80086d:	e8 a3 02 00 00       	call   800b15 <cprintf>
  800872:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800875:	a1 04 40 80 00       	mov    0x804004,%eax
  80087a:	83 ec 0c             	sub    $0xc,%esp
  80087d:	ff 75 0c             	pushl  0xc(%ebp)
  800880:	ff 75 08             	pushl  0x8(%ebp)
  800883:	50                   	push   %eax
  800884:	68 4c 35 80 00       	push   $0x80354c
  800889:	6a 74                	push   $0x74
  80088b:	e8 b2 02 00 00       	call   800b42 <cprintf_colored>
  800890:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800893:	8b 45 10             	mov    0x10(%ebp),%eax
  800896:	83 ec 08             	sub    $0x8,%esp
  800899:	ff 75 f4             	pushl  -0xc(%ebp)
  80089c:	50                   	push   %eax
  80089d:	e8 04 02 00 00       	call   800aa6 <vcprintf>
  8008a2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008a5:	83 ec 08             	sub    $0x8,%esp
  8008a8:	6a 00                	push   $0x0
  8008aa:	68 74 35 80 00       	push   $0x803574
  8008af:	e8 f2 01 00 00       	call   800aa6 <vcprintf>
  8008b4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008b7:	e8 7d ff ff ff       	call   800839 <exit>

	// should not return here
	while (1) ;
  8008bc:	eb fe                	jmp    8008bc <_panic+0x75>

008008be <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008be:	55                   	push   %ebp
  8008bf:	89 e5                	mov    %esp,%ebp
  8008c1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008c4:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008d2:	39 c2                	cmp    %eax,%edx
  8008d4:	74 14                	je     8008ea <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008d6:	83 ec 04             	sub    $0x4,%esp
  8008d9:	68 78 35 80 00       	push   $0x803578
  8008de:	6a 26                	push   $0x26
  8008e0:	68 c4 35 80 00       	push   $0x8035c4
  8008e5:	e8 5d ff ff ff       	call   800847 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008ea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008f1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8008f8:	e9 c5 00 00 00       	jmp    8009c2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8008fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800900:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800907:	8b 45 08             	mov    0x8(%ebp),%eax
  80090a:	01 d0                	add    %edx,%eax
  80090c:	8b 00                	mov    (%eax),%eax
  80090e:	85 c0                	test   %eax,%eax
  800910:	75 08                	jne    80091a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800912:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800915:	e9 a5 00 00 00       	jmp    8009bf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80091a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800921:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800928:	eb 69                	jmp    800993 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80092a:	a1 24 40 80 00       	mov    0x804024,%eax
  80092f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800935:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800938:	89 d0                	mov    %edx,%eax
  80093a:	01 c0                	add    %eax,%eax
  80093c:	01 d0                	add    %edx,%eax
  80093e:	c1 e0 03             	shl    $0x3,%eax
  800941:	01 c8                	add    %ecx,%eax
  800943:	8a 40 04             	mov    0x4(%eax),%al
  800946:	84 c0                	test   %al,%al
  800948:	75 46                	jne    800990 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80094a:	a1 24 40 80 00       	mov    0x804024,%eax
  80094f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800955:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800958:	89 d0                	mov    %edx,%eax
  80095a:	01 c0                	add    %eax,%eax
  80095c:	01 d0                	add    %edx,%eax
  80095e:	c1 e0 03             	shl    $0x3,%eax
  800961:	01 c8                	add    %ecx,%eax
  800963:	8b 00                	mov    (%eax),%eax
  800965:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800968:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80096b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800970:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800972:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800975:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80097c:	8b 45 08             	mov    0x8(%ebp),%eax
  80097f:	01 c8                	add    %ecx,%eax
  800981:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800983:	39 c2                	cmp    %eax,%edx
  800985:	75 09                	jne    800990 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800987:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80098e:	eb 15                	jmp    8009a5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800990:	ff 45 e8             	incl   -0x18(%ebp)
  800993:	a1 24 40 80 00       	mov    0x804024,%eax
  800998:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80099e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009a1:	39 c2                	cmp    %eax,%edx
  8009a3:	77 85                	ja     80092a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009a5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009a9:	75 14                	jne    8009bf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009ab:	83 ec 04             	sub    $0x4,%esp
  8009ae:	68 d0 35 80 00       	push   $0x8035d0
  8009b3:	6a 3a                	push   $0x3a
  8009b5:	68 c4 35 80 00       	push   $0x8035c4
  8009ba:	e8 88 fe ff ff       	call   800847 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009bf:	ff 45 f0             	incl   -0x10(%ebp)
  8009c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009c5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009c8:	0f 8c 2f ff ff ff    	jl     8008fd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009ce:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009d5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009dc:	eb 26                	jmp    800a04 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009de:	a1 24 40 80 00       	mov    0x804024,%eax
  8009e3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8009e9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009ec:	89 d0                	mov    %edx,%eax
  8009ee:	01 c0                	add    %eax,%eax
  8009f0:	01 d0                	add    %edx,%eax
  8009f2:	c1 e0 03             	shl    $0x3,%eax
  8009f5:	01 c8                	add    %ecx,%eax
  8009f7:	8a 40 04             	mov    0x4(%eax),%al
  8009fa:	3c 01                	cmp    $0x1,%al
  8009fc:	75 03                	jne    800a01 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8009fe:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a01:	ff 45 e0             	incl   -0x20(%ebp)
  800a04:	a1 24 40 80 00       	mov    0x804024,%eax
  800a09:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a12:	39 c2                	cmp    %eax,%edx
  800a14:	77 c8                	ja     8009de <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a19:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a1c:	74 14                	je     800a32 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a1e:	83 ec 04             	sub    $0x4,%esp
  800a21:	68 24 36 80 00       	push   $0x803624
  800a26:	6a 44                	push   $0x44
  800a28:	68 c4 35 80 00       	push   $0x8035c4
  800a2d:	e8 15 fe ff ff       	call   800847 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a32:	90                   	nop
  800a33:	c9                   	leave  
  800a34:	c3                   	ret    

00800a35 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a35:	55                   	push   %ebp
  800a36:	89 e5                	mov    %esp,%ebp
  800a38:	53                   	push   %ebx
  800a39:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3f:	8b 00                	mov    (%eax),%eax
  800a41:	8d 48 01             	lea    0x1(%eax),%ecx
  800a44:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a47:	89 0a                	mov    %ecx,(%edx)
  800a49:	8b 55 08             	mov    0x8(%ebp),%edx
  800a4c:	88 d1                	mov    %dl,%cl
  800a4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a51:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a58:	8b 00                	mov    (%eax),%eax
  800a5a:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a5f:	75 30                	jne    800a91 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a61:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a67:	a0 40 40 80 00       	mov    0x804040,%al
  800a6c:	0f b6 c0             	movzbl %al,%eax
  800a6f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a72:	8b 09                	mov    (%ecx),%ecx
  800a74:	89 cb                	mov    %ecx,%ebx
  800a76:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a79:	83 c1 08             	add    $0x8,%ecx
  800a7c:	52                   	push   %edx
  800a7d:	50                   	push   %eax
  800a7e:	53                   	push   %ebx
  800a7f:	51                   	push   %ecx
  800a80:	e8 79 17 00 00       	call   8021fe <sys_cputs>
  800a85:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a94:	8b 40 04             	mov    0x4(%eax),%eax
  800a97:	8d 50 01             	lea    0x1(%eax),%edx
  800a9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aa0:	90                   	nop
  800aa1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aa4:	c9                   	leave  
  800aa5:	c3                   	ret    

00800aa6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aa6:	55                   	push   %ebp
  800aa7:	89 e5                	mov    %esp,%ebp
  800aa9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800aaf:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ab6:	00 00 00 
	b.cnt = 0;
  800ab9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ac0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ac3:	ff 75 0c             	pushl  0xc(%ebp)
  800ac6:	ff 75 08             	pushl  0x8(%ebp)
  800ac9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800acf:	50                   	push   %eax
  800ad0:	68 35 0a 80 00       	push   $0x800a35
  800ad5:	e8 5a 02 00 00       	call   800d34 <vprintfmt>
  800ada:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800add:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800ae3:	a0 40 40 80 00       	mov    0x804040,%al
  800ae8:	0f b6 c0             	movzbl %al,%eax
  800aeb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800af1:	52                   	push   %edx
  800af2:	50                   	push   %eax
  800af3:	51                   	push   %ecx
  800af4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afa:	83 c0 08             	add    $0x8,%eax
  800afd:	50                   	push   %eax
  800afe:	e8 fb 16 00 00       	call   8021fe <sys_cputs>
  800b03:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b06:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b0d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b13:	c9                   	leave  
  800b14:	c3                   	ret    

00800b15 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b15:	55                   	push   %ebp
  800b16:	89 e5                	mov    %esp,%ebp
  800b18:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b1b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b22:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b28:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2b:	83 ec 08             	sub    $0x8,%esp
  800b2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800b31:	50                   	push   %eax
  800b32:	e8 6f ff ff ff       	call   800aa6 <vcprintf>
  800b37:	83 c4 10             	add    $0x10,%esp
  800b3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b40:	c9                   	leave  
  800b41:	c3                   	ret    

00800b42 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b42:	55                   	push   %ebp
  800b43:	89 e5                	mov    %esp,%ebp
  800b45:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b48:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b52:	c1 e0 08             	shl    $0x8,%eax
  800b55:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b5a:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b5d:	83 c0 04             	add    $0x4,%eax
  800b60:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6c:	50                   	push   %eax
  800b6d:	e8 34 ff ff ff       	call   800aa6 <vcprintf>
  800b72:	83 c4 10             	add    $0x10,%esp
  800b75:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b78:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800b7f:	07 00 00 

	return cnt;
  800b82:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b85:	c9                   	leave  
  800b86:	c3                   	ret    

00800b87 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b87:	55                   	push   %ebp
  800b88:	89 e5                	mov    %esp,%ebp
  800b8a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b8d:	e8 b0 16 00 00       	call   802242 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b92:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b95:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b98:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9b:	83 ec 08             	sub    $0x8,%esp
  800b9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba1:	50                   	push   %eax
  800ba2:	e8 ff fe ff ff       	call   800aa6 <vcprintf>
  800ba7:	83 c4 10             	add    $0x10,%esp
  800baa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bad:	e8 aa 16 00 00       	call   80225c <sys_unlock_cons>
	return cnt;
  800bb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bb5:	c9                   	leave  
  800bb6:	c3                   	ret    

00800bb7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bb7:	55                   	push   %ebp
  800bb8:	89 e5                	mov    %esp,%ebp
  800bba:	53                   	push   %ebx
  800bbb:	83 ec 14             	sub    $0x14,%esp
  800bbe:	8b 45 10             	mov    0x10(%ebp),%eax
  800bc1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc4:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bca:	8b 45 18             	mov    0x18(%ebp),%eax
  800bcd:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bd5:	77 55                	ja     800c2c <printnum+0x75>
  800bd7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bda:	72 05                	jb     800be1 <printnum+0x2a>
  800bdc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bdf:	77 4b                	ja     800c2c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800be1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800be4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800be7:	8b 45 18             	mov    0x18(%ebp),%eax
  800bea:	ba 00 00 00 00       	mov    $0x0,%edx
  800bef:	52                   	push   %edx
  800bf0:	50                   	push   %eax
  800bf1:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf4:	ff 75 f0             	pushl  -0x10(%ebp)
  800bf7:	e8 f8 22 00 00       	call   802ef4 <__udivdi3>
  800bfc:	83 c4 10             	add    $0x10,%esp
  800bff:	83 ec 04             	sub    $0x4,%esp
  800c02:	ff 75 20             	pushl  0x20(%ebp)
  800c05:	53                   	push   %ebx
  800c06:	ff 75 18             	pushl  0x18(%ebp)
  800c09:	52                   	push   %edx
  800c0a:	50                   	push   %eax
  800c0b:	ff 75 0c             	pushl  0xc(%ebp)
  800c0e:	ff 75 08             	pushl  0x8(%ebp)
  800c11:	e8 a1 ff ff ff       	call   800bb7 <printnum>
  800c16:	83 c4 20             	add    $0x20,%esp
  800c19:	eb 1a                	jmp    800c35 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	ff 75 0c             	pushl  0xc(%ebp)
  800c21:	ff 75 20             	pushl  0x20(%ebp)
  800c24:	8b 45 08             	mov    0x8(%ebp),%eax
  800c27:	ff d0                	call   *%eax
  800c29:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c2c:	ff 4d 1c             	decl   0x1c(%ebp)
  800c2f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c33:	7f e6                	jg     800c1b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c35:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c38:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c40:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c43:	53                   	push   %ebx
  800c44:	51                   	push   %ecx
  800c45:	52                   	push   %edx
  800c46:	50                   	push   %eax
  800c47:	e8 b8 23 00 00       	call   803004 <__umoddi3>
  800c4c:	83 c4 10             	add    $0x10,%esp
  800c4f:	05 94 38 80 00       	add    $0x803894,%eax
  800c54:	8a 00                	mov    (%eax),%al
  800c56:	0f be c0             	movsbl %al,%eax
  800c59:	83 ec 08             	sub    $0x8,%esp
  800c5c:	ff 75 0c             	pushl  0xc(%ebp)
  800c5f:	50                   	push   %eax
  800c60:	8b 45 08             	mov    0x8(%ebp),%eax
  800c63:	ff d0                	call   *%eax
  800c65:	83 c4 10             	add    $0x10,%esp
}
  800c68:	90                   	nop
  800c69:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c6c:	c9                   	leave  
  800c6d:	c3                   	ret    

00800c6e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c6e:	55                   	push   %ebp
  800c6f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c71:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c75:	7e 1c                	jle    800c93 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c77:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7a:	8b 00                	mov    (%eax),%eax
  800c7c:	8d 50 08             	lea    0x8(%eax),%edx
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	89 10                	mov    %edx,(%eax)
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	8b 00                	mov    (%eax),%eax
  800c89:	83 e8 08             	sub    $0x8,%eax
  800c8c:	8b 50 04             	mov    0x4(%eax),%edx
  800c8f:	8b 00                	mov    (%eax),%eax
  800c91:	eb 40                	jmp    800cd3 <getuint+0x65>
	else if (lflag)
  800c93:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c97:	74 1e                	je     800cb7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	8b 00                	mov    (%eax),%eax
  800c9e:	8d 50 04             	lea    0x4(%eax),%edx
  800ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca4:	89 10                	mov    %edx,(%eax)
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	8b 00                	mov    (%eax),%eax
  800cab:	83 e8 04             	sub    $0x4,%eax
  800cae:	8b 00                	mov    (%eax),%eax
  800cb0:	ba 00 00 00 00       	mov    $0x0,%edx
  800cb5:	eb 1c                	jmp    800cd3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cba:	8b 00                	mov    (%eax),%eax
  800cbc:	8d 50 04             	lea    0x4(%eax),%edx
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	89 10                	mov    %edx,(%eax)
  800cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc7:	8b 00                	mov    (%eax),%eax
  800cc9:	83 e8 04             	sub    $0x4,%eax
  800ccc:	8b 00                	mov    (%eax),%eax
  800cce:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cd3:	5d                   	pop    %ebp
  800cd4:	c3                   	ret    

00800cd5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cd5:	55                   	push   %ebp
  800cd6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cd8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cdc:	7e 1c                	jle    800cfa <getint+0x25>
		return va_arg(*ap, long long);
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	8b 00                	mov    (%eax),%eax
  800ce3:	8d 50 08             	lea    0x8(%eax),%edx
  800ce6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce9:	89 10                	mov    %edx,(%eax)
  800ceb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cee:	8b 00                	mov    (%eax),%eax
  800cf0:	83 e8 08             	sub    $0x8,%eax
  800cf3:	8b 50 04             	mov    0x4(%eax),%edx
  800cf6:	8b 00                	mov    (%eax),%eax
  800cf8:	eb 38                	jmp    800d32 <getint+0x5d>
	else if (lflag)
  800cfa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cfe:	74 1a                	je     800d1a <getint+0x45>
		return va_arg(*ap, long);
  800d00:	8b 45 08             	mov    0x8(%ebp),%eax
  800d03:	8b 00                	mov    (%eax),%eax
  800d05:	8d 50 04             	lea    0x4(%eax),%edx
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	89 10                	mov    %edx,(%eax)
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	8b 00                	mov    (%eax),%eax
  800d12:	83 e8 04             	sub    $0x4,%eax
  800d15:	8b 00                	mov    (%eax),%eax
  800d17:	99                   	cltd   
  800d18:	eb 18                	jmp    800d32 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1d:	8b 00                	mov    (%eax),%eax
  800d1f:	8d 50 04             	lea    0x4(%eax),%edx
  800d22:	8b 45 08             	mov    0x8(%ebp),%eax
  800d25:	89 10                	mov    %edx,(%eax)
  800d27:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2a:	8b 00                	mov    (%eax),%eax
  800d2c:	83 e8 04             	sub    $0x4,%eax
  800d2f:	8b 00                	mov    (%eax),%eax
  800d31:	99                   	cltd   
}
  800d32:	5d                   	pop    %ebp
  800d33:	c3                   	ret    

00800d34 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d34:	55                   	push   %ebp
  800d35:	89 e5                	mov    %esp,%ebp
  800d37:	56                   	push   %esi
  800d38:	53                   	push   %ebx
  800d39:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d3c:	eb 17                	jmp    800d55 <vprintfmt+0x21>
			if (ch == '\0')
  800d3e:	85 db                	test   %ebx,%ebx
  800d40:	0f 84 c1 03 00 00    	je     801107 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d46:	83 ec 08             	sub    $0x8,%esp
  800d49:	ff 75 0c             	pushl  0xc(%ebp)
  800d4c:	53                   	push   %ebx
  800d4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d50:	ff d0                	call   *%eax
  800d52:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d55:	8b 45 10             	mov    0x10(%ebp),%eax
  800d58:	8d 50 01             	lea    0x1(%eax),%edx
  800d5b:	89 55 10             	mov    %edx,0x10(%ebp)
  800d5e:	8a 00                	mov    (%eax),%al
  800d60:	0f b6 d8             	movzbl %al,%ebx
  800d63:	83 fb 25             	cmp    $0x25,%ebx
  800d66:	75 d6                	jne    800d3e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d68:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d6c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d73:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d7a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d81:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d88:	8b 45 10             	mov    0x10(%ebp),%eax
  800d8b:	8d 50 01             	lea    0x1(%eax),%edx
  800d8e:	89 55 10             	mov    %edx,0x10(%ebp)
  800d91:	8a 00                	mov    (%eax),%al
  800d93:	0f b6 d8             	movzbl %al,%ebx
  800d96:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d99:	83 f8 5b             	cmp    $0x5b,%eax
  800d9c:	0f 87 3d 03 00 00    	ja     8010df <vprintfmt+0x3ab>
  800da2:	8b 04 85 b8 38 80 00 	mov    0x8038b8(,%eax,4),%eax
  800da9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dab:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800daf:	eb d7                	jmp    800d88 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800db1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800db5:	eb d1                	jmp    800d88 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800db7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dbe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dc1:	89 d0                	mov    %edx,%eax
  800dc3:	c1 e0 02             	shl    $0x2,%eax
  800dc6:	01 d0                	add    %edx,%eax
  800dc8:	01 c0                	add    %eax,%eax
  800dca:	01 d8                	add    %ebx,%eax
  800dcc:	83 e8 30             	sub    $0x30,%eax
  800dcf:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dd2:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd5:	8a 00                	mov    (%eax),%al
  800dd7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800dda:	83 fb 2f             	cmp    $0x2f,%ebx
  800ddd:	7e 3e                	jle    800e1d <vprintfmt+0xe9>
  800ddf:	83 fb 39             	cmp    $0x39,%ebx
  800de2:	7f 39                	jg     800e1d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800de4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800de7:	eb d5                	jmp    800dbe <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800de9:	8b 45 14             	mov    0x14(%ebp),%eax
  800dec:	83 c0 04             	add    $0x4,%eax
  800def:	89 45 14             	mov    %eax,0x14(%ebp)
  800df2:	8b 45 14             	mov    0x14(%ebp),%eax
  800df5:	83 e8 04             	sub    $0x4,%eax
  800df8:	8b 00                	mov    (%eax),%eax
  800dfa:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800dfd:	eb 1f                	jmp    800e1e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800dff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e03:	79 83                	jns    800d88 <vprintfmt+0x54>
				width = 0;
  800e05:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e0c:	e9 77 ff ff ff       	jmp    800d88 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e11:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e18:	e9 6b ff ff ff       	jmp    800d88 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e1d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e22:	0f 89 60 ff ff ff    	jns    800d88 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e2b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e2e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e35:	e9 4e ff ff ff       	jmp    800d88 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e3a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e3d:	e9 46 ff ff ff       	jmp    800d88 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e42:	8b 45 14             	mov    0x14(%ebp),%eax
  800e45:	83 c0 04             	add    $0x4,%eax
  800e48:	89 45 14             	mov    %eax,0x14(%ebp)
  800e4b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e4e:	83 e8 04             	sub    $0x4,%eax
  800e51:	8b 00                	mov    (%eax),%eax
  800e53:	83 ec 08             	sub    $0x8,%esp
  800e56:	ff 75 0c             	pushl  0xc(%ebp)
  800e59:	50                   	push   %eax
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	ff d0                	call   *%eax
  800e5f:	83 c4 10             	add    $0x10,%esp
			break;
  800e62:	e9 9b 02 00 00       	jmp    801102 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e67:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6a:	83 c0 04             	add    $0x4,%eax
  800e6d:	89 45 14             	mov    %eax,0x14(%ebp)
  800e70:	8b 45 14             	mov    0x14(%ebp),%eax
  800e73:	83 e8 04             	sub    $0x4,%eax
  800e76:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e78:	85 db                	test   %ebx,%ebx
  800e7a:	79 02                	jns    800e7e <vprintfmt+0x14a>
				err = -err;
  800e7c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e7e:	83 fb 64             	cmp    $0x64,%ebx
  800e81:	7f 0b                	jg     800e8e <vprintfmt+0x15a>
  800e83:	8b 34 9d 00 37 80 00 	mov    0x803700(,%ebx,4),%esi
  800e8a:	85 f6                	test   %esi,%esi
  800e8c:	75 19                	jne    800ea7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e8e:	53                   	push   %ebx
  800e8f:	68 a5 38 80 00       	push   $0x8038a5
  800e94:	ff 75 0c             	pushl  0xc(%ebp)
  800e97:	ff 75 08             	pushl  0x8(%ebp)
  800e9a:	e8 70 02 00 00       	call   80110f <printfmt>
  800e9f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ea2:	e9 5b 02 00 00       	jmp    801102 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ea7:	56                   	push   %esi
  800ea8:	68 ae 38 80 00       	push   $0x8038ae
  800ead:	ff 75 0c             	pushl  0xc(%ebp)
  800eb0:	ff 75 08             	pushl  0x8(%ebp)
  800eb3:	e8 57 02 00 00       	call   80110f <printfmt>
  800eb8:	83 c4 10             	add    $0x10,%esp
			break;
  800ebb:	e9 42 02 00 00       	jmp    801102 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ec0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ec3:	83 c0 04             	add    $0x4,%eax
  800ec6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ec9:	8b 45 14             	mov    0x14(%ebp),%eax
  800ecc:	83 e8 04             	sub    $0x4,%eax
  800ecf:	8b 30                	mov    (%eax),%esi
  800ed1:	85 f6                	test   %esi,%esi
  800ed3:	75 05                	jne    800eda <vprintfmt+0x1a6>
				p = "(null)";
  800ed5:	be b1 38 80 00       	mov    $0x8038b1,%esi
			if (width > 0 && padc != '-')
  800eda:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ede:	7e 6d                	jle    800f4d <vprintfmt+0x219>
  800ee0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ee4:	74 67                	je     800f4d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ee6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ee9:	83 ec 08             	sub    $0x8,%esp
  800eec:	50                   	push   %eax
  800eed:	56                   	push   %esi
  800eee:	e8 1e 03 00 00       	call   801211 <strnlen>
  800ef3:	83 c4 10             	add    $0x10,%esp
  800ef6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ef9:	eb 16                	jmp    800f11 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800efb:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800eff:	83 ec 08             	sub    $0x8,%esp
  800f02:	ff 75 0c             	pushl  0xc(%ebp)
  800f05:	50                   	push   %eax
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	ff d0                	call   *%eax
  800f0b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f0e:	ff 4d e4             	decl   -0x1c(%ebp)
  800f11:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f15:	7f e4                	jg     800efb <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f17:	eb 34                	jmp    800f4d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f19:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f1d:	74 1c                	je     800f3b <vprintfmt+0x207>
  800f1f:	83 fb 1f             	cmp    $0x1f,%ebx
  800f22:	7e 05                	jle    800f29 <vprintfmt+0x1f5>
  800f24:	83 fb 7e             	cmp    $0x7e,%ebx
  800f27:	7e 12                	jle    800f3b <vprintfmt+0x207>
					putch('?', putdat);
  800f29:	83 ec 08             	sub    $0x8,%esp
  800f2c:	ff 75 0c             	pushl  0xc(%ebp)
  800f2f:	6a 3f                	push   $0x3f
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	ff d0                	call   *%eax
  800f36:	83 c4 10             	add    $0x10,%esp
  800f39:	eb 0f                	jmp    800f4a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f3b:	83 ec 08             	sub    $0x8,%esp
  800f3e:	ff 75 0c             	pushl  0xc(%ebp)
  800f41:	53                   	push   %ebx
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	ff d0                	call   *%eax
  800f47:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f4a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f4d:	89 f0                	mov    %esi,%eax
  800f4f:	8d 70 01             	lea    0x1(%eax),%esi
  800f52:	8a 00                	mov    (%eax),%al
  800f54:	0f be d8             	movsbl %al,%ebx
  800f57:	85 db                	test   %ebx,%ebx
  800f59:	74 24                	je     800f7f <vprintfmt+0x24b>
  800f5b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f5f:	78 b8                	js     800f19 <vprintfmt+0x1e5>
  800f61:	ff 4d e0             	decl   -0x20(%ebp)
  800f64:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f68:	79 af                	jns    800f19 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f6a:	eb 13                	jmp    800f7f <vprintfmt+0x24b>
				putch(' ', putdat);
  800f6c:	83 ec 08             	sub    $0x8,%esp
  800f6f:	ff 75 0c             	pushl  0xc(%ebp)
  800f72:	6a 20                	push   $0x20
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	ff d0                	call   *%eax
  800f79:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f7c:	ff 4d e4             	decl   -0x1c(%ebp)
  800f7f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f83:	7f e7                	jg     800f6c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f85:	e9 78 01 00 00       	jmp    801102 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f8a:	83 ec 08             	sub    $0x8,%esp
  800f8d:	ff 75 e8             	pushl  -0x18(%ebp)
  800f90:	8d 45 14             	lea    0x14(%ebp),%eax
  800f93:	50                   	push   %eax
  800f94:	e8 3c fd ff ff       	call   800cd5 <getint>
  800f99:	83 c4 10             	add    $0x10,%esp
  800f9c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f9f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fa2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa8:	85 d2                	test   %edx,%edx
  800faa:	79 23                	jns    800fcf <vprintfmt+0x29b>
				putch('-', putdat);
  800fac:	83 ec 08             	sub    $0x8,%esp
  800faf:	ff 75 0c             	pushl  0xc(%ebp)
  800fb2:	6a 2d                	push   $0x2d
  800fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb7:	ff d0                	call   *%eax
  800fb9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc2:	f7 d8                	neg    %eax
  800fc4:	83 d2 00             	adc    $0x0,%edx
  800fc7:	f7 da                	neg    %edx
  800fc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fcc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fcf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fd6:	e9 bc 00 00 00       	jmp    801097 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fdb:	83 ec 08             	sub    $0x8,%esp
  800fde:	ff 75 e8             	pushl  -0x18(%ebp)
  800fe1:	8d 45 14             	lea    0x14(%ebp),%eax
  800fe4:	50                   	push   %eax
  800fe5:	e8 84 fc ff ff       	call   800c6e <getuint>
  800fea:	83 c4 10             	add    $0x10,%esp
  800fed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ff3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ffa:	e9 98 00 00 00       	jmp    801097 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800fff:	83 ec 08             	sub    $0x8,%esp
  801002:	ff 75 0c             	pushl  0xc(%ebp)
  801005:	6a 58                	push   $0x58
  801007:	8b 45 08             	mov    0x8(%ebp),%eax
  80100a:	ff d0                	call   *%eax
  80100c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80100f:	83 ec 08             	sub    $0x8,%esp
  801012:	ff 75 0c             	pushl  0xc(%ebp)
  801015:	6a 58                	push   $0x58
  801017:	8b 45 08             	mov    0x8(%ebp),%eax
  80101a:	ff d0                	call   *%eax
  80101c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80101f:	83 ec 08             	sub    $0x8,%esp
  801022:	ff 75 0c             	pushl  0xc(%ebp)
  801025:	6a 58                	push   $0x58
  801027:	8b 45 08             	mov    0x8(%ebp),%eax
  80102a:	ff d0                	call   *%eax
  80102c:	83 c4 10             	add    $0x10,%esp
			break;
  80102f:	e9 ce 00 00 00       	jmp    801102 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801034:	83 ec 08             	sub    $0x8,%esp
  801037:	ff 75 0c             	pushl  0xc(%ebp)
  80103a:	6a 30                	push   $0x30
  80103c:	8b 45 08             	mov    0x8(%ebp),%eax
  80103f:	ff d0                	call   *%eax
  801041:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801044:	83 ec 08             	sub    $0x8,%esp
  801047:	ff 75 0c             	pushl  0xc(%ebp)
  80104a:	6a 78                	push   $0x78
  80104c:	8b 45 08             	mov    0x8(%ebp),%eax
  80104f:	ff d0                	call   *%eax
  801051:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801054:	8b 45 14             	mov    0x14(%ebp),%eax
  801057:	83 c0 04             	add    $0x4,%eax
  80105a:	89 45 14             	mov    %eax,0x14(%ebp)
  80105d:	8b 45 14             	mov    0x14(%ebp),%eax
  801060:	83 e8 04             	sub    $0x4,%eax
  801063:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801065:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801068:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80106f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801076:	eb 1f                	jmp    801097 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801078:	83 ec 08             	sub    $0x8,%esp
  80107b:	ff 75 e8             	pushl  -0x18(%ebp)
  80107e:	8d 45 14             	lea    0x14(%ebp),%eax
  801081:	50                   	push   %eax
  801082:	e8 e7 fb ff ff       	call   800c6e <getuint>
  801087:	83 c4 10             	add    $0x10,%esp
  80108a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80108d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801090:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801097:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80109b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80109e:	83 ec 04             	sub    $0x4,%esp
  8010a1:	52                   	push   %edx
  8010a2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010a5:	50                   	push   %eax
  8010a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8010a9:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ac:	ff 75 0c             	pushl  0xc(%ebp)
  8010af:	ff 75 08             	pushl  0x8(%ebp)
  8010b2:	e8 00 fb ff ff       	call   800bb7 <printnum>
  8010b7:	83 c4 20             	add    $0x20,%esp
			break;
  8010ba:	eb 46                	jmp    801102 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010bc:	83 ec 08             	sub    $0x8,%esp
  8010bf:	ff 75 0c             	pushl  0xc(%ebp)
  8010c2:	53                   	push   %ebx
  8010c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c6:	ff d0                	call   *%eax
  8010c8:	83 c4 10             	add    $0x10,%esp
			break;
  8010cb:	eb 35                	jmp    801102 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010cd:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010d4:	eb 2c                	jmp    801102 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010d6:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010dd:	eb 23                	jmp    801102 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010df:	83 ec 08             	sub    $0x8,%esp
  8010e2:	ff 75 0c             	pushl  0xc(%ebp)
  8010e5:	6a 25                	push   $0x25
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	ff d0                	call   *%eax
  8010ec:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010ef:	ff 4d 10             	decl   0x10(%ebp)
  8010f2:	eb 03                	jmp    8010f7 <vprintfmt+0x3c3>
  8010f4:	ff 4d 10             	decl   0x10(%ebp)
  8010f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fa:	48                   	dec    %eax
  8010fb:	8a 00                	mov    (%eax),%al
  8010fd:	3c 25                	cmp    $0x25,%al
  8010ff:	75 f3                	jne    8010f4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801101:	90                   	nop
		}
	}
  801102:	e9 35 fc ff ff       	jmp    800d3c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801107:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801108:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80110b:	5b                   	pop    %ebx
  80110c:	5e                   	pop    %esi
  80110d:	5d                   	pop    %ebp
  80110e:	c3                   	ret    

0080110f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80110f:	55                   	push   %ebp
  801110:	89 e5                	mov    %esp,%ebp
  801112:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801115:	8d 45 10             	lea    0x10(%ebp),%eax
  801118:	83 c0 04             	add    $0x4,%eax
  80111b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80111e:	8b 45 10             	mov    0x10(%ebp),%eax
  801121:	ff 75 f4             	pushl  -0xc(%ebp)
  801124:	50                   	push   %eax
  801125:	ff 75 0c             	pushl  0xc(%ebp)
  801128:	ff 75 08             	pushl  0x8(%ebp)
  80112b:	e8 04 fc ff ff       	call   800d34 <vprintfmt>
  801130:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801133:	90                   	nop
  801134:	c9                   	leave  
  801135:	c3                   	ret    

00801136 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801136:	55                   	push   %ebp
  801137:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801139:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113c:	8b 40 08             	mov    0x8(%eax),%eax
  80113f:	8d 50 01             	lea    0x1(%eax),%edx
  801142:	8b 45 0c             	mov    0xc(%ebp),%eax
  801145:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801148:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114b:	8b 10                	mov    (%eax),%edx
  80114d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801150:	8b 40 04             	mov    0x4(%eax),%eax
  801153:	39 c2                	cmp    %eax,%edx
  801155:	73 12                	jae    801169 <sprintputch+0x33>
		*b->buf++ = ch;
  801157:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115a:	8b 00                	mov    (%eax),%eax
  80115c:	8d 48 01             	lea    0x1(%eax),%ecx
  80115f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801162:	89 0a                	mov    %ecx,(%edx)
  801164:	8b 55 08             	mov    0x8(%ebp),%edx
  801167:	88 10                	mov    %dl,(%eax)
}
  801169:	90                   	nop
  80116a:	5d                   	pop    %ebp
  80116b:	c3                   	ret    

0080116c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80116c:	55                   	push   %ebp
  80116d:	89 e5                	mov    %esp,%ebp
  80116f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801178:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	01 d0                	add    %edx,%eax
  801183:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801186:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80118d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801191:	74 06                	je     801199 <vsnprintf+0x2d>
  801193:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801197:	7f 07                	jg     8011a0 <vsnprintf+0x34>
		return -E_INVAL;
  801199:	b8 03 00 00 00       	mov    $0x3,%eax
  80119e:	eb 20                	jmp    8011c0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011a0:	ff 75 14             	pushl  0x14(%ebp)
  8011a3:	ff 75 10             	pushl  0x10(%ebp)
  8011a6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011a9:	50                   	push   %eax
  8011aa:	68 36 11 80 00       	push   $0x801136
  8011af:	e8 80 fb ff ff       	call   800d34 <vprintfmt>
  8011b4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011ba:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011c0:	c9                   	leave  
  8011c1:	c3                   	ret    

008011c2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011c2:	55                   	push   %ebp
  8011c3:	89 e5                	mov    %esp,%ebp
  8011c5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011c8:	8d 45 10             	lea    0x10(%ebp),%eax
  8011cb:	83 c0 04             	add    $0x4,%eax
  8011ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8011d7:	50                   	push   %eax
  8011d8:	ff 75 0c             	pushl  0xc(%ebp)
  8011db:	ff 75 08             	pushl  0x8(%ebp)
  8011de:	e8 89 ff ff ff       	call   80116c <vsnprintf>
  8011e3:	83 c4 10             	add    $0x10,%esp
  8011e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011ec:	c9                   	leave  
  8011ed:	c3                   	ret    

008011ee <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011ee:	55                   	push   %ebp
  8011ef:	89 e5                	mov    %esp,%ebp
  8011f1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011fb:	eb 06                	jmp    801203 <strlen+0x15>
		n++;
  8011fd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801200:	ff 45 08             	incl   0x8(%ebp)
  801203:	8b 45 08             	mov    0x8(%ebp),%eax
  801206:	8a 00                	mov    (%eax),%al
  801208:	84 c0                	test   %al,%al
  80120a:	75 f1                	jne    8011fd <strlen+0xf>
		n++;
	return n;
  80120c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80120f:	c9                   	leave  
  801210:	c3                   	ret    

00801211 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801211:	55                   	push   %ebp
  801212:	89 e5                	mov    %esp,%ebp
  801214:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801217:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80121e:	eb 09                	jmp    801229 <strnlen+0x18>
		n++;
  801220:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801223:	ff 45 08             	incl   0x8(%ebp)
  801226:	ff 4d 0c             	decl   0xc(%ebp)
  801229:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80122d:	74 09                	je     801238 <strnlen+0x27>
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	8a 00                	mov    (%eax),%al
  801234:	84 c0                	test   %al,%al
  801236:	75 e8                	jne    801220 <strnlen+0xf>
		n++;
	return n;
  801238:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80123b:	c9                   	leave  
  80123c:	c3                   	ret    

0080123d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80123d:	55                   	push   %ebp
  80123e:	89 e5                	mov    %esp,%ebp
  801240:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801243:	8b 45 08             	mov    0x8(%ebp),%eax
  801246:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801249:	90                   	nop
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	8d 50 01             	lea    0x1(%eax),%edx
  801250:	89 55 08             	mov    %edx,0x8(%ebp)
  801253:	8b 55 0c             	mov    0xc(%ebp),%edx
  801256:	8d 4a 01             	lea    0x1(%edx),%ecx
  801259:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80125c:	8a 12                	mov    (%edx),%dl
  80125e:	88 10                	mov    %dl,(%eax)
  801260:	8a 00                	mov    (%eax),%al
  801262:	84 c0                	test   %al,%al
  801264:	75 e4                	jne    80124a <strcpy+0xd>
		/* do nothing */;
	return ret;
  801266:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801269:	c9                   	leave  
  80126a:	c3                   	ret    

0080126b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80126b:	55                   	push   %ebp
  80126c:	89 e5                	mov    %esp,%ebp
  80126e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801271:	8b 45 08             	mov    0x8(%ebp),%eax
  801274:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801277:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80127e:	eb 1f                	jmp    80129f <strncpy+0x34>
		*dst++ = *src;
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8d 50 01             	lea    0x1(%eax),%edx
  801286:	89 55 08             	mov    %edx,0x8(%ebp)
  801289:	8b 55 0c             	mov    0xc(%ebp),%edx
  80128c:	8a 12                	mov    (%edx),%dl
  80128e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801290:	8b 45 0c             	mov    0xc(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	84 c0                	test   %al,%al
  801297:	74 03                	je     80129c <strncpy+0x31>
			src++;
  801299:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80129c:	ff 45 fc             	incl   -0x4(%ebp)
  80129f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012a5:	72 d9                	jb     801280 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012aa:	c9                   	leave  
  8012ab:	c3                   	ret    

008012ac <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012ac:	55                   	push   %ebp
  8012ad:	89 e5                	mov    %esp,%ebp
  8012af:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012bc:	74 30                	je     8012ee <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012be:	eb 16                	jmp    8012d6 <strlcpy+0x2a>
			*dst++ = *src++;
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	8d 50 01             	lea    0x1(%eax),%edx
  8012c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8012c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012cc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012cf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012d2:	8a 12                	mov    (%edx),%dl
  8012d4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012d6:	ff 4d 10             	decl   0x10(%ebp)
  8012d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012dd:	74 09                	je     8012e8 <strlcpy+0x3c>
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	8a 00                	mov    (%eax),%al
  8012e4:	84 c0                	test   %al,%al
  8012e6:	75 d8                	jne    8012c0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012eb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012f4:	29 c2                	sub    %eax,%edx
  8012f6:	89 d0                	mov    %edx,%eax
}
  8012f8:	c9                   	leave  
  8012f9:	c3                   	ret    

008012fa <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012fa:	55                   	push   %ebp
  8012fb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012fd:	eb 06                	jmp    801305 <strcmp+0xb>
		p++, q++;
  8012ff:	ff 45 08             	incl   0x8(%ebp)
  801302:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801305:	8b 45 08             	mov    0x8(%ebp),%eax
  801308:	8a 00                	mov    (%eax),%al
  80130a:	84 c0                	test   %al,%al
  80130c:	74 0e                	je     80131c <strcmp+0x22>
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	8a 10                	mov    (%eax),%dl
  801313:	8b 45 0c             	mov    0xc(%ebp),%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	38 c2                	cmp    %al,%dl
  80131a:	74 e3                	je     8012ff <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80131c:	8b 45 08             	mov    0x8(%ebp),%eax
  80131f:	8a 00                	mov    (%eax),%al
  801321:	0f b6 d0             	movzbl %al,%edx
  801324:	8b 45 0c             	mov    0xc(%ebp),%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	0f b6 c0             	movzbl %al,%eax
  80132c:	29 c2                	sub    %eax,%edx
  80132e:	89 d0                	mov    %edx,%eax
}
  801330:	5d                   	pop    %ebp
  801331:	c3                   	ret    

00801332 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801332:	55                   	push   %ebp
  801333:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801335:	eb 09                	jmp    801340 <strncmp+0xe>
		n--, p++, q++;
  801337:	ff 4d 10             	decl   0x10(%ebp)
  80133a:	ff 45 08             	incl   0x8(%ebp)
  80133d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801340:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801344:	74 17                	je     80135d <strncmp+0x2b>
  801346:	8b 45 08             	mov    0x8(%ebp),%eax
  801349:	8a 00                	mov    (%eax),%al
  80134b:	84 c0                	test   %al,%al
  80134d:	74 0e                	je     80135d <strncmp+0x2b>
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 10                	mov    (%eax),%dl
  801354:	8b 45 0c             	mov    0xc(%ebp),%eax
  801357:	8a 00                	mov    (%eax),%al
  801359:	38 c2                	cmp    %al,%dl
  80135b:	74 da                	je     801337 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80135d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801361:	75 07                	jne    80136a <strncmp+0x38>
		return 0;
  801363:	b8 00 00 00 00       	mov    $0x0,%eax
  801368:	eb 14                	jmp    80137e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80136a:	8b 45 08             	mov    0x8(%ebp),%eax
  80136d:	8a 00                	mov    (%eax),%al
  80136f:	0f b6 d0             	movzbl %al,%edx
  801372:	8b 45 0c             	mov    0xc(%ebp),%eax
  801375:	8a 00                	mov    (%eax),%al
  801377:	0f b6 c0             	movzbl %al,%eax
  80137a:	29 c2                	sub    %eax,%edx
  80137c:	89 d0                	mov    %edx,%eax
}
  80137e:	5d                   	pop    %ebp
  80137f:	c3                   	ret    

00801380 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801380:	55                   	push   %ebp
  801381:	89 e5                	mov    %esp,%ebp
  801383:	83 ec 04             	sub    $0x4,%esp
  801386:	8b 45 0c             	mov    0xc(%ebp),%eax
  801389:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80138c:	eb 12                	jmp    8013a0 <strchr+0x20>
		if (*s == c)
  80138e:	8b 45 08             	mov    0x8(%ebp),%eax
  801391:	8a 00                	mov    (%eax),%al
  801393:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801396:	75 05                	jne    80139d <strchr+0x1d>
			return (char *) s;
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	eb 11                	jmp    8013ae <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80139d:	ff 45 08             	incl   0x8(%ebp)
  8013a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a3:	8a 00                	mov    (%eax),%al
  8013a5:	84 c0                	test   %al,%al
  8013a7:	75 e5                	jne    80138e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013a9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013ae:	c9                   	leave  
  8013af:	c3                   	ret    

008013b0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013b0:	55                   	push   %ebp
  8013b1:	89 e5                	mov    %esp,%ebp
  8013b3:	83 ec 04             	sub    $0x4,%esp
  8013b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013bc:	eb 0d                	jmp    8013cb <strfind+0x1b>
		if (*s == c)
  8013be:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c1:	8a 00                	mov    (%eax),%al
  8013c3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013c6:	74 0e                	je     8013d6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013c8:	ff 45 08             	incl   0x8(%ebp)
  8013cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ce:	8a 00                	mov    (%eax),%al
  8013d0:	84 c0                	test   %al,%al
  8013d2:	75 ea                	jne    8013be <strfind+0xe>
  8013d4:	eb 01                	jmp    8013d7 <strfind+0x27>
		if (*s == c)
			break;
  8013d6:	90                   	nop
	return (char *) s;
  8013d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013da:	c9                   	leave  
  8013db:	c3                   	ret    

008013dc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013dc:	55                   	push   %ebp
  8013dd:	89 e5                	mov    %esp,%ebp
  8013df:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013e8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013ec:	76 63                	jbe    801451 <memset+0x75>
		uint64 data_block = c;
  8013ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f1:	99                   	cltd   
  8013f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013f5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8013f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013fe:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801402:	c1 e0 08             	shl    $0x8,%eax
  801405:	09 45 f0             	or     %eax,-0x10(%ebp)
  801408:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80140b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80140e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801411:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801415:	c1 e0 10             	shl    $0x10,%eax
  801418:	09 45 f0             	or     %eax,-0x10(%ebp)
  80141b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80141e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801421:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801424:	89 c2                	mov    %eax,%edx
  801426:	b8 00 00 00 00       	mov    $0x0,%eax
  80142b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80142e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801431:	eb 18                	jmp    80144b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801433:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801436:	8d 41 08             	lea    0x8(%ecx),%eax
  801439:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80143c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80143f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801442:	89 01                	mov    %eax,(%ecx)
  801444:	89 51 04             	mov    %edx,0x4(%ecx)
  801447:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80144b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80144f:	77 e2                	ja     801433 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801451:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801455:	74 23                	je     80147a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801457:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80145d:	eb 0e                	jmp    80146d <memset+0x91>
			*p8++ = (uint8)c;
  80145f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801462:	8d 50 01             	lea    0x1(%eax),%edx
  801465:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801468:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	8d 50 ff             	lea    -0x1(%eax),%edx
  801473:	89 55 10             	mov    %edx,0x10(%ebp)
  801476:	85 c0                	test   %eax,%eax
  801478:	75 e5                	jne    80145f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80147d:	c9                   	leave  
  80147e:	c3                   	ret    

0080147f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80147f:	55                   	push   %ebp
  801480:	89 e5                	mov    %esp,%ebp
  801482:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801485:	8b 45 0c             	mov    0xc(%ebp),%eax
  801488:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801491:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801495:	76 24                	jbe    8014bb <memcpy+0x3c>
		while(n >= 8){
  801497:	eb 1c                	jmp    8014b5 <memcpy+0x36>
			*d64 = *s64;
  801499:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80149c:	8b 50 04             	mov    0x4(%eax),%edx
  80149f:	8b 00                	mov    (%eax),%eax
  8014a1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014a4:	89 01                	mov    %eax,(%ecx)
  8014a6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014a9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014ad:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014b1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014b5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014b9:	77 de                	ja     801499 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014bf:	74 31                	je     8014f2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014cd:	eb 16                	jmp    8014e5 <memcpy+0x66>
			*d8++ = *s8++;
  8014cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014d2:	8d 50 01             	lea    0x1(%eax),%edx
  8014d5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014de:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014e1:	8a 12                	mov    (%edx),%dl
  8014e3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8014ee:	85 c0                	test   %eax,%eax
  8014f0:	75 dd                	jne    8014cf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8014f2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014f5:	c9                   	leave  
  8014f6:	c3                   	ret    

008014f7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8014f7:	55                   	push   %ebp
  8014f8:	89 e5                	mov    %esp,%ebp
  8014fa:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8014fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801500:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801503:	8b 45 08             	mov    0x8(%ebp),%eax
  801506:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801509:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80150f:	73 50                	jae    801561 <memmove+0x6a>
  801511:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801514:	8b 45 10             	mov    0x10(%ebp),%eax
  801517:	01 d0                	add    %edx,%eax
  801519:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80151c:	76 43                	jbe    801561 <memmove+0x6a>
		s += n;
  80151e:	8b 45 10             	mov    0x10(%ebp),%eax
  801521:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801524:	8b 45 10             	mov    0x10(%ebp),%eax
  801527:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80152a:	eb 10                	jmp    80153c <memmove+0x45>
			*--d = *--s;
  80152c:	ff 4d f8             	decl   -0x8(%ebp)
  80152f:	ff 4d fc             	decl   -0x4(%ebp)
  801532:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801535:	8a 10                	mov    (%eax),%dl
  801537:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80153a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80153c:	8b 45 10             	mov    0x10(%ebp),%eax
  80153f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801542:	89 55 10             	mov    %edx,0x10(%ebp)
  801545:	85 c0                	test   %eax,%eax
  801547:	75 e3                	jne    80152c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801549:	eb 23                	jmp    80156e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80154b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80154e:	8d 50 01             	lea    0x1(%eax),%edx
  801551:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801554:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801557:	8d 4a 01             	lea    0x1(%edx),%ecx
  80155a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80155d:	8a 12                	mov    (%edx),%dl
  80155f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801561:	8b 45 10             	mov    0x10(%ebp),%eax
  801564:	8d 50 ff             	lea    -0x1(%eax),%edx
  801567:	89 55 10             	mov    %edx,0x10(%ebp)
  80156a:	85 c0                	test   %eax,%eax
  80156c:	75 dd                	jne    80154b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80156e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801571:	c9                   	leave  
  801572:	c3                   	ret    

00801573 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801573:	55                   	push   %ebp
  801574:	89 e5                	mov    %esp,%ebp
  801576:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801579:	8b 45 08             	mov    0x8(%ebp),%eax
  80157c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80157f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801582:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801585:	eb 2a                	jmp    8015b1 <memcmp+0x3e>
		if (*s1 != *s2)
  801587:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80158a:	8a 10                	mov    (%eax),%dl
  80158c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80158f:	8a 00                	mov    (%eax),%al
  801591:	38 c2                	cmp    %al,%dl
  801593:	74 16                	je     8015ab <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801595:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	0f b6 d0             	movzbl %al,%edx
  80159d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a0:	8a 00                	mov    (%eax),%al
  8015a2:	0f b6 c0             	movzbl %al,%eax
  8015a5:	29 c2                	sub    %eax,%edx
  8015a7:	89 d0                	mov    %edx,%eax
  8015a9:	eb 18                	jmp    8015c3 <memcmp+0x50>
		s1++, s2++;
  8015ab:	ff 45 fc             	incl   -0x4(%ebp)
  8015ae:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8015ba:	85 c0                	test   %eax,%eax
  8015bc:	75 c9                	jne    801587 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015be:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015c3:	c9                   	leave  
  8015c4:	c3                   	ret    

008015c5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015c5:	55                   	push   %ebp
  8015c6:	89 e5                	mov    %esp,%ebp
  8015c8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8015ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d1:	01 d0                	add    %edx,%eax
  8015d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015d6:	eb 15                	jmp    8015ed <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	8a 00                	mov    (%eax),%al
  8015dd:	0f b6 d0             	movzbl %al,%edx
  8015e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e3:	0f b6 c0             	movzbl %al,%eax
  8015e6:	39 c2                	cmp    %eax,%edx
  8015e8:	74 0d                	je     8015f7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015ea:	ff 45 08             	incl   0x8(%ebp)
  8015ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015f3:	72 e3                	jb     8015d8 <memfind+0x13>
  8015f5:	eb 01                	jmp    8015f8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8015f7:	90                   	nop
	return (void *) s;
  8015f8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015fb:	c9                   	leave  
  8015fc:	c3                   	ret    

008015fd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8015fd:	55                   	push   %ebp
  8015fe:	89 e5                	mov    %esp,%ebp
  801600:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801603:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80160a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801611:	eb 03                	jmp    801616 <strtol+0x19>
		s++;
  801613:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801616:	8b 45 08             	mov    0x8(%ebp),%eax
  801619:	8a 00                	mov    (%eax),%al
  80161b:	3c 20                	cmp    $0x20,%al
  80161d:	74 f4                	je     801613 <strtol+0x16>
  80161f:	8b 45 08             	mov    0x8(%ebp),%eax
  801622:	8a 00                	mov    (%eax),%al
  801624:	3c 09                	cmp    $0x9,%al
  801626:	74 eb                	je     801613 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801628:	8b 45 08             	mov    0x8(%ebp),%eax
  80162b:	8a 00                	mov    (%eax),%al
  80162d:	3c 2b                	cmp    $0x2b,%al
  80162f:	75 05                	jne    801636 <strtol+0x39>
		s++;
  801631:	ff 45 08             	incl   0x8(%ebp)
  801634:	eb 13                	jmp    801649 <strtol+0x4c>
	else if (*s == '-')
  801636:	8b 45 08             	mov    0x8(%ebp),%eax
  801639:	8a 00                	mov    (%eax),%al
  80163b:	3c 2d                	cmp    $0x2d,%al
  80163d:	75 0a                	jne    801649 <strtol+0x4c>
		s++, neg = 1;
  80163f:	ff 45 08             	incl   0x8(%ebp)
  801642:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801649:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80164d:	74 06                	je     801655 <strtol+0x58>
  80164f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801653:	75 20                	jne    801675 <strtol+0x78>
  801655:	8b 45 08             	mov    0x8(%ebp),%eax
  801658:	8a 00                	mov    (%eax),%al
  80165a:	3c 30                	cmp    $0x30,%al
  80165c:	75 17                	jne    801675 <strtol+0x78>
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	40                   	inc    %eax
  801662:	8a 00                	mov    (%eax),%al
  801664:	3c 78                	cmp    $0x78,%al
  801666:	75 0d                	jne    801675 <strtol+0x78>
		s += 2, base = 16;
  801668:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80166c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801673:	eb 28                	jmp    80169d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801675:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801679:	75 15                	jne    801690 <strtol+0x93>
  80167b:	8b 45 08             	mov    0x8(%ebp),%eax
  80167e:	8a 00                	mov    (%eax),%al
  801680:	3c 30                	cmp    $0x30,%al
  801682:	75 0c                	jne    801690 <strtol+0x93>
		s++, base = 8;
  801684:	ff 45 08             	incl   0x8(%ebp)
  801687:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80168e:	eb 0d                	jmp    80169d <strtol+0xa0>
	else if (base == 0)
  801690:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801694:	75 07                	jne    80169d <strtol+0xa0>
		base = 10;
  801696:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80169d:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a0:	8a 00                	mov    (%eax),%al
  8016a2:	3c 2f                	cmp    $0x2f,%al
  8016a4:	7e 19                	jle    8016bf <strtol+0xc2>
  8016a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a9:	8a 00                	mov    (%eax),%al
  8016ab:	3c 39                	cmp    $0x39,%al
  8016ad:	7f 10                	jg     8016bf <strtol+0xc2>
			dig = *s - '0';
  8016af:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b2:	8a 00                	mov    (%eax),%al
  8016b4:	0f be c0             	movsbl %al,%eax
  8016b7:	83 e8 30             	sub    $0x30,%eax
  8016ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016bd:	eb 42                	jmp    801701 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	8a 00                	mov    (%eax),%al
  8016c4:	3c 60                	cmp    $0x60,%al
  8016c6:	7e 19                	jle    8016e1 <strtol+0xe4>
  8016c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cb:	8a 00                	mov    (%eax),%al
  8016cd:	3c 7a                	cmp    $0x7a,%al
  8016cf:	7f 10                	jg     8016e1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d4:	8a 00                	mov    (%eax),%al
  8016d6:	0f be c0             	movsbl %al,%eax
  8016d9:	83 e8 57             	sub    $0x57,%eax
  8016dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016df:	eb 20                	jmp    801701 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	8a 00                	mov    (%eax),%al
  8016e6:	3c 40                	cmp    $0x40,%al
  8016e8:	7e 39                	jle    801723 <strtol+0x126>
  8016ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ed:	8a 00                	mov    (%eax),%al
  8016ef:	3c 5a                	cmp    $0x5a,%al
  8016f1:	7f 30                	jg     801723 <strtol+0x126>
			dig = *s - 'A' + 10;
  8016f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f6:	8a 00                	mov    (%eax),%al
  8016f8:	0f be c0             	movsbl %al,%eax
  8016fb:	83 e8 37             	sub    $0x37,%eax
  8016fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801701:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801704:	3b 45 10             	cmp    0x10(%ebp),%eax
  801707:	7d 19                	jge    801722 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801709:	ff 45 08             	incl   0x8(%ebp)
  80170c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80170f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801713:	89 c2                	mov    %eax,%edx
  801715:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801718:	01 d0                	add    %edx,%eax
  80171a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80171d:	e9 7b ff ff ff       	jmp    80169d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801722:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801723:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801727:	74 08                	je     801731 <strtol+0x134>
		*endptr = (char *) s;
  801729:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172c:	8b 55 08             	mov    0x8(%ebp),%edx
  80172f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801731:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801735:	74 07                	je     80173e <strtol+0x141>
  801737:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80173a:	f7 d8                	neg    %eax
  80173c:	eb 03                	jmp    801741 <strtol+0x144>
  80173e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801741:	c9                   	leave  
  801742:	c3                   	ret    

00801743 <ltostr>:

void
ltostr(long value, char *str)
{
  801743:	55                   	push   %ebp
  801744:	89 e5                	mov    %esp,%ebp
  801746:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801749:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801750:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801757:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80175b:	79 13                	jns    801770 <ltostr+0x2d>
	{
		neg = 1;
  80175d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801764:	8b 45 0c             	mov    0xc(%ebp),%eax
  801767:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80176a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80176d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801778:	99                   	cltd   
  801779:	f7 f9                	idiv   %ecx
  80177b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80177e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801781:	8d 50 01             	lea    0x1(%eax),%edx
  801784:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801787:	89 c2                	mov    %eax,%edx
  801789:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178c:	01 d0                	add    %edx,%eax
  80178e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801791:	83 c2 30             	add    $0x30,%edx
  801794:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801796:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801799:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80179e:	f7 e9                	imul   %ecx
  8017a0:	c1 fa 02             	sar    $0x2,%edx
  8017a3:	89 c8                	mov    %ecx,%eax
  8017a5:	c1 f8 1f             	sar    $0x1f,%eax
  8017a8:	29 c2                	sub    %eax,%edx
  8017aa:	89 d0                	mov    %edx,%eax
  8017ac:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017af:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017b3:	75 bb                	jne    801770 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017b5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017bf:	48                   	dec    %eax
  8017c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017c3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017c7:	74 3d                	je     801806 <ltostr+0xc3>
		start = 1 ;
  8017c9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017d0:	eb 34                	jmp    801806 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d8:	01 d0                	add    %edx,%eax
  8017da:	8a 00                	mov    (%eax),%al
  8017dc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e5:	01 c2                	add    %eax,%edx
  8017e7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ed:	01 c8                	add    %ecx,%eax
  8017ef:	8a 00                	mov    (%eax),%al
  8017f1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8017f3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f9:	01 c2                	add    %eax,%edx
  8017fb:	8a 45 eb             	mov    -0x15(%ebp),%al
  8017fe:	88 02                	mov    %al,(%edx)
		start++ ;
  801800:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801803:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801806:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801809:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80180c:	7c c4                	jl     8017d2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80180e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801811:	8b 45 0c             	mov    0xc(%ebp),%eax
  801814:	01 d0                	add    %edx,%eax
  801816:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801819:	90                   	nop
  80181a:	c9                   	leave  
  80181b:	c3                   	ret    

0080181c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80181c:	55                   	push   %ebp
  80181d:	89 e5                	mov    %esp,%ebp
  80181f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801822:	ff 75 08             	pushl  0x8(%ebp)
  801825:	e8 c4 f9 ff ff       	call   8011ee <strlen>
  80182a:	83 c4 04             	add    $0x4,%esp
  80182d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801830:	ff 75 0c             	pushl  0xc(%ebp)
  801833:	e8 b6 f9 ff ff       	call   8011ee <strlen>
  801838:	83 c4 04             	add    $0x4,%esp
  80183b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80183e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801845:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80184c:	eb 17                	jmp    801865 <strcconcat+0x49>
		final[s] = str1[s] ;
  80184e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801851:	8b 45 10             	mov    0x10(%ebp),%eax
  801854:	01 c2                	add    %eax,%edx
  801856:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801859:	8b 45 08             	mov    0x8(%ebp),%eax
  80185c:	01 c8                	add    %ecx,%eax
  80185e:	8a 00                	mov    (%eax),%al
  801860:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801862:	ff 45 fc             	incl   -0x4(%ebp)
  801865:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801868:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80186b:	7c e1                	jl     80184e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80186d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801874:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80187b:	eb 1f                	jmp    80189c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80187d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801880:	8d 50 01             	lea    0x1(%eax),%edx
  801883:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801886:	89 c2                	mov    %eax,%edx
  801888:	8b 45 10             	mov    0x10(%ebp),%eax
  80188b:	01 c2                	add    %eax,%edx
  80188d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801890:	8b 45 0c             	mov    0xc(%ebp),%eax
  801893:	01 c8                	add    %ecx,%eax
  801895:	8a 00                	mov    (%eax),%al
  801897:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801899:	ff 45 f8             	incl   -0x8(%ebp)
  80189c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80189f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018a2:	7c d9                	jl     80187d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018a4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8018aa:	01 d0                	add    %edx,%eax
  8018ac:	c6 00 00             	movb   $0x0,(%eax)
}
  8018af:	90                   	nop
  8018b0:	c9                   	leave  
  8018b1:	c3                   	ret    

008018b2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018b2:	55                   	push   %ebp
  8018b3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8018b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018be:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c1:	8b 00                	mov    (%eax),%eax
  8018c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8018cd:	01 d0                	add    %edx,%eax
  8018cf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018d5:	eb 0c                	jmp    8018e3 <strsplit+0x31>
			*string++ = 0;
  8018d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018da:	8d 50 01             	lea    0x1(%eax),%edx
  8018dd:	89 55 08             	mov    %edx,0x8(%ebp)
  8018e0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e6:	8a 00                	mov    (%eax),%al
  8018e8:	84 c0                	test   %al,%al
  8018ea:	74 18                	je     801904 <strsplit+0x52>
  8018ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ef:	8a 00                	mov    (%eax),%al
  8018f1:	0f be c0             	movsbl %al,%eax
  8018f4:	50                   	push   %eax
  8018f5:	ff 75 0c             	pushl  0xc(%ebp)
  8018f8:	e8 83 fa ff ff       	call   801380 <strchr>
  8018fd:	83 c4 08             	add    $0x8,%esp
  801900:	85 c0                	test   %eax,%eax
  801902:	75 d3                	jne    8018d7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801904:	8b 45 08             	mov    0x8(%ebp),%eax
  801907:	8a 00                	mov    (%eax),%al
  801909:	84 c0                	test   %al,%al
  80190b:	74 5a                	je     801967 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80190d:	8b 45 14             	mov    0x14(%ebp),%eax
  801910:	8b 00                	mov    (%eax),%eax
  801912:	83 f8 0f             	cmp    $0xf,%eax
  801915:	75 07                	jne    80191e <strsplit+0x6c>
		{
			return 0;
  801917:	b8 00 00 00 00       	mov    $0x0,%eax
  80191c:	eb 66                	jmp    801984 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80191e:	8b 45 14             	mov    0x14(%ebp),%eax
  801921:	8b 00                	mov    (%eax),%eax
  801923:	8d 48 01             	lea    0x1(%eax),%ecx
  801926:	8b 55 14             	mov    0x14(%ebp),%edx
  801929:	89 0a                	mov    %ecx,(%edx)
  80192b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801932:	8b 45 10             	mov    0x10(%ebp),%eax
  801935:	01 c2                	add    %eax,%edx
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80193c:	eb 03                	jmp    801941 <strsplit+0x8f>
			string++;
  80193e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801941:	8b 45 08             	mov    0x8(%ebp),%eax
  801944:	8a 00                	mov    (%eax),%al
  801946:	84 c0                	test   %al,%al
  801948:	74 8b                	je     8018d5 <strsplit+0x23>
  80194a:	8b 45 08             	mov    0x8(%ebp),%eax
  80194d:	8a 00                	mov    (%eax),%al
  80194f:	0f be c0             	movsbl %al,%eax
  801952:	50                   	push   %eax
  801953:	ff 75 0c             	pushl  0xc(%ebp)
  801956:	e8 25 fa ff ff       	call   801380 <strchr>
  80195b:	83 c4 08             	add    $0x8,%esp
  80195e:	85 c0                	test   %eax,%eax
  801960:	74 dc                	je     80193e <strsplit+0x8c>
			string++;
	}
  801962:	e9 6e ff ff ff       	jmp    8018d5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801967:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801968:	8b 45 14             	mov    0x14(%ebp),%eax
  80196b:	8b 00                	mov    (%eax),%eax
  80196d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801974:	8b 45 10             	mov    0x10(%ebp),%eax
  801977:	01 d0                	add    %edx,%eax
  801979:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80197f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801984:	c9                   	leave  
  801985:	c3                   	ret    

00801986 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801986:	55                   	push   %ebp
  801987:	89 e5                	mov    %esp,%ebp
  801989:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80198c:	8b 45 08             	mov    0x8(%ebp),%eax
  80198f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801992:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801999:	eb 4a                	jmp    8019e5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80199b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80199e:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a1:	01 c2                	add    %eax,%edx
  8019a3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a9:	01 c8                	add    %ecx,%eax
  8019ab:	8a 00                	mov    (%eax),%al
  8019ad:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b5:	01 d0                	add    %edx,%eax
  8019b7:	8a 00                	mov    (%eax),%al
  8019b9:	3c 40                	cmp    $0x40,%al
  8019bb:	7e 25                	jle    8019e2 <str2lower+0x5c>
  8019bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c3:	01 d0                	add    %edx,%eax
  8019c5:	8a 00                	mov    (%eax),%al
  8019c7:	3c 5a                	cmp    $0x5a,%al
  8019c9:	7f 17                	jg     8019e2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8019d9:	01 ca                	add    %ecx,%edx
  8019db:	8a 12                	mov    (%edx),%dl
  8019dd:	83 c2 20             	add    $0x20,%edx
  8019e0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019e2:	ff 45 fc             	incl   -0x4(%ebp)
  8019e5:	ff 75 0c             	pushl  0xc(%ebp)
  8019e8:	e8 01 f8 ff ff       	call   8011ee <strlen>
  8019ed:	83 c4 04             	add    $0x4,%esp
  8019f0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f3:	7f a6                	jg     80199b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8019f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019f8:	c9                   	leave  
  8019f9:	c3                   	ret    

008019fa <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8019fa:	55                   	push   %ebp
  8019fb:	89 e5                	mov    %esp,%ebp
  8019fd:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a00:	a1 10 40 80 00       	mov    0x804010,%eax
  801a05:	85 c0                	test   %eax,%eax
  801a07:	74 2d                	je     801a36 <uheap_init+0x3c>
	{
		buddy_init();
  801a09:	e8 38 0d 00 00       	call   802746 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a0e:	e8 e2 0b 00 00       	call   8025f5 <sys_get_uheap_strategy>
  801a13:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801a18:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801a1f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a22:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801a29:	00 00 80 
		__firstTimeFlag = 0;
  801a2c:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801a33:	00 00 00 
	}
}
  801a36:	90                   	nop
  801a37:	c9                   	leave  
  801a38:	c3                   	ret    

00801a39 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801a39:	55                   	push   %ebp
  801a3a:	89 e5                	mov    %esp,%ebp
  801a3c:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801a45:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a48:	05 00 00 00 80       	add    $0x80000000,%eax
  801a4d:	c1 e8 0c             	shr    $0xc,%eax
  801a50:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801a53:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a56:	c9                   	leave  
  801a57:	c3                   	ret    

00801a58 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801a58:	55                   	push   %ebp
  801a59:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5e:	05 00 00 08 00       	add    $0x80000,%eax
  801a63:	c1 e0 0c             	shl    $0xc,%eax
}
  801a66:	5d                   	pop    %ebp
  801a67:	c3                   	ret    

00801a68 <uremgap>:

void uremgap(uint32 curgap)
{
  801a68:	55                   	push   %ebp
  801a69:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a75:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801a7a:	74 1d                	je     801a99 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a86:	8b 55 08             	mov    0x8(%ebp),%edx
  801a89:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801a90:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801a97:	eb 0f                	jmp    801aa8 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801a99:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801aa3:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ab2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ab7:	74 1d                	je     801ad6 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ab9:	8b 45 08             	mov    0x8(%ebp),%eax
  801abc:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac3:	8b 55 08             	mov    0x8(%ebp),%edx
  801ac6:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801acd:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801ad4:	eb 0f                	jmp    801ae5 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad9:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ae0:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801aef:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
  801af6:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801afd:	00 00 00 a0 
}
  801b01:	90                   	nop
  801b02:	5d                   	pop    %ebp
  801b03:	c3                   	ret    

00801b04 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801b04:	55                   	push   %ebp
  801b05:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801b07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0a:	8b 55 08             	mov    0x8(%ebp),%edx
  801b0d:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801b14:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801b1b:	75 1a                	jne    801b37 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801b1d:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801b23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b26:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801b2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b30:	a3 08 40 80 00       	mov    %eax,0x804008
  801b35:	eb 21                	jmp    801b58 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801b37:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3a:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b41:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b44:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b51:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801b58:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b62:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b67:	74 16                	je     801b7f <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801b69:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b73:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b76:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801b7d:	eb 08                	jmp    801b87 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801b7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b82:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801b87:	90                   	nop
  801b88:	5d                   	pop    %ebp
  801b89:	c3                   	ret    

00801b8a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801b8a:	55                   	push   %ebp
  801b8b:	89 e5                	mov    %esp,%ebp
  801b8d:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801b90:	83 ec 0c             	sub    $0xc,%esp
  801b93:	68 00 10 00 00       	push   $0x1000
  801b98:	e8 6a 00 00 00       	call   801c07 <malloc>
  801b9d:	83 c4 10             	add    $0x10,%esp
  801ba0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ba3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ba7:	75 07                	jne    801bb0 <create_buddy_space+0x26>
  801ba9:	b8 00 00 00 00       	mov    $0x0,%eax
  801bae:	eb 22                	jmp    801bd2 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801bb0:	83 ec 0c             	sub    $0xc,%esp
  801bb3:	ff 75 f4             	pushl  -0xc(%ebp)
  801bb6:	e8 7e fe ff ff       	call   801a39 <ugetindex>
  801bbb:	83 c4 10             	add    $0x10,%esp
  801bbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801bc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bc4:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801bcb:	01 00 00 00 
	return va;
  801bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801bd2:	c9                   	leave  
  801bd3:	c3                   	ret    

00801bd4 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801bd4:	55                   	push   %ebp
  801bd5:	89 e5                	mov    %esp,%ebp
  801bd7:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801bda:	ff 75 08             	pushl  0x8(%ebp)
  801bdd:	e8 57 fe ff ff       	call   801a39 <ugetindex>
  801be2:	83 c4 04             	add    $0x4,%esp
  801be5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801be8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801beb:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801bf2:	00 00 00 00 
	free(va);
  801bf6:	83 ec 0c             	sub    $0xc,%esp
  801bf9:	ff 75 08             	pushl  0x8(%ebp)
  801bfc:	e8 4c 02 00 00       	call   801e4d <free>
  801c01:	83 c4 10             	add    $0x10,%esp
}
  801c04:	90                   	nop
  801c05:	c9                   	leave  
  801c06:	c3                   	ret    

00801c07 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801c07:	55                   	push   %ebp
  801c08:	89 e5                	mov    %esp,%ebp
  801c0a:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c0d:	e8 e8 fd ff ff       	call   8019fa <uheap_init>
	if (size == 0) return NULL ;
  801c12:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c16:	75 0a                	jne    801c22 <malloc+0x1b>
  801c18:	b8 00 00 00 00       	mov    $0x0,%eax
  801c1d:	e9 29 02 00 00       	jmp    801e4b <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c22:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c29:	77 13                	ja     801c3e <malloc+0x37>
  801c2b:	83 ec 0c             	sub    $0xc,%esp
  801c2e:	ff 75 08             	pushl  0x8(%ebp)
  801c31:	e8 ca 0b 00 00       	call   802800 <alloc_block>
  801c36:	83 c4 10             	add    $0x10,%esp
  801c39:	e9 0d 02 00 00       	jmp    801e4b <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c3e:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c45:	76 0a                	jbe    801c51 <malloc+0x4a>
  801c47:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4c:	e9 fa 01 00 00       	jmp    801e4b <malloc+0x244>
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
	uint32 cur, mx = UMAXXING;
  801c77:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801c7e:	a1 08 40 80 00       	mov    0x804008,%eax
  801c83:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c86:	eb 4b                	jmp    801cd3 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801c88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c92:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c95:	75 08                	jne    801c9f <malloc+0x98>
			mx = cur;
  801c97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801c9d:	eb 3d                	jmp    801cdc <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801c9f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ca6:	74 18                	je     801cc0 <malloc+0xb9>
  801ca8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cab:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801cb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cbc:	39 c2                	cmp    %eax,%edx
  801cbe:	73 06                	jae    801cc6 <malloc+0xbf>
  801cc0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801cc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc9:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801cd3:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801cda:	75 ac                	jne    801c88 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801cdc:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ce3:	0f 84 a3 00 00 00    	je     801d8c <malloc+0x185>
  801ce9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cec:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cf3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cf6:	0f 86 90 00 00 00    	jbe    801d8c <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801cfc:	83 ec 0c             	sub    $0xc,%esp
  801cff:	ff 75 f0             	pushl  -0x10(%ebp)
  801d02:	e8 51 fd ff ff       	call   801a58 <ugetaddr>
  801d07:	83 c4 10             	add    $0x10,%esp
  801d0a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d10:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d17:	2b 45 08             	sub    0x8(%ebp),%eax
  801d1a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d20:	c1 e8 0c             	shr    $0xc,%eax
  801d23:	89 c2                	mov    %eax,%edx
  801d25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d28:	01 d0                	add    %edx,%eax
  801d2a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d30:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801d37:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d3a:	83 ec 0c             	sub    $0xc,%esp
  801d3d:	ff 75 f0             	pushl  -0x10(%ebp)
  801d40:	e8 23 fd ff ff       	call   801a68 <uremgap>
  801d45:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4b:	8b 55 08             	mov    0x8(%ebp),%edx
  801d4e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801d55:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d58:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d5b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801d62:	83 ec 08             	sub    $0x8,%esp
  801d65:	ff 75 dc             	pushl  -0x24(%ebp)
  801d68:	ff 75 d8             	pushl  -0x28(%ebp)
  801d6b:	e8 94 fd ff ff       	call   801b04 <uaddgap>
  801d70:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d73:	83 ec 08             	sub    $0x8,%esp
  801d76:	ff 75 08             	pushl  0x8(%ebp)
  801d79:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d7c:	e8 a9 09 00 00       	call   80272a <sys_allocate_user_mem>
  801d81:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801d84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d87:	e9 bf 00 00 00       	jmp    801e4b <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801d8c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d93:	74 51                	je     801de6 <malloc+0x1df>
  801d95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d98:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d9f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801da2:	75 42                	jne    801de6 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801da4:	83 ec 0c             	sub    $0xc,%esp
  801da7:	ff 75 f0             	pushl  -0x10(%ebp)
  801daa:	e8 a9 fc ff ff       	call   801a58 <ugetaddr>
  801daf:	83 c4 10             	add    $0x10,%esp
  801db2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801db5:	83 ec 0c             	sub    $0xc,%esp
  801db8:	ff 75 f0             	pushl  -0x10(%ebp)
  801dbb:	e8 a8 fc ff ff       	call   801a68 <uremgap>
  801dc0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801dc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dc6:	8b 55 08             	mov    0x8(%ebp),%edx
  801dc9:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801dd0:	83 ec 08             	sub    $0x8,%esp
  801dd3:	ff 75 08             	pushl  0x8(%ebp)
  801dd6:	ff 75 d4             	pushl  -0x2c(%ebp)
  801dd9:	e8 4c 09 00 00       	call   80272a <sys_allocate_user_mem>
  801dde:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801de1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801de4:	eb 65                	jmp    801e4b <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801de6:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801deb:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801df0:	29 c2                	sub    %eax,%edx
  801df2:	89 d0                	mov    %edx,%eax
  801df4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801df7:	73 07                	jae    801e00 <malloc+0x1f9>
  801df9:	b8 00 00 00 00       	mov    $0x0,%eax
  801dfe:	eb 4b                	jmp    801e4b <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801e00:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e05:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801e08:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e0b:	83 ec 0c             	sub    $0xc,%esp
  801e0e:	50                   	push   %eax
  801e0f:	e8 25 fc ff ff       	call   801a39 <ugetindex>
  801e14:	83 c4 10             	add    $0x10,%esp
  801e17:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e1a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e1d:	8b 55 08             	mov    0x8(%ebp),%edx
  801e20:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801e27:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e30:	01 d0                	add    %edx,%eax
  801e32:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801e37:	83 ec 08             	sub    $0x8,%esp
  801e3a:	ff 75 08             	pushl  0x8(%ebp)
  801e3d:	ff 75 d0             	pushl  -0x30(%ebp)
  801e40:	e8 e5 08 00 00       	call   80272a <sys_allocate_user_mem>
  801e45:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e48:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e4b:	c9                   	leave  
  801e4c:	c3                   	ret    

00801e4d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e4d:	55                   	push   %ebp
  801e4e:	89 e5                	mov    %esp,%ebp
  801e50:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e53:	8b 45 08             	mov    0x8(%ebp),%eax
  801e56:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e5c:	85 c0                	test   %eax,%eax
  801e5e:	0f 89 fd 01 00 00    	jns    802061 <free+0x214>
  801e64:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e69:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e6c:	0f 83 ef 01 00 00    	jae    802061 <free+0x214>
  801e72:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e76:	0f 84 e5 01 00 00    	je     802061 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801e7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e7f:	50                   	push   %eax
  801e80:	e8 b4 fb ff ff       	call   801a39 <ugetindex>
  801e85:	83 c4 04             	add    $0x4,%esp
  801e88:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801e8b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e8e:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801e95:	85 c0                	test   %eax,%eax
  801e97:	74 13                	je     801eac <free+0x5f>
		free_block(virtual_address);
  801e99:	83 ec 0c             	sub    $0xc,%esp
  801e9c:	ff 75 08             	pushl  0x8(%ebp)
  801e9f:	e8 12 0e 00 00       	call   802cb6 <free_block>
  801ea4:	83 c4 10             	add    $0x10,%esp
		return;
  801ea7:	e9 b9 01 00 00       	jmp    802065 <free+0x218>
	}
	uint32 size = usz[index];
  801eac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eaf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801eb6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801eb9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ebf:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ec6:	a1 08 40 80 00       	mov    0x804008,%eax
  801ecb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ece:	eb 1b                	jmp    801eeb <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ed0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ed6:	73 1e                	jae    801ef6 <free+0xa9>
  801ed8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ede:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee1:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ee8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eeb:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ef2:	75 dc                	jne    801ed0 <free+0x83>
  801ef4:	eb 01                	jmp    801ef7 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ef6:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ef7:	83 ec 08             	sub    $0x8,%esp
  801efa:	ff 75 e0             	pushl  -0x20(%ebp)
  801efd:	ff 75 f0             	pushl  -0x10(%ebp)
  801f00:	e8 ff fb ff ff       	call   801b04 <uaddgap>
  801f05:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801f08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f0b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f12:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f15:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f18:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f1f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f22:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f29:	74 55                	je     801f80 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f2b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f35:	c1 e8 0c             	shr    $0xc,%eax
  801f38:	89 c2                	mov    %eax,%edx
  801f3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3d:	01 d0                	add    %edx,%eax
  801f3f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f42:	75 3c                	jne    801f80 <free+0x133>
			usz[cur] += usz[nxt];
  801f44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f47:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801f4e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f51:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f58:	01 c2                	add    %eax,%edx
  801f5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f5d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801f64:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f67:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f6e:	00 00 00 00 
			uremgap(nxt);
  801f72:	83 ec 0c             	sub    $0xc,%esp
  801f75:	ff 75 dc             	pushl  -0x24(%ebp)
  801f78:	e8 eb fa ff ff       	call   801a68 <uremgap>
  801f7d:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801f80:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801f87:	74 5b                	je     801fe4 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801f89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f8c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f93:	c1 e8 0c             	shr    $0xc,%eax
  801f96:	89 c2                	mov    %eax,%edx
  801f98:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f9b:	01 d0                	add    %edx,%eax
  801f9d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fa0:	75 42                	jne    801fe4 <free+0x197>
			usz[prv] += usz[cur];
  801fa2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fa5:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801fac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801faf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fb6:	01 c2                	add    %eax,%edx
  801fb8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fbb:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801fc2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fc5:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801fcc:	00 00 00 00 
			uremgap(cur);
  801fd0:	83 ec 0c             	sub    $0xc,%esp
  801fd3:	ff 75 e0             	pushl  -0x20(%ebp)
  801fd6:	e8 8d fa ff ff       	call   801a68 <uremgap>
  801fdb:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801fde:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fe1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801fe4:	83 ec 08             	sub    $0x8,%esp
  801fe7:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fea:	ff 75 ec             	pushl  -0x14(%ebp)
  801fed:	e8 1c 07 00 00       	call   80270e <sys_free_user_mem>
  801ff2:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ff5:	eb 5c                	jmp    802053 <free+0x206>
		uint32 tmp = ULastGap;
  801ff7:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ffc:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801fff:	83 ec 0c             	sub    $0xc,%esp
  802002:	ff 75 d4             	pushl  -0x2c(%ebp)
  802005:	e8 4e fa ff ff       	call   801a58 <ugetaddr>
  80200a:	83 c4 10             	add    $0x10,%esp
  80200d:	89 c2                	mov    %eax,%edx
  80200f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802012:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802019:	01 c2                	add    %eax,%edx
  80201b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802020:	39 c2                	cmp    %eax,%edx
  802022:	75 40                	jne    802064 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802024:	83 ec 0c             	sub    $0xc,%esp
  802027:	ff 75 d4             	pushl  -0x2c(%ebp)
  80202a:	e8 29 fa ff ff       	call   801a58 <ugetaddr>
  80202f:	83 c4 10             	add    $0x10,%esp
  802032:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  802037:	83 ec 0c             	sub    $0xc,%esp
  80203a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80203d:	e8 26 fa ff ff       	call   801a68 <uremgap>
  802042:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802045:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802048:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80204f:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802053:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802058:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80205d:	75 98                	jne    801ff7 <free+0x1aa>
  80205f:	eb 04                	jmp    802065 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802061:	90                   	nop
  802062:	eb 01                	jmp    802065 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802064:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802065:	c9                   	leave  
  802066:	c3                   	ret    

00802067 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802067:	55                   	push   %ebp
  802068:	89 e5                	mov    %esp,%ebp
  80206a:	83 ec 38             	sub    $0x38,%esp
  80206d:	8b 45 10             	mov    0x10(%ebp),%eax
  802070:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802073:	e8 82 f9 ff ff       	call   8019fa <uheap_init>
	if (size == 0) return NULL ;
  802078:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80207c:	75 0a                	jne    802088 <smalloc+0x21>
  80207e:	b8 00 00 00 00       	mov    $0x0,%eax
  802083:	e9 87 00 00 00       	jmp    80210f <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802088:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80208f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802092:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802095:	01 d0                	add    %edx,%eax
  802097:	48                   	dec    %eax
  802098:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80209b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80209e:	ba 00 00 00 00       	mov    $0x0,%edx
  8020a3:	f7 75 f4             	divl   -0xc(%ebp)
  8020a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a9:	29 d0                	sub    %edx,%eax
  8020ab:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020ae:	83 ec 0c             	sub    $0xc,%esp
  8020b1:	ff 75 ec             	pushl  -0x14(%ebp)
  8020b4:	e8 4e fb ff ff       	call   801c07 <malloc>
  8020b9:	83 c4 10             	add    $0x10,%esp
  8020bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020bf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020c3:	75 07                	jne    8020cc <smalloc+0x65>
  8020c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8020ca:	eb 43                	jmp    80210f <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020cc:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020d0:	ff 75 e8             	pushl  -0x18(%ebp)
  8020d3:	50                   	push   %eax
  8020d4:	ff 75 0c             	pushl  0xc(%ebp)
  8020d7:	ff 75 08             	pushl  0x8(%ebp)
  8020da:	e8 eb 02 00 00       	call   8023ca <sys_create_shared_object>
  8020df:	83 c4 10             	add    $0x10,%esp
  8020e2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8020e5:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8020e9:	74 0c                	je     8020f7 <smalloc+0x90>
  8020eb:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8020ef:	74 06                	je     8020f7 <smalloc+0x90>
  8020f1:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8020f5:	75 15                	jne    80210c <smalloc+0xa5>
		free(va);
  8020f7:	83 ec 0c             	sub    $0xc,%esp
  8020fa:	ff 75 e8             	pushl  -0x18(%ebp)
  8020fd:	e8 4b fd ff ff       	call   801e4d <free>
  802102:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802105:	b8 00 00 00 00       	mov    $0x0,%eax
  80210a:	eb 03                	jmp    80210f <smalloc+0xa8>
	}
	return va;
  80210c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80210f:	c9                   	leave  
  802110:	c3                   	ret    

00802111 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802111:	55                   	push   %ebp
  802112:	89 e5                	mov    %esp,%ebp
  802114:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802117:	e8 de f8 ff ff       	call   8019fa <uheap_init>
	//==============================================================
	int size = 0;
  80211c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802123:	8b 45 08             	mov    0x8(%ebp),%eax
  802126:	83 ec 04             	sub    $0x4,%esp
  802129:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80212c:	52                   	push   %edx
  80212d:	ff 75 0c             	pushl  0xc(%ebp)
  802130:	50                   	push   %eax
  802131:	e8 be 02 00 00       	call   8023f4 <sys_get_share_info>
  802136:	83 c4 10             	add    $0x10,%esp
  802139:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80213c:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802140:	75 07                	jne    802149 <sget+0x38>
  802142:	b8 00 00 00 00       	mov    $0x0,%eax
  802147:	eb 6b                	jmp    8021b4 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802149:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802150:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802153:	89 c2                	mov    %eax,%edx
  802155:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802158:	01 d0                	add    %edx,%eax
  80215a:	48                   	dec    %eax
  80215b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80215e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802161:	ba 00 00 00 00       	mov    $0x0,%edx
  802166:	f7 75 f0             	divl   -0x10(%ebp)
  802169:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80216c:	29 d0                	sub    %edx,%eax
  80216e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802171:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802174:	83 ec 0c             	sub    $0xc,%esp
  802177:	50                   	push   %eax
  802178:	e8 8a fa ff ff       	call   801c07 <malloc>
  80217d:	83 c4 10             	add    $0x10,%esp
  802180:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802183:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802187:	75 07                	jne    802190 <sget+0x7f>
  802189:	b8 00 00 00 00       	mov    $0x0,%eax
  80218e:	eb 24                	jmp    8021b4 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802190:	83 ec 08             	sub    $0x8,%esp
  802193:	ff 75 e8             	pushl  -0x18(%ebp)
  802196:	ff 75 f4             	pushl  -0xc(%ebp)
  802199:	e8 74 02 00 00       	call   802412 <sys_get_shared_object>
  80219e:	83 c4 10             	add    $0x10,%esp
  8021a1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8021a4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021a8:	75 05                	jne    8021af <sget+0x9e>
  8021aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021ad:	eb 05                	jmp    8021b4 <sget+0xa3>
	else return NULL;
  8021af:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021b4:	c9                   	leave  
  8021b5:	c3                   	ret    

008021b6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8021b6:	55                   	push   %ebp
  8021b7:	89 e5                	mov    %esp,%ebp
  8021b9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8021bc:	83 ec 04             	sub    $0x4,%esp
  8021bf:	68 28 3a 80 00       	push   $0x803a28
  8021c4:	68 10 01 00 00       	push   $0x110
  8021c9:	68 4c 3a 80 00       	push   $0x803a4c
  8021ce:	e8 74 e6 ff ff       	call   800847 <_panic>

008021d3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021d3:	55                   	push   %ebp
  8021d4:	89 e5                	mov    %esp,%ebp
  8021d6:	57                   	push   %edi
  8021d7:	56                   	push   %esi
  8021d8:	53                   	push   %ebx
  8021d9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021e5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021e8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021eb:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8021ee:	cd 30                	int    $0x30
  8021f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8021f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8021f6:	83 c4 10             	add    $0x10,%esp
  8021f9:	5b                   	pop    %ebx
  8021fa:	5e                   	pop    %esi
  8021fb:	5f                   	pop    %edi
  8021fc:	5d                   	pop    %ebp
  8021fd:	c3                   	ret    

008021fe <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8021fe:	55                   	push   %ebp
  8021ff:	89 e5                	mov    %esp,%ebp
  802201:	83 ec 04             	sub    $0x4,%esp
  802204:	8b 45 10             	mov    0x10(%ebp),%eax
  802207:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80220a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80220d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802211:	8b 45 08             	mov    0x8(%ebp),%eax
  802214:	6a 00                	push   $0x0
  802216:	51                   	push   %ecx
  802217:	52                   	push   %edx
  802218:	ff 75 0c             	pushl  0xc(%ebp)
  80221b:	50                   	push   %eax
  80221c:	6a 00                	push   $0x0
  80221e:	e8 b0 ff ff ff       	call   8021d3 <syscall>
  802223:	83 c4 18             	add    $0x18,%esp
}
  802226:	90                   	nop
  802227:	c9                   	leave  
  802228:	c3                   	ret    

00802229 <sys_cgetc>:

int
sys_cgetc(void)
{
  802229:	55                   	push   %ebp
  80222a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	6a 00                	push   $0x0
  802236:	6a 02                	push   $0x2
  802238:	e8 96 ff ff ff       	call   8021d3 <syscall>
  80223d:	83 c4 18             	add    $0x18,%esp
}
  802240:	c9                   	leave  
  802241:	c3                   	ret    

00802242 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802242:	55                   	push   %ebp
  802243:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802245:	6a 00                	push   $0x0
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 03                	push   $0x3
  802251:	e8 7d ff ff ff       	call   8021d3 <syscall>
  802256:	83 c4 18             	add    $0x18,%esp
}
  802259:	90                   	nop
  80225a:	c9                   	leave  
  80225b:	c3                   	ret    

0080225c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80225c:	55                   	push   %ebp
  80225d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80225f:	6a 00                	push   $0x0
  802261:	6a 00                	push   $0x0
  802263:	6a 00                	push   $0x0
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 04                	push   $0x4
  80226b:	e8 63 ff ff ff       	call   8021d3 <syscall>
  802270:	83 c4 18             	add    $0x18,%esp
}
  802273:	90                   	nop
  802274:	c9                   	leave  
  802275:	c3                   	ret    

00802276 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802276:	55                   	push   %ebp
  802277:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802279:	8b 55 0c             	mov    0xc(%ebp),%edx
  80227c:	8b 45 08             	mov    0x8(%ebp),%eax
  80227f:	6a 00                	push   $0x0
  802281:	6a 00                	push   $0x0
  802283:	6a 00                	push   $0x0
  802285:	52                   	push   %edx
  802286:	50                   	push   %eax
  802287:	6a 08                	push   $0x8
  802289:	e8 45 ff ff ff       	call   8021d3 <syscall>
  80228e:	83 c4 18             	add    $0x18,%esp
}
  802291:	c9                   	leave  
  802292:	c3                   	ret    

00802293 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802293:	55                   	push   %ebp
  802294:	89 e5                	mov    %esp,%ebp
  802296:	56                   	push   %esi
  802297:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802298:	8b 75 18             	mov    0x18(%ebp),%esi
  80229b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80229e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a7:	56                   	push   %esi
  8022a8:	53                   	push   %ebx
  8022a9:	51                   	push   %ecx
  8022aa:	52                   	push   %edx
  8022ab:	50                   	push   %eax
  8022ac:	6a 09                	push   $0x9
  8022ae:	e8 20 ff ff ff       	call   8021d3 <syscall>
  8022b3:	83 c4 18             	add    $0x18,%esp
}
  8022b6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022b9:	5b                   	pop    %ebx
  8022ba:	5e                   	pop    %esi
  8022bb:	5d                   	pop    %ebp
  8022bc:	c3                   	ret    

008022bd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022bd:	55                   	push   %ebp
  8022be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022c0:	6a 00                	push   $0x0
  8022c2:	6a 00                	push   $0x0
  8022c4:	6a 00                	push   $0x0
  8022c6:	6a 00                	push   $0x0
  8022c8:	ff 75 08             	pushl  0x8(%ebp)
  8022cb:	6a 0a                	push   $0xa
  8022cd:	e8 01 ff ff ff       	call   8021d3 <syscall>
  8022d2:	83 c4 18             	add    $0x18,%esp
}
  8022d5:	c9                   	leave  
  8022d6:	c3                   	ret    

008022d7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022d7:	55                   	push   %ebp
  8022d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 00                	push   $0x0
  8022e0:	ff 75 0c             	pushl  0xc(%ebp)
  8022e3:	ff 75 08             	pushl  0x8(%ebp)
  8022e6:	6a 0b                	push   $0xb
  8022e8:	e8 e6 fe ff ff       	call   8021d3 <syscall>
  8022ed:	83 c4 18             	add    $0x18,%esp
}
  8022f0:	c9                   	leave  
  8022f1:	c3                   	ret    

008022f2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8022f2:	55                   	push   %ebp
  8022f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 00                	push   $0x0
  8022f9:	6a 00                	push   $0x0
  8022fb:	6a 00                	push   $0x0
  8022fd:	6a 00                	push   $0x0
  8022ff:	6a 0c                	push   $0xc
  802301:	e8 cd fe ff ff       	call   8021d3 <syscall>
  802306:	83 c4 18             	add    $0x18,%esp
}
  802309:	c9                   	leave  
  80230a:	c3                   	ret    

0080230b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80230b:	55                   	push   %ebp
  80230c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80230e:	6a 00                	push   $0x0
  802310:	6a 00                	push   $0x0
  802312:	6a 00                	push   $0x0
  802314:	6a 00                	push   $0x0
  802316:	6a 00                	push   $0x0
  802318:	6a 0d                	push   $0xd
  80231a:	e8 b4 fe ff ff       	call   8021d3 <syscall>
  80231f:	83 c4 18             	add    $0x18,%esp
}
  802322:	c9                   	leave  
  802323:	c3                   	ret    

00802324 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802324:	55                   	push   %ebp
  802325:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	6a 00                	push   $0x0
  80232f:	6a 00                	push   $0x0
  802331:	6a 0e                	push   $0xe
  802333:	e8 9b fe ff ff       	call   8021d3 <syscall>
  802338:	83 c4 18             	add    $0x18,%esp
}
  80233b:	c9                   	leave  
  80233c:	c3                   	ret    

0080233d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80233d:	55                   	push   %ebp
  80233e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802340:	6a 00                	push   $0x0
  802342:	6a 00                	push   $0x0
  802344:	6a 00                	push   $0x0
  802346:	6a 00                	push   $0x0
  802348:	6a 00                	push   $0x0
  80234a:	6a 0f                	push   $0xf
  80234c:	e8 82 fe ff ff       	call   8021d3 <syscall>
  802351:	83 c4 18             	add    $0x18,%esp
}
  802354:	c9                   	leave  
  802355:	c3                   	ret    

00802356 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802356:	55                   	push   %ebp
  802357:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802359:	6a 00                	push   $0x0
  80235b:	6a 00                	push   $0x0
  80235d:	6a 00                	push   $0x0
  80235f:	6a 00                	push   $0x0
  802361:	ff 75 08             	pushl  0x8(%ebp)
  802364:	6a 10                	push   $0x10
  802366:	e8 68 fe ff ff       	call   8021d3 <syscall>
  80236b:	83 c4 18             	add    $0x18,%esp
}
  80236e:	c9                   	leave  
  80236f:	c3                   	ret    

00802370 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802370:	55                   	push   %ebp
  802371:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802373:	6a 00                	push   $0x0
  802375:	6a 00                	push   $0x0
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	6a 00                	push   $0x0
  80237d:	6a 11                	push   $0x11
  80237f:	e8 4f fe ff ff       	call   8021d3 <syscall>
  802384:	83 c4 18             	add    $0x18,%esp
}
  802387:	90                   	nop
  802388:	c9                   	leave  
  802389:	c3                   	ret    

0080238a <sys_cputc>:

void
sys_cputc(const char c)
{
  80238a:	55                   	push   %ebp
  80238b:	89 e5                	mov    %esp,%ebp
  80238d:	83 ec 04             	sub    $0x4,%esp
  802390:	8b 45 08             	mov    0x8(%ebp),%eax
  802393:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802396:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	50                   	push   %eax
  8023a3:	6a 01                	push   $0x1
  8023a5:	e8 29 fe ff ff       	call   8021d3 <syscall>
  8023aa:	83 c4 18             	add    $0x18,%esp
}
  8023ad:	90                   	nop
  8023ae:	c9                   	leave  
  8023af:	c3                   	ret    

008023b0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023b0:	55                   	push   %ebp
  8023b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023b3:	6a 00                	push   $0x0
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 14                	push   $0x14
  8023bf:	e8 0f fe ff ff       	call   8021d3 <syscall>
  8023c4:	83 c4 18             	add    $0x18,%esp
}
  8023c7:	90                   	nop
  8023c8:	c9                   	leave  
  8023c9:	c3                   	ret    

008023ca <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023ca:	55                   	push   %ebp
  8023cb:	89 e5                	mov    %esp,%ebp
  8023cd:	83 ec 04             	sub    $0x4,%esp
  8023d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8023d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023d6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023d9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e0:	6a 00                	push   $0x0
  8023e2:	51                   	push   %ecx
  8023e3:	52                   	push   %edx
  8023e4:	ff 75 0c             	pushl  0xc(%ebp)
  8023e7:	50                   	push   %eax
  8023e8:	6a 15                	push   $0x15
  8023ea:	e8 e4 fd ff ff       	call   8021d3 <syscall>
  8023ef:	83 c4 18             	add    $0x18,%esp
}
  8023f2:	c9                   	leave  
  8023f3:	c3                   	ret    

008023f4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8023f4:	55                   	push   %ebp
  8023f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8023f7:	8b 55 10             	mov    0x10(%ebp),%edx
  8023fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023fd:	6a 00                	push   $0x0
  8023ff:	6a 00                	push   $0x0
  802401:	52                   	push   %edx
  802402:	50                   	push   %eax
  802403:	ff 75 08             	pushl  0x8(%ebp)
  802406:	6a 16                	push   $0x16
  802408:	e8 c6 fd ff ff       	call   8021d3 <syscall>
  80240d:	83 c4 18             	add    $0x18,%esp
}
  802410:	c9                   	leave  
  802411:	c3                   	ret    

00802412 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802412:	55                   	push   %ebp
  802413:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802415:	8b 55 0c             	mov    0xc(%ebp),%edx
  802418:	8b 45 08             	mov    0x8(%ebp),%eax
  80241b:	6a 00                	push   $0x0
  80241d:	6a 00                	push   $0x0
  80241f:	6a 00                	push   $0x0
  802421:	52                   	push   %edx
  802422:	50                   	push   %eax
  802423:	6a 17                	push   $0x17
  802425:	e8 a9 fd ff ff       	call   8021d3 <syscall>
  80242a:	83 c4 18             	add    $0x18,%esp
}
  80242d:	c9                   	leave  
  80242e:	c3                   	ret    

0080242f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80242f:	55                   	push   %ebp
  802430:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802432:	8b 55 0c             	mov    0xc(%ebp),%edx
  802435:	8b 45 08             	mov    0x8(%ebp),%eax
  802438:	6a 00                	push   $0x0
  80243a:	6a 00                	push   $0x0
  80243c:	6a 00                	push   $0x0
  80243e:	52                   	push   %edx
  80243f:	50                   	push   %eax
  802440:	6a 18                	push   $0x18
  802442:	e8 8c fd ff ff       	call   8021d3 <syscall>
  802447:	83 c4 18             	add    $0x18,%esp
}
  80244a:	c9                   	leave  
  80244b:	c3                   	ret    

0080244c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80244c:	55                   	push   %ebp
  80244d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80244f:	8b 45 08             	mov    0x8(%ebp),%eax
  802452:	6a 00                	push   $0x0
  802454:	ff 75 14             	pushl  0x14(%ebp)
  802457:	ff 75 10             	pushl  0x10(%ebp)
  80245a:	ff 75 0c             	pushl  0xc(%ebp)
  80245d:	50                   	push   %eax
  80245e:	6a 19                	push   $0x19
  802460:	e8 6e fd ff ff       	call   8021d3 <syscall>
  802465:	83 c4 18             	add    $0x18,%esp
}
  802468:	c9                   	leave  
  802469:	c3                   	ret    

0080246a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80246a:	55                   	push   %ebp
  80246b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80246d:	8b 45 08             	mov    0x8(%ebp),%eax
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	50                   	push   %eax
  802479:	6a 1a                	push   $0x1a
  80247b:	e8 53 fd ff ff       	call   8021d3 <syscall>
  802480:	83 c4 18             	add    $0x18,%esp
}
  802483:	90                   	nop
  802484:	c9                   	leave  
  802485:	c3                   	ret    

00802486 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802486:	55                   	push   %ebp
  802487:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802489:	8b 45 08             	mov    0x8(%ebp),%eax
  80248c:	6a 00                	push   $0x0
  80248e:	6a 00                	push   $0x0
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	50                   	push   %eax
  802495:	6a 1b                	push   $0x1b
  802497:	e8 37 fd ff ff       	call   8021d3 <syscall>
  80249c:	83 c4 18             	add    $0x18,%esp
}
  80249f:	c9                   	leave  
  8024a0:	c3                   	ret    

008024a1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024a1:	55                   	push   %ebp
  8024a2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 00                	push   $0x0
  8024a8:	6a 00                	push   $0x0
  8024aa:	6a 00                	push   $0x0
  8024ac:	6a 00                	push   $0x0
  8024ae:	6a 05                	push   $0x5
  8024b0:	e8 1e fd ff ff       	call   8021d3 <syscall>
  8024b5:	83 c4 18             	add    $0x18,%esp
}
  8024b8:	c9                   	leave  
  8024b9:	c3                   	ret    

008024ba <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024ba:	55                   	push   %ebp
  8024bb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 06                	push   $0x6
  8024c9:	e8 05 fd ff ff       	call   8021d3 <syscall>
  8024ce:	83 c4 18             	add    $0x18,%esp
}
  8024d1:	c9                   	leave  
  8024d2:	c3                   	ret    

008024d3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024d3:	55                   	push   %ebp
  8024d4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024d6:	6a 00                	push   $0x0
  8024d8:	6a 00                	push   $0x0
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 07                	push   $0x7
  8024e2:	e8 ec fc ff ff       	call   8021d3 <syscall>
  8024e7:	83 c4 18             	add    $0x18,%esp
}
  8024ea:	c9                   	leave  
  8024eb:	c3                   	ret    

008024ec <sys_exit_env>:


void sys_exit_env(void)
{
  8024ec:	55                   	push   %ebp
  8024ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8024ef:	6a 00                	push   $0x0
  8024f1:	6a 00                	push   $0x0
  8024f3:	6a 00                	push   $0x0
  8024f5:	6a 00                	push   $0x0
  8024f7:	6a 00                	push   $0x0
  8024f9:	6a 1c                	push   $0x1c
  8024fb:	e8 d3 fc ff ff       	call   8021d3 <syscall>
  802500:	83 c4 18             	add    $0x18,%esp
}
  802503:	90                   	nop
  802504:	c9                   	leave  
  802505:	c3                   	ret    

00802506 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802506:	55                   	push   %ebp
  802507:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802509:	6a 00                	push   $0x0
  80250b:	6a 00                	push   $0x0
  80250d:	ff 75 10             	pushl  0x10(%ebp)
  802510:	ff 75 0c             	pushl  0xc(%ebp)
  802513:	ff 75 08             	pushl  0x8(%ebp)
  802516:	6a 13                	push   $0x13
  802518:	e8 b6 fc ff ff       	call   8021d3 <syscall>
  80251d:	83 c4 18             	add    $0x18,%esp
	return ;
  802520:	90                   	nop
}
  802521:	c9                   	leave  
  802522:	c3                   	ret    

00802523 <sys_rcr2>:
uint32 sys_rcr2()
{
  802523:	55                   	push   %ebp
  802524:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 1e                	push   $0x1e
  802532:	e8 9c fc ff ff       	call   8021d3 <syscall>
  802537:	83 c4 18             	add    $0x18,%esp
}
  80253a:	c9                   	leave  
  80253b:	c3                   	ret    

0080253c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80253c:	55                   	push   %ebp
  80253d:	89 e5                	mov    %esp,%ebp
  80253f:	83 ec 04             	sub    $0x4,%esp
  802542:	8b 45 08             	mov    0x8(%ebp),%eax
  802545:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802548:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80254c:	6a 00                	push   $0x0
  80254e:	6a 00                	push   $0x0
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	50                   	push   %eax
  802555:	6a 1f                	push   $0x1f
  802557:	e8 77 fc ff ff       	call   8021d3 <syscall>
  80255c:	83 c4 18             	add    $0x18,%esp
	return ;
  80255f:	90                   	nop
}
  802560:	c9                   	leave  
  802561:	c3                   	ret    

00802562 <rsttst>:
void rsttst()
{
  802562:	55                   	push   %ebp
  802563:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802565:	6a 00                	push   $0x0
  802567:	6a 00                	push   $0x0
  802569:	6a 00                	push   $0x0
  80256b:	6a 00                	push   $0x0
  80256d:	6a 00                	push   $0x0
  80256f:	6a 21                	push   $0x21
  802571:	e8 5d fc ff ff       	call   8021d3 <syscall>
  802576:	83 c4 18             	add    $0x18,%esp
	return ;
  802579:	90                   	nop
}
  80257a:	c9                   	leave  
  80257b:	c3                   	ret    

0080257c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80257c:	55                   	push   %ebp
  80257d:	89 e5                	mov    %esp,%ebp
  80257f:	83 ec 04             	sub    $0x4,%esp
  802582:	8b 45 14             	mov    0x14(%ebp),%eax
  802585:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802588:	8b 55 18             	mov    0x18(%ebp),%edx
  80258b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80258f:	52                   	push   %edx
  802590:	50                   	push   %eax
  802591:	ff 75 10             	pushl  0x10(%ebp)
  802594:	ff 75 0c             	pushl  0xc(%ebp)
  802597:	ff 75 08             	pushl  0x8(%ebp)
  80259a:	6a 20                	push   $0x20
  80259c:	e8 32 fc ff ff       	call   8021d3 <syscall>
  8025a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a4:	90                   	nop
}
  8025a5:	c9                   	leave  
  8025a6:	c3                   	ret    

008025a7 <chktst>:
void chktst(uint32 n)
{
  8025a7:	55                   	push   %ebp
  8025a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 00                	push   $0x0
  8025b0:	6a 00                	push   $0x0
  8025b2:	ff 75 08             	pushl  0x8(%ebp)
  8025b5:	6a 22                	push   $0x22
  8025b7:	e8 17 fc ff ff       	call   8021d3 <syscall>
  8025bc:	83 c4 18             	add    $0x18,%esp
	return ;
  8025bf:	90                   	nop
}
  8025c0:	c9                   	leave  
  8025c1:	c3                   	ret    

008025c2 <inctst>:

void inctst()
{
  8025c2:	55                   	push   %ebp
  8025c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025c5:	6a 00                	push   $0x0
  8025c7:	6a 00                	push   $0x0
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 23                	push   $0x23
  8025d1:	e8 fd fb ff ff       	call   8021d3 <syscall>
  8025d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8025d9:	90                   	nop
}
  8025da:	c9                   	leave  
  8025db:	c3                   	ret    

008025dc <gettst>:
uint32 gettst()
{
  8025dc:	55                   	push   %ebp
  8025dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 00                	push   $0x0
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	6a 24                	push   $0x24
  8025eb:	e8 e3 fb ff ff       	call   8021d3 <syscall>
  8025f0:	83 c4 18             	add    $0x18,%esp
}
  8025f3:	c9                   	leave  
  8025f4:	c3                   	ret    

008025f5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8025f5:	55                   	push   %ebp
  8025f6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 00                	push   $0x0
  802600:	6a 00                	push   $0x0
  802602:	6a 25                	push   $0x25
  802604:	e8 ca fb ff ff       	call   8021d3 <syscall>
  802609:	83 c4 18             	add    $0x18,%esp
  80260c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802611:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802616:	c9                   	leave  
  802617:	c3                   	ret    

00802618 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802618:	55                   	push   %ebp
  802619:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80261b:	8b 45 08             	mov    0x8(%ebp),%eax
  80261e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 00                	push   $0x0
  80262b:	ff 75 08             	pushl  0x8(%ebp)
  80262e:	6a 26                	push   $0x26
  802630:	e8 9e fb ff ff       	call   8021d3 <syscall>
  802635:	83 c4 18             	add    $0x18,%esp
	return ;
  802638:	90                   	nop
}
  802639:	c9                   	leave  
  80263a:	c3                   	ret    

0080263b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80263b:	55                   	push   %ebp
  80263c:	89 e5                	mov    %esp,%ebp
  80263e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80263f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802642:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802645:	8b 55 0c             	mov    0xc(%ebp),%edx
  802648:	8b 45 08             	mov    0x8(%ebp),%eax
  80264b:	6a 00                	push   $0x0
  80264d:	53                   	push   %ebx
  80264e:	51                   	push   %ecx
  80264f:	52                   	push   %edx
  802650:	50                   	push   %eax
  802651:	6a 27                	push   $0x27
  802653:	e8 7b fb ff ff       	call   8021d3 <syscall>
  802658:	83 c4 18             	add    $0x18,%esp
}
  80265b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80265e:	c9                   	leave  
  80265f:	c3                   	ret    

00802660 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802660:	55                   	push   %ebp
  802661:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802663:	8b 55 0c             	mov    0xc(%ebp),%edx
  802666:	8b 45 08             	mov    0x8(%ebp),%eax
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	52                   	push   %edx
  802670:	50                   	push   %eax
  802671:	6a 28                	push   $0x28
  802673:	e8 5b fb ff ff       	call   8021d3 <syscall>
  802678:	83 c4 18             	add    $0x18,%esp
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802680:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802683:	8b 55 0c             	mov    0xc(%ebp),%edx
  802686:	8b 45 08             	mov    0x8(%ebp),%eax
  802689:	6a 00                	push   $0x0
  80268b:	51                   	push   %ecx
  80268c:	ff 75 10             	pushl  0x10(%ebp)
  80268f:	52                   	push   %edx
  802690:	50                   	push   %eax
  802691:	6a 29                	push   $0x29
  802693:	e8 3b fb ff ff       	call   8021d3 <syscall>
  802698:	83 c4 18             	add    $0x18,%esp
}
  80269b:	c9                   	leave  
  80269c:	c3                   	ret    

0080269d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80269d:	55                   	push   %ebp
  80269e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026a0:	6a 00                	push   $0x0
  8026a2:	6a 00                	push   $0x0
  8026a4:	ff 75 10             	pushl  0x10(%ebp)
  8026a7:	ff 75 0c             	pushl  0xc(%ebp)
  8026aa:	ff 75 08             	pushl  0x8(%ebp)
  8026ad:	6a 12                	push   $0x12
  8026af:	e8 1f fb ff ff       	call   8021d3 <syscall>
  8026b4:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b7:	90                   	nop
}
  8026b8:	c9                   	leave  
  8026b9:	c3                   	ret    

008026ba <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026ba:	55                   	push   %ebp
  8026bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c3:	6a 00                	push   $0x0
  8026c5:	6a 00                	push   $0x0
  8026c7:	6a 00                	push   $0x0
  8026c9:	52                   	push   %edx
  8026ca:	50                   	push   %eax
  8026cb:	6a 2a                	push   $0x2a
  8026cd:	e8 01 fb ff ff       	call   8021d3 <syscall>
  8026d2:	83 c4 18             	add    $0x18,%esp
	return;
  8026d5:	90                   	nop
}
  8026d6:	c9                   	leave  
  8026d7:	c3                   	ret    

008026d8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026d8:	55                   	push   %ebp
  8026d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 00                	push   $0x0
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 2b                	push   $0x2b
  8026e7:	e8 e7 fa ff ff       	call   8021d3 <syscall>
  8026ec:	83 c4 18             	add    $0x18,%esp
}
  8026ef:	c9                   	leave  
  8026f0:	c3                   	ret    

008026f1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8026f1:	55                   	push   %ebp
  8026f2:	89 e5                	mov    %esp,%ebp
  8026f4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8026f7:	83 ec 04             	sub    $0x4,%esp
  8026fa:	68 58 3a 80 00       	push   $0x803a58
  8026ff:	68 0a 01 00 00       	push   $0x10a
  802704:	68 68 3a 80 00       	push   $0x803a68
  802709:	e8 39 e1 ff ff       	call   800847 <_panic>

0080270e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80270e:	55                   	push   %ebp
  80270f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	ff 75 0c             	pushl  0xc(%ebp)
  80271a:	ff 75 08             	pushl  0x8(%ebp)
  80271d:	6a 33                	push   $0x33
  80271f:	e8 af fa ff ff       	call   8021d3 <syscall>
  802724:	83 c4 18             	add    $0x18,%esp
	return;
  802727:	90                   	nop
}
  802728:	c9                   	leave  
  802729:	c3                   	ret    

0080272a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80272a:	55                   	push   %ebp
  80272b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80272d:	6a 00                	push   $0x0
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	ff 75 0c             	pushl  0xc(%ebp)
  802736:	ff 75 08             	pushl  0x8(%ebp)
  802739:	6a 34                	push   $0x34
  80273b:	e8 93 fa ff ff       	call   8021d3 <syscall>
  802740:	83 c4 18             	add    $0x18,%esp
	return ;
  802743:	90                   	nop
}
  802744:	c9                   	leave  
  802745:	c3                   	ret    

00802746 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802746:	55                   	push   %ebp
  802747:	89 e5                	mov    %esp,%ebp
  802749:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80274c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802753:	eb 36                	jmp    80278b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802755:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802758:	c1 e0 04             	shl    $0x4,%eax
  80275b:	05 60 40 80 00       	add    $0x804060,%eax
  802760:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802766:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802769:	c1 e0 04             	shl    $0x4,%eax
  80276c:	05 64 40 80 00       	add    $0x804064,%eax
  802771:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802777:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277a:	c1 e0 04             	shl    $0x4,%eax
  80277d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802782:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802788:	ff 45 fc             	incl   -0x4(%ebp)
  80278b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80278f:	7e c4                	jle    802755 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802791:	90                   	nop
  802792:	c9                   	leave  
  802793:	c3                   	ret    

00802794 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802794:	55                   	push   %ebp
  802795:	89 e5                	mov    %esp,%ebp
  802797:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80279a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027a1:	eb 24                	jmp    8027c7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a6:	c1 e0 04             	shl    $0x4,%eax
  8027a9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027ae:	8b 00                	mov    (%eax),%eax
  8027b0:	83 ec 04             	sub    $0x4,%esp
  8027b3:	50                   	push   %eax
  8027b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8027b7:	68 78 3a 80 00       	push   $0x803a78
  8027bc:	e8 54 e3 ff ff       	call   800b15 <cprintf>
  8027c1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027c4:	ff 45 f4             	incl   -0xc(%ebp)
  8027c7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027cb:	7e d6                	jle    8027a3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027cd:	90                   	nop
  8027ce:	c9                   	leave  
  8027cf:	c3                   	ret    

008027d0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8027d0:	55                   	push   %ebp
  8027d1:	89 e5                	mov    %esp,%ebp
  8027d3:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8027d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d9:	83 e8 0a             	sub    $0xa,%eax
  8027dc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8027df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027e2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8027e5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027e8:	8a 00                	mov    (%eax),%al
  8027ea:	0f b6 c0             	movzbl %al,%eax
  8027ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8027f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f3:	ba 01 00 00 00       	mov    $0x1,%edx
  8027f8:	88 c1                	mov    %al,%cl
  8027fa:	d3 e2                	shl    %cl,%edx
  8027fc:	89 d0                	mov    %edx,%eax

}
  8027fe:	c9                   	leave  
  8027ff:	c3                   	ret    

00802800 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802800:	55                   	push   %ebp
  802801:	89 e5                	mov    %esp,%ebp
  802803:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802806:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80280a:	75 0a                	jne    802816 <alloc_block+0x16>
  80280c:	b8 00 00 00 00       	mov    $0x0,%eax
  802811:	e9 9e 04 00 00       	jmp    802cb4 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802816:	8b 45 08             	mov    0x8(%ebp),%eax
  802819:	83 c0 0a             	add    $0xa,%eax
  80281c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80281f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802826:	eb 1e                	jmp    802846 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802828:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282b:	ba 01 00 00 00       	mov    $0x1,%edx
  802830:	88 c1                	mov    %al,%cl
  802832:	d3 e2                	shl    %cl,%edx
  802834:	89 d0                	mov    %edx,%eax
  802836:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802839:	72 08                	jb     802843 <alloc_block+0x43>
			level=i;
  80283b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802841:	eb 09                	jmp    80284c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802843:	ff 45 f0             	incl   -0x10(%ebp)
  802846:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80284a:	7e dc                	jle    802828 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80284c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802853:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802856:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802859:	eb 23                	jmp    80287e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80285b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80285e:	c1 e0 04             	shl    $0x4,%eax
  802861:	05 6c 40 80 00       	add    $0x80406c,%eax
  802866:	8b 00                	mov    (%eax),%eax
  802868:	85 c0                	test   %eax,%eax
  80286a:	74 0f                	je     80287b <alloc_block+0x7b>
			found = 1;
  80286c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802873:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802876:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802879:	eb 09                	jmp    802884 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80287b:	ff 45 e4             	incl   -0x1c(%ebp)
  80287e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802882:	7e d7                	jle    80285b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802884:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802888:	0f 85 4e 03 00 00    	jne    802bdc <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80288e:	e8 f7 f2 ff ff       	call   801b8a <create_buddy_space>
  802893:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802896:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80289a:	75 0a                	jne    8028a6 <alloc_block+0xa6>
  80289c:	b8 00 00 00 00       	mov    $0x0,%eax
  8028a1:	e9 0e 04 00 00       	jmp    802cb4 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8028a6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028a9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8028ac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028af:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028b2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028b5:	05 00 08 00 00       	add    $0x800,%eax
  8028ba:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8028bd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028c0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8028c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028c6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8028ca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028cd:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8028d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028d3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8028d7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028da:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8028dd:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8028e1:	75 14                	jne    8028f7 <alloc_block+0xf7>
  8028e3:	83 ec 04             	sub    $0x4,%esp
  8028e6:	68 88 3a 80 00       	push   $0x803a88
  8028eb:	6a 5a                	push   $0x5a
  8028ed:	68 ab 3a 80 00       	push   $0x803aab
  8028f2:	e8 50 df ff ff       	call   800847 <_panic>
  8028f7:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8028fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802900:	89 50 02             	mov    %edx,0x2(%eax)
  802903:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802906:	8b 40 02             	mov    0x2(%eax),%eax
  802909:	85 c0                	test   %eax,%eax
  80290b:	74 0d                	je     80291a <alloc_block+0x11a>
  80290d:	a1 10 41 80 00       	mov    0x804110,%eax
  802912:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802915:	89 50 06             	mov    %edx,0x6(%eax)
  802918:	eb 08                	jmp    802922 <alloc_block+0x122>
  80291a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80291d:	a3 14 41 80 00       	mov    %eax,0x804114
  802922:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802925:	a3 10 41 80 00       	mov    %eax,0x804110
  80292a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80292d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802934:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802939:	40                   	inc    %eax
  80293a:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80293f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802943:	75 14                	jne    802959 <alloc_block+0x159>
  802945:	83 ec 04             	sub    $0x4,%esp
  802948:	68 88 3a 80 00       	push   $0x803a88
  80294d:	6a 5b                	push   $0x5b
  80294f:	68 ab 3a 80 00       	push   $0x803aab
  802954:	e8 ee de ff ff       	call   800847 <_panic>
  802959:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80295f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802962:	89 50 02             	mov    %edx,0x2(%eax)
  802965:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802968:	8b 40 02             	mov    0x2(%eax),%eax
  80296b:	85 c0                	test   %eax,%eax
  80296d:	74 0d                	je     80297c <alloc_block+0x17c>
  80296f:	a1 10 41 80 00       	mov    0x804110,%eax
  802974:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802977:	89 50 06             	mov    %edx,0x6(%eax)
  80297a:	eb 08                	jmp    802984 <alloc_block+0x184>
  80297c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80297f:	a3 14 41 80 00       	mov    %eax,0x804114
  802984:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802987:	a3 10 41 80 00       	mov    %eax,0x804110
  80298c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80298f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802996:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80299b:	40                   	inc    %eax
  80299c:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8029a1:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8029a8:	e9 2f 02 00 00       	jmp    802bdc <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8029ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029b0:	c1 e0 04             	shl    $0x4,%eax
  8029b3:	05 60 40 80 00       	add    $0x804060,%eax
  8029b8:	8b 00                	mov    (%eax),%eax
  8029ba:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8029bd:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8029c1:	75 14                	jne    8029d7 <alloc_block+0x1d7>
  8029c3:	83 ec 04             	sub    $0x4,%esp
  8029c6:	68 c3 3a 80 00       	push   $0x803ac3
  8029cb:	6a 62                	push   $0x62
  8029cd:	68 ab 3a 80 00       	push   $0x803aab
  8029d2:	e8 70 de ff ff       	call   800847 <_panic>
  8029d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029da:	8b 40 02             	mov    0x2(%eax),%eax
  8029dd:	85 c0                	test   %eax,%eax
  8029df:	74 11                	je     8029f2 <alloc_block+0x1f2>
  8029e1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029e4:	8b 40 02             	mov    0x2(%eax),%eax
  8029e7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8029ea:	8b 52 06             	mov    0x6(%edx),%edx
  8029ed:	89 50 06             	mov    %edx,0x6(%eax)
  8029f0:	eb 14                	jmp    802a06 <alloc_block+0x206>
  8029f2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029f5:	8b 40 06             	mov    0x6(%eax),%eax
  8029f8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8029fb:	c1 e2 04             	shl    $0x4,%edx
  8029fe:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a04:	89 02                	mov    %eax,(%edx)
  802a06:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a09:	8b 40 06             	mov    0x6(%eax),%eax
  802a0c:	85 c0                	test   %eax,%eax
  802a0e:	74 11                	je     802a21 <alloc_block+0x221>
  802a10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a13:	8b 40 06             	mov    0x6(%eax),%eax
  802a16:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a19:	8b 52 02             	mov    0x2(%edx),%edx
  802a1c:	89 50 02             	mov    %edx,0x2(%eax)
  802a1f:	eb 14                	jmp    802a35 <alloc_block+0x235>
  802a21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a24:	8b 40 02             	mov    0x2(%eax),%eax
  802a27:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a2a:	c1 e2 04             	shl    $0x4,%edx
  802a2d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a33:	89 02                	mov    %eax,(%edx)
  802a35:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a38:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a42:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a4c:	c1 e0 04             	shl    $0x4,%eax
  802a4f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a54:	8b 00                	mov    (%eax),%eax
  802a56:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a5c:	c1 e0 04             	shl    $0x4,%eax
  802a5f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a64:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802a66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a69:	48                   	dec    %eax
  802a6a:	ba 01 00 00 00       	mov    $0x1,%edx
  802a6f:	88 c1                	mov    %al,%cl
  802a71:	d3 e2                	shl    %cl,%edx
  802a73:	89 d0                	mov    %edx,%eax
  802a75:	89 c2                	mov    %eax,%edx
  802a77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a7a:	31 d0                	xor    %edx,%eax
  802a7c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802a7f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a82:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802a85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a88:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a8b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a8e:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802a90:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802a93:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802a9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aa1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802aa4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa7:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802aa9:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802aad:	75 14                	jne    802ac3 <alloc_block+0x2c3>
  802aaf:	83 ec 04             	sub    $0x4,%esp
  802ab2:	68 88 3a 80 00       	push   $0x803a88
  802ab7:	6a 69                	push   $0x69
  802ab9:	68 ab 3a 80 00       	push   $0x803aab
  802abe:	e8 84 dd ff ff       	call   800847 <_panic>
  802ac3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ac6:	48                   	dec    %eax
  802ac7:	c1 e0 04             	shl    $0x4,%eax
  802aca:	05 60 40 80 00       	add    $0x804060,%eax
  802acf:	8b 10                	mov    (%eax),%edx
  802ad1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ad4:	89 50 02             	mov    %edx,0x2(%eax)
  802ad7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ada:	8b 40 02             	mov    0x2(%eax),%eax
  802add:	85 c0                	test   %eax,%eax
  802adf:	74 16                	je     802af7 <alloc_block+0x2f7>
  802ae1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae4:	48                   	dec    %eax
  802ae5:	c1 e0 04             	shl    $0x4,%eax
  802ae8:	05 60 40 80 00       	add    $0x804060,%eax
  802aed:	8b 00                	mov    (%eax),%eax
  802aef:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802af2:	89 50 06             	mov    %edx,0x6(%eax)
  802af5:	eb 12                	jmp    802b09 <alloc_block+0x309>
  802af7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802afa:	48                   	dec    %eax
  802afb:	c1 e0 04             	shl    $0x4,%eax
  802afe:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b04:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b07:	89 02                	mov    %eax,(%edx)
  802b09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b0c:	48                   	dec    %eax
  802b0d:	c1 e0 04             	shl    $0x4,%eax
  802b10:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b16:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b19:	89 02                	mov    %eax,(%edx)
  802b1b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b1e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b28:	48                   	dec    %eax
  802b29:	89 c2                	mov    %eax,%edx
  802b2b:	c1 e2 04             	shl    $0x4,%edx
  802b2e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b34:	8b 12                	mov    (%edx),%edx
  802b36:	42                   	inc    %edx
  802b37:	c1 e0 04             	shl    $0x4,%eax
  802b3a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b3f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b41:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b45:	75 14                	jne    802b5b <alloc_block+0x35b>
  802b47:	83 ec 04             	sub    $0x4,%esp
  802b4a:	68 88 3a 80 00       	push   $0x803a88
  802b4f:	6a 6a                	push   $0x6a
  802b51:	68 ab 3a 80 00       	push   $0x803aab
  802b56:	e8 ec dc ff ff       	call   800847 <_panic>
  802b5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b5e:	48                   	dec    %eax
  802b5f:	c1 e0 04             	shl    $0x4,%eax
  802b62:	05 60 40 80 00       	add    $0x804060,%eax
  802b67:	8b 10                	mov    (%eax),%edx
  802b69:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6c:	89 50 02             	mov    %edx,0x2(%eax)
  802b6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b72:	8b 40 02             	mov    0x2(%eax),%eax
  802b75:	85 c0                	test   %eax,%eax
  802b77:	74 16                	je     802b8f <alloc_block+0x38f>
  802b79:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b7c:	48                   	dec    %eax
  802b7d:	c1 e0 04             	shl    $0x4,%eax
  802b80:	05 60 40 80 00       	add    $0x804060,%eax
  802b85:	8b 00                	mov    (%eax),%eax
  802b87:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b8a:	89 50 06             	mov    %edx,0x6(%eax)
  802b8d:	eb 12                	jmp    802ba1 <alloc_block+0x3a1>
  802b8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b92:	48                   	dec    %eax
  802b93:	c1 e0 04             	shl    $0x4,%eax
  802b96:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b9f:	89 02                	mov    %eax,(%edx)
  802ba1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba4:	48                   	dec    %eax
  802ba5:	c1 e0 04             	shl    $0x4,%eax
  802ba8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb1:	89 02                	mov    %eax,(%edx)
  802bb3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc0:	48                   	dec    %eax
  802bc1:	89 c2                	mov    %eax,%edx
  802bc3:	c1 e2 04             	shl    $0x4,%edx
  802bc6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bcc:	8b 12                	mov    (%edx),%edx
  802bce:	42                   	inc    %edx
  802bcf:	c1 e0 04             	shl    $0x4,%eax
  802bd2:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bd7:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802bd9:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802bdc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802be2:	0f 87 c5 fd ff ff    	ja     8029ad <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802be8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802beb:	c1 e0 04             	shl    $0x4,%eax
  802bee:	05 60 40 80 00       	add    $0x804060,%eax
  802bf3:	8b 00                	mov    (%eax),%eax
  802bf5:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802bf8:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802bfc:	75 14                	jne    802c12 <alloc_block+0x412>
  802bfe:	83 ec 04             	sub    $0x4,%esp
  802c01:	68 c3 3a 80 00       	push   $0x803ac3
  802c06:	6a 6e                	push   $0x6e
  802c08:	68 ab 3a 80 00       	push   $0x803aab
  802c0d:	e8 35 dc ff ff       	call   800847 <_panic>
  802c12:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c15:	8b 40 02             	mov    0x2(%eax),%eax
  802c18:	85 c0                	test   %eax,%eax
  802c1a:	74 11                	je     802c2d <alloc_block+0x42d>
  802c1c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c1f:	8b 40 02             	mov    0x2(%eax),%eax
  802c22:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c25:	8b 52 06             	mov    0x6(%edx),%edx
  802c28:	89 50 06             	mov    %edx,0x6(%eax)
  802c2b:	eb 14                	jmp    802c41 <alloc_block+0x441>
  802c2d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c30:	8b 40 06             	mov    0x6(%eax),%eax
  802c33:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c36:	c1 e2 04             	shl    $0x4,%edx
  802c39:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c3f:	89 02                	mov    %eax,(%edx)
  802c41:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c44:	8b 40 06             	mov    0x6(%eax),%eax
  802c47:	85 c0                	test   %eax,%eax
  802c49:	74 11                	je     802c5c <alloc_block+0x45c>
  802c4b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c4e:	8b 40 06             	mov    0x6(%eax),%eax
  802c51:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c54:	8b 52 02             	mov    0x2(%edx),%edx
  802c57:	89 50 02             	mov    %edx,0x2(%eax)
  802c5a:	eb 14                	jmp    802c70 <alloc_block+0x470>
  802c5c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c5f:	8b 40 02             	mov    0x2(%eax),%eax
  802c62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c65:	c1 e2 04             	shl    $0x4,%edx
  802c68:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c6e:	89 02                	mov    %eax,(%edx)
  802c70:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c73:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c7a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c7d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c87:	c1 e0 04             	shl    $0x4,%eax
  802c8a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c8f:	8b 00                	mov    (%eax),%eax
  802c91:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c97:	c1 e0 04             	shl    $0x4,%eax
  802c9a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c9f:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ca1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ca4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ca8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cab:	83 c0 0a             	add    $0xa,%eax
  802cae:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802cb1:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802cb4:	c9                   	leave  
  802cb5:	c3                   	ret    

00802cb6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802cb6:	55                   	push   %ebp
  802cb7:	89 e5                	mov    %esp,%ebp
  802cb9:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802cbc:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbf:	83 e8 0a             	sub    $0xa,%eax
  802cc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802cc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802ccb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cce:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802cd2:	e9 1a 01 00 00       	jmp    802df1 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802cd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cda:	83 c0 0a             	add    $0xa,%eax
  802cdd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802ce0:	ff 75 ec             	pushl  -0x14(%ebp)
  802ce3:	e8 e8 fa ff ff       	call   8027d0 <get_block_size>
  802ce8:	83 c4 04             	add    $0x4,%esp
  802ceb:	33 45 f4             	xor    -0xc(%ebp),%eax
  802cee:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802cf1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cf4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802cf7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cfa:	8a 40 01             	mov    0x1(%eax),%al
  802cfd:	3c 01                	cmp    $0x1,%al
  802cff:	0f 85 f9 00 00 00    	jne    802dfe <free_block+0x148>
  802d05:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d08:	8a 10                	mov    (%eax),%dl
  802d0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d0d:	8a 00                	mov    (%eax),%al
  802d0f:	38 c2                	cmp    %al,%dl
  802d11:	0f 85 e7 00 00 00    	jne    802dfe <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d17:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d1a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d1d:	73 06                	jae    802d25 <free_block+0x6f>
  802d1f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d22:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d25:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d29:	75 17                	jne    802d42 <free_block+0x8c>
  802d2b:	83 ec 04             	sub    $0x4,%esp
  802d2e:	68 c3 3a 80 00       	push   $0x803ac3
  802d33:	68 83 00 00 00       	push   $0x83
  802d38:	68 ab 3a 80 00       	push   $0x803aab
  802d3d:	e8 05 db ff ff       	call   800847 <_panic>
  802d42:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d45:	8b 40 02             	mov    0x2(%eax),%eax
  802d48:	85 c0                	test   %eax,%eax
  802d4a:	74 11                	je     802d5d <free_block+0xa7>
  802d4c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d4f:	8b 40 02             	mov    0x2(%eax),%eax
  802d52:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d55:	8b 52 06             	mov    0x6(%edx),%edx
  802d58:	89 50 06             	mov    %edx,0x6(%eax)
  802d5b:	eb 19                	jmp    802d76 <free_block+0xc0>
  802d5d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d60:	8a 00                	mov    (%eax),%al
  802d62:	0f b6 d0             	movzbl %al,%edx
  802d65:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d68:	8b 40 06             	mov    0x6(%eax),%eax
  802d6b:	c1 e2 04             	shl    $0x4,%edx
  802d6e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d74:	89 02                	mov    %eax,(%edx)
  802d76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d79:	8b 40 06             	mov    0x6(%eax),%eax
  802d7c:	85 c0                	test   %eax,%eax
  802d7e:	74 11                	je     802d91 <free_block+0xdb>
  802d80:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d83:	8b 40 06             	mov    0x6(%eax),%eax
  802d86:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d89:	8b 52 02             	mov    0x2(%edx),%edx
  802d8c:	89 50 02             	mov    %edx,0x2(%eax)
  802d8f:	eb 19                	jmp    802daa <free_block+0xf4>
  802d91:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d94:	8a 00                	mov    (%eax),%al
  802d96:	0f b6 d0             	movzbl %al,%edx
  802d99:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d9c:	8b 40 02             	mov    0x2(%eax),%eax
  802d9f:	c1 e2 04             	shl    $0x4,%edx
  802da2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802da8:	89 02                	mov    %eax,(%edx)
  802daa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dad:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802db4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802db7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dbe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc1:	8a 00                	mov    (%eax),%al
  802dc3:	0f b6 c0             	movzbl %al,%eax
  802dc6:	89 c2                	mov    %eax,%edx
  802dc8:	c1 e2 04             	shl    $0x4,%edx
  802dcb:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802dd1:	8b 12                	mov    (%edx),%edx
  802dd3:	4a                   	dec    %edx
  802dd4:	c1 e0 04             	shl    $0x4,%eax
  802dd7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ddc:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802dde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802de4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802de7:	8a 00                	mov    (%eax),%al
  802de9:	8d 50 01             	lea    0x1(%eax),%edx
  802dec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802def:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802df1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802df4:	8a 00                	mov    (%eax),%al
  802df6:	3c 0b                	cmp    $0xb,%al
  802df8:	0f 86 d9 fe ff ff    	jbe    802cd7 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802dfe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e01:	8a 00                	mov    (%eax),%al
  802e03:	3c 0b                	cmp    $0xb,%al
  802e05:	76 1c                	jbe    802e23 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0a:	83 c0 0a             	add    $0xa,%eax
  802e0d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e10:	83 ec 0c             	sub    $0xc,%esp
  802e13:	ff 75 e0             	pushl  -0x20(%ebp)
  802e16:	e8 b9 ed ff ff       	call   801bd4 <delete_buddy_space>
  802e1b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e1e:	e9 af 00 00 00       	jmp    802ed2 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e23:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e27:	75 17                	jne    802e40 <free_block+0x18a>
  802e29:	83 ec 04             	sub    $0x4,%esp
  802e2c:	68 88 3a 80 00       	push   $0x803a88
  802e31:	68 8d 00 00 00       	push   $0x8d
  802e36:	68 ab 3a 80 00       	push   $0x803aab
  802e3b:	e8 07 da ff ff       	call   800847 <_panic>
  802e40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e43:	8a 00                	mov    (%eax),%al
  802e45:	0f b6 c0             	movzbl %al,%eax
  802e48:	c1 e0 04             	shl    $0x4,%eax
  802e4b:	05 60 40 80 00       	add    $0x804060,%eax
  802e50:	8b 10                	mov    (%eax),%edx
  802e52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e55:	89 50 02             	mov    %edx,0x2(%eax)
  802e58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5b:	8b 40 02             	mov    0x2(%eax),%eax
  802e5e:	85 c0                	test   %eax,%eax
  802e60:	74 1a                	je     802e7c <free_block+0x1c6>
  802e62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e65:	8a 00                	mov    (%eax),%al
  802e67:	0f b6 c0             	movzbl %al,%eax
  802e6a:	c1 e0 04             	shl    $0x4,%eax
  802e6d:	05 60 40 80 00       	add    $0x804060,%eax
  802e72:	8b 00                	mov    (%eax),%eax
  802e74:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e77:	89 50 06             	mov    %edx,0x6(%eax)
  802e7a:	eb 16                	jmp    802e92 <free_block+0x1dc>
  802e7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7f:	8a 00                	mov    (%eax),%al
  802e81:	0f b6 c0             	movzbl %al,%eax
  802e84:	c1 e0 04             	shl    $0x4,%eax
  802e87:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802e8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e90:	89 02                	mov    %eax,(%edx)
  802e92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e95:	8a 00                	mov    (%eax),%al
  802e97:	0f b6 c0             	movzbl %al,%eax
  802e9a:	c1 e0 04             	shl    $0x4,%eax
  802e9d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ea3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea6:	89 02                	mov    %eax,(%edx)
  802ea8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eab:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb5:	8a 00                	mov    (%eax),%al
  802eb7:	0f b6 c0             	movzbl %al,%eax
  802eba:	89 c2                	mov    %eax,%edx
  802ebc:	c1 e2 04             	shl    $0x4,%edx
  802ebf:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ec5:	8b 12                	mov    (%edx),%edx
  802ec7:	42                   	inc    %edx
  802ec8:	c1 e0 04             	shl    $0x4,%eax
  802ecb:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ed0:	89 10                	mov    %edx,(%eax)
}
  802ed2:	90                   	nop
  802ed3:	c9                   	leave  
  802ed4:	c3                   	ret    

00802ed5 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ed5:	55                   	push   %ebp
  802ed6:	89 e5                	mov    %esp,%ebp
  802ed8:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802edb:	83 ec 04             	sub    $0x4,%esp
  802ede:	68 e4 3a 80 00       	push   $0x803ae4
  802ee3:	68 9c 00 00 00       	push   $0x9c
  802ee8:	68 ab 3a 80 00       	push   $0x803aab
  802eed:	e8 55 d9 ff ff       	call   800847 <_panic>
  802ef2:	66 90                	xchg   %ax,%ax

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
