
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
  800041:	e8 30 24 00 00       	call   802476 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 a0 33 80 00       	push   $0x8033a0
  80004e:	e8 ee 0a 00 00       	call   800b41 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 a2 33 80 00       	push   $0x8033a2
  80005e:	e8 de 0a 00 00       	call   800b41 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 bb 33 80 00       	push   $0x8033bb
  80006e:	e8 ce 0a 00 00       	call   800b41 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 a2 33 80 00       	push   $0x8033a2
  80007e:	e8 be 0a 00 00       	call   800b41 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 a0 33 80 00       	push   $0x8033a0
  80008e:	e8 ae 0a 00 00       	call   800b41 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 d4 33 80 00       	push   $0x8033d4
  8000a5:	e8 70 11 00 00       	call   80121a <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 71 17 00 00       	call   801831 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 f4 33 80 00       	push   $0x8033f4
  8000ce:	e8 6e 0a 00 00       	call   800b41 <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 16 34 80 00       	push   $0x803416
  8000de:	e8 5e 0a 00 00       	call   800b41 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 24 34 80 00       	push   $0x803424
  8000ee:	e8 4e 0a 00 00       	call   800b41 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 33 34 80 00       	push   $0x803433
  8000fe:	e8 3e 0a 00 00       	call   800b41 <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 43 34 80 00       	push   $0x803443
  80010e:	e8 2e 0a 00 00       	call   800b41 <cprintf>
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
  80014d:	e8 3e 23 00 00       	call   802490 <sys_unlock_cons>
		//sys_unlock_cons();

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 da 1c 00 00       	call   801e3b <malloc>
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
  8001d5:	e8 9c 22 00 00       	call   802476 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 4c 34 80 00       	push   $0x80344c
  8001e2:	e8 5a 09 00 00       	call   800b41 <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 a1 22 00 00       	call   802490 <sys_unlock_cons>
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
  800218:	e8 56 06 00 00       	call   800873 <_panic>
		else
		{
			//			sys_lock_cons();
			sys_lock_cons();
  80021d:	e8 54 22 00 00       	call   802476 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 c0 34 80 00       	push   $0x8034c0
  80022a:	e8 12 09 00 00       	call   800b41 <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 f4 34 80 00       	push   $0x8034f4
  80023a:	e8 02 09 00 00       	call   800b41 <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 28 35 80 00       	push   $0x803528
  80024a:	e8 f2 08 00 00       	call   800b41 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 39 22 00 00       	call   802490 <sys_unlock_cons>
			//			sys_unlock_cons();


		}

		free(Elements) ;
  800257:	83 ec 0c             	sub    $0xc,%esp
  80025a:	ff 75 ec             	pushl  -0x14(%ebp)
  80025d:	e8 1f 1e 00 00       	call   802081 <free>
  800262:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
  800265:	e8 0c 22 00 00       	call   802476 <sys_lock_cons>
		{
			Chose = 0 ;
  80026a:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80026e:	eb 42                	jmp    8002b2 <_main+0x27a>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 5a 35 80 00       	push   $0x80355a
  800278:	e8 c4 08 00 00       	call   800b41 <cprintf>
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
  8002be:	e8 cd 21 00 00       	call   802490 <sys_unlock_cons>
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
  800575:	e8 c7 05 00 00       	call   800b41 <cprintf>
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
  800597:	e8 a5 05 00 00       	call   800b41 <cprintf>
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
  8005c5:	e8 77 05 00 00       	call   800b41 <cprintf>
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
  8005e4:	e8 d5 1f 00 00       	call   8025be <sys_cputc>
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
  8005f5:	e8 63 1e 00 00       	call   80245d <sys_cgetc>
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
  80061e:	e8 cb 20 00 00       	call   8026ee <sys_getenvindex>
  800623:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800626:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800629:	89 d0                	mov    %edx,%eax
  80062b:	c1 e0 03             	shl    $0x3,%eax
  80062e:	01 d0                	add    %edx,%eax
  800630:	c1 e0 07             	shl    $0x7,%eax
  800633:	01 d0                	add    %edx,%eax
  800635:	c1 e0 02             	shl    $0x2,%eax
  800638:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80063d:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800642:	a1 24 40 80 00       	mov    0x804024,%eax
  800647:	8a 40 18             	mov    0x18(%eax),%al
  80064a:	84 c0                	test   %al,%al
  80064c:	74 0d                	je     80065b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80064e:	a1 24 40 80 00       	mov    0x804024,%eax
  800653:	83 c0 18             	add    $0x18,%eax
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
  800683:	0f 84 b8 01 00 00    	je     800841 <libmain+0x22f>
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
  8006c7:	e8 22 22 00 00       	call   8028ee <sys_utilities>
  8006cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006cf:	e8 a2 1d 00 00       	call   802476 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d4:	83 ec 0c             	sub    $0xc,%esp
  8006d7:	68 9c 35 80 00       	push   $0x80359c
  8006dc:	e8 60 04 00 00       	call   800b41 <cprintf>
  8006e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006e7:	85 c0                	test   %eax,%eax
  8006e9:	74 58                	je     800743 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006eb:	e8 1c 22 00 00       	call   80290c <sys_get_optimal_num_faults>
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
  800726:	e8 c3 21 00 00       	call   8028ee <sys_utilities>
  80072b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80072e:	83 ec 08             	sub    $0x8,%esp
  800731:	ff 75 dc             	pushl  -0x24(%ebp)
  800734:	68 c4 35 80 00       	push   $0x8035c4
  800739:	e8 03 04 00 00       	call   800b41 <cprintf>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	eb 59                	jmp    80079c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800743:	a1 24 40 80 00       	mov    0x804024,%eax
  800748:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80074e:	a1 24 40 80 00       	mov    0x804024,%eax
  800753:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800759:	83 ec 04             	sub    $0x4,%esp
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	68 e8 35 80 00       	push   $0x8035e8
  800763:	e8 d9 03 00 00       	call   800b41 <cprintf>
  800768:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076b:	a1 24 40 80 00       	mov    0x804024,%eax
  800770:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800776:	a1 24 40 80 00       	mov    0x804024,%eax
  80077b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800781:	a1 24 40 80 00       	mov    0x804024,%eax
  800786:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80078c:	51                   	push   %ecx
  80078d:	52                   	push   %edx
  80078e:	50                   	push   %eax
  80078f:	68 10 36 80 00       	push   $0x803610
  800794:	e8 a8 03 00 00       	call   800b41 <cprintf>
  800799:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80079c:	a1 24 40 80 00       	mov    0x804024,%eax
  8007a1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8007a7:	83 ec 08             	sub    $0x8,%esp
  8007aa:	50                   	push   %eax
  8007ab:	68 68 36 80 00       	push   $0x803668
  8007b0:	e8 8c 03 00 00       	call   800b41 <cprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8007b8:	83 ec 0c             	sub    $0xc,%esp
  8007bb:	68 7c 36 80 00       	push   $0x80367c
  8007c0:	e8 7c 03 00 00       	call   800b41 <cprintf>
  8007c5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007c8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007cf:	eb 29                	jmp    8007fa <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d1:	a1 24 40 80 00       	mov    0x804024,%eax
  8007d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007d9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007df:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007e3:	83 ec 04             	sub    $0x4,%esp
  8007e6:	50                   	push   %eax
  8007e7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007ea:	68 93 36 80 00       	push   $0x803693
  8007ef:	e8 4d 03 00 00       	call   800b41 <cprintf>
  8007f4:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007f7:	ff 45 e4             	incl   -0x1c(%ebp)
  8007fa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007fe:	7e d1                	jle    8007d1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800800:	83 ec 0c             	sub    $0xc,%esp
  800803:	68 a2 36 80 00       	push   $0x8036a2
  800808:	e8 34 03 00 00       	call   800b41 <cprintf>
  80080d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800810:	a1 24 40 80 00       	mov    0x804024,%eax
  800815:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80081b:	83 ec 08             	sub    $0x8,%esp
  80081e:	50                   	push   %eax
  80081f:	68 a6 36 80 00       	push   $0x8036a6
  800824:	e8 18 03 00 00       	call   800b41 <cprintf>
  800829:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80082c:	83 ec 0c             	sub    $0xc,%esp
  80082f:	68 9c 35 80 00       	push   $0x80359c
  800834:	e8 08 03 00 00       	call   800b41 <cprintf>
  800839:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80083c:	e8 4f 1c 00 00       	call   802490 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800841:	e8 1f 00 00 00       	call   800865 <exit>
}
  800846:	90                   	nop
  800847:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80084a:	5b                   	pop    %ebx
  80084b:	5e                   	pop    %esi
  80084c:	5f                   	pop    %edi
  80084d:	5d                   	pop    %ebp
  80084e:	c3                   	ret    

0080084f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80084f:	55                   	push   %ebp
  800850:	89 e5                	mov    %esp,%ebp
  800852:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800855:	83 ec 0c             	sub    $0xc,%esp
  800858:	6a 00                	push   $0x0
  80085a:	e8 5b 1e 00 00       	call   8026ba <sys_destroy_env>
  80085f:	83 c4 10             	add    $0x10,%esp
}
  800862:	90                   	nop
  800863:	c9                   	leave  
  800864:	c3                   	ret    

00800865 <exit>:

void
exit(void)
{
  800865:	55                   	push   %ebp
  800866:	89 e5                	mov    %esp,%ebp
  800868:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80086b:	e8 b0 1e 00 00       	call   802720 <sys_exit_env>
}
  800870:	90                   	nop
  800871:	c9                   	leave  
  800872:	c3                   	ret    

00800873 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800873:	55                   	push   %ebp
  800874:	89 e5                	mov    %esp,%ebp
  800876:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800879:	8d 45 10             	lea    0x10(%ebp),%eax
  80087c:	83 c0 04             	add    $0x4,%eax
  80087f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800882:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800887:	85 c0                	test   %eax,%eax
  800889:	74 16                	je     8008a1 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80088b:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800890:	83 ec 08             	sub    $0x8,%esp
  800893:	50                   	push   %eax
  800894:	68 88 37 80 00       	push   $0x803788
  800899:	e8 a3 02 00 00       	call   800b41 <cprintf>
  80089e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008a1:	a1 04 40 80 00       	mov    0x804004,%eax
  8008a6:	83 ec 0c             	sub    $0xc,%esp
  8008a9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ac:	ff 75 08             	pushl  0x8(%ebp)
  8008af:	50                   	push   %eax
  8008b0:	68 90 37 80 00       	push   $0x803790
  8008b5:	6a 74                	push   $0x74
  8008b7:	e8 b2 02 00 00       	call   800b6e <cprintf_colored>
  8008bc:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c2:	83 ec 08             	sub    $0x8,%esp
  8008c5:	ff 75 f4             	pushl  -0xc(%ebp)
  8008c8:	50                   	push   %eax
  8008c9:	e8 04 02 00 00       	call   800ad2 <vcprintf>
  8008ce:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008d1:	83 ec 08             	sub    $0x8,%esp
  8008d4:	6a 00                	push   $0x0
  8008d6:	68 b8 37 80 00       	push   $0x8037b8
  8008db:	e8 f2 01 00 00       	call   800ad2 <vcprintf>
  8008e0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008e3:	e8 7d ff ff ff       	call   800865 <exit>

	// should not return here
	while (1) ;
  8008e8:	eb fe                	jmp    8008e8 <_panic+0x75>

008008ea <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008ea:	55                   	push   %ebp
  8008eb:	89 e5                	mov    %esp,%ebp
  8008ed:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008f0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008fe:	39 c2                	cmp    %eax,%edx
  800900:	74 14                	je     800916 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800902:	83 ec 04             	sub    $0x4,%esp
  800905:	68 bc 37 80 00       	push   $0x8037bc
  80090a:	6a 26                	push   $0x26
  80090c:	68 08 38 80 00       	push   $0x803808
  800911:	e8 5d ff ff ff       	call   800873 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800916:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80091d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800924:	e9 c5 00 00 00       	jmp    8009ee <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800929:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80092c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	01 d0                	add    %edx,%eax
  800938:	8b 00                	mov    (%eax),%eax
  80093a:	85 c0                	test   %eax,%eax
  80093c:	75 08                	jne    800946 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80093e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800941:	e9 a5 00 00 00       	jmp    8009eb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800946:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80094d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800954:	eb 69                	jmp    8009bf <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800956:	a1 24 40 80 00       	mov    0x804024,%eax
  80095b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800961:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800964:	89 d0                	mov    %edx,%eax
  800966:	01 c0                	add    %eax,%eax
  800968:	01 d0                	add    %edx,%eax
  80096a:	c1 e0 03             	shl    $0x3,%eax
  80096d:	01 c8                	add    %ecx,%eax
  80096f:	8a 40 04             	mov    0x4(%eax),%al
  800972:	84 c0                	test   %al,%al
  800974:	75 46                	jne    8009bc <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800976:	a1 24 40 80 00       	mov    0x804024,%eax
  80097b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800981:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800984:	89 d0                	mov    %edx,%eax
  800986:	01 c0                	add    %eax,%eax
  800988:	01 d0                	add    %edx,%eax
  80098a:	c1 e0 03             	shl    $0x3,%eax
  80098d:	01 c8                	add    %ecx,%eax
  80098f:	8b 00                	mov    (%eax),%eax
  800991:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800994:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800997:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80099c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80099e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ab:	01 c8                	add    %ecx,%eax
  8009ad:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009af:	39 c2                	cmp    %eax,%edx
  8009b1:	75 09                	jne    8009bc <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009b3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009ba:	eb 15                	jmp    8009d1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009bc:	ff 45 e8             	incl   -0x18(%ebp)
  8009bf:	a1 24 40 80 00       	mov    0x804024,%eax
  8009c4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009cd:	39 c2                	cmp    %eax,%edx
  8009cf:	77 85                	ja     800956 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009d1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009d5:	75 14                	jne    8009eb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009d7:	83 ec 04             	sub    $0x4,%esp
  8009da:	68 14 38 80 00       	push   $0x803814
  8009df:	6a 3a                	push   $0x3a
  8009e1:	68 08 38 80 00       	push   $0x803808
  8009e6:	e8 88 fe ff ff       	call   800873 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009eb:	ff 45 f0             	incl   -0x10(%ebp)
  8009ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009f1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009f4:	0f 8c 2f ff ff ff    	jl     800929 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009fa:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a01:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a08:	eb 26                	jmp    800a30 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a0a:	a1 24 40 80 00       	mov    0x804024,%eax
  800a0f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a15:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a18:	89 d0                	mov    %edx,%eax
  800a1a:	01 c0                	add    %eax,%eax
  800a1c:	01 d0                	add    %edx,%eax
  800a1e:	c1 e0 03             	shl    $0x3,%eax
  800a21:	01 c8                	add    %ecx,%eax
  800a23:	8a 40 04             	mov    0x4(%eax),%al
  800a26:	3c 01                	cmp    $0x1,%al
  800a28:	75 03                	jne    800a2d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a2a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a2d:	ff 45 e0             	incl   -0x20(%ebp)
  800a30:	a1 24 40 80 00       	mov    0x804024,%eax
  800a35:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a3e:	39 c2                	cmp    %eax,%edx
  800a40:	77 c8                	ja     800a0a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a45:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a48:	74 14                	je     800a5e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a4a:	83 ec 04             	sub    $0x4,%esp
  800a4d:	68 68 38 80 00       	push   $0x803868
  800a52:	6a 44                	push   $0x44
  800a54:	68 08 38 80 00       	push   $0x803808
  800a59:	e8 15 fe ff ff       	call   800873 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a5e:	90                   	nop
  800a5f:	c9                   	leave  
  800a60:	c3                   	ret    

00800a61 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a61:	55                   	push   %ebp
  800a62:	89 e5                	mov    %esp,%ebp
  800a64:	53                   	push   %ebx
  800a65:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6b:	8b 00                	mov    (%eax),%eax
  800a6d:	8d 48 01             	lea    0x1(%eax),%ecx
  800a70:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a73:	89 0a                	mov    %ecx,(%edx)
  800a75:	8b 55 08             	mov    0x8(%ebp),%edx
  800a78:	88 d1                	mov    %dl,%cl
  800a7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a7d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a84:	8b 00                	mov    (%eax),%eax
  800a86:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a8b:	75 30                	jne    800abd <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a8d:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800a93:	a0 40 40 80 00       	mov    0x804040,%al
  800a98:	0f b6 c0             	movzbl %al,%eax
  800a9b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a9e:	8b 09                	mov    (%ecx),%ecx
  800aa0:	89 cb                	mov    %ecx,%ebx
  800aa2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aa5:	83 c1 08             	add    $0x8,%ecx
  800aa8:	52                   	push   %edx
  800aa9:	50                   	push   %eax
  800aaa:	53                   	push   %ebx
  800aab:	51                   	push   %ecx
  800aac:	e8 81 19 00 00       	call   802432 <sys_cputs>
  800ab1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ab4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800abd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac0:	8b 40 04             	mov    0x4(%eax),%eax
  800ac3:	8d 50 01             	lea    0x1(%eax),%edx
  800ac6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac9:	89 50 04             	mov    %edx,0x4(%eax)
}
  800acc:	90                   	nop
  800acd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ad0:	c9                   	leave  
  800ad1:	c3                   	ret    

00800ad2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ad2:	55                   	push   %ebp
  800ad3:	89 e5                	mov    %esp,%ebp
  800ad5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800adb:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ae2:	00 00 00 
	b.cnt = 0;
  800ae5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800aec:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800aef:	ff 75 0c             	pushl  0xc(%ebp)
  800af2:	ff 75 08             	pushl  0x8(%ebp)
  800af5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afb:	50                   	push   %eax
  800afc:	68 61 0a 80 00       	push   $0x800a61
  800b01:	e8 5a 02 00 00       	call   800d60 <vprintfmt>
  800b06:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b09:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800b0f:	a0 40 40 80 00       	mov    0x804040,%al
  800b14:	0f b6 c0             	movzbl %al,%eax
  800b17:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b1d:	52                   	push   %edx
  800b1e:	50                   	push   %eax
  800b1f:	51                   	push   %ecx
  800b20:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b26:	83 c0 08             	add    $0x8,%eax
  800b29:	50                   	push   %eax
  800b2a:	e8 03 19 00 00       	call   802432 <sys_cputs>
  800b2f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b32:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b39:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b3f:	c9                   	leave  
  800b40:	c3                   	ret    

00800b41 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b41:	55                   	push   %ebp
  800b42:	89 e5                	mov    %esp,%ebp
  800b44:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b47:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b4e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b51:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b54:	8b 45 08             	mov    0x8(%ebp),%eax
  800b57:	83 ec 08             	sub    $0x8,%esp
  800b5a:	ff 75 f4             	pushl  -0xc(%ebp)
  800b5d:	50                   	push   %eax
  800b5e:	e8 6f ff ff ff       	call   800ad2 <vcprintf>
  800b63:	83 c4 10             	add    $0x10,%esp
  800b66:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b69:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6c:	c9                   	leave  
  800b6d:	c3                   	ret    

00800b6e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b6e:	55                   	push   %ebp
  800b6f:	89 e5                	mov    %esp,%ebp
  800b71:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b74:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7e:	c1 e0 08             	shl    $0x8,%eax
  800b81:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800b86:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b89:	83 c0 04             	add    $0x4,%eax
  800b8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b92:	83 ec 08             	sub    $0x8,%esp
  800b95:	ff 75 f4             	pushl  -0xc(%ebp)
  800b98:	50                   	push   %eax
  800b99:	e8 34 ff ff ff       	call   800ad2 <vcprintf>
  800b9e:	83 c4 10             	add    $0x10,%esp
  800ba1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ba4:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800bab:	07 00 00 

	return cnt;
  800bae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bb1:	c9                   	leave  
  800bb2:	c3                   	ret    

00800bb3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bb3:	55                   	push   %ebp
  800bb4:	89 e5                	mov    %esp,%ebp
  800bb6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bb9:	e8 b8 18 00 00       	call   802476 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bbe:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc7:	83 ec 08             	sub    $0x8,%esp
  800bca:	ff 75 f4             	pushl  -0xc(%ebp)
  800bcd:	50                   	push   %eax
  800bce:	e8 ff fe ff ff       	call   800ad2 <vcprintf>
  800bd3:	83 c4 10             	add    $0x10,%esp
  800bd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bd9:	e8 b2 18 00 00       	call   802490 <sys_unlock_cons>
	return cnt;
  800bde:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800be1:	c9                   	leave  
  800be2:	c3                   	ret    

00800be3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800be3:	55                   	push   %ebp
  800be4:	89 e5                	mov    %esp,%ebp
  800be6:	53                   	push   %ebx
  800be7:	83 ec 14             	sub    $0x14,%esp
  800bea:	8b 45 10             	mov    0x10(%ebp),%eax
  800bed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf0:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bf6:	8b 45 18             	mov    0x18(%ebp),%eax
  800bf9:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfe:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c01:	77 55                	ja     800c58 <printnum+0x75>
  800c03:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c06:	72 05                	jb     800c0d <printnum+0x2a>
  800c08:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c0b:	77 4b                	ja     800c58 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c0d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c10:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c13:	8b 45 18             	mov    0x18(%ebp),%eax
  800c16:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1b:	52                   	push   %edx
  800c1c:	50                   	push   %eax
  800c1d:	ff 75 f4             	pushl  -0xc(%ebp)
  800c20:	ff 75 f0             	pushl  -0x10(%ebp)
  800c23:	e8 00 25 00 00       	call   803128 <__udivdi3>
  800c28:	83 c4 10             	add    $0x10,%esp
  800c2b:	83 ec 04             	sub    $0x4,%esp
  800c2e:	ff 75 20             	pushl  0x20(%ebp)
  800c31:	53                   	push   %ebx
  800c32:	ff 75 18             	pushl  0x18(%ebp)
  800c35:	52                   	push   %edx
  800c36:	50                   	push   %eax
  800c37:	ff 75 0c             	pushl  0xc(%ebp)
  800c3a:	ff 75 08             	pushl  0x8(%ebp)
  800c3d:	e8 a1 ff ff ff       	call   800be3 <printnum>
  800c42:	83 c4 20             	add    $0x20,%esp
  800c45:	eb 1a                	jmp    800c61 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c47:	83 ec 08             	sub    $0x8,%esp
  800c4a:	ff 75 0c             	pushl  0xc(%ebp)
  800c4d:	ff 75 20             	pushl  0x20(%ebp)
  800c50:	8b 45 08             	mov    0x8(%ebp),%eax
  800c53:	ff d0                	call   *%eax
  800c55:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c58:	ff 4d 1c             	decl   0x1c(%ebp)
  800c5b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c5f:	7f e6                	jg     800c47 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c61:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c64:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c6c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c6f:	53                   	push   %ebx
  800c70:	51                   	push   %ecx
  800c71:	52                   	push   %edx
  800c72:	50                   	push   %eax
  800c73:	e8 c0 25 00 00       	call   803238 <__umoddi3>
  800c78:	83 c4 10             	add    $0x10,%esp
  800c7b:	05 d4 3a 80 00       	add    $0x803ad4,%eax
  800c80:	8a 00                	mov    (%eax),%al
  800c82:	0f be c0             	movsbl %al,%eax
  800c85:	83 ec 08             	sub    $0x8,%esp
  800c88:	ff 75 0c             	pushl  0xc(%ebp)
  800c8b:	50                   	push   %eax
  800c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8f:	ff d0                	call   *%eax
  800c91:	83 c4 10             	add    $0x10,%esp
}
  800c94:	90                   	nop
  800c95:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c98:	c9                   	leave  
  800c99:	c3                   	ret    

00800c9a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c9a:	55                   	push   %ebp
  800c9b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c9d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ca1:	7e 1c                	jle    800cbf <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ca3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca6:	8b 00                	mov    (%eax),%eax
  800ca8:	8d 50 08             	lea    0x8(%eax),%edx
  800cab:	8b 45 08             	mov    0x8(%ebp),%eax
  800cae:	89 10                	mov    %edx,(%eax)
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	8b 00                	mov    (%eax),%eax
  800cb5:	83 e8 08             	sub    $0x8,%eax
  800cb8:	8b 50 04             	mov    0x4(%eax),%edx
  800cbb:	8b 00                	mov    (%eax),%eax
  800cbd:	eb 40                	jmp    800cff <getuint+0x65>
	else if (lflag)
  800cbf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cc3:	74 1e                	je     800ce3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	8d 50 04             	lea    0x4(%eax),%edx
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	89 10                	mov    %edx,(%eax)
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8b 00                	mov    (%eax),%eax
  800cd7:	83 e8 04             	sub    $0x4,%eax
  800cda:	8b 00                	mov    (%eax),%eax
  800cdc:	ba 00 00 00 00       	mov    $0x0,%edx
  800ce1:	eb 1c                	jmp    800cff <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	8b 00                	mov    (%eax),%eax
  800ce8:	8d 50 04             	lea    0x4(%eax),%edx
  800ceb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cee:	89 10                	mov    %edx,(%eax)
  800cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf3:	8b 00                	mov    (%eax),%eax
  800cf5:	83 e8 04             	sub    $0x4,%eax
  800cf8:	8b 00                	mov    (%eax),%eax
  800cfa:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cff:	5d                   	pop    %ebp
  800d00:	c3                   	ret    

00800d01 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d01:	55                   	push   %ebp
  800d02:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d04:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d08:	7e 1c                	jle    800d26 <getint+0x25>
		return va_arg(*ap, long long);
  800d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0d:	8b 00                	mov    (%eax),%eax
  800d0f:	8d 50 08             	lea    0x8(%eax),%edx
  800d12:	8b 45 08             	mov    0x8(%ebp),%eax
  800d15:	89 10                	mov    %edx,(%eax)
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	8b 00                	mov    (%eax),%eax
  800d1c:	83 e8 08             	sub    $0x8,%eax
  800d1f:	8b 50 04             	mov    0x4(%eax),%edx
  800d22:	8b 00                	mov    (%eax),%eax
  800d24:	eb 38                	jmp    800d5e <getint+0x5d>
	else if (lflag)
  800d26:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d2a:	74 1a                	je     800d46 <getint+0x45>
		return va_arg(*ap, long);
  800d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2f:	8b 00                	mov    (%eax),%eax
  800d31:	8d 50 04             	lea    0x4(%eax),%edx
  800d34:	8b 45 08             	mov    0x8(%ebp),%eax
  800d37:	89 10                	mov    %edx,(%eax)
  800d39:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3c:	8b 00                	mov    (%eax),%eax
  800d3e:	83 e8 04             	sub    $0x4,%eax
  800d41:	8b 00                	mov    (%eax),%eax
  800d43:	99                   	cltd   
  800d44:	eb 18                	jmp    800d5e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d46:	8b 45 08             	mov    0x8(%ebp),%eax
  800d49:	8b 00                	mov    (%eax),%eax
  800d4b:	8d 50 04             	lea    0x4(%eax),%edx
  800d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d51:	89 10                	mov    %edx,(%eax)
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	8b 00                	mov    (%eax),%eax
  800d58:	83 e8 04             	sub    $0x4,%eax
  800d5b:	8b 00                	mov    (%eax),%eax
  800d5d:	99                   	cltd   
}
  800d5e:	5d                   	pop    %ebp
  800d5f:	c3                   	ret    

00800d60 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d60:	55                   	push   %ebp
  800d61:	89 e5                	mov    %esp,%ebp
  800d63:	56                   	push   %esi
  800d64:	53                   	push   %ebx
  800d65:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d68:	eb 17                	jmp    800d81 <vprintfmt+0x21>
			if (ch == '\0')
  800d6a:	85 db                	test   %ebx,%ebx
  800d6c:	0f 84 c1 03 00 00    	je     801133 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d72:	83 ec 08             	sub    $0x8,%esp
  800d75:	ff 75 0c             	pushl  0xc(%ebp)
  800d78:	53                   	push   %ebx
  800d79:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7c:	ff d0                	call   *%eax
  800d7e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d81:	8b 45 10             	mov    0x10(%ebp),%eax
  800d84:	8d 50 01             	lea    0x1(%eax),%edx
  800d87:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8a:	8a 00                	mov    (%eax),%al
  800d8c:	0f b6 d8             	movzbl %al,%ebx
  800d8f:	83 fb 25             	cmp    $0x25,%ebx
  800d92:	75 d6                	jne    800d6a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d94:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d98:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d9f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800da6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dad:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800db4:	8b 45 10             	mov    0x10(%ebp),%eax
  800db7:	8d 50 01             	lea    0x1(%eax),%edx
  800dba:	89 55 10             	mov    %edx,0x10(%ebp)
  800dbd:	8a 00                	mov    (%eax),%al
  800dbf:	0f b6 d8             	movzbl %al,%ebx
  800dc2:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800dc5:	83 f8 5b             	cmp    $0x5b,%eax
  800dc8:	0f 87 3d 03 00 00    	ja     80110b <vprintfmt+0x3ab>
  800dce:	8b 04 85 f8 3a 80 00 	mov    0x803af8(,%eax,4),%eax
  800dd5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dd7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ddb:	eb d7                	jmp    800db4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ddd:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800de1:	eb d1                	jmp    800db4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800de3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dea:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ded:	89 d0                	mov    %edx,%eax
  800def:	c1 e0 02             	shl    $0x2,%eax
  800df2:	01 d0                	add    %edx,%eax
  800df4:	01 c0                	add    %eax,%eax
  800df6:	01 d8                	add    %ebx,%eax
  800df8:	83 e8 30             	sub    $0x30,%eax
  800dfb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dfe:	8b 45 10             	mov    0x10(%ebp),%eax
  800e01:	8a 00                	mov    (%eax),%al
  800e03:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e06:	83 fb 2f             	cmp    $0x2f,%ebx
  800e09:	7e 3e                	jle    800e49 <vprintfmt+0xe9>
  800e0b:	83 fb 39             	cmp    $0x39,%ebx
  800e0e:	7f 39                	jg     800e49 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e10:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e13:	eb d5                	jmp    800dea <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e15:	8b 45 14             	mov    0x14(%ebp),%eax
  800e18:	83 c0 04             	add    $0x4,%eax
  800e1b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e1e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e21:	83 e8 04             	sub    $0x4,%eax
  800e24:	8b 00                	mov    (%eax),%eax
  800e26:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e29:	eb 1f                	jmp    800e4a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e2b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e2f:	79 83                	jns    800db4 <vprintfmt+0x54>
				width = 0;
  800e31:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e38:	e9 77 ff ff ff       	jmp    800db4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e3d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e44:	e9 6b ff ff ff       	jmp    800db4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e49:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e4a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4e:	0f 89 60 ff ff ff    	jns    800db4 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e54:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e57:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e5a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e61:	e9 4e ff ff ff       	jmp    800db4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e66:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e69:	e9 46 ff ff ff       	jmp    800db4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e71:	83 c0 04             	add    $0x4,%eax
  800e74:	89 45 14             	mov    %eax,0x14(%ebp)
  800e77:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7a:	83 e8 04             	sub    $0x4,%eax
  800e7d:	8b 00                	mov    (%eax),%eax
  800e7f:	83 ec 08             	sub    $0x8,%esp
  800e82:	ff 75 0c             	pushl  0xc(%ebp)
  800e85:	50                   	push   %eax
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	ff d0                	call   *%eax
  800e8b:	83 c4 10             	add    $0x10,%esp
			break;
  800e8e:	e9 9b 02 00 00       	jmp    80112e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e93:	8b 45 14             	mov    0x14(%ebp),%eax
  800e96:	83 c0 04             	add    $0x4,%eax
  800e99:	89 45 14             	mov    %eax,0x14(%ebp)
  800e9c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e9f:	83 e8 04             	sub    $0x4,%eax
  800ea2:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ea4:	85 db                	test   %ebx,%ebx
  800ea6:	79 02                	jns    800eaa <vprintfmt+0x14a>
				err = -err;
  800ea8:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800eaa:	83 fb 64             	cmp    $0x64,%ebx
  800ead:	7f 0b                	jg     800eba <vprintfmt+0x15a>
  800eaf:	8b 34 9d 40 39 80 00 	mov    0x803940(,%ebx,4),%esi
  800eb6:	85 f6                	test   %esi,%esi
  800eb8:	75 19                	jne    800ed3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eba:	53                   	push   %ebx
  800ebb:	68 e5 3a 80 00       	push   $0x803ae5
  800ec0:	ff 75 0c             	pushl  0xc(%ebp)
  800ec3:	ff 75 08             	pushl  0x8(%ebp)
  800ec6:	e8 70 02 00 00       	call   80113b <printfmt>
  800ecb:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ece:	e9 5b 02 00 00       	jmp    80112e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ed3:	56                   	push   %esi
  800ed4:	68 ee 3a 80 00       	push   $0x803aee
  800ed9:	ff 75 0c             	pushl  0xc(%ebp)
  800edc:	ff 75 08             	pushl  0x8(%ebp)
  800edf:	e8 57 02 00 00       	call   80113b <printfmt>
  800ee4:	83 c4 10             	add    $0x10,%esp
			break;
  800ee7:	e9 42 02 00 00       	jmp    80112e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800eec:	8b 45 14             	mov    0x14(%ebp),%eax
  800eef:	83 c0 04             	add    $0x4,%eax
  800ef2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ef5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ef8:	83 e8 04             	sub    $0x4,%eax
  800efb:	8b 30                	mov    (%eax),%esi
  800efd:	85 f6                	test   %esi,%esi
  800eff:	75 05                	jne    800f06 <vprintfmt+0x1a6>
				p = "(null)";
  800f01:	be f1 3a 80 00       	mov    $0x803af1,%esi
			if (width > 0 && padc != '-')
  800f06:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f0a:	7e 6d                	jle    800f79 <vprintfmt+0x219>
  800f0c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f10:	74 67                	je     800f79 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f15:	83 ec 08             	sub    $0x8,%esp
  800f18:	50                   	push   %eax
  800f19:	56                   	push   %esi
  800f1a:	e8 26 05 00 00       	call   801445 <strnlen>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f25:	eb 16                	jmp    800f3d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f27:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f2b:	83 ec 08             	sub    $0x8,%esp
  800f2e:	ff 75 0c             	pushl  0xc(%ebp)
  800f31:	50                   	push   %eax
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
  800f35:	ff d0                	call   *%eax
  800f37:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f3a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f3d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f41:	7f e4                	jg     800f27 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f43:	eb 34                	jmp    800f79 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f45:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f49:	74 1c                	je     800f67 <vprintfmt+0x207>
  800f4b:	83 fb 1f             	cmp    $0x1f,%ebx
  800f4e:	7e 05                	jle    800f55 <vprintfmt+0x1f5>
  800f50:	83 fb 7e             	cmp    $0x7e,%ebx
  800f53:	7e 12                	jle    800f67 <vprintfmt+0x207>
					putch('?', putdat);
  800f55:	83 ec 08             	sub    $0x8,%esp
  800f58:	ff 75 0c             	pushl  0xc(%ebp)
  800f5b:	6a 3f                	push   $0x3f
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	ff d0                	call   *%eax
  800f62:	83 c4 10             	add    $0x10,%esp
  800f65:	eb 0f                	jmp    800f76 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f67:	83 ec 08             	sub    $0x8,%esp
  800f6a:	ff 75 0c             	pushl  0xc(%ebp)
  800f6d:	53                   	push   %ebx
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	ff d0                	call   *%eax
  800f73:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f76:	ff 4d e4             	decl   -0x1c(%ebp)
  800f79:	89 f0                	mov    %esi,%eax
  800f7b:	8d 70 01             	lea    0x1(%eax),%esi
  800f7e:	8a 00                	mov    (%eax),%al
  800f80:	0f be d8             	movsbl %al,%ebx
  800f83:	85 db                	test   %ebx,%ebx
  800f85:	74 24                	je     800fab <vprintfmt+0x24b>
  800f87:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f8b:	78 b8                	js     800f45 <vprintfmt+0x1e5>
  800f8d:	ff 4d e0             	decl   -0x20(%ebp)
  800f90:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f94:	79 af                	jns    800f45 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f96:	eb 13                	jmp    800fab <vprintfmt+0x24b>
				putch(' ', putdat);
  800f98:	83 ec 08             	sub    $0x8,%esp
  800f9b:	ff 75 0c             	pushl  0xc(%ebp)
  800f9e:	6a 20                	push   $0x20
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	ff d0                	call   *%eax
  800fa5:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fa8:	ff 4d e4             	decl   -0x1c(%ebp)
  800fab:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800faf:	7f e7                	jg     800f98 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fb1:	e9 78 01 00 00       	jmp    80112e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fb6:	83 ec 08             	sub    $0x8,%esp
  800fb9:	ff 75 e8             	pushl  -0x18(%ebp)
  800fbc:	8d 45 14             	lea    0x14(%ebp),%eax
  800fbf:	50                   	push   %eax
  800fc0:	e8 3c fd ff ff       	call   800d01 <getint>
  800fc5:	83 c4 10             	add    $0x10,%esp
  800fc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fcb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd4:	85 d2                	test   %edx,%edx
  800fd6:	79 23                	jns    800ffb <vprintfmt+0x29b>
				putch('-', putdat);
  800fd8:	83 ec 08             	sub    $0x8,%esp
  800fdb:	ff 75 0c             	pushl  0xc(%ebp)
  800fde:	6a 2d                	push   $0x2d
  800fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe3:	ff d0                	call   *%eax
  800fe5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fe8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800feb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fee:	f7 d8                	neg    %eax
  800ff0:	83 d2 00             	adc    $0x0,%edx
  800ff3:	f7 da                	neg    %edx
  800ff5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ffb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801002:	e9 bc 00 00 00       	jmp    8010c3 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801007:	83 ec 08             	sub    $0x8,%esp
  80100a:	ff 75 e8             	pushl  -0x18(%ebp)
  80100d:	8d 45 14             	lea    0x14(%ebp),%eax
  801010:	50                   	push   %eax
  801011:	e8 84 fc ff ff       	call   800c9a <getuint>
  801016:	83 c4 10             	add    $0x10,%esp
  801019:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80101c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80101f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801026:	e9 98 00 00 00       	jmp    8010c3 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80102b:	83 ec 08             	sub    $0x8,%esp
  80102e:	ff 75 0c             	pushl  0xc(%ebp)
  801031:	6a 58                	push   $0x58
  801033:	8b 45 08             	mov    0x8(%ebp),%eax
  801036:	ff d0                	call   *%eax
  801038:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103b:	83 ec 08             	sub    $0x8,%esp
  80103e:	ff 75 0c             	pushl  0xc(%ebp)
  801041:	6a 58                	push   $0x58
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	ff d0                	call   *%eax
  801048:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80104b:	83 ec 08             	sub    $0x8,%esp
  80104e:	ff 75 0c             	pushl  0xc(%ebp)
  801051:	6a 58                	push   $0x58
  801053:	8b 45 08             	mov    0x8(%ebp),%eax
  801056:	ff d0                	call   *%eax
  801058:	83 c4 10             	add    $0x10,%esp
			break;
  80105b:	e9 ce 00 00 00       	jmp    80112e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801060:	83 ec 08             	sub    $0x8,%esp
  801063:	ff 75 0c             	pushl  0xc(%ebp)
  801066:	6a 30                	push   $0x30
  801068:	8b 45 08             	mov    0x8(%ebp),%eax
  80106b:	ff d0                	call   *%eax
  80106d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801070:	83 ec 08             	sub    $0x8,%esp
  801073:	ff 75 0c             	pushl  0xc(%ebp)
  801076:	6a 78                	push   $0x78
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	ff d0                	call   *%eax
  80107d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801080:	8b 45 14             	mov    0x14(%ebp),%eax
  801083:	83 c0 04             	add    $0x4,%eax
  801086:	89 45 14             	mov    %eax,0x14(%ebp)
  801089:	8b 45 14             	mov    0x14(%ebp),%eax
  80108c:	83 e8 04             	sub    $0x4,%eax
  80108f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801091:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801094:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80109b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010a2:	eb 1f                	jmp    8010c3 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010a4:	83 ec 08             	sub    $0x8,%esp
  8010a7:	ff 75 e8             	pushl  -0x18(%ebp)
  8010aa:	8d 45 14             	lea    0x14(%ebp),%eax
  8010ad:	50                   	push   %eax
  8010ae:	e8 e7 fb ff ff       	call   800c9a <getuint>
  8010b3:	83 c4 10             	add    $0x10,%esp
  8010b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010bc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010c3:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010ca:	83 ec 04             	sub    $0x4,%esp
  8010cd:	52                   	push   %edx
  8010ce:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010d1:	50                   	push   %eax
  8010d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8010d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8010d8:	ff 75 0c             	pushl  0xc(%ebp)
  8010db:	ff 75 08             	pushl  0x8(%ebp)
  8010de:	e8 00 fb ff ff       	call   800be3 <printnum>
  8010e3:	83 c4 20             	add    $0x20,%esp
			break;
  8010e6:	eb 46                	jmp    80112e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010e8:	83 ec 08             	sub    $0x8,%esp
  8010eb:	ff 75 0c             	pushl  0xc(%ebp)
  8010ee:	53                   	push   %ebx
  8010ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f2:	ff d0                	call   *%eax
  8010f4:	83 c4 10             	add    $0x10,%esp
			break;
  8010f7:	eb 35                	jmp    80112e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010f9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801100:	eb 2c                	jmp    80112e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801102:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801109:	eb 23                	jmp    80112e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80110b:	83 ec 08             	sub    $0x8,%esp
  80110e:	ff 75 0c             	pushl  0xc(%ebp)
  801111:	6a 25                	push   $0x25
  801113:	8b 45 08             	mov    0x8(%ebp),%eax
  801116:	ff d0                	call   *%eax
  801118:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80111b:	ff 4d 10             	decl   0x10(%ebp)
  80111e:	eb 03                	jmp    801123 <vprintfmt+0x3c3>
  801120:	ff 4d 10             	decl   0x10(%ebp)
  801123:	8b 45 10             	mov    0x10(%ebp),%eax
  801126:	48                   	dec    %eax
  801127:	8a 00                	mov    (%eax),%al
  801129:	3c 25                	cmp    $0x25,%al
  80112b:	75 f3                	jne    801120 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80112d:	90                   	nop
		}
	}
  80112e:	e9 35 fc ff ff       	jmp    800d68 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801133:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801134:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801137:	5b                   	pop    %ebx
  801138:	5e                   	pop    %esi
  801139:	5d                   	pop    %ebp
  80113a:	c3                   	ret    

0080113b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80113b:	55                   	push   %ebp
  80113c:	89 e5                	mov    %esp,%ebp
  80113e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801141:	8d 45 10             	lea    0x10(%ebp),%eax
  801144:	83 c0 04             	add    $0x4,%eax
  801147:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80114a:	8b 45 10             	mov    0x10(%ebp),%eax
  80114d:	ff 75 f4             	pushl  -0xc(%ebp)
  801150:	50                   	push   %eax
  801151:	ff 75 0c             	pushl  0xc(%ebp)
  801154:	ff 75 08             	pushl  0x8(%ebp)
  801157:	e8 04 fc ff ff       	call   800d60 <vprintfmt>
  80115c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80115f:	90                   	nop
  801160:	c9                   	leave  
  801161:	c3                   	ret    

00801162 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801162:	55                   	push   %ebp
  801163:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801165:	8b 45 0c             	mov    0xc(%ebp),%eax
  801168:	8b 40 08             	mov    0x8(%eax),%eax
  80116b:	8d 50 01             	lea    0x1(%eax),%edx
  80116e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801171:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801174:	8b 45 0c             	mov    0xc(%ebp),%eax
  801177:	8b 10                	mov    (%eax),%edx
  801179:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117c:	8b 40 04             	mov    0x4(%eax),%eax
  80117f:	39 c2                	cmp    %eax,%edx
  801181:	73 12                	jae    801195 <sprintputch+0x33>
		*b->buf++ = ch;
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	8b 00                	mov    (%eax),%eax
  801188:	8d 48 01             	lea    0x1(%eax),%ecx
  80118b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80118e:	89 0a                	mov    %ecx,(%edx)
  801190:	8b 55 08             	mov    0x8(%ebp),%edx
  801193:	88 10                	mov    %dl,(%eax)
}
  801195:	90                   	nop
  801196:	5d                   	pop    %ebp
  801197:	c3                   	ret    

00801198 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801198:	55                   	push   %ebp
  801199:	89 e5                	mov    %esp,%ebp
  80119b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	01 d0                	add    %edx,%eax
  8011af:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011b9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011bd:	74 06                	je     8011c5 <vsnprintf+0x2d>
  8011bf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011c3:	7f 07                	jg     8011cc <vsnprintf+0x34>
		return -E_INVAL;
  8011c5:	b8 03 00 00 00       	mov    $0x3,%eax
  8011ca:	eb 20                	jmp    8011ec <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011cc:	ff 75 14             	pushl  0x14(%ebp)
  8011cf:	ff 75 10             	pushl  0x10(%ebp)
  8011d2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011d5:	50                   	push   %eax
  8011d6:	68 62 11 80 00       	push   $0x801162
  8011db:	e8 80 fb ff ff       	call   800d60 <vprintfmt>
  8011e0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011ec:	c9                   	leave  
  8011ed:	c3                   	ret    

008011ee <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011ee:	55                   	push   %ebp
  8011ef:	89 e5                	mov    %esp,%ebp
  8011f1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011f4:	8d 45 10             	lea    0x10(%ebp),%eax
  8011f7:	83 c0 04             	add    $0x4,%eax
  8011fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801200:	ff 75 f4             	pushl  -0xc(%ebp)
  801203:	50                   	push   %eax
  801204:	ff 75 0c             	pushl  0xc(%ebp)
  801207:	ff 75 08             	pushl  0x8(%ebp)
  80120a:	e8 89 ff ff ff       	call   801198 <vsnprintf>
  80120f:	83 c4 10             	add    $0x10,%esp
  801212:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801215:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801218:	c9                   	leave  
  801219:	c3                   	ret    

0080121a <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  80121a:	55                   	push   %ebp
  80121b:	89 e5                	mov    %esp,%ebp
  80121d:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801220:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801224:	74 13                	je     801239 <readline+0x1f>
		cprintf("%s", prompt);
  801226:	83 ec 08             	sub    $0x8,%esp
  801229:	ff 75 08             	pushl  0x8(%ebp)
  80122c:	68 68 3c 80 00       	push   $0x803c68
  801231:	e8 0b f9 ff ff       	call   800b41 <cprintf>
  801236:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801239:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801240:	83 ec 0c             	sub    $0xc,%esp
  801243:	6a 00                	push   $0x0
  801245:	e8 be f3 ff ff       	call   800608 <iscons>
  80124a:	83 c4 10             	add    $0x10,%esp
  80124d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801250:	e8 9a f3 ff ff       	call   8005ef <getchar>
  801255:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801258:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80125c:	79 22                	jns    801280 <readline+0x66>
			if (c != -E_EOF)
  80125e:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801262:	0f 84 ad 00 00 00    	je     801315 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801268:	83 ec 08             	sub    $0x8,%esp
  80126b:	ff 75 ec             	pushl  -0x14(%ebp)
  80126e:	68 6b 3c 80 00       	push   $0x803c6b
  801273:	e8 c9 f8 ff ff       	call   800b41 <cprintf>
  801278:	83 c4 10             	add    $0x10,%esp
			break;
  80127b:	e9 95 00 00 00       	jmp    801315 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  801280:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801284:	7e 34                	jle    8012ba <readline+0xa0>
  801286:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80128d:	7f 2b                	jg     8012ba <readline+0xa0>
			if (echoing)
  80128f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801293:	74 0e                	je     8012a3 <readline+0x89>
				cputchar(c);
  801295:	83 ec 0c             	sub    $0xc,%esp
  801298:	ff 75 ec             	pushl  -0x14(%ebp)
  80129b:	e8 30 f3 ff ff       	call   8005d0 <cputchar>
  8012a0:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a6:	8d 50 01             	lea    0x1(%eax),%edx
  8012a9:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012ac:	89 c2                	mov    %eax,%edx
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	01 d0                	add    %edx,%eax
  8012b3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012b6:	88 10                	mov    %dl,(%eax)
  8012b8:	eb 56                	jmp    801310 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012ba:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012be:	75 1f                	jne    8012df <readline+0xc5>
  8012c0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012c4:	7e 19                	jle    8012df <readline+0xc5>
			if (echoing)
  8012c6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012ca:	74 0e                	je     8012da <readline+0xc0>
				cputchar(c);
  8012cc:	83 ec 0c             	sub    $0xc,%esp
  8012cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8012d2:	e8 f9 f2 ff ff       	call   8005d0 <cputchar>
  8012d7:	83 c4 10             	add    $0x10,%esp

			i--;
  8012da:	ff 4d f4             	decl   -0xc(%ebp)
  8012dd:	eb 31                	jmp    801310 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012df:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012e3:	74 0a                	je     8012ef <readline+0xd5>
  8012e5:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012e9:	0f 85 61 ff ff ff    	jne    801250 <readline+0x36>
			if (echoing)
  8012ef:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012f3:	74 0e                	je     801303 <readline+0xe9>
				cputchar(c);
  8012f5:	83 ec 0c             	sub    $0xc,%esp
  8012f8:	ff 75 ec             	pushl  -0x14(%ebp)
  8012fb:	e8 d0 f2 ff ff       	call   8005d0 <cputchar>
  801300:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801303:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801306:	8b 45 0c             	mov    0xc(%ebp),%eax
  801309:	01 d0                	add    %edx,%eax
  80130b:	c6 00 00             	movb   $0x0,(%eax)
			break;
  80130e:	eb 06                	jmp    801316 <readline+0xfc>
		}
	}
  801310:	e9 3b ff ff ff       	jmp    801250 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801315:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801316:	90                   	nop
  801317:	c9                   	leave  
  801318:	c3                   	ret    

00801319 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801319:	55                   	push   %ebp
  80131a:	89 e5                	mov    %esp,%ebp
  80131c:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80131f:	e8 52 11 00 00       	call   802476 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801324:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801328:	74 13                	je     80133d <atomic_readline+0x24>
			cprintf("%s", prompt);
  80132a:	83 ec 08             	sub    $0x8,%esp
  80132d:	ff 75 08             	pushl  0x8(%ebp)
  801330:	68 68 3c 80 00       	push   $0x803c68
  801335:	e8 07 f8 ff ff       	call   800b41 <cprintf>
  80133a:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80133d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801344:	83 ec 0c             	sub    $0xc,%esp
  801347:	6a 00                	push   $0x0
  801349:	e8 ba f2 ff ff       	call   800608 <iscons>
  80134e:	83 c4 10             	add    $0x10,%esp
  801351:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801354:	e8 96 f2 ff ff       	call   8005ef <getchar>
  801359:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80135c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801360:	79 22                	jns    801384 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801362:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801366:	0f 84 ad 00 00 00    	je     801419 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80136c:	83 ec 08             	sub    $0x8,%esp
  80136f:	ff 75 ec             	pushl  -0x14(%ebp)
  801372:	68 6b 3c 80 00       	push   $0x803c6b
  801377:	e8 c5 f7 ff ff       	call   800b41 <cprintf>
  80137c:	83 c4 10             	add    $0x10,%esp
				break;
  80137f:	e9 95 00 00 00       	jmp    801419 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801384:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801388:	7e 34                	jle    8013be <atomic_readline+0xa5>
  80138a:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801391:	7f 2b                	jg     8013be <atomic_readline+0xa5>
				if (echoing)
  801393:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801397:	74 0e                	je     8013a7 <atomic_readline+0x8e>
					cputchar(c);
  801399:	83 ec 0c             	sub    $0xc,%esp
  80139c:	ff 75 ec             	pushl  -0x14(%ebp)
  80139f:	e8 2c f2 ff ff       	call   8005d0 <cputchar>
  8013a4:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013aa:	8d 50 01             	lea    0x1(%eax),%edx
  8013ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013b0:	89 c2                	mov    %eax,%edx
  8013b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b5:	01 d0                	add    %edx,%eax
  8013b7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013ba:	88 10                	mov    %dl,(%eax)
  8013bc:	eb 56                	jmp    801414 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013be:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013c2:	75 1f                	jne    8013e3 <atomic_readline+0xca>
  8013c4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013c8:	7e 19                	jle    8013e3 <atomic_readline+0xca>
				if (echoing)
  8013ca:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013ce:	74 0e                	je     8013de <atomic_readline+0xc5>
					cputchar(c);
  8013d0:	83 ec 0c             	sub    $0xc,%esp
  8013d3:	ff 75 ec             	pushl  -0x14(%ebp)
  8013d6:	e8 f5 f1 ff ff       	call   8005d0 <cputchar>
  8013db:	83 c4 10             	add    $0x10,%esp
				i--;
  8013de:	ff 4d f4             	decl   -0xc(%ebp)
  8013e1:	eb 31                	jmp    801414 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013e3:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013e7:	74 0a                	je     8013f3 <atomic_readline+0xda>
  8013e9:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013ed:	0f 85 61 ff ff ff    	jne    801354 <atomic_readline+0x3b>
				if (echoing)
  8013f3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013f7:	74 0e                	je     801407 <atomic_readline+0xee>
					cputchar(c);
  8013f9:	83 ec 0c             	sub    $0xc,%esp
  8013fc:	ff 75 ec             	pushl  -0x14(%ebp)
  8013ff:	e8 cc f1 ff ff       	call   8005d0 <cputchar>
  801404:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801407:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80140a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140d:	01 d0                	add    %edx,%eax
  80140f:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801412:	eb 06                	jmp    80141a <atomic_readline+0x101>
			}
		}
  801414:	e9 3b ff ff ff       	jmp    801354 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801419:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  80141a:	e8 71 10 00 00       	call   802490 <sys_unlock_cons>
}
  80141f:	90                   	nop
  801420:	c9                   	leave  
  801421:	c3                   	ret    

00801422 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801422:	55                   	push   %ebp
  801423:	89 e5                	mov    %esp,%ebp
  801425:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801428:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80142f:	eb 06                	jmp    801437 <strlen+0x15>
		n++;
  801431:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801434:	ff 45 08             	incl   0x8(%ebp)
  801437:	8b 45 08             	mov    0x8(%ebp),%eax
  80143a:	8a 00                	mov    (%eax),%al
  80143c:	84 c0                	test   %al,%al
  80143e:	75 f1                	jne    801431 <strlen+0xf>
		n++;
	return n;
  801440:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801443:	c9                   	leave  
  801444:	c3                   	ret    

00801445 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801445:	55                   	push   %ebp
  801446:	89 e5                	mov    %esp,%ebp
  801448:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80144b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801452:	eb 09                	jmp    80145d <strnlen+0x18>
		n++;
  801454:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801457:	ff 45 08             	incl   0x8(%ebp)
  80145a:	ff 4d 0c             	decl   0xc(%ebp)
  80145d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801461:	74 09                	je     80146c <strnlen+0x27>
  801463:	8b 45 08             	mov    0x8(%ebp),%eax
  801466:	8a 00                	mov    (%eax),%al
  801468:	84 c0                	test   %al,%al
  80146a:	75 e8                	jne    801454 <strnlen+0xf>
		n++;
	return n;
  80146c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80146f:	c9                   	leave  
  801470:	c3                   	ret    

00801471 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801471:	55                   	push   %ebp
  801472:	89 e5                	mov    %esp,%ebp
  801474:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801477:	8b 45 08             	mov    0x8(%ebp),%eax
  80147a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80147d:	90                   	nop
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8d 50 01             	lea    0x1(%eax),%edx
  801484:	89 55 08             	mov    %edx,0x8(%ebp)
  801487:	8b 55 0c             	mov    0xc(%ebp),%edx
  80148a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80148d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801490:	8a 12                	mov    (%edx),%dl
  801492:	88 10                	mov    %dl,(%eax)
  801494:	8a 00                	mov    (%eax),%al
  801496:	84 c0                	test   %al,%al
  801498:	75 e4                	jne    80147e <strcpy+0xd>
		/* do nothing */;
	return ret;
  80149a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80149d:	c9                   	leave  
  80149e:	c3                   	ret    

0080149f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80149f:	55                   	push   %ebp
  8014a0:	89 e5                	mov    %esp,%ebp
  8014a2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014b2:	eb 1f                	jmp    8014d3 <strncpy+0x34>
		*dst++ = *src;
  8014b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b7:	8d 50 01             	lea    0x1(%eax),%edx
  8014ba:	89 55 08             	mov    %edx,0x8(%ebp)
  8014bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014c0:	8a 12                	mov    (%edx),%dl
  8014c2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	84 c0                	test   %al,%al
  8014cb:	74 03                	je     8014d0 <strncpy+0x31>
			src++;
  8014cd:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014d0:	ff 45 fc             	incl   -0x4(%ebp)
  8014d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014d6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014d9:	72 d9                	jb     8014b4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014db:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014de:	c9                   	leave  
  8014df:	c3                   	ret    

008014e0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014e0:	55                   	push   %ebp
  8014e1:	89 e5                	mov    %esp,%ebp
  8014e3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014ec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014f0:	74 30                	je     801522 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014f2:	eb 16                	jmp    80150a <strlcpy+0x2a>
			*dst++ = *src++;
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	8d 50 01             	lea    0x1(%eax),%edx
  8014fa:	89 55 08             	mov    %edx,0x8(%ebp)
  8014fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801500:	8d 4a 01             	lea    0x1(%edx),%ecx
  801503:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801506:	8a 12                	mov    (%edx),%dl
  801508:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80150a:	ff 4d 10             	decl   0x10(%ebp)
  80150d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801511:	74 09                	je     80151c <strlcpy+0x3c>
  801513:	8b 45 0c             	mov    0xc(%ebp),%eax
  801516:	8a 00                	mov    (%eax),%al
  801518:	84 c0                	test   %al,%al
  80151a:	75 d8                	jne    8014f4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80151c:	8b 45 08             	mov    0x8(%ebp),%eax
  80151f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801522:	8b 55 08             	mov    0x8(%ebp),%edx
  801525:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801528:	29 c2                	sub    %eax,%edx
  80152a:	89 d0                	mov    %edx,%eax
}
  80152c:	c9                   	leave  
  80152d:	c3                   	ret    

0080152e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80152e:	55                   	push   %ebp
  80152f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801531:	eb 06                	jmp    801539 <strcmp+0xb>
		p++, q++;
  801533:	ff 45 08             	incl   0x8(%ebp)
  801536:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	8a 00                	mov    (%eax),%al
  80153e:	84 c0                	test   %al,%al
  801540:	74 0e                	je     801550 <strcmp+0x22>
  801542:	8b 45 08             	mov    0x8(%ebp),%eax
  801545:	8a 10                	mov    (%eax),%dl
  801547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	38 c2                	cmp    %al,%dl
  80154e:	74 e3                	je     801533 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	8a 00                	mov    (%eax),%al
  801555:	0f b6 d0             	movzbl %al,%edx
  801558:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155b:	8a 00                	mov    (%eax),%al
  80155d:	0f b6 c0             	movzbl %al,%eax
  801560:	29 c2                	sub    %eax,%edx
  801562:	89 d0                	mov    %edx,%eax
}
  801564:	5d                   	pop    %ebp
  801565:	c3                   	ret    

00801566 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801566:	55                   	push   %ebp
  801567:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801569:	eb 09                	jmp    801574 <strncmp+0xe>
		n--, p++, q++;
  80156b:	ff 4d 10             	decl   0x10(%ebp)
  80156e:	ff 45 08             	incl   0x8(%ebp)
  801571:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801574:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801578:	74 17                	je     801591 <strncmp+0x2b>
  80157a:	8b 45 08             	mov    0x8(%ebp),%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	84 c0                	test   %al,%al
  801581:	74 0e                	je     801591 <strncmp+0x2b>
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	8a 10                	mov    (%eax),%dl
  801588:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	38 c2                	cmp    %al,%dl
  80158f:	74 da                	je     80156b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801591:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801595:	75 07                	jne    80159e <strncmp+0x38>
		return 0;
  801597:	b8 00 00 00 00       	mov    $0x0,%eax
  80159c:	eb 14                	jmp    8015b2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80159e:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a1:	8a 00                	mov    (%eax),%al
  8015a3:	0f b6 d0             	movzbl %al,%edx
  8015a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a9:	8a 00                	mov    (%eax),%al
  8015ab:	0f b6 c0             	movzbl %al,%eax
  8015ae:	29 c2                	sub    %eax,%edx
  8015b0:	89 d0                	mov    %edx,%eax
}
  8015b2:	5d                   	pop    %ebp
  8015b3:	c3                   	ret    

008015b4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015b4:	55                   	push   %ebp
  8015b5:	89 e5                	mov    %esp,%ebp
  8015b7:	83 ec 04             	sub    $0x4,%esp
  8015ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015c0:	eb 12                	jmp    8015d4 <strchr+0x20>
		if (*s == c)
  8015c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c5:	8a 00                	mov    (%eax),%al
  8015c7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015ca:	75 05                	jne    8015d1 <strchr+0x1d>
			return (char *) s;
  8015cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cf:	eb 11                	jmp    8015e2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015d1:	ff 45 08             	incl   0x8(%ebp)
  8015d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d7:	8a 00                	mov    (%eax),%al
  8015d9:	84 c0                	test   %al,%al
  8015db:	75 e5                	jne    8015c2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015dd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015e2:	c9                   	leave  
  8015e3:	c3                   	ret    

008015e4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015e4:	55                   	push   %ebp
  8015e5:	89 e5                	mov    %esp,%ebp
  8015e7:	83 ec 04             	sub    $0x4,%esp
  8015ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ed:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015f0:	eb 0d                	jmp    8015ff <strfind+0x1b>
		if (*s == c)
  8015f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f5:	8a 00                	mov    (%eax),%al
  8015f7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015fa:	74 0e                	je     80160a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8015fc:	ff 45 08             	incl   0x8(%ebp)
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	84 c0                	test   %al,%al
  801606:	75 ea                	jne    8015f2 <strfind+0xe>
  801608:	eb 01                	jmp    80160b <strfind+0x27>
		if (*s == c)
			break;
  80160a:	90                   	nop
	return (char *) s;
  80160b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80160e:	c9                   	leave  
  80160f:	c3                   	ret    

00801610 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
  801613:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801616:	8b 45 08             	mov    0x8(%ebp),%eax
  801619:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80161c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801620:	76 63                	jbe    801685 <memset+0x75>
		uint64 data_block = c;
  801622:	8b 45 0c             	mov    0xc(%ebp),%eax
  801625:	99                   	cltd   
  801626:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801629:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80162c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80162f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801632:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801636:	c1 e0 08             	shl    $0x8,%eax
  801639:	09 45 f0             	or     %eax,-0x10(%ebp)
  80163c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80163f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801642:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801645:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801649:	c1 e0 10             	shl    $0x10,%eax
  80164c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80164f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801652:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801655:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801658:	89 c2                	mov    %eax,%edx
  80165a:	b8 00 00 00 00       	mov    $0x0,%eax
  80165f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801662:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801665:	eb 18                	jmp    80167f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801667:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80166a:	8d 41 08             	lea    0x8(%ecx),%eax
  80166d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801670:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801673:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801676:	89 01                	mov    %eax,(%ecx)
  801678:	89 51 04             	mov    %edx,0x4(%ecx)
  80167b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80167f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801683:	77 e2                	ja     801667 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801685:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801689:	74 23                	je     8016ae <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80168b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80168e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801691:	eb 0e                	jmp    8016a1 <memset+0x91>
			*p8++ = (uint8)c;
  801693:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801696:	8d 50 01             	lea    0x1(%eax),%edx
  801699:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80169c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80169f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016aa:	85 c0                	test   %eax,%eax
  8016ac:	75 e5                	jne    801693 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016b1:	c9                   	leave  
  8016b2:	c3                   	ret    

008016b3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016b3:	55                   	push   %ebp
  8016b4:	89 e5                	mov    %esp,%ebp
  8016b6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016c5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016c9:	76 24                	jbe    8016ef <memcpy+0x3c>
		while(n >= 8){
  8016cb:	eb 1c                	jmp    8016e9 <memcpy+0x36>
			*d64 = *s64;
  8016cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d0:	8b 50 04             	mov    0x4(%eax),%edx
  8016d3:	8b 00                	mov    (%eax),%eax
  8016d5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016d8:	89 01                	mov    %eax,(%ecx)
  8016da:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016dd:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016e1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016e5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016e9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016ed:	77 de                	ja     8016cd <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016ef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016f3:	74 31                	je     801726 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8016f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8016fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801701:	eb 16                	jmp    801719 <memcpy+0x66>
			*d8++ = *s8++;
  801703:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801706:	8d 50 01             	lea    0x1(%eax),%edx
  801709:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80170c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80170f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801712:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801715:	8a 12                	mov    (%edx),%dl
  801717:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801719:	8b 45 10             	mov    0x10(%ebp),%eax
  80171c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80171f:	89 55 10             	mov    %edx,0x10(%ebp)
  801722:	85 c0                	test   %eax,%eax
  801724:	75 dd                	jne    801703 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801726:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801731:	8b 45 0c             	mov    0xc(%ebp),%eax
  801734:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80173d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801740:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801743:	73 50                	jae    801795 <memmove+0x6a>
  801745:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801748:	8b 45 10             	mov    0x10(%ebp),%eax
  80174b:	01 d0                	add    %edx,%eax
  80174d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801750:	76 43                	jbe    801795 <memmove+0x6a>
		s += n;
  801752:	8b 45 10             	mov    0x10(%ebp),%eax
  801755:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801758:	8b 45 10             	mov    0x10(%ebp),%eax
  80175b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80175e:	eb 10                	jmp    801770 <memmove+0x45>
			*--d = *--s;
  801760:	ff 4d f8             	decl   -0x8(%ebp)
  801763:	ff 4d fc             	decl   -0x4(%ebp)
  801766:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801769:	8a 10                	mov    (%eax),%dl
  80176b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80176e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801770:	8b 45 10             	mov    0x10(%ebp),%eax
  801773:	8d 50 ff             	lea    -0x1(%eax),%edx
  801776:	89 55 10             	mov    %edx,0x10(%ebp)
  801779:	85 c0                	test   %eax,%eax
  80177b:	75 e3                	jne    801760 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80177d:	eb 23                	jmp    8017a2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80177f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801782:	8d 50 01             	lea    0x1(%eax),%edx
  801785:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801788:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80178b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80178e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801791:	8a 12                	mov    (%edx),%dl
  801793:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801795:	8b 45 10             	mov    0x10(%ebp),%eax
  801798:	8d 50 ff             	lea    -0x1(%eax),%edx
  80179b:	89 55 10             	mov    %edx,0x10(%ebp)
  80179e:	85 c0                	test   %eax,%eax
  8017a0:	75 dd                	jne    80177f <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017a2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017a5:	c9                   	leave  
  8017a6:	c3                   	ret    

008017a7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017a7:	55                   	push   %ebp
  8017a8:	89 e5                	mov    %esp,%ebp
  8017aa:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017b9:	eb 2a                	jmp    8017e5 <memcmp+0x3e>
		if (*s1 != *s2)
  8017bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017be:	8a 10                	mov    (%eax),%dl
  8017c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c3:	8a 00                	mov    (%eax),%al
  8017c5:	38 c2                	cmp    %al,%dl
  8017c7:	74 16                	je     8017df <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017cc:	8a 00                	mov    (%eax),%al
  8017ce:	0f b6 d0             	movzbl %al,%edx
  8017d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017d4:	8a 00                	mov    (%eax),%al
  8017d6:	0f b6 c0             	movzbl %al,%eax
  8017d9:	29 c2                	sub    %eax,%edx
  8017db:	89 d0                	mov    %edx,%eax
  8017dd:	eb 18                	jmp    8017f7 <memcmp+0x50>
		s1++, s2++;
  8017df:	ff 45 fc             	incl   -0x4(%ebp)
  8017e2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8017e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ee:	85 c0                	test   %eax,%eax
  8017f0:	75 c9                	jne    8017bb <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017f2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
  8017fc:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8017ff:	8b 55 08             	mov    0x8(%ebp),%edx
  801802:	8b 45 10             	mov    0x10(%ebp),%eax
  801805:	01 d0                	add    %edx,%eax
  801807:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80180a:	eb 15                	jmp    801821 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	0f b6 d0             	movzbl %al,%edx
  801814:	8b 45 0c             	mov    0xc(%ebp),%eax
  801817:	0f b6 c0             	movzbl %al,%eax
  80181a:	39 c2                	cmp    %eax,%edx
  80181c:	74 0d                	je     80182b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80181e:	ff 45 08             	incl   0x8(%ebp)
  801821:	8b 45 08             	mov    0x8(%ebp),%eax
  801824:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801827:	72 e3                	jb     80180c <memfind+0x13>
  801829:	eb 01                	jmp    80182c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80182b:	90                   	nop
	return (void *) s;
  80182c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80182f:	c9                   	leave  
  801830:	c3                   	ret    

00801831 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801831:	55                   	push   %ebp
  801832:	89 e5                	mov    %esp,%ebp
  801834:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801837:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80183e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801845:	eb 03                	jmp    80184a <strtol+0x19>
		s++;
  801847:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80184a:	8b 45 08             	mov    0x8(%ebp),%eax
  80184d:	8a 00                	mov    (%eax),%al
  80184f:	3c 20                	cmp    $0x20,%al
  801851:	74 f4                	je     801847 <strtol+0x16>
  801853:	8b 45 08             	mov    0x8(%ebp),%eax
  801856:	8a 00                	mov    (%eax),%al
  801858:	3c 09                	cmp    $0x9,%al
  80185a:	74 eb                	je     801847 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80185c:	8b 45 08             	mov    0x8(%ebp),%eax
  80185f:	8a 00                	mov    (%eax),%al
  801861:	3c 2b                	cmp    $0x2b,%al
  801863:	75 05                	jne    80186a <strtol+0x39>
		s++;
  801865:	ff 45 08             	incl   0x8(%ebp)
  801868:	eb 13                	jmp    80187d <strtol+0x4c>
	else if (*s == '-')
  80186a:	8b 45 08             	mov    0x8(%ebp),%eax
  80186d:	8a 00                	mov    (%eax),%al
  80186f:	3c 2d                	cmp    $0x2d,%al
  801871:	75 0a                	jne    80187d <strtol+0x4c>
		s++, neg = 1;
  801873:	ff 45 08             	incl   0x8(%ebp)
  801876:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80187d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801881:	74 06                	je     801889 <strtol+0x58>
  801883:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801887:	75 20                	jne    8018a9 <strtol+0x78>
  801889:	8b 45 08             	mov    0x8(%ebp),%eax
  80188c:	8a 00                	mov    (%eax),%al
  80188e:	3c 30                	cmp    $0x30,%al
  801890:	75 17                	jne    8018a9 <strtol+0x78>
  801892:	8b 45 08             	mov    0x8(%ebp),%eax
  801895:	40                   	inc    %eax
  801896:	8a 00                	mov    (%eax),%al
  801898:	3c 78                	cmp    $0x78,%al
  80189a:	75 0d                	jne    8018a9 <strtol+0x78>
		s += 2, base = 16;
  80189c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018a0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018a7:	eb 28                	jmp    8018d1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018a9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018ad:	75 15                	jne    8018c4 <strtol+0x93>
  8018af:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b2:	8a 00                	mov    (%eax),%al
  8018b4:	3c 30                	cmp    $0x30,%al
  8018b6:	75 0c                	jne    8018c4 <strtol+0x93>
		s++, base = 8;
  8018b8:	ff 45 08             	incl   0x8(%ebp)
  8018bb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018c2:	eb 0d                	jmp    8018d1 <strtol+0xa0>
	else if (base == 0)
  8018c4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c8:	75 07                	jne    8018d1 <strtol+0xa0>
		base = 10;
  8018ca:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d4:	8a 00                	mov    (%eax),%al
  8018d6:	3c 2f                	cmp    $0x2f,%al
  8018d8:	7e 19                	jle    8018f3 <strtol+0xc2>
  8018da:	8b 45 08             	mov    0x8(%ebp),%eax
  8018dd:	8a 00                	mov    (%eax),%al
  8018df:	3c 39                	cmp    $0x39,%al
  8018e1:	7f 10                	jg     8018f3 <strtol+0xc2>
			dig = *s - '0';
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e6:	8a 00                	mov    (%eax),%al
  8018e8:	0f be c0             	movsbl %al,%eax
  8018eb:	83 e8 30             	sub    $0x30,%eax
  8018ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018f1:	eb 42                	jmp    801935 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8018f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f6:	8a 00                	mov    (%eax),%al
  8018f8:	3c 60                	cmp    $0x60,%al
  8018fa:	7e 19                	jle    801915 <strtol+0xe4>
  8018fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ff:	8a 00                	mov    (%eax),%al
  801901:	3c 7a                	cmp    $0x7a,%al
  801903:	7f 10                	jg     801915 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801905:	8b 45 08             	mov    0x8(%ebp),%eax
  801908:	8a 00                	mov    (%eax),%al
  80190a:	0f be c0             	movsbl %al,%eax
  80190d:	83 e8 57             	sub    $0x57,%eax
  801910:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801913:	eb 20                	jmp    801935 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	8a 00                	mov    (%eax),%al
  80191a:	3c 40                	cmp    $0x40,%al
  80191c:	7e 39                	jle    801957 <strtol+0x126>
  80191e:	8b 45 08             	mov    0x8(%ebp),%eax
  801921:	8a 00                	mov    (%eax),%al
  801923:	3c 5a                	cmp    $0x5a,%al
  801925:	7f 30                	jg     801957 <strtol+0x126>
			dig = *s - 'A' + 10;
  801927:	8b 45 08             	mov    0x8(%ebp),%eax
  80192a:	8a 00                	mov    (%eax),%al
  80192c:	0f be c0             	movsbl %al,%eax
  80192f:	83 e8 37             	sub    $0x37,%eax
  801932:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801935:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801938:	3b 45 10             	cmp    0x10(%ebp),%eax
  80193b:	7d 19                	jge    801956 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80193d:	ff 45 08             	incl   0x8(%ebp)
  801940:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801943:	0f af 45 10          	imul   0x10(%ebp),%eax
  801947:	89 c2                	mov    %eax,%edx
  801949:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80194c:	01 d0                	add    %edx,%eax
  80194e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801951:	e9 7b ff ff ff       	jmp    8018d1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801956:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801957:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80195b:	74 08                	je     801965 <strtol+0x134>
		*endptr = (char *) s;
  80195d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801960:	8b 55 08             	mov    0x8(%ebp),%edx
  801963:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801965:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801969:	74 07                	je     801972 <strtol+0x141>
  80196b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80196e:	f7 d8                	neg    %eax
  801970:	eb 03                	jmp    801975 <strtol+0x144>
  801972:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801975:	c9                   	leave  
  801976:	c3                   	ret    

00801977 <ltostr>:

void
ltostr(long value, char *str)
{
  801977:	55                   	push   %ebp
  801978:	89 e5                	mov    %esp,%ebp
  80197a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80197d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801984:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80198b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80198f:	79 13                	jns    8019a4 <ltostr+0x2d>
	{
		neg = 1;
  801991:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801998:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80199e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019a1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019ac:	99                   	cltd   
  8019ad:	f7 f9                	idiv   %ecx
  8019af:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019b5:	8d 50 01             	lea    0x1(%eax),%edx
  8019b8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019bb:	89 c2                	mov    %eax,%edx
  8019bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c0:	01 d0                	add    %edx,%eax
  8019c2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019c5:	83 c2 30             	add    $0x30,%edx
  8019c8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019ca:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019cd:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019d2:	f7 e9                	imul   %ecx
  8019d4:	c1 fa 02             	sar    $0x2,%edx
  8019d7:	89 c8                	mov    %ecx,%eax
  8019d9:	c1 f8 1f             	sar    $0x1f,%eax
  8019dc:	29 c2                	sub    %eax,%edx
  8019de:	89 d0                	mov    %edx,%eax
  8019e0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019e3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019e7:	75 bb                	jne    8019a4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019e9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f3:	48                   	dec    %eax
  8019f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8019f7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8019fb:	74 3d                	je     801a3a <ltostr+0xc3>
		start = 1 ;
  8019fd:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a04:	eb 34                	jmp    801a3a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a06:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a09:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0c:	01 d0                	add    %edx,%eax
  801a0e:	8a 00                	mov    (%eax),%al
  801a10:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a13:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a19:	01 c2                	add    %eax,%edx
  801a1b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a21:	01 c8                	add    %ecx,%eax
  801a23:	8a 00                	mov    (%eax),%al
  801a25:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a27:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a2d:	01 c2                	add    %eax,%edx
  801a2f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a32:	88 02                	mov    %al,(%edx)
		start++ ;
  801a34:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a37:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a3d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a40:	7c c4                	jl     801a06 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a42:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a48:	01 d0                	add    %edx,%eax
  801a4a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a4d:	90                   	nop
  801a4e:	c9                   	leave  
  801a4f:	c3                   	ret    

00801a50 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a50:	55                   	push   %ebp
  801a51:	89 e5                	mov    %esp,%ebp
  801a53:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a56:	ff 75 08             	pushl  0x8(%ebp)
  801a59:	e8 c4 f9 ff ff       	call   801422 <strlen>
  801a5e:	83 c4 04             	add    $0x4,%esp
  801a61:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a64:	ff 75 0c             	pushl  0xc(%ebp)
  801a67:	e8 b6 f9 ff ff       	call   801422 <strlen>
  801a6c:	83 c4 04             	add    $0x4,%esp
  801a6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a79:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a80:	eb 17                	jmp    801a99 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a82:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a85:	8b 45 10             	mov    0x10(%ebp),%eax
  801a88:	01 c2                	add    %eax,%edx
  801a8a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a90:	01 c8                	add    %ecx,%eax
  801a92:	8a 00                	mov    (%eax),%al
  801a94:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a96:	ff 45 fc             	incl   -0x4(%ebp)
  801a99:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a9c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a9f:	7c e1                	jl     801a82 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801aa1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801aa8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801aaf:	eb 1f                	jmp    801ad0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ab1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ab4:	8d 50 01             	lea    0x1(%eax),%edx
  801ab7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801aba:	89 c2                	mov    %eax,%edx
  801abc:	8b 45 10             	mov    0x10(%ebp),%eax
  801abf:	01 c2                	add    %eax,%edx
  801ac1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ac4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ac7:	01 c8                	add    %ecx,%eax
  801ac9:	8a 00                	mov    (%eax),%al
  801acb:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801acd:	ff 45 f8             	incl   -0x8(%ebp)
  801ad0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ad3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ad6:	7c d9                	jl     801ab1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ad8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801adb:	8b 45 10             	mov    0x10(%ebp),%eax
  801ade:	01 d0                	add    %edx,%eax
  801ae0:	c6 00 00             	movb   $0x0,(%eax)
}
  801ae3:	90                   	nop
  801ae4:	c9                   	leave  
  801ae5:	c3                   	ret    

00801ae6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801ae6:	55                   	push   %ebp
  801ae7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801ae9:	8b 45 14             	mov    0x14(%ebp),%eax
  801aec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801af2:	8b 45 14             	mov    0x14(%ebp),%eax
  801af5:	8b 00                	mov    (%eax),%eax
  801af7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801afe:	8b 45 10             	mov    0x10(%ebp),%eax
  801b01:	01 d0                	add    %edx,%eax
  801b03:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b09:	eb 0c                	jmp    801b17 <strsplit+0x31>
			*string++ = 0;
  801b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0e:	8d 50 01             	lea    0x1(%eax),%edx
  801b11:	89 55 08             	mov    %edx,0x8(%ebp)
  801b14:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b17:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1a:	8a 00                	mov    (%eax),%al
  801b1c:	84 c0                	test   %al,%al
  801b1e:	74 18                	je     801b38 <strsplit+0x52>
  801b20:	8b 45 08             	mov    0x8(%ebp),%eax
  801b23:	8a 00                	mov    (%eax),%al
  801b25:	0f be c0             	movsbl %al,%eax
  801b28:	50                   	push   %eax
  801b29:	ff 75 0c             	pushl  0xc(%ebp)
  801b2c:	e8 83 fa ff ff       	call   8015b4 <strchr>
  801b31:	83 c4 08             	add    $0x8,%esp
  801b34:	85 c0                	test   %eax,%eax
  801b36:	75 d3                	jne    801b0b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b38:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3b:	8a 00                	mov    (%eax),%al
  801b3d:	84 c0                	test   %al,%al
  801b3f:	74 5a                	je     801b9b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b41:	8b 45 14             	mov    0x14(%ebp),%eax
  801b44:	8b 00                	mov    (%eax),%eax
  801b46:	83 f8 0f             	cmp    $0xf,%eax
  801b49:	75 07                	jne    801b52 <strsplit+0x6c>
		{
			return 0;
  801b4b:	b8 00 00 00 00       	mov    $0x0,%eax
  801b50:	eb 66                	jmp    801bb8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b52:	8b 45 14             	mov    0x14(%ebp),%eax
  801b55:	8b 00                	mov    (%eax),%eax
  801b57:	8d 48 01             	lea    0x1(%eax),%ecx
  801b5a:	8b 55 14             	mov    0x14(%ebp),%edx
  801b5d:	89 0a                	mov    %ecx,(%edx)
  801b5f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b66:	8b 45 10             	mov    0x10(%ebp),%eax
  801b69:	01 c2                	add    %eax,%edx
  801b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b70:	eb 03                	jmp    801b75 <strsplit+0x8f>
			string++;
  801b72:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b75:	8b 45 08             	mov    0x8(%ebp),%eax
  801b78:	8a 00                	mov    (%eax),%al
  801b7a:	84 c0                	test   %al,%al
  801b7c:	74 8b                	je     801b09 <strsplit+0x23>
  801b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b81:	8a 00                	mov    (%eax),%al
  801b83:	0f be c0             	movsbl %al,%eax
  801b86:	50                   	push   %eax
  801b87:	ff 75 0c             	pushl  0xc(%ebp)
  801b8a:	e8 25 fa ff ff       	call   8015b4 <strchr>
  801b8f:	83 c4 08             	add    $0x8,%esp
  801b92:	85 c0                	test   %eax,%eax
  801b94:	74 dc                	je     801b72 <strsplit+0x8c>
			string++;
	}
  801b96:	e9 6e ff ff ff       	jmp    801b09 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b9b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b9c:	8b 45 14             	mov    0x14(%ebp),%eax
  801b9f:	8b 00                	mov    (%eax),%eax
  801ba1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba8:	8b 45 10             	mov    0x10(%ebp),%eax
  801bab:	01 d0                	add    %edx,%eax
  801bad:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bb3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bb8:	c9                   	leave  
  801bb9:	c3                   	ret    

00801bba <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bba:	55                   	push   %ebp
  801bbb:	89 e5                	mov    %esp,%ebp
  801bbd:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bc6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bcd:	eb 4a                	jmp    801c19 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bcf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd5:	01 c2                	add    %eax,%edx
  801bd7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bdd:	01 c8                	add    %ecx,%eax
  801bdf:	8a 00                	mov    (%eax),%al
  801be1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801be3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be9:	01 d0                	add    %edx,%eax
  801beb:	8a 00                	mov    (%eax),%al
  801bed:	3c 40                	cmp    $0x40,%al
  801bef:	7e 25                	jle    801c16 <str2lower+0x5c>
  801bf1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf7:	01 d0                	add    %edx,%eax
  801bf9:	8a 00                	mov    (%eax),%al
  801bfb:	3c 5a                	cmp    $0x5a,%al
  801bfd:	7f 17                	jg     801c16 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801bff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c02:	8b 45 08             	mov    0x8(%ebp),%eax
  801c05:	01 d0                	add    %edx,%eax
  801c07:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c0a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c0d:	01 ca                	add    %ecx,%edx
  801c0f:	8a 12                	mov    (%edx),%dl
  801c11:	83 c2 20             	add    $0x20,%edx
  801c14:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c16:	ff 45 fc             	incl   -0x4(%ebp)
  801c19:	ff 75 0c             	pushl  0xc(%ebp)
  801c1c:	e8 01 f8 ff ff       	call   801422 <strlen>
  801c21:	83 c4 04             	add    $0x4,%esp
  801c24:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c27:	7f a6                	jg     801bcf <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c29:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c2c:	c9                   	leave  
  801c2d:	c3                   	ret    

00801c2e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c2e:	55                   	push   %ebp
  801c2f:	89 e5                	mov    %esp,%ebp
  801c31:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c34:	a1 10 40 80 00       	mov    0x804010,%eax
  801c39:	85 c0                	test   %eax,%eax
  801c3b:	74 2d                	je     801c6a <uheap_init+0x3c>
	{
		buddy_init();
  801c3d:	e8 38 0d 00 00       	call   80297a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c42:	e8 e2 0b 00 00       	call   802829 <sys_get_uheap_strategy>
  801c47:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801c4c:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801c53:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c56:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801c5d:	00 00 80 
		__firstTimeFlag = 0;
  801c60:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801c67:	00 00 00 
	}
}
  801c6a:	90                   	nop
  801c6b:	c9                   	leave  
  801c6c:	c3                   	ret    

00801c6d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c6d:	55                   	push   %ebp
  801c6e:	89 e5                	mov    %esp,%ebp
  801c70:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c73:	8b 45 08             	mov    0x8(%ebp),%eax
  801c76:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c7c:	05 00 00 00 80       	add    $0x80000000,%eax
  801c81:	c1 e8 0c             	shr    $0xc,%eax
  801c84:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c87:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c8a:	c9                   	leave  
  801c8b:	c3                   	ret    

00801c8c <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c8c:	55                   	push   %ebp
  801c8d:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c92:	05 00 00 08 00       	add    $0x80000,%eax
  801c97:	c1 e0 0c             	shl    $0xc,%eax
}
  801c9a:	5d                   	pop    %ebp
  801c9b:	c3                   	ret    

00801c9c <uremgap>:

void uremgap(uint32 curgap)
{
  801c9c:	55                   	push   %ebp
  801c9d:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ca9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cae:	74 1d                	je     801ccd <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cba:	8b 55 08             	mov    0x8(%ebp),%edx
  801cbd:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801cc4:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801ccb:	eb 0f                	jmp    801cdc <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cd7:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cdf:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ce6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ceb:	74 1d                	je     801d0a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ced:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cf7:	8b 55 08             	mov    0x8(%ebp),%edx
  801cfa:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801d01:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801d08:	eb 0f                	jmp    801d19 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d14:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801d19:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1c:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801d23:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d27:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2a:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801d31:	00 00 00 a0 
}
  801d35:	90                   	nop
  801d36:	5d                   	pop    %ebp
  801d37:	c3                   	ret    

00801d38 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d38:	55                   	push   %ebp
  801d39:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3e:	8b 55 08             	mov    0x8(%ebp),%edx
  801d41:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d48:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d4f:	75 1a                	jne    801d6b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d51:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801d57:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d5a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801d61:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d64:	a3 08 40 80 00       	mov    %eax,0x804008
  801d69:	eb 21                	jmp    801d8c <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6e:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801d75:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d78:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d82:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d85:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d8f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d96:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d9b:	74 16                	je     801db3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801da7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801daa:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801db1:	eb 08                	jmp    801dbb <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801db3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db6:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801dbb:	90                   	nop
  801dbc:	5d                   	pop    %ebp
  801dbd:	c3                   	ret    

00801dbe <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801dbe:	55                   	push   %ebp
  801dbf:	89 e5                	mov    %esp,%ebp
  801dc1:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801dc4:	83 ec 0c             	sub    $0xc,%esp
  801dc7:	68 00 10 00 00       	push   $0x1000
  801dcc:	e8 6a 00 00 00       	call   801e3b <malloc>
  801dd1:	83 c4 10             	add    $0x10,%esp
  801dd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801dd7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ddb:	75 07                	jne    801de4 <create_buddy_space+0x26>
  801ddd:	b8 00 00 00 00       	mov    $0x0,%eax
  801de2:	eb 22                	jmp    801e06 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801de4:	83 ec 0c             	sub    $0xc,%esp
  801de7:	ff 75 f4             	pushl  -0xc(%ebp)
  801dea:	e8 7e fe ff ff       	call   801c6d <ugetindex>
  801def:	83 c4 10             	add    $0x10,%esp
  801df2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801df5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df8:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801dff:	01 00 00 00 
	return va;
  801e03:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e06:	c9                   	leave  
  801e07:	c3                   	ret    

00801e08 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e08:	55                   	push   %ebp
  801e09:	89 e5                	mov    %esp,%ebp
  801e0b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e0e:	ff 75 08             	pushl  0x8(%ebp)
  801e11:	e8 57 fe ff ff       	call   801c6d <ugetindex>
  801e16:	83 c4 04             	add    $0x4,%esp
  801e19:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1f:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801e26:	00 00 00 00 
	free(va);
  801e2a:	83 ec 0c             	sub    $0xc,%esp
  801e2d:	ff 75 08             	pushl  0x8(%ebp)
  801e30:	e8 4c 02 00 00       	call   802081 <free>
  801e35:	83 c4 10             	add    $0x10,%esp
}
  801e38:	90                   	nop
  801e39:	c9                   	leave  
  801e3a:	c3                   	ret    

00801e3b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e3b:	55                   	push   %ebp
  801e3c:	89 e5                	mov    %esp,%ebp
  801e3e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e41:	e8 e8 fd ff ff       	call   801c2e <uheap_init>
	if (size == 0) return NULL ;
  801e46:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e4a:	75 0a                	jne    801e56 <malloc+0x1b>
  801e4c:	b8 00 00 00 00       	mov    $0x0,%eax
  801e51:	e9 29 02 00 00       	jmp    80207f <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e56:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e5d:	77 13                	ja     801e72 <malloc+0x37>
  801e5f:	83 ec 0c             	sub    $0xc,%esp
  801e62:	ff 75 08             	pushl  0x8(%ebp)
  801e65:	e8 ca 0b 00 00       	call   802a34 <alloc_block>
  801e6a:	83 c4 10             	add    $0x10,%esp
  801e6d:	e9 0d 02 00 00       	jmp    80207f <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e72:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e79:	76 0a                	jbe    801e85 <malloc+0x4a>
  801e7b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e80:	e9 fa 01 00 00       	jmp    80207f <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801e85:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e8c:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e92:	01 d0                	add    %edx,%eax
  801e94:	48                   	dec    %eax
  801e95:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e98:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e9b:	ba 00 00 00 00       	mov    $0x0,%edx
  801ea0:	f7 75 ec             	divl   -0x14(%ebp)
  801ea3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea6:	29 d0                	sub    %edx,%eax
  801ea8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801eab:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801eb2:	a1 08 40 80 00       	mov    0x804008,%eax
  801eb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eba:	eb 4b                	jmp    801f07 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ebc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebf:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ec6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ec9:	75 08                	jne    801ed3 <malloc+0x98>
			mx = cur;
  801ecb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ece:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ed1:	eb 3d                	jmp    801f10 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ed3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801eda:	74 18                	je     801ef4 <malloc+0xb9>
  801edc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801edf:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801ee6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ef0:	39 c2                	cmp    %eax,%edx
  801ef2:	73 06                	jae    801efa <malloc+0xbf>
  801ef4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801efa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efd:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f04:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f07:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f0e:	75 ac                	jne    801ebc <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f10:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f17:	0f 84 a3 00 00 00    	je     801fc0 <malloc+0x185>
  801f1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f20:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f27:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f2a:	0f 86 90 00 00 00    	jbe    801fc0 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f30:	83 ec 0c             	sub    $0xc,%esp
  801f33:	ff 75 f0             	pushl  -0x10(%ebp)
  801f36:	e8 51 fd ff ff       	call   801c8c <ugetaddr>
  801f3b:	83 c4 10             	add    $0x10,%esp
  801f3e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f44:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f4b:	2b 45 08             	sub    0x8(%ebp),%eax
  801f4e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f51:	8b 45 08             	mov    0x8(%ebp),%eax
  801f54:	c1 e8 0c             	shr    $0xc,%eax
  801f57:	89 c2                	mov    %eax,%edx
  801f59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f5c:	01 d0                	add    %edx,%eax
  801f5e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f64:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f6b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f6e:	83 ec 0c             	sub    $0xc,%esp
  801f71:	ff 75 f0             	pushl  -0x10(%ebp)
  801f74:	e8 23 fd ff ff       	call   801c9c <uremgap>
  801f79:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7f:	8b 55 08             	mov    0x8(%ebp),%edx
  801f82:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801f89:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f8c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f8f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801f96:	83 ec 08             	sub    $0x8,%esp
  801f99:	ff 75 dc             	pushl  -0x24(%ebp)
  801f9c:	ff 75 d8             	pushl  -0x28(%ebp)
  801f9f:	e8 94 fd ff ff       	call   801d38 <uaddgap>
  801fa4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fa7:	83 ec 08             	sub    $0x8,%esp
  801faa:	ff 75 08             	pushl  0x8(%ebp)
  801fad:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fb0:	e8 a9 09 00 00       	call   80295e <sys_allocate_user_mem>
  801fb5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fb8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fbb:	e9 bf 00 00 00       	jmp    80207f <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fc0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fc7:	74 51                	je     80201a <malloc+0x1df>
  801fc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fcc:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801fd3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fd6:	75 42                	jne    80201a <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801fd8:	83 ec 0c             	sub    $0xc,%esp
  801fdb:	ff 75 f0             	pushl  -0x10(%ebp)
  801fde:	e8 a9 fc ff ff       	call   801c8c <ugetaddr>
  801fe3:	83 c4 10             	add    $0x10,%esp
  801fe6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801fe9:	83 ec 0c             	sub    $0xc,%esp
  801fec:	ff 75 f0             	pushl  -0x10(%ebp)
  801fef:	e8 a8 fc ff ff       	call   801c9c <uremgap>
  801ff4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ff7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ffa:	8b 55 08             	mov    0x8(%ebp),%edx
  801ffd:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802004:	83 ec 08             	sub    $0x8,%esp
  802007:	ff 75 08             	pushl  0x8(%ebp)
  80200a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80200d:	e8 4c 09 00 00       	call   80295e <sys_allocate_user_mem>
  802012:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802015:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802018:	eb 65                	jmp    80207f <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80201a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80201f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802024:	29 c2                	sub    %eax,%edx
  802026:	89 d0                	mov    %edx,%eax
  802028:	3b 45 08             	cmp    0x8(%ebp),%eax
  80202b:	73 07                	jae    802034 <malloc+0x1f9>
  80202d:	b8 00 00 00 00       	mov    $0x0,%eax
  802032:	eb 4b                	jmp    80207f <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802034:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802039:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80203c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80203f:	83 ec 0c             	sub    $0xc,%esp
  802042:	50                   	push   %eax
  802043:	e8 25 fc ff ff       	call   801c6d <ugetindex>
  802048:	83 c4 10             	add    $0x10,%esp
  80204b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80204e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802051:	8b 55 08             	mov    0x8(%ebp),%edx
  802054:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80205b:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802061:	8b 45 08             	mov    0x8(%ebp),%eax
  802064:	01 d0                	add    %edx,%eax
  802066:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80206b:	83 ec 08             	sub    $0x8,%esp
  80206e:	ff 75 08             	pushl  0x8(%ebp)
  802071:	ff 75 d0             	pushl  -0x30(%ebp)
  802074:	e8 e5 08 00 00       	call   80295e <sys_allocate_user_mem>
  802079:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80207c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80207f:	c9                   	leave  
  802080:	c3                   	ret    

00802081 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802081:	55                   	push   %ebp
  802082:	89 e5                	mov    %esp,%ebp
  802084:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802087:	8b 45 08             	mov    0x8(%ebp),%eax
  80208a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80208d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802090:	85 c0                	test   %eax,%eax
  802092:	0f 89 fd 01 00 00    	jns    802295 <free+0x214>
  802098:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80209d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020a0:	0f 83 ef 01 00 00    	jae    802295 <free+0x214>
  8020a6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020aa:	0f 84 e5 01 00 00    	je     802295 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b3:	50                   	push   %eax
  8020b4:	e8 b4 fb ff ff       	call   801c6d <ugetindex>
  8020b9:	83 c4 04             	add    $0x4,%esp
  8020bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c2:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8020c9:	85 c0                	test   %eax,%eax
  8020cb:	74 13                	je     8020e0 <free+0x5f>
		free_block(virtual_address);
  8020cd:	83 ec 0c             	sub    $0xc,%esp
  8020d0:	ff 75 08             	pushl  0x8(%ebp)
  8020d3:	e8 12 0e 00 00       	call   802eea <free_block>
  8020d8:	83 c4 10             	add    $0x10,%esp
		return;
  8020db:	e9 b9 01 00 00       	jmp    802299 <free+0x218>
	}
	uint32 size = usz[index];
  8020e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020ea:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020f0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8020f3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020fa:	a1 08 40 80 00       	mov    0x804008,%eax
  8020ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802102:	eb 1b                	jmp    80211f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802104:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802107:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80210a:	73 1e                	jae    80212a <free+0xa9>
  80210c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80210f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802112:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802115:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80211c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80211f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802126:	75 dc                	jne    802104 <free+0x83>
  802128:	eb 01                	jmp    80212b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80212a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80212b:	83 ec 08             	sub    $0x8,%esp
  80212e:	ff 75 e0             	pushl  -0x20(%ebp)
  802131:	ff 75 f0             	pushl  -0x10(%ebp)
  802134:	e8 ff fb ff ff       	call   801d38 <uaddgap>
  802139:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80213c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802146:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802149:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214c:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802153:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802156:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80215d:	74 55                	je     8021b4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80215f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802162:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802169:	c1 e8 0c             	shr    $0xc,%eax
  80216c:	89 c2                	mov    %eax,%edx
  80216e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802171:	01 d0                	add    %edx,%eax
  802173:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802176:	75 3c                	jne    8021b4 <free+0x133>
			usz[cur] += usz[nxt];
  802178:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80217b:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802182:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802185:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80218c:	01 c2                	add    %eax,%edx
  80218e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802191:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  802198:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80219b:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021a2:	00 00 00 00 
			uremgap(nxt);
  8021a6:	83 ec 0c             	sub    $0xc,%esp
  8021a9:	ff 75 dc             	pushl  -0x24(%ebp)
  8021ac:	e8 eb fa ff ff       	call   801c9c <uremgap>
  8021b1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021b4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021bb:	74 5b                	je     802218 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021bd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021c0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021c7:	c1 e8 0c             	shr    $0xc,%eax
  8021ca:	89 c2                	mov    %eax,%edx
  8021cc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021cf:	01 d0                	add    %edx,%eax
  8021d1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021d4:	75 42                	jne    802218 <free+0x197>
			usz[prv] += usz[cur];
  8021d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021d9:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8021e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021e3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021ea:	01 c2                	add    %eax,%edx
  8021ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021ef:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  8021f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021f9:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802200:	00 00 00 00 
			uremgap(cur);
  802204:	83 ec 0c             	sub    $0xc,%esp
  802207:	ff 75 e0             	pushl  -0x20(%ebp)
  80220a:	e8 8d fa ff ff       	call   801c9c <uremgap>
  80220f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802212:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802215:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802218:	83 ec 08             	sub    $0x8,%esp
  80221b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80221e:	ff 75 ec             	pushl  -0x14(%ebp)
  802221:	e8 1c 07 00 00       	call   802942 <sys_free_user_mem>
  802226:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802229:	eb 5c                	jmp    802287 <free+0x206>
		uint32 tmp = ULastGap;
  80222b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802230:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802233:	83 ec 0c             	sub    $0xc,%esp
  802236:	ff 75 d4             	pushl  -0x2c(%ebp)
  802239:	e8 4e fa ff ff       	call   801c8c <ugetaddr>
  80223e:	83 c4 10             	add    $0x10,%esp
  802241:	89 c2                	mov    %eax,%edx
  802243:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802246:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80224d:	01 c2                	add    %eax,%edx
  80224f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802254:	39 c2                	cmp    %eax,%edx
  802256:	75 40                	jne    802298 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802258:	83 ec 0c             	sub    $0xc,%esp
  80225b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80225e:	e8 29 fa ff ff       	call   801c8c <ugetaddr>
  802263:	83 c4 10             	add    $0x10,%esp
  802266:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80226b:	83 ec 0c             	sub    $0xc,%esp
  80226e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802271:	e8 26 fa ff ff       	call   801c9c <uremgap>
  802276:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802279:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80227c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802283:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802287:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80228c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802291:	75 98                	jne    80222b <free+0x1aa>
  802293:	eb 04                	jmp    802299 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802295:	90                   	nop
  802296:	eb 01                	jmp    802299 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802298:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802299:	c9                   	leave  
  80229a:	c3                   	ret    

0080229b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80229b:	55                   	push   %ebp
  80229c:	89 e5                	mov    %esp,%ebp
  80229e:	83 ec 38             	sub    $0x38,%esp
  8022a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8022a4:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022a7:	e8 82 f9 ff ff       	call   801c2e <uheap_init>
	if (size == 0) return NULL ;
  8022ac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022b0:	75 0a                	jne    8022bc <smalloc+0x21>
  8022b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8022b7:	e9 87 00 00 00       	jmp    802343 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022bc:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c9:	01 d0                	add    %edx,%eax
  8022cb:	48                   	dec    %eax
  8022cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022d2:	ba 00 00 00 00       	mov    $0x0,%edx
  8022d7:	f7 75 f4             	divl   -0xc(%ebp)
  8022da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022dd:	29 d0                	sub    %edx,%eax
  8022df:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022e2:	83 ec 0c             	sub    $0xc,%esp
  8022e5:	ff 75 ec             	pushl  -0x14(%ebp)
  8022e8:	e8 4e fb ff ff       	call   801e3b <malloc>
  8022ed:	83 c4 10             	add    $0x10,%esp
  8022f0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022f3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022f7:	75 07                	jne    802300 <smalloc+0x65>
  8022f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8022fe:	eb 43                	jmp    802343 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802300:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802304:	ff 75 e8             	pushl  -0x18(%ebp)
  802307:	50                   	push   %eax
  802308:	ff 75 0c             	pushl  0xc(%ebp)
  80230b:	ff 75 08             	pushl  0x8(%ebp)
  80230e:	e8 eb 02 00 00       	call   8025fe <sys_create_shared_object>
  802313:	83 c4 10             	add    $0x10,%esp
  802316:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802319:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80231d:	74 0c                	je     80232b <smalloc+0x90>
  80231f:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802323:	74 06                	je     80232b <smalloc+0x90>
  802325:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802329:	75 15                	jne    802340 <smalloc+0xa5>
		free(va);
  80232b:	83 ec 0c             	sub    $0xc,%esp
  80232e:	ff 75 e8             	pushl  -0x18(%ebp)
  802331:	e8 4b fd ff ff       	call   802081 <free>
  802336:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802339:	b8 00 00 00 00       	mov    $0x0,%eax
  80233e:	eb 03                	jmp    802343 <smalloc+0xa8>
	}
	return va;
  802340:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802343:	c9                   	leave  
  802344:	c3                   	ret    

00802345 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802345:	55                   	push   %ebp
  802346:	89 e5                	mov    %esp,%ebp
  802348:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80234b:	e8 de f8 ff ff       	call   801c2e <uheap_init>
	//==============================================================
	int size = 0;
  802350:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802357:	8b 45 08             	mov    0x8(%ebp),%eax
  80235a:	83 ec 04             	sub    $0x4,%esp
  80235d:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802360:	52                   	push   %edx
  802361:	ff 75 0c             	pushl  0xc(%ebp)
  802364:	50                   	push   %eax
  802365:	e8 be 02 00 00       	call   802628 <sys_get_share_info>
  80236a:	83 c4 10             	add    $0x10,%esp
  80236d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802370:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802374:	75 07                	jne    80237d <sget+0x38>
  802376:	b8 00 00 00 00       	mov    $0x0,%eax
  80237b:	eb 6b                	jmp    8023e8 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80237d:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802384:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802387:	89 c2                	mov    %eax,%edx
  802389:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80238c:	01 d0                	add    %edx,%eax
  80238e:	48                   	dec    %eax
  80238f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802392:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802395:	ba 00 00 00 00       	mov    $0x0,%edx
  80239a:	f7 75 f0             	divl   -0x10(%ebp)
  80239d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023a0:	29 d0                	sub    %edx,%eax
  8023a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023a8:	83 ec 0c             	sub    $0xc,%esp
  8023ab:	50                   	push   %eax
  8023ac:	e8 8a fa ff ff       	call   801e3b <malloc>
  8023b1:	83 c4 10             	add    $0x10,%esp
  8023b4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023b7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023bb:	75 07                	jne    8023c4 <sget+0x7f>
  8023bd:	b8 00 00 00 00       	mov    $0x0,%eax
  8023c2:	eb 24                	jmp    8023e8 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023c4:	83 ec 08             	sub    $0x8,%esp
  8023c7:	ff 75 e8             	pushl  -0x18(%ebp)
  8023ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8023cd:	e8 74 02 00 00       	call   802646 <sys_get_shared_object>
  8023d2:	83 c4 10             	add    $0x10,%esp
  8023d5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023d8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023dc:	75 05                	jne    8023e3 <sget+0x9e>
  8023de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e1:	eb 05                	jmp    8023e8 <sget+0xa3>
	else return NULL;
  8023e3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023e8:	c9                   	leave  
  8023e9:	c3                   	ret    

008023ea <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023ea:	55                   	push   %ebp
  8023eb:	89 e5                	mov    %esp,%ebp
  8023ed:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023f0:	83 ec 04             	sub    $0x4,%esp
  8023f3:	68 7c 3c 80 00       	push   $0x803c7c
  8023f8:	68 0b 01 00 00       	push   $0x10b
  8023fd:	68 a0 3c 80 00       	push   $0x803ca0
  802402:	e8 6c e4 ff ff       	call   800873 <_panic>

00802407 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802407:	55                   	push   %ebp
  802408:	89 e5                	mov    %esp,%ebp
  80240a:	57                   	push   %edi
  80240b:	56                   	push   %esi
  80240c:	53                   	push   %ebx
  80240d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802410:	8b 45 08             	mov    0x8(%ebp),%eax
  802413:	8b 55 0c             	mov    0xc(%ebp),%edx
  802416:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802419:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80241c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80241f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802422:	cd 30                	int    $0x30
  802424:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802427:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80242a:	83 c4 10             	add    $0x10,%esp
  80242d:	5b                   	pop    %ebx
  80242e:	5e                   	pop    %esi
  80242f:	5f                   	pop    %edi
  802430:	5d                   	pop    %ebp
  802431:	c3                   	ret    

00802432 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802432:	55                   	push   %ebp
  802433:	89 e5                	mov    %esp,%ebp
  802435:	83 ec 04             	sub    $0x4,%esp
  802438:	8b 45 10             	mov    0x10(%ebp),%eax
  80243b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80243e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802441:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802445:	8b 45 08             	mov    0x8(%ebp),%eax
  802448:	6a 00                	push   $0x0
  80244a:	51                   	push   %ecx
  80244b:	52                   	push   %edx
  80244c:	ff 75 0c             	pushl  0xc(%ebp)
  80244f:	50                   	push   %eax
  802450:	6a 00                	push   $0x0
  802452:	e8 b0 ff ff ff       	call   802407 <syscall>
  802457:	83 c4 18             	add    $0x18,%esp
}
  80245a:	90                   	nop
  80245b:	c9                   	leave  
  80245c:	c3                   	ret    

0080245d <sys_cgetc>:

int
sys_cgetc(void)
{
  80245d:	55                   	push   %ebp
  80245e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	6a 00                	push   $0x0
  802468:	6a 00                	push   $0x0
  80246a:	6a 02                	push   $0x2
  80246c:	e8 96 ff ff ff       	call   802407 <syscall>
  802471:	83 c4 18             	add    $0x18,%esp
}
  802474:	c9                   	leave  
  802475:	c3                   	ret    

00802476 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802476:	55                   	push   %ebp
  802477:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	6a 00                	push   $0x0
  802483:	6a 03                	push   $0x3
  802485:	e8 7d ff ff ff       	call   802407 <syscall>
  80248a:	83 c4 18             	add    $0x18,%esp
}
  80248d:	90                   	nop
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 04                	push   $0x4
  80249f:	e8 63 ff ff ff       	call   802407 <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	90                   	nop
  8024a8:	c9                   	leave  
  8024a9:	c3                   	ret    

008024aa <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024aa:	55                   	push   %ebp
  8024ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	52                   	push   %edx
  8024ba:	50                   	push   %eax
  8024bb:	6a 08                	push   $0x8
  8024bd:	e8 45 ff ff ff       	call   802407 <syscall>
  8024c2:	83 c4 18             	add    $0x18,%esp
}
  8024c5:	c9                   	leave  
  8024c6:	c3                   	ret    

008024c7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024c7:	55                   	push   %ebp
  8024c8:	89 e5                	mov    %esp,%ebp
  8024ca:	56                   	push   %esi
  8024cb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024cc:	8b 75 18             	mov    0x18(%ebp),%esi
  8024cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024d2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024db:	56                   	push   %esi
  8024dc:	53                   	push   %ebx
  8024dd:	51                   	push   %ecx
  8024de:	52                   	push   %edx
  8024df:	50                   	push   %eax
  8024e0:	6a 09                	push   $0x9
  8024e2:	e8 20 ff ff ff       	call   802407 <syscall>
  8024e7:	83 c4 18             	add    $0x18,%esp
}
  8024ea:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024ed:	5b                   	pop    %ebx
  8024ee:	5e                   	pop    %esi
  8024ef:	5d                   	pop    %ebp
  8024f0:	c3                   	ret    

008024f1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024f1:	55                   	push   %ebp
  8024f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024f4:	6a 00                	push   $0x0
  8024f6:	6a 00                	push   $0x0
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	ff 75 08             	pushl  0x8(%ebp)
  8024ff:	6a 0a                	push   $0xa
  802501:	e8 01 ff ff ff       	call   802407 <syscall>
  802506:	83 c4 18             	add    $0x18,%esp
}
  802509:	c9                   	leave  
  80250a:	c3                   	ret    

0080250b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80250b:	55                   	push   %ebp
  80250c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80250e:	6a 00                	push   $0x0
  802510:	6a 00                	push   $0x0
  802512:	6a 00                	push   $0x0
  802514:	ff 75 0c             	pushl  0xc(%ebp)
  802517:	ff 75 08             	pushl  0x8(%ebp)
  80251a:	6a 0b                	push   $0xb
  80251c:	e8 e6 fe ff ff       	call   802407 <syscall>
  802521:	83 c4 18             	add    $0x18,%esp
}
  802524:	c9                   	leave  
  802525:	c3                   	ret    

00802526 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802526:	55                   	push   %ebp
  802527:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802529:	6a 00                	push   $0x0
  80252b:	6a 00                	push   $0x0
  80252d:	6a 00                	push   $0x0
  80252f:	6a 00                	push   $0x0
  802531:	6a 00                	push   $0x0
  802533:	6a 0c                	push   $0xc
  802535:	e8 cd fe ff ff       	call   802407 <syscall>
  80253a:	83 c4 18             	add    $0x18,%esp
}
  80253d:	c9                   	leave  
  80253e:	c3                   	ret    

0080253f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80253f:	55                   	push   %ebp
  802540:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802542:	6a 00                	push   $0x0
  802544:	6a 00                	push   $0x0
  802546:	6a 00                	push   $0x0
  802548:	6a 00                	push   $0x0
  80254a:	6a 00                	push   $0x0
  80254c:	6a 0d                	push   $0xd
  80254e:	e8 b4 fe ff ff       	call   802407 <syscall>
  802553:	83 c4 18             	add    $0x18,%esp
}
  802556:	c9                   	leave  
  802557:	c3                   	ret    

00802558 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802558:	55                   	push   %ebp
  802559:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80255b:	6a 00                	push   $0x0
  80255d:	6a 00                	push   $0x0
  80255f:	6a 00                	push   $0x0
  802561:	6a 00                	push   $0x0
  802563:	6a 00                	push   $0x0
  802565:	6a 0e                	push   $0xe
  802567:	e8 9b fe ff ff       	call   802407 <syscall>
  80256c:	83 c4 18             	add    $0x18,%esp
}
  80256f:	c9                   	leave  
  802570:	c3                   	ret    

00802571 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802571:	55                   	push   %ebp
  802572:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802574:	6a 00                	push   $0x0
  802576:	6a 00                	push   $0x0
  802578:	6a 00                	push   $0x0
  80257a:	6a 00                	push   $0x0
  80257c:	6a 00                	push   $0x0
  80257e:	6a 0f                	push   $0xf
  802580:	e8 82 fe ff ff       	call   802407 <syscall>
  802585:	83 c4 18             	add    $0x18,%esp
}
  802588:	c9                   	leave  
  802589:	c3                   	ret    

0080258a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80258a:	55                   	push   %ebp
  80258b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	ff 75 08             	pushl  0x8(%ebp)
  802598:	6a 10                	push   $0x10
  80259a:	e8 68 fe ff ff       	call   802407 <syscall>
  80259f:	83 c4 18             	add    $0x18,%esp
}
  8025a2:	c9                   	leave  
  8025a3:	c3                   	ret    

008025a4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025a4:	55                   	push   %ebp
  8025a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025a7:	6a 00                	push   $0x0
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 11                	push   $0x11
  8025b3:	e8 4f fe ff ff       	call   802407 <syscall>
  8025b8:	83 c4 18             	add    $0x18,%esp
}
  8025bb:	90                   	nop
  8025bc:	c9                   	leave  
  8025bd:	c3                   	ret    

008025be <sys_cputc>:

void
sys_cputc(const char c)
{
  8025be:	55                   	push   %ebp
  8025bf:	89 e5                	mov    %esp,%ebp
  8025c1:	83 ec 04             	sub    $0x4,%esp
  8025c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025ca:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025ce:	6a 00                	push   $0x0
  8025d0:	6a 00                	push   $0x0
  8025d2:	6a 00                	push   $0x0
  8025d4:	6a 00                	push   $0x0
  8025d6:	50                   	push   %eax
  8025d7:	6a 01                	push   $0x1
  8025d9:	e8 29 fe ff ff       	call   802407 <syscall>
  8025de:	83 c4 18             	add    $0x18,%esp
}
  8025e1:	90                   	nop
  8025e2:	c9                   	leave  
  8025e3:	c3                   	ret    

008025e4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025e4:	55                   	push   %ebp
  8025e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025e7:	6a 00                	push   $0x0
  8025e9:	6a 00                	push   $0x0
  8025eb:	6a 00                	push   $0x0
  8025ed:	6a 00                	push   $0x0
  8025ef:	6a 00                	push   $0x0
  8025f1:	6a 14                	push   $0x14
  8025f3:	e8 0f fe ff ff       	call   802407 <syscall>
  8025f8:	83 c4 18             	add    $0x18,%esp
}
  8025fb:	90                   	nop
  8025fc:	c9                   	leave  
  8025fd:	c3                   	ret    

008025fe <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025fe:	55                   	push   %ebp
  8025ff:	89 e5                	mov    %esp,%ebp
  802601:	83 ec 04             	sub    $0x4,%esp
  802604:	8b 45 10             	mov    0x10(%ebp),%eax
  802607:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80260a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80260d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802611:	8b 45 08             	mov    0x8(%ebp),%eax
  802614:	6a 00                	push   $0x0
  802616:	51                   	push   %ecx
  802617:	52                   	push   %edx
  802618:	ff 75 0c             	pushl  0xc(%ebp)
  80261b:	50                   	push   %eax
  80261c:	6a 15                	push   $0x15
  80261e:	e8 e4 fd ff ff       	call   802407 <syscall>
  802623:	83 c4 18             	add    $0x18,%esp
}
  802626:	c9                   	leave  
  802627:	c3                   	ret    

00802628 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80262b:	8b 55 10             	mov    0x10(%ebp),%edx
  80262e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	52                   	push   %edx
  802636:	50                   	push   %eax
  802637:	ff 75 08             	pushl  0x8(%ebp)
  80263a:	6a 16                	push   $0x16
  80263c:	e8 c6 fd ff ff       	call   802407 <syscall>
  802641:	83 c4 18             	add    $0x18,%esp
}
  802644:	c9                   	leave  
  802645:	c3                   	ret    

00802646 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802646:	55                   	push   %ebp
  802647:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802649:	8b 55 0c             	mov    0xc(%ebp),%edx
  80264c:	8b 45 08             	mov    0x8(%ebp),%eax
  80264f:	6a 00                	push   $0x0
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	52                   	push   %edx
  802656:	50                   	push   %eax
  802657:	6a 17                	push   $0x17
  802659:	e8 a9 fd ff ff       	call   802407 <syscall>
  80265e:	83 c4 18             	add    $0x18,%esp
}
  802661:	c9                   	leave  
  802662:	c3                   	ret    

00802663 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802663:	55                   	push   %ebp
  802664:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802666:	8b 55 0c             	mov    0xc(%ebp),%edx
  802669:	8b 45 08             	mov    0x8(%ebp),%eax
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	52                   	push   %edx
  802673:	50                   	push   %eax
  802674:	6a 18                	push   $0x18
  802676:	e8 8c fd ff ff       	call   802407 <syscall>
  80267b:	83 c4 18             	add    $0x18,%esp
}
  80267e:	c9                   	leave  
  80267f:	c3                   	ret    

00802680 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802680:	55                   	push   %ebp
  802681:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802683:	8b 45 08             	mov    0x8(%ebp),%eax
  802686:	6a 00                	push   $0x0
  802688:	ff 75 14             	pushl  0x14(%ebp)
  80268b:	ff 75 10             	pushl  0x10(%ebp)
  80268e:	ff 75 0c             	pushl  0xc(%ebp)
  802691:	50                   	push   %eax
  802692:	6a 19                	push   $0x19
  802694:	e8 6e fd ff ff       	call   802407 <syscall>
  802699:	83 c4 18             	add    $0x18,%esp
}
  80269c:	c9                   	leave  
  80269d:	c3                   	ret    

0080269e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80269e:	55                   	push   %ebp
  80269f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 00                	push   $0x0
  8026a8:	6a 00                	push   $0x0
  8026aa:	6a 00                	push   $0x0
  8026ac:	50                   	push   %eax
  8026ad:	6a 1a                	push   $0x1a
  8026af:	e8 53 fd ff ff       	call   802407 <syscall>
  8026b4:	83 c4 18             	add    $0x18,%esp
}
  8026b7:	90                   	nop
  8026b8:	c9                   	leave  
  8026b9:	c3                   	ret    

008026ba <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026ba:	55                   	push   %ebp
  8026bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	50                   	push   %eax
  8026c9:	6a 1b                	push   $0x1b
  8026cb:	e8 37 fd ff ff       	call   802407 <syscall>
  8026d0:	83 c4 18             	add    $0x18,%esp
}
  8026d3:	c9                   	leave  
  8026d4:	c3                   	ret    

008026d5 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026d5:	55                   	push   %ebp
  8026d6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026d8:	6a 00                	push   $0x0
  8026da:	6a 00                	push   $0x0
  8026dc:	6a 00                	push   $0x0
  8026de:	6a 00                	push   $0x0
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 05                	push   $0x5
  8026e4:	e8 1e fd ff ff       	call   802407 <syscall>
  8026e9:	83 c4 18             	add    $0x18,%esp
}
  8026ec:	c9                   	leave  
  8026ed:	c3                   	ret    

008026ee <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026ee:	55                   	push   %ebp
  8026ef:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 06                	push   $0x6
  8026fd:	e8 05 fd ff ff       	call   802407 <syscall>
  802702:	83 c4 18             	add    $0x18,%esp
}
  802705:	c9                   	leave  
  802706:	c3                   	ret    

00802707 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802707:	55                   	push   %ebp
  802708:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80270a:	6a 00                	push   $0x0
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 07                	push   $0x7
  802716:	e8 ec fc ff ff       	call   802407 <syscall>
  80271b:	83 c4 18             	add    $0x18,%esp
}
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <sys_exit_env>:


void sys_exit_env(void)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 1c                	push   $0x1c
  80272f:	e8 d3 fc ff ff       	call   802407 <syscall>
  802734:	83 c4 18             	add    $0x18,%esp
}
  802737:	90                   	nop
  802738:	c9                   	leave  
  802739:	c3                   	ret    

0080273a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80273a:	55                   	push   %ebp
  80273b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80273d:	6a 00                	push   $0x0
  80273f:	6a 00                	push   $0x0
  802741:	ff 75 10             	pushl  0x10(%ebp)
  802744:	ff 75 0c             	pushl  0xc(%ebp)
  802747:	ff 75 08             	pushl  0x8(%ebp)
  80274a:	6a 13                	push   $0x13
  80274c:	e8 b6 fc ff ff       	call   802407 <syscall>
  802751:	83 c4 18             	add    $0x18,%esp
	return ;
  802754:	90                   	nop
}
  802755:	c9                   	leave  
  802756:	c3                   	ret    

00802757 <sys_rcr2>:
uint32 sys_rcr2()
{
  802757:	55                   	push   %ebp
  802758:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80275a:	6a 00                	push   $0x0
  80275c:	6a 00                	push   $0x0
  80275e:	6a 00                	push   $0x0
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 1e                	push   $0x1e
  802766:	e8 9c fc ff ff       	call   802407 <syscall>
  80276b:	83 c4 18             	add    $0x18,%esp
}
  80276e:	c9                   	leave  
  80276f:	c3                   	ret    

00802770 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802770:	55                   	push   %ebp
  802771:	89 e5                	mov    %esp,%ebp
  802773:	83 ec 04             	sub    $0x4,%esp
  802776:	8b 45 08             	mov    0x8(%ebp),%eax
  802779:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80277c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802780:	6a 00                	push   $0x0
  802782:	6a 00                	push   $0x0
  802784:	6a 00                	push   $0x0
  802786:	6a 00                	push   $0x0
  802788:	50                   	push   %eax
  802789:	6a 1f                	push   $0x1f
  80278b:	e8 77 fc ff ff       	call   802407 <syscall>
  802790:	83 c4 18             	add    $0x18,%esp
	return ;
  802793:	90                   	nop
}
  802794:	c9                   	leave  
  802795:	c3                   	ret    

00802796 <rsttst>:
void rsttst()
{
  802796:	55                   	push   %ebp
  802797:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 21                	push   $0x21
  8027a5:	e8 5d fc ff ff       	call   802407 <syscall>
  8027aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ad:	90                   	nop
}
  8027ae:	c9                   	leave  
  8027af:	c3                   	ret    

008027b0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027b0:	55                   	push   %ebp
  8027b1:	89 e5                	mov    %esp,%ebp
  8027b3:	83 ec 04             	sub    $0x4,%esp
  8027b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8027b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027bc:	8b 55 18             	mov    0x18(%ebp),%edx
  8027bf:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027c3:	52                   	push   %edx
  8027c4:	50                   	push   %eax
  8027c5:	ff 75 10             	pushl  0x10(%ebp)
  8027c8:	ff 75 0c             	pushl  0xc(%ebp)
  8027cb:	ff 75 08             	pushl  0x8(%ebp)
  8027ce:	6a 20                	push   $0x20
  8027d0:	e8 32 fc ff ff       	call   802407 <syscall>
  8027d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d8:	90                   	nop
}
  8027d9:	c9                   	leave  
  8027da:	c3                   	ret    

008027db <chktst>:
void chktst(uint32 n)
{
  8027db:	55                   	push   %ebp
  8027dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027de:	6a 00                	push   $0x0
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	ff 75 08             	pushl  0x8(%ebp)
  8027e9:	6a 22                	push   $0x22
  8027eb:	e8 17 fc ff ff       	call   802407 <syscall>
  8027f0:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f3:	90                   	nop
}
  8027f4:	c9                   	leave  
  8027f5:	c3                   	ret    

008027f6 <inctst>:

void inctst()
{
  8027f6:	55                   	push   %ebp
  8027f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 00                	push   $0x0
  802803:	6a 23                	push   $0x23
  802805:	e8 fd fb ff ff       	call   802407 <syscall>
  80280a:	83 c4 18             	add    $0x18,%esp
	return ;
  80280d:	90                   	nop
}
  80280e:	c9                   	leave  
  80280f:	c3                   	ret    

00802810 <gettst>:
uint32 gettst()
{
  802810:	55                   	push   %ebp
  802811:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802813:	6a 00                	push   $0x0
  802815:	6a 00                	push   $0x0
  802817:	6a 00                	push   $0x0
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 24                	push   $0x24
  80281f:	e8 e3 fb ff ff       	call   802407 <syscall>
  802824:	83 c4 18             	add    $0x18,%esp
}
  802827:	c9                   	leave  
  802828:	c3                   	ret    

00802829 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802829:	55                   	push   %ebp
  80282a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 00                	push   $0x0
  802836:	6a 25                	push   $0x25
  802838:	e8 ca fb ff ff       	call   802407 <syscall>
  80283d:	83 c4 18             	add    $0x18,%esp
  802840:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802845:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80284a:	c9                   	leave  
  80284b:	c3                   	ret    

0080284c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80284c:	55                   	push   %ebp
  80284d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80284f:	8b 45 08             	mov    0x8(%ebp),%eax
  802852:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	6a 00                	push   $0x0
  80285d:	6a 00                	push   $0x0
  80285f:	ff 75 08             	pushl  0x8(%ebp)
  802862:	6a 26                	push   $0x26
  802864:	e8 9e fb ff ff       	call   802407 <syscall>
  802869:	83 c4 18             	add    $0x18,%esp
	return ;
  80286c:	90                   	nop
}
  80286d:	c9                   	leave  
  80286e:	c3                   	ret    

0080286f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80286f:	55                   	push   %ebp
  802870:	89 e5                	mov    %esp,%ebp
  802872:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802873:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802876:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802879:	8b 55 0c             	mov    0xc(%ebp),%edx
  80287c:	8b 45 08             	mov    0x8(%ebp),%eax
  80287f:	6a 00                	push   $0x0
  802881:	53                   	push   %ebx
  802882:	51                   	push   %ecx
  802883:	52                   	push   %edx
  802884:	50                   	push   %eax
  802885:	6a 27                	push   $0x27
  802887:	e8 7b fb ff ff       	call   802407 <syscall>
  80288c:	83 c4 18             	add    $0x18,%esp
}
  80288f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802897:	8b 55 0c             	mov    0xc(%ebp),%edx
  80289a:	8b 45 08             	mov    0x8(%ebp),%eax
  80289d:	6a 00                	push   $0x0
  80289f:	6a 00                	push   $0x0
  8028a1:	6a 00                	push   $0x0
  8028a3:	52                   	push   %edx
  8028a4:	50                   	push   %eax
  8028a5:	6a 28                	push   $0x28
  8028a7:	e8 5b fb ff ff       	call   802407 <syscall>
  8028ac:	83 c4 18             	add    $0x18,%esp
}
  8028af:	c9                   	leave  
  8028b0:	c3                   	ret    

008028b1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028b1:	55                   	push   %ebp
  8028b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028b4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bd:	6a 00                	push   $0x0
  8028bf:	51                   	push   %ecx
  8028c0:	ff 75 10             	pushl  0x10(%ebp)
  8028c3:	52                   	push   %edx
  8028c4:	50                   	push   %eax
  8028c5:	6a 29                	push   $0x29
  8028c7:	e8 3b fb ff ff       	call   802407 <syscall>
  8028cc:	83 c4 18             	add    $0x18,%esp
}
  8028cf:	c9                   	leave  
  8028d0:	c3                   	ret    

008028d1 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	ff 75 10             	pushl  0x10(%ebp)
  8028db:	ff 75 0c             	pushl  0xc(%ebp)
  8028de:	ff 75 08             	pushl  0x8(%ebp)
  8028e1:	6a 12                	push   $0x12
  8028e3:	e8 1f fb ff ff       	call   802407 <syscall>
  8028e8:	83 c4 18             	add    $0x18,%esp
	return ;
  8028eb:	90                   	nop
}
  8028ec:	c9                   	leave  
  8028ed:	c3                   	ret    

008028ee <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028ee:	55                   	push   %ebp
  8028ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 00                	push   $0x0
  8028fd:	52                   	push   %edx
  8028fe:	50                   	push   %eax
  8028ff:	6a 2a                	push   $0x2a
  802901:	e8 01 fb ff ff       	call   802407 <syscall>
  802906:	83 c4 18             	add    $0x18,%esp
	return;
  802909:	90                   	nop
}
  80290a:	c9                   	leave  
  80290b:	c3                   	ret    

0080290c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80290c:	55                   	push   %ebp
  80290d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80290f:	6a 00                	push   $0x0
  802911:	6a 00                	push   $0x0
  802913:	6a 00                	push   $0x0
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	6a 2b                	push   $0x2b
  80291b:	e8 e7 fa ff ff       	call   802407 <syscall>
  802920:	83 c4 18             	add    $0x18,%esp
}
  802923:	c9                   	leave  
  802924:	c3                   	ret    

00802925 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802925:	55                   	push   %ebp
  802926:	89 e5                	mov    %esp,%ebp
  802928:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80292b:	83 ec 04             	sub    $0x4,%esp
  80292e:	68 ac 3c 80 00       	push   $0x803cac
  802933:	68 0a 01 00 00       	push   $0x10a
  802938:	68 bc 3c 80 00       	push   $0x803cbc
  80293d:	e8 31 df ff ff       	call   800873 <_panic>

00802942 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802942:	55                   	push   %ebp
  802943:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802945:	6a 00                	push   $0x0
  802947:	6a 00                	push   $0x0
  802949:	6a 00                	push   $0x0
  80294b:	ff 75 0c             	pushl  0xc(%ebp)
  80294e:	ff 75 08             	pushl  0x8(%ebp)
  802951:	6a 33                	push   $0x33
  802953:	e8 af fa ff ff       	call   802407 <syscall>
  802958:	83 c4 18             	add    $0x18,%esp
	return;
  80295b:	90                   	nop
}
  80295c:	c9                   	leave  
  80295d:	c3                   	ret    

0080295e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80295e:	55                   	push   %ebp
  80295f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802961:	6a 00                	push   $0x0
  802963:	6a 00                	push   $0x0
  802965:	6a 00                	push   $0x0
  802967:	ff 75 0c             	pushl  0xc(%ebp)
  80296a:	ff 75 08             	pushl  0x8(%ebp)
  80296d:	6a 34                	push   $0x34
  80296f:	e8 93 fa ff ff       	call   802407 <syscall>
  802974:	83 c4 18             	add    $0x18,%esp
	return ;
  802977:	90                   	nop
}
  802978:	c9                   	leave  
  802979:	c3                   	ret    

0080297a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80297a:	55                   	push   %ebp
  80297b:	89 e5                	mov    %esp,%ebp
  80297d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802980:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802987:	eb 36                	jmp    8029bf <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802989:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80298c:	c1 e0 04             	shl    $0x4,%eax
  80298f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802994:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80299a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299d:	c1 e0 04             	shl    $0x4,%eax
  8029a0:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8029a5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ae:	c1 e0 04             	shl    $0x4,%eax
  8029b1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029b6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029bc:	ff 45 fc             	incl   -0x4(%ebp)
  8029bf:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029c3:	7e c4                	jle    802989 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029c5:	90                   	nop
  8029c6:	c9                   	leave  
  8029c7:	c3                   	ret    

008029c8 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029c8:	55                   	push   %ebp
  8029c9:	89 e5                	mov    %esp,%ebp
  8029cb:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029ce:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029d5:	eb 24                	jmp    8029fb <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029da:	c1 e0 04             	shl    $0x4,%eax
  8029dd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029e2:	8b 00                	mov    (%eax),%eax
  8029e4:	83 ec 04             	sub    $0x4,%esp
  8029e7:	50                   	push   %eax
  8029e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8029eb:	68 cc 3c 80 00       	push   $0x803ccc
  8029f0:	e8 4c e1 ff ff       	call   800b41 <cprintf>
  8029f5:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029f8:	ff 45 f4             	incl   -0xc(%ebp)
  8029fb:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029ff:	7e d6                	jle    8029d7 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a01:	90                   	nop
  802a02:	c9                   	leave  
  802a03:	c3                   	ret    

00802a04 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a04:	55                   	push   %ebp
  802a05:	89 e5                	mov    %esp,%ebp
  802a07:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0d:	83 e8 0a             	sub    $0xa,%eax
  802a10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a16:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a19:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a1c:	8a 00                	mov    (%eax),%al
  802a1e:	0f b6 c0             	movzbl %al,%eax
  802a21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a27:	ba 01 00 00 00       	mov    $0x1,%edx
  802a2c:	88 c1                	mov    %al,%cl
  802a2e:	d3 e2                	shl    %cl,%edx
  802a30:	89 d0                	mov    %edx,%eax

}
  802a32:	c9                   	leave  
  802a33:	c3                   	ret    

00802a34 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a34:	55                   	push   %ebp
  802a35:	89 e5                	mov    %esp,%ebp
  802a37:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a3a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a3e:	75 0a                	jne    802a4a <alloc_block+0x16>
  802a40:	b8 00 00 00 00       	mov    $0x0,%eax
  802a45:	e9 9e 04 00 00       	jmp    802ee8 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4d:	83 c0 0a             	add    $0xa,%eax
  802a50:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a53:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a5a:	eb 1e                	jmp    802a7a <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5f:	ba 01 00 00 00       	mov    $0x1,%edx
  802a64:	88 c1                	mov    %al,%cl
  802a66:	d3 e2                	shl    %cl,%edx
  802a68:	89 d0                	mov    %edx,%eax
  802a6a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a6d:	72 08                	jb     802a77 <alloc_block+0x43>
			level=i;
  802a6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a72:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a75:	eb 09                	jmp    802a80 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a77:	ff 45 f0             	incl   -0x10(%ebp)
  802a7a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a7e:	7e dc                	jle    802a5c <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a80:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a8a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a8d:	eb 23                	jmp    802ab2 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a8f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a92:	c1 e0 04             	shl    $0x4,%eax
  802a95:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a9a:	8b 00                	mov    (%eax),%eax
  802a9c:	85 c0                	test   %eax,%eax
  802a9e:	74 0f                	je     802aaf <alloc_block+0x7b>
			found = 1;
  802aa0:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802aa7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aaa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802aad:	eb 09                	jmp    802ab8 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aaf:	ff 45 e4             	incl   -0x1c(%ebp)
  802ab2:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ab6:	7e d7                	jle    802a8f <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ab8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802abc:	0f 85 4e 03 00 00    	jne    802e10 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ac2:	e8 f7 f2 ff ff       	call   801dbe <create_buddy_space>
  802ac7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802aca:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ace:	75 0a                	jne    802ada <alloc_block+0xa6>
  802ad0:	b8 00 00 00 00       	mov    $0x0,%eax
  802ad5:	e9 0e 04 00 00       	jmp    802ee8 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ada:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802add:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802ae0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ae3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ae6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ae9:	05 00 08 00 00       	add    $0x800,%eax
  802aee:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802af1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802af4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802af7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802afa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802afe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b01:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b04:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b07:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b0b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b0e:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b11:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b15:	75 14                	jne    802b2b <alloc_block+0xf7>
  802b17:	83 ec 04             	sub    $0x4,%esp
  802b1a:	68 dc 3c 80 00       	push   $0x803cdc
  802b1f:	6a 5a                	push   $0x5a
  802b21:	68 ff 3c 80 00       	push   $0x803cff
  802b26:	e8 48 dd ff ff       	call   800873 <_panic>
  802b2b:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b31:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b34:	89 50 02             	mov    %edx,0x2(%eax)
  802b37:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b3a:	8b 40 02             	mov    0x2(%eax),%eax
  802b3d:	85 c0                	test   %eax,%eax
  802b3f:	74 0d                	je     802b4e <alloc_block+0x11a>
  802b41:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b46:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b49:	89 50 06             	mov    %edx,0x6(%eax)
  802b4c:	eb 08                	jmp    802b56 <alloc_block+0x122>
  802b4e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b51:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802b56:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b59:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b5e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b61:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b68:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b6d:	40                   	inc    %eax
  802b6e:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b73:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b77:	75 14                	jne    802b8d <alloc_block+0x159>
  802b79:	83 ec 04             	sub    $0x4,%esp
  802b7c:	68 dc 3c 80 00       	push   $0x803cdc
  802b81:	6a 5b                	push   $0x5b
  802b83:	68 ff 3c 80 00       	push   $0x803cff
  802b88:	e8 e6 dc ff ff       	call   800873 <_panic>
  802b8d:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b93:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b96:	89 50 02             	mov    %edx,0x2(%eax)
  802b99:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9c:	8b 40 02             	mov    0x2(%eax),%eax
  802b9f:	85 c0                	test   %eax,%eax
  802ba1:	74 0d                	je     802bb0 <alloc_block+0x17c>
  802ba3:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802ba8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bab:	89 50 06             	mov    %edx,0x6(%eax)
  802bae:	eb 08                	jmp    802bb8 <alloc_block+0x184>
  802bb0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb3:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802bb8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbb:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802bc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bca:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802bcf:	40                   	inc    %eax
  802bd0:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bd5:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bdc:	e9 2f 02 00 00       	jmp    802e10 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802be1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be4:	c1 e0 04             	shl    $0x4,%eax
  802be7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802bec:	8b 00                	mov    (%eax),%eax
  802bee:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bf1:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bf5:	75 14                	jne    802c0b <alloc_block+0x1d7>
  802bf7:	83 ec 04             	sub    $0x4,%esp
  802bfa:	68 17 3d 80 00       	push   $0x803d17
  802bff:	6a 62                	push   $0x62
  802c01:	68 ff 3c 80 00       	push   $0x803cff
  802c06:	e8 68 dc ff ff       	call   800873 <_panic>
  802c0b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0e:	8b 40 02             	mov    0x2(%eax),%eax
  802c11:	85 c0                	test   %eax,%eax
  802c13:	74 11                	je     802c26 <alloc_block+0x1f2>
  802c15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c18:	8b 40 02             	mov    0x2(%eax),%eax
  802c1b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c1e:	8b 52 06             	mov    0x6(%edx),%edx
  802c21:	89 50 06             	mov    %edx,0x6(%eax)
  802c24:	eb 14                	jmp    802c3a <alloc_block+0x206>
  802c26:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c29:	8b 40 06             	mov    0x6(%eax),%eax
  802c2c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c2f:	c1 e2 04             	shl    $0x4,%edx
  802c32:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c38:	89 02                	mov    %eax,(%edx)
  802c3a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c3d:	8b 40 06             	mov    0x6(%eax),%eax
  802c40:	85 c0                	test   %eax,%eax
  802c42:	74 11                	je     802c55 <alloc_block+0x221>
  802c44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c47:	8b 40 06             	mov    0x6(%eax),%eax
  802c4a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c4d:	8b 52 02             	mov    0x2(%edx),%edx
  802c50:	89 50 02             	mov    %edx,0x2(%eax)
  802c53:	eb 14                	jmp    802c69 <alloc_block+0x235>
  802c55:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c58:	8b 40 02             	mov    0x2(%eax),%eax
  802c5b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c5e:	c1 e2 04             	shl    $0x4,%edx
  802c61:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802c67:	89 02                	mov    %eax,(%edx)
  802c69:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c6c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c73:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c76:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c80:	c1 e0 04             	shl    $0x4,%eax
  802c83:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c88:	8b 00                	mov    (%eax),%eax
  802c8a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c90:	c1 e0 04             	shl    $0x4,%eax
  802c93:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c98:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9d:	48                   	dec    %eax
  802c9e:	ba 01 00 00 00       	mov    $0x1,%edx
  802ca3:	88 c1                	mov    %al,%cl
  802ca5:	d3 e2                	shl    %cl,%edx
  802ca7:	89 d0                	mov    %edx,%eax
  802ca9:	89 c2                	mov    %eax,%edx
  802cab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cae:	31 d0                	xor    %edx,%eax
  802cb0:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cb3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cb6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cb9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cbc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cbf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc2:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cc4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ccb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cce:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd5:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cd8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cdb:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cdd:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802ce1:	75 14                	jne    802cf7 <alloc_block+0x2c3>
  802ce3:	83 ec 04             	sub    $0x4,%esp
  802ce6:	68 dc 3c 80 00       	push   $0x803cdc
  802ceb:	6a 69                	push   $0x69
  802ced:	68 ff 3c 80 00       	push   $0x803cff
  802cf2:	e8 7c db ff ff       	call   800873 <_panic>
  802cf7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cfa:	48                   	dec    %eax
  802cfb:	c1 e0 04             	shl    $0x4,%eax
  802cfe:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d03:	8b 10                	mov    (%eax),%edx
  802d05:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d08:	89 50 02             	mov    %edx,0x2(%eax)
  802d0b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d0e:	8b 40 02             	mov    0x2(%eax),%eax
  802d11:	85 c0                	test   %eax,%eax
  802d13:	74 16                	je     802d2b <alloc_block+0x2f7>
  802d15:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d18:	48                   	dec    %eax
  802d19:	c1 e0 04             	shl    $0x4,%eax
  802d1c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d21:	8b 00                	mov    (%eax),%eax
  802d23:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d26:	89 50 06             	mov    %edx,0x6(%eax)
  802d29:	eb 12                	jmp    802d3d <alloc_block+0x309>
  802d2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2e:	48                   	dec    %eax
  802d2f:	c1 e0 04             	shl    $0x4,%eax
  802d32:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d38:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d3b:	89 02                	mov    %eax,(%edx)
  802d3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d40:	48                   	dec    %eax
  802d41:	c1 e0 04             	shl    $0x4,%eax
  802d44:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d4a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d4d:	89 02                	mov    %eax,(%edx)
  802d4f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d52:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5c:	48                   	dec    %eax
  802d5d:	89 c2                	mov    %eax,%edx
  802d5f:	c1 e2 04             	shl    $0x4,%edx
  802d62:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d68:	8b 12                	mov    (%edx),%edx
  802d6a:	42                   	inc    %edx
  802d6b:	c1 e0 04             	shl    $0x4,%eax
  802d6e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d73:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d75:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d79:	75 14                	jne    802d8f <alloc_block+0x35b>
  802d7b:	83 ec 04             	sub    $0x4,%esp
  802d7e:	68 dc 3c 80 00       	push   $0x803cdc
  802d83:	6a 6a                	push   $0x6a
  802d85:	68 ff 3c 80 00       	push   $0x803cff
  802d8a:	e8 e4 da ff ff       	call   800873 <_panic>
  802d8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d92:	48                   	dec    %eax
  802d93:	c1 e0 04             	shl    $0x4,%eax
  802d96:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d9b:	8b 10                	mov    (%eax),%edx
  802d9d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da0:	89 50 02             	mov    %edx,0x2(%eax)
  802da3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da6:	8b 40 02             	mov    0x2(%eax),%eax
  802da9:	85 c0                	test   %eax,%eax
  802dab:	74 16                	je     802dc3 <alloc_block+0x38f>
  802dad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db0:	48                   	dec    %eax
  802db1:	c1 e0 04             	shl    $0x4,%eax
  802db4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802db9:	8b 00                	mov    (%eax),%eax
  802dbb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dbe:	89 50 06             	mov    %edx,0x6(%eax)
  802dc1:	eb 12                	jmp    802dd5 <alloc_block+0x3a1>
  802dc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc6:	48                   	dec    %eax
  802dc7:	c1 e0 04             	shl    $0x4,%eax
  802dca:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802dd0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd3:	89 02                	mov    %eax,(%edx)
  802dd5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd8:	48                   	dec    %eax
  802dd9:	c1 e0 04             	shl    $0x4,%eax
  802ddc:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802de2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de5:	89 02                	mov    %eax,(%edx)
  802de7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dea:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802df1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df4:	48                   	dec    %eax
  802df5:	89 c2                	mov    %eax,%edx
  802df7:	c1 e2 04             	shl    $0x4,%edx
  802dfa:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e00:	8b 12                	mov    (%edx),%edx
  802e02:	42                   	inc    %edx
  802e03:	c1 e0 04             	shl    $0x4,%eax
  802e06:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e0b:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e0d:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e13:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e16:	0f 87 c5 fd ff ff    	ja     802be1 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1f:	c1 e0 04             	shl    $0x4,%eax
  802e22:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e27:	8b 00                	mov    (%eax),%eax
  802e29:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e2c:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e30:	75 14                	jne    802e46 <alloc_block+0x412>
  802e32:	83 ec 04             	sub    $0x4,%esp
  802e35:	68 17 3d 80 00       	push   $0x803d17
  802e3a:	6a 6e                	push   $0x6e
  802e3c:	68 ff 3c 80 00       	push   $0x803cff
  802e41:	e8 2d da ff ff       	call   800873 <_panic>
  802e46:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e49:	8b 40 02             	mov    0x2(%eax),%eax
  802e4c:	85 c0                	test   %eax,%eax
  802e4e:	74 11                	je     802e61 <alloc_block+0x42d>
  802e50:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e53:	8b 40 02             	mov    0x2(%eax),%eax
  802e56:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e59:	8b 52 06             	mov    0x6(%edx),%edx
  802e5c:	89 50 06             	mov    %edx,0x6(%eax)
  802e5f:	eb 14                	jmp    802e75 <alloc_block+0x441>
  802e61:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e64:	8b 40 06             	mov    0x6(%eax),%eax
  802e67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e6a:	c1 e2 04             	shl    $0x4,%edx
  802e6d:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e73:	89 02                	mov    %eax,(%edx)
  802e75:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e78:	8b 40 06             	mov    0x6(%eax),%eax
  802e7b:	85 c0                	test   %eax,%eax
  802e7d:	74 11                	je     802e90 <alloc_block+0x45c>
  802e7f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e82:	8b 40 06             	mov    0x6(%eax),%eax
  802e85:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e88:	8b 52 02             	mov    0x2(%edx),%edx
  802e8b:	89 50 02             	mov    %edx,0x2(%eax)
  802e8e:	eb 14                	jmp    802ea4 <alloc_block+0x470>
  802e90:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e93:	8b 40 02             	mov    0x2(%eax),%eax
  802e96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e99:	c1 e2 04             	shl    $0x4,%edx
  802e9c:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ea2:	89 02                	mov    %eax,(%edx)
  802ea4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802eae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ebb:	c1 e0 04             	shl    $0x4,%eax
  802ebe:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ec3:	8b 00                	mov    (%eax),%eax
  802ec5:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ec8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ecb:	c1 e0 04             	shl    $0x4,%eax
  802ece:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ed3:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ed5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802edc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802edf:	83 c0 0a             	add    $0xa,%eax
  802ee2:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ee5:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ee8:	c9                   	leave  
  802ee9:	c3                   	ret    

00802eea <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802eea:	55                   	push   %ebp
  802eeb:	89 e5                	mov    %esp,%ebp
  802eed:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef3:	83 e8 0a             	sub    $0xa,%eax
  802ef6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ef9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802efc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802eff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f02:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f06:	e9 1a 01 00 00       	jmp    803025 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0e:	83 c0 0a             	add    $0xa,%eax
  802f11:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f14:	ff 75 ec             	pushl  -0x14(%ebp)
  802f17:	e8 e8 fa ff ff       	call   802a04 <get_block_size>
  802f1c:	83 c4 04             	add    $0x4,%esp
  802f1f:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f22:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f28:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f2b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2e:	8a 40 01             	mov    0x1(%eax),%al
  802f31:	3c 01                	cmp    $0x1,%al
  802f33:	0f 85 f9 00 00 00    	jne    803032 <free_block+0x148>
  802f39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3c:	8a 10                	mov    (%eax),%dl
  802f3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f41:	8a 00                	mov    (%eax),%al
  802f43:	38 c2                	cmp    %al,%dl
  802f45:	0f 85 e7 00 00 00    	jne    803032 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f4b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f4e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f51:	73 06                	jae    802f59 <free_block+0x6f>
  802f53:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f56:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f59:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f5d:	75 17                	jne    802f76 <free_block+0x8c>
  802f5f:	83 ec 04             	sub    $0x4,%esp
  802f62:	68 17 3d 80 00       	push   $0x803d17
  802f67:	68 83 00 00 00       	push   $0x83
  802f6c:	68 ff 3c 80 00       	push   $0x803cff
  802f71:	e8 fd d8 ff ff       	call   800873 <_panic>
  802f76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f79:	8b 40 02             	mov    0x2(%eax),%eax
  802f7c:	85 c0                	test   %eax,%eax
  802f7e:	74 11                	je     802f91 <free_block+0xa7>
  802f80:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f83:	8b 40 02             	mov    0x2(%eax),%eax
  802f86:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f89:	8b 52 06             	mov    0x6(%edx),%edx
  802f8c:	89 50 06             	mov    %edx,0x6(%eax)
  802f8f:	eb 19                	jmp    802faa <free_block+0xc0>
  802f91:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f94:	8a 00                	mov    (%eax),%al
  802f96:	0f b6 d0             	movzbl %al,%edx
  802f99:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9c:	8b 40 06             	mov    0x6(%eax),%eax
  802f9f:	c1 e2 04             	shl    $0x4,%edx
  802fa2:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802fa8:	89 02                	mov    %eax,(%edx)
  802faa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fad:	8b 40 06             	mov    0x6(%eax),%eax
  802fb0:	85 c0                	test   %eax,%eax
  802fb2:	74 11                	je     802fc5 <free_block+0xdb>
  802fb4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb7:	8b 40 06             	mov    0x6(%eax),%eax
  802fba:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fbd:	8b 52 02             	mov    0x2(%edx),%edx
  802fc0:	89 50 02             	mov    %edx,0x2(%eax)
  802fc3:	eb 19                	jmp    802fde <free_block+0xf4>
  802fc5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc8:	8a 00                	mov    (%eax),%al
  802fca:	0f b6 d0             	movzbl %al,%edx
  802fcd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd0:	8b 40 02             	mov    0x2(%eax),%eax
  802fd3:	c1 e2 04             	shl    $0x4,%edx
  802fd6:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802fdc:	89 02                	mov    %eax,(%edx)
  802fde:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fe8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802feb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ff2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff5:	8a 00                	mov    (%eax),%al
  802ff7:	0f b6 c0             	movzbl %al,%eax
  802ffa:	89 c2                	mov    %eax,%edx
  802ffc:	c1 e2 04             	shl    $0x4,%edx
  802fff:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803005:	8b 12                	mov    (%edx),%edx
  803007:	4a                   	dec    %edx
  803008:	c1 e0 04             	shl    $0x4,%eax
  80300b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803010:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803012:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803015:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803018:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80301b:	8a 00                	mov    (%eax),%al
  80301d:	8d 50 01             	lea    0x1(%eax),%edx
  803020:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803023:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803025:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803028:	8a 00                	mov    (%eax),%al
  80302a:	3c 0b                	cmp    $0xb,%al
  80302c:	0f 86 d9 fe ff ff    	jbe    802f0b <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803032:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803035:	8a 00                	mov    (%eax),%al
  803037:	3c 0b                	cmp    $0xb,%al
  803039:	76 1c                	jbe    803057 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80303b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80303e:	83 c0 0a             	add    $0xa,%eax
  803041:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803044:	83 ec 0c             	sub    $0xc,%esp
  803047:	ff 75 e0             	pushl  -0x20(%ebp)
  80304a:	e8 b9 ed ff ff       	call   801e08 <delete_buddy_space>
  80304f:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803052:	e9 af 00 00 00       	jmp    803106 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803057:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80305b:	75 17                	jne    803074 <free_block+0x18a>
  80305d:	83 ec 04             	sub    $0x4,%esp
  803060:	68 dc 3c 80 00       	push   $0x803cdc
  803065:	68 8d 00 00 00       	push   $0x8d
  80306a:	68 ff 3c 80 00       	push   $0x803cff
  80306f:	e8 ff d7 ff ff       	call   800873 <_panic>
  803074:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803077:	8a 00                	mov    (%eax),%al
  803079:	0f b6 c0             	movzbl %al,%eax
  80307c:	c1 e0 04             	shl    $0x4,%eax
  80307f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803084:	8b 10                	mov    (%eax),%edx
  803086:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803089:	89 50 02             	mov    %edx,0x2(%eax)
  80308c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308f:	8b 40 02             	mov    0x2(%eax),%eax
  803092:	85 c0                	test   %eax,%eax
  803094:	74 1a                	je     8030b0 <free_block+0x1c6>
  803096:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803099:	8a 00                	mov    (%eax),%al
  80309b:	0f b6 c0             	movzbl %al,%eax
  80309e:	c1 e0 04             	shl    $0x4,%eax
  8030a1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8030a6:	8b 00                	mov    (%eax),%eax
  8030a8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030ab:	89 50 06             	mov    %edx,0x6(%eax)
  8030ae:	eb 16                	jmp    8030c6 <free_block+0x1dc>
  8030b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b3:	8a 00                	mov    (%eax),%al
  8030b5:	0f b6 c0             	movzbl %al,%eax
  8030b8:	c1 e0 04             	shl    $0x4,%eax
  8030bb:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8030c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c4:	89 02                	mov    %eax,(%edx)
  8030c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c9:	8a 00                	mov    (%eax),%al
  8030cb:	0f b6 c0             	movzbl %al,%eax
  8030ce:	c1 e0 04             	shl    $0x4,%eax
  8030d1:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8030d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030da:	89 02                	mov    %eax,(%edx)
  8030dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030df:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e9:	8a 00                	mov    (%eax),%al
  8030eb:	0f b6 c0             	movzbl %al,%eax
  8030ee:	89 c2                	mov    %eax,%edx
  8030f0:	c1 e2 04             	shl    $0x4,%edx
  8030f3:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8030f9:	8b 12                	mov    (%edx),%edx
  8030fb:	42                   	inc    %edx
  8030fc:	c1 e0 04             	shl    $0x4,%eax
  8030ff:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803104:	89 10                	mov    %edx,(%eax)
}
  803106:	90                   	nop
  803107:	c9                   	leave  
  803108:	c3                   	ret    

00803109 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803109:	55                   	push   %ebp
  80310a:	89 e5                	mov    %esp,%ebp
  80310c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80310f:	83 ec 04             	sub    $0x4,%esp
  803112:	68 38 3d 80 00       	push   $0x803d38
  803117:	68 9c 00 00 00       	push   $0x9c
  80311c:	68 ff 3c 80 00       	push   $0x803cff
  803121:	e8 4d d7 ff ff       	call   800873 <_panic>
  803126:	66 90                	xchg   %ax,%ax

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
