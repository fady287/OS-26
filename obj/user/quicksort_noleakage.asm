
obj/user/quicksort_noleakage:     file format elf32-i386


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
  800031:	e8 dc 05 00 00       	call   800612 <libmain>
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
		//2012: lock the interrupt
		//sys_lock_cons();
		//2024: lock the console only using a sleepLock
		int NumOfElements;
		int *Elements;
		sys_lock_cons();
  800041:	e8 2f 24 00 00       	call   802475 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 a0 33 80 00       	push   $0x8033a0
  80004e:	e8 ed 0a 00 00       	call   800b40 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 a2 33 80 00       	push   $0x8033a2
  80005e:	e8 dd 0a 00 00       	call   800b40 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 bb 33 80 00       	push   $0x8033bb
  80006e:	e8 cd 0a 00 00       	call   800b40 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 a2 33 80 00       	push   $0x8033a2
  80007e:	e8 bd 0a 00 00       	call   800b40 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 a0 33 80 00       	push   $0x8033a0
  80008e:	e8 ad 0a 00 00       	call   800b40 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 d4 33 80 00       	push   $0x8033d4
  8000a5:	e8 6f 11 00 00       	call   801219 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 70 17 00 00       	call   801830 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 f4 33 80 00       	push   $0x8033f4
  8000ce:	e8 6d 0a 00 00       	call   800b40 <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 16 34 80 00       	push   $0x803416
  8000de:	e8 5d 0a 00 00       	call   800b40 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 24 34 80 00       	push   $0x803424
  8000ee:	e8 4d 0a 00 00       	call   800b40 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 33 34 80 00       	push   $0x803433
  8000fe:	e8 3d 0a 00 00       	call   800b40 <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 43 34 80 00       	push   $0x803443
  80010e:	e8 2d 0a 00 00       	call   800b40 <cprintf>
  800113:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800116:	e8 d4 04 00 00       	call   8005ef <getchar>
  80011b:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80011e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800122:	83 ec 0c             	sub    $0xc,%esp
  800125:	50                   	push   %eax
  800126:	e8 a5 04 00 00       	call   8005d0 <cputchar>
  80012b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	6a 0a                	push   $0xa
  800133:	e8 98 04 00 00       	call   8005d0 <cputchar>
  800138:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80013b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80013f:	74 0c                	je     80014d <_main+0x115>
  800141:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800145:	74 06                	je     80014d <_main+0x115>
  800147:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80014b:	75 b9                	jne    800106 <_main+0xce>
		}
		//2012: unlock
		sys_unlock_cons();
  80014d:	e8 3d 23 00 00       	call   80248f <sys_unlock_cons>
		//sys_unlock_cons();

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 d9 1c 00 00       	call   801e3a <malloc>
  800161:	83 c4 10             	add    $0x10,%esp
  800164:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  800167:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80016b:	83 f8 62             	cmp    $0x62,%eax
  80016e:	74 1d                	je     80018d <_main+0x155>
  800170:	83 f8 63             	cmp    $0x63,%eax
  800173:	74 2b                	je     8001a0 <_main+0x168>
  800175:	83 f8 61             	cmp    $0x61,%eax
  800178:	75 39                	jne    8001b3 <_main+0x17b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 f0             	pushl  -0x10(%ebp)
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	e8 03 03 00 00       	call   80048b <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 21 03 00 00       	call   8004bc <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 43 03 00 00       	call   8004f1 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 30 03 00 00       	call   8004f1 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	e8 fe 00 00 00       	call   8002d0 <QuickSort>
  8001d2:	83 c4 10             	add    $0x10,%esp

		//sys_lock_cons();
		sys_lock_cons();
  8001d5:	e8 9b 22 00 00       	call   802475 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 4c 34 80 00       	push   $0x80344c
  8001e2:	e8 59 09 00 00       	call   800b40 <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 a0 22 00 00       	call   80248f <sys_unlock_cons>
		//sys_unlock_cons();

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f8:	e8 e4 01 00 00       	call   8003e1 <CheckSorted>
  8001fd:	83 c4 10             	add    $0x10,%esp
  800200:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800203:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800207:	75 14                	jne    80021d <_main+0x1e5>
  800209:	83 ec 04             	sub    $0x4,%esp
  80020c:	68 80 34 80 00       	push   $0x803480
  800211:	6a 54                	push   $0x54
  800213:	68 a2 34 80 00       	push   $0x8034a2
  800218:	e8 55 06 00 00       	call   800872 <_panic>
		else
		{
			//			sys_lock_cons();
			sys_lock_cons();
  80021d:	e8 53 22 00 00       	call   802475 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 c0 34 80 00       	push   $0x8034c0
  80022a:	e8 11 09 00 00       	call   800b40 <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 f4 34 80 00       	push   $0x8034f4
  80023a:	e8 01 09 00 00       	call   800b40 <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 28 35 80 00       	push   $0x803528
  80024a:	e8 f1 08 00 00       	call   800b40 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 38 22 00 00       	call   80248f <sys_unlock_cons>
			//			sys_unlock_cons();


		}

		free(Elements) ;
  800257:	83 ec 0c             	sub    $0xc,%esp
  80025a:	ff 75 ec             	pushl  -0x14(%ebp)
  80025d:	e8 1e 1e 00 00       	call   802080 <free>
  800262:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
  800265:	e8 0b 22 00 00       	call   802475 <sys_lock_cons>
		{
			Chose = 0 ;
  80026a:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80026e:	eb 42                	jmp    8002b2 <_main+0x27a>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 5a 35 80 00       	push   $0x80355a
  800278:	e8 c3 08 00 00       	call   800b40 <cprintf>
  80027d:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800280:	e8 6a 03 00 00       	call   8005ef <getchar>
  800285:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800288:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	50                   	push   %eax
  800290:	e8 3b 03 00 00       	call   8005d0 <cputchar>
  800295:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	6a 0a                	push   $0xa
  80029d:	e8 2e 03 00 00       	call   8005d0 <cputchar>
  8002a2:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  8002a5:	83 ec 0c             	sub    $0xc,%esp
  8002a8:	6a 0a                	push   $0xa
  8002aa:	e8 21 03 00 00       	call   8005d0 <cputchar>
  8002af:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002b2:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002b6:	74 06                	je     8002be <_main+0x286>
  8002b8:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002bc:	75 b2                	jne    800270 <_main+0x238>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002be:	e8 cc 21 00 00       	call   80248f <sys_unlock_cons>
		//		sys_unlock_cons();

	} while (Chose == 'y');
  8002c3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002c7:	0f 84 74 fd ff ff    	je     800041 <_main+0x9>

}
  8002cd:	90                   	nop
  8002ce:	c9                   	leave  
  8002cf:	c3                   	ret    

008002d0 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002d0:	55                   	push   %ebp
  8002d1:	89 e5                	mov    %esp,%ebp
  8002d3:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d9:	48                   	dec    %eax
  8002da:	50                   	push   %eax
  8002db:	6a 00                	push   $0x0
  8002dd:	ff 75 0c             	pushl  0xc(%ebp)
  8002e0:	ff 75 08             	pushl  0x8(%ebp)
  8002e3:	e8 06 00 00 00       	call   8002ee <QSort>
  8002e8:	83 c4 10             	add    $0x10,%esp
}
  8002eb:	90                   	nop
  8002ec:	c9                   	leave  
  8002ed:	c3                   	ret    

008002ee <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002ee:	55                   	push   %ebp
  8002ef:	89 e5                	mov    %esp,%ebp
  8002f1:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f7:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002fa:	0f 8d de 00 00 00    	jge    8003de <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  800300:	8b 45 10             	mov    0x10(%ebp),%eax
  800303:	40                   	inc    %eax
  800304:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800307:	8b 45 14             	mov    0x14(%ebp),%eax
  80030a:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  80030d:	e9 80 00 00 00       	jmp    800392 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  800312:	ff 45 f4             	incl   -0xc(%ebp)
  800315:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800318:	3b 45 14             	cmp    0x14(%ebp),%eax
  80031b:	7f 2b                	jg     800348 <QSort+0x5a>
  80031d:	8b 45 10             	mov    0x10(%ebp),%eax
  800320:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800327:	8b 45 08             	mov    0x8(%ebp),%eax
  80032a:	01 d0                	add    %edx,%eax
  80032c:	8b 10                	mov    (%eax),%edx
  80032e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800331:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800338:	8b 45 08             	mov    0x8(%ebp),%eax
  80033b:	01 c8                	add    %ecx,%eax
  80033d:	8b 00                	mov    (%eax),%eax
  80033f:	39 c2                	cmp    %eax,%edx
  800341:	7d cf                	jge    800312 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800343:	eb 03                	jmp    800348 <QSort+0x5a>
  800345:	ff 4d f0             	decl   -0x10(%ebp)
  800348:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80034b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80034e:	7e 26                	jle    800376 <QSort+0x88>
  800350:	8b 45 10             	mov    0x10(%ebp),%eax
  800353:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80035a:	8b 45 08             	mov    0x8(%ebp),%eax
  80035d:	01 d0                	add    %edx,%eax
  80035f:	8b 10                	mov    (%eax),%edx
  800361:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800364:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80036b:	8b 45 08             	mov    0x8(%ebp),%eax
  80036e:	01 c8                	add    %ecx,%eax
  800370:	8b 00                	mov    (%eax),%eax
  800372:	39 c2                	cmp    %eax,%edx
  800374:	7e cf                	jle    800345 <QSort+0x57>

		if (i <= j)
  800376:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800379:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80037c:	7f 14                	jg     800392 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  80037e:	83 ec 04             	sub    $0x4,%esp
  800381:	ff 75 f0             	pushl  -0x10(%ebp)
  800384:	ff 75 f4             	pushl  -0xc(%ebp)
  800387:	ff 75 08             	pushl  0x8(%ebp)
  80038a:	e8 a9 00 00 00       	call   800438 <Swap>
  80038f:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800392:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800395:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800398:	0f 8e 77 ff ff ff    	jle    800315 <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  80039e:	83 ec 04             	sub    $0x4,%esp
  8003a1:	ff 75 f0             	pushl  -0x10(%ebp)
  8003a4:	ff 75 10             	pushl  0x10(%ebp)
  8003a7:	ff 75 08             	pushl  0x8(%ebp)
  8003aa:	e8 89 00 00 00       	call   800438 <Swap>
  8003af:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  8003b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003b5:	48                   	dec    %eax
  8003b6:	50                   	push   %eax
  8003b7:	ff 75 10             	pushl  0x10(%ebp)
  8003ba:	ff 75 0c             	pushl  0xc(%ebp)
  8003bd:	ff 75 08             	pushl  0x8(%ebp)
  8003c0:	e8 29 ff ff ff       	call   8002ee <QSort>
  8003c5:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  8003c8:	ff 75 14             	pushl  0x14(%ebp)
  8003cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ce:	ff 75 0c             	pushl  0xc(%ebp)
  8003d1:	ff 75 08             	pushl  0x8(%ebp)
  8003d4:	e8 15 ff ff ff       	call   8002ee <QSort>
  8003d9:	83 c4 10             	add    $0x10,%esp
  8003dc:	eb 01                	jmp    8003df <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003de:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003df:	c9                   	leave  
  8003e0:	c3                   	ret    

008003e1 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003e1:	55                   	push   %ebp
  8003e2:	89 e5                	mov    %esp,%ebp
  8003e4:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003e7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003f5:	eb 33                	jmp    80042a <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 10                	mov    (%eax),%edx
  800408:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80040b:	40                   	inc    %eax
  80040c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	01 c8                	add    %ecx,%eax
  800418:	8b 00                	mov    (%eax),%eax
  80041a:	39 c2                	cmp    %eax,%edx
  80041c:	7e 09                	jle    800427 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80041e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800425:	eb 0c                	jmp    800433 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800427:	ff 45 f8             	incl   -0x8(%ebp)
  80042a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042d:	48                   	dec    %eax
  80042e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800431:	7f c4                	jg     8003f7 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800433:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800436:	c9                   	leave  
  800437:	c3                   	ret    

00800438 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800438:	55                   	push   %ebp
  800439:	89 e5                	mov    %esp,%ebp
  80043b:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80043e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800441:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	01 d0                	add    %edx,%eax
  80044d:	8b 00                	mov    (%eax),%eax
  80044f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800452:	8b 45 0c             	mov    0xc(%ebp),%eax
  800455:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045c:	8b 45 08             	mov    0x8(%ebp),%eax
  80045f:	01 c2                	add    %eax,%edx
  800461:	8b 45 10             	mov    0x10(%ebp),%eax
  800464:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80046b:	8b 45 08             	mov    0x8(%ebp),%eax
  80046e:	01 c8                	add    %ecx,%eax
  800470:	8b 00                	mov    (%eax),%eax
  800472:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800474:	8b 45 10             	mov    0x10(%ebp),%eax
  800477:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047e:	8b 45 08             	mov    0x8(%ebp),%eax
  800481:	01 c2                	add    %eax,%edx
  800483:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800486:	89 02                	mov    %eax,(%edx)
}
  800488:	90                   	nop
  800489:	c9                   	leave  
  80048a:	c3                   	ret    

0080048b <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80048b:	55                   	push   %ebp
  80048c:	89 e5                	mov    %esp,%ebp
  80048e:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800491:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800498:	eb 17                	jmp    8004b1 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80049a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 c2                	add    %eax,%edx
  8004a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ac:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004ae:	ff 45 fc             	incl   -0x4(%ebp)
  8004b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004b4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004b7:	7c e1                	jl     80049a <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8004b9:	90                   	nop
  8004ba:	c9                   	leave  
  8004bb:	c3                   	ret    

008004bc <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8004bc:	55                   	push   %ebp
  8004bd:	89 e5                	mov    %esp,%ebp
  8004bf:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004c9:	eb 1b                	jmp    8004e6 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d8:	01 c2                	add    %eax,%edx
  8004da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004dd:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004e0:	48                   	dec    %eax
  8004e1:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004e3:	ff 45 fc             	incl   -0x4(%ebp)
  8004e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004e9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004ec:	7c dd                	jl     8004cb <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004ee:	90                   	nop
  8004ef:	c9                   	leave  
  8004f0:	c3                   	ret    

008004f1 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004f1:	55                   	push   %ebp
  8004f2:	89 e5                	mov    %esp,%ebp
  8004f4:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004fa:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004ff:	f7 e9                	imul   %ecx
  800501:	c1 f9 1f             	sar    $0x1f,%ecx
  800504:	89 d0                	mov    %edx,%eax
  800506:	29 c8                	sub    %ecx,%eax
  800508:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  80050b:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80050f:	75 07                	jne    800518 <InitializeSemiRandom+0x27>
		Repetition = 3;
  800511:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800518:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80051f:	eb 1e                	jmp    80053f <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800521:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800524:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80052b:	8b 45 08             	mov    0x8(%ebp),%eax
  80052e:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800534:	99                   	cltd   
  800535:	f7 7d f8             	idivl  -0x8(%ebp)
  800538:	89 d0                	mov    %edx,%eax
  80053a:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  80053c:	ff 45 fc             	incl   -0x4(%ebp)
  80053f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800542:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800545:	7c da                	jl     800521 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800547:	90                   	nop
  800548:	c9                   	leave  
  800549:	c3                   	ret    

0080054a <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80054a:	55                   	push   %ebp
  80054b:	89 e5                	mov    %esp,%ebp
  80054d:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800550:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800557:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80055e:	eb 42                	jmp    8005a2 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800560:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800563:	99                   	cltd   
  800564:	f7 7d f0             	idivl  -0x10(%ebp)
  800567:	89 d0                	mov    %edx,%eax
  800569:	85 c0                	test   %eax,%eax
  80056b:	75 10                	jne    80057d <PrintElements+0x33>
			cprintf("\n");
  80056d:	83 ec 0c             	sub    $0xc,%esp
  800570:	68 a0 33 80 00       	push   $0x8033a0
  800575:	e8 c6 05 00 00       	call   800b40 <cprintf>
  80057a:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80057d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800580:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	01 d0                	add    %edx,%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	50                   	push   %eax
  800592:	68 78 35 80 00       	push   $0x803578
  800597:	e8 a4 05 00 00       	call   800b40 <cprintf>
  80059c:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80059f:	ff 45 f4             	incl   -0xc(%ebp)
  8005a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a5:	48                   	dec    %eax
  8005a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8005a9:	7f b5                	jg     800560 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  8005ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	01 d0                	add    %edx,%eax
  8005ba:	8b 00                	mov    (%eax),%eax
  8005bc:	83 ec 08             	sub    $0x8,%esp
  8005bf:	50                   	push   %eax
  8005c0:	68 7d 35 80 00       	push   $0x80357d
  8005c5:	e8 76 05 00 00       	call   800b40 <cprintf>
  8005ca:	83 c4 10             	add    $0x10,%esp

}
  8005cd:	90                   	nop
  8005ce:	c9                   	leave  
  8005cf:	c3                   	ret    

008005d0 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005d0:	55                   	push   %ebp
  8005d1:	89 e5                	mov    %esp,%ebp
  8005d3:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005dc:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005e0:	83 ec 0c             	sub    $0xc,%esp
  8005e3:	50                   	push   %eax
  8005e4:	e8 d4 1f 00 00       	call   8025bd <sys_cputc>
  8005e9:	83 c4 10             	add    $0x10,%esp
}
  8005ec:	90                   	nop
  8005ed:	c9                   	leave  
  8005ee:	c3                   	ret    

008005ef <getchar>:


int
getchar(void)
{
  8005ef:	55                   	push   %ebp
  8005f0:	89 e5                	mov    %esp,%ebp
  8005f2:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005f5:	e8 62 1e 00 00       	call   80245c <sys_cgetc>
  8005fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005fd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800601:	74 f2                	je     8005f5 <getchar+0x6>
	return c;
  800603:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800606:	c9                   	leave  
  800607:	c3                   	ret    

00800608 <iscons>:

int iscons(int fdnum)
{
  800608:	55                   	push   %ebp
  800609:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80060b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800610:	5d                   	pop    %ebp
  800611:	c3                   	ret    

00800612 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800612:	55                   	push   %ebp
  800613:	89 e5                	mov    %esp,%ebp
  800615:	57                   	push   %edi
  800616:	56                   	push   %esi
  800617:	53                   	push   %ebx
  800618:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80061e:	e8 ca 20 00 00       	call   8026ed <sys_getenvindex>
  800623:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800626:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800629:	89 d0                	mov    %edx,%eax
  80062b:	c1 e0 03             	shl    $0x3,%eax
  80062e:	01 d0                	add    %edx,%eax
  800630:	c1 e0 07             	shl    $0x7,%eax
  800633:	29 d0                	sub    %edx,%eax
  800635:	c1 e0 02             	shl    $0x2,%eax
  800638:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80063d:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800642:	a1 24 40 80 00       	mov    0x804024,%eax
  800647:	8a 40 10             	mov    0x10(%eax),%al
  80064a:	84 c0                	test   %al,%al
  80064c:	74 0d                	je     80065b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80064e:	a1 24 40 80 00       	mov    0x804024,%eax
  800653:	83 c0 10             	add    $0x10,%eax
  800656:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80065b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80065f:	7e 0a                	jle    80066b <libmain+0x59>
		binaryname = argv[0];
  800661:	8b 45 0c             	mov    0xc(%ebp),%eax
  800664:	8b 00                	mov    (%eax),%eax
  800666:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80066b:	83 ec 08             	sub    $0x8,%esp
  80066e:	ff 75 0c             	pushl  0xc(%ebp)
  800671:	ff 75 08             	pushl  0x8(%ebp)
  800674:	e8 bf f9 ff ff       	call   800038 <_main>
  800679:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80067c:	a1 00 40 80 00       	mov    0x804000,%eax
  800681:	85 c0                	test   %eax,%eax
  800683:	0f 84 b7 01 00 00    	je     800840 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800689:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068f:	bb c0 36 80 00       	mov    $0x8036c0,%ebx
  800694:	ba 0e 00 00 00       	mov    $0xe,%edx
  800699:	89 c7                	mov    %eax,%edi
  80069b:	89 de                	mov    %ebx,%esi
  80069d:	89 d1                	mov    %edx,%ecx
  80069f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006a1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8006a7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8006ac:	b0 00                	mov    $0x0,%al
  8006ae:	89 d7                	mov    %edx,%edi
  8006b0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006b2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006b9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006bc:	83 ec 08             	sub    $0x8,%esp
  8006bf:	50                   	push   %eax
  8006c0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006c6:	50                   	push   %eax
  8006c7:	e8 21 22 00 00       	call   8028ed <sys_utilities>
  8006cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006cf:	e8 a1 1d 00 00       	call   802475 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d4:	83 ec 0c             	sub    $0xc,%esp
  8006d7:	68 9c 35 80 00       	push   $0x80359c
  8006dc:	e8 5f 04 00 00       	call   800b40 <cprintf>
  8006e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006e7:	85 c0                	test   %eax,%eax
  8006e9:	74 58                	je     800743 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006eb:	e8 1b 22 00 00       	call   80290b <sys_get_optimal_num_faults>
  8006f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006f9:	bb 24 37 80 00       	mov    $0x803724,%ebx
  8006fe:	ba 11 00 00 00       	mov    $0x11,%edx
  800703:	89 c7                	mov    %eax,%edi
  800705:	89 de                	mov    %ebx,%esi
  800707:	89 d1                	mov    %edx,%ecx
  800709:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80070b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80070e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800713:	b0 00                	mov    $0x0,%al
  800715:	89 d7                	mov    %edx,%edi
  800717:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800719:	83 ec 08             	sub    $0x8,%esp
  80071c:	ff 75 dc             	pushl  -0x24(%ebp)
  80071f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800725:	50                   	push   %eax
  800726:	e8 c2 21 00 00       	call   8028ed <sys_utilities>
  80072b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80072e:	83 ec 08             	sub    $0x8,%esp
  800731:	ff 75 dc             	pushl  -0x24(%ebp)
  800734:	68 c4 35 80 00       	push   $0x8035c4
  800739:	e8 02 04 00 00       	call   800b40 <cprintf>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	eb 59                	jmp    80079c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800743:	a1 24 40 80 00       	mov    0x804024,%eax
  800748:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80074e:	a1 24 40 80 00       	mov    0x804024,%eax
  800753:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800759:	83 ec 04             	sub    $0x4,%esp
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	68 e8 35 80 00       	push   $0x8035e8
  800763:	e8 d8 03 00 00       	call   800b40 <cprintf>
  800768:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076b:	a1 24 40 80 00       	mov    0x804024,%eax
  800770:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800776:	a1 24 40 80 00       	mov    0x804024,%eax
  80077b:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800781:	a1 24 40 80 00       	mov    0x804024,%eax
  800786:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80078c:	51                   	push   %ecx
  80078d:	52                   	push   %edx
  80078e:	50                   	push   %eax
  80078f:	68 10 36 80 00       	push   $0x803610
  800794:	e8 a7 03 00 00       	call   800b40 <cprintf>
  800799:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80079c:	a1 24 40 80 00       	mov    0x804024,%eax
  8007a1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8007a7:	83 ec 08             	sub    $0x8,%esp
  8007aa:	50                   	push   %eax
  8007ab:	68 68 36 80 00       	push   $0x803668
  8007b0:	e8 8b 03 00 00       	call   800b40 <cprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8007b8:	83 ec 0c             	sub    $0xc,%esp
  8007bb:	68 7c 36 80 00       	push   $0x80367c
  8007c0:	e8 7b 03 00 00       	call   800b40 <cprintf>
  8007c5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007c8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007cf:	eb 28                	jmp    8007f9 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d1:	a1 24 40 80 00       	mov    0x804024,%eax
  8007d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007d9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007df:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007e2:	83 ec 04             	sub    $0x4,%esp
  8007e5:	50                   	push   %eax
  8007e6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007e9:	68 93 36 80 00       	push   $0x803693
  8007ee:	e8 4d 03 00 00       	call   800b40 <cprintf>
  8007f3:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007f6:	ff 45 e4             	incl   -0x1c(%ebp)
  8007f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007fd:	7e d2                	jle    8007d1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 a2 36 80 00       	push   $0x8036a2
  800807:	e8 34 03 00 00       	call   800b40 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80080f:	a1 24 40 80 00       	mov    0x804024,%eax
  800814:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80081a:	83 ec 08             	sub    $0x8,%esp
  80081d:	50                   	push   %eax
  80081e:	68 a6 36 80 00       	push   $0x8036a6
  800823:	e8 18 03 00 00       	call   800b40 <cprintf>
  800828:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80082b:	83 ec 0c             	sub    $0xc,%esp
  80082e:	68 9c 35 80 00       	push   $0x80359c
  800833:	e8 08 03 00 00       	call   800b40 <cprintf>
  800838:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80083b:	e8 4f 1c 00 00       	call   80248f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800840:	e8 1f 00 00 00       	call   800864 <exit>
}
  800845:	90                   	nop
  800846:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800849:	5b                   	pop    %ebx
  80084a:	5e                   	pop    %esi
  80084b:	5f                   	pop    %edi
  80084c:	5d                   	pop    %ebp
  80084d:	c3                   	ret    

0080084e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80084e:	55                   	push   %ebp
  80084f:	89 e5                	mov    %esp,%ebp
  800851:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800854:	83 ec 0c             	sub    $0xc,%esp
  800857:	6a 00                	push   $0x0
  800859:	e8 5b 1e 00 00       	call   8026b9 <sys_destroy_env>
  80085e:	83 c4 10             	add    $0x10,%esp
}
  800861:	90                   	nop
  800862:	c9                   	leave  
  800863:	c3                   	ret    

00800864 <exit>:

void
exit(void)
{
  800864:	55                   	push   %ebp
  800865:	89 e5                	mov    %esp,%ebp
  800867:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80086a:	e8 b0 1e 00 00       	call   80271f <sys_exit_env>
}
  80086f:	90                   	nop
  800870:	c9                   	leave  
  800871:	c3                   	ret    

00800872 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800872:	55                   	push   %ebp
  800873:	89 e5                	mov    %esp,%ebp
  800875:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800878:	8d 45 10             	lea    0x10(%ebp),%eax
  80087b:	83 c0 04             	add    $0x4,%eax
  80087e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800881:	a1 28 41 80 00       	mov    0x804128,%eax
  800886:	85 c0                	test   %eax,%eax
  800888:	74 16                	je     8008a0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80088a:	a1 28 41 80 00       	mov    0x804128,%eax
  80088f:	83 ec 08             	sub    $0x8,%esp
  800892:	50                   	push   %eax
  800893:	68 88 37 80 00       	push   $0x803788
  800898:	e8 a3 02 00 00       	call   800b40 <cprintf>
  80089d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008a0:	a1 04 40 80 00       	mov    0x804004,%eax
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	ff 75 0c             	pushl  0xc(%ebp)
  8008ab:	ff 75 08             	pushl  0x8(%ebp)
  8008ae:	50                   	push   %eax
  8008af:	68 90 37 80 00       	push   $0x803790
  8008b4:	6a 74                	push   $0x74
  8008b6:	e8 b2 02 00 00       	call   800b6d <cprintf_colored>
  8008bb:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008be:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c1:	83 ec 08             	sub    $0x8,%esp
  8008c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8008c7:	50                   	push   %eax
  8008c8:	e8 04 02 00 00       	call   800ad1 <vcprintf>
  8008cd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	6a 00                	push   $0x0
  8008d5:	68 b8 37 80 00       	push   $0x8037b8
  8008da:	e8 f2 01 00 00       	call   800ad1 <vcprintf>
  8008df:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008e2:	e8 7d ff ff ff       	call   800864 <exit>

	// should not return here
	while (1) ;
  8008e7:	eb fe                	jmp    8008e7 <_panic+0x75>

008008e9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008e9:	55                   	push   %ebp
  8008ea:	89 e5                	mov    %esp,%ebp
  8008ec:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008ef:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008fd:	39 c2                	cmp    %eax,%edx
  8008ff:	74 14                	je     800915 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800901:	83 ec 04             	sub    $0x4,%esp
  800904:	68 bc 37 80 00       	push   $0x8037bc
  800909:	6a 26                	push   $0x26
  80090b:	68 08 38 80 00       	push   $0x803808
  800910:	e8 5d ff ff ff       	call   800872 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800915:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80091c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800923:	e9 c5 00 00 00       	jmp    8009ed <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800928:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80092b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	01 d0                	add    %edx,%eax
  800937:	8b 00                	mov    (%eax),%eax
  800939:	85 c0                	test   %eax,%eax
  80093b:	75 08                	jne    800945 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80093d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800940:	e9 a5 00 00 00       	jmp    8009ea <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800945:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80094c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800953:	eb 69                	jmp    8009be <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800955:	a1 24 40 80 00       	mov    0x804024,%eax
  80095a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800960:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800963:	89 d0                	mov    %edx,%eax
  800965:	01 c0                	add    %eax,%eax
  800967:	01 d0                	add    %edx,%eax
  800969:	c1 e0 03             	shl    $0x3,%eax
  80096c:	01 c8                	add    %ecx,%eax
  80096e:	8a 40 04             	mov    0x4(%eax),%al
  800971:	84 c0                	test   %al,%al
  800973:	75 46                	jne    8009bb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800975:	a1 24 40 80 00       	mov    0x804024,%eax
  80097a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800980:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800983:	89 d0                	mov    %edx,%eax
  800985:	01 c0                	add    %eax,%eax
  800987:	01 d0                	add    %edx,%eax
  800989:	c1 e0 03             	shl    $0x3,%eax
  80098c:	01 c8                	add    %ecx,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800993:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800996:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80099b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80099d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	01 c8                	add    %ecx,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009ae:	39 c2                	cmp    %eax,%edx
  8009b0:	75 09                	jne    8009bb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009b2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009b9:	eb 15                	jmp    8009d0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009bb:	ff 45 e8             	incl   -0x18(%ebp)
  8009be:	a1 24 40 80 00       	mov    0x804024,%eax
  8009c3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009cc:	39 c2                	cmp    %eax,%edx
  8009ce:	77 85                	ja     800955 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009d0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009d4:	75 14                	jne    8009ea <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009d6:	83 ec 04             	sub    $0x4,%esp
  8009d9:	68 14 38 80 00       	push   $0x803814
  8009de:	6a 3a                	push   $0x3a
  8009e0:	68 08 38 80 00       	push   $0x803808
  8009e5:	e8 88 fe ff ff       	call   800872 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009ea:	ff 45 f0             	incl   -0x10(%ebp)
  8009ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009f0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009f3:	0f 8c 2f ff ff ff    	jl     800928 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009f9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a00:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a07:	eb 26                	jmp    800a2f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a09:	a1 24 40 80 00       	mov    0x804024,%eax
  800a0e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a14:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a17:	89 d0                	mov    %edx,%eax
  800a19:	01 c0                	add    %eax,%eax
  800a1b:	01 d0                	add    %edx,%eax
  800a1d:	c1 e0 03             	shl    $0x3,%eax
  800a20:	01 c8                	add    %ecx,%eax
  800a22:	8a 40 04             	mov    0x4(%eax),%al
  800a25:	3c 01                	cmp    $0x1,%al
  800a27:	75 03                	jne    800a2c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a29:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a2c:	ff 45 e0             	incl   -0x20(%ebp)
  800a2f:	a1 24 40 80 00       	mov    0x804024,%eax
  800a34:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a3d:	39 c2                	cmp    %eax,%edx
  800a3f:	77 c8                	ja     800a09 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a44:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a47:	74 14                	je     800a5d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a49:	83 ec 04             	sub    $0x4,%esp
  800a4c:	68 68 38 80 00       	push   $0x803868
  800a51:	6a 44                	push   $0x44
  800a53:	68 08 38 80 00       	push   $0x803808
  800a58:	e8 15 fe ff ff       	call   800872 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a5d:	90                   	nop
  800a5e:	c9                   	leave  
  800a5f:	c3                   	ret    

00800a60 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a60:	55                   	push   %ebp
  800a61:	89 e5                	mov    %esp,%ebp
  800a63:	53                   	push   %ebx
  800a64:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6a:	8b 00                	mov    (%eax),%eax
  800a6c:	8d 48 01             	lea    0x1(%eax),%ecx
  800a6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a72:	89 0a                	mov    %ecx,(%edx)
  800a74:	8b 55 08             	mov    0x8(%ebp),%edx
  800a77:	88 d1                	mov    %dl,%cl
  800a79:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a7c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a83:	8b 00                	mov    (%eax),%eax
  800a85:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a8a:	75 30                	jne    800abc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a8c:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a92:	a0 40 40 80 00       	mov    0x804040,%al
  800a97:	0f b6 c0             	movzbl %al,%eax
  800a9a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a9d:	8b 09                	mov    (%ecx),%ecx
  800a9f:	89 cb                	mov    %ecx,%ebx
  800aa1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aa4:	83 c1 08             	add    $0x8,%ecx
  800aa7:	52                   	push   %edx
  800aa8:	50                   	push   %eax
  800aa9:	53                   	push   %ebx
  800aaa:	51                   	push   %ecx
  800aab:	e8 81 19 00 00       	call   802431 <sys_cputs>
  800ab0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ab3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800abc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abf:	8b 40 04             	mov    0x4(%eax),%eax
  800ac2:	8d 50 01             	lea    0x1(%eax),%edx
  800ac5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac8:	89 50 04             	mov    %edx,0x4(%eax)
}
  800acb:	90                   	nop
  800acc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800acf:	c9                   	leave  
  800ad0:	c3                   	ret    

00800ad1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ad1:	55                   	push   %ebp
  800ad2:	89 e5                	mov    %esp,%ebp
  800ad4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ada:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ae1:	00 00 00 
	b.cnt = 0;
  800ae4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800aeb:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800aee:	ff 75 0c             	pushl  0xc(%ebp)
  800af1:	ff 75 08             	pushl  0x8(%ebp)
  800af4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afa:	50                   	push   %eax
  800afb:	68 60 0a 80 00       	push   $0x800a60
  800b00:	e8 5a 02 00 00       	call   800d5f <vprintfmt>
  800b05:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b08:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800b0e:	a0 40 40 80 00       	mov    0x804040,%al
  800b13:	0f b6 c0             	movzbl %al,%eax
  800b16:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b1c:	52                   	push   %edx
  800b1d:	50                   	push   %eax
  800b1e:	51                   	push   %ecx
  800b1f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b25:	83 c0 08             	add    $0x8,%eax
  800b28:	50                   	push   %eax
  800b29:	e8 03 19 00 00       	call   802431 <sys_cputs>
  800b2e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b31:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b38:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b3e:	c9                   	leave  
  800b3f:	c3                   	ret    

00800b40 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b40:	55                   	push   %ebp
  800b41:	89 e5                	mov    %esp,%ebp
  800b43:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b46:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b4d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	83 ec 08             	sub    $0x8,%esp
  800b59:	ff 75 f4             	pushl  -0xc(%ebp)
  800b5c:	50                   	push   %eax
  800b5d:	e8 6f ff ff ff       	call   800ad1 <vcprintf>
  800b62:	83 c4 10             	add    $0x10,%esp
  800b65:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6b:	c9                   	leave  
  800b6c:	c3                   	ret    

00800b6d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b6d:	55                   	push   %ebp
  800b6e:	89 e5                	mov    %esp,%ebp
  800b70:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b73:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7d:	c1 e0 08             	shl    $0x8,%eax
  800b80:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b85:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b88:	83 c0 04             	add    $0x4,%eax
  800b8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b91:	83 ec 08             	sub    $0x8,%esp
  800b94:	ff 75 f4             	pushl  -0xc(%ebp)
  800b97:	50                   	push   %eax
  800b98:	e8 34 ff ff ff       	call   800ad1 <vcprintf>
  800b9d:	83 c4 10             	add    $0x10,%esp
  800ba0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ba3:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800baa:	07 00 00 

	return cnt;
  800bad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bb0:	c9                   	leave  
  800bb1:	c3                   	ret    

00800bb2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bb2:	55                   	push   %ebp
  800bb3:	89 e5                	mov    %esp,%ebp
  800bb5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bb8:	e8 b8 18 00 00       	call   802475 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bbd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc6:	83 ec 08             	sub    $0x8,%esp
  800bc9:	ff 75 f4             	pushl  -0xc(%ebp)
  800bcc:	50                   	push   %eax
  800bcd:	e8 ff fe ff ff       	call   800ad1 <vcprintf>
  800bd2:	83 c4 10             	add    $0x10,%esp
  800bd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bd8:	e8 b2 18 00 00       	call   80248f <sys_unlock_cons>
	return cnt;
  800bdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800be0:	c9                   	leave  
  800be1:	c3                   	ret    

00800be2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800be2:	55                   	push   %ebp
  800be3:	89 e5                	mov    %esp,%ebp
  800be5:	53                   	push   %ebx
  800be6:	83 ec 14             	sub    $0x14,%esp
  800be9:	8b 45 10             	mov    0x10(%ebp),%eax
  800bec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bef:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bf5:	8b 45 18             	mov    0x18(%ebp),%eax
  800bf8:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfd:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c00:	77 55                	ja     800c57 <printnum+0x75>
  800c02:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c05:	72 05                	jb     800c0c <printnum+0x2a>
  800c07:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c0a:	77 4b                	ja     800c57 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c0c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c0f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c12:	8b 45 18             	mov    0x18(%ebp),%eax
  800c15:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1a:	52                   	push   %edx
  800c1b:	50                   	push   %eax
  800c1c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c1f:	ff 75 f0             	pushl  -0x10(%ebp)
  800c22:	e8 01 25 00 00       	call   803128 <__udivdi3>
  800c27:	83 c4 10             	add    $0x10,%esp
  800c2a:	83 ec 04             	sub    $0x4,%esp
  800c2d:	ff 75 20             	pushl  0x20(%ebp)
  800c30:	53                   	push   %ebx
  800c31:	ff 75 18             	pushl  0x18(%ebp)
  800c34:	52                   	push   %edx
  800c35:	50                   	push   %eax
  800c36:	ff 75 0c             	pushl  0xc(%ebp)
  800c39:	ff 75 08             	pushl  0x8(%ebp)
  800c3c:	e8 a1 ff ff ff       	call   800be2 <printnum>
  800c41:	83 c4 20             	add    $0x20,%esp
  800c44:	eb 1a                	jmp    800c60 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c46:	83 ec 08             	sub    $0x8,%esp
  800c49:	ff 75 0c             	pushl  0xc(%ebp)
  800c4c:	ff 75 20             	pushl  0x20(%ebp)
  800c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c52:	ff d0                	call   *%eax
  800c54:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c57:	ff 4d 1c             	decl   0x1c(%ebp)
  800c5a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c5e:	7f e6                	jg     800c46 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c60:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c63:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c6b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c6e:	53                   	push   %ebx
  800c6f:	51                   	push   %ecx
  800c70:	52                   	push   %edx
  800c71:	50                   	push   %eax
  800c72:	e8 c1 25 00 00       	call   803238 <__umoddi3>
  800c77:	83 c4 10             	add    $0x10,%esp
  800c7a:	05 d4 3a 80 00       	add    $0x803ad4,%eax
  800c7f:	8a 00                	mov    (%eax),%al
  800c81:	0f be c0             	movsbl %al,%eax
  800c84:	83 ec 08             	sub    $0x8,%esp
  800c87:	ff 75 0c             	pushl  0xc(%ebp)
  800c8a:	50                   	push   %eax
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	ff d0                	call   *%eax
  800c90:	83 c4 10             	add    $0x10,%esp
}
  800c93:	90                   	nop
  800c94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c97:	c9                   	leave  
  800c98:	c3                   	ret    

00800c99 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c99:	55                   	push   %ebp
  800c9a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c9c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ca0:	7e 1c                	jle    800cbe <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca5:	8b 00                	mov    (%eax),%eax
  800ca7:	8d 50 08             	lea    0x8(%eax),%edx
  800caa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cad:	89 10                	mov    %edx,(%eax)
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	8b 00                	mov    (%eax),%eax
  800cb4:	83 e8 08             	sub    $0x8,%eax
  800cb7:	8b 50 04             	mov    0x4(%eax),%edx
  800cba:	8b 00                	mov    (%eax),%eax
  800cbc:	eb 40                	jmp    800cfe <getuint+0x65>
	else if (lflag)
  800cbe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cc2:	74 1e                	je     800ce2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc7:	8b 00                	mov    (%eax),%eax
  800cc9:	8d 50 04             	lea    0x4(%eax),%edx
  800ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccf:	89 10                	mov    %edx,(%eax)
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	8b 00                	mov    (%eax),%eax
  800cd6:	83 e8 04             	sub    $0x4,%eax
  800cd9:	8b 00                	mov    (%eax),%eax
  800cdb:	ba 00 00 00 00       	mov    $0x0,%edx
  800ce0:	eb 1c                	jmp    800cfe <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce5:	8b 00                	mov    (%eax),%eax
  800ce7:	8d 50 04             	lea    0x4(%eax),%edx
  800cea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ced:	89 10                	mov    %edx,(%eax)
  800cef:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf2:	8b 00                	mov    (%eax),%eax
  800cf4:	83 e8 04             	sub    $0x4,%eax
  800cf7:	8b 00                	mov    (%eax),%eax
  800cf9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cfe:	5d                   	pop    %ebp
  800cff:	c3                   	ret    

00800d00 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d00:	55                   	push   %ebp
  800d01:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d03:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d07:	7e 1c                	jle    800d25 <getint+0x25>
		return va_arg(*ap, long long);
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	8b 00                	mov    (%eax),%eax
  800d0e:	8d 50 08             	lea    0x8(%eax),%edx
  800d11:	8b 45 08             	mov    0x8(%ebp),%eax
  800d14:	89 10                	mov    %edx,(%eax)
  800d16:	8b 45 08             	mov    0x8(%ebp),%eax
  800d19:	8b 00                	mov    (%eax),%eax
  800d1b:	83 e8 08             	sub    $0x8,%eax
  800d1e:	8b 50 04             	mov    0x4(%eax),%edx
  800d21:	8b 00                	mov    (%eax),%eax
  800d23:	eb 38                	jmp    800d5d <getint+0x5d>
	else if (lflag)
  800d25:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d29:	74 1a                	je     800d45 <getint+0x45>
		return va_arg(*ap, long);
  800d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2e:	8b 00                	mov    (%eax),%eax
  800d30:	8d 50 04             	lea    0x4(%eax),%edx
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	89 10                	mov    %edx,(%eax)
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	8b 00                	mov    (%eax),%eax
  800d3d:	83 e8 04             	sub    $0x4,%eax
  800d40:	8b 00                	mov    (%eax),%eax
  800d42:	99                   	cltd   
  800d43:	eb 18                	jmp    800d5d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d45:	8b 45 08             	mov    0x8(%ebp),%eax
  800d48:	8b 00                	mov    (%eax),%eax
  800d4a:	8d 50 04             	lea    0x4(%eax),%edx
  800d4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d50:	89 10                	mov    %edx,(%eax)
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	8b 00                	mov    (%eax),%eax
  800d57:	83 e8 04             	sub    $0x4,%eax
  800d5a:	8b 00                	mov    (%eax),%eax
  800d5c:	99                   	cltd   
}
  800d5d:	5d                   	pop    %ebp
  800d5e:	c3                   	ret    

00800d5f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d5f:	55                   	push   %ebp
  800d60:	89 e5                	mov    %esp,%ebp
  800d62:	56                   	push   %esi
  800d63:	53                   	push   %ebx
  800d64:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d67:	eb 17                	jmp    800d80 <vprintfmt+0x21>
			if (ch == '\0')
  800d69:	85 db                	test   %ebx,%ebx
  800d6b:	0f 84 c1 03 00 00    	je     801132 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d71:	83 ec 08             	sub    $0x8,%esp
  800d74:	ff 75 0c             	pushl  0xc(%ebp)
  800d77:	53                   	push   %ebx
  800d78:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7b:	ff d0                	call   *%eax
  800d7d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d80:	8b 45 10             	mov    0x10(%ebp),%eax
  800d83:	8d 50 01             	lea    0x1(%eax),%edx
  800d86:	89 55 10             	mov    %edx,0x10(%ebp)
  800d89:	8a 00                	mov    (%eax),%al
  800d8b:	0f b6 d8             	movzbl %al,%ebx
  800d8e:	83 fb 25             	cmp    $0x25,%ebx
  800d91:	75 d6                	jne    800d69 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d93:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d97:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d9e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800da5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dac:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800db3:	8b 45 10             	mov    0x10(%ebp),%eax
  800db6:	8d 50 01             	lea    0x1(%eax),%edx
  800db9:	89 55 10             	mov    %edx,0x10(%ebp)
  800dbc:	8a 00                	mov    (%eax),%al
  800dbe:	0f b6 d8             	movzbl %al,%ebx
  800dc1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800dc4:	83 f8 5b             	cmp    $0x5b,%eax
  800dc7:	0f 87 3d 03 00 00    	ja     80110a <vprintfmt+0x3ab>
  800dcd:	8b 04 85 f8 3a 80 00 	mov    0x803af8(,%eax,4),%eax
  800dd4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dd6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dda:	eb d7                	jmp    800db3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ddc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800de0:	eb d1                	jmp    800db3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800de2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800de9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dec:	89 d0                	mov    %edx,%eax
  800dee:	c1 e0 02             	shl    $0x2,%eax
  800df1:	01 d0                	add    %edx,%eax
  800df3:	01 c0                	add    %eax,%eax
  800df5:	01 d8                	add    %ebx,%eax
  800df7:	83 e8 30             	sub    $0x30,%eax
  800dfa:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dfd:	8b 45 10             	mov    0x10(%ebp),%eax
  800e00:	8a 00                	mov    (%eax),%al
  800e02:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e05:	83 fb 2f             	cmp    $0x2f,%ebx
  800e08:	7e 3e                	jle    800e48 <vprintfmt+0xe9>
  800e0a:	83 fb 39             	cmp    $0x39,%ebx
  800e0d:	7f 39                	jg     800e48 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e0f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e12:	eb d5                	jmp    800de9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e14:	8b 45 14             	mov    0x14(%ebp),%eax
  800e17:	83 c0 04             	add    $0x4,%eax
  800e1a:	89 45 14             	mov    %eax,0x14(%ebp)
  800e1d:	8b 45 14             	mov    0x14(%ebp),%eax
  800e20:	83 e8 04             	sub    $0x4,%eax
  800e23:	8b 00                	mov    (%eax),%eax
  800e25:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e28:	eb 1f                	jmp    800e49 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e2a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e2e:	79 83                	jns    800db3 <vprintfmt+0x54>
				width = 0;
  800e30:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e37:	e9 77 ff ff ff       	jmp    800db3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e3c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e43:	e9 6b ff ff ff       	jmp    800db3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e48:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4d:	0f 89 60 ff ff ff    	jns    800db3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e56:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e59:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e60:	e9 4e ff ff ff       	jmp    800db3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e65:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e68:	e9 46 ff ff ff       	jmp    800db3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e6d:	8b 45 14             	mov    0x14(%ebp),%eax
  800e70:	83 c0 04             	add    $0x4,%eax
  800e73:	89 45 14             	mov    %eax,0x14(%ebp)
  800e76:	8b 45 14             	mov    0x14(%ebp),%eax
  800e79:	83 e8 04             	sub    $0x4,%eax
  800e7c:	8b 00                	mov    (%eax),%eax
  800e7e:	83 ec 08             	sub    $0x8,%esp
  800e81:	ff 75 0c             	pushl  0xc(%ebp)
  800e84:	50                   	push   %eax
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	ff d0                	call   *%eax
  800e8a:	83 c4 10             	add    $0x10,%esp
			break;
  800e8d:	e9 9b 02 00 00       	jmp    80112d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e92:	8b 45 14             	mov    0x14(%ebp),%eax
  800e95:	83 c0 04             	add    $0x4,%eax
  800e98:	89 45 14             	mov    %eax,0x14(%ebp)
  800e9b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e9e:	83 e8 04             	sub    $0x4,%eax
  800ea1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ea3:	85 db                	test   %ebx,%ebx
  800ea5:	79 02                	jns    800ea9 <vprintfmt+0x14a>
				err = -err;
  800ea7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ea9:	83 fb 64             	cmp    $0x64,%ebx
  800eac:	7f 0b                	jg     800eb9 <vprintfmt+0x15a>
  800eae:	8b 34 9d 40 39 80 00 	mov    0x803940(,%ebx,4),%esi
  800eb5:	85 f6                	test   %esi,%esi
  800eb7:	75 19                	jne    800ed2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eb9:	53                   	push   %ebx
  800eba:	68 e5 3a 80 00       	push   $0x803ae5
  800ebf:	ff 75 0c             	pushl  0xc(%ebp)
  800ec2:	ff 75 08             	pushl  0x8(%ebp)
  800ec5:	e8 70 02 00 00       	call   80113a <printfmt>
  800eca:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ecd:	e9 5b 02 00 00       	jmp    80112d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ed2:	56                   	push   %esi
  800ed3:	68 ee 3a 80 00       	push   $0x803aee
  800ed8:	ff 75 0c             	pushl  0xc(%ebp)
  800edb:	ff 75 08             	pushl  0x8(%ebp)
  800ede:	e8 57 02 00 00       	call   80113a <printfmt>
  800ee3:	83 c4 10             	add    $0x10,%esp
			break;
  800ee6:	e9 42 02 00 00       	jmp    80112d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800eeb:	8b 45 14             	mov    0x14(%ebp),%eax
  800eee:	83 c0 04             	add    $0x4,%eax
  800ef1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ef4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ef7:	83 e8 04             	sub    $0x4,%eax
  800efa:	8b 30                	mov    (%eax),%esi
  800efc:	85 f6                	test   %esi,%esi
  800efe:	75 05                	jne    800f05 <vprintfmt+0x1a6>
				p = "(null)";
  800f00:	be f1 3a 80 00       	mov    $0x803af1,%esi
			if (width > 0 && padc != '-')
  800f05:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f09:	7e 6d                	jle    800f78 <vprintfmt+0x219>
  800f0b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f0f:	74 67                	je     800f78 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f14:	83 ec 08             	sub    $0x8,%esp
  800f17:	50                   	push   %eax
  800f18:	56                   	push   %esi
  800f19:	e8 26 05 00 00       	call   801444 <strnlen>
  800f1e:	83 c4 10             	add    $0x10,%esp
  800f21:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f24:	eb 16                	jmp    800f3c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f26:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f2a:	83 ec 08             	sub    $0x8,%esp
  800f2d:	ff 75 0c             	pushl  0xc(%ebp)
  800f30:	50                   	push   %eax
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	ff d0                	call   *%eax
  800f36:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f39:	ff 4d e4             	decl   -0x1c(%ebp)
  800f3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f40:	7f e4                	jg     800f26 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f42:	eb 34                	jmp    800f78 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f44:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f48:	74 1c                	je     800f66 <vprintfmt+0x207>
  800f4a:	83 fb 1f             	cmp    $0x1f,%ebx
  800f4d:	7e 05                	jle    800f54 <vprintfmt+0x1f5>
  800f4f:	83 fb 7e             	cmp    $0x7e,%ebx
  800f52:	7e 12                	jle    800f66 <vprintfmt+0x207>
					putch('?', putdat);
  800f54:	83 ec 08             	sub    $0x8,%esp
  800f57:	ff 75 0c             	pushl  0xc(%ebp)
  800f5a:	6a 3f                	push   $0x3f
  800f5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5f:	ff d0                	call   *%eax
  800f61:	83 c4 10             	add    $0x10,%esp
  800f64:	eb 0f                	jmp    800f75 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f66:	83 ec 08             	sub    $0x8,%esp
  800f69:	ff 75 0c             	pushl  0xc(%ebp)
  800f6c:	53                   	push   %ebx
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	ff d0                	call   *%eax
  800f72:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f75:	ff 4d e4             	decl   -0x1c(%ebp)
  800f78:	89 f0                	mov    %esi,%eax
  800f7a:	8d 70 01             	lea    0x1(%eax),%esi
  800f7d:	8a 00                	mov    (%eax),%al
  800f7f:	0f be d8             	movsbl %al,%ebx
  800f82:	85 db                	test   %ebx,%ebx
  800f84:	74 24                	je     800faa <vprintfmt+0x24b>
  800f86:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f8a:	78 b8                	js     800f44 <vprintfmt+0x1e5>
  800f8c:	ff 4d e0             	decl   -0x20(%ebp)
  800f8f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f93:	79 af                	jns    800f44 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f95:	eb 13                	jmp    800faa <vprintfmt+0x24b>
				putch(' ', putdat);
  800f97:	83 ec 08             	sub    $0x8,%esp
  800f9a:	ff 75 0c             	pushl  0xc(%ebp)
  800f9d:	6a 20                	push   $0x20
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	ff d0                	call   *%eax
  800fa4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fa7:	ff 4d e4             	decl   -0x1c(%ebp)
  800faa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fae:	7f e7                	jg     800f97 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fb0:	e9 78 01 00 00       	jmp    80112d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fb5:	83 ec 08             	sub    $0x8,%esp
  800fb8:	ff 75 e8             	pushl  -0x18(%ebp)
  800fbb:	8d 45 14             	lea    0x14(%ebp),%eax
  800fbe:	50                   	push   %eax
  800fbf:	e8 3c fd ff ff       	call   800d00 <getint>
  800fc4:	83 c4 10             	add    $0x10,%esp
  800fc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd3:	85 d2                	test   %edx,%edx
  800fd5:	79 23                	jns    800ffa <vprintfmt+0x29b>
				putch('-', putdat);
  800fd7:	83 ec 08             	sub    $0x8,%esp
  800fda:	ff 75 0c             	pushl  0xc(%ebp)
  800fdd:	6a 2d                	push   $0x2d
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	ff d0                	call   *%eax
  800fe4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fed:	f7 d8                	neg    %eax
  800fef:	83 d2 00             	adc    $0x0,%edx
  800ff2:	f7 da                	neg    %edx
  800ff4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ffa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801001:	e9 bc 00 00 00       	jmp    8010c2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801006:	83 ec 08             	sub    $0x8,%esp
  801009:	ff 75 e8             	pushl  -0x18(%ebp)
  80100c:	8d 45 14             	lea    0x14(%ebp),%eax
  80100f:	50                   	push   %eax
  801010:	e8 84 fc ff ff       	call   800c99 <getuint>
  801015:	83 c4 10             	add    $0x10,%esp
  801018:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80101b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80101e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801025:	e9 98 00 00 00       	jmp    8010c2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80102a:	83 ec 08             	sub    $0x8,%esp
  80102d:	ff 75 0c             	pushl  0xc(%ebp)
  801030:	6a 58                	push   $0x58
  801032:	8b 45 08             	mov    0x8(%ebp),%eax
  801035:	ff d0                	call   *%eax
  801037:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103a:	83 ec 08             	sub    $0x8,%esp
  80103d:	ff 75 0c             	pushl  0xc(%ebp)
  801040:	6a 58                	push   $0x58
  801042:	8b 45 08             	mov    0x8(%ebp),%eax
  801045:	ff d0                	call   *%eax
  801047:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80104a:	83 ec 08             	sub    $0x8,%esp
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	6a 58                	push   $0x58
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	ff d0                	call   *%eax
  801057:	83 c4 10             	add    $0x10,%esp
			break;
  80105a:	e9 ce 00 00 00       	jmp    80112d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80105f:	83 ec 08             	sub    $0x8,%esp
  801062:	ff 75 0c             	pushl  0xc(%ebp)
  801065:	6a 30                	push   $0x30
  801067:	8b 45 08             	mov    0x8(%ebp),%eax
  80106a:	ff d0                	call   *%eax
  80106c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80106f:	83 ec 08             	sub    $0x8,%esp
  801072:	ff 75 0c             	pushl  0xc(%ebp)
  801075:	6a 78                	push   $0x78
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	ff d0                	call   *%eax
  80107c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80107f:	8b 45 14             	mov    0x14(%ebp),%eax
  801082:	83 c0 04             	add    $0x4,%eax
  801085:	89 45 14             	mov    %eax,0x14(%ebp)
  801088:	8b 45 14             	mov    0x14(%ebp),%eax
  80108b:	83 e8 04             	sub    $0x4,%eax
  80108e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801090:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801093:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80109a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010a1:	eb 1f                	jmp    8010c2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010a3:	83 ec 08             	sub    $0x8,%esp
  8010a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8010a9:	8d 45 14             	lea    0x14(%ebp),%eax
  8010ac:	50                   	push   %eax
  8010ad:	e8 e7 fb ff ff       	call   800c99 <getuint>
  8010b2:	83 c4 10             	add    $0x10,%esp
  8010b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010bb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010c2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010c9:	83 ec 04             	sub    $0x4,%esp
  8010cc:	52                   	push   %edx
  8010cd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010d0:	50                   	push   %eax
  8010d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8010d4:	ff 75 f0             	pushl  -0x10(%ebp)
  8010d7:	ff 75 0c             	pushl  0xc(%ebp)
  8010da:	ff 75 08             	pushl  0x8(%ebp)
  8010dd:	e8 00 fb ff ff       	call   800be2 <printnum>
  8010e2:	83 c4 20             	add    $0x20,%esp
			break;
  8010e5:	eb 46                	jmp    80112d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010e7:	83 ec 08             	sub    $0x8,%esp
  8010ea:	ff 75 0c             	pushl  0xc(%ebp)
  8010ed:	53                   	push   %ebx
  8010ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f1:	ff d0                	call   *%eax
  8010f3:	83 c4 10             	add    $0x10,%esp
			break;
  8010f6:	eb 35                	jmp    80112d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010f8:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010ff:	eb 2c                	jmp    80112d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801101:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801108:	eb 23                	jmp    80112d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80110a:	83 ec 08             	sub    $0x8,%esp
  80110d:	ff 75 0c             	pushl  0xc(%ebp)
  801110:	6a 25                	push   $0x25
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	ff d0                	call   *%eax
  801117:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80111a:	ff 4d 10             	decl   0x10(%ebp)
  80111d:	eb 03                	jmp    801122 <vprintfmt+0x3c3>
  80111f:	ff 4d 10             	decl   0x10(%ebp)
  801122:	8b 45 10             	mov    0x10(%ebp),%eax
  801125:	48                   	dec    %eax
  801126:	8a 00                	mov    (%eax),%al
  801128:	3c 25                	cmp    $0x25,%al
  80112a:	75 f3                	jne    80111f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80112c:	90                   	nop
		}
	}
  80112d:	e9 35 fc ff ff       	jmp    800d67 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801132:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801133:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801136:	5b                   	pop    %ebx
  801137:	5e                   	pop    %esi
  801138:	5d                   	pop    %ebp
  801139:	c3                   	ret    

0080113a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80113a:	55                   	push   %ebp
  80113b:	89 e5                	mov    %esp,%ebp
  80113d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801140:	8d 45 10             	lea    0x10(%ebp),%eax
  801143:	83 c0 04             	add    $0x4,%eax
  801146:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801149:	8b 45 10             	mov    0x10(%ebp),%eax
  80114c:	ff 75 f4             	pushl  -0xc(%ebp)
  80114f:	50                   	push   %eax
  801150:	ff 75 0c             	pushl  0xc(%ebp)
  801153:	ff 75 08             	pushl  0x8(%ebp)
  801156:	e8 04 fc ff ff       	call   800d5f <vprintfmt>
  80115b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80115e:	90                   	nop
  80115f:	c9                   	leave  
  801160:	c3                   	ret    

00801161 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801161:	55                   	push   %ebp
  801162:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801164:	8b 45 0c             	mov    0xc(%ebp),%eax
  801167:	8b 40 08             	mov    0x8(%eax),%eax
  80116a:	8d 50 01             	lea    0x1(%eax),%edx
  80116d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801170:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801173:	8b 45 0c             	mov    0xc(%ebp),%eax
  801176:	8b 10                	mov    (%eax),%edx
  801178:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117b:	8b 40 04             	mov    0x4(%eax),%eax
  80117e:	39 c2                	cmp    %eax,%edx
  801180:	73 12                	jae    801194 <sprintputch+0x33>
		*b->buf++ = ch;
  801182:	8b 45 0c             	mov    0xc(%ebp),%eax
  801185:	8b 00                	mov    (%eax),%eax
  801187:	8d 48 01             	lea    0x1(%eax),%ecx
  80118a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80118d:	89 0a                	mov    %ecx,(%edx)
  80118f:	8b 55 08             	mov    0x8(%ebp),%edx
  801192:	88 10                	mov    %dl,(%eax)
}
  801194:	90                   	nop
  801195:	5d                   	pop    %ebp
  801196:	c3                   	ret    

00801197 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801197:	55                   	push   %ebp
  801198:	89 e5                	mov    %esp,%ebp
  80119a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80119d:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	01 d0                	add    %edx,%eax
  8011ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011b8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011bc:	74 06                	je     8011c4 <vsnprintf+0x2d>
  8011be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011c2:	7f 07                	jg     8011cb <vsnprintf+0x34>
		return -E_INVAL;
  8011c4:	b8 03 00 00 00       	mov    $0x3,%eax
  8011c9:	eb 20                	jmp    8011eb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011cb:	ff 75 14             	pushl  0x14(%ebp)
  8011ce:	ff 75 10             	pushl  0x10(%ebp)
  8011d1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011d4:	50                   	push   %eax
  8011d5:	68 61 11 80 00       	push   $0x801161
  8011da:	e8 80 fb ff ff       	call   800d5f <vprintfmt>
  8011df:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011eb:	c9                   	leave  
  8011ec:	c3                   	ret    

008011ed <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011ed:	55                   	push   %ebp
  8011ee:	89 e5                	mov    %esp,%ebp
  8011f0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011f3:	8d 45 10             	lea    0x10(%ebp),%eax
  8011f6:	83 c0 04             	add    $0x4,%eax
  8011f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ff:	ff 75 f4             	pushl  -0xc(%ebp)
  801202:	50                   	push   %eax
  801203:	ff 75 0c             	pushl  0xc(%ebp)
  801206:	ff 75 08             	pushl  0x8(%ebp)
  801209:	e8 89 ff ff ff       	call   801197 <vsnprintf>
  80120e:	83 c4 10             	add    $0x10,%esp
  801211:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801214:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801217:	c9                   	leave  
  801218:	c3                   	ret    

00801219 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801219:	55                   	push   %ebp
  80121a:	89 e5                	mov    %esp,%ebp
  80121c:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80121f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801223:	74 13                	je     801238 <readline+0x1f>
		cprintf("%s", prompt);
  801225:	83 ec 08             	sub    $0x8,%esp
  801228:	ff 75 08             	pushl  0x8(%ebp)
  80122b:	68 68 3c 80 00       	push   $0x803c68
  801230:	e8 0b f9 ff ff       	call   800b40 <cprintf>
  801235:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801238:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80123f:	83 ec 0c             	sub    $0xc,%esp
  801242:	6a 00                	push   $0x0
  801244:	e8 bf f3 ff ff       	call   800608 <iscons>
  801249:	83 c4 10             	add    $0x10,%esp
  80124c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80124f:	e8 9b f3 ff ff       	call   8005ef <getchar>
  801254:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801257:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80125b:	79 22                	jns    80127f <readline+0x66>
			if (c != -E_EOF)
  80125d:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801261:	0f 84 ad 00 00 00    	je     801314 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801267:	83 ec 08             	sub    $0x8,%esp
  80126a:	ff 75 ec             	pushl  -0x14(%ebp)
  80126d:	68 6b 3c 80 00       	push   $0x803c6b
  801272:	e8 c9 f8 ff ff       	call   800b40 <cprintf>
  801277:	83 c4 10             	add    $0x10,%esp
			break;
  80127a:	e9 95 00 00 00       	jmp    801314 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80127f:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801283:	7e 34                	jle    8012b9 <readline+0xa0>
  801285:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80128c:	7f 2b                	jg     8012b9 <readline+0xa0>
			if (echoing)
  80128e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801292:	74 0e                	je     8012a2 <readline+0x89>
				cputchar(c);
  801294:	83 ec 0c             	sub    $0xc,%esp
  801297:	ff 75 ec             	pushl  -0x14(%ebp)
  80129a:	e8 31 f3 ff ff       	call   8005d0 <cputchar>
  80129f:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a5:	8d 50 01             	lea    0x1(%eax),%edx
  8012a8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012ab:	89 c2                	mov    %eax,%edx
  8012ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b0:	01 d0                	add    %edx,%eax
  8012b2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012b5:	88 10                	mov    %dl,(%eax)
  8012b7:	eb 56                	jmp    80130f <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012b9:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012bd:	75 1f                	jne    8012de <readline+0xc5>
  8012bf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012c3:	7e 19                	jle    8012de <readline+0xc5>
			if (echoing)
  8012c5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012c9:	74 0e                	je     8012d9 <readline+0xc0>
				cputchar(c);
  8012cb:	83 ec 0c             	sub    $0xc,%esp
  8012ce:	ff 75 ec             	pushl  -0x14(%ebp)
  8012d1:	e8 fa f2 ff ff       	call   8005d0 <cputchar>
  8012d6:	83 c4 10             	add    $0x10,%esp

			i--;
  8012d9:	ff 4d f4             	decl   -0xc(%ebp)
  8012dc:	eb 31                	jmp    80130f <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012de:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012e2:	74 0a                	je     8012ee <readline+0xd5>
  8012e4:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012e8:	0f 85 61 ff ff ff    	jne    80124f <readline+0x36>
			if (echoing)
  8012ee:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012f2:	74 0e                	je     801302 <readline+0xe9>
				cputchar(c);
  8012f4:	83 ec 0c             	sub    $0xc,%esp
  8012f7:	ff 75 ec             	pushl  -0x14(%ebp)
  8012fa:	e8 d1 f2 ff ff       	call   8005d0 <cputchar>
  8012ff:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801302:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801305:	8b 45 0c             	mov    0xc(%ebp),%eax
  801308:	01 d0                	add    %edx,%eax
  80130a:	c6 00 00             	movb   $0x0,(%eax)
			break;
  80130d:	eb 06                	jmp    801315 <readline+0xfc>
		}
	}
  80130f:	e9 3b ff ff ff       	jmp    80124f <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801314:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801315:	90                   	nop
  801316:	c9                   	leave  
  801317:	c3                   	ret    

00801318 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801318:	55                   	push   %ebp
  801319:	89 e5                	mov    %esp,%ebp
  80131b:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80131e:	e8 52 11 00 00       	call   802475 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801323:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801327:	74 13                	je     80133c <atomic_readline+0x24>
			cprintf("%s", prompt);
  801329:	83 ec 08             	sub    $0x8,%esp
  80132c:	ff 75 08             	pushl  0x8(%ebp)
  80132f:	68 68 3c 80 00       	push   $0x803c68
  801334:	e8 07 f8 ff ff       	call   800b40 <cprintf>
  801339:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80133c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801343:	83 ec 0c             	sub    $0xc,%esp
  801346:	6a 00                	push   $0x0
  801348:	e8 bb f2 ff ff       	call   800608 <iscons>
  80134d:	83 c4 10             	add    $0x10,%esp
  801350:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801353:	e8 97 f2 ff ff       	call   8005ef <getchar>
  801358:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80135b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80135f:	79 22                	jns    801383 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801361:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801365:	0f 84 ad 00 00 00    	je     801418 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80136b:	83 ec 08             	sub    $0x8,%esp
  80136e:	ff 75 ec             	pushl  -0x14(%ebp)
  801371:	68 6b 3c 80 00       	push   $0x803c6b
  801376:	e8 c5 f7 ff ff       	call   800b40 <cprintf>
  80137b:	83 c4 10             	add    $0x10,%esp
				break;
  80137e:	e9 95 00 00 00       	jmp    801418 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801383:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801387:	7e 34                	jle    8013bd <atomic_readline+0xa5>
  801389:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801390:	7f 2b                	jg     8013bd <atomic_readline+0xa5>
				if (echoing)
  801392:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801396:	74 0e                	je     8013a6 <atomic_readline+0x8e>
					cputchar(c);
  801398:	83 ec 0c             	sub    $0xc,%esp
  80139b:	ff 75 ec             	pushl  -0x14(%ebp)
  80139e:	e8 2d f2 ff ff       	call   8005d0 <cputchar>
  8013a3:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013a9:	8d 50 01             	lea    0x1(%eax),%edx
  8013ac:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013af:	89 c2                	mov    %eax,%edx
  8013b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b4:	01 d0                	add    %edx,%eax
  8013b6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013b9:	88 10                	mov    %dl,(%eax)
  8013bb:	eb 56                	jmp    801413 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013bd:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013c1:	75 1f                	jne    8013e2 <atomic_readline+0xca>
  8013c3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013c7:	7e 19                	jle    8013e2 <atomic_readline+0xca>
				if (echoing)
  8013c9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013cd:	74 0e                	je     8013dd <atomic_readline+0xc5>
					cputchar(c);
  8013cf:	83 ec 0c             	sub    $0xc,%esp
  8013d2:	ff 75 ec             	pushl  -0x14(%ebp)
  8013d5:	e8 f6 f1 ff ff       	call   8005d0 <cputchar>
  8013da:	83 c4 10             	add    $0x10,%esp
				i--;
  8013dd:	ff 4d f4             	decl   -0xc(%ebp)
  8013e0:	eb 31                	jmp    801413 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013e2:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013e6:	74 0a                	je     8013f2 <atomic_readline+0xda>
  8013e8:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013ec:	0f 85 61 ff ff ff    	jne    801353 <atomic_readline+0x3b>
				if (echoing)
  8013f2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013f6:	74 0e                	je     801406 <atomic_readline+0xee>
					cputchar(c);
  8013f8:	83 ec 0c             	sub    $0xc,%esp
  8013fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8013fe:	e8 cd f1 ff ff       	call   8005d0 <cputchar>
  801403:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801406:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801409:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140c:	01 d0                	add    %edx,%eax
  80140e:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801411:	eb 06                	jmp    801419 <atomic_readline+0x101>
			}
		}
  801413:	e9 3b ff ff ff       	jmp    801353 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801418:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801419:	e8 71 10 00 00       	call   80248f <sys_unlock_cons>
}
  80141e:	90                   	nop
  80141f:	c9                   	leave  
  801420:	c3                   	ret    

00801421 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801421:	55                   	push   %ebp
  801422:	89 e5                	mov    %esp,%ebp
  801424:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801427:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80142e:	eb 06                	jmp    801436 <strlen+0x15>
		n++;
  801430:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801433:	ff 45 08             	incl   0x8(%ebp)
  801436:	8b 45 08             	mov    0x8(%ebp),%eax
  801439:	8a 00                	mov    (%eax),%al
  80143b:	84 c0                	test   %al,%al
  80143d:	75 f1                	jne    801430 <strlen+0xf>
		n++;
	return n;
  80143f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801442:	c9                   	leave  
  801443:	c3                   	ret    

00801444 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801444:	55                   	push   %ebp
  801445:	89 e5                	mov    %esp,%ebp
  801447:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80144a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801451:	eb 09                	jmp    80145c <strnlen+0x18>
		n++;
  801453:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801456:	ff 45 08             	incl   0x8(%ebp)
  801459:	ff 4d 0c             	decl   0xc(%ebp)
  80145c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801460:	74 09                	je     80146b <strnlen+0x27>
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	8a 00                	mov    (%eax),%al
  801467:	84 c0                	test   %al,%al
  801469:	75 e8                	jne    801453 <strnlen+0xf>
		n++;
	return n;
  80146b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80146e:	c9                   	leave  
  80146f:	c3                   	ret    

00801470 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801470:	55                   	push   %ebp
  801471:	89 e5                	mov    %esp,%ebp
  801473:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80147c:	90                   	nop
  80147d:	8b 45 08             	mov    0x8(%ebp),%eax
  801480:	8d 50 01             	lea    0x1(%eax),%edx
  801483:	89 55 08             	mov    %edx,0x8(%ebp)
  801486:	8b 55 0c             	mov    0xc(%ebp),%edx
  801489:	8d 4a 01             	lea    0x1(%edx),%ecx
  80148c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80148f:	8a 12                	mov    (%edx),%dl
  801491:	88 10                	mov    %dl,(%eax)
  801493:	8a 00                	mov    (%eax),%al
  801495:	84 c0                	test   %al,%al
  801497:	75 e4                	jne    80147d <strcpy+0xd>
		/* do nothing */;
	return ret;
  801499:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80149c:	c9                   	leave  
  80149d:	c3                   	ret    

0080149e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80149e:	55                   	push   %ebp
  80149f:	89 e5                	mov    %esp,%ebp
  8014a1:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014b1:	eb 1f                	jmp    8014d2 <strncpy+0x34>
		*dst++ = *src;
  8014b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b6:	8d 50 01             	lea    0x1(%eax),%edx
  8014b9:	89 55 08             	mov    %edx,0x8(%ebp)
  8014bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014bf:	8a 12                	mov    (%edx),%dl
  8014c1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	84 c0                	test   %al,%al
  8014ca:	74 03                	je     8014cf <strncpy+0x31>
			src++;
  8014cc:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014cf:	ff 45 fc             	incl   -0x4(%ebp)
  8014d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014d5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014d8:	72 d9                	jb     8014b3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014da:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014dd:	c9                   	leave  
  8014de:	c3                   	ret    

008014df <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014df:	55                   	push   %ebp
  8014e0:	89 e5                	mov    %esp,%ebp
  8014e2:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014eb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ef:	74 30                	je     801521 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014f1:	eb 16                	jmp    801509 <strlcpy+0x2a>
			*dst++ = *src++;
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	8d 50 01             	lea    0x1(%eax),%edx
  8014f9:	89 55 08             	mov    %edx,0x8(%ebp)
  8014fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014ff:	8d 4a 01             	lea    0x1(%edx),%ecx
  801502:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801505:	8a 12                	mov    (%edx),%dl
  801507:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801509:	ff 4d 10             	decl   0x10(%ebp)
  80150c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801510:	74 09                	je     80151b <strlcpy+0x3c>
  801512:	8b 45 0c             	mov    0xc(%ebp),%eax
  801515:	8a 00                	mov    (%eax),%al
  801517:	84 c0                	test   %al,%al
  801519:	75 d8                	jne    8014f3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80151b:	8b 45 08             	mov    0x8(%ebp),%eax
  80151e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801521:	8b 55 08             	mov    0x8(%ebp),%edx
  801524:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801527:	29 c2                	sub    %eax,%edx
  801529:	89 d0                	mov    %edx,%eax
}
  80152b:	c9                   	leave  
  80152c:	c3                   	ret    

0080152d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80152d:	55                   	push   %ebp
  80152e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801530:	eb 06                	jmp    801538 <strcmp+0xb>
		p++, q++;
  801532:	ff 45 08             	incl   0x8(%ebp)
  801535:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801538:	8b 45 08             	mov    0x8(%ebp),%eax
  80153b:	8a 00                	mov    (%eax),%al
  80153d:	84 c0                	test   %al,%al
  80153f:	74 0e                	je     80154f <strcmp+0x22>
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	8a 10                	mov    (%eax),%dl
  801546:	8b 45 0c             	mov    0xc(%ebp),%eax
  801549:	8a 00                	mov    (%eax),%al
  80154b:	38 c2                	cmp    %al,%dl
  80154d:	74 e3                	je     801532 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	8a 00                	mov    (%eax),%al
  801554:	0f b6 d0             	movzbl %al,%edx
  801557:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155a:	8a 00                	mov    (%eax),%al
  80155c:	0f b6 c0             	movzbl %al,%eax
  80155f:	29 c2                	sub    %eax,%edx
  801561:	89 d0                	mov    %edx,%eax
}
  801563:	5d                   	pop    %ebp
  801564:	c3                   	ret    

00801565 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801565:	55                   	push   %ebp
  801566:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801568:	eb 09                	jmp    801573 <strncmp+0xe>
		n--, p++, q++;
  80156a:	ff 4d 10             	decl   0x10(%ebp)
  80156d:	ff 45 08             	incl   0x8(%ebp)
  801570:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801573:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801577:	74 17                	je     801590 <strncmp+0x2b>
  801579:	8b 45 08             	mov    0x8(%ebp),%eax
  80157c:	8a 00                	mov    (%eax),%al
  80157e:	84 c0                	test   %al,%al
  801580:	74 0e                	je     801590 <strncmp+0x2b>
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	8a 10                	mov    (%eax),%dl
  801587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158a:	8a 00                	mov    (%eax),%al
  80158c:	38 c2                	cmp    %al,%dl
  80158e:	74 da                	je     80156a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801590:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801594:	75 07                	jne    80159d <strncmp+0x38>
		return 0;
  801596:	b8 00 00 00 00       	mov    $0x0,%eax
  80159b:	eb 14                	jmp    8015b1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80159d:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a0:	8a 00                	mov    (%eax),%al
  8015a2:	0f b6 d0             	movzbl %al,%edx
  8015a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a8:	8a 00                	mov    (%eax),%al
  8015aa:	0f b6 c0             	movzbl %al,%eax
  8015ad:	29 c2                	sub    %eax,%edx
  8015af:	89 d0                	mov    %edx,%eax
}
  8015b1:	5d                   	pop    %ebp
  8015b2:	c3                   	ret    

008015b3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015b3:	55                   	push   %ebp
  8015b4:	89 e5                	mov    %esp,%ebp
  8015b6:	83 ec 04             	sub    $0x4,%esp
  8015b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bc:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015bf:	eb 12                	jmp    8015d3 <strchr+0x20>
		if (*s == c)
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	8a 00                	mov    (%eax),%al
  8015c6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015c9:	75 05                	jne    8015d0 <strchr+0x1d>
			return (char *) s;
  8015cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ce:	eb 11                	jmp    8015e1 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015d0:	ff 45 08             	incl   0x8(%ebp)
  8015d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d6:	8a 00                	mov    (%eax),%al
  8015d8:	84 c0                	test   %al,%al
  8015da:	75 e5                	jne    8015c1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015dc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015e1:	c9                   	leave  
  8015e2:	c3                   	ret    

008015e3 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015e3:	55                   	push   %ebp
  8015e4:	89 e5                	mov    %esp,%ebp
  8015e6:	83 ec 04             	sub    $0x4,%esp
  8015e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015ef:	eb 0d                	jmp    8015fe <strfind+0x1b>
		if (*s == c)
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	8a 00                	mov    (%eax),%al
  8015f6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015f9:	74 0e                	je     801609 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8015fb:	ff 45 08             	incl   0x8(%ebp)
  8015fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801601:	8a 00                	mov    (%eax),%al
  801603:	84 c0                	test   %al,%al
  801605:	75 ea                	jne    8015f1 <strfind+0xe>
  801607:	eb 01                	jmp    80160a <strfind+0x27>
		if (*s == c)
			break;
  801609:	90                   	nop
	return (char *) s;
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
  801612:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80161b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80161f:	76 63                	jbe    801684 <memset+0x75>
		uint64 data_block = c;
  801621:	8b 45 0c             	mov    0xc(%ebp),%eax
  801624:	99                   	cltd   
  801625:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801628:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80162b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80162e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801631:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801635:	c1 e0 08             	shl    $0x8,%eax
  801638:	09 45 f0             	or     %eax,-0x10(%ebp)
  80163b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80163e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801641:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801644:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801648:	c1 e0 10             	shl    $0x10,%eax
  80164b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80164e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801651:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801654:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801657:	89 c2                	mov    %eax,%edx
  801659:	b8 00 00 00 00       	mov    $0x0,%eax
  80165e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801661:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801664:	eb 18                	jmp    80167e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801666:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801669:	8d 41 08             	lea    0x8(%ecx),%eax
  80166c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80166f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801672:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801675:	89 01                	mov    %eax,(%ecx)
  801677:	89 51 04             	mov    %edx,0x4(%ecx)
  80167a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80167e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801682:	77 e2                	ja     801666 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801684:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801688:	74 23                	je     8016ad <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80168a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80168d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801690:	eb 0e                	jmp    8016a0 <memset+0x91>
			*p8++ = (uint8)c;
  801692:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801695:	8d 50 01             	lea    0x1(%eax),%edx
  801698:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80169b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80169e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a6:	89 55 10             	mov    %edx,0x10(%ebp)
  8016a9:	85 c0                	test   %eax,%eax
  8016ab:	75 e5                	jne    801692 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016b0:	c9                   	leave  
  8016b1:	c3                   	ret    

008016b2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016b2:	55                   	push   %ebp
  8016b3:	89 e5                	mov    %esp,%ebp
  8016b5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016bb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016be:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016c4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016c8:	76 24                	jbe    8016ee <memcpy+0x3c>
		while(n >= 8){
  8016ca:	eb 1c                	jmp    8016e8 <memcpy+0x36>
			*d64 = *s64;
  8016cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016cf:	8b 50 04             	mov    0x4(%eax),%edx
  8016d2:	8b 00                	mov    (%eax),%eax
  8016d4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016d7:	89 01                	mov    %eax,(%ecx)
  8016d9:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016dc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016e0:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016e4:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016e8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016ec:	77 de                	ja     8016cc <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016ee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016f2:	74 31                	je     801725 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8016f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8016fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801700:	eb 16                	jmp    801718 <memcpy+0x66>
			*d8++ = *s8++;
  801702:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801705:	8d 50 01             	lea    0x1(%eax),%edx
  801708:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80170b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80170e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801711:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801714:	8a 12                	mov    (%edx),%dl
  801716:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801718:	8b 45 10             	mov    0x10(%ebp),%eax
  80171b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80171e:	89 55 10             	mov    %edx,0x10(%ebp)
  801721:	85 c0                	test   %eax,%eax
  801723:	75 dd                	jne    801702 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801725:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
  80172d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801730:	8b 45 0c             	mov    0xc(%ebp),%eax
  801733:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801736:	8b 45 08             	mov    0x8(%ebp),%eax
  801739:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80173c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80173f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801742:	73 50                	jae    801794 <memmove+0x6a>
  801744:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801747:	8b 45 10             	mov    0x10(%ebp),%eax
  80174a:	01 d0                	add    %edx,%eax
  80174c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80174f:	76 43                	jbe    801794 <memmove+0x6a>
		s += n;
  801751:	8b 45 10             	mov    0x10(%ebp),%eax
  801754:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801757:	8b 45 10             	mov    0x10(%ebp),%eax
  80175a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80175d:	eb 10                	jmp    80176f <memmove+0x45>
			*--d = *--s;
  80175f:	ff 4d f8             	decl   -0x8(%ebp)
  801762:	ff 4d fc             	decl   -0x4(%ebp)
  801765:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801768:	8a 10                	mov    (%eax),%dl
  80176a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80176d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80176f:	8b 45 10             	mov    0x10(%ebp),%eax
  801772:	8d 50 ff             	lea    -0x1(%eax),%edx
  801775:	89 55 10             	mov    %edx,0x10(%ebp)
  801778:	85 c0                	test   %eax,%eax
  80177a:	75 e3                	jne    80175f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80177c:	eb 23                	jmp    8017a1 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80177e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801781:	8d 50 01             	lea    0x1(%eax),%edx
  801784:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801787:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80178a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80178d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801790:	8a 12                	mov    (%edx),%dl
  801792:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801794:	8b 45 10             	mov    0x10(%ebp),%eax
  801797:	8d 50 ff             	lea    -0x1(%eax),%edx
  80179a:	89 55 10             	mov    %edx,0x10(%ebp)
  80179d:	85 c0                	test   %eax,%eax
  80179f:	75 dd                	jne    80177e <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017a4:	c9                   	leave  
  8017a5:	c3                   	ret    

008017a6 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
  8017a9:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8017af:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017b8:	eb 2a                	jmp    8017e4 <memcmp+0x3e>
		if (*s1 != *s2)
  8017ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017bd:	8a 10                	mov    (%eax),%dl
  8017bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c2:	8a 00                	mov    (%eax),%al
  8017c4:	38 c2                	cmp    %al,%dl
  8017c6:	74 16                	je     8017de <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017cb:	8a 00                	mov    (%eax),%al
  8017cd:	0f b6 d0             	movzbl %al,%edx
  8017d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017d3:	8a 00                	mov    (%eax),%al
  8017d5:	0f b6 c0             	movzbl %al,%eax
  8017d8:	29 c2                	sub    %eax,%edx
  8017da:	89 d0                	mov    %edx,%eax
  8017dc:	eb 18                	jmp    8017f6 <memcmp+0x50>
		s1++, s2++;
  8017de:	ff 45 fc             	incl   -0x4(%ebp)
  8017e1:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8017e7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017ea:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ed:	85 c0                	test   %eax,%eax
  8017ef:	75 c9                	jne    8017ba <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017f1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017f6:	c9                   	leave  
  8017f7:	c3                   	ret    

008017f8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8017f8:	55                   	push   %ebp
  8017f9:	89 e5                	mov    %esp,%ebp
  8017fb:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8017fe:	8b 55 08             	mov    0x8(%ebp),%edx
  801801:	8b 45 10             	mov    0x10(%ebp),%eax
  801804:	01 d0                	add    %edx,%eax
  801806:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801809:	eb 15                	jmp    801820 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	8a 00                	mov    (%eax),%al
  801810:	0f b6 d0             	movzbl %al,%edx
  801813:	8b 45 0c             	mov    0xc(%ebp),%eax
  801816:	0f b6 c0             	movzbl %al,%eax
  801819:	39 c2                	cmp    %eax,%edx
  80181b:	74 0d                	je     80182a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80181d:	ff 45 08             	incl   0x8(%ebp)
  801820:	8b 45 08             	mov    0x8(%ebp),%eax
  801823:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801826:	72 e3                	jb     80180b <memfind+0x13>
  801828:	eb 01                	jmp    80182b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80182a:	90                   	nop
	return (void *) s;
  80182b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80182e:	c9                   	leave  
  80182f:	c3                   	ret    

00801830 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801830:	55                   	push   %ebp
  801831:	89 e5                	mov    %esp,%ebp
  801833:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801836:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80183d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801844:	eb 03                	jmp    801849 <strtol+0x19>
		s++;
  801846:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801849:	8b 45 08             	mov    0x8(%ebp),%eax
  80184c:	8a 00                	mov    (%eax),%al
  80184e:	3c 20                	cmp    $0x20,%al
  801850:	74 f4                	je     801846 <strtol+0x16>
  801852:	8b 45 08             	mov    0x8(%ebp),%eax
  801855:	8a 00                	mov    (%eax),%al
  801857:	3c 09                	cmp    $0x9,%al
  801859:	74 eb                	je     801846 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80185b:	8b 45 08             	mov    0x8(%ebp),%eax
  80185e:	8a 00                	mov    (%eax),%al
  801860:	3c 2b                	cmp    $0x2b,%al
  801862:	75 05                	jne    801869 <strtol+0x39>
		s++;
  801864:	ff 45 08             	incl   0x8(%ebp)
  801867:	eb 13                	jmp    80187c <strtol+0x4c>
	else if (*s == '-')
  801869:	8b 45 08             	mov    0x8(%ebp),%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	3c 2d                	cmp    $0x2d,%al
  801870:	75 0a                	jne    80187c <strtol+0x4c>
		s++, neg = 1;
  801872:	ff 45 08             	incl   0x8(%ebp)
  801875:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80187c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801880:	74 06                	je     801888 <strtol+0x58>
  801882:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801886:	75 20                	jne    8018a8 <strtol+0x78>
  801888:	8b 45 08             	mov    0x8(%ebp),%eax
  80188b:	8a 00                	mov    (%eax),%al
  80188d:	3c 30                	cmp    $0x30,%al
  80188f:	75 17                	jne    8018a8 <strtol+0x78>
  801891:	8b 45 08             	mov    0x8(%ebp),%eax
  801894:	40                   	inc    %eax
  801895:	8a 00                	mov    (%eax),%al
  801897:	3c 78                	cmp    $0x78,%al
  801899:	75 0d                	jne    8018a8 <strtol+0x78>
		s += 2, base = 16;
  80189b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80189f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018a6:	eb 28                	jmp    8018d0 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018a8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018ac:	75 15                	jne    8018c3 <strtol+0x93>
  8018ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b1:	8a 00                	mov    (%eax),%al
  8018b3:	3c 30                	cmp    $0x30,%al
  8018b5:	75 0c                	jne    8018c3 <strtol+0x93>
		s++, base = 8;
  8018b7:	ff 45 08             	incl   0x8(%ebp)
  8018ba:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018c1:	eb 0d                	jmp    8018d0 <strtol+0xa0>
	else if (base == 0)
  8018c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c7:	75 07                	jne    8018d0 <strtol+0xa0>
		base = 10;
  8018c9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d3:	8a 00                	mov    (%eax),%al
  8018d5:	3c 2f                	cmp    $0x2f,%al
  8018d7:	7e 19                	jle    8018f2 <strtol+0xc2>
  8018d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018dc:	8a 00                	mov    (%eax),%al
  8018de:	3c 39                	cmp    $0x39,%al
  8018e0:	7f 10                	jg     8018f2 <strtol+0xc2>
			dig = *s - '0';
  8018e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e5:	8a 00                	mov    (%eax),%al
  8018e7:	0f be c0             	movsbl %al,%eax
  8018ea:	83 e8 30             	sub    $0x30,%eax
  8018ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018f0:	eb 42                	jmp    801934 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8018f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f5:	8a 00                	mov    (%eax),%al
  8018f7:	3c 60                	cmp    $0x60,%al
  8018f9:	7e 19                	jle    801914 <strtol+0xe4>
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	8a 00                	mov    (%eax),%al
  801900:	3c 7a                	cmp    $0x7a,%al
  801902:	7f 10                	jg     801914 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801904:	8b 45 08             	mov    0x8(%ebp),%eax
  801907:	8a 00                	mov    (%eax),%al
  801909:	0f be c0             	movsbl %al,%eax
  80190c:	83 e8 57             	sub    $0x57,%eax
  80190f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801912:	eb 20                	jmp    801934 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801914:	8b 45 08             	mov    0x8(%ebp),%eax
  801917:	8a 00                	mov    (%eax),%al
  801919:	3c 40                	cmp    $0x40,%al
  80191b:	7e 39                	jle    801956 <strtol+0x126>
  80191d:	8b 45 08             	mov    0x8(%ebp),%eax
  801920:	8a 00                	mov    (%eax),%al
  801922:	3c 5a                	cmp    $0x5a,%al
  801924:	7f 30                	jg     801956 <strtol+0x126>
			dig = *s - 'A' + 10;
  801926:	8b 45 08             	mov    0x8(%ebp),%eax
  801929:	8a 00                	mov    (%eax),%al
  80192b:	0f be c0             	movsbl %al,%eax
  80192e:	83 e8 37             	sub    $0x37,%eax
  801931:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801934:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801937:	3b 45 10             	cmp    0x10(%ebp),%eax
  80193a:	7d 19                	jge    801955 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80193c:	ff 45 08             	incl   0x8(%ebp)
  80193f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801942:	0f af 45 10          	imul   0x10(%ebp),%eax
  801946:	89 c2                	mov    %eax,%edx
  801948:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80194b:	01 d0                	add    %edx,%eax
  80194d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801950:	e9 7b ff ff ff       	jmp    8018d0 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801955:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801956:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80195a:	74 08                	je     801964 <strtol+0x134>
		*endptr = (char *) s;
  80195c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195f:	8b 55 08             	mov    0x8(%ebp),%edx
  801962:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801964:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801968:	74 07                	je     801971 <strtol+0x141>
  80196a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80196d:	f7 d8                	neg    %eax
  80196f:	eb 03                	jmp    801974 <strtol+0x144>
  801971:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801974:	c9                   	leave  
  801975:	c3                   	ret    

00801976 <ltostr>:

void
ltostr(long value, char *str)
{
  801976:	55                   	push   %ebp
  801977:	89 e5                	mov    %esp,%ebp
  801979:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80197c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801983:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80198a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80198e:	79 13                	jns    8019a3 <ltostr+0x2d>
	{
		neg = 1;
  801990:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801997:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80199d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019a0:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019ab:	99                   	cltd   
  8019ac:	f7 f9                	idiv   %ecx
  8019ae:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019b4:	8d 50 01             	lea    0x1(%eax),%edx
  8019b7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ba:	89 c2                	mov    %eax,%edx
  8019bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019bf:	01 d0                	add    %edx,%eax
  8019c1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019c4:	83 c2 30             	add    $0x30,%edx
  8019c7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019c9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019cc:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019d1:	f7 e9                	imul   %ecx
  8019d3:	c1 fa 02             	sar    $0x2,%edx
  8019d6:	89 c8                	mov    %ecx,%eax
  8019d8:	c1 f8 1f             	sar    $0x1f,%eax
  8019db:	29 c2                	sub    %eax,%edx
  8019dd:	89 d0                	mov    %edx,%eax
  8019df:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019e2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019e6:	75 bb                	jne    8019a3 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019e8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f2:	48                   	dec    %eax
  8019f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8019f6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8019fa:	74 3d                	je     801a39 <ltostr+0xc3>
		start = 1 ;
  8019fc:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a03:	eb 34                	jmp    801a39 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a05:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a08:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0b:	01 d0                	add    %edx,%eax
  801a0d:	8a 00                	mov    (%eax),%al
  801a0f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a18:	01 c2                	add    %eax,%edx
  801a1a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a20:	01 c8                	add    %ecx,%eax
  801a22:	8a 00                	mov    (%eax),%al
  801a24:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a26:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a2c:	01 c2                	add    %eax,%edx
  801a2e:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a31:	88 02                	mov    %al,(%edx)
		start++ ;
  801a33:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a36:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a3c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a3f:	7c c4                	jl     801a05 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a41:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a47:	01 d0                	add    %edx,%eax
  801a49:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a4c:	90                   	nop
  801a4d:	c9                   	leave  
  801a4e:	c3                   	ret    

00801a4f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a4f:	55                   	push   %ebp
  801a50:	89 e5                	mov    %esp,%ebp
  801a52:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a55:	ff 75 08             	pushl  0x8(%ebp)
  801a58:	e8 c4 f9 ff ff       	call   801421 <strlen>
  801a5d:	83 c4 04             	add    $0x4,%esp
  801a60:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a63:	ff 75 0c             	pushl  0xc(%ebp)
  801a66:	e8 b6 f9 ff ff       	call   801421 <strlen>
  801a6b:	83 c4 04             	add    $0x4,%esp
  801a6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a71:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a78:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a7f:	eb 17                	jmp    801a98 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a81:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a84:	8b 45 10             	mov    0x10(%ebp),%eax
  801a87:	01 c2                	add    %eax,%edx
  801a89:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8f:	01 c8                	add    %ecx,%eax
  801a91:	8a 00                	mov    (%eax),%al
  801a93:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a95:	ff 45 fc             	incl   -0x4(%ebp)
  801a98:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a9b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a9e:	7c e1                	jl     801a81 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801aa0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801aa7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801aae:	eb 1f                	jmp    801acf <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ab0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ab3:	8d 50 01             	lea    0x1(%eax),%edx
  801ab6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ab9:	89 c2                	mov    %eax,%edx
  801abb:	8b 45 10             	mov    0x10(%ebp),%eax
  801abe:	01 c2                	add    %eax,%edx
  801ac0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ac3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ac6:	01 c8                	add    %ecx,%eax
  801ac8:	8a 00                	mov    (%eax),%al
  801aca:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801acc:	ff 45 f8             	incl   -0x8(%ebp)
  801acf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ad2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ad5:	7c d9                	jl     801ab0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ad7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ada:	8b 45 10             	mov    0x10(%ebp),%eax
  801add:	01 d0                	add    %edx,%eax
  801adf:	c6 00 00             	movb   $0x0,(%eax)
}
  801ae2:	90                   	nop
  801ae3:	c9                   	leave  
  801ae4:	c3                   	ret    

00801ae5 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801ae5:	55                   	push   %ebp
  801ae6:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801ae8:	8b 45 14             	mov    0x14(%ebp),%eax
  801aeb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801af1:	8b 45 14             	mov    0x14(%ebp),%eax
  801af4:	8b 00                	mov    (%eax),%eax
  801af6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801afd:	8b 45 10             	mov    0x10(%ebp),%eax
  801b00:	01 d0                	add    %edx,%eax
  801b02:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b08:	eb 0c                	jmp    801b16 <strsplit+0x31>
			*string++ = 0;
  801b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0d:	8d 50 01             	lea    0x1(%eax),%edx
  801b10:	89 55 08             	mov    %edx,0x8(%ebp)
  801b13:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b16:	8b 45 08             	mov    0x8(%ebp),%eax
  801b19:	8a 00                	mov    (%eax),%al
  801b1b:	84 c0                	test   %al,%al
  801b1d:	74 18                	je     801b37 <strsplit+0x52>
  801b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b22:	8a 00                	mov    (%eax),%al
  801b24:	0f be c0             	movsbl %al,%eax
  801b27:	50                   	push   %eax
  801b28:	ff 75 0c             	pushl  0xc(%ebp)
  801b2b:	e8 83 fa ff ff       	call   8015b3 <strchr>
  801b30:	83 c4 08             	add    $0x8,%esp
  801b33:	85 c0                	test   %eax,%eax
  801b35:	75 d3                	jne    801b0a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b37:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	84 c0                	test   %al,%al
  801b3e:	74 5a                	je     801b9a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b40:	8b 45 14             	mov    0x14(%ebp),%eax
  801b43:	8b 00                	mov    (%eax),%eax
  801b45:	83 f8 0f             	cmp    $0xf,%eax
  801b48:	75 07                	jne    801b51 <strsplit+0x6c>
		{
			return 0;
  801b4a:	b8 00 00 00 00       	mov    $0x0,%eax
  801b4f:	eb 66                	jmp    801bb7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b51:	8b 45 14             	mov    0x14(%ebp),%eax
  801b54:	8b 00                	mov    (%eax),%eax
  801b56:	8d 48 01             	lea    0x1(%eax),%ecx
  801b59:	8b 55 14             	mov    0x14(%ebp),%edx
  801b5c:	89 0a                	mov    %ecx,(%edx)
  801b5e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b65:	8b 45 10             	mov    0x10(%ebp),%eax
  801b68:	01 c2                	add    %eax,%edx
  801b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b6f:	eb 03                	jmp    801b74 <strsplit+0x8f>
			string++;
  801b71:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b74:	8b 45 08             	mov    0x8(%ebp),%eax
  801b77:	8a 00                	mov    (%eax),%al
  801b79:	84 c0                	test   %al,%al
  801b7b:	74 8b                	je     801b08 <strsplit+0x23>
  801b7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b80:	8a 00                	mov    (%eax),%al
  801b82:	0f be c0             	movsbl %al,%eax
  801b85:	50                   	push   %eax
  801b86:	ff 75 0c             	pushl  0xc(%ebp)
  801b89:	e8 25 fa ff ff       	call   8015b3 <strchr>
  801b8e:	83 c4 08             	add    $0x8,%esp
  801b91:	85 c0                	test   %eax,%eax
  801b93:	74 dc                	je     801b71 <strsplit+0x8c>
			string++;
	}
  801b95:	e9 6e ff ff ff       	jmp    801b08 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b9a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b9b:	8b 45 14             	mov    0x14(%ebp),%eax
  801b9e:	8b 00                	mov    (%eax),%eax
  801ba0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba7:	8b 45 10             	mov    0x10(%ebp),%eax
  801baa:	01 d0                	add    %edx,%eax
  801bac:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bb2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bb7:	c9                   	leave  
  801bb8:	c3                   	ret    

00801bb9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bb9:	55                   	push   %ebp
  801bba:	89 e5                	mov    %esp,%ebp
  801bbc:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bc5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bcc:	eb 4a                	jmp    801c18 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd4:	01 c2                	add    %eax,%edx
  801bd6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bdc:	01 c8                	add    %ecx,%eax
  801bde:	8a 00                	mov    (%eax),%al
  801be0:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801be2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be8:	01 d0                	add    %edx,%eax
  801bea:	8a 00                	mov    (%eax),%al
  801bec:	3c 40                	cmp    $0x40,%al
  801bee:	7e 25                	jle    801c15 <str2lower+0x5c>
  801bf0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	8a 00                	mov    (%eax),%al
  801bfa:	3c 5a                	cmp    $0x5a,%al
  801bfc:	7f 17                	jg     801c15 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801bfe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c01:	8b 45 08             	mov    0x8(%ebp),%eax
  801c04:	01 d0                	add    %edx,%eax
  801c06:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c09:	8b 55 08             	mov    0x8(%ebp),%edx
  801c0c:	01 ca                	add    %ecx,%edx
  801c0e:	8a 12                	mov    (%edx),%dl
  801c10:	83 c2 20             	add    $0x20,%edx
  801c13:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c15:	ff 45 fc             	incl   -0x4(%ebp)
  801c18:	ff 75 0c             	pushl  0xc(%ebp)
  801c1b:	e8 01 f8 ff ff       	call   801421 <strlen>
  801c20:	83 c4 04             	add    $0x4,%esp
  801c23:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c26:	7f a6                	jg     801bce <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c28:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c2b:	c9                   	leave  
  801c2c:	c3                   	ret    

00801c2d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c2d:	55                   	push   %ebp
  801c2e:	89 e5                	mov    %esp,%ebp
  801c30:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c33:	a1 10 40 80 00       	mov    0x804010,%eax
  801c38:	85 c0                	test   %eax,%eax
  801c3a:	74 2d                	je     801c69 <uheap_init+0x3c>
	{
		buddy_init();
  801c3c:	e8 38 0d 00 00       	call   802979 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c41:	e8 e2 0b 00 00       	call   802828 <sys_get_uheap_strategy>
  801c46:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801c4b:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801c52:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c55:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801c5c:	00 00 80 
		__firstTimeFlag = 0;
  801c5f:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801c66:	00 00 00 
	}
}
  801c69:	90                   	nop
  801c6a:	c9                   	leave  
  801c6b:	c3                   	ret    

00801c6c <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c6c:	55                   	push   %ebp
  801c6d:	89 e5                	mov    %esp,%ebp
  801c6f:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c72:	8b 45 08             	mov    0x8(%ebp),%eax
  801c75:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c7b:	05 00 00 00 80       	add    $0x80000000,%eax
  801c80:	c1 e8 0c             	shr    $0xc,%eax
  801c83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c86:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c89:	c9                   	leave  
  801c8a:	c3                   	ret    

00801c8b <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c8b:	55                   	push   %ebp
  801c8c:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c91:	05 00 00 08 00       	add    $0x80000,%eax
  801c96:	c1 e0 0c             	shl    $0xc,%eax
}
  801c99:	5d                   	pop    %ebp
  801c9a:	c3                   	ret    

00801c9b <uremgap>:

void uremgap(uint32 curgap)
{
  801c9b:	55                   	push   %ebp
  801c9c:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca1:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ca8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cad:	74 1d                	je     801ccc <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801caf:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cb9:	8b 55 08             	mov    0x8(%ebp),%edx
  801cbc:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801cc3:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801cca:	eb 0f                	jmp    801cdb <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccf:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801cd6:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cde:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ce5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cea:	74 1d                	je     801d09 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801cec:	8b 45 08             	mov    0x8(%ebp),%eax
  801cef:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801cf6:	8b 55 08             	mov    0x8(%ebp),%edx
  801cf9:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801d00:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801d07:	eb 0f                	jmp    801d18 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d09:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801d13:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801d18:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1b:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801d22:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d26:	8b 45 08             	mov    0x8(%ebp),%eax
  801d29:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801d30:	00 00 00 a0 
}
  801d34:	90                   	nop
  801d35:	5d                   	pop    %ebp
  801d36:	c3                   	ret    

00801d37 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d37:	55                   	push   %ebp
  801d38:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3d:	8b 55 08             	mov    0x8(%ebp),%edx
  801d40:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801d47:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d4e:	75 1a                	jne    801d6a <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d50:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801d56:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d59:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801d60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d63:	a3 08 40 80 00       	mov    %eax,0x804008
  801d68:	eb 21                	jmp    801d8b <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6d:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801d74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d77:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d81:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d84:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d8e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801d95:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d9a:	74 16                	je     801db2 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d9f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801da6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da9:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801db0:	eb 08                	jmp    801dba <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801db2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db5:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801dba:	90                   	nop
  801dbb:	5d                   	pop    %ebp
  801dbc:	c3                   	ret    

00801dbd <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801dbd:	55                   	push   %ebp
  801dbe:	89 e5                	mov    %esp,%ebp
  801dc0:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801dc3:	83 ec 0c             	sub    $0xc,%esp
  801dc6:	68 00 10 00 00       	push   $0x1000
  801dcb:	e8 6a 00 00 00       	call   801e3a <malloc>
  801dd0:	83 c4 10             	add    $0x10,%esp
  801dd3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801dd6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dda:	75 07                	jne    801de3 <create_buddy_space+0x26>
  801ddc:	b8 00 00 00 00       	mov    $0x0,%eax
  801de1:	eb 22                	jmp    801e05 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801de3:	83 ec 0c             	sub    $0xc,%esp
  801de6:	ff 75 f4             	pushl  -0xc(%ebp)
  801de9:	e8 7e fe ff ff       	call   801c6c <ugetindex>
  801dee:	83 c4 10             	add    $0x10,%esp
  801df1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801df4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df7:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801dfe:	01 00 00 00 
	return va;
  801e02:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e05:	c9                   	leave  
  801e06:	c3                   	ret    

00801e07 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e07:	55                   	push   %ebp
  801e08:	89 e5                	mov    %esp,%ebp
  801e0a:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e0d:	ff 75 08             	pushl  0x8(%ebp)
  801e10:	e8 57 fe ff ff       	call   801c6c <ugetindex>
  801e15:	83 c4 04             	add    $0x4,%esp
  801e18:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1e:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801e25:	00 00 00 00 
	free(va);
  801e29:	83 ec 0c             	sub    $0xc,%esp
  801e2c:	ff 75 08             	pushl  0x8(%ebp)
  801e2f:	e8 4c 02 00 00       	call   802080 <free>
  801e34:	83 c4 10             	add    $0x10,%esp
}
  801e37:	90                   	nop
  801e38:	c9                   	leave  
  801e39:	c3                   	ret    

00801e3a <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e3a:	55                   	push   %ebp
  801e3b:	89 e5                	mov    %esp,%ebp
  801e3d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e40:	e8 e8 fd ff ff       	call   801c2d <uheap_init>
	if (size == 0) return NULL ;
  801e45:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e49:	75 0a                	jne    801e55 <malloc+0x1b>
  801e4b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e50:	e9 29 02 00 00       	jmp    80207e <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e55:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e5c:	77 13                	ja     801e71 <malloc+0x37>
  801e5e:	83 ec 0c             	sub    $0xc,%esp
  801e61:	ff 75 08             	pushl  0x8(%ebp)
  801e64:	e8 ca 0b 00 00       	call   802a33 <alloc_block>
  801e69:	83 c4 10             	add    $0x10,%esp
  801e6c:	e9 0d 02 00 00       	jmp    80207e <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e71:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e78:	76 0a                	jbe    801e84 <malloc+0x4a>
  801e7a:	b8 00 00 00 00       	mov    $0x0,%eax
  801e7f:	e9 fa 01 00 00       	jmp    80207e <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801e84:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e8b:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e91:	01 d0                	add    %edx,%eax
  801e93:	48                   	dec    %eax
  801e94:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e97:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e9a:	ba 00 00 00 00       	mov    $0x0,%edx
  801e9f:	f7 75 ec             	divl   -0x14(%ebp)
  801ea2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea5:	29 d0                	sub    %edx,%eax
  801ea7:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801eaa:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801eb1:	a1 08 40 80 00       	mov    0x804008,%eax
  801eb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eb9:	eb 4b                	jmp    801f06 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ebb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebe:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ec5:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ec8:	75 08                	jne    801ed2 <malloc+0x98>
			mx = cur;
  801eca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ecd:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ed0:	eb 3d                	jmp    801f0f <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ed2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ed9:	74 18                	je     801ef3 <malloc+0xb9>
  801edb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ede:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801ee5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801eef:	39 c2                	cmp    %eax,%edx
  801ef1:	73 06                	jae    801ef9 <malloc+0xbf>
  801ef3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ef9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801f03:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f06:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f0d:	75 ac                	jne    801ebb <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f0f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f16:	0f 84 a3 00 00 00    	je     801fbf <malloc+0x185>
  801f1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f1f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f26:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f29:	0f 86 90 00 00 00    	jbe    801fbf <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f2f:	83 ec 0c             	sub    $0xc,%esp
  801f32:	ff 75 f0             	pushl  -0x10(%ebp)
  801f35:	e8 51 fd ff ff       	call   801c8b <ugetaddr>
  801f3a:	83 c4 10             	add    $0x10,%esp
  801f3d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f43:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f4a:	2b 45 08             	sub    0x8(%ebp),%eax
  801f4d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f50:	8b 45 08             	mov    0x8(%ebp),%eax
  801f53:	c1 e8 0c             	shr    $0xc,%eax
  801f56:	89 c2                	mov    %eax,%edx
  801f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f5b:	01 d0                	add    %edx,%eax
  801f5d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f63:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801f6a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f6d:	83 ec 0c             	sub    $0xc,%esp
  801f70:	ff 75 f0             	pushl  -0x10(%ebp)
  801f73:	e8 23 fd ff ff       	call   801c9b <uremgap>
  801f78:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7e:	8b 55 08             	mov    0x8(%ebp),%edx
  801f81:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801f88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f8b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f8e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801f95:	83 ec 08             	sub    $0x8,%esp
  801f98:	ff 75 dc             	pushl  -0x24(%ebp)
  801f9b:	ff 75 d8             	pushl  -0x28(%ebp)
  801f9e:	e8 94 fd ff ff       	call   801d37 <uaddgap>
  801fa3:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fa6:	83 ec 08             	sub    $0x8,%esp
  801fa9:	ff 75 08             	pushl  0x8(%ebp)
  801fac:	ff 75 e4             	pushl  -0x1c(%ebp)
  801faf:	e8 a9 09 00 00       	call   80295d <sys_allocate_user_mem>
  801fb4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fb7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fba:	e9 bf 00 00 00       	jmp    80207e <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fbf:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fc6:	74 51                	je     802019 <malloc+0x1df>
  801fc8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fcb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fd2:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fd5:	75 42                	jne    802019 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801fd7:	83 ec 0c             	sub    $0xc,%esp
  801fda:	ff 75 f0             	pushl  -0x10(%ebp)
  801fdd:	e8 a9 fc ff ff       	call   801c8b <ugetaddr>
  801fe2:	83 c4 10             	add    $0x10,%esp
  801fe5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801fe8:	83 ec 0c             	sub    $0xc,%esp
  801feb:	ff 75 f0             	pushl  -0x10(%ebp)
  801fee:	e8 a8 fc ff ff       	call   801c9b <uremgap>
  801ff3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ff6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ff9:	8b 55 08             	mov    0x8(%ebp),%edx
  801ffc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802003:	83 ec 08             	sub    $0x8,%esp
  802006:	ff 75 08             	pushl  0x8(%ebp)
  802009:	ff 75 d4             	pushl  -0x2c(%ebp)
  80200c:	e8 4c 09 00 00       	call   80295d <sys_allocate_user_mem>
  802011:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802014:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802017:	eb 65                	jmp    80207e <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802019:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80201e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802023:	29 c2                	sub    %eax,%edx
  802025:	89 d0                	mov    %edx,%eax
  802027:	3b 45 08             	cmp    0x8(%ebp),%eax
  80202a:	73 07                	jae    802033 <malloc+0x1f9>
  80202c:	b8 00 00 00 00       	mov    $0x0,%eax
  802031:	eb 4b                	jmp    80207e <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802033:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802038:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80203b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80203e:	83 ec 0c             	sub    $0xc,%esp
  802041:	50                   	push   %eax
  802042:	e8 25 fc ff ff       	call   801c6c <ugetindex>
  802047:	83 c4 10             	add    $0x10,%esp
  80204a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80204d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802050:	8b 55 08             	mov    0x8(%ebp),%edx
  802053:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  80205a:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802060:	8b 45 08             	mov    0x8(%ebp),%eax
  802063:	01 d0                	add    %edx,%eax
  802065:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  80206a:	83 ec 08             	sub    $0x8,%esp
  80206d:	ff 75 08             	pushl  0x8(%ebp)
  802070:	ff 75 d0             	pushl  -0x30(%ebp)
  802073:	e8 e5 08 00 00       	call   80295d <sys_allocate_user_mem>
  802078:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80207b:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80207e:	c9                   	leave  
  80207f:	c3                   	ret    

00802080 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802080:	55                   	push   %ebp
  802081:	89 e5                	mov    %esp,%ebp
  802083:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802086:	8b 45 08             	mov    0x8(%ebp),%eax
  802089:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80208c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80208f:	85 c0                	test   %eax,%eax
  802091:	0f 89 fd 01 00 00    	jns    802294 <free+0x214>
  802097:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80209c:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80209f:	0f 83 ef 01 00 00    	jae    802294 <free+0x214>
  8020a5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020a9:	0f 84 e5 01 00 00    	je     802294 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b2:	50                   	push   %eax
  8020b3:	e8 b4 fb ff ff       	call   801c6c <ugetindex>
  8020b8:	83 c4 04             	add    $0x4,%esp
  8020bb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c1:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8020c8:	85 c0                	test   %eax,%eax
  8020ca:	74 13                	je     8020df <free+0x5f>
		free_block(virtual_address);
  8020cc:	83 ec 0c             	sub    $0xc,%esp
  8020cf:	ff 75 08             	pushl  0x8(%ebp)
  8020d2:	e8 12 0e 00 00       	call   802ee9 <free_block>
  8020d7:	83 c4 10             	add    $0x10,%esp
		return;
  8020da:	e9 b9 01 00 00       	jmp    802298 <free+0x218>
	}
	uint32 size = usz[index];
  8020df:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ef:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8020f2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020f9:	a1 08 40 80 00       	mov    0x804008,%eax
  8020fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802101:	eb 1b                	jmp    80211e <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802103:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802106:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802109:	73 1e                	jae    802129 <free+0xa9>
  80210b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80210e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802111:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802114:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80211b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80211e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802125:	75 dc                	jne    802103 <free+0x83>
  802127:	eb 01                	jmp    80212a <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802129:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80212a:	83 ec 08             	sub    $0x8,%esp
  80212d:	ff 75 e0             	pushl  -0x20(%ebp)
  802130:	ff 75 f0             	pushl  -0x10(%ebp)
  802133:	e8 ff fb ff ff       	call   801d37 <uaddgap>
  802138:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80213b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  802145:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802148:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  802152:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802155:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80215c:	74 55                	je     8021b3 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80215e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802161:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802168:	c1 e8 0c             	shr    $0xc,%eax
  80216b:	89 c2                	mov    %eax,%edx
  80216d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802170:	01 d0                	add    %edx,%eax
  802172:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802175:	75 3c                	jne    8021b3 <free+0x133>
			usz[cur] += usz[nxt];
  802177:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80217a:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  802181:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802184:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80218b:	01 c2                	add    %eax,%edx
  80218d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802190:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  802197:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80219a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021a1:	00 00 00 00 
			uremgap(nxt);
  8021a5:	83 ec 0c             	sub    $0xc,%esp
  8021a8:	ff 75 dc             	pushl  -0x24(%ebp)
  8021ab:	e8 eb fa ff ff       	call   801c9b <uremgap>
  8021b0:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021b3:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021ba:	74 5b                	je     802217 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021bf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021c6:	c1 e8 0c             	shr    $0xc,%eax
  8021c9:	89 c2                	mov    %eax,%edx
  8021cb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021ce:	01 d0                	add    %edx,%eax
  8021d0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021d3:	75 42                	jne    802217 <free+0x197>
			usz[prv] += usz[cur];
  8021d5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021d8:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8021df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021e2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021e9:	01 c2                	add    %eax,%edx
  8021eb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021ee:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  8021f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021f8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021ff:	00 00 00 00 
			uremgap(cur);
  802203:	83 ec 0c             	sub    $0xc,%esp
  802206:	ff 75 e0             	pushl  -0x20(%ebp)
  802209:	e8 8d fa ff ff       	call   801c9b <uremgap>
  80220e:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802211:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802214:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802217:	83 ec 08             	sub    $0x8,%esp
  80221a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80221d:	ff 75 ec             	pushl  -0x14(%ebp)
  802220:	e8 1c 07 00 00       	call   802941 <sys_free_user_mem>
  802225:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802228:	eb 5c                	jmp    802286 <free+0x206>
		uint32 tmp = ULastGap;
  80222a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80222f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802232:	83 ec 0c             	sub    $0xc,%esp
  802235:	ff 75 d4             	pushl  -0x2c(%ebp)
  802238:	e8 4e fa ff ff       	call   801c8b <ugetaddr>
  80223d:	83 c4 10             	add    $0x10,%esp
  802240:	89 c2                	mov    %eax,%edx
  802242:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802245:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80224c:	01 c2                	add    %eax,%edx
  80224e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802253:	39 c2                	cmp    %eax,%edx
  802255:	75 40                	jne    802297 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802257:	83 ec 0c             	sub    $0xc,%esp
  80225a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80225d:	e8 29 fa ff ff       	call   801c8b <ugetaddr>
  802262:	83 c4 10             	add    $0x10,%esp
  802265:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  80226a:	83 ec 0c             	sub    $0xc,%esp
  80226d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802270:	e8 26 fa ff ff       	call   801c9b <uremgap>
  802275:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802278:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80227b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802282:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802286:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80228b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802290:	75 98                	jne    80222a <free+0x1aa>
  802292:	eb 04                	jmp    802298 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802294:	90                   	nop
  802295:	eb 01                	jmp    802298 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802297:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802298:	c9                   	leave  
  802299:	c3                   	ret    

0080229a <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80229a:	55                   	push   %ebp
  80229b:	89 e5                	mov    %esp,%ebp
  80229d:	83 ec 38             	sub    $0x38,%esp
  8022a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8022a3:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022a6:	e8 82 f9 ff ff       	call   801c2d <uheap_init>
	if (size == 0) return NULL ;
  8022ab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022af:	75 0a                	jne    8022bb <smalloc+0x21>
  8022b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8022b6:	e9 87 00 00 00       	jmp    802342 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022bb:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c8:	01 d0                	add    %edx,%eax
  8022ca:	48                   	dec    %eax
  8022cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022d1:	ba 00 00 00 00       	mov    $0x0,%edx
  8022d6:	f7 75 f4             	divl   -0xc(%ebp)
  8022d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022dc:	29 d0                	sub    %edx,%eax
  8022de:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022e1:	83 ec 0c             	sub    $0xc,%esp
  8022e4:	ff 75 ec             	pushl  -0x14(%ebp)
  8022e7:	e8 4e fb ff ff       	call   801e3a <malloc>
  8022ec:	83 c4 10             	add    $0x10,%esp
  8022ef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022f2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022f6:	75 07                	jne    8022ff <smalloc+0x65>
  8022f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8022fd:	eb 43                	jmp    802342 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8022ff:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802303:	ff 75 e8             	pushl  -0x18(%ebp)
  802306:	50                   	push   %eax
  802307:	ff 75 0c             	pushl  0xc(%ebp)
  80230a:	ff 75 08             	pushl  0x8(%ebp)
  80230d:	e8 eb 02 00 00       	call   8025fd <sys_create_shared_object>
  802312:	83 c4 10             	add    $0x10,%esp
  802315:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802318:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80231c:	74 0c                	je     80232a <smalloc+0x90>
  80231e:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802322:	74 06                	je     80232a <smalloc+0x90>
  802324:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802328:	75 15                	jne    80233f <smalloc+0xa5>
		free(va);
  80232a:	83 ec 0c             	sub    $0xc,%esp
  80232d:	ff 75 e8             	pushl  -0x18(%ebp)
  802330:	e8 4b fd ff ff       	call   802080 <free>
  802335:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802338:	b8 00 00 00 00       	mov    $0x0,%eax
  80233d:	eb 03                	jmp    802342 <smalloc+0xa8>
	}
	return va;
  80233f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802342:	c9                   	leave  
  802343:	c3                   	ret    

00802344 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802344:	55                   	push   %ebp
  802345:	89 e5                	mov    %esp,%ebp
  802347:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80234a:	e8 de f8 ff ff       	call   801c2d <uheap_init>
	//==============================================================
	int size = 0;
  80234f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802356:	8b 45 08             	mov    0x8(%ebp),%eax
  802359:	83 ec 04             	sub    $0x4,%esp
  80235c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80235f:	52                   	push   %edx
  802360:	ff 75 0c             	pushl  0xc(%ebp)
  802363:	50                   	push   %eax
  802364:	e8 be 02 00 00       	call   802627 <sys_get_share_info>
  802369:	83 c4 10             	add    $0x10,%esp
  80236c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80236f:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802373:	75 07                	jne    80237c <sget+0x38>
  802375:	b8 00 00 00 00       	mov    $0x0,%eax
  80237a:	eb 6b                	jmp    8023e7 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80237c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802383:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802386:	89 c2                	mov    %eax,%edx
  802388:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80238b:	01 d0                	add    %edx,%eax
  80238d:	48                   	dec    %eax
  80238e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802391:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802394:	ba 00 00 00 00       	mov    $0x0,%edx
  802399:	f7 75 f0             	divl   -0x10(%ebp)
  80239c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80239f:	29 d0                	sub    %edx,%eax
  8023a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023a7:	83 ec 0c             	sub    $0xc,%esp
  8023aa:	50                   	push   %eax
  8023ab:	e8 8a fa ff ff       	call   801e3a <malloc>
  8023b0:	83 c4 10             	add    $0x10,%esp
  8023b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023b6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023ba:	75 07                	jne    8023c3 <sget+0x7f>
  8023bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8023c1:	eb 24                	jmp    8023e7 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023c3:	83 ec 08             	sub    $0x8,%esp
  8023c6:	ff 75 e8             	pushl  -0x18(%ebp)
  8023c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8023cc:	e8 74 02 00 00       	call   802645 <sys_get_shared_object>
  8023d1:	83 c4 10             	add    $0x10,%esp
  8023d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023db:	75 05                	jne    8023e2 <sget+0x9e>
  8023dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e0:	eb 05                	jmp    8023e7 <sget+0xa3>
	else return NULL;
  8023e2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023e7:	c9                   	leave  
  8023e8:	c3                   	ret    

008023e9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023e9:	55                   	push   %ebp
  8023ea:	89 e5                	mov    %esp,%ebp
  8023ec:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023ef:	83 ec 04             	sub    $0x4,%esp
  8023f2:	68 7c 3c 80 00       	push   $0x803c7c
  8023f7:	68 10 01 00 00       	push   $0x110
  8023fc:	68 a0 3c 80 00       	push   $0x803ca0
  802401:	e8 6c e4 ff ff       	call   800872 <_panic>

00802406 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802406:	55                   	push   %ebp
  802407:	89 e5                	mov    %esp,%ebp
  802409:	57                   	push   %edi
  80240a:	56                   	push   %esi
  80240b:	53                   	push   %ebx
  80240c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80240f:	8b 45 08             	mov    0x8(%ebp),%eax
  802412:	8b 55 0c             	mov    0xc(%ebp),%edx
  802415:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802418:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80241b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80241e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802421:	cd 30                	int    $0x30
  802423:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802426:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802429:	83 c4 10             	add    $0x10,%esp
  80242c:	5b                   	pop    %ebx
  80242d:	5e                   	pop    %esi
  80242e:	5f                   	pop    %edi
  80242f:	5d                   	pop    %ebp
  802430:	c3                   	ret    

00802431 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802431:	55                   	push   %ebp
  802432:	89 e5                	mov    %esp,%ebp
  802434:	83 ec 04             	sub    $0x4,%esp
  802437:	8b 45 10             	mov    0x10(%ebp),%eax
  80243a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80243d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802440:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802444:	8b 45 08             	mov    0x8(%ebp),%eax
  802447:	6a 00                	push   $0x0
  802449:	51                   	push   %ecx
  80244a:	52                   	push   %edx
  80244b:	ff 75 0c             	pushl  0xc(%ebp)
  80244e:	50                   	push   %eax
  80244f:	6a 00                	push   $0x0
  802451:	e8 b0 ff ff ff       	call   802406 <syscall>
  802456:	83 c4 18             	add    $0x18,%esp
}
  802459:	90                   	nop
  80245a:	c9                   	leave  
  80245b:	c3                   	ret    

0080245c <sys_cgetc>:

int
sys_cgetc(void)
{
  80245c:	55                   	push   %ebp
  80245d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 00                	push   $0x0
  802469:	6a 02                	push   $0x2
  80246b:	e8 96 ff ff ff       	call   802406 <syscall>
  802470:	83 c4 18             	add    $0x18,%esp
}
  802473:	c9                   	leave  
  802474:	c3                   	ret    

00802475 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802475:	55                   	push   %ebp
  802476:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802478:	6a 00                	push   $0x0
  80247a:	6a 00                	push   $0x0
  80247c:	6a 00                	push   $0x0
  80247e:	6a 00                	push   $0x0
  802480:	6a 00                	push   $0x0
  802482:	6a 03                	push   $0x3
  802484:	e8 7d ff ff ff       	call   802406 <syscall>
  802489:	83 c4 18             	add    $0x18,%esp
}
  80248c:	90                   	nop
  80248d:	c9                   	leave  
  80248e:	c3                   	ret    

0080248f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80248f:	55                   	push   %ebp
  802490:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 00                	push   $0x0
  80249c:	6a 04                	push   $0x4
  80249e:	e8 63 ff ff ff       	call   802406 <syscall>
  8024a3:	83 c4 18             	add    $0x18,%esp
}
  8024a6:	90                   	nop
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024af:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 00                	push   $0x0
  8024b8:	52                   	push   %edx
  8024b9:	50                   	push   %eax
  8024ba:	6a 08                	push   $0x8
  8024bc:	e8 45 ff ff ff       	call   802406 <syscall>
  8024c1:	83 c4 18             	add    $0x18,%esp
}
  8024c4:	c9                   	leave  
  8024c5:	c3                   	ret    

008024c6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024c6:	55                   	push   %ebp
  8024c7:	89 e5                	mov    %esp,%ebp
  8024c9:	56                   	push   %esi
  8024ca:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024cb:	8b 75 18             	mov    0x18(%ebp),%esi
  8024ce:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024d1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024da:	56                   	push   %esi
  8024db:	53                   	push   %ebx
  8024dc:	51                   	push   %ecx
  8024dd:	52                   	push   %edx
  8024de:	50                   	push   %eax
  8024df:	6a 09                	push   $0x9
  8024e1:	e8 20 ff ff ff       	call   802406 <syscall>
  8024e6:	83 c4 18             	add    $0x18,%esp
}
  8024e9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024ec:	5b                   	pop    %ebx
  8024ed:	5e                   	pop    %esi
  8024ee:	5d                   	pop    %ebp
  8024ef:	c3                   	ret    

008024f0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024f0:	55                   	push   %ebp
  8024f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024f3:	6a 00                	push   $0x0
  8024f5:	6a 00                	push   $0x0
  8024f7:	6a 00                	push   $0x0
  8024f9:	6a 00                	push   $0x0
  8024fb:	ff 75 08             	pushl  0x8(%ebp)
  8024fe:	6a 0a                	push   $0xa
  802500:	e8 01 ff ff ff       	call   802406 <syscall>
  802505:	83 c4 18             	add    $0x18,%esp
}
  802508:	c9                   	leave  
  802509:	c3                   	ret    

0080250a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80250a:	55                   	push   %ebp
  80250b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	ff 75 0c             	pushl  0xc(%ebp)
  802516:	ff 75 08             	pushl  0x8(%ebp)
  802519:	6a 0b                	push   $0xb
  80251b:	e8 e6 fe ff ff       	call   802406 <syscall>
  802520:	83 c4 18             	add    $0x18,%esp
}
  802523:	c9                   	leave  
  802524:	c3                   	ret    

00802525 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802525:	55                   	push   %ebp
  802526:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 00                	push   $0x0
  802532:	6a 0c                	push   $0xc
  802534:	e8 cd fe ff ff       	call   802406 <syscall>
  802539:	83 c4 18             	add    $0x18,%esp
}
  80253c:	c9                   	leave  
  80253d:	c3                   	ret    

0080253e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80253e:	55                   	push   %ebp
  80253f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	6a 00                	push   $0x0
  802549:	6a 00                	push   $0x0
  80254b:	6a 0d                	push   $0xd
  80254d:	e8 b4 fe ff ff       	call   802406 <syscall>
  802552:	83 c4 18             	add    $0x18,%esp
}
  802555:	c9                   	leave  
  802556:	c3                   	ret    

00802557 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802557:	55                   	push   %ebp
  802558:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 00                	push   $0x0
  802564:	6a 0e                	push   $0xe
  802566:	e8 9b fe ff ff       	call   802406 <syscall>
  80256b:	83 c4 18             	add    $0x18,%esp
}
  80256e:	c9                   	leave  
  80256f:	c3                   	ret    

00802570 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802570:	55                   	push   %ebp
  802571:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 00                	push   $0x0
  80257d:	6a 0f                	push   $0xf
  80257f:	e8 82 fe ff ff       	call   802406 <syscall>
  802584:	83 c4 18             	add    $0x18,%esp
}
  802587:	c9                   	leave  
  802588:	c3                   	ret    

00802589 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802589:	55                   	push   %ebp
  80258a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	ff 75 08             	pushl  0x8(%ebp)
  802597:	6a 10                	push   $0x10
  802599:	e8 68 fe ff ff       	call   802406 <syscall>
  80259e:	83 c4 18             	add    $0x18,%esp
}
  8025a1:	c9                   	leave  
  8025a2:	c3                   	ret    

008025a3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025a3:	55                   	push   %ebp
  8025a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025a6:	6a 00                	push   $0x0
  8025a8:	6a 00                	push   $0x0
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 00                	push   $0x0
  8025b0:	6a 11                	push   $0x11
  8025b2:	e8 4f fe ff ff       	call   802406 <syscall>
  8025b7:	83 c4 18             	add    $0x18,%esp
}
  8025ba:	90                   	nop
  8025bb:	c9                   	leave  
  8025bc:	c3                   	ret    

008025bd <sys_cputc>:

void
sys_cputc(const char c)
{
  8025bd:	55                   	push   %ebp
  8025be:	89 e5                	mov    %esp,%ebp
  8025c0:	83 ec 04             	sub    $0x4,%esp
  8025c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025c9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	6a 00                	push   $0x0
  8025d5:	50                   	push   %eax
  8025d6:	6a 01                	push   $0x1
  8025d8:	e8 29 fe ff ff       	call   802406 <syscall>
  8025dd:	83 c4 18             	add    $0x18,%esp
}
  8025e0:	90                   	nop
  8025e1:	c9                   	leave  
  8025e2:	c3                   	ret    

008025e3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025e3:	55                   	push   %ebp
  8025e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 14                	push   $0x14
  8025f2:	e8 0f fe ff ff       	call   802406 <syscall>
  8025f7:	83 c4 18             	add    $0x18,%esp
}
  8025fa:	90                   	nop
  8025fb:	c9                   	leave  
  8025fc:	c3                   	ret    

008025fd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025fd:	55                   	push   %ebp
  8025fe:	89 e5                	mov    %esp,%ebp
  802600:	83 ec 04             	sub    $0x4,%esp
  802603:	8b 45 10             	mov    0x10(%ebp),%eax
  802606:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802609:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80260c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802610:	8b 45 08             	mov    0x8(%ebp),%eax
  802613:	6a 00                	push   $0x0
  802615:	51                   	push   %ecx
  802616:	52                   	push   %edx
  802617:	ff 75 0c             	pushl  0xc(%ebp)
  80261a:	50                   	push   %eax
  80261b:	6a 15                	push   $0x15
  80261d:	e8 e4 fd ff ff       	call   802406 <syscall>
  802622:	83 c4 18             	add    $0x18,%esp
}
  802625:	c9                   	leave  
  802626:	c3                   	ret    

00802627 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802627:	55                   	push   %ebp
  802628:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80262a:	8b 55 10             	mov    0x10(%ebp),%edx
  80262d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	52                   	push   %edx
  802635:	50                   	push   %eax
  802636:	ff 75 08             	pushl  0x8(%ebp)
  802639:	6a 16                	push   $0x16
  80263b:	e8 c6 fd ff ff       	call   802406 <syscall>
  802640:	83 c4 18             	add    $0x18,%esp
}
  802643:	c9                   	leave  
  802644:	c3                   	ret    

00802645 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802645:	55                   	push   %ebp
  802646:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802648:	8b 55 0c             	mov    0xc(%ebp),%edx
  80264b:	8b 45 08             	mov    0x8(%ebp),%eax
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	52                   	push   %edx
  802655:	50                   	push   %eax
  802656:	6a 17                	push   $0x17
  802658:	e8 a9 fd ff ff       	call   802406 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802665:	8b 55 0c             	mov    0xc(%ebp),%edx
  802668:	8b 45 08             	mov    0x8(%ebp),%eax
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	6a 00                	push   $0x0
  802671:	52                   	push   %edx
  802672:	50                   	push   %eax
  802673:	6a 18                	push   $0x18
  802675:	e8 8c fd ff ff       	call   802406 <syscall>
  80267a:	83 c4 18             	add    $0x18,%esp
}
  80267d:	c9                   	leave  
  80267e:	c3                   	ret    

0080267f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80267f:	55                   	push   %ebp
  802680:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802682:	8b 45 08             	mov    0x8(%ebp),%eax
  802685:	6a 00                	push   $0x0
  802687:	ff 75 14             	pushl  0x14(%ebp)
  80268a:	ff 75 10             	pushl  0x10(%ebp)
  80268d:	ff 75 0c             	pushl  0xc(%ebp)
  802690:	50                   	push   %eax
  802691:	6a 19                	push   $0x19
  802693:	e8 6e fd ff ff       	call   802406 <syscall>
  802698:	83 c4 18             	add    $0x18,%esp
}
  80269b:	c9                   	leave  
  80269c:	c3                   	ret    

0080269d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80269d:	55                   	push   %ebp
  80269e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	50                   	push   %eax
  8026ac:	6a 1a                	push   $0x1a
  8026ae:	e8 53 fd ff ff       	call   802406 <syscall>
  8026b3:	83 c4 18             	add    $0x18,%esp
}
  8026b6:	90                   	nop
  8026b7:	c9                   	leave  
  8026b8:	c3                   	ret    

008026b9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026b9:	55                   	push   %ebp
  8026ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bf:	6a 00                	push   $0x0
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	6a 00                	push   $0x0
  8026c7:	50                   	push   %eax
  8026c8:	6a 1b                	push   $0x1b
  8026ca:	e8 37 fd ff ff       	call   802406 <syscall>
  8026cf:	83 c4 18             	add    $0x18,%esp
}
  8026d2:	c9                   	leave  
  8026d3:	c3                   	ret    

008026d4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026d4:	55                   	push   %ebp
  8026d5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 05                	push   $0x5
  8026e3:	e8 1e fd ff ff       	call   802406 <syscall>
  8026e8:	83 c4 18             	add    $0x18,%esp
}
  8026eb:	c9                   	leave  
  8026ec:	c3                   	ret    

008026ed <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026ed:	55                   	push   %ebp
  8026ee:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 00                	push   $0x0
  8026fa:	6a 06                	push   $0x6
  8026fc:	e8 05 fd ff ff       	call   802406 <syscall>
  802701:	83 c4 18             	add    $0x18,%esp
}
  802704:	c9                   	leave  
  802705:	c3                   	ret    

00802706 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802706:	55                   	push   %ebp
  802707:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 00                	push   $0x0
  802713:	6a 07                	push   $0x7
  802715:	e8 ec fc ff ff       	call   802406 <syscall>
  80271a:	83 c4 18             	add    $0x18,%esp
}
  80271d:	c9                   	leave  
  80271e:	c3                   	ret    

0080271f <sys_exit_env>:


void sys_exit_env(void)
{
  80271f:	55                   	push   %ebp
  802720:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802722:	6a 00                	push   $0x0
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 1c                	push   $0x1c
  80272e:	e8 d3 fc ff ff       	call   802406 <syscall>
  802733:	83 c4 18             	add    $0x18,%esp
}
  802736:	90                   	nop
  802737:	c9                   	leave  
  802738:	c3                   	ret    

00802739 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802739:	55                   	push   %ebp
  80273a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	ff 75 10             	pushl  0x10(%ebp)
  802743:	ff 75 0c             	pushl  0xc(%ebp)
  802746:	ff 75 08             	pushl  0x8(%ebp)
  802749:	6a 13                	push   $0x13
  80274b:	e8 b6 fc ff ff       	call   802406 <syscall>
  802750:	83 c4 18             	add    $0x18,%esp
	return ;
  802753:	90                   	nop
}
  802754:	c9                   	leave  
  802755:	c3                   	ret    

00802756 <sys_rcr2>:
uint32 sys_rcr2()
{
  802756:	55                   	push   %ebp
  802757:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 1e                	push   $0x1e
  802765:	e8 9c fc ff ff       	call   802406 <syscall>
  80276a:	83 c4 18             	add    $0x18,%esp
}
  80276d:	c9                   	leave  
  80276e:	c3                   	ret    

0080276f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80276f:	55                   	push   %ebp
  802770:	89 e5                	mov    %esp,%ebp
  802772:	83 ec 04             	sub    $0x4,%esp
  802775:	8b 45 08             	mov    0x8(%ebp),%eax
  802778:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80277b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	50                   	push   %eax
  802788:	6a 1f                	push   $0x1f
  80278a:	e8 77 fc ff ff       	call   802406 <syscall>
  80278f:	83 c4 18             	add    $0x18,%esp
	return ;
  802792:	90                   	nop
}
  802793:	c9                   	leave  
  802794:	c3                   	ret    

00802795 <rsttst>:
void rsttst()
{
  802795:	55                   	push   %ebp
  802796:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 00                	push   $0x0
  8027a2:	6a 21                	push   $0x21
  8027a4:	e8 5d fc ff ff       	call   802406 <syscall>
  8027a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ac:	90                   	nop
}
  8027ad:	c9                   	leave  
  8027ae:	c3                   	ret    

008027af <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027af:	55                   	push   %ebp
  8027b0:	89 e5                	mov    %esp,%ebp
  8027b2:	83 ec 04             	sub    $0x4,%esp
  8027b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8027b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027bb:	8b 55 18             	mov    0x18(%ebp),%edx
  8027be:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027c2:	52                   	push   %edx
  8027c3:	50                   	push   %eax
  8027c4:	ff 75 10             	pushl  0x10(%ebp)
  8027c7:	ff 75 0c             	pushl  0xc(%ebp)
  8027ca:	ff 75 08             	pushl  0x8(%ebp)
  8027cd:	6a 20                	push   $0x20
  8027cf:	e8 32 fc ff ff       	call   802406 <syscall>
  8027d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d7:	90                   	nop
}
  8027d8:	c9                   	leave  
  8027d9:	c3                   	ret    

008027da <chktst>:
void chktst(uint32 n)
{
  8027da:	55                   	push   %ebp
  8027db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	ff 75 08             	pushl  0x8(%ebp)
  8027e8:	6a 22                	push   $0x22
  8027ea:	e8 17 fc ff ff       	call   802406 <syscall>
  8027ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f2:	90                   	nop
}
  8027f3:	c9                   	leave  
  8027f4:	c3                   	ret    

008027f5 <inctst>:

void inctst()
{
  8027f5:	55                   	push   %ebp
  8027f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027f8:	6a 00                	push   $0x0
  8027fa:	6a 00                	push   $0x0
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	6a 00                	push   $0x0
  802802:	6a 23                	push   $0x23
  802804:	e8 fd fb ff ff       	call   802406 <syscall>
  802809:	83 c4 18             	add    $0x18,%esp
	return ;
  80280c:	90                   	nop
}
  80280d:	c9                   	leave  
  80280e:	c3                   	ret    

0080280f <gettst>:
uint32 gettst()
{
  80280f:	55                   	push   %ebp
  802810:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 24                	push   $0x24
  80281e:	e8 e3 fb ff ff       	call   802406 <syscall>
  802823:	83 c4 18             	add    $0x18,%esp
}
  802826:	c9                   	leave  
  802827:	c3                   	ret    

00802828 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802828:	55                   	push   %ebp
  802829:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80282b:	6a 00                	push   $0x0
  80282d:	6a 00                	push   $0x0
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 25                	push   $0x25
  802837:	e8 ca fb ff ff       	call   802406 <syscall>
  80283c:	83 c4 18             	add    $0x18,%esp
  80283f:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802844:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802849:	c9                   	leave  
  80284a:	c3                   	ret    

0080284b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80284b:	55                   	push   %ebp
  80284c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802856:	6a 00                	push   $0x0
  802858:	6a 00                	push   $0x0
  80285a:	6a 00                	push   $0x0
  80285c:	6a 00                	push   $0x0
  80285e:	ff 75 08             	pushl  0x8(%ebp)
  802861:	6a 26                	push   $0x26
  802863:	e8 9e fb ff ff       	call   802406 <syscall>
  802868:	83 c4 18             	add    $0x18,%esp
	return ;
  80286b:	90                   	nop
}
  80286c:	c9                   	leave  
  80286d:	c3                   	ret    

0080286e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80286e:	55                   	push   %ebp
  80286f:	89 e5                	mov    %esp,%ebp
  802871:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802872:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802875:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802878:	8b 55 0c             	mov    0xc(%ebp),%edx
  80287b:	8b 45 08             	mov    0x8(%ebp),%eax
  80287e:	6a 00                	push   $0x0
  802880:	53                   	push   %ebx
  802881:	51                   	push   %ecx
  802882:	52                   	push   %edx
  802883:	50                   	push   %eax
  802884:	6a 27                	push   $0x27
  802886:	e8 7b fb ff ff       	call   802406 <syscall>
  80288b:	83 c4 18             	add    $0x18,%esp
}
  80288e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802891:	c9                   	leave  
  802892:	c3                   	ret    

00802893 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802896:	8b 55 0c             	mov    0xc(%ebp),%edx
  802899:	8b 45 08             	mov    0x8(%ebp),%eax
  80289c:	6a 00                	push   $0x0
  80289e:	6a 00                	push   $0x0
  8028a0:	6a 00                	push   $0x0
  8028a2:	52                   	push   %edx
  8028a3:	50                   	push   %eax
  8028a4:	6a 28                	push   $0x28
  8028a6:	e8 5b fb ff ff       	call   802406 <syscall>
  8028ab:	83 c4 18             	add    $0x18,%esp
}
  8028ae:	c9                   	leave  
  8028af:	c3                   	ret    

008028b0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028b0:	55                   	push   %ebp
  8028b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028b3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bc:	6a 00                	push   $0x0
  8028be:	51                   	push   %ecx
  8028bf:	ff 75 10             	pushl  0x10(%ebp)
  8028c2:	52                   	push   %edx
  8028c3:	50                   	push   %eax
  8028c4:	6a 29                	push   $0x29
  8028c6:	e8 3b fb ff ff       	call   802406 <syscall>
  8028cb:	83 c4 18             	add    $0x18,%esp
}
  8028ce:	c9                   	leave  
  8028cf:	c3                   	ret    

008028d0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028d0:	55                   	push   %ebp
  8028d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028d3:	6a 00                	push   $0x0
  8028d5:	6a 00                	push   $0x0
  8028d7:	ff 75 10             	pushl  0x10(%ebp)
  8028da:	ff 75 0c             	pushl  0xc(%ebp)
  8028dd:	ff 75 08             	pushl  0x8(%ebp)
  8028e0:	6a 12                	push   $0x12
  8028e2:	e8 1f fb ff ff       	call   802406 <syscall>
  8028e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8028ea:	90                   	nop
}
  8028eb:	c9                   	leave  
  8028ec:	c3                   	ret    

008028ed <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028ed:	55                   	push   %ebp
  8028ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	52                   	push   %edx
  8028fd:	50                   	push   %eax
  8028fe:	6a 2a                	push   $0x2a
  802900:	e8 01 fb ff ff       	call   802406 <syscall>
  802905:	83 c4 18             	add    $0x18,%esp
	return;
  802908:	90                   	nop
}
  802909:	c9                   	leave  
  80290a:	c3                   	ret    

0080290b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 00                	push   $0x0
  802916:	6a 00                	push   $0x0
  802918:	6a 2b                	push   $0x2b
  80291a:	e8 e7 fa ff ff       	call   802406 <syscall>
  80291f:	83 c4 18             	add    $0x18,%esp
}
  802922:	c9                   	leave  
  802923:	c3                   	ret    

00802924 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802924:	55                   	push   %ebp
  802925:	89 e5                	mov    %esp,%ebp
  802927:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80292a:	83 ec 04             	sub    $0x4,%esp
  80292d:	68 ac 3c 80 00       	push   $0x803cac
  802932:	68 0a 01 00 00       	push   $0x10a
  802937:	68 bc 3c 80 00       	push   $0x803cbc
  80293c:	e8 31 df ff ff       	call   800872 <_panic>

00802941 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	ff 75 0c             	pushl  0xc(%ebp)
  80294d:	ff 75 08             	pushl  0x8(%ebp)
  802950:	6a 33                	push   $0x33
  802952:	e8 af fa ff ff       	call   802406 <syscall>
  802957:	83 c4 18             	add    $0x18,%esp
	return;
  80295a:	90                   	nop
}
  80295b:	c9                   	leave  
  80295c:	c3                   	ret    

0080295d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80295d:	55                   	push   %ebp
  80295e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802960:	6a 00                	push   $0x0
  802962:	6a 00                	push   $0x0
  802964:	6a 00                	push   $0x0
  802966:	ff 75 0c             	pushl  0xc(%ebp)
  802969:	ff 75 08             	pushl  0x8(%ebp)
  80296c:	6a 34                	push   $0x34
  80296e:	e8 93 fa ff ff       	call   802406 <syscall>
  802973:	83 c4 18             	add    $0x18,%esp
	return ;
  802976:	90                   	nop
}
  802977:	c9                   	leave  
  802978:	c3                   	ret    

00802979 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802979:	55                   	push   %ebp
  80297a:	89 e5                	mov    %esp,%ebp
  80297c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80297f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802986:	eb 36                	jmp    8029be <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802988:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80298b:	c1 e0 04             	shl    $0x4,%eax
  80298e:	05 60 40 80 00       	add    $0x804060,%eax
  802993:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802999:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299c:	c1 e0 04             	shl    $0x4,%eax
  80299f:	05 64 40 80 00       	add    $0x804064,%eax
  8029a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ad:	c1 e0 04             	shl    $0x4,%eax
  8029b0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029b5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029bb:	ff 45 fc             	incl   -0x4(%ebp)
  8029be:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029c2:	7e c4                	jle    802988 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029c4:	90                   	nop
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
  8029ca:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029cd:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029d4:	eb 24                	jmp    8029fa <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d9:	c1 e0 04             	shl    $0x4,%eax
  8029dc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029e1:	8b 00                	mov    (%eax),%eax
  8029e3:	83 ec 04             	sub    $0x4,%esp
  8029e6:	50                   	push   %eax
  8029e7:	ff 75 f4             	pushl  -0xc(%ebp)
  8029ea:	68 cc 3c 80 00       	push   $0x803ccc
  8029ef:	e8 4c e1 ff ff       	call   800b40 <cprintf>
  8029f4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029f7:	ff 45 f4             	incl   -0xc(%ebp)
  8029fa:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029fe:	7e d6                	jle    8029d6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a00:	90                   	nop
  802a01:	c9                   	leave  
  802a02:	c3                   	ret    

00802a03 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a03:	55                   	push   %ebp
  802a04:	89 e5                	mov    %esp,%ebp
  802a06:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a09:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0c:	83 e8 0a             	sub    $0xa,%eax
  802a0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a15:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a18:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1b:	8a 00                	mov    (%eax),%al
  802a1d:	0f b6 c0             	movzbl %al,%eax
  802a20:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a23:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a26:	ba 01 00 00 00       	mov    $0x1,%edx
  802a2b:	88 c1                	mov    %al,%cl
  802a2d:	d3 e2                	shl    %cl,%edx
  802a2f:	89 d0                	mov    %edx,%eax

}
  802a31:	c9                   	leave  
  802a32:	c3                   	ret    

00802a33 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a33:	55                   	push   %ebp
  802a34:	89 e5                	mov    %esp,%ebp
  802a36:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a39:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a3d:	75 0a                	jne    802a49 <alloc_block+0x16>
  802a3f:	b8 00 00 00 00       	mov    $0x0,%eax
  802a44:	e9 9e 04 00 00       	jmp    802ee7 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a49:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4c:	83 c0 0a             	add    $0xa,%eax
  802a4f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a52:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a59:	eb 1e                	jmp    802a79 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5e:	ba 01 00 00 00       	mov    $0x1,%edx
  802a63:	88 c1                	mov    %al,%cl
  802a65:	d3 e2                	shl    %cl,%edx
  802a67:	89 d0                	mov    %edx,%eax
  802a69:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a6c:	72 08                	jb     802a76 <alloc_block+0x43>
			level=i;
  802a6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a71:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a74:	eb 09                	jmp    802a7f <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a76:	ff 45 f0             	incl   -0x10(%ebp)
  802a79:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a7d:	7e dc                	jle    802a5b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a7f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a89:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a8c:	eb 23                	jmp    802ab1 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a91:	c1 e0 04             	shl    $0x4,%eax
  802a94:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a99:	8b 00                	mov    (%eax),%eax
  802a9b:	85 c0                	test   %eax,%eax
  802a9d:	74 0f                	je     802aae <alloc_block+0x7b>
			found = 1;
  802a9f:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802aa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802aac:	eb 09                	jmp    802ab7 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aae:	ff 45 e4             	incl   -0x1c(%ebp)
  802ab1:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ab5:	7e d7                	jle    802a8e <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ab7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802abb:	0f 85 4e 03 00 00    	jne    802e0f <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ac1:	e8 f7 f2 ff ff       	call   801dbd <create_buddy_space>
  802ac6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ac9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802acd:	75 0a                	jne    802ad9 <alloc_block+0xa6>
  802acf:	b8 00 00 00 00       	mov    $0x0,%eax
  802ad4:	e9 0e 04 00 00       	jmp    802ee7 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ad9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802adc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802adf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ae2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ae5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ae8:	05 00 08 00 00       	add    $0x800,%eax
  802aed:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802af0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802af3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802af6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802afd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b00:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b03:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b06:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b0a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b0d:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b10:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b14:	75 14                	jne    802b2a <alloc_block+0xf7>
  802b16:	83 ec 04             	sub    $0x4,%esp
  802b19:	68 dc 3c 80 00       	push   $0x803cdc
  802b1e:	6a 5a                	push   $0x5a
  802b20:	68 ff 3c 80 00       	push   $0x803cff
  802b25:	e8 48 dd ff ff       	call   800872 <_panic>
  802b2a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802b30:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b33:	89 50 02             	mov    %edx,0x2(%eax)
  802b36:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b39:	8b 40 02             	mov    0x2(%eax),%eax
  802b3c:	85 c0                	test   %eax,%eax
  802b3e:	74 0d                	je     802b4d <alloc_block+0x11a>
  802b40:	a1 10 41 80 00       	mov    0x804110,%eax
  802b45:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b48:	89 50 06             	mov    %edx,0x6(%eax)
  802b4b:	eb 08                	jmp    802b55 <alloc_block+0x122>
  802b4d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b50:	a3 14 41 80 00       	mov    %eax,0x804114
  802b55:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b58:	a3 10 41 80 00       	mov    %eax,0x804110
  802b5d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b60:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b67:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802b6c:	40                   	inc    %eax
  802b6d:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b72:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b76:	75 14                	jne    802b8c <alloc_block+0x159>
  802b78:	83 ec 04             	sub    $0x4,%esp
  802b7b:	68 dc 3c 80 00       	push   $0x803cdc
  802b80:	6a 5b                	push   $0x5b
  802b82:	68 ff 3c 80 00       	push   $0x803cff
  802b87:	e8 e6 dc ff ff       	call   800872 <_panic>
  802b8c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802b92:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b95:	89 50 02             	mov    %edx,0x2(%eax)
  802b98:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9b:	8b 40 02             	mov    0x2(%eax),%eax
  802b9e:	85 c0                	test   %eax,%eax
  802ba0:	74 0d                	je     802baf <alloc_block+0x17c>
  802ba2:	a1 10 41 80 00       	mov    0x804110,%eax
  802ba7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802baa:	89 50 06             	mov    %edx,0x6(%eax)
  802bad:	eb 08                	jmp    802bb7 <alloc_block+0x184>
  802baf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb2:	a3 14 41 80 00       	mov    %eax,0x804114
  802bb7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bba:	a3 10 41 80 00       	mov    %eax,0x804110
  802bbf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bc9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802bce:	40                   	inc    %eax
  802bcf:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bd4:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bdb:	e9 2f 02 00 00       	jmp    802e0f <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802be0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be3:	c1 e0 04             	shl    $0x4,%eax
  802be6:	05 60 40 80 00       	add    $0x804060,%eax
  802beb:	8b 00                	mov    (%eax),%eax
  802bed:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bf0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bf4:	75 14                	jne    802c0a <alloc_block+0x1d7>
  802bf6:	83 ec 04             	sub    $0x4,%esp
  802bf9:	68 17 3d 80 00       	push   $0x803d17
  802bfe:	6a 62                	push   $0x62
  802c00:	68 ff 3c 80 00       	push   $0x803cff
  802c05:	e8 68 dc ff ff       	call   800872 <_panic>
  802c0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0d:	8b 40 02             	mov    0x2(%eax),%eax
  802c10:	85 c0                	test   %eax,%eax
  802c12:	74 11                	je     802c25 <alloc_block+0x1f2>
  802c14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c17:	8b 40 02             	mov    0x2(%eax),%eax
  802c1a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c1d:	8b 52 06             	mov    0x6(%edx),%edx
  802c20:	89 50 06             	mov    %edx,0x6(%eax)
  802c23:	eb 14                	jmp    802c39 <alloc_block+0x206>
  802c25:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c28:	8b 40 06             	mov    0x6(%eax),%eax
  802c2b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c2e:	c1 e2 04             	shl    $0x4,%edx
  802c31:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c37:	89 02                	mov    %eax,(%edx)
  802c39:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c3c:	8b 40 06             	mov    0x6(%eax),%eax
  802c3f:	85 c0                	test   %eax,%eax
  802c41:	74 11                	je     802c54 <alloc_block+0x221>
  802c43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c46:	8b 40 06             	mov    0x6(%eax),%eax
  802c49:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c4c:	8b 52 02             	mov    0x2(%edx),%edx
  802c4f:	89 50 02             	mov    %edx,0x2(%eax)
  802c52:	eb 14                	jmp    802c68 <alloc_block+0x235>
  802c54:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c57:	8b 40 02             	mov    0x2(%eax),%eax
  802c5a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c5d:	c1 e2 04             	shl    $0x4,%edx
  802c60:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c66:	89 02                	mov    %eax,(%edx)
  802c68:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c6b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c72:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c75:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7f:	c1 e0 04             	shl    $0x4,%eax
  802c82:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c87:	8b 00                	mov    (%eax),%eax
  802c89:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8f:	c1 e0 04             	shl    $0x4,%eax
  802c92:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c97:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c99:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9c:	48                   	dec    %eax
  802c9d:	ba 01 00 00 00       	mov    $0x1,%edx
  802ca2:	88 c1                	mov    %al,%cl
  802ca4:	d3 e2                	shl    %cl,%edx
  802ca6:	89 d0                	mov    %edx,%eax
  802ca8:	89 c2                	mov    %eax,%edx
  802caa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cad:	31 d0                	xor    %edx,%eax
  802caf:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cb2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cb5:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cb8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cbb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cbe:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc1:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cc3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ccd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cd7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cda:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cdc:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802ce0:	75 14                	jne    802cf6 <alloc_block+0x2c3>
  802ce2:	83 ec 04             	sub    $0x4,%esp
  802ce5:	68 dc 3c 80 00       	push   $0x803cdc
  802cea:	6a 69                	push   $0x69
  802cec:	68 ff 3c 80 00       	push   $0x803cff
  802cf1:	e8 7c db ff ff       	call   800872 <_panic>
  802cf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf9:	48                   	dec    %eax
  802cfa:	c1 e0 04             	shl    $0x4,%eax
  802cfd:	05 60 40 80 00       	add    $0x804060,%eax
  802d02:	8b 10                	mov    (%eax),%edx
  802d04:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d07:	89 50 02             	mov    %edx,0x2(%eax)
  802d0a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d0d:	8b 40 02             	mov    0x2(%eax),%eax
  802d10:	85 c0                	test   %eax,%eax
  802d12:	74 16                	je     802d2a <alloc_block+0x2f7>
  802d14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d17:	48                   	dec    %eax
  802d18:	c1 e0 04             	shl    $0x4,%eax
  802d1b:	05 60 40 80 00       	add    $0x804060,%eax
  802d20:	8b 00                	mov    (%eax),%eax
  802d22:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d25:	89 50 06             	mov    %edx,0x6(%eax)
  802d28:	eb 12                	jmp    802d3c <alloc_block+0x309>
  802d2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2d:	48                   	dec    %eax
  802d2e:	c1 e0 04             	shl    $0x4,%eax
  802d31:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802d37:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d3a:	89 02                	mov    %eax,(%edx)
  802d3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3f:	48                   	dec    %eax
  802d40:	c1 e0 04             	shl    $0x4,%eax
  802d43:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802d49:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d4c:	89 02                	mov    %eax,(%edx)
  802d4e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d51:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5b:	48                   	dec    %eax
  802d5c:	89 c2                	mov    %eax,%edx
  802d5e:	c1 e2 04             	shl    $0x4,%edx
  802d61:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d67:	8b 12                	mov    (%edx),%edx
  802d69:	42                   	inc    %edx
  802d6a:	c1 e0 04             	shl    $0x4,%eax
  802d6d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d72:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d74:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d78:	75 14                	jne    802d8e <alloc_block+0x35b>
  802d7a:	83 ec 04             	sub    $0x4,%esp
  802d7d:	68 dc 3c 80 00       	push   $0x803cdc
  802d82:	6a 6a                	push   $0x6a
  802d84:	68 ff 3c 80 00       	push   $0x803cff
  802d89:	e8 e4 da ff ff       	call   800872 <_panic>
  802d8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d91:	48                   	dec    %eax
  802d92:	c1 e0 04             	shl    $0x4,%eax
  802d95:	05 60 40 80 00       	add    $0x804060,%eax
  802d9a:	8b 10                	mov    (%eax),%edx
  802d9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d9f:	89 50 02             	mov    %edx,0x2(%eax)
  802da2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da5:	8b 40 02             	mov    0x2(%eax),%eax
  802da8:	85 c0                	test   %eax,%eax
  802daa:	74 16                	je     802dc2 <alloc_block+0x38f>
  802dac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802daf:	48                   	dec    %eax
  802db0:	c1 e0 04             	shl    $0x4,%eax
  802db3:	05 60 40 80 00       	add    $0x804060,%eax
  802db8:	8b 00                	mov    (%eax),%eax
  802dba:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dbd:	89 50 06             	mov    %edx,0x6(%eax)
  802dc0:	eb 12                	jmp    802dd4 <alloc_block+0x3a1>
  802dc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc5:	48                   	dec    %eax
  802dc6:	c1 e0 04             	shl    $0x4,%eax
  802dc9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802dcf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd2:	89 02                	mov    %eax,(%edx)
  802dd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd7:	48                   	dec    %eax
  802dd8:	c1 e0 04             	shl    $0x4,%eax
  802ddb:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802de1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de4:	89 02                	mov    %eax,(%edx)
  802de6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802df0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df3:	48                   	dec    %eax
  802df4:	89 c2                	mov    %eax,%edx
  802df6:	c1 e2 04             	shl    $0x4,%edx
  802df9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802dff:	8b 12                	mov    (%edx),%edx
  802e01:	42                   	inc    %edx
  802e02:	c1 e0 04             	shl    $0x4,%eax
  802e05:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e0a:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e0c:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e12:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e15:	0f 87 c5 fd ff ff    	ja     802be0 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1e:	c1 e0 04             	shl    $0x4,%eax
  802e21:	05 60 40 80 00       	add    $0x804060,%eax
  802e26:	8b 00                	mov    (%eax),%eax
  802e28:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e2b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e2f:	75 14                	jne    802e45 <alloc_block+0x412>
  802e31:	83 ec 04             	sub    $0x4,%esp
  802e34:	68 17 3d 80 00       	push   $0x803d17
  802e39:	6a 6e                	push   $0x6e
  802e3b:	68 ff 3c 80 00       	push   $0x803cff
  802e40:	e8 2d da ff ff       	call   800872 <_panic>
  802e45:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e48:	8b 40 02             	mov    0x2(%eax),%eax
  802e4b:	85 c0                	test   %eax,%eax
  802e4d:	74 11                	je     802e60 <alloc_block+0x42d>
  802e4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e52:	8b 40 02             	mov    0x2(%eax),%eax
  802e55:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e58:	8b 52 06             	mov    0x6(%edx),%edx
  802e5b:	89 50 06             	mov    %edx,0x6(%eax)
  802e5e:	eb 14                	jmp    802e74 <alloc_block+0x441>
  802e60:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e63:	8b 40 06             	mov    0x6(%eax),%eax
  802e66:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e69:	c1 e2 04             	shl    $0x4,%edx
  802e6c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802e72:	89 02                	mov    %eax,(%edx)
  802e74:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e77:	8b 40 06             	mov    0x6(%eax),%eax
  802e7a:	85 c0                	test   %eax,%eax
  802e7c:	74 11                	je     802e8f <alloc_block+0x45c>
  802e7e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e81:	8b 40 06             	mov    0x6(%eax),%eax
  802e84:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e87:	8b 52 02             	mov    0x2(%edx),%edx
  802e8a:	89 50 02             	mov    %edx,0x2(%eax)
  802e8d:	eb 14                	jmp    802ea3 <alloc_block+0x470>
  802e8f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e92:	8b 40 02             	mov    0x2(%eax),%eax
  802e95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e98:	c1 e2 04             	shl    $0x4,%edx
  802e9b:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802ea1:	89 02                	mov    %eax,(%edx)
  802ea3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ead:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eba:	c1 e0 04             	shl    $0x4,%eax
  802ebd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ec2:	8b 00                	mov    (%eax),%eax
  802ec4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ec7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eca:	c1 e0 04             	shl    $0x4,%eax
  802ecd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ed2:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ed4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802edb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ede:	83 c0 0a             	add    $0xa,%eax
  802ee1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ee4:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ee7:	c9                   	leave  
  802ee8:	c3                   	ret    

00802ee9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ee9:	55                   	push   %ebp
  802eea:	89 e5                	mov    %esp,%ebp
  802eec:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802eef:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef2:	83 e8 0a             	sub    $0xa,%eax
  802ef5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ef8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802efb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802efe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f01:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f05:	e9 1a 01 00 00       	jmp    803024 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0d:	83 c0 0a             	add    $0xa,%eax
  802f10:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f13:	ff 75 ec             	pushl  -0x14(%ebp)
  802f16:	e8 e8 fa ff ff       	call   802a03 <get_block_size>
  802f1b:	83 c4 04             	add    $0x4,%esp
  802f1e:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f21:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f24:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f27:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f2a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2d:	8a 40 01             	mov    0x1(%eax),%al
  802f30:	3c 01                	cmp    $0x1,%al
  802f32:	0f 85 f9 00 00 00    	jne    803031 <free_block+0x148>
  802f38:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3b:	8a 10                	mov    (%eax),%dl
  802f3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f40:	8a 00                	mov    (%eax),%al
  802f42:	38 c2                	cmp    %al,%dl
  802f44:	0f 85 e7 00 00 00    	jne    803031 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f4a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f4d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f50:	73 06                	jae    802f58 <free_block+0x6f>
  802f52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f55:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f5c:	75 17                	jne    802f75 <free_block+0x8c>
  802f5e:	83 ec 04             	sub    $0x4,%esp
  802f61:	68 17 3d 80 00       	push   $0x803d17
  802f66:	68 83 00 00 00       	push   $0x83
  802f6b:	68 ff 3c 80 00       	push   $0x803cff
  802f70:	e8 fd d8 ff ff       	call   800872 <_panic>
  802f75:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f78:	8b 40 02             	mov    0x2(%eax),%eax
  802f7b:	85 c0                	test   %eax,%eax
  802f7d:	74 11                	je     802f90 <free_block+0xa7>
  802f7f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f82:	8b 40 02             	mov    0x2(%eax),%eax
  802f85:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f88:	8b 52 06             	mov    0x6(%edx),%edx
  802f8b:	89 50 06             	mov    %edx,0x6(%eax)
  802f8e:	eb 19                	jmp    802fa9 <free_block+0xc0>
  802f90:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f93:	8a 00                	mov    (%eax),%al
  802f95:	0f b6 d0             	movzbl %al,%edx
  802f98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9b:	8b 40 06             	mov    0x6(%eax),%eax
  802f9e:	c1 e2 04             	shl    $0x4,%edx
  802fa1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802fa7:	89 02                	mov    %eax,(%edx)
  802fa9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fac:	8b 40 06             	mov    0x6(%eax),%eax
  802faf:	85 c0                	test   %eax,%eax
  802fb1:	74 11                	je     802fc4 <free_block+0xdb>
  802fb3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb6:	8b 40 06             	mov    0x6(%eax),%eax
  802fb9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fbc:	8b 52 02             	mov    0x2(%edx),%edx
  802fbf:	89 50 02             	mov    %edx,0x2(%eax)
  802fc2:	eb 19                	jmp    802fdd <free_block+0xf4>
  802fc4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc7:	8a 00                	mov    (%eax),%al
  802fc9:	0f b6 d0             	movzbl %al,%edx
  802fcc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fcf:	8b 40 02             	mov    0x2(%eax),%eax
  802fd2:	c1 e2 04             	shl    $0x4,%edx
  802fd5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802fdb:	89 02                	mov    %eax,(%edx)
  802fdd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fe7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fea:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ff1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff4:	8a 00                	mov    (%eax),%al
  802ff6:	0f b6 c0             	movzbl %al,%eax
  802ff9:	89 c2                	mov    %eax,%edx
  802ffb:	c1 e2 04             	shl    $0x4,%edx
  802ffe:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  803004:	8b 12                	mov    (%edx),%edx
  803006:	4a                   	dec    %edx
  803007:	c1 e0 04             	shl    $0x4,%eax
  80300a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80300f:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803011:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803014:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803017:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80301a:	8a 00                	mov    (%eax),%al
  80301c:	8d 50 01             	lea    0x1(%eax),%edx
  80301f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803022:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803024:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803027:	8a 00                	mov    (%eax),%al
  803029:	3c 0b                	cmp    $0xb,%al
  80302b:	0f 86 d9 fe ff ff    	jbe    802f0a <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803031:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803034:	8a 00                	mov    (%eax),%al
  803036:	3c 0b                	cmp    $0xb,%al
  803038:	76 1c                	jbe    803056 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80303a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80303d:	83 c0 0a             	add    $0xa,%eax
  803040:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803043:	83 ec 0c             	sub    $0xc,%esp
  803046:	ff 75 e0             	pushl  -0x20(%ebp)
  803049:	e8 b9 ed ff ff       	call   801e07 <delete_buddy_space>
  80304e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803051:	e9 af 00 00 00       	jmp    803105 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803056:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80305a:	75 17                	jne    803073 <free_block+0x18a>
  80305c:	83 ec 04             	sub    $0x4,%esp
  80305f:	68 dc 3c 80 00       	push   $0x803cdc
  803064:	68 8d 00 00 00       	push   $0x8d
  803069:	68 ff 3c 80 00       	push   $0x803cff
  80306e:	e8 ff d7 ff ff       	call   800872 <_panic>
  803073:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803076:	8a 00                	mov    (%eax),%al
  803078:	0f b6 c0             	movzbl %al,%eax
  80307b:	c1 e0 04             	shl    $0x4,%eax
  80307e:	05 60 40 80 00       	add    $0x804060,%eax
  803083:	8b 10                	mov    (%eax),%edx
  803085:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803088:	89 50 02             	mov    %edx,0x2(%eax)
  80308b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308e:	8b 40 02             	mov    0x2(%eax),%eax
  803091:	85 c0                	test   %eax,%eax
  803093:	74 1a                	je     8030af <free_block+0x1c6>
  803095:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803098:	8a 00                	mov    (%eax),%al
  80309a:	0f b6 c0             	movzbl %al,%eax
  80309d:	c1 e0 04             	shl    $0x4,%eax
  8030a0:	05 60 40 80 00       	add    $0x804060,%eax
  8030a5:	8b 00                	mov    (%eax),%eax
  8030a7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030aa:	89 50 06             	mov    %edx,0x6(%eax)
  8030ad:	eb 16                	jmp    8030c5 <free_block+0x1dc>
  8030af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b2:	8a 00                	mov    (%eax),%al
  8030b4:	0f b6 c0             	movzbl %al,%eax
  8030b7:	c1 e0 04             	shl    $0x4,%eax
  8030ba:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8030c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c3:	89 02                	mov    %eax,(%edx)
  8030c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c8:	8a 00                	mov    (%eax),%al
  8030ca:	0f b6 c0             	movzbl %al,%eax
  8030cd:	c1 e0 04             	shl    $0x4,%eax
  8030d0:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8030d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d9:	89 02                	mov    %eax,(%edx)
  8030db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030de:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e8:	8a 00                	mov    (%eax),%al
  8030ea:	0f b6 c0             	movzbl %al,%eax
  8030ed:	89 c2                	mov    %eax,%edx
  8030ef:	c1 e2 04             	shl    $0x4,%edx
  8030f2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8030f8:	8b 12                	mov    (%edx),%edx
  8030fa:	42                   	inc    %edx
  8030fb:	c1 e0 04             	shl    $0x4,%eax
  8030fe:	05 6c 40 80 00       	add    $0x80406c,%eax
  803103:	89 10                	mov    %edx,(%eax)
}
  803105:	90                   	nop
  803106:	c9                   	leave  
  803107:	c3                   	ret    

00803108 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803108:	55                   	push   %ebp
  803109:	89 e5                	mov    %esp,%ebp
  80310b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80310e:	83 ec 04             	sub    $0x4,%esp
  803111:	68 38 3d 80 00       	push   $0x803d38
  803116:	68 9c 00 00 00       	push   $0x9c
  80311b:	68 ff 3c 80 00       	push   $0x803cff
  803120:	e8 4d d7 ff ff       	call   800872 <_panic>
  803125:	66 90                	xchg   %ax,%ax
  803127:	90                   	nop

00803128 <__udivdi3>:
  803128:	55                   	push   %ebp
  803129:	57                   	push   %edi
  80312a:	56                   	push   %esi
  80312b:	53                   	push   %ebx
  80312c:	83 ec 1c             	sub    $0x1c,%esp
  80312f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803133:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803137:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80313b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80313f:	89 ca                	mov    %ecx,%edx
  803141:	89 f8                	mov    %edi,%eax
  803143:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803147:	85 f6                	test   %esi,%esi
  803149:	75 2d                	jne    803178 <__udivdi3+0x50>
  80314b:	39 cf                	cmp    %ecx,%edi
  80314d:	77 65                	ja     8031b4 <__udivdi3+0x8c>
  80314f:	89 fd                	mov    %edi,%ebp
  803151:	85 ff                	test   %edi,%edi
  803153:	75 0b                	jne    803160 <__udivdi3+0x38>
  803155:	b8 01 00 00 00       	mov    $0x1,%eax
  80315a:	31 d2                	xor    %edx,%edx
  80315c:	f7 f7                	div    %edi
  80315e:	89 c5                	mov    %eax,%ebp
  803160:	31 d2                	xor    %edx,%edx
  803162:	89 c8                	mov    %ecx,%eax
  803164:	f7 f5                	div    %ebp
  803166:	89 c1                	mov    %eax,%ecx
  803168:	89 d8                	mov    %ebx,%eax
  80316a:	f7 f5                	div    %ebp
  80316c:	89 cf                	mov    %ecx,%edi
  80316e:	89 fa                	mov    %edi,%edx
  803170:	83 c4 1c             	add    $0x1c,%esp
  803173:	5b                   	pop    %ebx
  803174:	5e                   	pop    %esi
  803175:	5f                   	pop    %edi
  803176:	5d                   	pop    %ebp
  803177:	c3                   	ret    
  803178:	39 ce                	cmp    %ecx,%esi
  80317a:	77 28                	ja     8031a4 <__udivdi3+0x7c>
  80317c:	0f bd fe             	bsr    %esi,%edi
  80317f:	83 f7 1f             	xor    $0x1f,%edi
  803182:	75 40                	jne    8031c4 <__udivdi3+0x9c>
  803184:	39 ce                	cmp    %ecx,%esi
  803186:	72 0a                	jb     803192 <__udivdi3+0x6a>
  803188:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80318c:	0f 87 9e 00 00 00    	ja     803230 <__udivdi3+0x108>
  803192:	b8 01 00 00 00       	mov    $0x1,%eax
  803197:	89 fa                	mov    %edi,%edx
  803199:	83 c4 1c             	add    $0x1c,%esp
  80319c:	5b                   	pop    %ebx
  80319d:	5e                   	pop    %esi
  80319e:	5f                   	pop    %edi
  80319f:	5d                   	pop    %ebp
  8031a0:	c3                   	ret    
  8031a1:	8d 76 00             	lea    0x0(%esi),%esi
  8031a4:	31 ff                	xor    %edi,%edi
  8031a6:	31 c0                	xor    %eax,%eax
  8031a8:	89 fa                	mov    %edi,%edx
  8031aa:	83 c4 1c             	add    $0x1c,%esp
  8031ad:	5b                   	pop    %ebx
  8031ae:	5e                   	pop    %esi
  8031af:	5f                   	pop    %edi
  8031b0:	5d                   	pop    %ebp
  8031b1:	c3                   	ret    
  8031b2:	66 90                	xchg   %ax,%ax
  8031b4:	89 d8                	mov    %ebx,%eax
  8031b6:	f7 f7                	div    %edi
  8031b8:	31 ff                	xor    %edi,%edi
  8031ba:	89 fa                	mov    %edi,%edx
  8031bc:	83 c4 1c             	add    $0x1c,%esp
  8031bf:	5b                   	pop    %ebx
  8031c0:	5e                   	pop    %esi
  8031c1:	5f                   	pop    %edi
  8031c2:	5d                   	pop    %ebp
  8031c3:	c3                   	ret    
  8031c4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8031c9:	89 eb                	mov    %ebp,%ebx
  8031cb:	29 fb                	sub    %edi,%ebx
  8031cd:	89 f9                	mov    %edi,%ecx
  8031cf:	d3 e6                	shl    %cl,%esi
  8031d1:	89 c5                	mov    %eax,%ebp
  8031d3:	88 d9                	mov    %bl,%cl
  8031d5:	d3 ed                	shr    %cl,%ebp
  8031d7:	89 e9                	mov    %ebp,%ecx
  8031d9:	09 f1                	or     %esi,%ecx
  8031db:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8031df:	89 f9                	mov    %edi,%ecx
  8031e1:	d3 e0                	shl    %cl,%eax
  8031e3:	89 c5                	mov    %eax,%ebp
  8031e5:	89 d6                	mov    %edx,%esi
  8031e7:	88 d9                	mov    %bl,%cl
  8031e9:	d3 ee                	shr    %cl,%esi
  8031eb:	89 f9                	mov    %edi,%ecx
  8031ed:	d3 e2                	shl    %cl,%edx
  8031ef:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031f3:	88 d9                	mov    %bl,%cl
  8031f5:	d3 e8                	shr    %cl,%eax
  8031f7:	09 c2                	or     %eax,%edx
  8031f9:	89 d0                	mov    %edx,%eax
  8031fb:	89 f2                	mov    %esi,%edx
  8031fd:	f7 74 24 0c          	divl   0xc(%esp)
  803201:	89 d6                	mov    %edx,%esi
  803203:	89 c3                	mov    %eax,%ebx
  803205:	f7 e5                	mul    %ebp
  803207:	39 d6                	cmp    %edx,%esi
  803209:	72 19                	jb     803224 <__udivdi3+0xfc>
  80320b:	74 0b                	je     803218 <__udivdi3+0xf0>
  80320d:	89 d8                	mov    %ebx,%eax
  80320f:	31 ff                	xor    %edi,%edi
  803211:	e9 58 ff ff ff       	jmp    80316e <__udivdi3+0x46>
  803216:	66 90                	xchg   %ax,%ax
  803218:	8b 54 24 08          	mov    0x8(%esp),%edx
  80321c:	89 f9                	mov    %edi,%ecx
  80321e:	d3 e2                	shl    %cl,%edx
  803220:	39 c2                	cmp    %eax,%edx
  803222:	73 e9                	jae    80320d <__udivdi3+0xe5>
  803224:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803227:	31 ff                	xor    %edi,%edi
  803229:	e9 40 ff ff ff       	jmp    80316e <__udivdi3+0x46>
  80322e:	66 90                	xchg   %ax,%ax
  803230:	31 c0                	xor    %eax,%eax
  803232:	e9 37 ff ff ff       	jmp    80316e <__udivdi3+0x46>
  803237:	90                   	nop

00803238 <__umoddi3>:
  803238:	55                   	push   %ebp
  803239:	57                   	push   %edi
  80323a:	56                   	push   %esi
  80323b:	53                   	push   %ebx
  80323c:	83 ec 1c             	sub    $0x1c,%esp
  80323f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803243:	8b 74 24 34          	mov    0x34(%esp),%esi
  803247:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80324b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80324f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803253:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803257:	89 f3                	mov    %esi,%ebx
  803259:	89 fa                	mov    %edi,%edx
  80325b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80325f:	89 34 24             	mov    %esi,(%esp)
  803262:	85 c0                	test   %eax,%eax
  803264:	75 1a                	jne    803280 <__umoddi3+0x48>
  803266:	39 f7                	cmp    %esi,%edi
  803268:	0f 86 a2 00 00 00    	jbe    803310 <__umoddi3+0xd8>
  80326e:	89 c8                	mov    %ecx,%eax
  803270:	89 f2                	mov    %esi,%edx
  803272:	f7 f7                	div    %edi
  803274:	89 d0                	mov    %edx,%eax
  803276:	31 d2                	xor    %edx,%edx
  803278:	83 c4 1c             	add    $0x1c,%esp
  80327b:	5b                   	pop    %ebx
  80327c:	5e                   	pop    %esi
  80327d:	5f                   	pop    %edi
  80327e:	5d                   	pop    %ebp
  80327f:	c3                   	ret    
  803280:	39 f0                	cmp    %esi,%eax
  803282:	0f 87 ac 00 00 00    	ja     803334 <__umoddi3+0xfc>
  803288:	0f bd e8             	bsr    %eax,%ebp
  80328b:	83 f5 1f             	xor    $0x1f,%ebp
  80328e:	0f 84 ac 00 00 00    	je     803340 <__umoddi3+0x108>
  803294:	bf 20 00 00 00       	mov    $0x20,%edi
  803299:	29 ef                	sub    %ebp,%edi
  80329b:	89 fe                	mov    %edi,%esi
  80329d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8032a1:	89 e9                	mov    %ebp,%ecx
  8032a3:	d3 e0                	shl    %cl,%eax
  8032a5:	89 d7                	mov    %edx,%edi
  8032a7:	89 f1                	mov    %esi,%ecx
  8032a9:	d3 ef                	shr    %cl,%edi
  8032ab:	09 c7                	or     %eax,%edi
  8032ad:	89 e9                	mov    %ebp,%ecx
  8032af:	d3 e2                	shl    %cl,%edx
  8032b1:	89 14 24             	mov    %edx,(%esp)
  8032b4:	89 d8                	mov    %ebx,%eax
  8032b6:	d3 e0                	shl    %cl,%eax
  8032b8:	89 c2                	mov    %eax,%edx
  8032ba:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032be:	d3 e0                	shl    %cl,%eax
  8032c0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8032c4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032c8:	89 f1                	mov    %esi,%ecx
  8032ca:	d3 e8                	shr    %cl,%eax
  8032cc:	09 d0                	or     %edx,%eax
  8032ce:	d3 eb                	shr    %cl,%ebx
  8032d0:	89 da                	mov    %ebx,%edx
  8032d2:	f7 f7                	div    %edi
  8032d4:	89 d3                	mov    %edx,%ebx
  8032d6:	f7 24 24             	mull   (%esp)
  8032d9:	89 c6                	mov    %eax,%esi
  8032db:	89 d1                	mov    %edx,%ecx
  8032dd:	39 d3                	cmp    %edx,%ebx
  8032df:	0f 82 87 00 00 00    	jb     80336c <__umoddi3+0x134>
  8032e5:	0f 84 91 00 00 00    	je     80337c <__umoddi3+0x144>
  8032eb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8032ef:	29 f2                	sub    %esi,%edx
  8032f1:	19 cb                	sbb    %ecx,%ebx
  8032f3:	89 d8                	mov    %ebx,%eax
  8032f5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8032f9:	d3 e0                	shl    %cl,%eax
  8032fb:	89 e9                	mov    %ebp,%ecx
  8032fd:	d3 ea                	shr    %cl,%edx
  8032ff:	09 d0                	or     %edx,%eax
  803301:	89 e9                	mov    %ebp,%ecx
  803303:	d3 eb                	shr    %cl,%ebx
  803305:	89 da                	mov    %ebx,%edx
  803307:	83 c4 1c             	add    $0x1c,%esp
  80330a:	5b                   	pop    %ebx
  80330b:	5e                   	pop    %esi
  80330c:	5f                   	pop    %edi
  80330d:	5d                   	pop    %ebp
  80330e:	c3                   	ret    
  80330f:	90                   	nop
  803310:	89 fd                	mov    %edi,%ebp
  803312:	85 ff                	test   %edi,%edi
  803314:	75 0b                	jne    803321 <__umoddi3+0xe9>
  803316:	b8 01 00 00 00       	mov    $0x1,%eax
  80331b:	31 d2                	xor    %edx,%edx
  80331d:	f7 f7                	div    %edi
  80331f:	89 c5                	mov    %eax,%ebp
  803321:	89 f0                	mov    %esi,%eax
  803323:	31 d2                	xor    %edx,%edx
  803325:	f7 f5                	div    %ebp
  803327:	89 c8                	mov    %ecx,%eax
  803329:	f7 f5                	div    %ebp
  80332b:	89 d0                	mov    %edx,%eax
  80332d:	e9 44 ff ff ff       	jmp    803276 <__umoddi3+0x3e>
  803332:	66 90                	xchg   %ax,%ax
  803334:	89 c8                	mov    %ecx,%eax
  803336:	89 f2                	mov    %esi,%edx
  803338:	83 c4 1c             	add    $0x1c,%esp
  80333b:	5b                   	pop    %ebx
  80333c:	5e                   	pop    %esi
  80333d:	5f                   	pop    %edi
  80333e:	5d                   	pop    %ebp
  80333f:	c3                   	ret    
  803340:	3b 04 24             	cmp    (%esp),%eax
  803343:	72 06                	jb     80334b <__umoddi3+0x113>
  803345:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803349:	77 0f                	ja     80335a <__umoddi3+0x122>
  80334b:	89 f2                	mov    %esi,%edx
  80334d:	29 f9                	sub    %edi,%ecx
  80334f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803353:	89 14 24             	mov    %edx,(%esp)
  803356:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80335a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80335e:	8b 14 24             	mov    (%esp),%edx
  803361:	83 c4 1c             	add    $0x1c,%esp
  803364:	5b                   	pop    %ebx
  803365:	5e                   	pop    %esi
  803366:	5f                   	pop    %edi
  803367:	5d                   	pop    %ebp
  803368:	c3                   	ret    
  803369:	8d 76 00             	lea    0x0(%esi),%esi
  80336c:	2b 04 24             	sub    (%esp),%eax
  80336f:	19 fa                	sbb    %edi,%edx
  803371:	89 d1                	mov    %edx,%ecx
  803373:	89 c6                	mov    %eax,%esi
  803375:	e9 71 ff ff ff       	jmp    8032eb <__umoddi3+0xb3>
  80337a:	66 90                	xchg   %ax,%ax
  80337c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803380:	72 ea                	jb     80336c <__umoddi3+0x134>
  803382:	89 d9                	mov    %ebx,%ecx
  803384:	e9 62 ff ff ff       	jmp    8032eb <__umoddi3+0xb3>
