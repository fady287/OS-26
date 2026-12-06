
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
  800048:	e8 16 22 00 00       	call   802263 <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 40 35 80 00       	push   $0x803540
  800055:	e8 d8 0a 00 00       	call   800b32 <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 42 35 80 00       	push   $0x803542
  800065:	e8 c8 0a 00 00       	call   800b32 <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 5b 35 80 00       	push   $0x80355b
  800075:	e8 b8 0a 00 00       	call   800b32 <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 42 35 80 00       	push   $0x803542
  800085:	e8 a8 0a 00 00       	call   800b32 <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 40 35 80 00       	push   $0x803540
  800095:	e8 98 0a 00 00       	call   800b32 <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 74 35 80 00       	push   $0x803574
  8000a8:	e8 85 0a 00 00       	call   800b32 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 98 35 80 00       	push   $0x803598
  8000b8:	e8 75 0a 00 00       	call   800b32 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 ba 35 80 00       	push   $0x8035ba
  8000c8:	e8 65 0a 00 00       	call   800b32 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 c8 35 80 00       	push   $0x8035c8
  8000d8:	e8 55 0a 00 00       	call   800b32 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 d7 35 80 00       	push   $0x8035d7
  8000e8:	e8 45 0a 00 00       	call   800b32 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 e7 35 80 00       	push   $0x8035e7
  8000f8:	e8 35 0a 00 00       	call   800b32 <cprintf>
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
  800133:	e8 45 21 00 00       	call   80227d <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 dd 1a 00 00       	call   801c24 <malloc>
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
  8001bb:	e8 a3 20 00 00       	call   802263 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 f0 35 80 00       	push   $0x8035f0
  8001c8:	e8 65 09 00 00       	call   800b32 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001d0:	e8 a8 20 00 00       	call   80227d <sys_unlock_cons>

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
  8001f2:	68 24 36 80 00       	push   $0x803624
  8001f7:	6a 4c                	push   $0x4c
  8001f9:	68 46 36 80 00       	push   $0x803646
  8001fe:	e8 61 06 00 00       	call   800864 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 5b 20 00 00       	call   802263 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 5c 36 80 00       	push   $0x80365c
  800210:	e8 1d 09 00 00       	call   800b32 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 90 36 80 00       	push   $0x803690
  800220:	e8 0d 09 00 00       	call   800b32 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 c4 36 80 00       	push   $0x8036c4
  800230:	e8 fd 08 00 00       	call   800b32 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800238:	e8 40 20 00 00       	call   80227d <sys_unlock_cons>

		}

		free(Elements) ;
  80023d:	83 ec 0c             	sub    $0xc,%esp
  800240:	ff 75 ec             	pushl  -0x14(%ebp)
  800243:	e8 26 1c 00 00       	call   801e6e <free>
  800248:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024b:	e8 13 20 00 00       	call   802263 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 f6 36 80 00       	push   $0x8036f6
  800258:	e8 d5 08 00 00       	call   800b32 <cprintf>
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
  80028e:	e8 ea 1f 00 00       	call   80227d <sys_unlock_cons>

	} while (Chose == 'y');
  800293:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800297:	0f 84 a4 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80029d:	e8 41 23 00 00       	call   8025e3 <inctst>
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
  800545:	68 40 35 80 00       	push   $0x803540
  80054a:	e8 e3 05 00 00       	call   800b32 <cprintf>
  80054f:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 d0                	add    %edx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	83 ec 08             	sub    $0x8,%esp
  800566:	50                   	push   %eax
  800567:	68 14 37 80 00       	push   $0x803714
  80056c:	e8 c1 05 00 00       	call   800b32 <cprintf>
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
  800595:	68 19 37 80 00       	push   $0x803719
  80059a:	e8 93 05 00 00       	call   800b32 <cprintf>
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
  8005b9:	e8 ed 1d 00 00       	call   8023ab <sys_cputc>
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
  8005ca:	e8 7b 1c 00 00       	call   80224a <sys_cgetc>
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
  8005f3:	e8 e3 1e 00 00       	call   8024db <sys_getenvindex>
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
  800658:	0f 84 d4 01 00 00    	je     800832 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80065e:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800664:	bb 9b 38 80 00       	mov    $0x80389b,%ebx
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
  80069c:	e8 3a 20 00 00       	call   8026db <sys_utilities>
  8006a1:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006a4:	e8 ba 1b 00 00       	call   802263 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006a9:	83 ec 0c             	sub    $0xc,%esp
  8006ac:	68 38 37 80 00       	push   $0x803738
  8006b1:	e8 7c 04 00 00       	call   800b32 <cprintf>
  8006b6:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006bc:	85 c0                	test   %eax,%eax
  8006be:	74 58                	je     800718 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006c0:	e8 34 20 00 00       	call   8026f9 <sys_get_optimal_num_faults>
  8006c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006c8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ce:	bb ff 38 80 00       	mov    $0x8038ff,%ebx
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
  8006fb:	e8 db 1f 00 00       	call   8026db <sys_utilities>
  800700:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	ff 75 dc             	pushl  -0x24(%ebp)
  800709:	68 60 37 80 00       	push   $0x803760
  80070e:	e8 1f 04 00 00       	call   800b32 <cprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	eb 59                	jmp    800771 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800718:	a1 24 40 80 00       	mov    0x804024,%eax
  80071d:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800723:	a1 24 40 80 00       	mov    0x804024,%eax
  800728:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80072e:	83 ec 04             	sub    $0x4,%esp
  800731:	52                   	push   %edx
  800732:	50                   	push   %eax
  800733:	68 84 37 80 00       	push   $0x803784
  800738:	e8 f5 03 00 00       	call   800b32 <cprintf>
  80073d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80074b:	a1 24 40 80 00       	mov    0x804024,%eax
  800750:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800756:	a1 24 40 80 00       	mov    0x804024,%eax
  80075b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800761:	51                   	push   %ecx
  800762:	52                   	push   %edx
  800763:	50                   	push   %eax
  800764:	68 b0 37 80 00       	push   $0x8037b0
  800769:	e8 c4 03 00 00       	call   800b32 <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800771:	a1 24 40 80 00       	mov    0x804024,%eax
  800776:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	50                   	push   %eax
  800780:	68 0d 38 80 00       	push   $0x80380d
  800785:	e8 a8 03 00 00       	call   800b32 <cprintf>
  80078a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80078d:	83 ec 0c             	sub    $0xc,%esp
  800790:	68 26 38 80 00       	push   $0x803826
  800795:	e8 98 03 00 00       	call   800b32 <cprintf>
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
  8007bf:	68 42 38 80 00       	push   $0x803842
  8007c4:	e8 69 03 00 00       	call   800b32 <cprintf>
  8007c9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cc:	ff 45 e4             	incl   -0x1c(%ebp)
  8007cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007d3:	7e d1                	jle    8007a6 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007d5:	83 ec 0c             	sub    $0xc,%esp
  8007d8:	68 51 38 80 00       	push   $0x803851
  8007dd:	e8 50 03 00 00       	call   800b32 <cprintf>
  8007e2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007e5:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ea:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007f0:	83 ec 08             	sub    $0x8,%esp
  8007f3:	50                   	push   %eax
  8007f4:	68 58 38 80 00       	push   $0x803858
  8007f9:	e8 34 03 00 00       	call   800b32 <cprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800801:	a1 24 40 80 00       	mov    0x804024,%eax
  800806:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	50                   	push   %eax
  800810:	68 78 38 80 00       	push   $0x803878
  800815:	e8 18 03 00 00       	call   800b32 <cprintf>
  80081a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 38 37 80 00       	push   $0x803738
  800825:	e8 08 03 00 00       	call   800b32 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80082d:	e8 4b 1a 00 00       	call   80227d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800832:	e8 1f 00 00 00       	call   800856 <exit>
}
  800837:	90                   	nop
  800838:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80083b:	5b                   	pop    %ebx
  80083c:	5e                   	pop    %esi
  80083d:	5f                   	pop    %edi
  80083e:	5d                   	pop    %ebp
  80083f:	c3                   	ret    

00800840 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800840:	55                   	push   %ebp
  800841:	89 e5                	mov    %esp,%ebp
  800843:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	6a 00                	push   $0x0
  80084b:	e8 57 1c 00 00       	call   8024a7 <sys_destroy_env>
  800850:	83 c4 10             	add    $0x10,%esp
}
  800853:	90                   	nop
  800854:	c9                   	leave  
  800855:	c3                   	ret    

00800856 <exit>:

void
exit(void)
{
  800856:	55                   	push   %ebp
  800857:	89 e5                	mov    %esp,%ebp
  800859:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80085c:	e8 ac 1c 00 00       	call   80250d <sys_exit_env>
}
  800861:	90                   	nop
  800862:	c9                   	leave  
  800863:	c3                   	ret    

00800864 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800864:	55                   	push   %ebp
  800865:	89 e5                	mov    %esp,%ebp
  800867:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80086a:	8d 45 10             	lea    0x10(%ebp),%eax
  80086d:	83 c0 04             	add    $0x4,%eax
  800870:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800873:	a1 28 41 80 00       	mov    0x804128,%eax
  800878:	85 c0                	test   %eax,%eax
  80087a:	74 16                	je     800892 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80087c:	a1 28 41 80 00       	mov    0x804128,%eax
  800881:	83 ec 08             	sub    $0x8,%esp
  800884:	50                   	push   %eax
  800885:	68 64 39 80 00       	push   $0x803964
  80088a:	e8 a3 02 00 00       	call   800b32 <cprintf>
  80088f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800892:	a1 04 40 80 00       	mov    0x804004,%eax
  800897:	83 ec 0c             	sub    $0xc,%esp
  80089a:	ff 75 0c             	pushl  0xc(%ebp)
  80089d:	ff 75 08             	pushl  0x8(%ebp)
  8008a0:	50                   	push   %eax
  8008a1:	68 6c 39 80 00       	push   $0x80396c
  8008a6:	6a 74                	push   $0x74
  8008a8:	e8 b2 02 00 00       	call   800b5f <cprintf_colored>
  8008ad:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b3:	83 ec 08             	sub    $0x8,%esp
  8008b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b9:	50                   	push   %eax
  8008ba:	e8 04 02 00 00       	call   800ac3 <vcprintf>
  8008bf:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008c2:	83 ec 08             	sub    $0x8,%esp
  8008c5:	6a 00                	push   $0x0
  8008c7:	68 94 39 80 00       	push   $0x803994
  8008cc:	e8 f2 01 00 00       	call   800ac3 <vcprintf>
  8008d1:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008d4:	e8 7d ff ff ff       	call   800856 <exit>

	// should not return here
	while (1) ;
  8008d9:	eb fe                	jmp    8008d9 <_panic+0x75>

008008db <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008db:	55                   	push   %ebp
  8008dc:	89 e5                	mov    %esp,%ebp
  8008de:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008e1:	a1 24 40 80 00       	mov    0x804024,%eax
  8008e6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008ef:	39 c2                	cmp    %eax,%edx
  8008f1:	74 14                	je     800907 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008f3:	83 ec 04             	sub    $0x4,%esp
  8008f6:	68 98 39 80 00       	push   $0x803998
  8008fb:	6a 26                	push   $0x26
  8008fd:	68 e4 39 80 00       	push   $0x8039e4
  800902:	e8 5d ff ff ff       	call   800864 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800907:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80090e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800915:	e9 c5 00 00 00       	jmp    8009df <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80091a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80091d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800924:	8b 45 08             	mov    0x8(%ebp),%eax
  800927:	01 d0                	add    %edx,%eax
  800929:	8b 00                	mov    (%eax),%eax
  80092b:	85 c0                	test   %eax,%eax
  80092d:	75 08                	jne    800937 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80092f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800932:	e9 a5 00 00 00       	jmp    8009dc <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800937:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80093e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800945:	eb 69                	jmp    8009b0 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800947:	a1 24 40 80 00       	mov    0x804024,%eax
  80094c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800952:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800955:	89 d0                	mov    %edx,%eax
  800957:	01 c0                	add    %eax,%eax
  800959:	01 d0                	add    %edx,%eax
  80095b:	c1 e0 03             	shl    $0x3,%eax
  80095e:	01 c8                	add    %ecx,%eax
  800960:	8a 40 04             	mov    0x4(%eax),%al
  800963:	84 c0                	test   %al,%al
  800965:	75 46                	jne    8009ad <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800967:	a1 24 40 80 00       	mov    0x804024,%eax
  80096c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800972:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800975:	89 d0                	mov    %edx,%eax
  800977:	01 c0                	add    %eax,%eax
  800979:	01 d0                	add    %edx,%eax
  80097b:	c1 e0 03             	shl    $0x3,%eax
  80097e:	01 c8                	add    %ecx,%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800985:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800988:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80098d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80098f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800992:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800999:	8b 45 08             	mov    0x8(%ebp),%eax
  80099c:	01 c8                	add    %ecx,%eax
  80099e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009a0:	39 c2                	cmp    %eax,%edx
  8009a2:	75 09                	jne    8009ad <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009a4:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009ab:	eb 15                	jmp    8009c2 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009ad:	ff 45 e8             	incl   -0x18(%ebp)
  8009b0:	a1 24 40 80 00       	mov    0x804024,%eax
  8009b5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009be:	39 c2                	cmp    %eax,%edx
  8009c0:	77 85                	ja     800947 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009c2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009c6:	75 14                	jne    8009dc <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009c8:	83 ec 04             	sub    $0x4,%esp
  8009cb:	68 f0 39 80 00       	push   $0x8039f0
  8009d0:	6a 3a                	push   $0x3a
  8009d2:	68 e4 39 80 00       	push   $0x8039e4
  8009d7:	e8 88 fe ff ff       	call   800864 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009dc:	ff 45 f0             	incl   -0x10(%ebp)
  8009df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009e2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009e5:	0f 8c 2f ff ff ff    	jl     80091a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009eb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009f2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009f9:	eb 26                	jmp    800a21 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009fb:	a1 24 40 80 00       	mov    0x804024,%eax
  800a00:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a06:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a09:	89 d0                	mov    %edx,%eax
  800a0b:	01 c0                	add    %eax,%eax
  800a0d:	01 d0                	add    %edx,%eax
  800a0f:	c1 e0 03             	shl    $0x3,%eax
  800a12:	01 c8                	add    %ecx,%eax
  800a14:	8a 40 04             	mov    0x4(%eax),%al
  800a17:	3c 01                	cmp    $0x1,%al
  800a19:	75 03                	jne    800a1e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a1b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1e:	ff 45 e0             	incl   -0x20(%ebp)
  800a21:	a1 24 40 80 00       	mov    0x804024,%eax
  800a26:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a2f:	39 c2                	cmp    %eax,%edx
  800a31:	77 c8                	ja     8009fb <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a36:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a39:	74 14                	je     800a4f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a3b:	83 ec 04             	sub    $0x4,%esp
  800a3e:	68 44 3a 80 00       	push   $0x803a44
  800a43:	6a 44                	push   $0x44
  800a45:	68 e4 39 80 00       	push   $0x8039e4
  800a4a:	e8 15 fe ff ff       	call   800864 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a4f:	90                   	nop
  800a50:	c9                   	leave  
  800a51:	c3                   	ret    

00800a52 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a52:	55                   	push   %ebp
  800a53:	89 e5                	mov    %esp,%ebp
  800a55:	53                   	push   %ebx
  800a56:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5c:	8b 00                	mov    (%eax),%eax
  800a5e:	8d 48 01             	lea    0x1(%eax),%ecx
  800a61:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a64:	89 0a                	mov    %ecx,(%edx)
  800a66:	8b 55 08             	mov    0x8(%ebp),%edx
  800a69:	88 d1                	mov    %dl,%cl
  800a6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a6e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a75:	8b 00                	mov    (%eax),%eax
  800a77:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a7c:	75 30                	jne    800aae <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a7e:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a84:	a0 40 40 80 00       	mov    0x804040,%al
  800a89:	0f b6 c0             	movzbl %al,%eax
  800a8c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a8f:	8b 09                	mov    (%ecx),%ecx
  800a91:	89 cb                	mov    %ecx,%ebx
  800a93:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a96:	83 c1 08             	add    $0x8,%ecx
  800a99:	52                   	push   %edx
  800a9a:	50                   	push   %eax
  800a9b:	53                   	push   %ebx
  800a9c:	51                   	push   %ecx
  800a9d:	e8 7d 17 00 00       	call   80221f <sys_cputs>
  800aa2:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800aa5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab1:	8b 40 04             	mov    0x4(%eax),%eax
  800ab4:	8d 50 01             	lea    0x1(%eax),%edx
  800ab7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aba:	89 50 04             	mov    %edx,0x4(%eax)
}
  800abd:	90                   	nop
  800abe:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ac1:	c9                   	leave  
  800ac2:	c3                   	ret    

00800ac3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ac3:	55                   	push   %ebp
  800ac4:	89 e5                	mov    %esp,%ebp
  800ac6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800acc:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ad3:	00 00 00 
	b.cnt = 0;
  800ad6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800add:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ae0:	ff 75 0c             	pushl  0xc(%ebp)
  800ae3:	ff 75 08             	pushl  0x8(%ebp)
  800ae6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800aec:	50                   	push   %eax
  800aed:	68 52 0a 80 00       	push   $0x800a52
  800af2:	e8 5a 02 00 00       	call   800d51 <vprintfmt>
  800af7:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800afa:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800b00:	a0 40 40 80 00       	mov    0x804040,%al
  800b05:	0f b6 c0             	movzbl %al,%eax
  800b08:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b0e:	52                   	push   %edx
  800b0f:	50                   	push   %eax
  800b10:	51                   	push   %ecx
  800b11:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b17:	83 c0 08             	add    $0x8,%eax
  800b1a:	50                   	push   %eax
  800b1b:	e8 ff 16 00 00       	call   80221f <sys_cputs>
  800b20:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b23:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b2a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b30:	c9                   	leave  
  800b31:	c3                   	ret    

00800b32 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b32:	55                   	push   %ebp
  800b33:	89 e5                	mov    %esp,%ebp
  800b35:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b38:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b3f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b42:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b45:	8b 45 08             	mov    0x8(%ebp),%eax
  800b48:	83 ec 08             	sub    $0x8,%esp
  800b4b:	ff 75 f4             	pushl  -0xc(%ebp)
  800b4e:	50                   	push   %eax
  800b4f:	e8 6f ff ff ff       	call   800ac3 <vcprintf>
  800b54:	83 c4 10             	add    $0x10,%esp
  800b57:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b5d:	c9                   	leave  
  800b5e:	c3                   	ret    

00800b5f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b5f:	55                   	push   %ebp
  800b60:	89 e5                	mov    %esp,%ebp
  800b62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b65:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6f:	c1 e0 08             	shl    $0x8,%eax
  800b72:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b77:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b7a:	83 c0 04             	add    $0x4,%eax
  800b7d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b83:	83 ec 08             	sub    $0x8,%esp
  800b86:	ff 75 f4             	pushl  -0xc(%ebp)
  800b89:	50                   	push   %eax
  800b8a:	e8 34 ff ff ff       	call   800ac3 <vcprintf>
  800b8f:	83 c4 10             	add    $0x10,%esp
  800b92:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b95:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800b9c:	07 00 00 

	return cnt;
  800b9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ba2:	c9                   	leave  
  800ba3:	c3                   	ret    

00800ba4 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ba4:	55                   	push   %ebp
  800ba5:	89 e5                	mov    %esp,%ebp
  800ba7:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800baa:	e8 b4 16 00 00       	call   802263 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800baf:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 f4             	pushl  -0xc(%ebp)
  800bbe:	50                   	push   %eax
  800bbf:	e8 ff fe ff ff       	call   800ac3 <vcprintf>
  800bc4:	83 c4 10             	add    $0x10,%esp
  800bc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bca:	e8 ae 16 00 00       	call   80227d <sys_unlock_cons>
	return cnt;
  800bcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bd2:	c9                   	leave  
  800bd3:	c3                   	ret    

00800bd4 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bd4:	55                   	push   %ebp
  800bd5:	89 e5                	mov    %esp,%ebp
  800bd7:	53                   	push   %ebx
  800bd8:	83 ec 14             	sub    $0x14,%esp
  800bdb:	8b 45 10             	mov    0x10(%ebp),%eax
  800bde:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be1:	8b 45 14             	mov    0x14(%ebp),%eax
  800be4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800be7:	8b 45 18             	mov    0x18(%ebp),%eax
  800bea:	ba 00 00 00 00       	mov    $0x0,%edx
  800bef:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf2:	77 55                	ja     800c49 <printnum+0x75>
  800bf4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf7:	72 05                	jb     800bfe <printnum+0x2a>
  800bf9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bfc:	77 4b                	ja     800c49 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bfe:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c01:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c04:	8b 45 18             	mov    0x18(%ebp),%eax
  800c07:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0c:	52                   	push   %edx
  800c0d:	50                   	push   %eax
  800c0e:	ff 75 f4             	pushl  -0xc(%ebp)
  800c11:	ff 75 f0             	pushl  -0x10(%ebp)
  800c14:	e8 a7 26 00 00       	call   8032c0 <__udivdi3>
  800c19:	83 c4 10             	add    $0x10,%esp
  800c1c:	83 ec 04             	sub    $0x4,%esp
  800c1f:	ff 75 20             	pushl  0x20(%ebp)
  800c22:	53                   	push   %ebx
  800c23:	ff 75 18             	pushl  0x18(%ebp)
  800c26:	52                   	push   %edx
  800c27:	50                   	push   %eax
  800c28:	ff 75 0c             	pushl  0xc(%ebp)
  800c2b:	ff 75 08             	pushl  0x8(%ebp)
  800c2e:	e8 a1 ff ff ff       	call   800bd4 <printnum>
  800c33:	83 c4 20             	add    $0x20,%esp
  800c36:	eb 1a                	jmp    800c52 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c38:	83 ec 08             	sub    $0x8,%esp
  800c3b:	ff 75 0c             	pushl  0xc(%ebp)
  800c3e:	ff 75 20             	pushl  0x20(%ebp)
  800c41:	8b 45 08             	mov    0x8(%ebp),%eax
  800c44:	ff d0                	call   *%eax
  800c46:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c49:	ff 4d 1c             	decl   0x1c(%ebp)
  800c4c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c50:	7f e6                	jg     800c38 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c52:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c55:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c60:	53                   	push   %ebx
  800c61:	51                   	push   %ecx
  800c62:	52                   	push   %edx
  800c63:	50                   	push   %eax
  800c64:	e8 67 27 00 00       	call   8033d0 <__umoddi3>
  800c69:	83 c4 10             	add    $0x10,%esp
  800c6c:	05 b4 3c 80 00       	add    $0x803cb4,%eax
  800c71:	8a 00                	mov    (%eax),%al
  800c73:	0f be c0             	movsbl %al,%eax
  800c76:	83 ec 08             	sub    $0x8,%esp
  800c79:	ff 75 0c             	pushl  0xc(%ebp)
  800c7c:	50                   	push   %eax
  800c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c80:	ff d0                	call   *%eax
  800c82:	83 c4 10             	add    $0x10,%esp
}
  800c85:	90                   	nop
  800c86:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c89:	c9                   	leave  
  800c8a:	c3                   	ret    

00800c8b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c8b:	55                   	push   %ebp
  800c8c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c8e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c92:	7e 1c                	jle    800cb0 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	8b 00                	mov    (%eax),%eax
  800c99:	8d 50 08             	lea    0x8(%eax),%edx
  800c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9f:	89 10                	mov    %edx,(%eax)
  800ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca4:	8b 00                	mov    (%eax),%eax
  800ca6:	83 e8 08             	sub    $0x8,%eax
  800ca9:	8b 50 04             	mov    0x4(%eax),%edx
  800cac:	8b 00                	mov    (%eax),%eax
  800cae:	eb 40                	jmp    800cf0 <getuint+0x65>
	else if (lflag)
  800cb0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb4:	74 1e                	je     800cd4 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	8b 00                	mov    (%eax),%eax
  800cbb:	8d 50 04             	lea    0x4(%eax),%edx
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	89 10                	mov    %edx,(%eax)
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	8b 00                	mov    (%eax),%eax
  800cc8:	83 e8 04             	sub    $0x4,%eax
  800ccb:	8b 00                	mov    (%eax),%eax
  800ccd:	ba 00 00 00 00       	mov    $0x0,%edx
  800cd2:	eb 1c                	jmp    800cf0 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd7:	8b 00                	mov    (%eax),%eax
  800cd9:	8d 50 04             	lea    0x4(%eax),%edx
  800cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdf:	89 10                	mov    %edx,(%eax)
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	8b 00                	mov    (%eax),%eax
  800ce6:	83 e8 04             	sub    $0x4,%eax
  800ce9:	8b 00                	mov    (%eax),%eax
  800ceb:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cf0:	5d                   	pop    %ebp
  800cf1:	c3                   	ret    

00800cf2 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cf2:	55                   	push   %ebp
  800cf3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cf5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cf9:	7e 1c                	jle    800d17 <getint+0x25>
		return va_arg(*ap, long long);
  800cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfe:	8b 00                	mov    (%eax),%eax
  800d00:	8d 50 08             	lea    0x8(%eax),%edx
  800d03:	8b 45 08             	mov    0x8(%ebp),%eax
  800d06:	89 10                	mov    %edx,(%eax)
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	8b 00                	mov    (%eax),%eax
  800d0d:	83 e8 08             	sub    $0x8,%eax
  800d10:	8b 50 04             	mov    0x4(%eax),%edx
  800d13:	8b 00                	mov    (%eax),%eax
  800d15:	eb 38                	jmp    800d4f <getint+0x5d>
	else if (lflag)
  800d17:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1b:	74 1a                	je     800d37 <getint+0x45>
		return va_arg(*ap, long);
  800d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d20:	8b 00                	mov    (%eax),%eax
  800d22:	8d 50 04             	lea    0x4(%eax),%edx
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	89 10                	mov    %edx,(%eax)
  800d2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2d:	8b 00                	mov    (%eax),%eax
  800d2f:	83 e8 04             	sub    $0x4,%eax
  800d32:	8b 00                	mov    (%eax),%eax
  800d34:	99                   	cltd   
  800d35:	eb 18                	jmp    800d4f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d37:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3a:	8b 00                	mov    (%eax),%eax
  800d3c:	8d 50 04             	lea    0x4(%eax),%edx
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	89 10                	mov    %edx,(%eax)
  800d44:	8b 45 08             	mov    0x8(%ebp),%eax
  800d47:	8b 00                	mov    (%eax),%eax
  800d49:	83 e8 04             	sub    $0x4,%eax
  800d4c:	8b 00                	mov    (%eax),%eax
  800d4e:	99                   	cltd   
}
  800d4f:	5d                   	pop    %ebp
  800d50:	c3                   	ret    

00800d51 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d51:	55                   	push   %ebp
  800d52:	89 e5                	mov    %esp,%ebp
  800d54:	56                   	push   %esi
  800d55:	53                   	push   %ebx
  800d56:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d59:	eb 17                	jmp    800d72 <vprintfmt+0x21>
			if (ch == '\0')
  800d5b:	85 db                	test   %ebx,%ebx
  800d5d:	0f 84 c1 03 00 00    	je     801124 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d63:	83 ec 08             	sub    $0x8,%esp
  800d66:	ff 75 0c             	pushl  0xc(%ebp)
  800d69:	53                   	push   %ebx
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	ff d0                	call   *%eax
  800d6f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d72:	8b 45 10             	mov    0x10(%ebp),%eax
  800d75:	8d 50 01             	lea    0x1(%eax),%edx
  800d78:	89 55 10             	mov    %edx,0x10(%ebp)
  800d7b:	8a 00                	mov    (%eax),%al
  800d7d:	0f b6 d8             	movzbl %al,%ebx
  800d80:	83 fb 25             	cmp    $0x25,%ebx
  800d83:	75 d6                	jne    800d5b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d85:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d89:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d90:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d97:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d9e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800da5:	8b 45 10             	mov    0x10(%ebp),%eax
  800da8:	8d 50 01             	lea    0x1(%eax),%edx
  800dab:	89 55 10             	mov    %edx,0x10(%ebp)
  800dae:	8a 00                	mov    (%eax),%al
  800db0:	0f b6 d8             	movzbl %al,%ebx
  800db3:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800db6:	83 f8 5b             	cmp    $0x5b,%eax
  800db9:	0f 87 3d 03 00 00    	ja     8010fc <vprintfmt+0x3ab>
  800dbf:	8b 04 85 d8 3c 80 00 	mov    0x803cd8(,%eax,4),%eax
  800dc6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dc8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dcc:	eb d7                	jmp    800da5 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dce:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dd2:	eb d1                	jmp    800da5 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dd4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ddb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dde:	89 d0                	mov    %edx,%eax
  800de0:	c1 e0 02             	shl    $0x2,%eax
  800de3:	01 d0                	add    %edx,%eax
  800de5:	01 c0                	add    %eax,%eax
  800de7:	01 d8                	add    %ebx,%eax
  800de9:	83 e8 30             	sub    $0x30,%eax
  800dec:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800def:	8b 45 10             	mov    0x10(%ebp),%eax
  800df2:	8a 00                	mov    (%eax),%al
  800df4:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800df7:	83 fb 2f             	cmp    $0x2f,%ebx
  800dfa:	7e 3e                	jle    800e3a <vprintfmt+0xe9>
  800dfc:	83 fb 39             	cmp    $0x39,%ebx
  800dff:	7f 39                	jg     800e3a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e01:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e04:	eb d5                	jmp    800ddb <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e06:	8b 45 14             	mov    0x14(%ebp),%eax
  800e09:	83 c0 04             	add    $0x4,%eax
  800e0c:	89 45 14             	mov    %eax,0x14(%ebp)
  800e0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800e12:	83 e8 04             	sub    $0x4,%eax
  800e15:	8b 00                	mov    (%eax),%eax
  800e17:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e1a:	eb 1f                	jmp    800e3b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e1c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e20:	79 83                	jns    800da5 <vprintfmt+0x54>
				width = 0;
  800e22:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e29:	e9 77 ff ff ff       	jmp    800da5 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e2e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e35:	e9 6b ff ff ff       	jmp    800da5 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e3a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e3b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e3f:	0f 89 60 ff ff ff    	jns    800da5 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e48:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e4b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e52:	e9 4e ff ff ff       	jmp    800da5 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e57:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e5a:	e9 46 ff ff ff       	jmp    800da5 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e5f:	8b 45 14             	mov    0x14(%ebp),%eax
  800e62:	83 c0 04             	add    $0x4,%eax
  800e65:	89 45 14             	mov    %eax,0x14(%ebp)
  800e68:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6b:	83 e8 04             	sub    $0x4,%eax
  800e6e:	8b 00                	mov    (%eax),%eax
  800e70:	83 ec 08             	sub    $0x8,%esp
  800e73:	ff 75 0c             	pushl  0xc(%ebp)
  800e76:	50                   	push   %eax
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	ff d0                	call   *%eax
  800e7c:	83 c4 10             	add    $0x10,%esp
			break;
  800e7f:	e9 9b 02 00 00       	jmp    80111f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e84:	8b 45 14             	mov    0x14(%ebp),%eax
  800e87:	83 c0 04             	add    $0x4,%eax
  800e8a:	89 45 14             	mov    %eax,0x14(%ebp)
  800e8d:	8b 45 14             	mov    0x14(%ebp),%eax
  800e90:	83 e8 04             	sub    $0x4,%eax
  800e93:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e95:	85 db                	test   %ebx,%ebx
  800e97:	79 02                	jns    800e9b <vprintfmt+0x14a>
				err = -err;
  800e99:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e9b:	83 fb 64             	cmp    $0x64,%ebx
  800e9e:	7f 0b                	jg     800eab <vprintfmt+0x15a>
  800ea0:	8b 34 9d 20 3b 80 00 	mov    0x803b20(,%ebx,4),%esi
  800ea7:	85 f6                	test   %esi,%esi
  800ea9:	75 19                	jne    800ec4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eab:	53                   	push   %ebx
  800eac:	68 c5 3c 80 00       	push   $0x803cc5
  800eb1:	ff 75 0c             	pushl  0xc(%ebp)
  800eb4:	ff 75 08             	pushl  0x8(%ebp)
  800eb7:	e8 70 02 00 00       	call   80112c <printfmt>
  800ebc:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ebf:	e9 5b 02 00 00       	jmp    80111f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ec4:	56                   	push   %esi
  800ec5:	68 ce 3c 80 00       	push   $0x803cce
  800eca:	ff 75 0c             	pushl  0xc(%ebp)
  800ecd:	ff 75 08             	pushl  0x8(%ebp)
  800ed0:	e8 57 02 00 00       	call   80112c <printfmt>
  800ed5:	83 c4 10             	add    $0x10,%esp
			break;
  800ed8:	e9 42 02 00 00       	jmp    80111f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800edd:	8b 45 14             	mov    0x14(%ebp),%eax
  800ee0:	83 c0 04             	add    $0x4,%eax
  800ee3:	89 45 14             	mov    %eax,0x14(%ebp)
  800ee6:	8b 45 14             	mov    0x14(%ebp),%eax
  800ee9:	83 e8 04             	sub    $0x4,%eax
  800eec:	8b 30                	mov    (%eax),%esi
  800eee:	85 f6                	test   %esi,%esi
  800ef0:	75 05                	jne    800ef7 <vprintfmt+0x1a6>
				p = "(null)";
  800ef2:	be d1 3c 80 00       	mov    $0x803cd1,%esi
			if (width > 0 && padc != '-')
  800ef7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800efb:	7e 6d                	jle    800f6a <vprintfmt+0x219>
  800efd:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f01:	74 67                	je     800f6a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f03:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f06:	83 ec 08             	sub    $0x8,%esp
  800f09:	50                   	push   %eax
  800f0a:	56                   	push   %esi
  800f0b:	e8 1e 03 00 00       	call   80122e <strnlen>
  800f10:	83 c4 10             	add    $0x10,%esp
  800f13:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f16:	eb 16                	jmp    800f2e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f18:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f1c:	83 ec 08             	sub    $0x8,%esp
  800f1f:	ff 75 0c             	pushl  0xc(%ebp)
  800f22:	50                   	push   %eax
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	ff d0                	call   *%eax
  800f28:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2b:	ff 4d e4             	decl   -0x1c(%ebp)
  800f2e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f32:	7f e4                	jg     800f18 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f34:	eb 34                	jmp    800f6a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f36:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f3a:	74 1c                	je     800f58 <vprintfmt+0x207>
  800f3c:	83 fb 1f             	cmp    $0x1f,%ebx
  800f3f:	7e 05                	jle    800f46 <vprintfmt+0x1f5>
  800f41:	83 fb 7e             	cmp    $0x7e,%ebx
  800f44:	7e 12                	jle    800f58 <vprintfmt+0x207>
					putch('?', putdat);
  800f46:	83 ec 08             	sub    $0x8,%esp
  800f49:	ff 75 0c             	pushl  0xc(%ebp)
  800f4c:	6a 3f                	push   $0x3f
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	ff d0                	call   *%eax
  800f53:	83 c4 10             	add    $0x10,%esp
  800f56:	eb 0f                	jmp    800f67 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f58:	83 ec 08             	sub    $0x8,%esp
  800f5b:	ff 75 0c             	pushl  0xc(%ebp)
  800f5e:	53                   	push   %ebx
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f62:	ff d0                	call   *%eax
  800f64:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f67:	ff 4d e4             	decl   -0x1c(%ebp)
  800f6a:	89 f0                	mov    %esi,%eax
  800f6c:	8d 70 01             	lea    0x1(%eax),%esi
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	0f be d8             	movsbl %al,%ebx
  800f74:	85 db                	test   %ebx,%ebx
  800f76:	74 24                	je     800f9c <vprintfmt+0x24b>
  800f78:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f7c:	78 b8                	js     800f36 <vprintfmt+0x1e5>
  800f7e:	ff 4d e0             	decl   -0x20(%ebp)
  800f81:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f85:	79 af                	jns    800f36 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f87:	eb 13                	jmp    800f9c <vprintfmt+0x24b>
				putch(' ', putdat);
  800f89:	83 ec 08             	sub    $0x8,%esp
  800f8c:	ff 75 0c             	pushl  0xc(%ebp)
  800f8f:	6a 20                	push   $0x20
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	ff d0                	call   *%eax
  800f96:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f99:	ff 4d e4             	decl   -0x1c(%ebp)
  800f9c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa0:	7f e7                	jg     800f89 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fa2:	e9 78 01 00 00       	jmp    80111f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fa7:	83 ec 08             	sub    $0x8,%esp
  800faa:	ff 75 e8             	pushl  -0x18(%ebp)
  800fad:	8d 45 14             	lea    0x14(%ebp),%eax
  800fb0:	50                   	push   %eax
  800fb1:	e8 3c fd ff ff       	call   800cf2 <getint>
  800fb6:	83 c4 10             	add    $0x10,%esp
  800fb9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc5:	85 d2                	test   %edx,%edx
  800fc7:	79 23                	jns    800fec <vprintfmt+0x29b>
				putch('-', putdat);
  800fc9:	83 ec 08             	sub    $0x8,%esp
  800fcc:	ff 75 0c             	pushl  0xc(%ebp)
  800fcf:	6a 2d                	push   $0x2d
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd4:	ff d0                	call   *%eax
  800fd6:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fdf:	f7 d8                	neg    %eax
  800fe1:	83 d2 00             	adc    $0x0,%edx
  800fe4:	f7 da                	neg    %edx
  800fe6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fec:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ff3:	e9 bc 00 00 00       	jmp    8010b4 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ff8:	83 ec 08             	sub    $0x8,%esp
  800ffb:	ff 75 e8             	pushl  -0x18(%ebp)
  800ffe:	8d 45 14             	lea    0x14(%ebp),%eax
  801001:	50                   	push   %eax
  801002:	e8 84 fc ff ff       	call   800c8b <getuint>
  801007:	83 c4 10             	add    $0x10,%esp
  80100a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80100d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801010:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801017:	e9 98 00 00 00       	jmp    8010b4 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80101c:	83 ec 08             	sub    $0x8,%esp
  80101f:	ff 75 0c             	pushl  0xc(%ebp)
  801022:	6a 58                	push   $0x58
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	ff d0                	call   *%eax
  801029:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102c:	83 ec 08             	sub    $0x8,%esp
  80102f:	ff 75 0c             	pushl  0xc(%ebp)
  801032:	6a 58                	push   $0x58
  801034:	8b 45 08             	mov    0x8(%ebp),%eax
  801037:	ff d0                	call   *%eax
  801039:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103c:	83 ec 08             	sub    $0x8,%esp
  80103f:	ff 75 0c             	pushl  0xc(%ebp)
  801042:	6a 58                	push   $0x58
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
  801047:	ff d0                	call   *%eax
  801049:	83 c4 10             	add    $0x10,%esp
			break;
  80104c:	e9 ce 00 00 00       	jmp    80111f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801051:	83 ec 08             	sub    $0x8,%esp
  801054:	ff 75 0c             	pushl  0xc(%ebp)
  801057:	6a 30                	push   $0x30
  801059:	8b 45 08             	mov    0x8(%ebp),%eax
  80105c:	ff d0                	call   *%eax
  80105e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801061:	83 ec 08             	sub    $0x8,%esp
  801064:	ff 75 0c             	pushl  0xc(%ebp)
  801067:	6a 78                	push   $0x78
  801069:	8b 45 08             	mov    0x8(%ebp),%eax
  80106c:	ff d0                	call   *%eax
  80106e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801071:	8b 45 14             	mov    0x14(%ebp),%eax
  801074:	83 c0 04             	add    $0x4,%eax
  801077:	89 45 14             	mov    %eax,0x14(%ebp)
  80107a:	8b 45 14             	mov    0x14(%ebp),%eax
  80107d:	83 e8 04             	sub    $0x4,%eax
  801080:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801082:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801085:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80108c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801093:	eb 1f                	jmp    8010b4 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801095:	83 ec 08             	sub    $0x8,%esp
  801098:	ff 75 e8             	pushl  -0x18(%ebp)
  80109b:	8d 45 14             	lea    0x14(%ebp),%eax
  80109e:	50                   	push   %eax
  80109f:	e8 e7 fb ff ff       	call   800c8b <getuint>
  8010a4:	83 c4 10             	add    $0x10,%esp
  8010a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010aa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010ad:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010b4:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010bb:	83 ec 04             	sub    $0x4,%esp
  8010be:	52                   	push   %edx
  8010bf:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010c2:	50                   	push   %eax
  8010c3:	ff 75 f4             	pushl  -0xc(%ebp)
  8010c6:	ff 75 f0             	pushl  -0x10(%ebp)
  8010c9:	ff 75 0c             	pushl  0xc(%ebp)
  8010cc:	ff 75 08             	pushl  0x8(%ebp)
  8010cf:	e8 00 fb ff ff       	call   800bd4 <printnum>
  8010d4:	83 c4 20             	add    $0x20,%esp
			break;
  8010d7:	eb 46                	jmp    80111f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010d9:	83 ec 08             	sub    $0x8,%esp
  8010dc:	ff 75 0c             	pushl  0xc(%ebp)
  8010df:	53                   	push   %ebx
  8010e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e3:	ff d0                	call   *%eax
  8010e5:	83 c4 10             	add    $0x10,%esp
			break;
  8010e8:	eb 35                	jmp    80111f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010ea:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010f1:	eb 2c                	jmp    80111f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010f3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010fa:	eb 23                	jmp    80111f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010fc:	83 ec 08             	sub    $0x8,%esp
  8010ff:	ff 75 0c             	pushl  0xc(%ebp)
  801102:	6a 25                	push   $0x25
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
  801107:	ff d0                	call   *%eax
  801109:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80110c:	ff 4d 10             	decl   0x10(%ebp)
  80110f:	eb 03                	jmp    801114 <vprintfmt+0x3c3>
  801111:	ff 4d 10             	decl   0x10(%ebp)
  801114:	8b 45 10             	mov    0x10(%ebp),%eax
  801117:	48                   	dec    %eax
  801118:	8a 00                	mov    (%eax),%al
  80111a:	3c 25                	cmp    $0x25,%al
  80111c:	75 f3                	jne    801111 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80111e:	90                   	nop
		}
	}
  80111f:	e9 35 fc ff ff       	jmp    800d59 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801124:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801125:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801128:	5b                   	pop    %ebx
  801129:	5e                   	pop    %esi
  80112a:	5d                   	pop    %ebp
  80112b:	c3                   	ret    

0080112c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80112c:	55                   	push   %ebp
  80112d:	89 e5                	mov    %esp,%ebp
  80112f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801132:	8d 45 10             	lea    0x10(%ebp),%eax
  801135:	83 c0 04             	add    $0x4,%eax
  801138:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80113b:	8b 45 10             	mov    0x10(%ebp),%eax
  80113e:	ff 75 f4             	pushl  -0xc(%ebp)
  801141:	50                   	push   %eax
  801142:	ff 75 0c             	pushl  0xc(%ebp)
  801145:	ff 75 08             	pushl  0x8(%ebp)
  801148:	e8 04 fc ff ff       	call   800d51 <vprintfmt>
  80114d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801150:	90                   	nop
  801151:	c9                   	leave  
  801152:	c3                   	ret    

00801153 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801153:	55                   	push   %ebp
  801154:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801156:	8b 45 0c             	mov    0xc(%ebp),%eax
  801159:	8b 40 08             	mov    0x8(%eax),%eax
  80115c:	8d 50 01             	lea    0x1(%eax),%edx
  80115f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801162:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801165:	8b 45 0c             	mov    0xc(%ebp),%eax
  801168:	8b 10                	mov    (%eax),%edx
  80116a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116d:	8b 40 04             	mov    0x4(%eax),%eax
  801170:	39 c2                	cmp    %eax,%edx
  801172:	73 12                	jae    801186 <sprintputch+0x33>
		*b->buf++ = ch;
  801174:	8b 45 0c             	mov    0xc(%ebp),%eax
  801177:	8b 00                	mov    (%eax),%eax
  801179:	8d 48 01             	lea    0x1(%eax),%ecx
  80117c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80117f:	89 0a                	mov    %ecx,(%edx)
  801181:	8b 55 08             	mov    0x8(%ebp),%edx
  801184:	88 10                	mov    %dl,(%eax)
}
  801186:	90                   	nop
  801187:	5d                   	pop    %ebp
  801188:	c3                   	ret    

00801189 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801189:	55                   	push   %ebp
  80118a:	89 e5                	mov    %esp,%ebp
  80118c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80118f:	8b 45 08             	mov    0x8(%ebp),%eax
  801192:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801195:	8b 45 0c             	mov    0xc(%ebp),%eax
  801198:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	01 d0                	add    %edx,%eax
  8011a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011a3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011aa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011ae:	74 06                	je     8011b6 <vsnprintf+0x2d>
  8011b0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011b4:	7f 07                	jg     8011bd <vsnprintf+0x34>
		return -E_INVAL;
  8011b6:	b8 03 00 00 00       	mov    $0x3,%eax
  8011bb:	eb 20                	jmp    8011dd <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011bd:	ff 75 14             	pushl  0x14(%ebp)
  8011c0:	ff 75 10             	pushl  0x10(%ebp)
  8011c3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011c6:	50                   	push   %eax
  8011c7:	68 53 11 80 00       	push   $0x801153
  8011cc:	e8 80 fb ff ff       	call   800d51 <vprintfmt>
  8011d1:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011d7:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011da:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011dd:	c9                   	leave  
  8011de:	c3                   	ret    

008011df <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011df:	55                   	push   %ebp
  8011e0:	89 e5                	mov    %esp,%ebp
  8011e2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011e5:	8d 45 10             	lea    0x10(%ebp),%eax
  8011e8:	83 c0 04             	add    $0x4,%eax
  8011eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f4:	50                   	push   %eax
  8011f5:	ff 75 0c             	pushl  0xc(%ebp)
  8011f8:	ff 75 08             	pushl  0x8(%ebp)
  8011fb:	e8 89 ff ff ff       	call   801189 <vsnprintf>
  801200:	83 c4 10             	add    $0x10,%esp
  801203:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801206:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801209:	c9                   	leave  
  80120a:	c3                   	ret    

0080120b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80120b:	55                   	push   %ebp
  80120c:	89 e5                	mov    %esp,%ebp
  80120e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801211:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801218:	eb 06                	jmp    801220 <strlen+0x15>
		n++;
  80121a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80121d:	ff 45 08             	incl   0x8(%ebp)
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	8a 00                	mov    (%eax),%al
  801225:	84 c0                	test   %al,%al
  801227:	75 f1                	jne    80121a <strlen+0xf>
		n++;
	return n;
  801229:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80122c:	c9                   	leave  
  80122d:	c3                   	ret    

0080122e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80122e:	55                   	push   %ebp
  80122f:	89 e5                	mov    %esp,%ebp
  801231:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801234:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80123b:	eb 09                	jmp    801246 <strnlen+0x18>
		n++;
  80123d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801240:	ff 45 08             	incl   0x8(%ebp)
  801243:	ff 4d 0c             	decl   0xc(%ebp)
  801246:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80124a:	74 09                	je     801255 <strnlen+0x27>
  80124c:	8b 45 08             	mov    0x8(%ebp),%eax
  80124f:	8a 00                	mov    (%eax),%al
  801251:	84 c0                	test   %al,%al
  801253:	75 e8                	jne    80123d <strnlen+0xf>
		n++;
	return n;
  801255:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801258:	c9                   	leave  
  801259:	c3                   	ret    

0080125a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80125a:	55                   	push   %ebp
  80125b:	89 e5                	mov    %esp,%ebp
  80125d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801260:	8b 45 08             	mov    0x8(%ebp),%eax
  801263:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801266:	90                   	nop
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	8d 50 01             	lea    0x1(%eax),%edx
  80126d:	89 55 08             	mov    %edx,0x8(%ebp)
  801270:	8b 55 0c             	mov    0xc(%ebp),%edx
  801273:	8d 4a 01             	lea    0x1(%edx),%ecx
  801276:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801279:	8a 12                	mov    (%edx),%dl
  80127b:	88 10                	mov    %dl,(%eax)
  80127d:	8a 00                	mov    (%eax),%al
  80127f:	84 c0                	test   %al,%al
  801281:	75 e4                	jne    801267 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801283:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801286:	c9                   	leave  
  801287:	c3                   	ret    

00801288 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801288:	55                   	push   %ebp
  801289:	89 e5                	mov    %esp,%ebp
  80128b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801294:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80129b:	eb 1f                	jmp    8012bc <strncpy+0x34>
		*dst++ = *src;
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	8d 50 01             	lea    0x1(%eax),%edx
  8012a3:	89 55 08             	mov    %edx,0x8(%ebp)
  8012a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a9:	8a 12                	mov    (%edx),%dl
  8012ab:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8012ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b0:	8a 00                	mov    (%eax),%al
  8012b2:	84 c0                	test   %al,%al
  8012b4:	74 03                	je     8012b9 <strncpy+0x31>
			src++;
  8012b6:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012b9:	ff 45 fc             	incl   -0x4(%ebp)
  8012bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012bf:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012c2:	72 d9                	jb     80129d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012c7:	c9                   	leave  
  8012c8:	c3                   	ret    

008012c9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012c9:	55                   	push   %ebp
  8012ca:	89 e5                	mov    %esp,%ebp
  8012cc:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012d5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d9:	74 30                	je     80130b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012db:	eb 16                	jmp    8012f3 <strlcpy+0x2a>
			*dst++ = *src++;
  8012dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e0:	8d 50 01             	lea    0x1(%eax),%edx
  8012e3:	89 55 08             	mov    %edx,0x8(%ebp)
  8012e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012e9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012ec:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012ef:	8a 12                	mov    (%edx),%dl
  8012f1:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012f3:	ff 4d 10             	decl   0x10(%ebp)
  8012f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012fa:	74 09                	je     801305 <strlcpy+0x3c>
  8012fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ff:	8a 00                	mov    (%eax),%al
  801301:	84 c0                	test   %al,%al
  801303:	75 d8                	jne    8012dd <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801305:	8b 45 08             	mov    0x8(%ebp),%eax
  801308:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80130b:	8b 55 08             	mov    0x8(%ebp),%edx
  80130e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801311:	29 c2                	sub    %eax,%edx
  801313:	89 d0                	mov    %edx,%eax
}
  801315:	c9                   	leave  
  801316:	c3                   	ret    

00801317 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801317:	55                   	push   %ebp
  801318:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80131a:	eb 06                	jmp    801322 <strcmp+0xb>
		p++, q++;
  80131c:	ff 45 08             	incl   0x8(%ebp)
  80131f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801322:	8b 45 08             	mov    0x8(%ebp),%eax
  801325:	8a 00                	mov    (%eax),%al
  801327:	84 c0                	test   %al,%al
  801329:	74 0e                	je     801339 <strcmp+0x22>
  80132b:	8b 45 08             	mov    0x8(%ebp),%eax
  80132e:	8a 10                	mov    (%eax),%dl
  801330:	8b 45 0c             	mov    0xc(%ebp),%eax
  801333:	8a 00                	mov    (%eax),%al
  801335:	38 c2                	cmp    %al,%dl
  801337:	74 e3                	je     80131c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801339:	8b 45 08             	mov    0x8(%ebp),%eax
  80133c:	8a 00                	mov    (%eax),%al
  80133e:	0f b6 d0             	movzbl %al,%edx
  801341:	8b 45 0c             	mov    0xc(%ebp),%eax
  801344:	8a 00                	mov    (%eax),%al
  801346:	0f b6 c0             	movzbl %al,%eax
  801349:	29 c2                	sub    %eax,%edx
  80134b:	89 d0                	mov    %edx,%eax
}
  80134d:	5d                   	pop    %ebp
  80134e:	c3                   	ret    

0080134f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80134f:	55                   	push   %ebp
  801350:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801352:	eb 09                	jmp    80135d <strncmp+0xe>
		n--, p++, q++;
  801354:	ff 4d 10             	decl   0x10(%ebp)
  801357:	ff 45 08             	incl   0x8(%ebp)
  80135a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80135d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801361:	74 17                	je     80137a <strncmp+0x2b>
  801363:	8b 45 08             	mov    0x8(%ebp),%eax
  801366:	8a 00                	mov    (%eax),%al
  801368:	84 c0                	test   %al,%al
  80136a:	74 0e                	je     80137a <strncmp+0x2b>
  80136c:	8b 45 08             	mov    0x8(%ebp),%eax
  80136f:	8a 10                	mov    (%eax),%dl
  801371:	8b 45 0c             	mov    0xc(%ebp),%eax
  801374:	8a 00                	mov    (%eax),%al
  801376:	38 c2                	cmp    %al,%dl
  801378:	74 da                	je     801354 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80137a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80137e:	75 07                	jne    801387 <strncmp+0x38>
		return 0;
  801380:	b8 00 00 00 00       	mov    $0x0,%eax
  801385:	eb 14                	jmp    80139b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801387:	8b 45 08             	mov    0x8(%ebp),%eax
  80138a:	8a 00                	mov    (%eax),%al
  80138c:	0f b6 d0             	movzbl %al,%edx
  80138f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	0f b6 c0             	movzbl %al,%eax
  801397:	29 c2                	sub    %eax,%edx
  801399:	89 d0                	mov    %edx,%eax
}
  80139b:	5d                   	pop    %ebp
  80139c:	c3                   	ret    

0080139d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80139d:	55                   	push   %ebp
  80139e:	89 e5                	mov    %esp,%ebp
  8013a0:	83 ec 04             	sub    $0x4,%esp
  8013a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013a9:	eb 12                	jmp    8013bd <strchr+0x20>
		if (*s == c)
  8013ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ae:	8a 00                	mov    (%eax),%al
  8013b0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013b3:	75 05                	jne    8013ba <strchr+0x1d>
			return (char *) s;
  8013b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b8:	eb 11                	jmp    8013cb <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013ba:	ff 45 08             	incl   0x8(%ebp)
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	84 c0                	test   %al,%al
  8013c4:	75 e5                	jne    8013ab <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013c6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
  8013d0:	83 ec 04             	sub    $0x4,%esp
  8013d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013d9:	eb 0d                	jmp    8013e8 <strfind+0x1b>
		if (*s == c)
  8013db:	8b 45 08             	mov    0x8(%ebp),%eax
  8013de:	8a 00                	mov    (%eax),%al
  8013e0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013e3:	74 0e                	je     8013f3 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013e5:	ff 45 08             	incl   0x8(%ebp)
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	8a 00                	mov    (%eax),%al
  8013ed:	84 c0                	test   %al,%al
  8013ef:	75 ea                	jne    8013db <strfind+0xe>
  8013f1:	eb 01                	jmp    8013f4 <strfind+0x27>
		if (*s == c)
			break;
  8013f3:	90                   	nop
	return (char *) s;
  8013f4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013f7:	c9                   	leave  
  8013f8:	c3                   	ret    

008013f9 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013f9:	55                   	push   %ebp
  8013fa:	89 e5                	mov    %esp,%ebp
  8013fc:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801402:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801405:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801409:	76 63                	jbe    80146e <memset+0x75>
		uint64 data_block = c;
  80140b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140e:	99                   	cltd   
  80140f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801412:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801415:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801418:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80141b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80141f:	c1 e0 08             	shl    $0x8,%eax
  801422:	09 45 f0             	or     %eax,-0x10(%ebp)
  801425:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801428:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80142e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801432:	c1 e0 10             	shl    $0x10,%eax
  801435:	09 45 f0             	or     %eax,-0x10(%ebp)
  801438:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80143b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80143e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801441:	89 c2                	mov    %eax,%edx
  801443:	b8 00 00 00 00       	mov    $0x0,%eax
  801448:	09 45 f0             	or     %eax,-0x10(%ebp)
  80144b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80144e:	eb 18                	jmp    801468 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801450:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801453:	8d 41 08             	lea    0x8(%ecx),%eax
  801456:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801459:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80145c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145f:	89 01                	mov    %eax,(%ecx)
  801461:	89 51 04             	mov    %edx,0x4(%ecx)
  801464:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801468:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80146c:	77 e2                	ja     801450 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80146e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801472:	74 23                	je     801497 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801474:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801477:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80147a:	eb 0e                	jmp    80148a <memset+0x91>
			*p8++ = (uint8)c;
  80147c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147f:	8d 50 01             	lea    0x1(%eax),%edx
  801482:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801485:	8b 55 0c             	mov    0xc(%ebp),%edx
  801488:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80148a:	8b 45 10             	mov    0x10(%ebp),%eax
  80148d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801490:	89 55 10             	mov    %edx,0x10(%ebp)
  801493:	85 c0                	test   %eax,%eax
  801495:	75 e5                	jne    80147c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80149a:	c9                   	leave  
  80149b:	c3                   	ret    

0080149c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80149c:	55                   	push   %ebp
  80149d:	89 e5                	mov    %esp,%ebp
  80149f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8014a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8014a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014ae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014b2:	76 24                	jbe    8014d8 <memcpy+0x3c>
		while(n >= 8){
  8014b4:	eb 1c                	jmp    8014d2 <memcpy+0x36>
			*d64 = *s64;
  8014b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014b9:	8b 50 04             	mov    0x4(%eax),%edx
  8014bc:	8b 00                	mov    (%eax),%eax
  8014be:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014c1:	89 01                	mov    %eax,(%ecx)
  8014c3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014c6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014ca:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014ce:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014d2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014d6:	77 de                	ja     8014b6 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014dc:	74 31                	je     80150f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014ea:	eb 16                	jmp    801502 <memcpy+0x66>
			*d8++ = *s8++;
  8014ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014ef:	8d 50 01             	lea    0x1(%eax),%edx
  8014f2:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014fb:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014fe:	8a 12                	mov    (%edx),%dl
  801500:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801502:	8b 45 10             	mov    0x10(%ebp),%eax
  801505:	8d 50 ff             	lea    -0x1(%eax),%edx
  801508:	89 55 10             	mov    %edx,0x10(%ebp)
  80150b:	85 c0                	test   %eax,%eax
  80150d:	75 dd                	jne    8014ec <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801512:	c9                   	leave  
  801513:	c3                   	ret    

00801514 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801514:	55                   	push   %ebp
  801515:	89 e5                	mov    %esp,%ebp
  801517:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80151a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801520:	8b 45 08             	mov    0x8(%ebp),%eax
  801523:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801526:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801529:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80152c:	73 50                	jae    80157e <memmove+0x6a>
  80152e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801531:	8b 45 10             	mov    0x10(%ebp),%eax
  801534:	01 d0                	add    %edx,%eax
  801536:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801539:	76 43                	jbe    80157e <memmove+0x6a>
		s += n;
  80153b:	8b 45 10             	mov    0x10(%ebp),%eax
  80153e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801541:	8b 45 10             	mov    0x10(%ebp),%eax
  801544:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801547:	eb 10                	jmp    801559 <memmove+0x45>
			*--d = *--s;
  801549:	ff 4d f8             	decl   -0x8(%ebp)
  80154c:	ff 4d fc             	decl   -0x4(%ebp)
  80154f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801552:	8a 10                	mov    (%eax),%dl
  801554:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801557:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801559:	8b 45 10             	mov    0x10(%ebp),%eax
  80155c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80155f:	89 55 10             	mov    %edx,0x10(%ebp)
  801562:	85 c0                	test   %eax,%eax
  801564:	75 e3                	jne    801549 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801566:	eb 23                	jmp    80158b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801568:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80156b:	8d 50 01             	lea    0x1(%eax),%edx
  80156e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801571:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801574:	8d 4a 01             	lea    0x1(%edx),%ecx
  801577:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80157a:	8a 12                	mov    (%edx),%dl
  80157c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80157e:	8b 45 10             	mov    0x10(%ebp),%eax
  801581:	8d 50 ff             	lea    -0x1(%eax),%edx
  801584:	89 55 10             	mov    %edx,0x10(%ebp)
  801587:	85 c0                	test   %eax,%eax
  801589:	75 dd                	jne    801568 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80158b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
  801593:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801596:	8b 45 08             	mov    0x8(%ebp),%eax
  801599:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80159c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8015a2:	eb 2a                	jmp    8015ce <memcmp+0x3e>
		if (*s1 != *s2)
  8015a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a7:	8a 10                	mov    (%eax),%dl
  8015a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ac:	8a 00                	mov    (%eax),%al
  8015ae:	38 c2                	cmp    %al,%dl
  8015b0:	74 16                	je     8015c8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015b5:	8a 00                	mov    (%eax),%al
  8015b7:	0f b6 d0             	movzbl %al,%edx
  8015ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	0f b6 c0             	movzbl %al,%eax
  8015c2:	29 c2                	sub    %eax,%edx
  8015c4:	89 d0                	mov    %edx,%eax
  8015c6:	eb 18                	jmp    8015e0 <memcmp+0x50>
		s1++, s2++;
  8015c8:	ff 45 fc             	incl   -0x4(%ebp)
  8015cb:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d4:	89 55 10             	mov    %edx,0x10(%ebp)
  8015d7:	85 c0                	test   %eax,%eax
  8015d9:	75 c9                	jne    8015a4 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015db:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
  8015e5:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8015eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ee:	01 d0                	add    %edx,%eax
  8015f0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015f3:	eb 15                	jmp    80160a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f8:	8a 00                	mov    (%eax),%al
  8015fa:	0f b6 d0             	movzbl %al,%edx
  8015fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801600:	0f b6 c0             	movzbl %al,%eax
  801603:	39 c2                	cmp    %eax,%edx
  801605:	74 0d                	je     801614 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801607:	ff 45 08             	incl   0x8(%ebp)
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
  80160d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801610:	72 e3                	jb     8015f5 <memfind+0x13>
  801612:	eb 01                	jmp    801615 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801614:	90                   	nop
	return (void *) s;
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801618:	c9                   	leave  
  801619:	c3                   	ret    

0080161a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80161a:	55                   	push   %ebp
  80161b:	89 e5                	mov    %esp,%ebp
  80161d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801620:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801627:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80162e:	eb 03                	jmp    801633 <strtol+0x19>
		s++;
  801630:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	8a 00                	mov    (%eax),%al
  801638:	3c 20                	cmp    $0x20,%al
  80163a:	74 f4                	je     801630 <strtol+0x16>
  80163c:	8b 45 08             	mov    0x8(%ebp),%eax
  80163f:	8a 00                	mov    (%eax),%al
  801641:	3c 09                	cmp    $0x9,%al
  801643:	74 eb                	je     801630 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	8a 00                	mov    (%eax),%al
  80164a:	3c 2b                	cmp    $0x2b,%al
  80164c:	75 05                	jne    801653 <strtol+0x39>
		s++;
  80164e:	ff 45 08             	incl   0x8(%ebp)
  801651:	eb 13                	jmp    801666 <strtol+0x4c>
	else if (*s == '-')
  801653:	8b 45 08             	mov    0x8(%ebp),%eax
  801656:	8a 00                	mov    (%eax),%al
  801658:	3c 2d                	cmp    $0x2d,%al
  80165a:	75 0a                	jne    801666 <strtol+0x4c>
		s++, neg = 1;
  80165c:	ff 45 08             	incl   0x8(%ebp)
  80165f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801666:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80166a:	74 06                	je     801672 <strtol+0x58>
  80166c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801670:	75 20                	jne    801692 <strtol+0x78>
  801672:	8b 45 08             	mov    0x8(%ebp),%eax
  801675:	8a 00                	mov    (%eax),%al
  801677:	3c 30                	cmp    $0x30,%al
  801679:	75 17                	jne    801692 <strtol+0x78>
  80167b:	8b 45 08             	mov    0x8(%ebp),%eax
  80167e:	40                   	inc    %eax
  80167f:	8a 00                	mov    (%eax),%al
  801681:	3c 78                	cmp    $0x78,%al
  801683:	75 0d                	jne    801692 <strtol+0x78>
		s += 2, base = 16;
  801685:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801689:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801690:	eb 28                	jmp    8016ba <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801692:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801696:	75 15                	jne    8016ad <strtol+0x93>
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	8a 00                	mov    (%eax),%al
  80169d:	3c 30                	cmp    $0x30,%al
  80169f:	75 0c                	jne    8016ad <strtol+0x93>
		s++, base = 8;
  8016a1:	ff 45 08             	incl   0x8(%ebp)
  8016a4:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8016ab:	eb 0d                	jmp    8016ba <strtol+0xa0>
	else if (base == 0)
  8016ad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016b1:	75 07                	jne    8016ba <strtol+0xa0>
		base = 10;
  8016b3:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	8a 00                	mov    (%eax),%al
  8016bf:	3c 2f                	cmp    $0x2f,%al
  8016c1:	7e 19                	jle    8016dc <strtol+0xc2>
  8016c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c6:	8a 00                	mov    (%eax),%al
  8016c8:	3c 39                	cmp    $0x39,%al
  8016ca:	7f 10                	jg     8016dc <strtol+0xc2>
			dig = *s - '0';
  8016cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cf:	8a 00                	mov    (%eax),%al
  8016d1:	0f be c0             	movsbl %al,%eax
  8016d4:	83 e8 30             	sub    $0x30,%eax
  8016d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016da:	eb 42                	jmp    80171e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016df:	8a 00                	mov    (%eax),%al
  8016e1:	3c 60                	cmp    $0x60,%al
  8016e3:	7e 19                	jle    8016fe <strtol+0xe4>
  8016e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e8:	8a 00                	mov    (%eax),%al
  8016ea:	3c 7a                	cmp    $0x7a,%al
  8016ec:	7f 10                	jg     8016fe <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f1:	8a 00                	mov    (%eax),%al
  8016f3:	0f be c0             	movsbl %al,%eax
  8016f6:	83 e8 57             	sub    $0x57,%eax
  8016f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016fc:	eb 20                	jmp    80171e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801701:	8a 00                	mov    (%eax),%al
  801703:	3c 40                	cmp    $0x40,%al
  801705:	7e 39                	jle    801740 <strtol+0x126>
  801707:	8b 45 08             	mov    0x8(%ebp),%eax
  80170a:	8a 00                	mov    (%eax),%al
  80170c:	3c 5a                	cmp    $0x5a,%al
  80170e:	7f 30                	jg     801740 <strtol+0x126>
			dig = *s - 'A' + 10;
  801710:	8b 45 08             	mov    0x8(%ebp),%eax
  801713:	8a 00                	mov    (%eax),%al
  801715:	0f be c0             	movsbl %al,%eax
  801718:	83 e8 37             	sub    $0x37,%eax
  80171b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80171e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801721:	3b 45 10             	cmp    0x10(%ebp),%eax
  801724:	7d 19                	jge    80173f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801726:	ff 45 08             	incl   0x8(%ebp)
  801729:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801730:	89 c2                	mov    %eax,%edx
  801732:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801735:	01 d0                	add    %edx,%eax
  801737:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80173a:	e9 7b ff ff ff       	jmp    8016ba <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80173f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801740:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801744:	74 08                	je     80174e <strtol+0x134>
		*endptr = (char *) s;
  801746:	8b 45 0c             	mov    0xc(%ebp),%eax
  801749:	8b 55 08             	mov    0x8(%ebp),%edx
  80174c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80174e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801752:	74 07                	je     80175b <strtol+0x141>
  801754:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801757:	f7 d8                	neg    %eax
  801759:	eb 03                	jmp    80175e <strtol+0x144>
  80175b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80175e:	c9                   	leave  
  80175f:	c3                   	ret    

00801760 <ltostr>:

void
ltostr(long value, char *str)
{
  801760:	55                   	push   %ebp
  801761:	89 e5                	mov    %esp,%ebp
  801763:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801766:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80176d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801774:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801778:	79 13                	jns    80178d <ltostr+0x2d>
	{
		neg = 1;
  80177a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801781:	8b 45 0c             	mov    0xc(%ebp),%eax
  801784:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801787:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80178a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80178d:	8b 45 08             	mov    0x8(%ebp),%eax
  801790:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801795:	99                   	cltd   
  801796:	f7 f9                	idiv   %ecx
  801798:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80179b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80179e:	8d 50 01             	lea    0x1(%eax),%edx
  8017a1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017a4:	89 c2                	mov    %eax,%edx
  8017a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a9:	01 d0                	add    %edx,%eax
  8017ab:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017ae:	83 c2 30             	add    $0x30,%edx
  8017b1:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017b3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017b6:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017bb:	f7 e9                	imul   %ecx
  8017bd:	c1 fa 02             	sar    $0x2,%edx
  8017c0:	89 c8                	mov    %ecx,%eax
  8017c2:	c1 f8 1f             	sar    $0x1f,%eax
  8017c5:	29 c2                	sub    %eax,%edx
  8017c7:	89 d0                	mov    %edx,%eax
  8017c9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017cc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017d0:	75 bb                	jne    80178d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017d2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017dc:	48                   	dec    %eax
  8017dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017e0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017e4:	74 3d                	je     801823 <ltostr+0xc3>
		start = 1 ;
  8017e6:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017ed:	eb 34                	jmp    801823 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017ef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f5:	01 d0                	add    %edx,%eax
  8017f7:	8a 00                	mov    (%eax),%al
  8017f9:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801802:	01 c2                	add    %eax,%edx
  801804:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801807:	8b 45 0c             	mov    0xc(%ebp),%eax
  80180a:	01 c8                	add    %ecx,%eax
  80180c:	8a 00                	mov    (%eax),%al
  80180e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801810:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801813:	8b 45 0c             	mov    0xc(%ebp),%eax
  801816:	01 c2                	add    %eax,%edx
  801818:	8a 45 eb             	mov    -0x15(%ebp),%al
  80181b:	88 02                	mov    %al,(%edx)
		start++ ;
  80181d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801820:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801823:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801826:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801829:	7c c4                	jl     8017ef <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80182b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80182e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801831:	01 d0                	add    %edx,%eax
  801833:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801836:	90                   	nop
  801837:	c9                   	leave  
  801838:	c3                   	ret    

00801839 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801839:	55                   	push   %ebp
  80183a:	89 e5                	mov    %esp,%ebp
  80183c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80183f:	ff 75 08             	pushl  0x8(%ebp)
  801842:	e8 c4 f9 ff ff       	call   80120b <strlen>
  801847:	83 c4 04             	add    $0x4,%esp
  80184a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80184d:	ff 75 0c             	pushl  0xc(%ebp)
  801850:	e8 b6 f9 ff ff       	call   80120b <strlen>
  801855:	83 c4 04             	add    $0x4,%esp
  801858:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80185b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801862:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801869:	eb 17                	jmp    801882 <strcconcat+0x49>
		final[s] = str1[s] ;
  80186b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80186e:	8b 45 10             	mov    0x10(%ebp),%eax
  801871:	01 c2                	add    %eax,%edx
  801873:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801876:	8b 45 08             	mov    0x8(%ebp),%eax
  801879:	01 c8                	add    %ecx,%eax
  80187b:	8a 00                	mov    (%eax),%al
  80187d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80187f:	ff 45 fc             	incl   -0x4(%ebp)
  801882:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801885:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801888:	7c e1                	jl     80186b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80188a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801891:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801898:	eb 1f                	jmp    8018b9 <strcconcat+0x80>
		final[s++] = str2[i] ;
  80189a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80189d:	8d 50 01             	lea    0x1(%eax),%edx
  8018a0:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8018a3:	89 c2                	mov    %eax,%edx
  8018a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a8:	01 c2                	add    %eax,%edx
  8018aa:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b0:	01 c8                	add    %ecx,%eax
  8018b2:	8a 00                	mov    (%eax),%al
  8018b4:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018b6:	ff 45 f8             	incl   -0x8(%ebp)
  8018b9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018bc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018bf:	7c d9                	jl     80189a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018c1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c7:	01 d0                	add    %edx,%eax
  8018c9:	c6 00 00             	movb   $0x0,(%eax)
}
  8018cc:	90                   	nop
  8018cd:	c9                   	leave  
  8018ce:	c3                   	ret    

008018cf <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018cf:	55                   	push   %ebp
  8018d0:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018db:	8b 45 14             	mov    0x14(%ebp),%eax
  8018de:	8b 00                	mov    (%eax),%eax
  8018e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ea:	01 d0                	add    %edx,%eax
  8018ec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018f2:	eb 0c                	jmp    801900 <strsplit+0x31>
			*string++ = 0;
  8018f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f7:	8d 50 01             	lea    0x1(%eax),%edx
  8018fa:	89 55 08             	mov    %edx,0x8(%ebp)
  8018fd:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	8a 00                	mov    (%eax),%al
  801905:	84 c0                	test   %al,%al
  801907:	74 18                	je     801921 <strsplit+0x52>
  801909:	8b 45 08             	mov    0x8(%ebp),%eax
  80190c:	8a 00                	mov    (%eax),%al
  80190e:	0f be c0             	movsbl %al,%eax
  801911:	50                   	push   %eax
  801912:	ff 75 0c             	pushl  0xc(%ebp)
  801915:	e8 83 fa ff ff       	call   80139d <strchr>
  80191a:	83 c4 08             	add    $0x8,%esp
  80191d:	85 c0                	test   %eax,%eax
  80191f:	75 d3                	jne    8018f4 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801921:	8b 45 08             	mov    0x8(%ebp),%eax
  801924:	8a 00                	mov    (%eax),%al
  801926:	84 c0                	test   %al,%al
  801928:	74 5a                	je     801984 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80192a:	8b 45 14             	mov    0x14(%ebp),%eax
  80192d:	8b 00                	mov    (%eax),%eax
  80192f:	83 f8 0f             	cmp    $0xf,%eax
  801932:	75 07                	jne    80193b <strsplit+0x6c>
		{
			return 0;
  801934:	b8 00 00 00 00       	mov    $0x0,%eax
  801939:	eb 66                	jmp    8019a1 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80193b:	8b 45 14             	mov    0x14(%ebp),%eax
  80193e:	8b 00                	mov    (%eax),%eax
  801940:	8d 48 01             	lea    0x1(%eax),%ecx
  801943:	8b 55 14             	mov    0x14(%ebp),%edx
  801946:	89 0a                	mov    %ecx,(%edx)
  801948:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80194f:	8b 45 10             	mov    0x10(%ebp),%eax
  801952:	01 c2                	add    %eax,%edx
  801954:	8b 45 08             	mov    0x8(%ebp),%eax
  801957:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801959:	eb 03                	jmp    80195e <strsplit+0x8f>
			string++;
  80195b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80195e:	8b 45 08             	mov    0x8(%ebp),%eax
  801961:	8a 00                	mov    (%eax),%al
  801963:	84 c0                	test   %al,%al
  801965:	74 8b                	je     8018f2 <strsplit+0x23>
  801967:	8b 45 08             	mov    0x8(%ebp),%eax
  80196a:	8a 00                	mov    (%eax),%al
  80196c:	0f be c0             	movsbl %al,%eax
  80196f:	50                   	push   %eax
  801970:	ff 75 0c             	pushl  0xc(%ebp)
  801973:	e8 25 fa ff ff       	call   80139d <strchr>
  801978:	83 c4 08             	add    $0x8,%esp
  80197b:	85 c0                	test   %eax,%eax
  80197d:	74 dc                	je     80195b <strsplit+0x8c>
			string++;
	}
  80197f:	e9 6e ff ff ff       	jmp    8018f2 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801984:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801985:	8b 45 14             	mov    0x14(%ebp),%eax
  801988:	8b 00                	mov    (%eax),%eax
  80198a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801991:	8b 45 10             	mov    0x10(%ebp),%eax
  801994:	01 d0                	add    %edx,%eax
  801996:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80199c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8019a1:	c9                   	leave  
  8019a2:	c3                   	ret    

008019a3 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8019a3:	55                   	push   %ebp
  8019a4:	89 e5                	mov    %esp,%ebp
  8019a6:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8019a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ac:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019b6:	eb 4a                	jmp    801a02 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019b8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019be:	01 c2                	add    %eax,%edx
  8019c0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c6:	01 c8                	add    %ecx,%eax
  8019c8:	8a 00                	mov    (%eax),%al
  8019ca:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d2:	01 d0                	add    %edx,%eax
  8019d4:	8a 00                	mov    (%eax),%al
  8019d6:	3c 40                	cmp    $0x40,%al
  8019d8:	7e 25                	jle    8019ff <str2lower+0x5c>
  8019da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e0:	01 d0                	add    %edx,%eax
  8019e2:	8a 00                	mov    (%eax),%al
  8019e4:	3c 5a                	cmp    $0x5a,%al
  8019e6:	7f 17                	jg     8019ff <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ee:	01 d0                	add    %edx,%eax
  8019f0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8019f6:	01 ca                	add    %ecx,%edx
  8019f8:	8a 12                	mov    (%edx),%dl
  8019fa:	83 c2 20             	add    $0x20,%edx
  8019fd:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019ff:	ff 45 fc             	incl   -0x4(%ebp)
  801a02:	ff 75 0c             	pushl  0xc(%ebp)
  801a05:	e8 01 f8 ff ff       	call   80120b <strlen>
  801a0a:	83 c4 04             	add    $0x4,%esp
  801a0d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a10:	7f a6                	jg     8019b8 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a12:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a15:	c9                   	leave  
  801a16:	c3                   	ret    

00801a17 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801a17:	55                   	push   %ebp
  801a18:	89 e5                	mov    %esp,%ebp
  801a1a:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a1d:	a1 10 40 80 00       	mov    0x804010,%eax
  801a22:	85 c0                	test   %eax,%eax
  801a24:	74 2d                	je     801a53 <uheap_init+0x3c>
	{
		buddy_init();
  801a26:	e8 3c 0d 00 00       	call   802767 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a2b:	e8 e6 0b 00 00       	call   802616 <sys_get_uheap_strategy>
  801a30:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801a35:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801a3c:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a3f:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801a46:	00 00 80 
		__firstTimeFlag = 0;
  801a49:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801a50:	00 00 00 
	}
}
  801a53:	90                   	nop
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
  801a59:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801a62:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a65:	05 00 00 00 80       	add    $0x80000000,%eax
  801a6a:	c1 e8 0c             	shr    $0xc,%eax
  801a6d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801a70:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a73:	c9                   	leave  
  801a74:	c3                   	ret    

00801a75 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801a75:	55                   	push   %ebp
  801a76:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	05 00 00 08 00       	add    $0x80000,%eax
  801a80:	c1 e0 0c             	shl    $0xc,%eax
}
  801a83:	5d                   	pop    %ebp
  801a84:	c3                   	ret    

00801a85 <uremgap>:

void uremgap(uint32 curgap)
{
  801a85:	55                   	push   %ebp
  801a86:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a92:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801a97:	74 1d                	je     801ab6 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801a99:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aa3:	8b 55 08             	mov    0x8(%ebp),%edx
  801aa6:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801aad:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801ab4:	eb 0f                	jmp    801ac5 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab9:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac0:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801ac5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801acf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ad4:	74 1d                	je     801af3 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad9:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ae0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ae3:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801aea:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801af1:	eb 0f                	jmp    801b02 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
  801af6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801afd:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801b02:	8b 45 08             	mov    0x8(%ebp),%eax
  801b05:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801b0c:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801b10:	8b 45 08             	mov    0x8(%ebp),%eax
  801b13:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801b1a:	00 00 00 a0 
}
  801b1e:	90                   	nop
  801b1f:	5d                   	pop    %ebp
  801b20:	c3                   	ret    

00801b21 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801b21:	55                   	push   %ebp
  801b22:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801b24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b27:	8b 55 08             	mov    0x8(%ebp),%edx
  801b2a:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801b31:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801b38:	75 1a                	jne    801b54 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801b3a:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801b40:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b43:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801b4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b4d:	a3 08 40 80 00       	mov    %eax,0x804008
  801b52:	eb 21                	jmp    801b75 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b61:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801b68:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801b75:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b78:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b7f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b84:	74 16                	je     801b9c <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801b86:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b89:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b90:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b93:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801b9a:	eb 08                	jmp    801ba4 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801b9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b9f:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801ba4:	90                   	nop
  801ba5:	5d                   	pop    %ebp
  801ba6:	c3                   	ret    

00801ba7 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ba7:	55                   	push   %ebp
  801ba8:	89 e5                	mov    %esp,%ebp
  801baa:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801bad:	83 ec 0c             	sub    $0xc,%esp
  801bb0:	68 00 10 00 00       	push   $0x1000
  801bb5:	e8 6a 00 00 00       	call   801c24 <malloc>
  801bba:	83 c4 10             	add    $0x10,%esp
  801bbd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801bc0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bc4:	75 07                	jne    801bcd <create_buddy_space+0x26>
  801bc6:	b8 00 00 00 00       	mov    $0x0,%eax
  801bcb:	eb 22                	jmp    801bef <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801bcd:	83 ec 0c             	sub    $0xc,%esp
  801bd0:	ff 75 f4             	pushl  -0xc(%ebp)
  801bd3:	e8 7e fe ff ff       	call   801a56 <ugetindex>
  801bd8:	83 c4 10             	add    $0x10,%esp
  801bdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801bde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be1:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801be8:	01 00 00 00 
	return va;
  801bec:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801bef:	c9                   	leave  
  801bf0:	c3                   	ret    

00801bf1 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801bf1:	55                   	push   %ebp
  801bf2:	89 e5                	mov    %esp,%ebp
  801bf4:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801bf7:	ff 75 08             	pushl  0x8(%ebp)
  801bfa:	e8 57 fe ff ff       	call   801a56 <ugetindex>
  801bff:	83 c4 04             	add    $0x4,%esp
  801c02:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801c05:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c08:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801c0f:	00 00 00 00 
	free(va);
  801c13:	83 ec 0c             	sub    $0xc,%esp
  801c16:	ff 75 08             	pushl  0x8(%ebp)
  801c19:	e8 50 02 00 00       	call   801e6e <free>
  801c1e:	83 c4 10             	add    $0x10,%esp
}
  801c21:	90                   	nop
  801c22:	c9                   	leave  
  801c23:	c3                   	ret    

00801c24 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801c24:	55                   	push   %ebp
  801c25:	89 e5                	mov    %esp,%ebp
  801c27:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c2a:	e8 e8 fd ff ff       	call   801a17 <uheap_init>
	if (size == 0) return NULL ;
  801c2f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c33:	75 0a                	jne    801c3f <malloc+0x1b>
  801c35:	b8 00 00 00 00       	mov    $0x0,%eax
  801c3a:	e9 2d 02 00 00       	jmp    801e6c <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c42:	83 c0 0a             	add    $0xa,%eax
  801c45:	3d 00 08 00 00       	cmp    $0x800,%eax
  801c4a:	77 13                	ja     801c5f <malloc+0x3b>
  801c4c:	83 ec 0c             	sub    $0xc,%esp
  801c4f:	ff 75 08             	pushl  0x8(%ebp)
  801c52:	e8 ca 0b 00 00       	call   802821 <alloc_block>
  801c57:	83 c4 10             	add    $0x10,%esp
  801c5a:	e9 0d 02 00 00       	jmp    801e6c <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801c5f:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801c66:	8b 55 08             	mov    0x8(%ebp),%edx
  801c69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c6c:	01 d0                	add    %edx,%eax
  801c6e:	48                   	dec    %eax
  801c6f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c72:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c75:	ba 00 00 00 00       	mov    $0x0,%edx
  801c7a:	f7 75 ec             	divl   -0x14(%ebp)
  801c7d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c80:	29 d0                	sub    %edx,%eax
  801c82:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801c85:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801c8c:	76 0a                	jbe    801c98 <malloc+0x74>
  801c8e:	b8 00 00 00 00       	mov    $0x0,%eax
  801c93:	e9 d4 01 00 00       	jmp    801e6c <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801c98:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801c9f:	a1 08 40 80 00       	mov    0x804008,%eax
  801ca4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ca7:	eb 4b                	jmp    801cf4 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801ca9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cac:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cb3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cb6:	75 08                	jne    801cc0 <malloc+0x9c>
			mx = cur;
  801cb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801cbe:	eb 3d                	jmp    801cfd <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801cc0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801cc7:	74 18                	je     801ce1 <malloc+0xbd>
  801cc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ccc:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cdd:	39 c2                	cmp    %eax,%edx
  801cdf:	73 06                	jae    801ce7 <malloc+0xc3>
  801ce1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ce7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cea:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cf1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801cf4:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801cfb:	75 ac                	jne    801ca9 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801cfd:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d04:	0f 84 a3 00 00 00    	je     801dad <malloc+0x189>
  801d0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d14:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d17:	0f 86 90 00 00 00    	jbe    801dad <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801d1d:	83 ec 0c             	sub    $0xc,%esp
  801d20:	ff 75 f0             	pushl  -0x10(%ebp)
  801d23:	e8 4d fd ff ff       	call   801a75 <ugetaddr>
  801d28:	83 c4 10             	add    $0x10,%esp
  801d2b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801d2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d31:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d38:	2b 45 08             	sub    0x8(%ebp),%eax
  801d3b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d41:	c1 e8 0c             	shr    $0xc,%eax
  801d44:	89 c2                	mov    %eax,%edx
  801d46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d49:	01 d0                	add    %edx,%eax
  801d4b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801d4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d51:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801d58:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801d5b:	83 ec 0c             	sub    $0xc,%esp
  801d5e:	ff 75 f0             	pushl  -0x10(%ebp)
  801d61:	e8 1f fd ff ff       	call   801a85 <uremgap>
  801d66:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801d69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6c:	8b 55 08             	mov    0x8(%ebp),%edx
  801d6f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801d76:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d79:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d7c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801d83:	83 ec 08             	sub    $0x8,%esp
  801d86:	ff 75 dc             	pushl  -0x24(%ebp)
  801d89:	ff 75 d8             	pushl  -0x28(%ebp)
  801d8c:	e8 90 fd ff ff       	call   801b21 <uaddgap>
  801d91:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801d94:	83 ec 08             	sub    $0x8,%esp
  801d97:	ff 75 08             	pushl  0x8(%ebp)
  801d9a:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d9d:	e8 a9 09 00 00       	call   80274b <sys_allocate_user_mem>
  801da2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801da5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801da8:	e9 bf 00 00 00       	jmp    801e6c <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801dad:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801db4:	74 51                	je     801e07 <malloc+0x1e3>
  801db6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dc0:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dc3:	75 42                	jne    801e07 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801dc5:	83 ec 0c             	sub    $0xc,%esp
  801dc8:	ff 75 f0             	pushl  -0x10(%ebp)
  801dcb:	e8 a5 fc ff ff       	call   801a75 <ugetaddr>
  801dd0:	83 c4 10             	add    $0x10,%esp
  801dd3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801dd6:	83 ec 0c             	sub    $0xc,%esp
  801dd9:	ff 75 f0             	pushl  -0x10(%ebp)
  801ddc:	e8 a4 fc ff ff       	call   801a85 <uremgap>
  801de1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801de4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de7:	8b 55 08             	mov    0x8(%ebp),%edx
  801dea:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801df1:	83 ec 08             	sub    $0x8,%esp
  801df4:	ff 75 08             	pushl  0x8(%ebp)
  801df7:	ff 75 d4             	pushl  -0x2c(%ebp)
  801dfa:	e8 4c 09 00 00       	call   80274b <sys_allocate_user_mem>
  801dff:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e02:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e05:	eb 65                	jmp    801e6c <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801e07:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e0c:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e11:	29 c2                	sub    %eax,%edx
  801e13:	89 d0                	mov    %edx,%eax
  801e15:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e18:	73 07                	jae    801e21 <malloc+0x1fd>
  801e1a:	b8 00 00 00 00       	mov    $0x0,%eax
  801e1f:	eb 4b                	jmp    801e6c <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801e21:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e26:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801e29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e2c:	83 ec 0c             	sub    $0xc,%esp
  801e2f:	50                   	push   %eax
  801e30:	e8 21 fc ff ff       	call   801a56 <ugetindex>
  801e35:	83 c4 10             	add    $0x10,%esp
  801e38:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801e3b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e3e:	8b 55 08             	mov    0x8(%ebp),%edx
  801e41:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801e48:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e51:	01 d0                	add    %edx,%eax
  801e53:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801e58:	83 ec 08             	sub    $0x8,%esp
  801e5b:	ff 75 08             	pushl  0x8(%ebp)
  801e5e:	ff 75 d0             	pushl  -0x30(%ebp)
  801e61:	e8 e5 08 00 00       	call   80274b <sys_allocate_user_mem>
  801e66:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e69:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801e6c:	c9                   	leave  
  801e6d:	c3                   	ret    

00801e6e <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e6e:	55                   	push   %ebp
  801e6f:	89 e5                	mov    %esp,%ebp
  801e71:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e74:	8b 45 08             	mov    0x8(%ebp),%eax
  801e77:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801e7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e7d:	85 c0                	test   %eax,%eax
  801e7f:	0f 89 fd 01 00 00    	jns    802082 <free+0x214>
  801e85:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e8a:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801e8d:	0f 83 ef 01 00 00    	jae    802082 <free+0x214>
  801e93:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e97:	0f 84 e5 01 00 00    	je     802082 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801e9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ea0:	50                   	push   %eax
  801ea1:	e8 b0 fb ff ff       	call   801a56 <ugetindex>
  801ea6:	83 c4 04             	add    $0x4,%esp
  801ea9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801eac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eaf:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801eb6:	85 c0                	test   %eax,%eax
  801eb8:	74 13                	je     801ecd <free+0x5f>
		free_block(virtual_address);
  801eba:	83 ec 0c             	sub    $0xc,%esp
  801ebd:	ff 75 08             	pushl  0x8(%ebp)
  801ec0:	e8 12 0e 00 00       	call   802cd7 <free_block>
  801ec5:	83 c4 10             	add    $0x10,%esp
		return;
  801ec8:	e9 b9 01 00 00       	jmp    802086 <free+0x218>
	}
	uint32 size = usz[index];
  801ecd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ed0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ed7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801eda:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801edd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ee0:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ee7:	a1 08 40 80 00       	mov    0x804008,%eax
  801eec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eef:	eb 1b                	jmp    801f0c <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ef1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ef7:	73 1e                	jae    801f17 <free+0xa9>
  801ef9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801eff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f02:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f09:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f0c:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f13:	75 dc                	jne    801ef1 <free+0x83>
  801f15:	eb 01                	jmp    801f18 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801f17:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801f18:	83 ec 08             	sub    $0x8,%esp
  801f1b:	ff 75 e0             	pushl  -0x20(%ebp)
  801f1e:	ff 75 f0             	pushl  -0x10(%ebp)
  801f21:	e8 fb fb ff ff       	call   801b21 <uaddgap>
  801f26:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801f29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f33:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801f36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f39:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f40:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801f43:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801f4a:	74 55                	je     801fa1 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801f4c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f4f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f56:	c1 e8 0c             	shr    $0xc,%eax
  801f59:	89 c2                	mov    %eax,%edx
  801f5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f5e:	01 d0                	add    %edx,%eax
  801f60:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f63:	75 3c                	jne    801fa1 <free+0x133>
			usz[cur] += usz[nxt];
  801f65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f68:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801f6f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f72:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f79:	01 c2                	add    %eax,%edx
  801f7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f7e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801f85:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f88:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f8f:	00 00 00 00 
			uremgap(nxt);
  801f93:	83 ec 0c             	sub    $0xc,%esp
  801f96:	ff 75 dc             	pushl  -0x24(%ebp)
  801f99:	e8 e7 fa ff ff       	call   801a85 <uremgap>
  801f9e:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801fa1:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801fa8:	74 5b                	je     802005 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801faa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fad:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fb4:	c1 e8 0c             	shr    $0xc,%eax
  801fb7:	89 c2                	mov    %eax,%edx
  801fb9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fbc:	01 d0                	add    %edx,%eax
  801fbe:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fc1:	75 42                	jne    802005 <free+0x197>
			usz[prv] += usz[cur];
  801fc3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fc6:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801fcd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fd7:	01 c2                	add    %eax,%edx
  801fd9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fdc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801fe3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe6:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801fed:	00 00 00 00 
			uremgap(cur);
  801ff1:	83 ec 0c             	sub    $0xc,%esp
  801ff4:	ff 75 e0             	pushl  -0x20(%ebp)
  801ff7:	e8 89 fa ff ff       	call   801a85 <uremgap>
  801ffc:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801fff:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802002:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802005:	83 ec 08             	sub    $0x8,%esp
  802008:	ff 75 e4             	pushl  -0x1c(%ebp)
  80200b:	ff 75 ec             	pushl  -0x14(%ebp)
  80200e:	e8 1c 07 00 00       	call   80272f <sys_free_user_mem>
  802013:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802016:	eb 5c                	jmp    802074 <free+0x206>
		uint32 tmp = ULastGap;
  802018:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80201d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802020:	83 ec 0c             	sub    $0xc,%esp
  802023:	ff 75 d4             	pushl  -0x2c(%ebp)
  802026:	e8 4a fa ff ff       	call   801a75 <ugetaddr>
  80202b:	83 c4 10             	add    $0x10,%esp
  80202e:	89 c2                	mov    %eax,%edx
  802030:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802033:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80203a:	01 c2                	add    %eax,%edx
  80203c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802041:	39 c2                	cmp    %eax,%edx
  802043:	75 40                	jne    802085 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802045:	83 ec 0c             	sub    $0xc,%esp
  802048:	ff 75 d4             	pushl  -0x2c(%ebp)
  80204b:	e8 25 fa ff ff       	call   801a75 <ugetaddr>
  802050:	83 c4 10             	add    $0x10,%esp
  802053:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  802058:	83 ec 0c             	sub    $0xc,%esp
  80205b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80205e:	e8 22 fa ff ff       	call   801a85 <uremgap>
  802063:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802066:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802069:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802070:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802074:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802079:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80207e:	75 98                	jne    802018 <free+0x1aa>
  802080:	eb 04                	jmp    802086 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802082:	90                   	nop
  802083:	eb 01                	jmp    802086 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802085:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802086:	c9                   	leave  
  802087:	c3                   	ret    

00802088 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802088:	55                   	push   %ebp
  802089:	89 e5                	mov    %esp,%ebp
  80208b:	83 ec 38             	sub    $0x38,%esp
  80208e:	8b 45 10             	mov    0x10(%ebp),%eax
  802091:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802094:	e8 7e f9 ff ff       	call   801a17 <uheap_init>
	if (size == 0) return NULL ;
  802099:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80209d:	75 0a                	jne    8020a9 <smalloc+0x21>
  80209f:	b8 00 00 00 00       	mov    $0x0,%eax
  8020a4:	e9 87 00 00 00       	jmp    802130 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8020a9:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8020b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b6:	01 d0                	add    %edx,%eax
  8020b8:	48                   	dec    %eax
  8020b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8020c4:	f7 75 f4             	divl   -0xc(%ebp)
  8020c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ca:	29 d0                	sub    %edx,%eax
  8020cc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8020cf:	83 ec 0c             	sub    $0xc,%esp
  8020d2:	ff 75 ec             	pushl  -0x14(%ebp)
  8020d5:	e8 4a fb ff ff       	call   801c24 <malloc>
  8020da:	83 c4 10             	add    $0x10,%esp
  8020dd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8020e0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020e4:	75 07                	jne    8020ed <smalloc+0x65>
  8020e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8020eb:	eb 43                	jmp    802130 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8020ed:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8020f1:	ff 75 e8             	pushl  -0x18(%ebp)
  8020f4:	50                   	push   %eax
  8020f5:	ff 75 0c             	pushl  0xc(%ebp)
  8020f8:	ff 75 08             	pushl  0x8(%ebp)
  8020fb:	e8 eb 02 00 00       	call   8023eb <sys_create_shared_object>
  802100:	83 c4 10             	add    $0x10,%esp
  802103:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802106:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80210a:	74 0c                	je     802118 <smalloc+0x90>
  80210c:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802110:	74 06                	je     802118 <smalloc+0x90>
  802112:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802116:	75 15                	jne    80212d <smalloc+0xa5>
		free(va);
  802118:	83 ec 0c             	sub    $0xc,%esp
  80211b:	ff 75 e8             	pushl  -0x18(%ebp)
  80211e:	e8 4b fd ff ff       	call   801e6e <free>
  802123:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802126:	b8 00 00 00 00       	mov    $0x0,%eax
  80212b:	eb 03                	jmp    802130 <smalloc+0xa8>
	}
	return va;
  80212d:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802130:	c9                   	leave  
  802131:	c3                   	ret    

00802132 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802132:	55                   	push   %ebp
  802133:	89 e5                	mov    %esp,%ebp
  802135:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802138:	e8 da f8 ff ff       	call   801a17 <uheap_init>
	//==============================================================
	int size = 0;
  80213d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802144:	8b 45 08             	mov    0x8(%ebp),%eax
  802147:	83 ec 04             	sub    $0x4,%esp
  80214a:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80214d:	52                   	push   %edx
  80214e:	ff 75 0c             	pushl  0xc(%ebp)
  802151:	50                   	push   %eax
  802152:	e8 be 02 00 00       	call   802415 <sys_get_share_info>
  802157:	83 c4 10             	add    $0x10,%esp
  80215a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80215d:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802161:	75 07                	jne    80216a <sget+0x38>
  802163:	b8 00 00 00 00       	mov    $0x0,%eax
  802168:	eb 6b                	jmp    8021d5 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80216a:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802171:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802174:	89 c2                	mov    %eax,%edx
  802176:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802179:	01 d0                	add    %edx,%eax
  80217b:	48                   	dec    %eax
  80217c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80217f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802182:	ba 00 00 00 00       	mov    $0x0,%edx
  802187:	f7 75 f0             	divl   -0x10(%ebp)
  80218a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80218d:	29 d0                	sub    %edx,%eax
  80218f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802192:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802195:	83 ec 0c             	sub    $0xc,%esp
  802198:	50                   	push   %eax
  802199:	e8 86 fa ff ff       	call   801c24 <malloc>
  80219e:	83 c4 10             	add    $0x10,%esp
  8021a1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8021a4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8021a8:	75 07                	jne    8021b1 <sget+0x7f>
  8021aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8021af:	eb 24                	jmp    8021d5 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8021b1:	83 ec 08             	sub    $0x8,%esp
  8021b4:	ff 75 e8             	pushl  -0x18(%ebp)
  8021b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8021ba:	e8 74 02 00 00       	call   802433 <sys_get_shared_object>
  8021bf:	83 c4 10             	add    $0x10,%esp
  8021c2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8021c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021c9:	75 05                	jne    8021d0 <sget+0x9e>
  8021cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021ce:	eb 05                	jmp    8021d5 <sget+0xa3>
	else return NULL;
  8021d0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021d5:	c9                   	leave  
  8021d6:	c3                   	ret    

008021d7 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8021d7:	55                   	push   %ebp
  8021d8:	89 e5                	mov    %esp,%ebp
  8021da:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8021dd:	83 ec 04             	sub    $0x4,%esp
  8021e0:	68 48 3e 80 00       	push   $0x803e48
  8021e5:	68 0f 01 00 00       	push   $0x10f
  8021ea:	68 6c 3e 80 00       	push   $0x803e6c
  8021ef:	e8 70 e6 ff ff       	call   800864 <_panic>

008021f4 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021f4:	55                   	push   %ebp
  8021f5:	89 e5                	mov    %esp,%ebp
  8021f7:	57                   	push   %edi
  8021f8:	56                   	push   %esi
  8021f9:	53                   	push   %ebx
  8021fa:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802200:	8b 55 0c             	mov    0xc(%ebp),%edx
  802203:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802206:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802209:	8b 7d 18             	mov    0x18(%ebp),%edi
  80220c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80220f:	cd 30                	int    $0x30
  802211:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802214:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802217:	83 c4 10             	add    $0x10,%esp
  80221a:	5b                   	pop    %ebx
  80221b:	5e                   	pop    %esi
  80221c:	5f                   	pop    %edi
  80221d:	5d                   	pop    %ebp
  80221e:	c3                   	ret    

0080221f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80221f:	55                   	push   %ebp
  802220:	89 e5                	mov    %esp,%ebp
  802222:	83 ec 04             	sub    $0x4,%esp
  802225:	8b 45 10             	mov    0x10(%ebp),%eax
  802228:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80222b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80222e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802232:	8b 45 08             	mov    0x8(%ebp),%eax
  802235:	6a 00                	push   $0x0
  802237:	51                   	push   %ecx
  802238:	52                   	push   %edx
  802239:	ff 75 0c             	pushl  0xc(%ebp)
  80223c:	50                   	push   %eax
  80223d:	6a 00                	push   $0x0
  80223f:	e8 b0 ff ff ff       	call   8021f4 <syscall>
  802244:	83 c4 18             	add    $0x18,%esp
}
  802247:	90                   	nop
  802248:	c9                   	leave  
  802249:	c3                   	ret    

0080224a <sys_cgetc>:

int
sys_cgetc(void)
{
  80224a:	55                   	push   %ebp
  80224b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	6a 00                	push   $0x0
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	6a 02                	push   $0x2
  802259:	e8 96 ff ff ff       	call   8021f4 <syscall>
  80225e:	83 c4 18             	add    $0x18,%esp
}
  802261:	c9                   	leave  
  802262:	c3                   	ret    

00802263 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802263:	55                   	push   %ebp
  802264:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	6a 00                	push   $0x0
  80226c:	6a 00                	push   $0x0
  80226e:	6a 00                	push   $0x0
  802270:	6a 03                	push   $0x3
  802272:	e8 7d ff ff ff       	call   8021f4 <syscall>
  802277:	83 c4 18             	add    $0x18,%esp
}
  80227a:	90                   	nop
  80227b:	c9                   	leave  
  80227c:	c3                   	ret    

0080227d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80227d:	55                   	push   %ebp
  80227e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 04                	push   $0x4
  80228c:	e8 63 ff ff ff       	call   8021f4 <syscall>
  802291:	83 c4 18             	add    $0x18,%esp
}
  802294:	90                   	nop
  802295:	c9                   	leave  
  802296:	c3                   	ret    

00802297 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802297:	55                   	push   %ebp
  802298:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80229a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80229d:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a0:	6a 00                	push   $0x0
  8022a2:	6a 00                	push   $0x0
  8022a4:	6a 00                	push   $0x0
  8022a6:	52                   	push   %edx
  8022a7:	50                   	push   %eax
  8022a8:	6a 08                	push   $0x8
  8022aa:	e8 45 ff ff ff       	call   8021f4 <syscall>
  8022af:	83 c4 18             	add    $0x18,%esp
}
  8022b2:	c9                   	leave  
  8022b3:	c3                   	ret    

008022b4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022b4:	55                   	push   %ebp
  8022b5:	89 e5                	mov    %esp,%ebp
  8022b7:	56                   	push   %esi
  8022b8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022b9:	8b 75 18             	mov    0x18(%ebp),%esi
  8022bc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022bf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c8:	56                   	push   %esi
  8022c9:	53                   	push   %ebx
  8022ca:	51                   	push   %ecx
  8022cb:	52                   	push   %edx
  8022cc:	50                   	push   %eax
  8022cd:	6a 09                	push   $0x9
  8022cf:	e8 20 ff ff ff       	call   8021f4 <syscall>
  8022d4:	83 c4 18             	add    $0x18,%esp
}
  8022d7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022da:	5b                   	pop    %ebx
  8022db:	5e                   	pop    %esi
  8022dc:	5d                   	pop    %ebp
  8022dd:	c3                   	ret    

008022de <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 00                	push   $0x0
  8022e5:	6a 00                	push   $0x0
  8022e7:	6a 00                	push   $0x0
  8022e9:	ff 75 08             	pushl  0x8(%ebp)
  8022ec:	6a 0a                	push   $0xa
  8022ee:	e8 01 ff ff ff       	call   8021f4 <syscall>
  8022f3:	83 c4 18             	add    $0x18,%esp
}
  8022f6:	c9                   	leave  
  8022f7:	c3                   	ret    

008022f8 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022f8:	55                   	push   %ebp
  8022f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022fb:	6a 00                	push   $0x0
  8022fd:	6a 00                	push   $0x0
  8022ff:	6a 00                	push   $0x0
  802301:	ff 75 0c             	pushl  0xc(%ebp)
  802304:	ff 75 08             	pushl  0x8(%ebp)
  802307:	6a 0b                	push   $0xb
  802309:	e8 e6 fe ff ff       	call   8021f4 <syscall>
  80230e:	83 c4 18             	add    $0x18,%esp
}
  802311:	c9                   	leave  
  802312:	c3                   	ret    

00802313 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802313:	55                   	push   %ebp
  802314:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802316:	6a 00                	push   $0x0
  802318:	6a 00                	push   $0x0
  80231a:	6a 00                	push   $0x0
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	6a 0c                	push   $0xc
  802322:	e8 cd fe ff ff       	call   8021f4 <syscall>
  802327:	83 c4 18             	add    $0x18,%esp
}
  80232a:	c9                   	leave  
  80232b:	c3                   	ret    

0080232c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80232c:	55                   	push   %ebp
  80232d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80232f:	6a 00                	push   $0x0
  802331:	6a 00                	push   $0x0
  802333:	6a 00                	push   $0x0
  802335:	6a 00                	push   $0x0
  802337:	6a 00                	push   $0x0
  802339:	6a 0d                	push   $0xd
  80233b:	e8 b4 fe ff ff       	call   8021f4 <syscall>
  802340:	83 c4 18             	add    $0x18,%esp
}
  802343:	c9                   	leave  
  802344:	c3                   	ret    

00802345 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802345:	55                   	push   %ebp
  802346:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802348:	6a 00                	push   $0x0
  80234a:	6a 00                	push   $0x0
  80234c:	6a 00                	push   $0x0
  80234e:	6a 00                	push   $0x0
  802350:	6a 00                	push   $0x0
  802352:	6a 0e                	push   $0xe
  802354:	e8 9b fe ff ff       	call   8021f4 <syscall>
  802359:	83 c4 18             	add    $0x18,%esp
}
  80235c:	c9                   	leave  
  80235d:	c3                   	ret    

0080235e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80235e:	55                   	push   %ebp
  80235f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802361:	6a 00                	push   $0x0
  802363:	6a 00                	push   $0x0
  802365:	6a 00                	push   $0x0
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	6a 0f                	push   $0xf
  80236d:	e8 82 fe ff ff       	call   8021f4 <syscall>
  802372:	83 c4 18             	add    $0x18,%esp
}
  802375:	c9                   	leave  
  802376:	c3                   	ret    

00802377 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802377:	55                   	push   %ebp
  802378:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80237a:	6a 00                	push   $0x0
  80237c:	6a 00                	push   $0x0
  80237e:	6a 00                	push   $0x0
  802380:	6a 00                	push   $0x0
  802382:	ff 75 08             	pushl  0x8(%ebp)
  802385:	6a 10                	push   $0x10
  802387:	e8 68 fe ff ff       	call   8021f4 <syscall>
  80238c:	83 c4 18             	add    $0x18,%esp
}
  80238f:	c9                   	leave  
  802390:	c3                   	ret    

00802391 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802391:	55                   	push   %ebp
  802392:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802394:	6a 00                	push   $0x0
  802396:	6a 00                	push   $0x0
  802398:	6a 00                	push   $0x0
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 11                	push   $0x11
  8023a0:	e8 4f fe ff ff       	call   8021f4 <syscall>
  8023a5:	83 c4 18             	add    $0x18,%esp
}
  8023a8:	90                   	nop
  8023a9:	c9                   	leave  
  8023aa:	c3                   	ret    

008023ab <sys_cputc>:

void
sys_cputc(const char c)
{
  8023ab:	55                   	push   %ebp
  8023ac:	89 e5                	mov    %esp,%ebp
  8023ae:	83 ec 04             	sub    $0x4,%esp
  8023b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023b7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 00                	push   $0x0
  8023c3:	50                   	push   %eax
  8023c4:	6a 01                	push   $0x1
  8023c6:	e8 29 fe ff ff       	call   8021f4 <syscall>
  8023cb:	83 c4 18             	add    $0x18,%esp
}
  8023ce:	90                   	nop
  8023cf:	c9                   	leave  
  8023d0:	c3                   	ret    

008023d1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023d1:	55                   	push   %ebp
  8023d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 00                	push   $0x0
  8023de:	6a 14                	push   $0x14
  8023e0:	e8 0f fe ff ff       	call   8021f4 <syscall>
  8023e5:	83 c4 18             	add    $0x18,%esp
}
  8023e8:	90                   	nop
  8023e9:	c9                   	leave  
  8023ea:	c3                   	ret    

008023eb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023eb:	55                   	push   %ebp
  8023ec:	89 e5                	mov    %esp,%ebp
  8023ee:	83 ec 04             	sub    $0x4,%esp
  8023f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8023f4:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023f7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023fa:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802401:	6a 00                	push   $0x0
  802403:	51                   	push   %ecx
  802404:	52                   	push   %edx
  802405:	ff 75 0c             	pushl  0xc(%ebp)
  802408:	50                   	push   %eax
  802409:	6a 15                	push   $0x15
  80240b:	e8 e4 fd ff ff       	call   8021f4 <syscall>
  802410:	83 c4 18             	add    $0x18,%esp
}
  802413:	c9                   	leave  
  802414:	c3                   	ret    

00802415 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802415:	55                   	push   %ebp
  802416:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802418:	8b 55 10             	mov    0x10(%ebp),%edx
  80241b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80241e:	6a 00                	push   $0x0
  802420:	6a 00                	push   $0x0
  802422:	52                   	push   %edx
  802423:	50                   	push   %eax
  802424:	ff 75 08             	pushl  0x8(%ebp)
  802427:	6a 16                	push   $0x16
  802429:	e8 c6 fd ff ff       	call   8021f4 <syscall>
  80242e:	83 c4 18             	add    $0x18,%esp
}
  802431:	c9                   	leave  
  802432:	c3                   	ret    

00802433 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802433:	55                   	push   %ebp
  802434:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802436:	8b 55 0c             	mov    0xc(%ebp),%edx
  802439:	8b 45 08             	mov    0x8(%ebp),%eax
  80243c:	6a 00                	push   $0x0
  80243e:	6a 00                	push   $0x0
  802440:	6a 00                	push   $0x0
  802442:	52                   	push   %edx
  802443:	50                   	push   %eax
  802444:	6a 17                	push   $0x17
  802446:	e8 a9 fd ff ff       	call   8021f4 <syscall>
  80244b:	83 c4 18             	add    $0x18,%esp
}
  80244e:	c9                   	leave  
  80244f:	c3                   	ret    

00802450 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802450:	55                   	push   %ebp
  802451:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802453:	8b 55 0c             	mov    0xc(%ebp),%edx
  802456:	8b 45 08             	mov    0x8(%ebp),%eax
  802459:	6a 00                	push   $0x0
  80245b:	6a 00                	push   $0x0
  80245d:	6a 00                	push   $0x0
  80245f:	52                   	push   %edx
  802460:	50                   	push   %eax
  802461:	6a 18                	push   $0x18
  802463:	e8 8c fd ff ff       	call   8021f4 <syscall>
  802468:	83 c4 18             	add    $0x18,%esp
}
  80246b:	c9                   	leave  
  80246c:	c3                   	ret    

0080246d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80246d:	55                   	push   %ebp
  80246e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802470:	8b 45 08             	mov    0x8(%ebp),%eax
  802473:	6a 00                	push   $0x0
  802475:	ff 75 14             	pushl  0x14(%ebp)
  802478:	ff 75 10             	pushl  0x10(%ebp)
  80247b:	ff 75 0c             	pushl  0xc(%ebp)
  80247e:	50                   	push   %eax
  80247f:	6a 19                	push   $0x19
  802481:	e8 6e fd ff ff       	call   8021f4 <syscall>
  802486:	83 c4 18             	add    $0x18,%esp
}
  802489:	c9                   	leave  
  80248a:	c3                   	ret    

0080248b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80248b:	55                   	push   %ebp
  80248c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80248e:	8b 45 08             	mov    0x8(%ebp),%eax
  802491:	6a 00                	push   $0x0
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	50                   	push   %eax
  80249a:	6a 1a                	push   $0x1a
  80249c:	e8 53 fd ff ff       	call   8021f4 <syscall>
  8024a1:	83 c4 18             	add    $0x18,%esp
}
  8024a4:	90                   	nop
  8024a5:	c9                   	leave  
  8024a6:	c3                   	ret    

008024a7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8024a7:	55                   	push   %ebp
  8024a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8024aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ad:	6a 00                	push   $0x0
  8024af:	6a 00                	push   $0x0
  8024b1:	6a 00                	push   $0x0
  8024b3:	6a 00                	push   $0x0
  8024b5:	50                   	push   %eax
  8024b6:	6a 1b                	push   $0x1b
  8024b8:	e8 37 fd ff ff       	call   8021f4 <syscall>
  8024bd:	83 c4 18             	add    $0x18,%esp
}
  8024c0:	c9                   	leave  
  8024c1:	c3                   	ret    

008024c2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024c2:	55                   	push   %ebp
  8024c3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 00                	push   $0x0
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 05                	push   $0x5
  8024d1:	e8 1e fd ff ff       	call   8021f4 <syscall>
  8024d6:	83 c4 18             	add    $0x18,%esp
}
  8024d9:	c9                   	leave  
  8024da:	c3                   	ret    

008024db <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024db:	55                   	push   %ebp
  8024dc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 06                	push   $0x6
  8024ea:	e8 05 fd ff ff       	call   8021f4 <syscall>
  8024ef:	83 c4 18             	add    $0x18,%esp
}
  8024f2:	c9                   	leave  
  8024f3:	c3                   	ret    

008024f4 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024f4:	55                   	push   %ebp
  8024f5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024f7:	6a 00                	push   $0x0
  8024f9:	6a 00                	push   $0x0
  8024fb:	6a 00                	push   $0x0
  8024fd:	6a 00                	push   $0x0
  8024ff:	6a 00                	push   $0x0
  802501:	6a 07                	push   $0x7
  802503:	e8 ec fc ff ff       	call   8021f4 <syscall>
  802508:	83 c4 18             	add    $0x18,%esp
}
  80250b:	c9                   	leave  
  80250c:	c3                   	ret    

0080250d <sys_exit_env>:


void sys_exit_env(void)
{
  80250d:	55                   	push   %ebp
  80250e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802510:	6a 00                	push   $0x0
  802512:	6a 00                	push   $0x0
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	6a 1c                	push   $0x1c
  80251c:	e8 d3 fc ff ff       	call   8021f4 <syscall>
  802521:	83 c4 18             	add    $0x18,%esp
}
  802524:	90                   	nop
  802525:	c9                   	leave  
  802526:	c3                   	ret    

00802527 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802527:	55                   	push   %ebp
  802528:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	ff 75 10             	pushl  0x10(%ebp)
  802531:	ff 75 0c             	pushl  0xc(%ebp)
  802534:	ff 75 08             	pushl  0x8(%ebp)
  802537:	6a 13                	push   $0x13
  802539:	e8 b6 fc ff ff       	call   8021f4 <syscall>
  80253e:	83 c4 18             	add    $0x18,%esp
	return ;
  802541:	90                   	nop
}
  802542:	c9                   	leave  
  802543:	c3                   	ret    

00802544 <sys_rcr2>:
uint32 sys_rcr2()
{
  802544:	55                   	push   %ebp
  802545:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802547:	6a 00                	push   $0x0
  802549:	6a 00                	push   $0x0
  80254b:	6a 00                	push   $0x0
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 1e                	push   $0x1e
  802553:	e8 9c fc ff ff       	call   8021f4 <syscall>
  802558:	83 c4 18             	add    $0x18,%esp
}
  80255b:	c9                   	leave  
  80255c:	c3                   	ret    

0080255d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80255d:	55                   	push   %ebp
  80255e:	89 e5                	mov    %esp,%ebp
  802560:	83 ec 04             	sub    $0x4,%esp
  802563:	8b 45 08             	mov    0x8(%ebp),%eax
  802566:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802569:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80256d:	6a 00                	push   $0x0
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	50                   	push   %eax
  802576:	6a 1f                	push   $0x1f
  802578:	e8 77 fc ff ff       	call   8021f4 <syscall>
  80257d:	83 c4 18             	add    $0x18,%esp
	return ;
  802580:	90                   	nop
}
  802581:	c9                   	leave  
  802582:	c3                   	ret    

00802583 <rsttst>:
void rsttst()
{
  802583:	55                   	push   %ebp
  802584:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 21                	push   $0x21
  802592:	e8 5d fc ff ff       	call   8021f4 <syscall>
  802597:	83 c4 18             	add    $0x18,%esp
	return ;
  80259a:	90                   	nop
}
  80259b:	c9                   	leave  
  80259c:	c3                   	ret    

0080259d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80259d:	55                   	push   %ebp
  80259e:	89 e5                	mov    %esp,%ebp
  8025a0:	83 ec 04             	sub    $0x4,%esp
  8025a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8025a6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8025a9:	8b 55 18             	mov    0x18(%ebp),%edx
  8025ac:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025b0:	52                   	push   %edx
  8025b1:	50                   	push   %eax
  8025b2:	ff 75 10             	pushl  0x10(%ebp)
  8025b5:	ff 75 0c             	pushl  0xc(%ebp)
  8025b8:	ff 75 08             	pushl  0x8(%ebp)
  8025bb:	6a 20                	push   $0x20
  8025bd:	e8 32 fc ff ff       	call   8021f4 <syscall>
  8025c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8025c5:	90                   	nop
}
  8025c6:	c9                   	leave  
  8025c7:	c3                   	ret    

008025c8 <chktst>:
void chktst(uint32 n)
{
  8025c8:	55                   	push   %ebp
  8025c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	ff 75 08             	pushl  0x8(%ebp)
  8025d6:	6a 22                	push   $0x22
  8025d8:	e8 17 fc ff ff       	call   8021f4 <syscall>
  8025dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e0:	90                   	nop
}
  8025e1:	c9                   	leave  
  8025e2:	c3                   	ret    

008025e3 <inctst>:

void inctst()
{
  8025e3:	55                   	push   %ebp
  8025e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 23                	push   $0x23
  8025f2:	e8 fd fb ff ff       	call   8021f4 <syscall>
  8025f7:	83 c4 18             	add    $0x18,%esp
	return ;
  8025fa:	90                   	nop
}
  8025fb:	c9                   	leave  
  8025fc:	c3                   	ret    

008025fd <gettst>:
uint32 gettst()
{
  8025fd:	55                   	push   %ebp
  8025fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802600:	6a 00                	push   $0x0
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 00                	push   $0x0
  80260a:	6a 24                	push   $0x24
  80260c:	e8 e3 fb ff ff       	call   8021f4 <syscall>
  802611:	83 c4 18             	add    $0x18,%esp
}
  802614:	c9                   	leave  
  802615:	c3                   	ret    

00802616 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802616:	55                   	push   %ebp
  802617:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	6a 25                	push   $0x25
  802625:	e8 ca fb ff ff       	call   8021f4 <syscall>
  80262a:	83 c4 18             	add    $0x18,%esp
  80262d:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802632:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802637:	c9                   	leave  
  802638:	c3                   	ret    

00802639 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802639:	55                   	push   %ebp
  80263a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80263c:	8b 45 08             	mov    0x8(%ebp),%eax
  80263f:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802644:	6a 00                	push   $0x0
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	ff 75 08             	pushl  0x8(%ebp)
  80264f:	6a 26                	push   $0x26
  802651:	e8 9e fb ff ff       	call   8021f4 <syscall>
  802656:	83 c4 18             	add    $0x18,%esp
	return ;
  802659:	90                   	nop
}
  80265a:	c9                   	leave  
  80265b:	c3                   	ret    

0080265c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80265c:	55                   	push   %ebp
  80265d:	89 e5                	mov    %esp,%ebp
  80265f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802660:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802663:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802666:	8b 55 0c             	mov    0xc(%ebp),%edx
  802669:	8b 45 08             	mov    0x8(%ebp),%eax
  80266c:	6a 00                	push   $0x0
  80266e:	53                   	push   %ebx
  80266f:	51                   	push   %ecx
  802670:	52                   	push   %edx
  802671:	50                   	push   %eax
  802672:	6a 27                	push   $0x27
  802674:	e8 7b fb ff ff       	call   8021f4 <syscall>
  802679:	83 c4 18             	add    $0x18,%esp
}
  80267c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80267f:	c9                   	leave  
  802680:	c3                   	ret    

00802681 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802681:	55                   	push   %ebp
  802682:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802684:	8b 55 0c             	mov    0xc(%ebp),%edx
  802687:	8b 45 08             	mov    0x8(%ebp),%eax
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	52                   	push   %edx
  802691:	50                   	push   %eax
  802692:	6a 28                	push   $0x28
  802694:	e8 5b fb ff ff       	call   8021f4 <syscall>
  802699:	83 c4 18             	add    $0x18,%esp
}
  80269c:	c9                   	leave  
  80269d:	c3                   	ret    

0080269e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80269e:	55                   	push   %ebp
  80269f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026a1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026aa:	6a 00                	push   $0x0
  8026ac:	51                   	push   %ecx
  8026ad:	ff 75 10             	pushl  0x10(%ebp)
  8026b0:	52                   	push   %edx
  8026b1:	50                   	push   %eax
  8026b2:	6a 29                	push   $0x29
  8026b4:	e8 3b fb ff ff       	call   8021f4 <syscall>
  8026b9:	83 c4 18             	add    $0x18,%esp
}
  8026bc:	c9                   	leave  
  8026bd:	c3                   	ret    

008026be <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026be:	55                   	push   %ebp
  8026bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	ff 75 10             	pushl  0x10(%ebp)
  8026c8:	ff 75 0c             	pushl  0xc(%ebp)
  8026cb:	ff 75 08             	pushl  0x8(%ebp)
  8026ce:	6a 12                	push   $0x12
  8026d0:	e8 1f fb ff ff       	call   8021f4 <syscall>
  8026d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8026d8:	90                   	nop
}
  8026d9:	c9                   	leave  
  8026da:	c3                   	ret    

008026db <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026db:	55                   	push   %ebp
  8026dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	52                   	push   %edx
  8026eb:	50                   	push   %eax
  8026ec:	6a 2a                	push   $0x2a
  8026ee:	e8 01 fb ff ff       	call   8021f4 <syscall>
  8026f3:	83 c4 18             	add    $0x18,%esp
	return;
  8026f6:	90                   	nop
}
  8026f7:	c9                   	leave  
  8026f8:	c3                   	ret    

008026f9 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026f9:	55                   	push   %ebp
  8026fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 2b                	push   $0x2b
  802708:	e8 e7 fa ff ff       	call   8021f4 <syscall>
  80270d:	83 c4 18             	add    $0x18,%esp
}
  802710:	c9                   	leave  
  802711:	c3                   	ret    

00802712 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802712:	55                   	push   %ebp
  802713:	89 e5                	mov    %esp,%ebp
  802715:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802718:	83 ec 04             	sub    $0x4,%esp
  80271b:	68 78 3e 80 00       	push   $0x803e78
  802720:	68 0a 01 00 00       	push   $0x10a
  802725:	68 88 3e 80 00       	push   $0x803e88
  80272a:	e8 35 e1 ff ff       	call   800864 <_panic>

0080272f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80272f:	55                   	push   %ebp
  802730:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	ff 75 0c             	pushl  0xc(%ebp)
  80273b:	ff 75 08             	pushl  0x8(%ebp)
  80273e:	6a 33                	push   $0x33
  802740:	e8 af fa ff ff       	call   8021f4 <syscall>
  802745:	83 c4 18             	add    $0x18,%esp
	return;
  802748:	90                   	nop
}
  802749:	c9                   	leave  
  80274a:	c3                   	ret    

0080274b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80274b:	55                   	push   %ebp
  80274c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	ff 75 0c             	pushl  0xc(%ebp)
  802757:	ff 75 08             	pushl  0x8(%ebp)
  80275a:	6a 34                	push   $0x34
  80275c:	e8 93 fa ff ff       	call   8021f4 <syscall>
  802761:	83 c4 18             	add    $0x18,%esp
	return ;
  802764:	90                   	nop
}
  802765:	c9                   	leave  
  802766:	c3                   	ret    

00802767 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802767:	55                   	push   %ebp
  802768:	89 e5                	mov    %esp,%ebp
  80276a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80276d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802774:	eb 36                	jmp    8027ac <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802776:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802779:	c1 e0 04             	shl    $0x4,%eax
  80277c:	05 60 40 80 00       	add    $0x804060,%eax
  802781:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802787:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80278a:	c1 e0 04             	shl    $0x4,%eax
  80278d:	05 64 40 80 00       	add    $0x804064,%eax
  802792:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802798:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80279b:	c1 e0 04             	shl    $0x4,%eax
  80279e:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027a3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027a9:	ff 45 fc             	incl   -0x4(%ebp)
  8027ac:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027b0:	7e c4                	jle    802776 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027b2:	90                   	nop
  8027b3:	c9                   	leave  
  8027b4:	c3                   	ret    

008027b5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027b5:	55                   	push   %ebp
  8027b6:	89 e5                	mov    %esp,%ebp
  8027b8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027bb:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027c2:	eb 24                	jmp    8027e8 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c7:	c1 e0 04             	shl    $0x4,%eax
  8027ca:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027cf:	8b 00                	mov    (%eax),%eax
  8027d1:	83 ec 04             	sub    $0x4,%esp
  8027d4:	50                   	push   %eax
  8027d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8027d8:	68 98 3e 80 00       	push   $0x803e98
  8027dd:	e8 50 e3 ff ff       	call   800b32 <cprintf>
  8027e2:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027e5:	ff 45 f4             	incl   -0xc(%ebp)
  8027e8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027ec:	7e d6                	jle    8027c4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027ee:	90                   	nop
  8027ef:	c9                   	leave  
  8027f0:	c3                   	ret    

008027f1 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8027f1:	55                   	push   %ebp
  8027f2:	89 e5                	mov    %esp,%ebp
  8027f4:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8027f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fa:	83 e8 0a             	sub    $0xa,%eax
  8027fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802800:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802803:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802806:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802809:	8a 00                	mov    (%eax),%al
  80280b:	0f b6 c0             	movzbl %al,%eax
  80280e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802811:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802814:	ba 01 00 00 00       	mov    $0x1,%edx
  802819:	88 c1                	mov    %al,%cl
  80281b:	d3 e2                	shl    %cl,%edx
  80281d:	89 d0                	mov    %edx,%eax

}
  80281f:	c9                   	leave  
  802820:	c3                   	ret    

00802821 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802821:	55                   	push   %ebp
  802822:	89 e5                	mov    %esp,%ebp
  802824:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802827:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80282b:	75 0a                	jne    802837 <alloc_block+0x16>
  80282d:	b8 00 00 00 00       	mov    $0x0,%eax
  802832:	e9 9e 04 00 00       	jmp    802cd5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802837:	8b 45 08             	mov    0x8(%ebp),%eax
  80283a:	83 c0 0a             	add    $0xa,%eax
  80283d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802840:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802847:	eb 1e                	jmp    802867 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802849:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80284c:	ba 01 00 00 00       	mov    $0x1,%edx
  802851:	88 c1                	mov    %al,%cl
  802853:	d3 e2                	shl    %cl,%edx
  802855:	89 d0                	mov    %edx,%eax
  802857:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80285a:	72 08                	jb     802864 <alloc_block+0x43>
			level=i;
  80285c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80285f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802862:	eb 09                	jmp    80286d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802864:	ff 45 f0             	incl   -0x10(%ebp)
  802867:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80286b:	7e dc                	jle    802849 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80286d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802874:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802877:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80287a:	eb 23                	jmp    80289f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80287c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287f:	c1 e0 04             	shl    $0x4,%eax
  802882:	05 6c 40 80 00       	add    $0x80406c,%eax
  802887:	8b 00                	mov    (%eax),%eax
  802889:	85 c0                	test   %eax,%eax
  80288b:	74 0f                	je     80289c <alloc_block+0x7b>
			found = 1;
  80288d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802894:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802897:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80289a:	eb 09                	jmp    8028a5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80289c:	ff 45 e4             	incl   -0x1c(%ebp)
  80289f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8028a3:	7e d7                	jle    80287c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8028a5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8028a9:	0f 85 4e 03 00 00    	jne    802bfd <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8028af:	e8 f3 f2 ff ff       	call   801ba7 <create_buddy_space>
  8028b4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8028b7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8028bb:	75 0a                	jne    8028c7 <alloc_block+0xa6>
  8028bd:	b8 00 00 00 00       	mov    $0x0,%eax
  8028c2:	e9 0e 04 00 00       	jmp    802cd5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8028c7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028ca:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8028cd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028d0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028d3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028d6:	05 00 08 00 00       	add    $0x800,%eax
  8028db:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8028de:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028e1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8028e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028e7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8028eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028ee:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8028f1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028f4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8028f8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028fb:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8028fe:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802902:	75 14                	jne    802918 <alloc_block+0xf7>
  802904:	83 ec 04             	sub    $0x4,%esp
  802907:	68 a8 3e 80 00       	push   $0x803ea8
  80290c:	6a 5a                	push   $0x5a
  80290e:	68 cb 3e 80 00       	push   $0x803ecb
  802913:	e8 4c df ff ff       	call   800864 <_panic>
  802918:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80291e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802921:	89 50 02             	mov    %edx,0x2(%eax)
  802924:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802927:	8b 40 02             	mov    0x2(%eax),%eax
  80292a:	85 c0                	test   %eax,%eax
  80292c:	74 0d                	je     80293b <alloc_block+0x11a>
  80292e:	a1 10 41 80 00       	mov    0x804110,%eax
  802933:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802936:	89 50 06             	mov    %edx,0x6(%eax)
  802939:	eb 08                	jmp    802943 <alloc_block+0x122>
  80293b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80293e:	a3 14 41 80 00       	mov    %eax,0x804114
  802943:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802946:	a3 10 41 80 00       	mov    %eax,0x804110
  80294b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80294e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802955:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80295a:	40                   	inc    %eax
  80295b:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802960:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802964:	75 14                	jne    80297a <alloc_block+0x159>
  802966:	83 ec 04             	sub    $0x4,%esp
  802969:	68 a8 3e 80 00       	push   $0x803ea8
  80296e:	6a 5b                	push   $0x5b
  802970:	68 cb 3e 80 00       	push   $0x803ecb
  802975:	e8 ea de ff ff       	call   800864 <_panic>
  80297a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802980:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802983:	89 50 02             	mov    %edx,0x2(%eax)
  802986:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802989:	8b 40 02             	mov    0x2(%eax),%eax
  80298c:	85 c0                	test   %eax,%eax
  80298e:	74 0d                	je     80299d <alloc_block+0x17c>
  802990:	a1 10 41 80 00       	mov    0x804110,%eax
  802995:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802998:	89 50 06             	mov    %edx,0x6(%eax)
  80299b:	eb 08                	jmp    8029a5 <alloc_block+0x184>
  80299d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029a0:	a3 14 41 80 00       	mov    %eax,0x804114
  8029a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029a8:	a3 10 41 80 00       	mov    %eax,0x804110
  8029ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029b0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029b7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8029bc:	40                   	inc    %eax
  8029bd:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8029c2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8029c9:	e9 2f 02 00 00       	jmp    802bfd <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8029ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029d1:	c1 e0 04             	shl    $0x4,%eax
  8029d4:	05 60 40 80 00       	add    $0x804060,%eax
  8029d9:	8b 00                	mov    (%eax),%eax
  8029db:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8029de:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8029e2:	75 14                	jne    8029f8 <alloc_block+0x1d7>
  8029e4:	83 ec 04             	sub    $0x4,%esp
  8029e7:	68 e3 3e 80 00       	push   $0x803ee3
  8029ec:	6a 62                	push   $0x62
  8029ee:	68 cb 3e 80 00       	push   $0x803ecb
  8029f3:	e8 6c de ff ff       	call   800864 <_panic>
  8029f8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029fb:	8b 40 02             	mov    0x2(%eax),%eax
  8029fe:	85 c0                	test   %eax,%eax
  802a00:	74 11                	je     802a13 <alloc_block+0x1f2>
  802a02:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a05:	8b 40 02             	mov    0x2(%eax),%eax
  802a08:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a0b:	8b 52 06             	mov    0x6(%edx),%edx
  802a0e:	89 50 06             	mov    %edx,0x6(%eax)
  802a11:	eb 14                	jmp    802a27 <alloc_block+0x206>
  802a13:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a16:	8b 40 06             	mov    0x6(%eax),%eax
  802a19:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a1c:	c1 e2 04             	shl    $0x4,%edx
  802a1f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a25:	89 02                	mov    %eax,(%edx)
  802a27:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a2a:	8b 40 06             	mov    0x6(%eax),%eax
  802a2d:	85 c0                	test   %eax,%eax
  802a2f:	74 11                	je     802a42 <alloc_block+0x221>
  802a31:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a34:	8b 40 06             	mov    0x6(%eax),%eax
  802a37:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a3a:	8b 52 02             	mov    0x2(%edx),%edx
  802a3d:	89 50 02             	mov    %edx,0x2(%eax)
  802a40:	eb 14                	jmp    802a56 <alloc_block+0x235>
  802a42:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a45:	8b 40 02             	mov    0x2(%eax),%eax
  802a48:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a4b:	c1 e2 04             	shl    $0x4,%edx
  802a4e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a54:	89 02                	mov    %eax,(%edx)
  802a56:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a59:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a60:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a63:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a6d:	c1 e0 04             	shl    $0x4,%eax
  802a70:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a75:	8b 00                	mov    (%eax),%eax
  802a77:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a7d:	c1 e0 04             	shl    $0x4,%eax
  802a80:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a85:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802a87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a8a:	48                   	dec    %eax
  802a8b:	ba 01 00 00 00       	mov    $0x1,%edx
  802a90:	88 c1                	mov    %al,%cl
  802a92:	d3 e2                	shl    %cl,%edx
  802a94:	89 d0                	mov    %edx,%eax
  802a96:	89 c2                	mov    %eax,%edx
  802a98:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9b:	31 d0                	xor    %edx,%eax
  802a9d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802aa0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802aa3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802aa6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aa9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802aac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802aaf:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ab1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ab4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ab8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802abb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802abf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ac2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ac5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ac8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802aca:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802ace:	75 14                	jne    802ae4 <alloc_block+0x2c3>
  802ad0:	83 ec 04             	sub    $0x4,%esp
  802ad3:	68 a8 3e 80 00       	push   $0x803ea8
  802ad8:	6a 69                	push   $0x69
  802ada:	68 cb 3e 80 00       	push   $0x803ecb
  802adf:	e8 80 dd ff ff       	call   800864 <_panic>
  802ae4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae7:	48                   	dec    %eax
  802ae8:	c1 e0 04             	shl    $0x4,%eax
  802aeb:	05 60 40 80 00       	add    $0x804060,%eax
  802af0:	8b 10                	mov    (%eax),%edx
  802af2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802af5:	89 50 02             	mov    %edx,0x2(%eax)
  802af8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802afb:	8b 40 02             	mov    0x2(%eax),%eax
  802afe:	85 c0                	test   %eax,%eax
  802b00:	74 16                	je     802b18 <alloc_block+0x2f7>
  802b02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b05:	48                   	dec    %eax
  802b06:	c1 e0 04             	shl    $0x4,%eax
  802b09:	05 60 40 80 00       	add    $0x804060,%eax
  802b0e:	8b 00                	mov    (%eax),%eax
  802b10:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802b13:	89 50 06             	mov    %edx,0x6(%eax)
  802b16:	eb 12                	jmp    802b2a <alloc_block+0x309>
  802b18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1b:	48                   	dec    %eax
  802b1c:	c1 e0 04             	shl    $0x4,%eax
  802b1f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b25:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b28:	89 02                	mov    %eax,(%edx)
  802b2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b2d:	48                   	dec    %eax
  802b2e:	c1 e0 04             	shl    $0x4,%eax
  802b31:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b37:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b3a:	89 02                	mov    %eax,(%edx)
  802b3c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b3f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b46:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b49:	48                   	dec    %eax
  802b4a:	89 c2                	mov    %eax,%edx
  802b4c:	c1 e2 04             	shl    $0x4,%edx
  802b4f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b55:	8b 12                	mov    (%edx),%edx
  802b57:	42                   	inc    %edx
  802b58:	c1 e0 04             	shl    $0x4,%eax
  802b5b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b60:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b62:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b66:	75 14                	jne    802b7c <alloc_block+0x35b>
  802b68:	83 ec 04             	sub    $0x4,%esp
  802b6b:	68 a8 3e 80 00       	push   $0x803ea8
  802b70:	6a 6a                	push   $0x6a
  802b72:	68 cb 3e 80 00       	push   $0x803ecb
  802b77:	e8 e8 dc ff ff       	call   800864 <_panic>
  802b7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b7f:	48                   	dec    %eax
  802b80:	c1 e0 04             	shl    $0x4,%eax
  802b83:	05 60 40 80 00       	add    $0x804060,%eax
  802b88:	8b 10                	mov    (%eax),%edx
  802b8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b8d:	89 50 02             	mov    %edx,0x2(%eax)
  802b90:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b93:	8b 40 02             	mov    0x2(%eax),%eax
  802b96:	85 c0                	test   %eax,%eax
  802b98:	74 16                	je     802bb0 <alloc_block+0x38f>
  802b9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b9d:	48                   	dec    %eax
  802b9e:	c1 e0 04             	shl    $0x4,%eax
  802ba1:	05 60 40 80 00       	add    $0x804060,%eax
  802ba6:	8b 00                	mov    (%eax),%eax
  802ba8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802bab:	89 50 06             	mov    %edx,0x6(%eax)
  802bae:	eb 12                	jmp    802bc2 <alloc_block+0x3a1>
  802bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb3:	48                   	dec    %eax
  802bb4:	c1 e0 04             	shl    $0x4,%eax
  802bb7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bbd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc0:	89 02                	mov    %eax,(%edx)
  802bc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc5:	48                   	dec    %eax
  802bc6:	c1 e0 04             	shl    $0x4,%eax
  802bc9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bcf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bd2:	89 02                	mov    %eax,(%edx)
  802bd4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bd7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bde:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be1:	48                   	dec    %eax
  802be2:	89 c2                	mov    %eax,%edx
  802be4:	c1 e2 04             	shl    $0x4,%edx
  802be7:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bed:	8b 12                	mov    (%edx),%edx
  802bef:	42                   	inc    %edx
  802bf0:	c1 e0 04             	shl    $0x4,%eax
  802bf3:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bf8:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802bfa:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802bfd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c00:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c03:	0f 87 c5 fd ff ff    	ja     8029ce <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802c09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c0c:	c1 e0 04             	shl    $0x4,%eax
  802c0f:	05 60 40 80 00       	add    $0x804060,%eax
  802c14:	8b 00                	mov    (%eax),%eax
  802c16:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802c19:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802c1d:	75 14                	jne    802c33 <alloc_block+0x412>
  802c1f:	83 ec 04             	sub    $0x4,%esp
  802c22:	68 e3 3e 80 00       	push   $0x803ee3
  802c27:	6a 6e                	push   $0x6e
  802c29:	68 cb 3e 80 00       	push   $0x803ecb
  802c2e:	e8 31 dc ff ff       	call   800864 <_panic>
  802c33:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c36:	8b 40 02             	mov    0x2(%eax),%eax
  802c39:	85 c0                	test   %eax,%eax
  802c3b:	74 11                	je     802c4e <alloc_block+0x42d>
  802c3d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c40:	8b 40 02             	mov    0x2(%eax),%eax
  802c43:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c46:	8b 52 06             	mov    0x6(%edx),%edx
  802c49:	89 50 06             	mov    %edx,0x6(%eax)
  802c4c:	eb 14                	jmp    802c62 <alloc_block+0x441>
  802c4e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c51:	8b 40 06             	mov    0x6(%eax),%eax
  802c54:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c57:	c1 e2 04             	shl    $0x4,%edx
  802c5a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c60:	89 02                	mov    %eax,(%edx)
  802c62:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c65:	8b 40 06             	mov    0x6(%eax),%eax
  802c68:	85 c0                	test   %eax,%eax
  802c6a:	74 11                	je     802c7d <alloc_block+0x45c>
  802c6c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c6f:	8b 40 06             	mov    0x6(%eax),%eax
  802c72:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c75:	8b 52 02             	mov    0x2(%edx),%edx
  802c78:	89 50 02             	mov    %edx,0x2(%eax)
  802c7b:	eb 14                	jmp    802c91 <alloc_block+0x470>
  802c7d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c80:	8b 40 02             	mov    0x2(%eax),%eax
  802c83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c86:	c1 e2 04             	shl    $0x4,%edx
  802c89:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c8f:	89 02                	mov    %eax,(%edx)
  802c91:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c94:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c9b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c9e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ca5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca8:	c1 e0 04             	shl    $0x4,%eax
  802cab:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cb0:	8b 00                	mov    (%eax),%eax
  802cb2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb8:	c1 e0 04             	shl    $0x4,%eax
  802cbb:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cc0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802cc2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cc5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802cc9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ccc:	83 c0 0a             	add    $0xa,%eax
  802ccf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802cd2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802cd5:	c9                   	leave  
  802cd6:	c3                   	ret    

00802cd7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802cd7:	55                   	push   %ebp
  802cd8:	89 e5                	mov    %esp,%ebp
  802cda:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802cdd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce0:	83 e8 0a             	sub    $0xa,%eax
  802ce3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ce6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802cec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cef:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802cf3:	e9 1a 01 00 00       	jmp    802e12 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802cf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cfb:	83 c0 0a             	add    $0xa,%eax
  802cfe:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802d01:	ff 75 ec             	pushl  -0x14(%ebp)
  802d04:	e8 e8 fa ff ff       	call   8027f1 <get_block_size>
  802d09:	83 c4 04             	add    $0x4,%esp
  802d0c:	33 45 f4             	xor    -0xc(%ebp),%eax
  802d0f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802d12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d15:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802d18:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d1b:	8a 40 01             	mov    0x1(%eax),%al
  802d1e:	3c 01                	cmp    $0x1,%al
  802d20:	0f 85 f9 00 00 00    	jne    802e1f <free_block+0x148>
  802d26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d29:	8a 10                	mov    (%eax),%dl
  802d2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d2e:	8a 00                	mov    (%eax),%al
  802d30:	38 c2                	cmp    %al,%dl
  802d32:	0f 85 e7 00 00 00    	jne    802e1f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d38:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d3b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d3e:	73 06                	jae    802d46 <free_block+0x6f>
  802d40:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d43:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d4a:	75 17                	jne    802d63 <free_block+0x8c>
  802d4c:	83 ec 04             	sub    $0x4,%esp
  802d4f:	68 e3 3e 80 00       	push   $0x803ee3
  802d54:	68 83 00 00 00       	push   $0x83
  802d59:	68 cb 3e 80 00       	push   $0x803ecb
  802d5e:	e8 01 db ff ff       	call   800864 <_panic>
  802d63:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d66:	8b 40 02             	mov    0x2(%eax),%eax
  802d69:	85 c0                	test   %eax,%eax
  802d6b:	74 11                	je     802d7e <free_block+0xa7>
  802d6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d70:	8b 40 02             	mov    0x2(%eax),%eax
  802d73:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d76:	8b 52 06             	mov    0x6(%edx),%edx
  802d79:	89 50 06             	mov    %edx,0x6(%eax)
  802d7c:	eb 19                	jmp    802d97 <free_block+0xc0>
  802d7e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d81:	8a 00                	mov    (%eax),%al
  802d83:	0f b6 d0             	movzbl %al,%edx
  802d86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d89:	8b 40 06             	mov    0x6(%eax),%eax
  802d8c:	c1 e2 04             	shl    $0x4,%edx
  802d8f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d95:	89 02                	mov    %eax,(%edx)
  802d97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d9a:	8b 40 06             	mov    0x6(%eax),%eax
  802d9d:	85 c0                	test   %eax,%eax
  802d9f:	74 11                	je     802db2 <free_block+0xdb>
  802da1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da4:	8b 40 06             	mov    0x6(%eax),%eax
  802da7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802daa:	8b 52 02             	mov    0x2(%edx),%edx
  802dad:	89 50 02             	mov    %edx,0x2(%eax)
  802db0:	eb 19                	jmp    802dcb <free_block+0xf4>
  802db2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802db5:	8a 00                	mov    (%eax),%al
  802db7:	0f b6 d0             	movzbl %al,%edx
  802dba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dbd:	8b 40 02             	mov    0x2(%eax),%eax
  802dc0:	c1 e2 04             	shl    $0x4,%edx
  802dc3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802dc9:	89 02                	mov    %eax,(%edx)
  802dcb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dce:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dd5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dd8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ddf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802de2:	8a 00                	mov    (%eax),%al
  802de4:	0f b6 c0             	movzbl %al,%eax
  802de7:	89 c2                	mov    %eax,%edx
  802de9:	c1 e2 04             	shl    $0x4,%edx
  802dec:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802df2:	8b 12                	mov    (%edx),%edx
  802df4:	4a                   	dec    %edx
  802df5:	c1 e0 04             	shl    $0x4,%eax
  802df8:	05 6c 40 80 00       	add    $0x80406c,%eax
  802dfd:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802dff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e02:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802e05:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e08:	8a 00                	mov    (%eax),%al
  802e0a:	8d 50 01             	lea    0x1(%eax),%edx
  802e0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e10:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e15:	8a 00                	mov    (%eax),%al
  802e17:	3c 0b                	cmp    $0xb,%al
  802e19:	0f 86 d9 fe ff ff    	jbe    802cf8 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802e1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e22:	8a 00                	mov    (%eax),%al
  802e24:	3c 0b                	cmp    $0xb,%al
  802e26:	76 1c                	jbe    802e44 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e28:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2b:	83 c0 0a             	add    $0xa,%eax
  802e2e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e31:	83 ec 0c             	sub    $0xc,%esp
  802e34:	ff 75 e0             	pushl  -0x20(%ebp)
  802e37:	e8 b5 ed ff ff       	call   801bf1 <delete_buddy_space>
  802e3c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e3f:	e9 af 00 00 00       	jmp    802ef3 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e44:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e48:	75 17                	jne    802e61 <free_block+0x18a>
  802e4a:	83 ec 04             	sub    $0x4,%esp
  802e4d:	68 a8 3e 80 00       	push   $0x803ea8
  802e52:	68 8d 00 00 00       	push   $0x8d
  802e57:	68 cb 3e 80 00       	push   $0x803ecb
  802e5c:	e8 03 da ff ff       	call   800864 <_panic>
  802e61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e64:	8a 00                	mov    (%eax),%al
  802e66:	0f b6 c0             	movzbl %al,%eax
  802e69:	c1 e0 04             	shl    $0x4,%eax
  802e6c:	05 60 40 80 00       	add    $0x804060,%eax
  802e71:	8b 10                	mov    (%eax),%edx
  802e73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e76:	89 50 02             	mov    %edx,0x2(%eax)
  802e79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7c:	8b 40 02             	mov    0x2(%eax),%eax
  802e7f:	85 c0                	test   %eax,%eax
  802e81:	74 1a                	je     802e9d <free_block+0x1c6>
  802e83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e86:	8a 00                	mov    (%eax),%al
  802e88:	0f b6 c0             	movzbl %al,%eax
  802e8b:	c1 e0 04             	shl    $0x4,%eax
  802e8e:	05 60 40 80 00       	add    $0x804060,%eax
  802e93:	8b 00                	mov    (%eax),%eax
  802e95:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e98:	89 50 06             	mov    %edx,0x6(%eax)
  802e9b:	eb 16                	jmp    802eb3 <free_block+0x1dc>
  802e9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea0:	8a 00                	mov    (%eax),%al
  802ea2:	0f b6 c0             	movzbl %al,%eax
  802ea5:	c1 e0 04             	shl    $0x4,%eax
  802ea8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802eae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb1:	89 02                	mov    %eax,(%edx)
  802eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb6:	8a 00                	mov    (%eax),%al
  802eb8:	0f b6 c0             	movzbl %al,%eax
  802ebb:	c1 e0 04             	shl    $0x4,%eax
  802ebe:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec7:	89 02                	mov    %eax,(%edx)
  802ec9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ecc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ed3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ed6:	8a 00                	mov    (%eax),%al
  802ed8:	0f b6 c0             	movzbl %al,%eax
  802edb:	89 c2                	mov    %eax,%edx
  802edd:	c1 e2 04             	shl    $0x4,%edx
  802ee0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ee6:	8b 12                	mov    (%edx),%edx
  802ee8:	42                   	inc    %edx
  802ee9:	c1 e0 04             	shl    $0x4,%eax
  802eec:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ef1:	89 10                	mov    %edx,(%eax)
}
  802ef3:	90                   	nop
  802ef4:	c9                   	leave  
  802ef5:	c3                   	ret    

00802ef6 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ef6:	55                   	push   %ebp
  802ef7:	89 e5                	mov    %esp,%ebp
  802ef9:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802efc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f00:	75 13                	jne    802f15 <realloc_block+0x1f>
  802f02:	83 ec 0c             	sub    $0xc,%esp
  802f05:	ff 75 0c             	pushl  0xc(%ebp)
  802f08:	e8 14 f9 ff ff       	call   802821 <alloc_block>
  802f0d:	83 c4 10             	add    $0x10,%esp
  802f10:	e9 a7 03 00 00       	jmp    8032bc <realloc_block+0x3c6>
	if(newSize==0){
  802f15:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802f19:	75 18                	jne    802f33 <realloc_block+0x3d>
		free_block(va);
  802f1b:	83 ec 0c             	sub    $0xc,%esp
  802f1e:	ff 75 08             	pushl  0x8(%ebp)
  802f21:	e8 b1 fd ff ff       	call   802cd7 <free_block>
  802f26:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802f29:	b8 00 00 00 00       	mov    $0x0,%eax
  802f2e:	e9 89 03 00 00       	jmp    8032bc <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802f33:	8b 45 08             	mov    0x8(%ebp),%eax
  802f36:	83 e8 0a             	sub    $0xa,%eax
  802f39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802f3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802f42:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f45:	83 c0 0a             	add    $0xa,%eax
  802f48:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802f4b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802f52:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802f59:	eb 1e                	jmp    802f79 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802f5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5e:	ba 01 00 00 00       	mov    $0x1,%edx
  802f63:	88 c1                	mov    %al,%cl
  802f65:	d3 e2                	shl    %cl,%edx
  802f67:	89 d0                	mov    %edx,%eax
  802f69:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802f6c:	72 08                	jb     802f76 <realloc_block+0x80>
			needed_level=i;
  802f6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f71:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802f74:	eb 09                	jmp    802f7f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802f76:	ff 45 f0             	incl   -0x10(%ebp)
  802f79:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802f7d:	7e dc                	jle    802f5b <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802f7f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802f83:	75 0a                	jne    802f8f <realloc_block+0x99>
  802f85:	b8 00 00 00 00       	mov    $0x0,%eax
  802f8a:	e9 2d 03 00 00       	jmp    8032bc <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802f8f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f92:	8a 00                	mov    (%eax),%al
  802f94:	0f b6 c0             	movzbl %al,%eax
  802f97:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f9a:	0f 8c 0b 01 00 00    	jl     8030ab <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802fa0:	e9 ed 00 00 00       	jmp    803092 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802fa5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa8:	8a 00                	mov    (%eax),%al
  802faa:	0f b6 c0             	movzbl %al,%eax
  802fad:	48                   	dec    %eax
  802fae:	ba 01 00 00 00       	mov    $0x1,%edx
  802fb3:	88 c1                	mov    %al,%cl
  802fb5:	d3 e2                	shl    %cl,%edx
  802fb7:	89 d0                	mov    %edx,%eax
  802fb9:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802fbc:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802fbf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fc2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802fc5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc8:	8a 00                	mov    (%eax),%al
  802fca:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fcd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fd0:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802fd2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fd5:	8a 10                	mov    (%eax),%dl
  802fd7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fda:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802fdc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fdf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802fe3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802fe7:	75 17                	jne    803000 <realloc_block+0x10a>
  802fe9:	83 ec 04             	sub    $0x4,%esp
  802fec:	68 a8 3e 80 00       	push   $0x803ea8
  802ff1:	68 b4 00 00 00       	push   $0xb4
  802ff6:	68 cb 3e 80 00       	push   $0x803ecb
  802ffb:	e8 64 d8 ff ff       	call   800864 <_panic>
  803000:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803003:	8a 00                	mov    (%eax),%al
  803005:	0f b6 c0             	movzbl %al,%eax
  803008:	c1 e0 04             	shl    $0x4,%eax
  80300b:	05 60 40 80 00       	add    $0x804060,%eax
  803010:	8b 10                	mov    (%eax),%edx
  803012:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803015:	89 50 02             	mov    %edx,0x2(%eax)
  803018:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80301b:	8b 40 02             	mov    0x2(%eax),%eax
  80301e:	85 c0                	test   %eax,%eax
  803020:	74 1a                	je     80303c <realloc_block+0x146>
  803022:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803025:	8a 00                	mov    (%eax),%al
  803027:	0f b6 c0             	movzbl %al,%eax
  80302a:	c1 e0 04             	shl    $0x4,%eax
  80302d:	05 60 40 80 00       	add    $0x804060,%eax
  803032:	8b 00                	mov    (%eax),%eax
  803034:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803037:	89 50 06             	mov    %edx,0x6(%eax)
  80303a:	eb 16                	jmp    803052 <realloc_block+0x15c>
  80303c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80303f:	8a 00                	mov    (%eax),%al
  803041:	0f b6 c0             	movzbl %al,%eax
  803044:	c1 e0 04             	shl    $0x4,%eax
  803047:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80304d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803050:	89 02                	mov    %eax,(%edx)
  803052:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803055:	8a 00                	mov    (%eax),%al
  803057:	0f b6 c0             	movzbl %al,%eax
  80305a:	c1 e0 04             	shl    $0x4,%eax
  80305d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  803063:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803066:	89 02                	mov    %eax,(%edx)
  803068:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80306b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803072:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803075:	8a 00                	mov    (%eax),%al
  803077:	0f b6 c0             	movzbl %al,%eax
  80307a:	89 c2                	mov    %eax,%edx
  80307c:	c1 e2 04             	shl    $0x4,%edx
  80307f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  803085:	8b 12                	mov    (%edx),%edx
  803087:	42                   	inc    %edx
  803088:	c1 e0 04             	shl    $0x4,%eax
  80308b:	05 6c 40 80 00       	add    $0x80406c,%eax
  803090:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803092:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803095:	8a 00                	mov    (%eax),%al
  803097:	0f b6 c0             	movzbl %al,%eax
  80309a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80309d:	0f 8f 02 ff ff ff    	jg     802fa5 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8030a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a6:	e9 11 02 00 00       	jmp    8032bc <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8030ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8030b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030b4:	8a 00                	mov    (%eax),%al
  8030b6:	0f b6 c0             	movzbl %al,%eax
  8030b9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8030bc:	eb 42                	jmp    803100 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8030be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8030c6:	88 c1                	mov    %al,%cl
  8030c8:	d3 e2                	shl    %cl,%edx
  8030ca:	89 d0                	mov    %edx,%eax
  8030cc:	33 45 ec             	xor    -0x14(%ebp),%eax
  8030cf:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8030d2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030d5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8030d8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030db:	8a 40 01             	mov    0x1(%eax),%al
  8030de:	3c 01                	cmp    $0x1,%al
  8030e0:	75 26                	jne    803108 <realloc_block+0x212>
  8030e2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030e5:	8a 00                	mov    (%eax),%al
  8030e7:	0f b6 c0             	movzbl %al,%eax
  8030ea:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8030ed:	75 19                	jne    803108 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8030ef:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030f2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8030f5:	73 06                	jae    8030fd <realloc_block+0x207>
  8030f7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8030fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8030fd:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803100:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803103:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803106:	7c b6                	jl     8030be <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803108:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80310b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80310e:	0f 85 56 01 00 00    	jne    80326a <realloc_block+0x374>
		check_address=address;
  803114:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803117:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80311a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80311d:	8a 00                	mov    (%eax),%al
  80311f:	0f b6 c0             	movzbl %al,%eax
  803122:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803125:	e9 e4 00 00 00       	jmp    80320e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80312a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80312d:	ba 01 00 00 00       	mov    $0x1,%edx
  803132:	88 c1                	mov    %al,%cl
  803134:	d3 e2                	shl    %cl,%edx
  803136:	89 d0                	mov    %edx,%eax
  803138:	33 45 ec             	xor    -0x14(%ebp),%eax
  80313b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80313e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803141:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803144:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803148:	75 17                	jne    803161 <realloc_block+0x26b>
  80314a:	83 ec 04             	sub    $0x4,%esp
  80314d:	68 e3 3e 80 00       	push   $0x803ee3
  803152:	68 ca 00 00 00       	push   $0xca
  803157:	68 cb 3e 80 00       	push   $0x803ecb
  80315c:	e8 03 d7 ff ff       	call   800864 <_panic>
  803161:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803164:	8b 40 02             	mov    0x2(%eax),%eax
  803167:	85 c0                	test   %eax,%eax
  803169:	74 11                	je     80317c <realloc_block+0x286>
  80316b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80316e:	8b 40 02             	mov    0x2(%eax),%eax
  803171:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803174:	8b 52 06             	mov    0x6(%edx),%edx
  803177:	89 50 06             	mov    %edx,0x6(%eax)
  80317a:	eb 19                	jmp    803195 <realloc_block+0x29f>
  80317c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80317f:	8a 00                	mov    (%eax),%al
  803181:	0f b6 d0             	movzbl %al,%edx
  803184:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803187:	8b 40 06             	mov    0x6(%eax),%eax
  80318a:	c1 e2 04             	shl    $0x4,%edx
  80318d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  803193:	89 02                	mov    %eax,(%edx)
  803195:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803198:	8b 40 06             	mov    0x6(%eax),%eax
  80319b:	85 c0                	test   %eax,%eax
  80319d:	74 11                	je     8031b0 <realloc_block+0x2ba>
  80319f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031a2:	8b 40 06             	mov    0x6(%eax),%eax
  8031a5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8031a8:	8b 52 02             	mov    0x2(%edx),%edx
  8031ab:	89 50 02             	mov    %edx,0x2(%eax)
  8031ae:	eb 19                	jmp    8031c9 <realloc_block+0x2d3>
  8031b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031b3:	8a 00                	mov    (%eax),%al
  8031b5:	0f b6 d0             	movzbl %al,%edx
  8031b8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031bb:	8b 40 02             	mov    0x2(%eax),%eax
  8031be:	c1 e2 04             	shl    $0x4,%edx
  8031c1:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8031c7:	89 02                	mov    %eax,(%edx)
  8031c9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031cc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031d3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031d6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031dd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031e0:	8a 00                	mov    (%eax),%al
  8031e2:	0f b6 c0             	movzbl %al,%eax
  8031e5:	89 c2                	mov    %eax,%edx
  8031e7:	c1 e2 04             	shl    $0x4,%edx
  8031ea:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8031f0:	8b 12                	mov    (%edx),%edx
  8031f2:	4a                   	dec    %edx
  8031f3:	c1 e0 04             	shl    $0x4,%eax
  8031f6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8031fb:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8031fd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803200:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803203:	73 06                	jae    80320b <realloc_block+0x315>
  803205:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803208:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80320b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80320e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803211:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803214:	0f 8c 10 ff ff ff    	jl     80312a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80321a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80321d:	83 c0 0a             	add    $0xa,%eax
  803220:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803223:	8b 45 08             	mov    0x8(%ebp),%eax
  803226:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803229:	74 23                	je     80324e <realloc_block+0x358>
  80322b:	83 ec 0c             	sub    $0xc,%esp
  80322e:	ff 75 08             	pushl  0x8(%ebp)
  803231:	e8 bb f5 ff ff       	call   8027f1 <get_block_size>
  803236:	83 c4 10             	add    $0x10,%esp
  803239:	83 e8 0a             	sub    $0xa,%eax
  80323c:	83 ec 04             	sub    $0x4,%esp
  80323f:	50                   	push   %eax
  803240:	ff 75 08             	pushl  0x8(%ebp)
  803243:	ff 75 c0             	pushl  -0x40(%ebp)
  803246:	e8 c9 e2 ff ff       	call   801514 <memmove>
  80324b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80324e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803251:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803254:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803257:	88 c2                	mov    %al,%dl
  803259:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80325c:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80325e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803261:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803265:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803268:	eb 52                	jmp    8032bc <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80326a:	83 ec 0c             	sub    $0xc,%esp
  80326d:	ff 75 0c             	pushl  0xc(%ebp)
  803270:	e8 ac f5 ff ff       	call   802821 <alloc_block>
  803275:	83 c4 10             	add    $0x10,%esp
  803278:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80327b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80327f:	74 36                	je     8032b7 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803281:	83 ec 0c             	sub    $0xc,%esp
  803284:	ff 75 08             	pushl  0x8(%ebp)
  803287:	e8 65 f5 ff ff       	call   8027f1 <get_block_size>
  80328c:	83 c4 10             	add    $0x10,%esp
  80328f:	83 e8 0a             	sub    $0xa,%eax
  803292:	83 ec 04             	sub    $0x4,%esp
  803295:	50                   	push   %eax
  803296:	ff 75 08             	pushl  0x8(%ebp)
  803299:	ff 75 b8             	pushl  -0x48(%ebp)
  80329c:	e8 fb e1 ff ff       	call   80149c <memcpy>
  8032a1:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8032a4:	83 ec 0c             	sub    $0xc,%esp
  8032a7:	ff 75 08             	pushl  0x8(%ebp)
  8032aa:	e8 28 fa ff ff       	call   802cd7 <free_block>
  8032af:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8032b2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8032b5:	eb 05                	jmp    8032bc <realloc_block+0x3c6>
	}
	return NULL;
  8032b7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8032bc:	c9                   	leave  
  8032bd:	c3                   	ret    
  8032be:	66 90                	xchg   %ax,%ax

008032c0 <__udivdi3>:
  8032c0:	55                   	push   %ebp
  8032c1:	57                   	push   %edi
  8032c2:	56                   	push   %esi
  8032c3:	53                   	push   %ebx
  8032c4:	83 ec 1c             	sub    $0x1c,%esp
  8032c7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8032cb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8032cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032d3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8032d7:	89 ca                	mov    %ecx,%edx
  8032d9:	89 f8                	mov    %edi,%eax
  8032db:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8032df:	85 f6                	test   %esi,%esi
  8032e1:	75 2d                	jne    803310 <__udivdi3+0x50>
  8032e3:	39 cf                	cmp    %ecx,%edi
  8032e5:	77 65                	ja     80334c <__udivdi3+0x8c>
  8032e7:	89 fd                	mov    %edi,%ebp
  8032e9:	85 ff                	test   %edi,%edi
  8032eb:	75 0b                	jne    8032f8 <__udivdi3+0x38>
  8032ed:	b8 01 00 00 00       	mov    $0x1,%eax
  8032f2:	31 d2                	xor    %edx,%edx
  8032f4:	f7 f7                	div    %edi
  8032f6:	89 c5                	mov    %eax,%ebp
  8032f8:	31 d2                	xor    %edx,%edx
  8032fa:	89 c8                	mov    %ecx,%eax
  8032fc:	f7 f5                	div    %ebp
  8032fe:	89 c1                	mov    %eax,%ecx
  803300:	89 d8                	mov    %ebx,%eax
  803302:	f7 f5                	div    %ebp
  803304:	89 cf                	mov    %ecx,%edi
  803306:	89 fa                	mov    %edi,%edx
  803308:	83 c4 1c             	add    $0x1c,%esp
  80330b:	5b                   	pop    %ebx
  80330c:	5e                   	pop    %esi
  80330d:	5f                   	pop    %edi
  80330e:	5d                   	pop    %ebp
  80330f:	c3                   	ret    
  803310:	39 ce                	cmp    %ecx,%esi
  803312:	77 28                	ja     80333c <__udivdi3+0x7c>
  803314:	0f bd fe             	bsr    %esi,%edi
  803317:	83 f7 1f             	xor    $0x1f,%edi
  80331a:	75 40                	jne    80335c <__udivdi3+0x9c>
  80331c:	39 ce                	cmp    %ecx,%esi
  80331e:	72 0a                	jb     80332a <__udivdi3+0x6a>
  803320:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803324:	0f 87 9e 00 00 00    	ja     8033c8 <__udivdi3+0x108>
  80332a:	b8 01 00 00 00       	mov    $0x1,%eax
  80332f:	89 fa                	mov    %edi,%edx
  803331:	83 c4 1c             	add    $0x1c,%esp
  803334:	5b                   	pop    %ebx
  803335:	5e                   	pop    %esi
  803336:	5f                   	pop    %edi
  803337:	5d                   	pop    %ebp
  803338:	c3                   	ret    
  803339:	8d 76 00             	lea    0x0(%esi),%esi
  80333c:	31 ff                	xor    %edi,%edi
  80333e:	31 c0                	xor    %eax,%eax
  803340:	89 fa                	mov    %edi,%edx
  803342:	83 c4 1c             	add    $0x1c,%esp
  803345:	5b                   	pop    %ebx
  803346:	5e                   	pop    %esi
  803347:	5f                   	pop    %edi
  803348:	5d                   	pop    %ebp
  803349:	c3                   	ret    
  80334a:	66 90                	xchg   %ax,%ax
  80334c:	89 d8                	mov    %ebx,%eax
  80334e:	f7 f7                	div    %edi
  803350:	31 ff                	xor    %edi,%edi
  803352:	89 fa                	mov    %edi,%edx
  803354:	83 c4 1c             	add    $0x1c,%esp
  803357:	5b                   	pop    %ebx
  803358:	5e                   	pop    %esi
  803359:	5f                   	pop    %edi
  80335a:	5d                   	pop    %ebp
  80335b:	c3                   	ret    
  80335c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803361:	89 eb                	mov    %ebp,%ebx
  803363:	29 fb                	sub    %edi,%ebx
  803365:	89 f9                	mov    %edi,%ecx
  803367:	d3 e6                	shl    %cl,%esi
  803369:	89 c5                	mov    %eax,%ebp
  80336b:	88 d9                	mov    %bl,%cl
  80336d:	d3 ed                	shr    %cl,%ebp
  80336f:	89 e9                	mov    %ebp,%ecx
  803371:	09 f1                	or     %esi,%ecx
  803373:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803377:	89 f9                	mov    %edi,%ecx
  803379:	d3 e0                	shl    %cl,%eax
  80337b:	89 c5                	mov    %eax,%ebp
  80337d:	89 d6                	mov    %edx,%esi
  80337f:	88 d9                	mov    %bl,%cl
  803381:	d3 ee                	shr    %cl,%esi
  803383:	89 f9                	mov    %edi,%ecx
  803385:	d3 e2                	shl    %cl,%edx
  803387:	8b 44 24 08          	mov    0x8(%esp),%eax
  80338b:	88 d9                	mov    %bl,%cl
  80338d:	d3 e8                	shr    %cl,%eax
  80338f:	09 c2                	or     %eax,%edx
  803391:	89 d0                	mov    %edx,%eax
  803393:	89 f2                	mov    %esi,%edx
  803395:	f7 74 24 0c          	divl   0xc(%esp)
  803399:	89 d6                	mov    %edx,%esi
  80339b:	89 c3                	mov    %eax,%ebx
  80339d:	f7 e5                	mul    %ebp
  80339f:	39 d6                	cmp    %edx,%esi
  8033a1:	72 19                	jb     8033bc <__udivdi3+0xfc>
  8033a3:	74 0b                	je     8033b0 <__udivdi3+0xf0>
  8033a5:	89 d8                	mov    %ebx,%eax
  8033a7:	31 ff                	xor    %edi,%edi
  8033a9:	e9 58 ff ff ff       	jmp    803306 <__udivdi3+0x46>
  8033ae:	66 90                	xchg   %ax,%ax
  8033b0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8033b4:	89 f9                	mov    %edi,%ecx
  8033b6:	d3 e2                	shl    %cl,%edx
  8033b8:	39 c2                	cmp    %eax,%edx
  8033ba:	73 e9                	jae    8033a5 <__udivdi3+0xe5>
  8033bc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8033bf:	31 ff                	xor    %edi,%edi
  8033c1:	e9 40 ff ff ff       	jmp    803306 <__udivdi3+0x46>
  8033c6:	66 90                	xchg   %ax,%ax
  8033c8:	31 c0                	xor    %eax,%eax
  8033ca:	e9 37 ff ff ff       	jmp    803306 <__udivdi3+0x46>
  8033cf:	90                   	nop

008033d0 <__umoddi3>:
  8033d0:	55                   	push   %ebp
  8033d1:	57                   	push   %edi
  8033d2:	56                   	push   %esi
  8033d3:	53                   	push   %ebx
  8033d4:	83 ec 1c             	sub    $0x1c,%esp
  8033d7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8033db:	8b 74 24 34          	mov    0x34(%esp),%esi
  8033df:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8033e3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8033e7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8033eb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8033ef:	89 f3                	mov    %esi,%ebx
  8033f1:	89 fa                	mov    %edi,%edx
  8033f3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033f7:	89 34 24             	mov    %esi,(%esp)
  8033fa:	85 c0                	test   %eax,%eax
  8033fc:	75 1a                	jne    803418 <__umoddi3+0x48>
  8033fe:	39 f7                	cmp    %esi,%edi
  803400:	0f 86 a2 00 00 00    	jbe    8034a8 <__umoddi3+0xd8>
  803406:	89 c8                	mov    %ecx,%eax
  803408:	89 f2                	mov    %esi,%edx
  80340a:	f7 f7                	div    %edi
  80340c:	89 d0                	mov    %edx,%eax
  80340e:	31 d2                	xor    %edx,%edx
  803410:	83 c4 1c             	add    $0x1c,%esp
  803413:	5b                   	pop    %ebx
  803414:	5e                   	pop    %esi
  803415:	5f                   	pop    %edi
  803416:	5d                   	pop    %ebp
  803417:	c3                   	ret    
  803418:	39 f0                	cmp    %esi,%eax
  80341a:	0f 87 ac 00 00 00    	ja     8034cc <__umoddi3+0xfc>
  803420:	0f bd e8             	bsr    %eax,%ebp
  803423:	83 f5 1f             	xor    $0x1f,%ebp
  803426:	0f 84 ac 00 00 00    	je     8034d8 <__umoddi3+0x108>
  80342c:	bf 20 00 00 00       	mov    $0x20,%edi
  803431:	29 ef                	sub    %ebp,%edi
  803433:	89 fe                	mov    %edi,%esi
  803435:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803439:	89 e9                	mov    %ebp,%ecx
  80343b:	d3 e0                	shl    %cl,%eax
  80343d:	89 d7                	mov    %edx,%edi
  80343f:	89 f1                	mov    %esi,%ecx
  803441:	d3 ef                	shr    %cl,%edi
  803443:	09 c7                	or     %eax,%edi
  803445:	89 e9                	mov    %ebp,%ecx
  803447:	d3 e2                	shl    %cl,%edx
  803449:	89 14 24             	mov    %edx,(%esp)
  80344c:	89 d8                	mov    %ebx,%eax
  80344e:	d3 e0                	shl    %cl,%eax
  803450:	89 c2                	mov    %eax,%edx
  803452:	8b 44 24 08          	mov    0x8(%esp),%eax
  803456:	d3 e0                	shl    %cl,%eax
  803458:	89 44 24 04          	mov    %eax,0x4(%esp)
  80345c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803460:	89 f1                	mov    %esi,%ecx
  803462:	d3 e8                	shr    %cl,%eax
  803464:	09 d0                	or     %edx,%eax
  803466:	d3 eb                	shr    %cl,%ebx
  803468:	89 da                	mov    %ebx,%edx
  80346a:	f7 f7                	div    %edi
  80346c:	89 d3                	mov    %edx,%ebx
  80346e:	f7 24 24             	mull   (%esp)
  803471:	89 c6                	mov    %eax,%esi
  803473:	89 d1                	mov    %edx,%ecx
  803475:	39 d3                	cmp    %edx,%ebx
  803477:	0f 82 87 00 00 00    	jb     803504 <__umoddi3+0x134>
  80347d:	0f 84 91 00 00 00    	je     803514 <__umoddi3+0x144>
  803483:	8b 54 24 04          	mov    0x4(%esp),%edx
  803487:	29 f2                	sub    %esi,%edx
  803489:	19 cb                	sbb    %ecx,%ebx
  80348b:	89 d8                	mov    %ebx,%eax
  80348d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803491:	d3 e0                	shl    %cl,%eax
  803493:	89 e9                	mov    %ebp,%ecx
  803495:	d3 ea                	shr    %cl,%edx
  803497:	09 d0                	or     %edx,%eax
  803499:	89 e9                	mov    %ebp,%ecx
  80349b:	d3 eb                	shr    %cl,%ebx
  80349d:	89 da                	mov    %ebx,%edx
  80349f:	83 c4 1c             	add    $0x1c,%esp
  8034a2:	5b                   	pop    %ebx
  8034a3:	5e                   	pop    %esi
  8034a4:	5f                   	pop    %edi
  8034a5:	5d                   	pop    %ebp
  8034a6:	c3                   	ret    
  8034a7:	90                   	nop
  8034a8:	89 fd                	mov    %edi,%ebp
  8034aa:	85 ff                	test   %edi,%edi
  8034ac:	75 0b                	jne    8034b9 <__umoddi3+0xe9>
  8034ae:	b8 01 00 00 00       	mov    $0x1,%eax
  8034b3:	31 d2                	xor    %edx,%edx
  8034b5:	f7 f7                	div    %edi
  8034b7:	89 c5                	mov    %eax,%ebp
  8034b9:	89 f0                	mov    %esi,%eax
  8034bb:	31 d2                	xor    %edx,%edx
  8034bd:	f7 f5                	div    %ebp
  8034bf:	89 c8                	mov    %ecx,%eax
  8034c1:	f7 f5                	div    %ebp
  8034c3:	89 d0                	mov    %edx,%eax
  8034c5:	e9 44 ff ff ff       	jmp    80340e <__umoddi3+0x3e>
  8034ca:	66 90                	xchg   %ax,%ax
  8034cc:	89 c8                	mov    %ecx,%eax
  8034ce:	89 f2                	mov    %esi,%edx
  8034d0:	83 c4 1c             	add    $0x1c,%esp
  8034d3:	5b                   	pop    %ebx
  8034d4:	5e                   	pop    %esi
  8034d5:	5f                   	pop    %edi
  8034d6:	5d                   	pop    %ebp
  8034d7:	c3                   	ret    
  8034d8:	3b 04 24             	cmp    (%esp),%eax
  8034db:	72 06                	jb     8034e3 <__umoddi3+0x113>
  8034dd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8034e1:	77 0f                	ja     8034f2 <__umoddi3+0x122>
  8034e3:	89 f2                	mov    %esi,%edx
  8034e5:	29 f9                	sub    %edi,%ecx
  8034e7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8034eb:	89 14 24             	mov    %edx,(%esp)
  8034ee:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8034f2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8034f6:	8b 14 24             	mov    (%esp),%edx
  8034f9:	83 c4 1c             	add    $0x1c,%esp
  8034fc:	5b                   	pop    %ebx
  8034fd:	5e                   	pop    %esi
  8034fe:	5f                   	pop    %edi
  8034ff:	5d                   	pop    %ebp
  803500:	c3                   	ret    
  803501:	8d 76 00             	lea    0x0(%esi),%esi
  803504:	2b 04 24             	sub    (%esp),%eax
  803507:	19 fa                	sbb    %edi,%edx
  803509:	89 d1                	mov    %edx,%ecx
  80350b:	89 c6                	mov    %eax,%esi
  80350d:	e9 71 ff ff ff       	jmp    803483 <__umoddi3+0xb3>
  803512:	66 90                	xchg   %ax,%ax
  803514:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803518:	72 ea                	jb     803504 <__umoddi3+0x134>
  80351a:	89 d9                	mov    %ebx,%ecx
  80351c:	e9 62 ff ff ff       	jmp    803483 <__umoddi3+0xb3>
